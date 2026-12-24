#ifndef STM32F466XX_H
#define STM32F466XX_H

#include <stdint.h>

//--GPIO Register Structure--//

/* Peripheral Bus Base Addresses */

#define AHB1PERIPH_BASE   0x40020000UL

/* GPIO Peripheral Base Addresses */

#define GPIOA_BASE (AHB1PERIPH_BASE + 0x0000UL)
#define GPIOB_BASE (AHB1PERIPH_BASE + 0x0400UL)
#define GPIOC_BASE (AHB1PERIPH_BASE + 0x0800UL)
#define GPIOD_BASE (AHB1PERIPH_BASE + 0x0C00UL)
#define GPIOE_BASE (AHB1PERIPH_BASE + 0x1000UL)

typedef struct
{
    volatile uint32_t MODER;     
    volatile uint32_t OTYPER;   
    volatile uint32_t OSPEEDR;   
    volatile uint32_t PUPDR;     
    volatile uint32_t IDR;      
    volatile uint32_t ODR;      
    volatile uint32_t BSRR;      
    volatile uint32_t LCKR;      
    volatile uint32_t AFR[2];    

} GPIO_TypeDef;




//--RCC Register Structure--//

#define RCC_BASE 0x40023800UL

#define RCC ((RCC_TypeDef *) RCC_BASE)

typedef struct
{
    volatile uint32_t CR;          
    volatile uint32_t PLLCFGR;     
    volatile uint32_t CFGR;       
    volatile uint32_t CIR;         
    volatile uint32_t AHB1RSTR;    
    volatile uint32_t AHB2RSTR;   
    volatile uint32_t AHB3RSTR;   
    uint32_t RESERVED0;           
    volatile uint32_t APB1RSTR;   
    volatile uint32_t APB2RSTR;    
    uint32_t RESERVED1[2];         
    volatile uint32_t AHB1ENR;    
    volatile uint32_t AHB2ENR;    
    volatile uint32_t AHB3ENR;     
    uint32_t RESERVED2;           
    volatile uint32_t APB1ENR;     
    volatile uint32_t APB2ENR;    
} RCC_TypeDef;







#endif