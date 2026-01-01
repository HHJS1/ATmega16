#include <iom16v.h>
#include"main.h"
#include "PWM.h"
#include "key.h"

uint32_t fre = 2000;
uint8_t duty = 20;
void LED_change(void){
	 if(KEY_IsPressed())
	{
	 	duty = 30*get_LED_strength(); 
     	PWM_SetDutyCycle(duty);
	}
}
int main(void) {

    KEY_Init();
    PWM_Init();
	
	PWM_SetFrequency(fre);  
    PWM_SetDutyCycle(duty);
	 
	 
    while(1) {
	    LED_change();
    }

    return 0;
}

