	include "diag.inc"
	include "neogeo.inc"
	include "macros.inc"

	global irq_test

	section code

irq_test:

		clr.w	r_irq1_count
		clr.w	r_irq2_count
		clr.w	r_irq3_count

		lea	d_xys_screen_list, a0
		RSUB	print_xys_string_clear_list

		lea	d_xys_d_main_menu, a0
		RSUB	print_xys_string_clear

		move.w	#$b0, REG_LSPCMODE
		move.l	#$92748, REG_TIMER	; 10hz
		move.w	#$2000, sr

	.loop_run_test:
		WATCHDOG

		move.w	#LEFT_MARGIN + 15, d0
		move.w	#7, d1
		move.w	r_irq1_count, d2
		RSUB	print_hex_word

		move.w	#LEFT_MARGIN + 15, d0
		move.w	#8, d1
		move.w	r_irq2_count, d2
		RSUB	print_hex_word

		move.w	#LEFT_MARGIN + 15, d0
		move.w	#9, d1
		move.w	r_irq3_count, d2
		RSUB	print_hex_word

		btst	#INPUT_D_BIT, REG_P1CNT
		bne	.loop_run_test

		move	#$2700, sr
		move.w	#$0, REG_LSPCMODE
		move.w	#ACK_IRQ1 | ACK_IRQ2 | ACK_IRQ3, REG_IRQACK
		rts

	section data

d_xys_screen_list:
	XY_STRING LEFT_MARGIN, 7, "VBlank (IRQ1):"
	XY_STRING LEFT_MARGIN, 8, "Timer  (IRQ2):      (10Hz)"
	XY_STRING LEFT_MARGIN, 9, "Boot   (IRQ3):      ( 0Hz)"
	XY_STRING_LIST_END
