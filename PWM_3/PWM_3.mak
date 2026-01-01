CC = iccavr
LIB = ilibw
CFLAGS =  -IF:\iccv7avr\include -IF:\daima\AVR\ATmega16\PWM_3 -e -D__ICC_VERSION=722 -DATMega16  -l -g -MLongJump -MHasMul -MEnhanced 
ASFLAGS = $(CFLAGS) 
LFLAGS =  -LF:\iccv7avr\lib -g -e:0x4000 -ucrtatmega.o -bfunc_lit:0x54.0x4000 -dram_end:0x45f -bdata:0x60.0x45f -dhwstk_size:30 -beeprom:0.512 -fihx_coff -S2
FILES = PWM_3.o PWM.o 

PWM_3:	$(FILES)
	$(CC) -o PWM_3 $(LFLAGS) @PWM_3.lk   -llpatmega -lcatmega
PWM_3.o: F:\iccv7avr\include\iom16v.h .\PWM.h
PWM_3.o:	PWM_3.c
	$(CC) -c $(CFLAGS) PWM_3.c
PWM.o: .\PWM.h F:\iccv7avr\include\iom16v.h
PWM.o:	PWM.c
	$(CC) -c $(CFLAGS) PWM.c
