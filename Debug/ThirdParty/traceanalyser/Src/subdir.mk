################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../ThirdParty/traceanalyser/Src/trcKernelPort.c \
../ThirdParty/traceanalyser/Src/trcSnapshotRecorder.c \
../ThirdParty/traceanalyser/Src/trcStreamingRecorder.c 

OBJS += \
./ThirdParty/traceanalyser/Src/trcKernelPort.o \
./ThirdParty/traceanalyser/Src/trcSnapshotRecorder.o \
./ThirdParty/traceanalyser/Src/trcStreamingRecorder.o 

C_DEPS += \
./ThirdParty/traceanalyser/Src/trcKernelPort.d \
./ThirdParty/traceanalyser/Src/trcSnapshotRecorder.d \
./ThirdParty/traceanalyser/Src/trcStreamingRecorder.d 


# Each subdirectory must supply rules for building sources it contributes
ThirdParty/traceanalyser/Src/%.o ThirdParty/traceanalyser/Src/%.su ThirdParty/traceanalyser/Src/%.cyclo: ../ThirdParty/traceanalyser/Src/%.c ThirdParty/traceanalyser/Src/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DSTM32 -DSTM32F4 -DSTM32F446RETx -c -I../Inc -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/Drivers/CMSIS/Device/ST/STM32F4xx/Include" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/Drivers/CMSIS/Include" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/ThirdParty/FreeRTOS/Source/include" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/ThirdParty/FreeRTOS/Source/portable/GCC/ARM_CM4F" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/ThirdParty/traceanalyser/Inc/config" -I"D:/Users/user/Documents/STM32CubeIDE/workspace/ETRS903_Template-FreeRTOS/ThirdParty/traceanalyser/Inc/include" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-ThirdParty-2f-traceanalyser-2f-Src

clean-ThirdParty-2f-traceanalyser-2f-Src:
	-$(RM) ./ThirdParty/traceanalyser/Src/trcKernelPort.cyclo ./ThirdParty/traceanalyser/Src/trcKernelPort.d ./ThirdParty/traceanalyser/Src/trcKernelPort.o ./ThirdParty/traceanalyser/Src/trcKernelPort.su ./ThirdParty/traceanalyser/Src/trcSnapshotRecorder.cyclo ./ThirdParty/traceanalyser/Src/trcSnapshotRecorder.d ./ThirdParty/traceanalyser/Src/trcSnapshotRecorder.o ./ThirdParty/traceanalyser/Src/trcSnapshotRecorder.su ./ThirdParty/traceanalyser/Src/trcStreamingRecorder.cyclo ./ThirdParty/traceanalyser/Src/trcStreamingRecorder.d ./ThirdParty/traceanalyser/Src/trcStreamingRecorder.o ./ThirdParty/traceanalyser/Src/trcStreamingRecorder.su

.PHONY: clean-ThirdParty-2f-traceanalyser-2f-Src

