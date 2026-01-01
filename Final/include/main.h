#ifndef MAIN_H
#define MAIN_H

#include <iom16v.h>
#include <AVRdef.h>

/* 测量范围定义 */
#define FREQ_MIN 0      /* 频率最小值 0Hz */
#define FREQ_MAX 5000   /* 频率最大值 5000Hz */
#define TEMP_MIN -800   /* 温度最小值 -40.0℃ * 10 = -400 */
#define TEMP_MAX 2000   /* 温度最大值 140.0℃ * 10 = 1400 */
#define LIGHT_MIN 0     /* 光强电压最小值 0mV */
#define LIGHT_MAX 3000  /* 光强电压最大值 3000mV */

// 类型定义
typedef unsigned char uint8_t;
typedef unsigned int uint16_t;
typedef unsigned long uint32_t;
typedef signed char int8_t;
typedef signed int int16_t;
typedef signed long int32_t;

/* 串口相关函数声明 */
void System_Init(void);
void delay_ms(unsigned int ms);

#endif