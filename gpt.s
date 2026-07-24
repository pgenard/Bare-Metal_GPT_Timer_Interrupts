	.arch armv8-a+crc
	.file	"gpt.c"
	.text
	.global	gpt_irq_received
	.bss
	.align	2
	.type	gpt_irq_received, %object
	.size	gpt_irq_received, 4
gpt_irq_received:
	.zero	4
	.global	gpt_seconds
	.align	2
	.type	gpt_seconds, %object
	.size	gpt_seconds, 4
gpt_seconds:
	.zero	4
	.global	gpt_start_cnt
	.align	2
	.type	gpt_start_cnt, %object
	.size	gpt_start_cnt, 4
gpt_start_cnt:
	.zero	4
	.global	gpt_ticks
	.align	2
	.type	gpt_ticks, %object
	.size	gpt_ticks, 4
gpt_ticks:
	.zero	4
	.text
	.align	2
	.global	gpt_init
	.type	gpt_init, %function
gpt_init:
	mov	x0, 808255488
	str	wzr, [x0]
	mov	x0, 808255488
	mov	w1, 32768
	str	w1, [x0]
	nop
.L2:
	mov	x0, 808255488
	ldr	w0, [x0]
	and	w0, w0, 32768
	cmp	w0, 0
	bne	.L2
	mov	x0, 8
	movk	x0, 0x302d, lsl 16
	mov	w1, 63
	str	w1, [x0]
	mov	x0, 4
	movk	x0, 0x302d, lsl 16
	str	wzr, [x0]
	mov	x0, 808255488
	mov	w1, 322
	str	w1, [x0]
	mov	x0, 8
	movk	x0, 0x302d, lsl 16
	mov	w1, 1
	str	w1, [x0]
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	str	wzr, [x0]
	mov	x0, 808255488
	ldr	w1, [x0]
	mov	x0, 808255488
	orr	w1, w1, 1
	str	w1, [x0]
	nop
	ret
	.size	gpt_init, .-gpt_init
	.align	2
	.global	gpt_irq_handler
	.type	gpt_irq_handler, %function
gpt_irq_handler:
	mov	x0, 8
	movk	x0, 0x302d, lsl 16
	mov	w1, 1
	str	w1, [x0]
	adrp	x0, gpt_irq_received
	add	x0, x0, :lo12:gpt_irq_received
	mov	w1, 1
	str	w1, [x0]
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	str	wzr, [x0]
	nop
	ret
	.size	gpt_irq_handler, .-gpt_irq_handler
	.align	2
	.global	gpt_enable_irq
	.type	gpt_enable_irq, %function
gpt_enable_irq:
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	mov	w1, 1
	str	w1, [x0]
	nop
	ret
	.size	gpt_enable_irq, .-gpt_enable_irq
	.align	2
	.global	gpt_read_cnt
	.type	gpt_read_cnt, %function
gpt_read_cnt:
	mov	x0, 36
	movk	x0, 0x302d, lsl 16
	ldr	w0, [x0]
	ret
	.size	gpt_read_cnt, .-gpt_read_cnt
	.align	2
	.global	gpt_start_one_shot
	.type	gpt_start_one_shot, %function
gpt_start_one_shot:
	sub	sp, sp, #16
	str	w0, [sp, 12]
	adrp	x0, gpt_irq_received
	add	x0, x0, :lo12:gpt_irq_received
	str	wzr, [x0]
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	str	wzr, [x0]
	mov	x0, 8
	movk	x0, 0x302d, lsl 16
	mov	w1, 1
	str	w1, [x0]
	mov	x0, 36
	movk	x0, 0x302d, lsl 16
	ldr	w2, [x0]
	mov	x0, 16
	movk	x0, 0x302d, lsl 16
	ldr	w1, [sp, 12]
	add	w1, w2, w1
	str	w1, [x0]
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	mov	w1, 1
	str	w1, [x0]
	nop
	add	sp, sp, 16
	ret
	.size	gpt_start_one_shot, .-gpt_start_one_shot
	.align	2
	.global	gpt_delay_seconds
	.type	gpt_delay_seconds, %function
gpt_delay_seconds:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w1, [sp, 28]
	mov	w0, 9216
	movk	w0, 0xf4, lsl 16
	mul	w0, w1, w0
	bl	gpt_start_one_shot
	b	.L9
.L10:
	// Start of user assembly
// 95 "gpt.c" 1
	wfe
// 0 "" 2
	// End of user assembly
.L9:
	adrp	x0, gpt_irq_received
	add	x0, x0, :lo12:gpt_irq_received
	ldr	w0, [x0]
	cmp	w0, 0
	beq	.L10
	nop
	nop
	ldp	x29, x30, [sp], 32
	ret
	.size	gpt_delay_seconds, .-gpt_delay_seconds
	.ident	"GCC: (Arm GNU Toolchain 14.3.Rel1 (Build arm-14.174)) 14.3.1 20250623"
