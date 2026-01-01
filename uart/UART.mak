CC = iccavr
LIB = ilibw
CFLAGS =  -IF:\daima\AVR\ATmega16\uart\include -IC:\WinAVR-20100110\avr\include -e -D__ICC_VERSION=722 -D_EE_EXTIO -DATMega1280  -l -g -MLongJump -MHasMul -MEnhanced -Wf-use_elpm 
ASFLAGS = $(CFLAGS) 
LFLAGS =  -LC:\WinAVR-20100110\lib -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0xe4.0x20000 -dram_end:0x21ff -bdata:0x200.0x21ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -S2
FILES = main.o uart.o 

UART:	$(FILES)
	$(CC) -o UART $(LFLAGS) @UART.lk   -lcatm128
main.o: F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h .\include\uart.h
main.o:	soures\main.c
	$(CC) -c $(CFLAGS) soures\main.c
uart.o: .\include\uart.h F:\iccv7avr\include\iom16v.h .\include\main.h F:\iccv7avr\include\AVRdef.h
uart.o:	soures\uart.c
	$(CC) -c $(CFLAGS) soures\uart.c
