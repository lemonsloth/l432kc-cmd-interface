#ifndef MAIN_H
#define MAIN_H

#include <stdint.h>
#include "stm32l4xx.h"

//  #define DEBUG

static inline uint8_t UART_SETUP(uint8_t word_length, uint32_t baud_rate,  uint8_t stop_bits)
{
    static uint8_t status = 0;              /* 0: fail, 1: success */

    RCC->APB1ENR1   |= RCC_APB1ENR1_USART2EN;
    
    if(word_length > 3)
        return status;

    USART2->CR1  |= (word_length << USART_CR1_M0_Pos);
    USART2->BRR  |= (baud_rate << USART_BRR_DIV_MANTISSA_Pos);
    USART2->CR2  |= (stop_bits << USART_CR2_STOP_Pos);
    USART2->CR1  |= (1 << USART_CR1_UE);                            /* Enable USART */
    status = 1;

    return status;
}

#endif /* MAIN_H */