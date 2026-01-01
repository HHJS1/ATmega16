CC = iccavr
LIB = ilibw
CFLAGS =  -IF:\daima\AVR\ATmega16\ADC -IF:\iccv7avr\include -e -D__ICC_VERSION=722 -DATMega16  -l -g -MLongJump -MHasMul -MEnhanced 
ASFLAGS = $(CFLAGS) 
LFLAGS =  -LF:\iccv7avr\lib -g -e:0x4000 -ucrtatmega.o -bfunc_lit:0x54.0x4000 -dram_end:0x45f -bdata:0x60.0x45f -dhwstk_size:30 -beeprom:0.512 -fihx_coff -S2
FILES = adc.o main.o LCD_1602.o 

ADC:	$(FILES)
	$(CC) -o ADC $(LFLAGS) @ADC.lk   -lcatmega
adc.o: .\adc.h F:\iccv7avr\include\iom16v.h .\main.h F:\iccv7avr\include\AVRdef.h .\LCD_1602.h
adc.o:	adc.c
	$(CC) -c $(CFLAGS) adc.c
main.o: F:\iccv7avr\include\iom16v.h .\main.h F:\iccv7avr\include\AVRdef.h .\adc.h .\LCD_1602.h
main.o:	main.c
	$(CC) -c $(CFLAGS) main.c
LCD_1602.o: .\LCD_1602.h F:\iccv7avr\include\iom16v.h
LCD_1602.o:	LCD_1602.c
	$(CC) -c $(CFLAGS) LCD_1602.c
