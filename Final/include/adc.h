#ifndef ADC_H
#define ADC_H

#include <iom16v.h>
#include "main.h"
#include "LCD_1602.h"
#include <stdio.h>
#include <math.h>

// ADC通道定义
#define ADC_CH4 0
#define ADC_CH5 1

// 参考电压定义 (AVCC=3.0V)
#define ADC_REF_VOLTAGE 3000  // 3.0V，单位毫伏

// 缓冲区大小
#define ADC_BUFFER_SIZE 16

// 全局变量声明
extern  uint16_t adc_buffer_4[ADC_BUFFER_SIZE];
extern  uint16_t adc_buffer_5[ADC_BUFFER_SIZE];
extern  uint8_t adc_buffer_index;
extern  uint8_t adc_ready;
extern  uint8_t current_channel;

// 函数声明
void ADC_Dual_Init(void);
void ADC_StartDualConversion(void);
void ADC_StopDualConversion(void);
uint8_t ADC_DataReady(void);
uint16_t ADC_GetAverage_4(void);
uint16_t ADC_GetAverage_5(void);
uint32_t ADC_Voltage_mV(uint32_t adc_value);
void ADC_Display_v(uint8_t hang,uint32_t voltage_mv);
void ADC_Display_t(uint8_t hang,float voltage_mv);
void ADC_Dual_Display(void);
float voltage_to_temperature(float voltage_mV);
float get_temp(void);
uint16_t get_light(void);

#endif






