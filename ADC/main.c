#include<iom16v.h>
#include"main.h"
#include"adc.h"

int main(void)
{
 	ADC_Dual_Init();
	ADC_StartDualConversion();
 	while(1)
	{
	 ADC_Dual_Display();
	}

 	return 0;
}