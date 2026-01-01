#ifndef TIMER0_H
#define TIMER0_H

#include <iom16v.h>
#include "main.h"

/* º¯ÊıÉùÃ÷ */
void Timer0_Init(void);
unsigned long Timer0_GetMillis(void);
void Timer0_DelayMs(unsigned int ms);

#endif