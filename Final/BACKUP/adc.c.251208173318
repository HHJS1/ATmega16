//#pragma ctask default_function_attributes = @_ff1

#include "adc.h"

#define R0 100.0f
#define A 3.9083e-3f
#define B (-5.775e-7f)
#define CURRENT 0.01f  

// 全局变量定义
uint16_t adc_buffer_4[ADC_BUFFER_SIZE] = {0};  // PA4通道数据
uint16_t adc_buffer_5[ADC_BUFFER_SIZE] = {0};  // PA5通道数据
uint8_t adc_buffer_index = 0;
uint8_t adc_ready = 0;
uint8_t current_channel = ADC_CH4;  // 从通道4开始

uint8_t adc_0[]={"ADC_0: .    V"};	
uint8_t adc_1[]={"TEMP:    .   C"};	
uint8_t ASCII[] ={'0','1','2','3','4','5','6','7','8','9','A','B','C','D','E','F','-'};	 
uint8_t	disbuf[5]={0,0,0,0,0};	 

// ADC双通道初始化
void ADC_Dual_Init(void)
{

 	//DDRA = 0xff;
	//PORTA = 0xff;
	 // 设置PA0、PA1、PA2的方向为输出
    DDRA |= (1 << PA0) | (1 << PA1) | (1 << PA2);
    
    // 设置PA0、PA1、PA2输出高电平（上拉）
    PORTA |= (1 << PA0) | (1 << PA1) | (1 << PA2);
	
	DDRA &= ~((1 << PA4) | (1 << PA5));
    PORTA &= ~((1 << PA4) | (1 << PA5));
	
	DDRC |= 0xff;
	PORTC = 0xff;
	
 	CLI();//关闭所有中断
    // 等待电源稳定
    //uint32_t i;
    //for(i = 0; i < 10000; i++);
	s_ms(5);
	LcdInit();	//设置液晶显示器
   	WriteChar(1,0,13,adc_0);//显示
    WriteChar(2,0,15,adc_1);//显示
    // 禁用ADC
    ADCSRA = 0;
    
    // 配置参考电压为AVCC(3.3V)，右对齐
    // REFS1:0 = 01 (AVCC参考)
     ADMUX = 0x00;  // 使用外部AREF作为参考电压
    
     // 初始选择ADC4通道（PA4）
    // MUX3:0 = 0100 (ADC4)
    ADMUX |= (1 << MUX2);
    
    // 使能ADC，预分频128，使能ADC中断
    ADCSRA = (1 << ADEN) | (1 << ADIE) | (1 << ADPS2) | (1 << ADPS1) | (1 << ADPS0);
    
   
    
   SEI();//开中断
   
}

// 开始双通道连续转换
void ADC_StartDualConversion(void)
{
    // 重置缓冲区
    adc_buffer_index = 0;
    adc_ready = 0;
    current_channel = ADC_CH4;
    
    // 选择初始通道 (ADC4)
    ADMUX = (ADMUX & 0xF0) | (1 << MUX2);
    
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

// 获取通道4的平均值（PA4）
uint16_t ADC_GetAverage_4(void)
{
    uint32_t sum = 0;
    uint8_t i;
    
    for (i = 0; i < ADC_BUFFER_SIZE; i++)
    {
        sum += adc_buffer_4[i];
    }
    
    return sum / ADC_BUFFER_SIZE;
}

// 获取通道5的平均值（PA5）
uint16_t ADC_GetAverage_5(void)
{
    uint32_t sum = 0;
    uint8_t i;
    
    for (i = 0; i < ADC_BUFFER_SIZE; i++)
    {
        sum += adc_buffer_5[i];
    }
    
    return sum / ADC_BUFFER_SIZE;
}


// 将ADC值转换为电压（毫伏）
uint32_t ADC_Voltage_mV(uint32_t adc_value)
{
    // 电压(mV) = (ADC值 × 参考电压(mV)) / 1024
    return ((adc_value * ADC_REF_VOLTAGE) / 1024);
	
}

float voltage_to_temperature(float voltage_mV)
{
 	 // 计算二次方程系数
    // 方程: B*t2 + A*t + (1 - voltage_V) = 0
    float a = B;
    float b = A;
    float c = 1.0f - voltage_mV/1000.f;
	float sqrt_d;
	float t1;
	float t2;
    
    // 计算判别式
    float discriminant = b * b - 4.0f * a * c;
    
    // 检查判别式是否有效
    if (discriminant < 0) {
        return -999.0f;  // 无效的温度值
    }
    
    // 计算两个可能的解
    sqrt_d = sqrtf(discriminant);
    t1 = (-b + sqrt_d) / (2.0f * a);
    t2 = (-b - sqrt_d) / (2.0f * a);
    
    // 选择物理上有意义的解（PT100的正常工作范围：-200°C到850°C）
    if (t1 >= -200.0f && t1 <= 850.0f) {
        return t1;
    } else if (t2 >= -200.0f && t2 <= 850.0f) {
        return t2;
    } else {
        return -999.0f;  // 超出合理范围
    }
}


void ADC_Display_v(uint8_t hang,uint32_t voltage_mv)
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

void ADC_Display_t(uint8_t hang,float voltage_mv)
{
 	 int32_t i = voltage_mv*10;
	 if(i<0){
		i=-i;
		 WriteNum(hang,5,ASCII[16]);
	}	  
	
 	  if(i>1000000){
	  	disbuf[3]=0;
	  }
	  else{
      disbuf[3]=i/1000;
	  }
      i=i%1000;
      disbuf[2]=i/100;
      i=i%100;
	  disbuf[1]=i/10;
	  i=i%10;
	  disbuf[0]=i;
	  
	  WriteNum(hang,6,ASCII[disbuf[3]]);
	  WriteNum(hang,7,ASCII[disbuf[2]]);
	  WriteNum(hang,8,ASCII[disbuf[1]]);
	  WriteNum(hang,10,ASCII[disbuf[0]]);
	 

}


void ADC_Dual_Display(void)
{
 	 uint16_t adc_value_4, voltage_4;
	 uint16_t adc_value_5, voltage_5;
 	 if (ADC_DataReady())
        {
            // 获取通道6的平均值
            adc_value_4 = ADC_GetAverage_4();
            
            // 转换为电压值
            voltage_4 = ADC_Voltage_mV(adc_value_4);
            
            // 显示电压值
            ADC_Display_v(1,voltage_4);
        }
		if (ADC_DataReady())
        {
            // 获取通道7的平均值
            adc_value_5 = ADC_GetAverage_5();
            
            // 转换为电压值
            voltage_5 = ADC_Voltage_mV(adc_value_5);
            
            // 显示电压值
            ADC_Display_t(2,voltage_to_temperature(voltage_5));
        }
        
        //delay_ms(100);  // 主循环延时
}

float get_temp(void){
	uint16_t adc_value_5, voltage_5;
	
	adc_value_5 = ADC_GetAverage_5();
    voltage_5 = ADC_Voltage_mV(adc_value_5);
	
	return voltage_to_temperature(voltage_5);
}

uint16_t get_light(void){
	uint16_t adc_value_4, voltage_4;
      adc_value_4 = ADC_GetAverage_4();
            
      // 转换为电压值
      voltage_4 = ADC_Voltage_mV(adc_value_4);
	
	return voltage_4;
}



// ADC中断服务程序 - 双通道轮流采样
#pragma interrupt_handler adc_isr:iv_ADC 
void adc_isr(void)
{
    uint16_t adc_value = ADC;
    
    // 根据当前通道存储数据
    if (current_channel == ADC_CH4)
    {
        adc_buffer_4[adc_buffer_index] = adc_value;
        
         // 切换到通道5（PA5）
        current_channel = ADC_CH5;
        // MUX3:0 = 0101 (ADC5)
        ADMUX = (ADMUX & 0xF0) | (1 << MUX2) | (1 << MUX0);
    }
    else
    {
        adc_buffer_5[adc_buffer_index] = adc_value;
        
        // 切换到通道4（PA4）
        current_channel = ADC_CH4;
        // MUX3:0 = 0100 (ADC4)
        ADMUX = (ADMUX & 0xF0) | (1 << MUX2);
        
        // 增加缓冲区索引（每完成一对采样增加一次）
        adc_buffer_index++;
        
        // 如果缓冲区已满，重置索引并设置数据就绪标志
        if (adc_buffer_index >= ADC_BUFFER_SIZE)
        {
            adc_buffer_index = 0;
            adc_ready = 1;
        }
    }
	
    // 启动下一次转换
    ADCSRA |= (1 << ADSC);
}