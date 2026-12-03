extern PrintText
extern NumToAscii

extern OpenFile
extern ReadFile
extern GetProcessHeap
extern HeapAlloc
extern HeapFree
extern GetFileSizeEx
extern CloseHandle


global Day2p1

section .data
	filePath db "..\Inputs\Day2\input1.txt", 0
	waypoints db "roygbv"
	endWaypoint equ 'v'
	newLine db 10

section .bss
	ofstruct resb 136
	fileHandle resq 1
	fileSize resq 1
	heapHandle resq 1
	heapPointer resq 1
	bytesLoaded resd 1

section .text

Day2p1:
	sub rsp, 40

	; OpenFile call - getting file handle
	; lea rcx, [rel filePath]
	lea rdx, [rel ofstruct]
	xor r8,r8
	call OpenFile
	mov [rel fileHandle], rax

	; Get File size
	mov rcx, [rel fileHandle]
	lea rdx, [rel fileSize]
	call GetFileSizeEx

	; Get Process heap handle
	call GetProcessHeap
	mov [rel heapHandle], rax

	; Allocate memory on heap
	mov rcx,rax
	mov rdx, 8 | 4 ; HEAP_ZERO_MEMORY and HEAP_GENERATE_EXCEPTIONS
	mov r8,[rel fileSize]
	call HeapAlloc
	mov [rel heapPointer], rax ; save heap pointer

	; ReadFile and store it to heap
	mov rcx,[rel fileHandle]
	mov rdx,[rel heapPointer]
	mov r8, [rel fileSize]
	lea r9, [rel bytesLoaded]
	mov qword [rsp + 32], 0
	call ReadFile

	lea r8, [rel waypoints] ; Current pos in waypoints
	xor r10, r10 ; moves counter

	mov r9, [rel heapPointer] ; waypoint goal pointer

shift:
	inc r8
	inc r10

	mov cl, [r8]
	cmp cl,[r9]
	je goal

rotationCheck:
	cmp cl,endWaypoint
	jne shift

	lea r8, [rel waypoints - 1] ; decreasing by 1 bc we want to go on the first and on the start of shift we instantly increase r8 by 1 so if we wont decrease it, it will skip first byte
	jmp shift

goal:
	inc r9

	mov r11, [rel heapPointer]
	add r11, [rel fileSize]

	cmp r9,r11
	jb rotationCheck

	; Convert counter to ascii
	mov rcx,r10
	call NumToAscii

	; Print counter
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