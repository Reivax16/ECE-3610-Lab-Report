.include    "address_map_arm.s"     
.extern     TICK                    

/******************************************************************************
 * HPS timer0 interrupt service routine
 *
 * This code increments the TICK global variable, and clears the interrupt
 *****************************************************************************/

.global     HPS_TIMER_ISR           
HPS_TIMER_ISR:

        LDR     R0, =HPS_TIMER0_BASE    // base address of timer
        LDR     R1, =HPS_GPIO1_BASE 
             
        LDR     R2, [R1]                
        EOR     R2, R2, #0x01000000              
        STR     R2, [R1]                

        LDR     R0, [R0, #0xC]          // read timer end of interrupt register to
                                        // clear the interrupt
        BX      LR                      
.end                                
