#ifndef UART_H
#define UART_H

#include <iom16v.h>
#include "main.h"

/* 设备ID定义 */
#define DEVICE_ID 0x01

/* 帧格式定义 */
#define FRAME_HEADER_1 0xAA
#define FRAME_HEADER_2 0x55
#define FRAME_END 0x0D  /* 回车符作为帧结束 */


/* 函数声明 */
void UART_Init(unsigned long baud_rate);
void UART_TransmitByte(unsigned char data);
unsigned char UART_ReceiveByte(void);
void UART_TransmitString(const char *str);
void UART_SendFrame(unsigned int frequency, int temperature, unsigned int light_voltage);
void UART_Process(uint16_t frequency,float temperature,uint16_t light_voltage);

/* 数据处理函数 */
int TemperatureToInt(float temp_celsius);
float IntToTemperature(int temp_int);
unsigned int LimitFrequency(unsigned int freq);
int LimitTemperature(int temp_int);
unsigned int LimitLightVoltage(unsigned int light_mv);

#endif