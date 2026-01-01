#ifndef MAIN_H
#define MAIN_H

#include <iom16v.h>
#include <AVRdef.h>

/* C89风格的类型定义 */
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