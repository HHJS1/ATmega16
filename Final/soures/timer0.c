#include "timer0.h"

/* 全局变量 */
volatile unsigned long timer0_millis = 0;

/* 定时器0初始化 - 1ms定时中断 */
void Timer0_Init(void)
{
    unsigned char tcnt0_value;
    
    /* 计算TCNT0初值 */
    /* 时钟频率：16MHz，预分频：64 */
    /* 定时器频率：16MHz / 64 = 250kHz */
    /* 定时周期：1ms = 0.001s */
    /* 计数次数：250kHz * 0.001s = 250次 */
    /* TCNT0初值：256 - 250 = 6 */
    tcnt0_value = 6;
    
    /* 设置TCNT0初值 */
    TCNT0 = tcnt0_value;
    
    /* 配置定时器0：普通模式，预分频64 */
    /* CS02:0 = 011 (预分频64) */
    TCCR0 = (1 << CS01) | (1 << CS00);
    
    /* 使能定时器0溢出中断 */
    TIMSK |= (1 << TOIE0);
    
    /* 初始化时间计数器 */
    timer0_millis = 0;
}

/* 获取系统运行毫秒数 */
unsigned long Timer0_GetMillis(void)
{
    unsigned long millis_copy;
    
    /* 为了保证原子性读取，先禁止中断 */
    asm("cli");  /* 禁止中断 */
    
    millis_copy = timer0_millis;
    
    /* 恢复中断状态 */
    asm("sei");  /* 使能中断 */
    
    return millis_copy;
}

/* 毫秒延时函数 */
void Timer0_DelayMs(unsigned int ms)
{
    unsigned long start_time;
    
    start_time = Timer0_GetMillis();
    
    while ((Timer0_GetMillis() - start_time) < ms)
    {
        /* 空循环等待 */
    }
}

