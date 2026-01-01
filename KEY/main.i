#line 7 "F:\daima\AVR\ATmega16\KEY\key.h"
typedef unsigned char uint8_t;
typedef unsigned short uint16_t;
typedef unsigned long uint32_t;










void KEY_Init(void);
uint8_t KEY_IsPressed(void);
void KEY_WaitForPress(void);

#line 5 "F:\daima\AVR\ATmega16\KEY\main.c"
void delay_ms(uint16_t ms) {
 while(ms--) {
 for(uint16_t i = 0; i < 4000; i++);
 }
}

int main(void) {

 (*(volatile unsigned char *)0x37) = 0xFF; 
 (*(volatile unsigned char *)0x38) = 0x00; 


 KEY_Init();


 __enable_interrupt();

 uint8_t led_state = 0;

 while(1) {

 if (KEY_IsPressed()) {

 led_state = !led_state;
 if (led_state) {
 (*(volatile unsigned char *)0x38) = 0xFF; 
 } else {
 (*(volatile unsigned char *)0x38) = 0x00; 
 }
 }


 delay_ms(10); 
 }

 return 0;
}
