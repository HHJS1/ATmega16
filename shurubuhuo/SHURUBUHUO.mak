CC = iccavr
LIB = ilibw
CFLAGS =  -IF:\daima\AVR\ATmega16\shurubuhuo\include -IF:\iccv7avr\include -e -D__ICC_VERSION=722 -DATMega16  -l -g -MLongJump -MHasMul -MEnhanced 
ASFLAGS = $(CFLAGS) 
LFLAGS =  -LF:\iccv7avr\lib -g -e:0x4000 -ucrtatmega.o -bfunc_lit:0x54.0x4000 -dram_end:0x45f -bdata:0x60.0x45f -dhwstk_size:30 -beeprom:0.512 -fihx_coff -S2
FILES = LCD_1602.o main.o shurubuhuo.o seg_74hc595.o 

SHURUBUHUO:	$(FILES)
	$(CC) -o SHURUBUHUO $(LFLAGS) @SHURUBUHUO.lk   -lcatmega
LCD_1602.o: .\include\LCD_1602.h F:\iccv7avr\include\iom16v.h
LCD_1602.o:	soures\LCD_1602.c
	$(CC) -c $(CFLAGS) soures\LCD_1602.c
main.o: F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h .\include\shurubuhuo.h .\include\LCD_1602.h .\include\seg_74hc595.h
main.o:	soures\main.c
	$(CC) -c $(CFLAGS) soures\main.c
shurubuhuo.o: .\include\shurubuhuo.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h .\include\LCD_1602.h
shurubuhuo.o:	soures\shurubuhuo.c
	$(CC) -c $(CFLAGS) soures\shurubuhuo.c
seg_74hc595.o: .\include\seg_74hc595.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h
seg_74hc595.o:	soures\seg_74hc595.c
	$(CC) -c $(CFLAGS) soures\seg_74hc595.c
