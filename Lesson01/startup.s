;*******************************************************************************
;* @file      startup_stm32f401xc.s
;* @author    MCD Application Team
;* @brief     STM32F401xC Devices vector table for MDK-ARM toolchain.
;*******************************************************************************

                AREA    RESET, DATA, READONLY
                EXPORT  __Vectors
                EXPORT  __Vectors_End
                EXPORT  __Vectors_Size

__Vectors       DCD     0
                DCD     Reset_Handler             ; Reset Handler
                SPACE   400                       ; Hely a megszakítási vektornak

__Vectors_End

__Vectors_Size  EQU     __Vectors_End - __Vectors

                AREA    |.text|, CODE, READONLY

Reset_Handler   PROC
                EXPORT  Reset_Handler             [WEAK]
                IMPORT  main
                
                LDR     R0, =main
                BX      R0
                ENDP

                ALIGN
                END