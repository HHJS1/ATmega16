NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0054   0007 =      7. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __idata_start
       005B  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   005C   03B6 =    950. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       002E  __text_start
       002E  __start
       0050  _exit
       0051  _KEY_Init
       0062  _int0_isr
       006C  _KEY_IsPressed
       0080  _get_LED_strength
       0083  _KEY_WaitForPress
       008B  _LED_change
       009B  _main
       00AD  _PWM_Init
       00B8  _PWM_SetFrequency
       00F3  _PWM_SetDutyCycle
       012F  div32u
       0131  mod32u
       0135  div32s
       0137  mod32s
       0163  long_div_prolog
       0176  long_div_epilog
       0186  tst_R16_R19
       018B  tst_R24_R27
       0190  neg_R24_R27
       0199  empy32u
       0199  empy32s
       01CD  push_xgsetF00C
       01D4  pop_xgsetF00C
       01DB  neg32
       01E4  long_prolog
       01F2  long_epilog
       01FD  tstzero1
       0203  tstzero2
       0209  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0060   0007 =      7. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0060  __data_start
       0060  _key_pressed
       0061  _LED_strength
       0062  _fre
       0066  _duty
       0067  __data_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0008 =      8. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

F:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
key.o	[ key.c ]
main.o	[ main.c ]
PWM.o	[ PWM.c ]
<library>	[ div32.s, emul32.s, gpushz.s, lneg.s, longutil.s ]

User Global Definitions

ram_end = 0x45f
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x54
data = 0x60
eeprom:0.512

