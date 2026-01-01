#include "adc.h"

// 全局变量定义
uint16_t adc_buffer_6[ADC_BUFFER_SIZE] = {0};
uint16_t adc_buffer_7[ADC_BUFFER_SIZE] = {0};
uint8_t adc_buffer_index = 0;
uint8_t adc_ready = 0;
uint8_t current_channel = ADC_CH6;  // 从通道6开始

uint8_t adc_0[]={"ADC_0: .    V"};	
uint8_t adc_1[]={"ADC_1: .    V"};	
uint8_t ASCII[] =    {'0','1','2','3','4','5','6','7','8','9','A','B','C','D','E','F'};	 
uint8_t	disbuf[5]={0,0,0,0,0};	 
// ADC双通道初始化
void ADC_Dual_Init(void)
{

 	DDRA = 0xff;
	PORTA = 0xff;
	
	DDRB |= 0xff;
	PORTB = 0xff;
	
 	CLI();//关闭所有中断
    // 等待电源稳定
    //uint32_t i;
    //for(i = 0; i < 10000; i++);
	s_ms(5000);
	LcdInit();	//设置液晶显示器
    WriteChar(1,0,13,adc_0);//显示
    WriteChar(2,0,13,adc_1);//显示
    // 禁用ADC
    ADCSRA = 0;
    
    // 配置参考电压为AVCC(3.3V)，右对齐
    // REFS1:0 = 01 (AVCC参考)
    ADMUX = (1 << REFS0);
    
    // 初始选择ADC6通道
    // MUX4:0 = 00110 (ADC6)
    ADMUX |= (1 << MUX2) | (1 << MUX1);
    
    // 使能ADC，预分频128，使能ADC中断
    ADCSRA = (1 << ADEN) | (1 << ADIE) | (1 << ADPS2) | (1 << ADPS1) | (1 << ADPS0);
    
    // 禁用PA6和PA7的数字输入缓冲以降低噪声
    //DIDR |= (1 << ADC6D) | (1 << ADC7D);
    
    // 延时等待基准电压稳定
   // for(i = 0; i < 10000; i++);
    
   SEI();//开中断
   
}

// 开始双通道连续转换
void ADC_StartDualConversion(void)
{
    // 重置缓冲区
    adc_buffer_index = 0;
    adc_ready = 0;
    current_channel = ADC_CH6;
    
    // 选择初始通道 (ADC6)
    ADMUX = (ADMUX & 0xF0) | (1 << MUX2) | (1 << MUX1);
    
    // 开始第一次转换
    ADCSRA |= (1 << ADSC);
}

// 停止双通道连续转换
void ADC_StopDualConversion(void)
{
    // 禁用ADC中断
    ADCSRA &= ~(1 << ADIE);
}

// 检查是否有新数据
uint8_t ADC_DataReady(void)
{
    if (adc_ready)
    {
        adc_ready = 0;
        return 1;
    }
    return 0;
}

// 获取通道6的平均值
uint16_t ADC_GetAverage_6(void)
{
    uint32_t sum = 0;
    uint8_t i;
    
    for (i = 0; i < ADC_BUFFER_SIZE; i++)
    {
        sum += adc_buffer_6[i];
    }
    
    return sum / ADC_BUFFER_SIZE;
}

// 获取通道7的平均值
uint16_t ADC_GetAverage_7(void)
{
    uint32_t sum = 0;
    uint8_t i;
    
    for (i = 0; i < ADC_BUFFER_SIZE; i++)
    {
        sum += adc_buffer_7[i];
    }
    
    return sum / ADC_BUFFER_SIZE;
}

// 将ADC值转换为电压（毫伏）
uint32_t ADC_Voltage_mV(uint32_t adc_value)
{
    // 电压(mV) = (ADC值 × 参考电压(mV)) / 1024
    return ((adc_value * ADC_REF_VOLTAGE) / 1024);
	
}


void ADC_Display(uint8_t hang,uint32_t voltage_mv)
{
 	 
 	  uint32_t i = voltage_mv;			  
 	  //disbuf[4]=i/10000;
      //i=i%10000;
      disbuf[3]=i/1000;
      i=i%1000;
      disbuf[2]=i/100;
      i=i%100;
	  disbuf[1]=i/10;
	  i=i%10;
	  disbuf[0]=i;
	  
	  WriteNum(hang,6,ASCII[disbuf[3]]);
	  WriteNum(hang,8,ASCII[disbuf[2]]);
	  WriteNum(hang,9,ASCII[disbuf[1]]);
	  WriteNum(hang,10,ASCII[disbuf[0]]);
	  //WriteNum(1,11,ASCII[disbuf[0]]);

}


void ADC_Dual_Display(void)
{
 	 uint16_t adc_value_6, voltage_6;
	 uint16_t adc_value_7, voltage_7;
 	 if (ADC_DataReady())
        {
            // 获取通道6的平均值
            adc_value_6 = ADC_GetAverage_6();
            
            // 转换为电压值
            voltage_6 = ADC_Voltage_mV(adc_value_6);
            
            // 显示电压值
            ADC_Display(1,voltage_6);
        }
		if (ADC_DataReady())
        {
            // 获取通道6的平均值
            adc_value_7 = ADC_GetAverage_7();
            
            // 转换为电压值
            voltage_7 = ADC_Voltage_mV(adc_value_7);
            
            // 显示电压值
            ADC_Display(2,voltage_7);
        }
        
        //delay_ms(100);  // 主循环延时
}


// ADC中断服务程序 - 双通道轮流采样
#pragma interrupt_handler adc_isr:iv_ADC 
void adc_isr(void)
{
    uint16_t adc_value = ADC;
    
    // 根据当前通道存储数据
    if (current_channel == ADC_CH6)
    {
        adc_buffer_6[adc_buffer_index] = adc_value;
        
        // 切换到通道7
        current_channel = ADC_CH7;
        ADMUX = (ADMUX & 0xF0) | (1 << MUX2) | (1 << MUX1) | (1 << MUX0);  // ADC7
    }
    else
    {
        adc_buffer_7[adc_buffer_index] = adc_value;
        
        // 切换到通道6
        current_channel = ADC_CH6;
        ADMUX = (ADMUX & 0xF0) | (1 << MUX2) | (1 << MUX1);  // ADC6
        
        // 增加缓冲区索引（每完成一对采样增加一次）
        adc_buffer_index++;
        
        // 如果缓冲区已满，重置索引并设置数据就绪标志
        if (adc_buffer_index >= ADC_BUFFER_SIZE)
        {
            adc_buffer_index = 0;
            adc_ready = 1;
        }
    }
	
    //ADC_Display(ADC_Voltage_mV);
    // 启动下一次转换
    ADCSRA |= (1 << ADSC);
}