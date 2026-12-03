; rcx - 1. parameter, rdx - 2. parametr, r8 - 3. parametr, r9 - 4. parametr, další parametry na zázobníku

extern PrintText
extern AsciiToNum
extern NumToAscii

extern OpenFile
extern ReadFile
extern GetProcessHeap
extern HeapAlloc
extern HeapFree
extern GetFileSizeEx
extern CloseHandle

global Day1p1

section .data
	filePath db "..\Inputs\Day1\input1.txt", 0
	bytesToRead equ 4
	commonIdsMsg db "most common IDs",10
	commonIdsMsgLen equ $-commonIdsMsg
	newLine db 10

section .bss
	ofstruct resb 136 ; ofstruct structure
	fileHandle resq 1
	fileSize resq 1 ; LARGE_INTEGER structure
	heapHandle resq 1
	heapPointer resq 1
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

	; Get File size
	mov rcx, [rel fileHandle]
	lea rdx, [rel fileSize] ; LARGE_INTEGER structure
	call GetFileSizeEx

	; get handle for heap of this process
	call GetProcessHeap
	mov [rel heapHandle], rax

	; Allocate memory on heap
	mov rcx,rax
	mov rdx, 8 | 4 ; HEAP_ZERO_MEMORY (sets allocated mem to zeros) and HEAP_GENERATE_EXCEPTIONS (throws exceptions insted of returning NULL when error)
	mov r8,[rel fileSize] ; get size of opened file
	lea r8, [r8 * 2 + 8] ; allocate 2times the size of there was each id unique and add another 8 for end detection
	call HeapAlloc

	mov [rel heapPointer], rax ; save heap pointer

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

	mov r8, [rel heapPointer]

	mov ch, [rel dataLine]
	mov bl, [rel dataLine + 1]
	mov bh, [rel dataLine + 2]

findInHeap:
	mov ax, [r8]
	mov cl, [r8 + 2]

	test al, al
	jz addNewId

	cmp al, ch
	jne notEqual

	cmp ah, bl
	jne notEqual

	cmp cl, bh
	jne notEqual

	inc dword [r8 + 4]

	jmp processLine

notEqual:
	add r8, 8
	jmp findInHeap

addNewId:
	mov eax, [rel dataLine]
	mov [r8], eax
	mov dword [r8 + 4], 1
	jmp processLine

processed:
	mov r8, [rel heapPointer]
	sub r8,4

	xor eax,eax ; most often max val
	xor ecx,ecx
	xor edx,edx ; third most often max val
	xor r12,r12 ; most often
	xor r13,r13
	xor r14,r14 ; third most often

	mov r9, [rel fileSize]
	lea r9, [r9 * 2 + 8]
	add r9, [rel heapPointer]

findBiggestThree:
	add r8, 8

	mov ebx, [r8]

	cmp ebx,eax
	jg newBiggest

	cmp ebx,ecx
	jg newScBiggest

	cmp ebx,edx
	jg newThBiggest

	mov ebx, [r8-4]
	test ebx, ebx ; no more lines
	jz FindBiggestEnd

	cmp r8, r9
	jae FindBiggestEnd

	jmp findBiggestThree


newBiggest:
	; SHIFT DOWN current second to third
	mov edx, ecx
	mov r14, r13

	; SHIFT DOWN current first to second
	mov ecx, eax
	mov r13, r12

	; SAVE NEW FIRST
	mov eax, ebx
	lea r12, [r8-4]

	jmp findBiggestThree

newScBiggest:
	; SHIFT DOWN current second to third
	mov edx, ecx
	mov r14, r13

	; SAVE NEW SECOND
	mov ecx, ebx
	lea r13, [r8-4]
	jmp findBiggestThree

newThBiggest:
	; SAVE NEW THIRD
	mov edx, ebx
	lea r14, [r8-4]
	jmp findBiggestThree

FindBiggestEnd:

	lea rcx, [rel commonIdsMsg]
	mov rdx, commonIdsMsgLen
	call PrintText

	; Print biggest num
	mov rcx, r12
	mov rdx, 4
	call PrintText


	; Print second biggest num
	mov rcx, r13
	mov rdx, 4
	call PrintText


	; Print third biggest num
	mov rcx, r14
	mov rdx, 4
	call PrintText

	mov rcx,r12
	mov rdx, 3
	call AsciiToNum

	mov r12,rax

	mov rcx,r13
	mov rdx, 3
	call AsciiToNum

	mul r12

	mov r12,rax

	mov rcx,r14
	mov rdx, 3
	call AsciiToNum

	mul r12

	mov rcx, rax
	call NumToAscii

	; Print multiplication
	mov rcx, rax
	call PrintText

	mov rcx, newLine
	mov rdx, 1
	call PrintText

	mov rcx, [rel heapHandle]
	xor rdx,rdx
	mov r8, [rel heapPointer]
	call HeapFree

	mov rcx, [rel fileHandle]
	call CloseHandle

	add rsp,40
	ret
