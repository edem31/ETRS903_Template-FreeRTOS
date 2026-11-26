#include <stdint.h>
#include <stm32f446xx.h>
#include <stdio.h>
#include "main.h"
#include "gpio.h"
#include "usart.h"
#include "timer.h"
#include "util.h"
#include "FreeRTOS.h"
#include "task.h"

TickType_t xTicks;

//Declaration d'un canal pour écrire
traceString uart2Event;


//task1
void task1_Handler( void * pvParameters){
	configASSERT( ( ( uint32_t ) pvParameters ) == 1 );

	for( ;; )
	{
		vTaskDelay(pdMS_TO_TICKS(5));
		GPIOA->ODR ^= 1<<5;

		vTracePrint(uart2Event, "Ticks start Uart2 transmit");
		printf("Hello\r\n");
		vTracePrintF(uart2Event, "Ticks end Uart2 transmit");
	}
}

void task2_Handler( void * pvParameters){
	configASSERT( ( ( uint32_t ) pvParameters ) == 1 );

	for( ;; )
	{
		vTaskDelay(pdMS_TO_TICKS(10));
		GPIOA->ODR ^= 1<<5;

		vTracePrintF(uart2Event, "Ticks start Uart2 transmit");
		printf("Bye\r\n");
		vTracePrintF(uart2Event, "Ticks end Uart2 transmit");
	}
}

int main(void)
{
	FPU_Init();
	GPIO_Init();
	USART2_Init();
	//	SYSTICK_Init();
	TIM2TICK_Init();

	vTraceEnable(TRC_START);

	//initialisation d'un canal
	uart2Event = xTraceRegisterString("UART2");

	//taskCreate /////////////////////////////////////
	TaskHandle_t task1_Handle = NULL;

	BaseType_t xReturned = xTaskCreate(
			task1_Handler,
			"Task1",
			256,
			(void *)1,
			2,
			&task1_Handle
	);

	if( xReturned == pdFAIL )
	{
		vTaskDelete(task1_Handle);
		printf("task creation failed");
	}

	//taskCreate /////////////////////////////////////
		TaskHandle_t task2_Handle = NULL;

		xReturned = xTaskCreate(
				task2_Handler,
				"Task2",
				256,
				(void *)1,
				2,
				&task2_Handle
		);

		if( xReturned == pdFAIL )
		{
			vTaskDelete(task2_Handle);
			printf("task creation failed");
		}

	vTaskStartScheduler();

	while(1){

	}
}

