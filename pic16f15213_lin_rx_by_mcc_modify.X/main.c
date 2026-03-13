/**
  Generated Main Source File

  Company:
    Microchip Technology Inc.

  File Name:
    main.c

  Summary:
    This is the main file generated using PIC10 / PIC12 / PIC16 / PIC18 MCUs

  Description:
    This header file provides implementations for driver APIs for all modules selected in the GUI.
    Generation Information :
        Product Revision  :  PIC10 / PIC12 / PIC16 / PIC18 MCUs - 1.81.8
        Device            :  PIC16F15213
        Driver Version    :  2.00
 */

//20260313 V01 CS:3C12
//pic16f15213_lin_rx_by_mcc_modify_CS_0x3C12
//修正MCC的警告 
//修正LIN 接收問題

#include "mcc_generated_files/mcc.h"

/*
                         Main application
 */
int main (void) {
    // initialize the device
    SYSTEM_Initialize();

    // When using interrupts, you need to set the Global and Peripheral Interrupt Enable bits
    // Use the following macros to:

    // Enable the Global Interrupts
    INTERRUPT_GlobalInterruptEnable();

    // Enable the Peripheral Interrupts
    INTERRUPT_PeripheralInterruptEnable();
    unsigned char i = 0;
    if (i == 0) {
        EUSART1_is_tx_ready();
        EUSART1_is_rx_ready();
        EUSART1_is_tx_done();
        EUSART1_get_last_status();
        EUSART1_Read();
        EUSART1_Write(0);
    }
    else if (i == 1) {
        PIN_MANAGER_IOC();
    }
    else if (i == 2) {
        TMR0_StartTimer();
        TMR0_StopTimer();
        TMR0_ReadTimer();
        TMR0_WriteTimer(0);
        TMR0_Reload(0);
    }

    while (1) {
        // Add your application code
        LIN_handler();
    }
    return 0;
}
/**
 End of File
 */