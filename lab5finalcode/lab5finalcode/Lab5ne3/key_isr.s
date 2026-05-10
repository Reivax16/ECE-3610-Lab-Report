.include    "address_map_arm.s"
.include    "defines.s"     
.extern     KEY_DIR         /* externally defined variable */
/***************************************************************************************
 * Pushbutton KEY - Interrupt Service Routine
 *
 * This routine toggles the KEY_DIR variable from 0 <-> 1
 ****************************************************************************************/
.global     KEY_ISR         
KEY_ISR:
        LDR     R0, =KEY_BASE   // base address of pushbutton KEY parallel port

/* KEY[1] is the only key configured for interrupts, so just clear it. */
        LDR     R1, [R0, #0xC]  // read edge capture register
		STR		R1, [R0, #0xC]  //clear the bits
		
		LDR     R2, =KEY_DIR    // set up a pointer to the shift direction variable
		CMP		R1, #1
		BEQ		RIGHT_PRESSED
		CMP 	R1, #2
		BEQ		LEFT_PRESSED
		
		LDR     R2, =START_STOP    // set up a pointer to the shift direction variable
		CMP     R1, #3
		BEQ     START_PRESSED
		CMP     R1, #4
		BEQ     STOP_PRESSED


		
RIGHT_PRESSED:
		MOV R3, #RIGHT	
		STR R3, [R2]
		B END_KEY_ISR
		
LEFT_PRESSED:
		MOV R3, #LEFT
		STR R3, [R2]
		B END_KEY_ISR
		

START_PRESSED:
		MOV R3, #START_VAR	
		STR R3, [R2]
		B END_KEY_ISR

STOP_PRESSED:
		MOV R3, #STOP_VAR	
		STR R3, [R2]
		B END_KEY_ISR
		

END_KEY_ISR:

        BX      LR              
.end                        
