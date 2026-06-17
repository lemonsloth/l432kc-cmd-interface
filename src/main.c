#include <stdio.h>
#include "main.h"

/**
 *  @brief  Reset_Handler is expecting _init() in startup_stm32l432xx.S.
 * This function does not exist anywhere else since we are using
 * the optimzation flag --specs=nosys.specs in the Makefile. This
 * function exists here temporarily until more stub functions needed.
*/
void _init(void) {}

int main(void)
{
    if(!UART_SETUP(0, 9600, 0))
        return -1;
    
    while(1);
}