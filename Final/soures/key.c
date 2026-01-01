#include "key.h"
#include "AVRdef.h" 


// 全局变量 - 按键按下标志
uint8_t key_pressed = 0;
uint8_t LED_strength = 1;
// 按键初始化
void KEY_Init(void) {

	CLI();     //关闭所有中断
    // 设置按键引脚为输入，启用内部上拉电阻
    KEY_DDR &= ~(1 << KEY_BIT);
    KEY_PORT |= (1 << KEY_BIT);
    
    // 配置外部中断0为下降沿触发（按键按下）
    MCUCR |= (1 << ISC01);
    MCUCR &= ~(1 << ISC00);
    
    // 使能外部中断0
    GICR |= (1 << INT0);
    SEI();   //打开全局中断
    // 初始化状态
    key_pressed = 0;
}

// 外部中断0服务程序 - 按键按下时触发
/*#pragma vector=INT0_vect
__interrupt void INT0_ISR(void) {
    // 设置按键按下标志
    key_pressed = 1;
}
*/

#pragma interrupt_handler int0_isr: 2
void int0_isr(void) {
    // 设置按键按下标志
    key_pressed = 1;
}

// 检查按键是否按下（非阻塞）
uint8_t KEY_IsPressed(void) {
    if (key_pressed) {
        key_pressed = 0;  // 清除标志
		LED_strength++;
		if(LED_strength==4)
		{
			LED_strength=0;		
		}
        return 1;
    }
    return 0;
}
uint8_t get_LED_strength(void)
{
 	return 	LED_strength;
}
// 等待按键按下（阻塞）
void KEY_WaitForPress(void) {
    // 等待按键按下标志
    while (!key_pressed) {
        // 空循环等待
    }
    key_pressed = 0;  // 清除标志
}