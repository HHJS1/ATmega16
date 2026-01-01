#include <iom16v.h>
#include"main.h"
#include "shurubuhuo.h"
#include "seg_74hc595.h"

void Display_Frequency(void) {
    if(InputCapture_IsNewDataAvailable()) {
		uint32_t measured_freq = 0;								  
        measured_freq = InputCapture_GetFrequency()*10;
		LCD_Display(1,measured_freq); 
		DigitalTube_DisplayNumber(measured_freq);
    }
	
}



int main(void) {
	
	InputCapture_Init();
	DigitalTube_Init();
	
    while(1) {
	
	Display_Frequency();
	
	//Display();
	DigitalTube_Update();
	delay_cycles(100);
	     
    }

    return 0;
}

