.include    "address_map_arm.s"
.include    "defines.s"     
.extern     KEY_DIR         /* externally defined variable */
.extern	    STOP_CYCLE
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
        STR     R1, [R0, #0xC]  // clear the interrupt
	
	LDR	R4,=STOP_CYCLE
        TST	R1,#0x1		//check key0, branch if not pressed
	BEQ	KEY_1_CHECK
	MOV	R2,#0

	LDR	R3,=KEY_DIR
	STR	R2,[R3]
	B	END_KEY_ISR
KEY_1_CHECK:
	TST	R1,#0x2		//check key1, branch if not pressed
	BEQ	KEY_2_CHECK
	MOV	R2,#1

	LDR	R3,=KEY_DIR
	STR	R2,[R3]
	B	END_KEY_ISR

KEY_2_CHECK:
	TST	R1,#0x4		//check key2, branch if not pressed
	BEQ	KEY_3_CHECK
	MOV	R2,#1

	STR	R2,[R4] //start system
	B	END_KEY_ISR

KEY_3_CHECK:
	TST	R1,#0x8		//check key3, branch if not pressed
	BEQ	END_KEY_ISR
	MOV	R2,#0

	STR	R2,[R4] //stop system
	B	END_KEY_ISR
END_KEY_ISR:
        BX      LR              
.end                        

