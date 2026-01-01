#include "PWM.h"

// 假设主频为16MHz
#define F_CPU 16000000UL

// 固定10kHz频率配置
// 对于4MHz主频，使用预分频1，OCR2 = 39
// 频率 = F_CPU / (预分频 * (OCR2 + 1)) = 4000000 / (1 * (39 + 1)) = 100000Hz = 100kHz
// 但实际需要10kHz，所以使用预分频10，但定时器2没有预分频10，我们使用预分频8
// 频率 = 4000000 / (8 * (49 + 1)) = 4000000 / 400 = 10000Hz = 10kHz
#define PWM_TOP_VALUE 249  // 固定值，确保1kHz频率

void PWM_Init(void) {
    // 设置PD7(OC2)为输出
    DDRD |= (1 << DDD7);
    PORTD &= ~(1 << PORTD7);

    // 初始化定时器2
    // 快速PWM模式，TOP=OCR2，预分频8
    // WGM21:WGM20 = 11 (快速PWM模式)
    // COM21:COM20 = 10 (非反向PWM输出)
    // CS22:CS21:CS20 = 100 (预分频64)
    TCCR2 = (1 << COM21) | (1 << WGM21) | (1 << WGM20) | (1 << CS22);

    // 设置固定频率10kHz
    OCR2 = PWM_TOP_VALUE;
    
    // 初始占空比50%
    PWM_SetDutyCycle(50);
}

void PWM_SetDutyCycle(uint8_t duty_cycle) {
    uint16_t ocr_value;
    
    // 确保占空比在0-100范围内
    if (duty_cycle > 100) {
        duty_cycle = 100;
    }
    
    // 计算OCR2的值
    // 在快速PWM模式下，占空比 = (OCR2 + 1) / (PWM_TOP_VALUE + 1)
    // 所以：OCR2 = (duty_cycle * (PWM_TOP_VALUE + 1)) / 100 - 1
    ocr_value = ((uint16_t)(PWM_TOP_VALUE + 1) * duty_cycle) / 100;
    
    // 确保计算值有效
    if (ocr_value > 0) {
        ocr_value--;  // 调整值，因为PWM从0开始计数
    }
    
    // 限制OCR2不超过PWM_TOP_VALUE
    if (ocr_value > PWM_TOP_VALUE) {
        ocr_value = PWM_TOP_VALUE;
    }
    
    OCR2 = (uint8_t)ocr_value;
}