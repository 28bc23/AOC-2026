; rcx - 1. parameter, rdx - 2. parametr, r8 - 3. parametr, r9 - 4. parametr, další parametry na zázobníku

extern OpenFile
extern ReadFile

extern GetStdHandle
extern WriteFile

global Day1p1

section .data
	filePath db "..\Inputs\Day1\input1.txt", 0
	bytesToRead equ 3

section .bss
	ofstruct resb 136
	dataLine resb bytesToRead
	numBytesRead resd 1
	writtenData resd 1

section .text
Day1p1:
	sub rsp, 40

	; OpenFile call - getting file handle
	lea rcx, [rel filePath]
	lea rdx, [rel ofstruct]
	xor r8,r8
	call OpenFile

	; ReadFile
	mov rcx,rax
	lea rdx,[rel dataLine]
	mov r8, bytesToRead
	lea r9, [rel numBytesRead]
	mov qword [rsp + 32], 0
	call ReadFile


	; test print
	mov rcx, -11
    call GetStdHandle

    mov rcx, rax
    lea rdx, [rel dataLine]
    mov r8,bytesToRead
    lea r9, [rel writtenData]
    mov qword [rsp + 32], 0
    call WriteFile

	add rsp,40
	ret
