NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0054   0044 =     68. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __idata_start
       0098  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   0098   0B8C =   2956. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       004C  __start
       004C  __text_start
       006E  _exit
       006F  _s_ms
       0078  _busy
       00A3  _writecom
       00BF  _LcdInit
       00F3  _writedata
       010F  _readdata
       0135  _WriteCGRAM
       014E  _WriteMenu
       017F  _WriteNum
       0196  _WriteChar
       01C8  _Display_Frequency
       01F6  _main
       0206  _InputCapture_Init
       023F  _LCD_Display
       0304  _timer1_capt_isr
       03A9  _timer1_ovf_isr
       03B7  _InputCapture_GetFrequency
       03EF  _InputCapture_IsNewDataAvailable
       03F2  _delay_cycles
       0421  _DigitalTube_Init
       0426  _HC595_SendByte
       0443  _DigitalTube_Update
       0467  _DigitalTube_DisplayNumber
       04DA  _DigitalTube_Clear
       04E9  push_arg4
       04EB  push_arg2
       04EE  div32u
       04F0  mod32u
       04F4  div32s
       04F6  mod32s
       0522  long_div_prolog
       0535  long_div_epilog
       0545  tst_R16_R19
       054A  tst_R24_R27
       054F  neg_R24_R27
       0558  empy32s
       0558  empy32u
       058C  pop_xgsetF0FC
       0597  push_xgsetF0FC
       0599  push_xgset30FC
       059B  push_xgset00FC
       059D  push_xgset003C
       05A2  push_xgsetF000
       05A7  pop_xgsetF000
       05AC  push_xgsetF00C
       05B3  pop_xgsetF00C
       05BA  push_xgsetF03C
       05C3  pop_xgsetF03C
       05CC  neg32
       05D5  long_prolog
       05E3  long_epilog
       05EE  tstzero1
       05F4  tstzero2
       05FA  asgnblk
       0612  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0060   0044 =     68. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0060  __data_start
       0060  _capture_start
       0062  _capture_end
       0064  _signal_period
       0068  _new_data_available
       0069  _overflow_count
       006A  _fre_1
       0076  _ASCII
       008A  _segment_codes
       009B  _digit_select
       009F  _display_buffer
       00A3  seg_74hc595.c:current_digit
       00A4  __data_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0024 =     36. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

F:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
LCD_1602.o	[ LCD_1602.c ]
main.o	[ main.c ]
shurubuhuo.o	[ shurubuhuo.c ]
seg_74hc595.o	[ seg_74hc595.c ]
<library>	[ asave.s, div32.s, emul32.s, gpop5.s, gpush.s, gpushy.s, gpushz.s, gpushb.s, lneg.s, longutil.s, struct.s ]


User Global Definitions

ram_end = 0x45f
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x54
data = 0x60
eeprom:0.512

