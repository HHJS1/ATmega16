CC = iccavr
LIB = ilibw
CFLAGS =  -IF:\daima\AVR\ATmega16\Final -IF:\iccv7avr\include -e -D__ICC_VERSION=722 -DATMega16  -l -g -MLongJump -MHasMul -MEnhanced 
ASFLAGS = $(CFLAGS) 
LFLAGS =  -LF:\iccv7avr\lib -g -e:0x4000 -ucrtatmega.o -bfunc_lit:0x54.0x4000 -dram_end:0x45f -bdata:0x60.0x45f -dhwstk_size:30 -beeprom:0.512 -fihx_coff -S2
FILES = key.o main.o PWM.o 

FINAL:	$(FILES)
	$(CC) -o FINAL $(LFLAGS) @FINAL.lk   -lcatmega
key.o: .\key.h F:\iccv7avr\include\iom16v.h .\main.h .\..\..\..\..\iccv7avr\include\AVRdef.h
key.o:	key.c
	$(CC) -c $(CFLAGS) key.c
main.o: F:\iccv7avr\include\iom16v.h .\main.h .\PWM.h .\key.h
main.o:	main.c
	$(CC) -c $(CFLAGS) main.c
PWM.o: .\PWM.h F:\iccv7avr\include\iom16v.h .\main.h
PWM.o:	PWM.c
	$(CC) -c $(CFLAGS) PWM.c
