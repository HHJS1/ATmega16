#include <iom16v.h>
#include "PWM.h"

uint32_t fre = 2000;
uint8_t duty = 20;

int main(void) {
    // 初始化PWM
    PWM_Init();

    // 可以改变频率和占空比
     PWM_SetFrequency(fre);  // 2kHz
     PWM_SetDutyCycle(duty);    // 25%占空比

    while(1) {
        // 主循环
    }

    return 0;
}