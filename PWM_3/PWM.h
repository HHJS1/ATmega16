#ifndef PWM_H
#define PWM_H

#include <iom16v.h>

typedef unsigned char uint8_t;
typedef unsigned short uint16_t;
typedef unsigned long uint32_t;

// º¯ÊıÉùÃ÷
void PWM_Init(void);
void PWM_SetFrequency(uint16_t frequency);
void PWM_SetDutyCycle(uint8_t duty_cycle);

#endif