#ifndef PWM_H
#define PWM_H

#include <iom16v.h>
#include"main.h"

// º¯ÊýÉùÃ÷
void PWM_Init(void);
//void PWM_SetFrequency(uint16_t frequency);
void PWM_SetDutyCycle(uint8_t duty_cycle);

#endif