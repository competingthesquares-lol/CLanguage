	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 14, 0	sdk_version 14, 4
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh0:
	adrp	x0, l_.str@PAGE
Lloh1:
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	add	x8, sp, #12
	str	x8, [sp]
Lloh2:
	adrp	x0, l_.str.1@PAGE
Lloh3:
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_scanf
	ldrsw	x8, [sp, #12]
	mov	w19, #26215
	movk	w19, #26214, lsl #16
	smull	x8, w8, w19
	lsr	x9, x8, #63
	asr	x8, x8, #35
	add	w20, w8, w9
	str	x20, [sp]
Lloh4:
	adrp	x0, l_.str.2@PAGE
Lloh5:
	add	x0, x0, l_.str.2@PAGEOFF
	bl	_printf
	mov	w8, #-20
	ldr	w9, [sp, #12]
	madd	w8, w20, w8, w9
	str	w8, [sp, #12]
	smull	x8, w8, w19
	lsr	x9, x8, #63
	asr	x8, x8, #34
	add	w20, w8, w9
	str	x20, [sp]
Lloh6:
	adrp	x0, l_.str.3@PAGE
Lloh7:
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	mov	w8, #-10
	ldr	w9, [sp, #12]
	madd	w8, w20, w8, w9
	str	w8, [sp, #12]
	smull	x8, w8, w19
	lsr	x9, x8, #63
	asr	x8, x8, #33
	add	w19, w8, w9
	str	x19, [sp]
Lloh8:
	adrp	x0, l_.str.4@PAGE
Lloh9:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_printf
	ldr	w8, [sp, #12]
	add	w9, w19, w19, lsl #2
	sub	w8, w8, w9
	str	x8, [sp]
Lloh10:
	adrp	x0, l_.str.5@PAGE
Lloh11:
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	mov	w0, #0
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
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
	.asciz	"Enter an amount: "

l_.str.1:                               ; @.str.1
	.asciz	"%d"

l_.str.2:                               ; @.str.2
	.asciz	"$20 bills: %d\n"

l_.str.3:                               ; @.str.3
	.asciz	"$10 bills: %d\n"

l_.str.4:                               ; @.str.4
	.asciz	"$5 bills %d\n"

l_.str.5:                               ; @.str.5
	.asciz	"$1 bills %d\n"

.subsections_via_symbols
