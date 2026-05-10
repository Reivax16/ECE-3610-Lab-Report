.include    "address_map_arm.s"



.section .data
	num_list: 
	.byte 0x3F,0x06,0x5B,0x4F
	.byte 0x66,0x6D,0x7D,0x07
	.byte 0x7F,0x6F,0x77,0x7C
	.byte 0x39,0x5E,0x79,0x71
.equ STACK_BASE, 0x30000000

.text
.global _start
_start:
	
	LDR R4, =SW_BASE /* Address of switches. */ 
	LDR R5, =HEX3_HEX0_BASE /* Address of the low four 7segment digits */ 
	LDR R6, =KEY_BASE @ Address of buttons
	LDR SP, =STACK_BASE /* Address of Stack memory location */
	LDR R7, =num_list
	
LOOP:
		
	LDR R3, [R4] /* Read the state of switches. */
	MOV R1, R2 @Save previous state
	LDR R2, [R6] @read push button state
	
	CMP R1, R2 @Compare current and previous state
	BEQ LOOP @continue ONLY if state change, otherwise re-loop (edge detection)
	
	CMP R2, #0b0001	
	PUSHEQ {R3}
	BEQ DECODER  @if button 0 pressed, push decoded segment and display it

	CMP R2, #0b1000 @ Key 3: ADDITION
	BEQ ADD
	
	CMP R2, #0b0100 @ Key 2: SUBTRACT
	BEQ SUB
	
	CMP R2, #0b0010 @ Key 1: CLEAR (Q3)
	BEQ CLEAR
	
	
	B LOOP

SUB:

	POP {R0-R1}
	SUB R3, R0, R1
	PUSH {R3}

	B DECODER
	
ADD:

	POP {R0-R1}
	ADD R3, R0, R1
	PUSH {R3}
	B DECODER
	
CLEAR:
	
	LDR SP, =STACK_BASE @reset SP to beginning
	MOV R3, #0 @ Give 0 to decoder to 
	
	B DECODER
	
DECODER:  
	PUSH {R0-R2}

	AND R0, R3, #0b1111 @Filter 4 last LSB
	LSR R1, R3, #4
	AND R1, R1, #0b1111 
	LSR R2, R3, #8
	AND R2, R2, #0b1111
	
	LDRB R0, [R7, R0] 
	LDRB R1, [R7, R1]
	LDRB R2, [R7, R2]
	
	ADD R0, R0, R1, LSL #8
	ADD R0, R0, R2, LSL #16
	ADD R0, R0, #0x5C000000
	
	STR R0, [R5] /* Display the state on 7segment. */
	
	POP {R0-R2}
	
	B LOOP






.end