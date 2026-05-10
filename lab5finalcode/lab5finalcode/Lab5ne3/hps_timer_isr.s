.include    "address_map_arm.s"     

/******************************************************************************
 * HPS timer0 interrupt service routine
 *
 * This code increments the TICK global variable, and clears the interrupt
 *****************************************************************************/

.global     HPS_TIMER_ISR           
HPS_TIMER_ISR:

                  
        LDR     R0, =HPS_GPIO1_BASE         // GPIO1 base address
		LDR     R1, [R0]
		MOV     R2, #0x01000000 
		EOR     R1, R1, R2
		STR     R1, [R0]				
								                    

        LDR     R0, =HPS_TIMER0_BASE    // base address of timer
        LDR     R0, [R0, #0xC]          // read timer end of interrupt register to
                                        // clear the interrupt
										
		
		
        BX      LR                      
.end                                
