	.module main.c
	.area text(rom, con, rel)
	.dbfile main.c
	.dbfile F:\daima\AVR\ATmega16\KEY\main.c
	.dbfunc e delay_ms _delay_ms fV
;             ms -> R0,R1
	.even
_delay_ms::
	.dbline 0 ; func end
	ret
	.dbsym l ms 0 s
	.dbend
	.dbfunc e main _main fI
	.even
_main::
	.dbline 0 ; func end
	ret
	.dbend
; #include <iom16v.h>
; #include "key.h"
; 
; // 简单的延时函数
; void delay_ms(uint16_t ms) {
;     while(ms--) {
;         for(uint16_t i = 0; i < 4000; i++);
;     }
; }
; 
; int main(void) {
;     // 初始化LED端口
;     DDRB = 0xFF;  // PORTB全部作为输出
;     PORTB = 0x00; // 初始化为低电平
;     
;     // 初始化按键
;     KEY_Init();
;     
;     // 启用全局中断
;     __enable_interrupt();
;     
;     uint8_t led_state = 0;
;     
;     while(1) {
;         // 检查按键是否按下
;         if (KEY_IsPressed()) {
;             // 按键按下，切换LED状态
;             led_state = !led_state;
;             if (led_state) {
;                 PORTB = 0xFF;  // 所有LED亮
;             } else {
;                 PORTB = 0x00;  // 所有LED灭
;             }
;         }
;         
;         // 其他任务...
;         delay_ms(10);  // 降低CPU使用率
;     }
;     
;     return 0;
; }
