; rcx - number to conwert, pointer to converted number returned in rax and size returned in rdx

global NumToAscii
global AsciiToNum

section .bss
	asciiBuf resb 20

section .text 
NumToAscii:
	lea r8, [rel asciiBuf + 20]
	mov r9, r8
	mov rax,rcx
	mov rcx, 10

convertLoop:
	xor rdx,rdx
	div rcx
	add dl, '0'

	dec r8
	mov [r8], dl


	test rax,rax
	jnz convertLoop

	mov rax, r8
    mov rdx, r9
    sub rdx, r8
    ret


AsciiToNum:
	; str start
	mov r8, rcx
	dec r8

	; str end
	mov r11, rcx 
	add r11, rdx

	; multiplayer
	mov rcx, 10

	xor rax,rax

convertLoop2:
	inc r8

	cmp r8, r11
	jae AsciiToNumEnd

	movzx r9, byte [r8]
	sub r9,'0'

	; Check if it is number
	cmp r9,9
	ja convertLoop2 ; if it isnt between 0 and 9 its not an number

	mul rcx

	add rax, r9

	jmp convertLoop2

AsciiToNumEnd:
	ret