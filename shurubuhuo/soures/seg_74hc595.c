#include "seg_74hc595.h"

// 74HC595 引脚定义
#define sclk PB1
#define ds PB2
#define ST_CP PB3

// 共阳极数码管段码表 (0-9, A-F, 小数点, 灭)
// 段码顺序: DP G F E D C B A (共阳极，1点亮)
const uint8_t segment_codes[] = {
    0xC0, // 0 - 11000000
    0xF9, // 1 - 11111001
    0xA4, // 2 - 10100100
    0xB0, // 3 - 10110000
    0x99, // 4 - 10011001
    0x92, // 5 - 10010010
    0x82, // 6 - 10000010
    0xF8, // 7 - 11111000
    0x80, // 8 - 10000000
    0x90, // 9 - 10010000
    0x88, // A - 10001000
    0x83, // b - 10000011
    0xC6, // C - 11000110
    0xA1, // d - 10100001
    0x86, // E - 10000110
    0x8E, // F - 10001110
    0xFF  // 灭 - 11111111
};

// 四位共阳数码管位选码 (共阳极，高电平选中)
const uint8_t digit_select[] = {
    0x01, // 第1位 - 00001000
    0x02, // 第2位 - 00000100
    0x04, // 第3位 - 00000010
    0x08  // 第4位 - 00000001
};


void delay_cycles(uint32_t us)
{
 	 uint32_t t=us;
 	 while(t--){
	 	//t--;
	 }
}

// 显示缓冲区
uint8_t display_buffer[4] = {0};

void DigitalTube_Init(void) {
    // 设置74HC595控制引脚为输出
   	DDRB = 0xff;
    
    // 初始状态：所有引脚置低
    PORTB = 0x00;
    
    // 清空显示缓冲区
    DigitalTube_Clear();
}

// 向74HC595发送一个字节
void HC595_SendByte(uint8_t data) {
    int8_t i;
    
    for (i = 0; i < 8; i++) {
        // 设置数据位
        if (data & 0x80) {
            PORTB |= (1 << ds);
        } else {
            PORTB &= ~(1 << ds);
        }
        
        // 时钟上升沿
        PORTB |= (1 << sclk);
        delay_cycles(1);  // 短暂延时
        PORTB &= ~(1 << sclk);
        delay_cycles(1);
 
        data <<= 1;  // 左移一位
    }
}

// 更新数码管显示（需要定时调用）
void DigitalTube_Update(void) {
    static uint8_t current_digit = 0;
    
    // 发送段码（先发送段码，控制显示什么数字）
    HC595_SendByte(display_buffer[current_digit]);
    
    // 发送位选码（后发送位选，控制哪个数码管亮）
    HC595_SendByte(digit_select[current_digit]);
    
    // 锁存输出
    PORTB |= (1 << ST_CP);
    delay_cycles(1);
    PORTB &= ~(1 << ST_CP);
    
    // 移动到下一位
    current_digit++;
    if (current_digit >= 4) {
        current_digit = 0;
    }
}

// 显示整数（0-9999）
void DigitalTube_DisplayNumber(uint32_t number) {
    int8_t i;
    uint8_t digit;
    uint8_t leading_zero = 1;  // 前导零标志
    
    // 限制数字范围
    if (number > 9999) {
        number = 9999;
    }
    
    // 清空显示缓冲区
	/*
    for (i = 0; i < 4; i++) {
        display_buffer[i] = segment_codes[16];  // 显示空
    }
    
    // 处理0特殊情况
    if (number == 0) {
        display_buffer[3] = segment_codes[0];
        return;
    }
    */
    // 从最低位开始填充
    for (i = 3; i >= 0; i--) {
        digit = number % 10;
        number /= 10;
        
        // 如果还有数字或者遇到非零数字，则显示
        if (number > 0 || digit > 0 || !leading_zero) {
            display_buffer[i] = segment_codes[digit];
            leading_zero = 0;  // 遇到非零数字后，后续的0都要显示
        }
        
        if (number == 0 && digit == 0 && leading_zero) {
            break;  // 前导零，不显示
        }
    }
}

// 显示浮点数


// 显示带符号整数


// 清空显示
void DigitalTube_Clear(void) {
    uint8_t i;
    for (i = 0; i < 4; i++) {
        display_buffer[i] = segment_codes[16];  // 全部显示空
    }
}

// 测试函数 - 显示滚动数字
