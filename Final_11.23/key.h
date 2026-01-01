#ifndef KEY_H
#define KEY_H

#include <iom16v.h>
#include"main.h"

// 按键引脚定义 - 使用PD2(INT0)
#define KEY_PIN PIND
#define KEY_DDR DDRD
#define KEY_PORT PORTD
#define KEY_BIT 2



// 函数声明
void KEY_Init(void);
uint8_t KEY_IsPressed(void);
void KEY_WaitForPress(void);
uint8_t get_LED_strength(void);

#endif