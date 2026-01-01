#include <iom16v.h>

typedef unsigned char uint8_t;
typedef unsigned short uint16_t;
typedef unsigned long uint32_t;
typedef char int8_t;
typedef short int16_t;
typedef long int32_t;



void init_ports(void) {
    // 明确设置PD4(OC1B)和PD5(OC1A)为输出
    DDRD |= (1 << DDD5);
    // 初始化为低电平
    PORTD &= ~(1 << PORTD5);
}

void init_PWM(void) {
    // 完全停止定时器1
    TCCR1A = 0;
    TCCR1B = 0;
    
    // 配置TCCR1A: COM1A1=1, COM1A0=0 (非反相PWM)
    // WGM11=1, WGM10=0 (与TCCR1B配合使用模式14)
    TCCR1A = (1 << COM1A1)  | (1 << WGM11);
    
    // 配置TCCR1B: WGM13=1, WGM12=1 (模式14), CS10=1 (无分频)
    TCCR1B = (1 << WGM13) | (1 << WGM12) | (1 << CS10);
    
    // 设置PWM周期 (ICR1 = TOP值)
    ICR1 = 3999;  // 
    
    // 设置初始占空比 (50%)
    OCR1A = 1999;  // OC1A占空比
}

void Set_PWM(int8_t fre,int8_t duty){

	 ICR1 = (4000/fre)-1;
	 OCR1A =  (ICR1*duty/100)-1;
	 		   
}



int main(void) {
    init_ports();
    init_PWM();
    Set_PWM(5,10);
    while(1) {
        // 主循环 - 可以在这里动态改变PWM
    }
    return 0;
}