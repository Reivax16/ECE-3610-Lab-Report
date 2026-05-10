.include    "address_map_arm.s" 
.include    "defines.s" 
/* externally defined variables */
.extern     KEY_DIR 
.extern     PATTERN 
.extern	    STOP_CYCLE
/*****************************************************************************
 * Interval timer interrupt service routine
 *
 * Shifts a PATTERN being displayed on the LED lights. The shift direction
 * is determined by the external variable KEY_PRESSED.
 *
 ******************************************************************************/
.global     TIMER_ISR 
TIMER_ISR:                      
        PUSH    {R4-R7}         
        LDR     R1, =TIMER_BASE // interval timer base address
        MOVS    R0, #0          
        STR     R0, [R1]        // clear the interrupt

	LDR	R4, =STOP_CYCLE // the stop button pressed or not
	LDR	R5,[R4]
	CMP	R5,#0
	BEQ	STOP_SHIFT	//stop cycle

        LDR     R1, =LED_BASE   // LED base address
        LDR     R2, =PATTERN    // set up a pointer to the pattern for LED displays
        LDR     R7, =KEY_DIR    // set up a pointer to the shift direction variable
        LDR     R6, [R2]        // load pattern for LED displays
        STR     R6, [R1]        // store to LEDs
	

	
	LDR	R5,[R7]
	CMP	R5,#RIGHT
	BNE	SHIFT_L
	
	MOVS	R5,#1
	RORS	R6,R5
	B	END_TIMER_ISR


SHIFT_L:                        
        MOVS    R5, #31         
        RORS    R6, R5 
	B	END_TIMER_ISR

STOP_SHIFT:
	B	END_TIMER_ISR
         
END_TIMER_ISR:                  
        STR     R6, [R2]        // store LED display pattern
        POP     {R4-R7}         
        BX      LR              

.end         

