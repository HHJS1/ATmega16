#include <iom16v.h>
#include"main.h"
#include "PWM.h"
#include "key.h"
//#include"main.h"
#include"adc.h"
#include"shurubuhuo.h"
#include"seg_74hc595.h"
#include "uart.h"
#include "timer0.h"


uint8_t duty = 20;
uint16_t measured_freq = 0;
/* 延时函数（毫秒级） */
void delay_ms(unsigned int ms)
{
    unsigned int i, j;
    
    for (i = 0; i < ms; i++)
    {
        for (j = 0; j < 1000; j++)
        {
		 	 asm("nop");
        }
    }
}


void LED_change(void){
	 if(KEY_IsPressed())
	{
	 	duty = 33*get_LED_strength(); 
     	PWM_SetDutyCycle(duty);
	}
}

void Display_Frequency(void) {
    if(InputCapture_IsNewDataAvailable()) {
										  
        measured_freq = InputCapture_GetFrequency();
		
		DigitalTube_DisplayNumber(measured_freq);
    }
	
}


/* 初始化系统 */
void System_Init(void)
{
    /* 初始化串口，波特率9600bps */
    UART_Init(9600);
    ADC_Dual_Init();
    KEY_Init();
    PWM_Init();
	InputCapture_Init();
	DigitalTube_Init();
	Timer0_Init();

}



int main(void) {

	
	
	System_Init();
	//PWM_SetFrequency(fre);  
    PWM_SetDutyCycle(duty);
	
	ADC_StartDualConversion();//ADC开启双路转换
	 
	   /* 主循环 */
   
    while(1) {
	
		ADC_Dual_Display();//显示两路ADC
		Display_Frequency();//显示频率
		LED_change();//改变LED强度
		UART_Process(measured_freq,get_temp(),get_light());
	delay_ms(1);
	/* 循环计数器递增 */
	}
    return 0;
}

/* 定时器0溢出中断服务程序 */
#pragma interrupt_handler timer0_ovf_isr:10
void timer0_ovf_isr(void)
{
    /* 重新加载TCNT0初值（6） */
    TCNT0 = 6;
	
    
	
	
	
    /* 毫秒计数器递增 */
    //timer0_millis++;
}
