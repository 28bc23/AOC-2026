; rcx - 1. parameter, rdx - 2. parametr, r8 - 3. parametr, r9 - 4. parametr, další parametry na zázobníku

extern PrintText

extern OpenFile
extern ReadFile

global Day1p1

section .data
	filePath db "..\Inputs\Day1\input1.txt", 0
	bytesToRead equ 4

section .bss
	ofstruct resb 136
	fileHandle resq 1
	dataLine resb bytesToRead
	numBytesRead resd 1

section .text
Day1p1:
	sub rsp, 40

	; OpenFile call - getting file handle
	lea rcx, [rel filePath]
	lea rdx, [rel ofstruct]
	xor r8,r8
	call OpenFile
	mov [rel fileHandle], rax

processLine:
	; ReadFile
	mov rcx,[rel fileHandle]
	lea rdx,[rel dataLine]
	mov r8, bytesToRead
	lea r9, [rel numBytesRead]
	mov qword [rsp + 32], 0
	call ReadFile

	mov eax, [rel numBytesRead]
    test eax, eax
    jz processed ; if eax is 0 (no more data) then jump to processed (exit loop)

	lea rcx,[rel dataLine]
	mov rdx,bytesToRead
	call PrintText ; print line that is being processed

	jmp processLine

processed:
	add rsp,40
	ret
