NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0054   0005 =      5. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __idata_start
       0059  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   005A   031A =    794. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       002D  __text_start
       002D  __start
       004F  _exit
       0050  _main
       005E  _PWM_Init
       0069  _PWM_SetFrequency
       00A4  _PWM_SetDutyCycle
       00E0  div32u
       00E2  mod32u
       00E6  div32s
       00E8  mod32s
       0114  long_div_prolog
       0127  long_div_epilog
       0137  tst_R16_R19
       013C  tst_R24_R27
       0141  neg_R24_R27
       014A  empy32s
       014A  empy32u
       017E  push_xgsetF00C
       0185  pop_xgsetF00C
       018C  neg32
       0195  long_prolog
       01A3  long_epilog
       01AE  tstzero1
       01B4  tstzero2
       01BA  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0060   0005 =      5. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0060  __data_start
       0060  _fre
       0064  _duty
       0065  __data_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

F:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
PWM_3.o	[ PWM_3.c ]
PWM.o	[ PWM.c ]
<library>	[ div32.s, emul32.s, gpushz.s, lneg.s, longutil.s ]

User Global Definitions

ram_end = 0x45f
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x54
data = 0x60
eeprom:0.512

