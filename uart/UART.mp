NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             lit   00E4   0018 =     24. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00E4  __lit_start
       00FC  __lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   00FC   000E =     14. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00FC  __idata_start
       010A  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   010A   0BFE =   3070. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0085  __text_start
       0085  __start
       00A7  _exit
       00A8  _delay_ms
       00BE  _System_Init
       00C4  _main
       0122  _UART_Init
       015E  _UART_TransmitByte
       0162  _UART_ReceiveByte
       0168  _UART_TransmitString
       0178  _UART_SendUint16
       0185  _UART_SendInt16
       0194  _TemperatureToInt
       01F3  _IntToTemperature
       020A  _LimitFrequency
       0212  _LimitTemperature
       0221  _LimitLightVoltage
       0229  _CalculateChecksum
       023E  _UART_SendFrame
       0278  _UART_SendUintAsString
       02B1  _UART_Process
       02D9  push_arg4
       02DB  push_arg2
       02DE  mod16u
       02E0  div16u
       02E1  xdiv16u
       02FA  div32u
       02FC  mod32u
       0300  div32s
       0302  mod32s
       032E  long_div_prolog
       0341  long_div_epilog
       0351  tst_R16_R19
       0356  tst_R24_R27
       035B  neg_R24_R27
       0364  elpm32
       0378  empy32s
       0378  empy32u
       03AC  pop_xgsetF0FC
       03B7  push_xgsetF0FC
       03B9  push_xgset30FC
       03BB  push_xgset00FC
       03BD  push_xgset003C
       03C2  push_xgset300C
       03C7  pop_xgset300C
       03CC  push_xgsetF000
       03D1  pop_xgsetF000
       03D6  push_xgsetF00C
       03DD  pop_xgsetF00C
       03E4  neg32
       03ED  long_prolog
       03FB  long_epilog
       0406  tstzero1
       040C  tstzero2
       0412  fpsub
       0414  fpadd
       0415  fpadd_alt
       047C  fpadd2
       0487  fpsub2
       0492  fpint
       04C4  uint2fp
       04C6  int2fp
       04CF  ulong2fp
       04D1  long2fp
       04E8  fpdiv1
       04F1  fpdiv2
       04FB  fpdiv1x
       0507  fpdiv2x
       0582  unpacks
       058A  tstR16_R19
       0592  unpacku
       05AB  normalize_and_pack
       05E0  pack
       05F0  saveFPRegs
       05FF  restoreFPRegs
       060E  fpmule
       0661  fpmule1
       066B  fpcmp
       0678  fpcmp2
       0684  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0200   000E =     14. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0200  __data_start
       0200  _measured_freq
       0204  _measured_temp
       0208  _light_voltage
       020A  _uart_tx_busy
       020B  _uart_rx_index
       020C  uart.c:uart_counter
       020E  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   020E   0020 =     32. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       020E  _uart_rx_buffer
       020E  __bss_start
       022E  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

F:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
main.o	[ main.c ]
uart.o	[ uart.c ]
<library>	[ asave.s, div16u.s, div32.s, elpm32.s, emul32.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpushz.s, lneg.s ]
[ longutil.s, fpadd.s, fpadd2.s, fpsub2.s, fpint.s, int2fp.s, fpdiv_new.s, fputil.s, fpmule.s, fpmule1.s ]
[ fpcmp.s, fpcmp2.s ]

User Global Definitions

ram_end = 0x21ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0xe4
data = 0x200
eeprom:0.4096

