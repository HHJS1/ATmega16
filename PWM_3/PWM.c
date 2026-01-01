#include "PWM.h"

// 假设主频为4MHz
#define F_CPU 4000000UL

void PWM_Init(void) {
    // 设置PD5(OC1A)为输出
    DDRD |= (1 << DDD5);
    PORTD &= ~(1 << PORTD5);

    // 初始化定时器1，模式14，预分频1
    TCCR1A = (1 << COM1A1) | (1 << WGM11);
    TCCR1B = (1 << WGM13) | (1 << WGM12) | (1 << CS10);

    // 默认设置：频率1kHz，占空比50%
    PWM_SetFrequency(1000);
    PWM_SetDutyCycle(50);
}

void PWM_SetFrequency(uint16_t frequency) {
    // 计算ICR1的值：ICR1 = (F_CPU / (预分频 * frequency)) - 1
    uint32_t icr_value = (F_CPU / frequency) - 1;

    // 确保ICR1的值在16位范围内
    if (icr_value > 65535) {
        icr_value = 65535;
    }

    ICR1 = (uint16_t)icr_value;
}

void PWM_SetDutyCycle(uint8_t duty_cycle) {
    // 计算OCR1A的值：OCR1A = (ICR1 * duty_cycle) / 100
    uint32_t ocr_value = ((uint32_t)ICR1 * duty_cycle) / 100;

    // 确保OCR1A不超过ICR1
    if (ocr_value > ICR1) {
        ocr_value = ICR1;
    }

    OCR1A = (uint16_t)ocr_value;
}