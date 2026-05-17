#include <reg51.h>

sbit LED = P1^0;

void delay_ms(unsigned int ms)
{
    unsigned int i, j;
    for(i = ms; i > 0; i--)
        for(j = 110; j > 0; j--);
}

void main(void)
{
    while(1)
    {
        LED = 0;
        delay_ms(500);
        LED = 1;
        delay_ms(500);
    }
}