#ifndef SHURUBUHUO_H
#define SHURUBUHUO_H

#include <iom16v.h>
#include "main.h"
#include "LCD_1602.h"
#include "seg_74hc595.h"

// º¯ÊýÉùÃ÷
void InputCapture_Init(void);
uint32_t InputCapture_GetFrequency(void);
uint8_t InputCapture_IsNewDataAvailable(void);
void LCD_Display(uint8_t hang,uint32_t value);
//void Display_Frequency(void);
#endif

