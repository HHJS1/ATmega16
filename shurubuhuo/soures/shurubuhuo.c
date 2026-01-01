#include "shurubuhuo.h"

// 输入捕获相关变量
uint16_t capture_start = 0; //起始时间
uint16_t capture_end = 0;   //第二次捕获时间
uint32_t signal_period = 0;
uint8_t new_data_available = 0;  //标志位
uint8_t overflow_count = 0;


uint8_t fre_1[]={"fre:     Hz"};	
//uint8_t ASCII[] =    {'0','1','2','3','4','5','6','7','8','9','A','B','C','D','E','F'};	

// 使用16MHz主频，预分频64
// 定时器频率 = 16MHz / 64 = 250kHz
#define TIMER_PRESCALER 64
#define TIMER_FREQ (16000000UL / TIMER_PRESCALER)

void InputCapture_Init(void) {
    // 设置PD6(ICP1)为输入
    DDRD &= ~(1 << DDD6);
    //DDRA = 0xff;
	//PORTA = 0xff;
	
	DDRB |= 0xff;
	PORTB = 0xff;
	
	CLI();//关闭所有中断
	
	
	//LcdInit();	//设置液晶显示器
    //WriteChar(1,0,11,fre_1);//显示
    //WriteChar(2,0,13,adc_1);//显示
	
	
	
    // 初始化定时器1
    // 正常模式，预分频64，上升沿触发
    TCCR1A = 0x00;  // 普通端口操作，正常模式
    TCCR1B = (1 << ICES1) | (1 << CS11) | (1 << CS10);  // 上升沿触发，预分频64
    
    // 使能输入捕获中断和溢出中断
    TIMSK |= (1 << TICIE1) | (1 << TOIE1);
    
    // 初始化变量
    capture_start = 0;
    capture_end = 0;
    signal_period = 0;
    new_data_available = 0;
    overflow_count = 0;
	
	SEI();//开中断
	
}
/*
void LCD_Display(uint8_t hang,uint32_t value)
{
 	  uint8_t  disbuf[4]={0,0,0,0};
 	  uint32_t i = value;			  
 	  //disbuf[4]=i/10000;
      //i=i%10000;
      disbuf[3]=i/1000;
      i=i%1000;
      disbuf[2]=i/100;
      i=i%100;
	  disbuf[1]=i/10;
	  i=i%10;
	  disbuf[0]=i;
	  
	  WriteNum(hang,5,ASCII[disbuf[3]]);
	  WriteNum(hang,6,ASCII[disbuf[2]]);
	  WriteNum(hang,7,ASCII[disbuf[1]]);
	  WriteNum(hang,8,ASCII[disbuf[0]]);
	  //WriteNum(1,11,ASCII[disbuf[0]]);

}
*/

/*
void Display_Frequency(void) {
    if(InputCapture_IsNewDataAvailable()) {
        measured_freq = InputCapture_GetFrequency();
        LCD_Display(1,measured_freq);  
    }
}
*/





// 输入捕获中断服务程序
#pragma interrupt_handler timer1_capt_isr:iv_TIM1_CAPT
void timer1_capt_isr(void) {
    uint16_t current_capture = ICR1;
    
    if (capture_start == 0) {
        // 第一次捕获，记录起始时间
        capture_start = current_capture;
        overflow_count = 0;
    } else {
        // 第二次捕获，计算周期
        capture_end = current_capture;
        
        // 计算周期（考虑溢出）
        if (capture_end >= capture_start) {
            signal_period = (uint32_t)capture_end - capture_start;
        } else {
            signal_period = (uint32_t)(0xFFFF - capture_start) + capture_end;
        }
        
        // 加上溢出次数
        signal_period += (uint32_t)overflow_count * 65536UL;
        
        // 重置为下一次测量
        capture_start = capture_end;
        overflow_count = 0;
        new_data_available = 1;
		DigitalTube_Update();//频率更新
    }
}

// 定时器1溢出中断服务程序
#pragma interrupt_handler timer1_ovf_isr:iv_TIM1_OVF
void  timer1_ovf_isr(void) {
    overflow_count++;
}
//获取频率
uint32_t InputCapture_GetFrequency(void) {
    uint32_t frequency;
    
    if (signal_period == 0) {
        return 0;  // 避免除零错误
    }
    
    // 计算频率: frequency = TIMER_FREQ / signal_period
    frequency = TIMER_FREQ / signal_period;
    
    new_data_available = 0;
    return frequency;
}
//检测是否有数据
uint8_t InputCapture_IsNewDataAvailable(void) {
	
    return new_data_available;
}