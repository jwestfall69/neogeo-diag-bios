	include "neogeo.inc"
	include "macros.inc"
	include "diag.inc"

	global r_irq1_count
	global r_irq2_count
	global r_irq3_count

	section vectors

		dc.l	SP_INIT_ADDR
		dc.l	_start

		rorg	$64, $ff
		dc.l	irq1_handler
		dc.l	irq2_handler
		dc.l	irq3_handler

	section data

; vblank
irq1_handler:
		addq.w	#$1, r_irq1_count
		move.w	#ACK_IRQ1, REG_IRQACK
		rte
		rte

; timer
irq2_handler:
		addq.w	#$1, r_irq2_count
		move.w	#ACK_IRQ2, REG_IRQACK
		rte

; boot
irq3_handler:
		addq.w	#$1, r_irq3_count
		move.w	#ACK_IRQ3, REG_IRQACK
		rte

	section bss,bss
	align 1

r_irq1_count:		ds.w 1
r_irq2_count:		ds.w 1
r_irq3_count:		ds.w 1
