.syntax unified
.cpu cortex-m4
.thumb

.global g_pfnVectors
.global Default_Handler

.word _estack

.section .text.Reset_Handler
.global Reset_Handler
.type Reset_Handler, %function
Reset_Handler:
  ldr r0, =_sdata
  ldr r1, =_edata
  ldr r2, =_etext
  subs r3, r1, r0
  beq 2f
1:
  ldr r4, [r2]
  str r4, [r0]
  adds r2, #4
  adds r0, #4
  subs r3, #4
  bne 1b
2:
  ldr r0, =_sbss
  ldr r1, =_ebss
  movs r2, #0
3:
  cmp r0, r1
  bcc 4f
  b 5f
4:
  str r2, [r0], #4
  b 3b
5:
  bl SystemInit
  bl main
LoopForever:
  b LoopForever
.size Reset_Handler, . - Reset_Handler

.section .text.Default_Handler,"ax",%progbits
Default_Handler:
  b .
.size Default_Handler, . - Default_Handler

.section .isr_vector,"a",%progbits
.type g_pfnVectors, %object
g_pfnVectors:
  .word _estack
  .word Reset_Handler
  .word Default_Handler
  .word Default_Handler
  .word Default_Handler
  .word Default_Handler
  .word Default_Handler
  .word 0
  .word 0
  .word 0
  .word 0
  .word Default_Handler
  .word Default_Handler
  .word 0
  .word Default_Handler
  .word Default_Handler
.size g_pfnVectors, . - g_pfnVectors
