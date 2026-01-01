NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0054   0074 =    116. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __idata_start
       00C8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00C8   0948 =   2376. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0064  __start
       0064  __text_start
       0086  _exit
       0087  _ADC_Dual_Init
       00BB  _ADC_StartDualConversion
       00C9  _ADC_StopDualConversion
       00CB  _ADC_DataReady
       00D6  _ADC_GetAverage_6
       0106  _ADC_GetAverage_7
       0136  _ADC_Voltage_mV
       0153  _ADC_Display
       0214  _ADC_Dual_Display
       0241  _adc_isr
       028F  _main
       0298  _s_ms
       02A1  _busy
       02CC  _writecom
       02E8  _LcdInit
       031C  _writedata
       0338  _readdata
       035E  _WriteCGRAM
       0377  _WriteMenu
       03A8  _WriteNum
       03BF  _WriteChar
       03F1  push_arg4
       03F3  push_arg2
       03F6  div32u
       03F8  mod32u
       03FC  div32s
       03FE  mod32s
       042A  long_div_prolog
       043D  long_div_epilog
       044D  tst_R16_R19
       0452  tst_R24_R27
       0457  neg_R24_R27
       0460  empy32u
       0460  empy32s
       0494  pop_xgset003C
       0499  push_xgsetF0FC
       049B  push_xgset30FC
       049D  push_xgset00FC
       049F  push_xgset003C
       04A4  push_xgsetF000
       04A9  pop_xgsetF000
       04AE  push_xgsetF00C
       04B5  pop_xgsetF00C
       04BC  push_xgsetF03C
       04C5  pop_xgsetF03C
       04CE  neg32
       04D7  long_prolog
       04E5  long_epilog
       04F0  tstzero1
       04F6  tstzero2
       04FC  lsr32
       0508  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0060   0074 =    116. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0060  _adc_buffer_6
       0060  __data_start
       0080  _adc_buffer_7
       00A0  _adc_buffer_index
       00A1  _adc_ready
       00A2  _current_channel
       00A3  _adc_0
       00B1  _adc_1
       00BF  _ASCII
       00CF  _disbuf
       00D4  __data_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   003C =     60. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

F:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
adc.o	[ adc.c ]
main.o	[ main.c ]
LCD_1602.o	[ LCD_1602.c ]
<library>	[ asave.s, div32.s, emul32.s, gpop2.s, gpush.s, gpushy.s, gpushz.s, gpushb.s, lneg.s, longutil.s, lsr32.s ]


User Global Definitions

ram_end = 0x45f
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x54
data = 0x60
eeprom:0.512

