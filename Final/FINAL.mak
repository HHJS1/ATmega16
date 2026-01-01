CC = iccavr
LIB = ilibw
CFLAGS =  -IF:\iccv7avr\include -IF:\daima\AVR\ATmega16\Final\include -e -D__ICC_VERSION=722 -DATMega16  -l -g -MLongJump -MHasMul -MEnhanced 
ASFLAGS = $(CFLAGS) 
LFLAGS =  -LF:\iccv7avr\lib -g -e:0x4000 -ucrtatmega.o -bfunc_lit:0x54.0x4000 -dram_end:0x45f -bdata:0x60.0x45f -dhwstk_size:30 -beeprom:0.512 -fihx_coff -S2
FILES = adc.o key.o main.o PWM.o LCD_1602.o seg_74hc595.o shurubuhuo.o uart.o timer0.o 

FINAL:	$(FILES)
	$(CC) -o FINAL $(LFLAGS) @FINAL.lk   -lcatmega
adc.o: .\include\adc.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h .\include\LCD_1602.h F:\iccv7avr\include\stdio.h F:\iccv7avr\include\stdarg.h F:\iccv7avr\include\_const.h F:\iccv7avr\include\math.h
adc.o:	soures\adc.c
	$(CC) -c $(CFLAGS) soures\adc.c
key.o: .\include\key.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h
key.o:	soures\key.c
	$(CC) -c $(CFLAGS) soures\key.c
main.o: F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h .\include\PWM.h .\include\key.h .\include\adc.h .\include\LCD_1602.h F:\iccv7avr\include\stdio.h F:\iccv7avr\include\stdarg.h F:\iccv7avr\include\_const.h F:\iccv7avr\include\math.h .\include\shurubuhuo.h .\include\seg_74hc595.h .\include\uart.h .\include\timer0.h
main.o:	soures\main.c
	$(CC) -c $(CFLAGS) soures\main.c
PWM.o: .\include\PWM.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h
PWM.o:	soures\PWM.c
	$(CC) -c $(CFLAGS) soures\PWM.c
LCD_1602.o: .\include\LCD_1602.h F:\iccv7avr\include\iom16v.h
LCD_1602.o:	soures\LCD_1602.c
	$(CC) -c $(CFLAGS) soures\LCD_1602.c
seg_74hc595.o: .\include\seg_74hc595.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h
seg_74hc595.o:	..\shurubuhuo\soures\seg_74hc595.c
	$(CC) -c $(CFLAGS) ..\shurubuhuo\soures\seg_74hc595.c
shurubuhuo.o: .\include\shurubuhuo.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h .\include\LCD_1602.h
shurubuhuo.o:	..\shurubuhuo\soures\shurubuhuo.c
	$(CC) -c $(CFLAGS) ..\shurubuhuo\soures\shurubuhuo.c
uart.o: .\include\uart.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h
uart.o:	soures\uart.c
	$(CC) -c $(CFLAGS) soures\uart.c
timer0.o: .\include\timer0.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h
timer0.o:	soures\timer0.c
	$(CC) -c $(CFLAGS) soures\timer0.c
