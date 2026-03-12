	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 14, 0	sdk_version 14, 4
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh0:
	adrp	x0, l_.str@PAGE
Lloh1:
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	sub	x8, x29, #4
	str	x8, [sp]
Lloh2:
	adrp	x0, l_.str.1@PAGE
Lloh3:
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_scanf
	ldur	s0, [x29, #-4]
	fmov	s1, #3.00000000
	fmul	s1, s0, s1
	fmul	s1, s0, s1
	fmul	s1, s0, s1
	fmul	s1, s0, s1
	fadd	s2, s0, s0
	fmul	s2, s0, s2
	fmul	s2, s0, s2
	fmul	s2, s0, s2
	fmadd	s1, s1, s0, s2
	fmov	s2, #-5.00000000
	fmul	s2, s0, s2
	fmul	s2, s0, s2
	fmadd	s1, s2, s0, s1
	fmsub	s1, s0, s0, s1
	fmov	s2, #7.00000000
	fmadd	s0, s0, s2, s1
	fmov	s1, #-6.00000000
	fadd	s0, s0, s1
	fcvt	d0, s0
	str	d0, [sp]
Lloh4:
	adrp	x0, l_.str.2@PAGE
Lloh5:
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	mov	w0, #0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	ret
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"Enter x: "

l_.str.1:                               ; @.str.1
	.asciz	"%f"

l_.str.2:                               ; @.str.2
	.asciz	"3x^5+2x^4-5x^3-x^2+7x-6: %f\n"

.subsections_via_symbols
