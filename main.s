	.arch armv8-a+crc
	.file	"main.c"
	.text
	.global	command
	.bss
	.align	3
	.type	command, %object
	.size	command, 64
command:
	.zero	64
	.global	irq_count
	.align	3
	.type	irq_count, %object
	.size	irq_count, 8
irq_count:
	.zero	8
	.local	gpt_start_count
	.comm	gpt_start_count,4,4
	.text
	.align	2
	.type	route_irq_to_el2, %function
route_irq_to_el2:
	sub	sp, sp, #16
	// Start of user assembly
// 58 "main.c" 1
	mrs x0, HCR_EL2
// 0 "" 2
	// End of user assembly
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	orr	x0, x0, 16
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	// Start of user assembly
// 64 "main.c" 1
	msr HCR_EL2, x0
isb
// 0 "" 2
	// End of user assembly
	nop
	add	sp, sp, 16
	ret
	.size	route_irq_to_el2, .-route_irq_to_el2
	.section	.rodata
	.align	3
.LC0:
	.string	"GICD_CTLR="
	.align	3
.LC1:
	.string	"\n"
	.text
	.align	2
	.type	gic_enable_group1, %function
gic_enable_group1:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	mov	x0, 947912704
	ldr	w1, [x0]
	mov	x0, 947912704
	orr	w1, w1, 2
	str	w1, [x0]
	adrp	x0, .LC0
	add	x0, x0, :lo12:.LC0
	bl	uart_write
	mov	x0, 947912704
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	gic_enable_group1, .-gic_enable_group1
	.align	2
	.type	gic_wait_rwp, %function
gic_wait_rwp:
	nop
.L4:
	mov	x0, 160
	movk	x0, 0x3880, lsl 16
	ldr	w0, [x0]
	and	w0, w0, 1
	cmp	w0, 0
	bne	.L4
	nop
	nop
	ret
	.size	gic_wait_rwp, .-gic_wait_rwp
	.align	2
	.global	gic_set_uart1_group1
	.type	gic_set_uart1_group1, %function
gic_set_uart1_group1:
	mov	x0, 132
	movk	x0, 0x3880, lsl 16
	mov	w1, 67108864
	str	w1, [x0]
	nop
	ret
	.size	gic_set_uart1_group1, .-gic_set_uart1_group1
	.align	2
	.global	gic_disable_distributor
	.type	gic_disable_distributor, %function
gic_disable_distributor:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	mov	x0, 947912704
	ldr	w0, [x0]
	str	w0, [sp, 28]
	mov	x0, 947912704
	str	wzr, [x0]
	// Start of user assembly
// 102 "main.c" 1
	dsb sy
// 0 "" 2
// 103 "main.c" 1
	isb
// 0 "" 2
	// End of user assembly
	bl	gic_wait_rwp
	nop
	ldp	x29, x30, [sp], 32
	ret
	.size	gic_disable_distributor, .-gic_disable_distributor
	.align	2
	.global	gic_test_enable_write
	.type	gic_test_enable_write, %function
gic_test_enable_write:
	sub	sp, sp, #16
	mov	x0, 256
	movk	x0, 0x3880, lsl 16
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	mov	w1, 67108864
	str	w1, [x0]
	nop
	add	sp, sp, 16
	ret
	.size	gic_test_enable_write, .-gic_test_enable_write
	.align	2
	.global	gic_redistributor_wake
	.type	gic_redistributor_wake, %function
gic_redistributor_wake:
	sub	sp, sp, #16
	mov	x0, 20
	movk	x0, 0x3888, lsl 16
	ldr	w0, [x0]
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	and	w0, w0, -3
	str	w0, [sp, 12]
	mov	x0, 20
	movk	x0, 0x3888, lsl 16
	ldr	w1, [sp, 12]
	str	w1, [x0]
	nop
.L9:
	mov	x0, 20
	movk	x0, 0x3888, lsl 16
	ldr	w0, [x0]
	and	w0, w0, 4
	cmp	w0, 0
	bne	.L9
	nop
	nop
	add	sp, sp, 16
	ret
	.size	gic_redistributor_wake, .-gic_redistributor_wake
	.align	2
	.global	gic_distributor_enable
	.type	gic_distributor_enable, %function
gic_distributor_enable:
	sub	sp, sp, #16
	mov	x0, 947912704
	ldr	w0, [x0]
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	orr	w0, w0, 16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	orr	w0, w0, 2
	str	w0, [sp, 12]
	mov	x0, 947912704
	ldr	w1, [sp, 12]
	str	w1, [x0]
	// Start of user assembly
// 145 "main.c" 1
	dsb sy
// 0 "" 2
// 146 "main.c" 1
	isb
// 0 "" 2
	// End of user assembly
	nop
	add	sp, sp, 16
	ret
	.size	gic_distributor_enable, .-gic_distributor_enable
	.align	2
	.global	gic_enable_uart1
	.type	gic_enable_uart1, %function
gic_enable_uart1:
	mov	x0, 260
	movk	x0, 0x3880, lsl 16
	mov	w1, 67108864
	str	w1, [x0]
	nop
	ret
	.size	gic_enable_uart1, .-gic_enable_uart1
	.align	2
	.global	gic_route_uart1
	.type	gic_route_uart1, %function
gic_route_uart1:
	mov	x0, 25040
	movk	x0, 0x3880, lsl 16
	str	xzr, [x0]
	nop
	ret
	.size	gic_route_uart1, .-gic_route_uart1
	.align	2
	.type	gic_cpu_enable, %function
gic_cpu_enable:
	sub	sp, sp, #16
	// Start of user assembly
// 164 "main.c" 1
	mrs x0, ICC_SRE_EL2
// 0 "" 2
	// End of user assembly
	str	x0, [sp, 8]
	// Start of user assembly
// 167 "main.c" 1
	mrs x0, ICC_SRE_EL2
orr x0, x0, #1
msr ICC_SRE_EL2, x0
isb
// 0 "" 2
	// End of user assembly
	str	x0, [sp, 8]
	mov	x0, 255
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	// Start of user assembly
// 176 "main.c" 1
	msr ICC_PMR_EL1, x0
isb
// 0 "" 2
	// End of user assembly
	mov	x0, 1
	str	x0, [sp, 8]
	ldr	x0, [sp, 8]
	// Start of user assembly
// 184 "main.c" 1
	msr ICC_IGRPEN1_EL1, x0
isb
// 0 "" 2
	// End of user assembly
	nop
	add	sp, sp, 16
	ret
	.size	gic_cpu_enable, .-gic_cpu_enable
	.section	.rodata
	.align	3
.LC2:
	.string	": "
	.text
	.align	2
	.type	command_md, %function
command_md:
	stp	x29, x30, [sp, -48]!
	mov	x29, sp
	str	x0, [sp, 24]
	ldr	x0, [sp, 24]
	str	x0, [sp, 40]
	ldr	x0, [sp, 24]
	bl	uart_print_hex
	adrp	x0, .LC2
	add	x0, x0, :lo12:.LC2
	bl	uart_write
	ldr	x0, [sp, 40]
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 48
	ret
	.size	command_md, .-command_md
	.section	.rodata
	.align	3
.LC3:
	.string	"Commands:\n"
	.align	3
.LC4:
	.string	"  gpt <seconds>\n"
	.align	3
.LC5:
	.string	"  hello\n"
	.align	3
.LC6:
	.string	"  help\n"
	.align	3
.LC7:
	.string	"  md <address>\n"
	.align	3
.LC8:
	.string	"  uname\n"
	.text
	.align	2
	.type	command_help, %function
command_help:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC3
	add	x0, x0, :lo12:.LC3
	bl	uart_write
	adrp	x0, .LC4
	add	x0, x0, :lo12:.LC4
	bl	uart_write
	adrp	x0, .LC5
	add	x0, x0, :lo12:.LC5
	bl	uart_write
	adrp	x0, .LC6
	add	x0, x0, :lo12:.LC6
	bl	uart_write
	adrp	x0, .LC7
	add	x0, x0, :lo12:.LC7
	bl	uart_write
	adrp	x0, .LC8
	add	x0, x0, :lo12:.LC8
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_help, .-command_help
	.section	.rodata
	.align	3
.LC9:
	.string	"[Bare-Metal i.MX8MP by Pierre GENARD (PGEN) #5]\n"
	.align	3
.LC10:
	.string	"  UART Driver with RX Interrupts\n"
	.align	3
.LC11:
	.string	"  UART Driver with TX Polling\n"
	.align	3
.LC12:
	.string	"  UART Circular Buffer\n"
	.align	3
.LC13:
	.string	"  GICv3 Init\n"
	.align	3
.LC14:
	.string	"  Basic Shell with Debug Commands\n"
	.align	3
.LC15:
	.string	"  Timer Driver with Interrupts\n"
	.text
	.align	2
	.type	command_uname, %function
command_uname:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC9
	add	x0, x0, :lo12:.LC9
	bl	uart_write
	adrp	x0, .LC10
	add	x0, x0, :lo12:.LC10
	bl	uart_write
	adrp	x0, .LC11
	add	x0, x0, :lo12:.LC11
	bl	uart_write
	adrp	x0, .LC12
	add	x0, x0, :lo12:.LC12
	bl	uart_write
	adrp	x0, .LC13
	add	x0, x0, :lo12:.LC13
	bl	uart_write
	adrp	x0, .LC14
	add	x0, x0, :lo12:.LC14
	bl	uart_write
	adrp	x0, .LC15
	add	x0, x0, :lo12:.LC15
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_uname, .-command_uname
	.section	.rodata
	.align	3
.LC16:
	.string	"Hello !\n"
	.text
	.align	2
	.type	command_hello, %function
command_hello:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC16
	add	x0, x0, :lo12:.LC16
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_hello, .-command_hello
	.section	.rodata
	.align	3
.LC17:
	.string	"Unknown command\n"
	.text
	.align	2
	.type	command_unknown, %function
command_unknown:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC17
	add	x0, x0, :lo12:.LC17
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_unknown, .-command_unknown
	.section	.rodata
	.align	3
.LC18:
	.string	"Waiting 0s ...\n"
	.align	3
.LC19:
	.string	"On Time !\n"
	.align	3
.LC20:
	.string	"Waiting "
	.align	3
.LC21:
	.string	"s ...\n"
	.text
	.align	2
	.type	command_gpt, %function
command_gpt:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	cmp	w0, 0
	bne	.L20
	adrp	x0, .LC18
	add	x0, x0, :lo12:.LC18
	bl	uart_write
	adrp	x0, .LC19
	add	x0, x0, :lo12:.LC19
	bl	uart_write
	b	.L19
.L20:
	adrp	x0, .LC20
	add	x0, x0, :lo12:.LC20
	bl	uart_write
	ldr	w0, [sp, 28]
	bl	uart_print_dec
	adrp	x0, .LC21
	add	x0, x0, :lo12:.LC21
	bl	uart_write
	ldr	w0, [sp, 28]
	bl	gpt_delay_seconds
	adrp	x0, .LC19
	add	x0, x0, :lo12:.LC19
	bl	uart_write
.L19:
	ldp	x29, x30, [sp], 32
	ret
	.size	command_gpt, .-command_gpt
	.section	.rodata
	.align	3
.LC22:
	.string	"GPT_PR="
	.align	3
.LC23:
	.string	"GPT_IR="
	.align	3
.LC24:
	.string	"GPT_CR="
	.align	3
.LC25:
	.string	"GPT_SR="
	.align	3
.LC26:
	.string	"GPT_CNT="
	.align	3
.LC27:
	.string	"GPT_OCR1="
	.text
	.align	2
	.type	command_gpt_status, %function
command_gpt_status:
	stp	x29, x30, [sp, -16]!
	mov	x29, sp
	adrp	x0, .LC22
	add	x0, x0, :lo12:.LC22
	bl	uart_write
	mov	x0, 4
	movk	x0, 0x302d, lsl 16
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	adrp	x0, .LC23
	add	x0, x0, :lo12:.LC23
	bl	uart_write
	mov	x0, 12
	movk	x0, 0x302d, lsl 16
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	adrp	x0, .LC24
	add	x0, x0, :lo12:.LC24
	bl	uart_write
	mov	x0, 808255488
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	adrp	x0, .LC25
	add	x0, x0, :lo12:.LC25
	bl	uart_write
	mov	x0, 8
	movk	x0, 0x302d, lsl 16
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	adrp	x0, .LC26
	add	x0, x0, :lo12:.LC26
	bl	uart_write
	mov	x0, 36
	movk	x0, 0x302d, lsl 16
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	adrp	x0, .LC27
	add	x0, x0, :lo12:.LC27
	bl	uart_write
	mov	x0, 16
	movk	x0, 0x302d, lsl 16
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 16
	ret
	.size	command_gpt_status, .-command_gpt_status
	.section	.rodata
	.align	3
.LC28:
	.string	"GIC ISENABLER="
	.align	3
.LC29:
	.string	"GIC IGROUPR="
	.align	3
.LC30:
	.string	"GIC IROUTER="
	.text
	.align	2
	.type	command_gpt_gic, %function
command_gpt_gic:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	mov	w0, 87
	str	w0, [sp, 28]
	adrp	x0, .LC28
	add	x0, x0, :lo12:.LC28
	bl	uart_write
	ldr	w0, [sp, 28]
	lsr	w0, w0, 5
	lsl	w0, w0, 2
	uxtw	x1, w0
	mov	x0, 256
	movk	x0, 0x3880, lsl 16
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	adrp	x0, .LC29
	add	x0, x0, :lo12:.LC29
	bl	uart_write
	ldr	w0, [sp, 28]
	lsr	w0, w0, 5
	lsl	w0, w0, 2
	uxtw	x1, w0
	mov	x0, 128
	movk	x0, 0x3880, lsl 16
	add	x0, x1, x0
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	adrp	x0, .LC30
	add	x0, x0, :lo12:.LC30
	bl	uart_write
	ldr	w0, [sp, 28]
	lsl	w0, w0, 3
	uxtw	x1, w0
	mov	x0, 24576
	movk	x0, 0x3880, lsl 16
	add	x0, x1, x0
	ldr	x0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	adrp	x0, .LC0
	add	x0, x0, :lo12:.LC0
	bl	uart_write
	mov	x0, 947912704
	ldr	w0, [x0]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 32
	ret
	.size	command_gpt_gic, .-command_gpt_gic
	.section	.rodata
	.align	3
.LC31:
	.string	"ISPENDR="
	.align	3
.LC32:
	.string	" bit="
	.text
	.align	2
	.type	command_gpt_pending, %function
command_gpt_pending:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	mov	x0, 520
	movk	x0, 0x3880, lsl 16
	ldr	w0, [x0]
	str	w0, [sp, 28]
	mov	w0, 8388608
	str	w0, [sp, 24]
	adrp	x0, .LC31
	add	x0, x0, :lo12:.LC31
	bl	uart_write
	ldr	w0, [sp, 28]
	bl	uart_print_hex
	adrp	x0, .LC32
	add	x0, x0, :lo12:.LC32
	bl	uart_write
	ldr	w0, [sp, 24]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
	ldp	x29, x30, [sp], 32
	ret
	.size	command_gpt_pending, .-command_gpt_pending
	.section	.rodata
	.align	3
.LC33:
	.string	"help"
	.align	3
.LC34:
	.string	"gicgpt"
	.align	3
.LC35:
	.string	"gpt "
	.align	3
.LC36:
	.string	"gptp"
	.align	3
.LC37:
	.string	"gpts"
	.align	3
.LC38:
	.string	"md "
	.align	3
.LC39:
	.string	"hello"
	.align	3
.LC40:
	.string	"uname"
	.text
	.align	2
	.type	parse_command, %function
parse_command:
	stp	x29, x30, [sp, -48]!
	mov	x29, sp
	str	x0, [sp, 24]
	adrp	x0, .LC33
	add	x1, x0, :lo12:.LC33
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L26
	bl	command_help
	b	.L35
.L26:
	adrp	x0, .LC34
	add	x1, x0, :lo12:.LC34
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L28
	bl	command_gpt_gic
	b	.L35
.L28:
	mov	w2, 4
	adrp	x0, .LC35
	add	x1, x0, :lo12:.LC35
	ldr	x0, [sp, 24]
	bl	strncmp
	cmp	w0, 0
	bne	.L29
	ldr	x0, [sp, 24]
	add	x0, x0, 4
	bl	strtoul_dec
	str	w0, [sp, 36]
	ldr	w0, [sp, 36]
	bl	command_gpt
	b	.L35
.L29:
	adrp	x0, .LC36
	add	x1, x0, :lo12:.LC36
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L30
	bl	command_gpt_pending
	b	.L35
.L30:
	adrp	x0, .LC37
	add	x1, x0, :lo12:.LC37
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L31
	bl	command_gpt_status
	b	.L35
.L31:
	mov	w2, 3
	adrp	x0, .LC38
	add	x1, x0, :lo12:.LC38
	ldr	x0, [sp, 24]
	bl	strncmp
	cmp	w0, 0
	bne	.L32
	ldr	x0, [sp, 24]
	add	x0, x0, 3
	bl	strtoul_hex
	str	x0, [sp, 40]
	ldr	x0, [sp, 40]
	bl	command_md
	b	.L35
.L32:
	adrp	x0, .LC39
	add	x1, x0, :lo12:.LC39
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L33
	bl	command_hello
	b	.L35
.L33:
	adrp	x0, .LC40
	add	x1, x0, :lo12:.LC40
	ldr	x0, [sp, 24]
	bl	strcmp
	cmp	w0, 0
	bne	.L34
	bl	command_uname
	b	.L35
.L34:
	bl	command_unknown
.L35:
	nop
	ldp	x29, x30, [sp], 48
	ret
	.size	parse_command, .-parse_command
	.align	2
	.type	gic_set_group1, %function
gic_set_group1:
	sub	sp, sp, #16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	lsr	w0, w0, 5
	lsl	w1, w0, 2
	uxtw	x2, w1
	mov	x1, 128
	movk	x1, 0x3880, lsl 16
	add	x1, x2, x1
	ldr	w2, [x1]
	ldr	w1, [sp, 12]
	and	w1, w1, 31
	mov	w3, 1
	lsl	w1, w3, w1
	lsl	w0, w0, 2
	uxtw	x3, w0
	mov	x0, 128
	movk	x0, 0x3880, lsl 16
	add	x0, x3, x0
	mov	x3, x0
	orr	w0, w2, w1
	str	w0, [x3]
	nop
	add	sp, sp, 16
	ret
	.size	gic_set_group1, .-gic_set_group1
	.align	2
	.type	gic_enable_irq, %function
gic_enable_irq:
	sub	sp, sp, #16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	and	w0, w0, 31
	ldr	w1, [sp, 12]
	lsr	w1, w1, 5
	lsl	w1, w1, 2
	uxtw	x2, w1
	mov	x1, 256
	movk	x1, 0x3880, lsl 16
	add	x1, x2, x1
	mov	x2, x1
	mov	w1, 1
	lsl	w0, w1, w0
	str	w0, [x2]
	nop
	add	sp, sp, 16
	ret
	.size	gic_enable_irq, .-gic_enable_irq
	.align	2
	.type	gic_route_irq, %function
gic_route_irq:
	sub	sp, sp, #16
	str	w0, [sp, 12]
	ldr	w0, [sp, 12]
	lsl	w0, w0, 3
	uxtw	x1, w0
	mov	x0, 24576
	movk	x0, 0x3880, lsl 16
	add	x0, x1, x0
	str	xzr, [x0]
	nop
	add	sp, sp, 16
	ret
	.size	gic_route_irq, .-gic_route_irq
	.align	2
	.type	gic_set_priority, %function
gic_set_priority:
	sub	sp, sp, #16
	str	w0, [sp, 12]
	ldr	w1, [sp, 12]
	mov	x0, 1024
	movk	x0, 0x3880, lsl 16
	add	x0, x1, x0
	mov	x1, x0
	mov	w0, -128
	strb	w0, [x1]
	nop
	add	sp, sp, 16
	ret
	.size	gic_set_priority, .-gic_set_priority
	.section	.rodata
	.align	3
.LC41:
	.string	"Unknown IRQ="
	.text
	.align	2
	.global	irq_handler
	.type	irq_handler, %function
irq_handler:
	stp	x29, x30, [sp, -48]!
	mov	x29, sp
	str	w0, [sp, 28]
	ldr	w0, [sp, 28]
	and	w0, w0, 16777215
	str	w0, [sp, 44]
	ldr	w0, [sp, 44]
	cmp	w0, 58
	beq	.L41
	ldr	w0, [sp, 44]
	cmp	w0, 87
	beq	.L42
	b	.L45
.L41:
	bl	uart_irq_handler
	b	.L44
.L42:
	bl	gpt_irq_handler
	b	.L44
.L45:
	adrp	x0, .LC41
	add	x0, x0, :lo12:.LC41
	bl	uart_write
	ldr	w0, [sp, 44]
	bl	uart_print_hex
	adrp	x0, .LC1
	add	x0, x0, :lo12:.LC1
	bl	uart_write
	nop
.L44:
	nop
	ldp	x29, x30, [sp], 48
	ret
	.size	irq_handler, .-irq_handler
	.section	.rodata
	.align	3
.LC42:
	.string	"Command> "
	.text
	.align	2
	.global	main
	.type	main, %function
main:
	stp	x29, x30, [sp, -32]!
	mov	x29, sp
	bl	uart_init
	bl	gic_redistributor_wake
	bl	gic_distributor_enable
	mov	w0, 58
	bl	gic_set_group1
	mov	w0, 58
	bl	gic_route_irq
	mov	w0, 58
	bl	gic_set_priority
	mov	w0, 58
	bl	gic_enable_irq
	bl	gpt_init
	mov	w0, 87
	bl	gic_set_group1
	mov	w0, 87
	bl	gic_route_irq
	mov	w0, 87
	bl	gic_set_priority
	mov	w0, 87
	bl	gic_enable_irq
	bl	gpt_enable_irq
	// Start of user assembly
// 396 "main.c" 1
	msr DAIFClr, #0xf
isb
// 0 "" 2
	// End of user assembly
	bl	route_irq_to_el2
	bl	gic_cpu_enable
	// Start of user assembly
// 404 "main.c" 1
	msr daifclr, #2
isb
// 0 "" 2
	// End of user assembly
.L47:
	adrp	x0, .LC42
	add	x0, x0, :lo12:.LC42
	bl	uart_write
	mov	w1, 64
	adrp	x0, command
	add	x0, x0, :lo12:command
	bl	uart_getline
	str	w0, [sp, 28]
	adrp	x0, command
	add	x0, x0, :lo12:command
	bl	parse_command
	b	.L47
	.size	main, .-main
	.ident	"GCC: (Arm GNU Toolchain 14.3.Rel1 (Build arm-14.174)) 14.3.1 20250623"
