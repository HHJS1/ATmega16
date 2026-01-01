#ifndef SEG_74HC595_H
#define SEG_74HC595_H

#include <iom16v.h>
#include "main.h"

// º¯ÊýÉùÃ÷
void DigitalTube_Init(void);
void DigitalTube_DisplayNumber(uint32_t number);
//void DigitalTube_DisplayFloat(float number, uint8_t decimal_places);
void DigitalTube_Clear(void);
void DigitalTube_Update(void);
void DigitalTube_Test(void);
void delay_cycles(uint32_t us);
#endif