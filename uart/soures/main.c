#include <iom16v.h>
#include "main.h"
#include "uart.h"

/* 全局变量 - 模拟测量数据 */
unsigned long measured_freq = 0;
float measured_temp = 0.0f;
unsigned int light_voltage = 0;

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

/* 初始化系统 */
void System_Init(void)
{
    /* 初始化串口，波特率9600bps */
    UART_Init(9600);
    

}

/* 主函数 - 只包含串口相关代码 */
int main(void)
{
    unsigned int loop_counter;
    
    /* 系统初始化 */
    System_Init();
    
    /* 主循环 */
    loop_counter = 0;
    while(1)
    {

        /* UART处理（每500ms发送数据帧） */
        /* UART_Process函数内部会定时发送数据 */
        UART_Process();
        
        
        /* 短暂延时 */
        delay_ms(1);
        
        /* 循环计数器递增 */
        loop_counter++;
        if (loop_counter > 10000)
        {
            loop_counter = 0;
        }
    }
    
    return 0;
}