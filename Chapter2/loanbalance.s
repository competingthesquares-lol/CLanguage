	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 14, 0	sdk_version 14, 4
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
Lloh0:
	adrp	x0, l_.str@PAGE
Lloh1:
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	add	x8, sp, #28
	str	x8, [sp]
Lloh2:
	adrp	x19, l_.str.1@PAGE
Lloh3:
	add	x19, x19, l_.str.1@PAGEOFF
	mov	x0, x19
	bl	_scanf
Lloh4:
	adrp	x0, l_.str.2@PAGE
Lloh5:
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	add	x8, sp, #24
	str	x8, [sp]
	mov	x0, x19
	bl	_scanf
Lloh6:
	adrp	x0, l_.str.3@PAGE
Lloh7:
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	add	x8, sp, #20
	str	x8, [sp]
	mov	x0, x19
	bl	_scanf
	ldr	s0, [sp, #24]
	mov	w8, #1150681088
	fmov	s1, w8
	fdiv	s8, s0, s1
	ldr	s0, [sp, #28]
	ldr	s1, [sp, #20]
	fsub	s1, s0, s1
	fmadd	s0, s0, s8, s1
	str	s0, [sp, #28]
	fcvt	d0, s0
	str	d0, [sp]
Lloh8:
	adrp	x0, l_.str.4@PAGE
Lloh9:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_printf
	ldr	s0, [sp, #28]
	ldr	s1, [sp, #20]
	fsub	s1, s0, s1
	fmadd	s0, s0, s8, s1
	str	s0, [sp, #28]
	fcvt	d0, s0
	str	d0, [sp]
Lloh10:
	adrp	x0, l_.str.5@PAGE
Lloh11:
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	ldr	s0, [sp, #28]
	ldr	s1, [sp, #20]
	fsub	s1, s0, s1
	fmadd	s0, s0, s8, s1
	str	s0, [sp, #28]
	fcvt	d0, s0
	str	d0, [sp]
Lloh12:
	adrp	x0, l_.str.6@PAGE
Lloh13:
	add	x0, x0, l_.str.6@PAGEOFF
	bl	_printf
	mov	w0, #0
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"Enter amount of loan: "

l_.str.1:                               ; @.str.1
	.asciz	"%f"

l_.str.2:                               ; @.str.2
	.asciz	"Enter interest rate: "

l_.str.3:                               ; @.str.3
	.asciz	"Enter monthly payment: "

l_.str.4:                               ; @.str.4
	.asciz	"Balance remaining after first payment: %f\n"

l_.str.5:                               ; @.str.5
	.asciz	"Balance remaining after second payment: %f\n"

l_.str.6:                               ; @.str.6
	.asciz	"Balance remaining after third payment: %f\n"

.subsections_via_symbols
