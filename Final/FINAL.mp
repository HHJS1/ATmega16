NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   0054   0054 =     84. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __lit_start
       00A8  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   00A8   00B3 =    179. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00A8  __idata_start
       015B  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   015C   21EE =   8686. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00AE  __text_start
       00AE  __start
       00D0  _exit
       00D1  _ADC_Dual_Init
       010B  _ADC_StartDualConversion
       0118  _ADC_StopDualConversion
       011A  _ADC_DataReady
       0125  _ADC_GetAverage_4
       0155  _ADC_GetAverage_5
       0185  _ADC_Voltage_mV
       01A2  _voltage_to_temperature
       029E  _ADC_Display_v
       035F  _ADC_Display_t
       0457  _ADC_Dual_Display
       0484  _get_temp
       0493  _get_light
       049F  _adc_isr
       04EC  _KEY_Init
       04FD  _int0_isr
       0507  _KEY_IsPressed
       051B  _get_LED_strength
       051E  _KEY_WaitForPress
       0526  _delay_ms
       053C  _LED_change
       054C  _Display_Frequency
       055B  _System_Init
       056D  _main
       0597  _timer0_ovf_isr
       05A0  _PWM_Init
       05A8  _PWM_SetDutyCycle
       05CA  _s_ms
       05D3  _busy
       05FE  _writecom
       061A  _LcdInit
       064E  _writedata
       066A  _readdata
       0690  _WriteCGRAM
       06A9  _WriteMenu
       06DA  _WriteNum
       06F1  _WriteChar
       0723  _delay_cycles
       0752  _DigitalTube_Init
       0757  _HC595_SendByte
       0774  _DigitalTube_Update
       0798  _DigitalTube_DisplayNumber
       080B  _DigitalTube_Clear
       081A  _InputCapture_Init
       0840  _timer1_capt_isr
       08F3  _timer1_ovf_isr
       0901  _InputCapture_GetFrequency
       0939  _InputCapture_IsNewDataAvailable
       093C  _UART_Init
       0978  _UART_TransmitByte
       097C  _UART_ReceiveByte
       0982  _UART_TransmitString
       0992  _UART_SendUint16
       099F  _UART_SendInt16
       09AE  _TemperatureToInt
       0A0D  _IntToTemperature
       0A24  _LimitFrequency
       0A2C  _LimitTemperature
       0A3B  _LimitLightVoltage
       0A43  _CalculateChecksum
       0A58  _UART_SendFrame
       0A92  _UART_SendUintAsString
       0ACB  _UART_Process
       0AF9  _Timer0_Init
       0B0A  _Timer0_GetMillis
       0B23  _Timer0_DelayMs
       0B43  push_arg4
       0B45  push_arg2
       0B48  mod16u
       0B4A  div16u
       0B4B  xdiv16u
       0B64  div32u
       0B66  mod32u
       0B6A  div32s
       0B6C  mod32s
       0B98  long_div_prolog
       0BAB  long_div_epilog
       0BBB  tst_R16_R19
       0BC0  tst_R24_R27
       0BC5  neg_R24_R27
       0BCE  empy16s
       0BDE  empy32s
       0BDE  empy32u
       0C12  pop_xgset003C
       0C17  pop_xgsetF0FC
       0C22  push_xgsetF0FC
       0C24  push_xgset30FC
       0C26  push_xgset00FC
       0C28  push_xgset003C
       0C2D  push_xgset300C
       0C32  pop_xgset300C
       0C37  push_xgsetF000
       0C3C  pop_xgsetF000
       0C41  push_xgsetF00C
       0C48  pop_xgsetF00C
       0C4F  push_xgsetF03C
       0C58  pop_xgsetF03C
       0C61  neg32
       0C6A  long_prolog
       0C78  long_epilog
       0C83  tstzero1
       0C89  tstzero2
       0C8F  lpm32
       0CA3  lsl32
       0CAF  lsr32
       0CBB  fpsub
       0CBD  fpadd
       0CBE  fpadd_alt
       0D25  fpadd1
       0D2F  fpadd1x
       0D3C  fpadd2
       0D47  fpadd2x
       0D55  fpsub1
       0D5F  fpsub2
       0D6A  fpint
       0D9C  uint2fp
       0D9E  int2fp
       0DA7  ulong2fp
       0DA9  long2fp
       0DC0  fpdiv1
       0DC9  fpdiv2
       0DD3  fpdiv1x
       0DDF  fpdiv2x
       0E5A  fpmul
       0EA4  fpmul1
       0EAE  fpmul2
       0EB9  unpacks
       0EC1  tstR16_R19
       0EC9  unpacku
       0EE2  normalize_and_pack
       0F17  pack
       0F27  saveFPRegs
       0F36  restoreFPRegs
       0F45  fpmule
       0F98  fpmule1
       0FA2  fpmule1x
       0FAF  fpcmp
       0FBC  fpcmp1
       0FC7  fpcmp2
       0FD3  fpneg
       0FDB  _frexpf
       104D  _sqrtf
       11A5  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0060   00B3 =    179. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0060  __data_start
       0060  _adc_buffer_4
       0080  _adc_buffer_5
       00A0  _adc_buffer_index
       00A1  _adc_ready
       00A2  _current_channel
       00A3  _adc_0
       00B1  _adc_1
       00C0  _ASCII
       00D1  _disbuf
       00D6  _key_pressed
       00D7  _LED_strength
       00D8  _duty
       00D9  _measured_freq
       00DB  _segment_codes
       00EC  _digit_select
       00F0  _display_buffer
       00F4  seg_74hc595.c:current_digit
       00F5  _capture_start
       00F7  _capture_end
       00F9  _signal_period
       00FD  _new_data_available
       00FE  _overflow_count
       00FF  _fre_1
       010B  _uart_tx_busy
       010C  _uart_rx_index
       010D  uart.c:uart_counter
       010F  _timer0_millis
       0113  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0113   0022 =     34. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0113  _uart_rx_buffer
       0113  __bss_start
       0133  _errno
       0135  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   003C =     60. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

F:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
adc.o	[ adc.c ]
key.o	[ key.c ]
main.o	[ main.c ]
PWM.o	[ PWM.c ]
LCD_1602.o	[ LCD_1602.c ]
seg_74hc595.o	[ seg_74hc595.c ]
shurubuhuo.o	[ shurubuhuo.c ]
uart.o	[ uart.c ]
timer0.o	[ timer0.c ]
<library>	[ asave.s, div16u.s, div32.s, emul16s.s, emul32.s, gpop2.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s ]
[ gpushb.s, lneg.s, longutil.s, lpm32.s, lsl32.s, lsr32.s, fpadd.s, fpadd1.s, fpadd1x.s, fpadd2.s, fpadd2x.s ]
[ fpsub1.s, fpsub2.s, fpint.s, int2fp.s, fpdiv_new.s, fpmulnew.s, fpmul1.s, fpmul2.s, fputil.s, fpmule.s ]
[ fpmule1.s, fpmule1x.s, fpcmp.s, fpcmp1.s, fpcmp2.s, fpneg.s, frexpf.s, sqrtf.s, errno.s ]

User Global Definitions

ram_end = 0x45f
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x54
data = 0x60
eeprom:0.512

