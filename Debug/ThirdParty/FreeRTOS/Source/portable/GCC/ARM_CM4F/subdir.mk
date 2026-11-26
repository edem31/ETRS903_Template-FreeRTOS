################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/port.c 

OBJS += \
./ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/port.o 

C_DEPS += \
./ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/port.d 


# Each subdirectory must supply rules for building sources it contributes
ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/%.o ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/%.su ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/%.cyclo: ../ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/%.c ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DSTM32 -DSTM32F4 -DSTM32F446RETx -c -I../Inc -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/Drivers/CMSIS/Device/ST/STM32F4xx/Include" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/Drivers/CMSIS/Include" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/ThirdParty/FreeRTOS/Source/include" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/ThirdParty/traceanalyser/Inc/config" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/ThirdParty/traceanalyser/Inc/include" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-ThirdParty-2f-FreeRTOS-2f-Source-2f-portable-2f-GCC-2f-ARM_CM4F

clean-ThirdParty-2f-FreeRTOS-2f-Source-2f-portable-2f-GCC-2f-ARM_CM4F:
	-$(RM) ./ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/port.cyclo ./ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/port.d ./ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/port.o ./ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F/port.su

.PHONY: clean-ThirdParty-2f-FreeRTOS-2f-Source-2f-portable-2f-GCC-2f-ARM_CM4F

