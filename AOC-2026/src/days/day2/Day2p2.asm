extern PrintText
extern NumToAscii
extern Day2p1

extern OpenFile
extern ReadFile
extern GetProcessHeap
extern HeapAlloc
extern HeapFree
extern GetFileSizeEx
extern CloseHandle
extern CreateFileA
extern WriteFile


global Day2p2

section .data
	filePath db "..\Inputs\Day2\input1.txt", 0
	outFilePath db "..\Inputs\Day2\input2.txt", 0
	newLine db 10

section .bss
	ofstruct resb 136
	fileHandle resq 1
	fileSize resq 1
	heapHandle resq 1
	heapPointer resq 1
	bytesLoaded resd 1
	rCounter resq 1
	oCounter resq 1
	yCounter resq 1
	gCounter resq 1
	bCounter resq 1
	vCounter resq 1

section .text

Day2p2:
	sub rsp, 56

	; OpenFile call - getting file handle
	lea rcx, [rel filePath]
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

	; close file
	mov rcx, [rel fileHandle]
	call CloseHandle

	mov r8, [rel heapPointer]

count:
	cmp [r8],'r'
	je incR

	cmp [r8],'o'
	je incO

	cmp [r8],'y'
	je incY

	cmp [r8],'g'
	je incG

	cmp [r8],'b'
	je incB

	cmp [r8],'v'
	je incV


	jmp checkCountEnd

incR:
	inc qword [rel rCounter]
	jmp checkCountEnd

incO:
	inc qword [rel oCounter]
	jmp checkCountEnd

incY:
	inc qword [rel yCounter]
	jmp checkCountEnd

incG:
	inc qword [rel gCounter]
	jmp checkCountEnd

incB:
	inc qword [rel bCounter]
	jmp checkCountEnd

incV:
	inc qword [rel vCounter]
	jmp checkCountEnd

checkCountEnd:
	inc r8

	mov ecx, dword [rel bytesLoaded]
	add rcx, [rel heapPointer]

	cmp r8, rcx
	jb count

	mov r8, [rel heapPointer]

write:
	
	mov ecx, dword [rel bytesLoaded]
	add rcx, [rel heapPointer]

	cmp r8, rcx
	jae end
	

	mov rcx, [rel rCounter]
	test rcx,rcx
	jnz rWrite

	mov rcx, [rel vCounter]
	test rcx,rcx
	jnz vWrite

	mov rcx, [rel bCounter]
	test rcx,rcx
	jnz bWrite

	mov rcx, [rel gCounter]
	test rcx,rcx
	jnz gWrite

	mov rcx, [rel yCounter]
	test rcx,rcx
	jnz yWrite

	mov rcx, [rel oCounter]
	test rcx,rcx
	jnz oWrite

	jmp end

rWrite:
	dec qword [rel rCounter]
	mov [r8], 'r'
	inc r8
	jmp write

oWrite:
	dec qword [rel oCounter]
	mov [r8], 'o'
	inc r8
	jmp write

yWrite:
	dec qword [rel yCounter]
	mov [r8], 'y'
	inc r8
	jmp write

gWrite:
	dec qword [rel gCounter]
	mov [r8], 'g'
	inc r8
	jmp write

bWrite:
	dec qword [rel bCounter]
	mov [r8], 'b'
	inc r8
	jmp write
	
vWrite:
	dec qword [rel vCounter]
	mov [r8], 'v'
	inc r8
	jmp write

end:
	mov rcx, [rel heapPointer]
	mov rdx, [rel bytesLoaded]
	call PrintText

	lea rcx, [rel newLine]
	mov rdx, 1
	call PrintText

	lea rcx, [rel outFilePath]
	mov rdx, 0x40000000 | 0x80000000 ; GENERIC_WRITE and GENERIC_READ
	mov r8, 4 | 1 | 2 ; FILE_SHARE_DELETE and FILE_SHARE_READ and FILE_SHARE_WRITE
	xor r9, r9
	mov dword [rsp + 32], 2 ; CREATE_ALWAYS (if it exists it rewrites it to 0 bytes)
	mov dword [rsp + 40], 128 ; FILE_ATTRIBUTE_NORMAL (just normal file)
	mov qword [rsp + 48], 0
	call CreateFileA

	mov [rel fileHandle], rax

	mov rcx, rax
	mov rdx, [rel heapPointer]
	mov r8d, dword [rel bytesLoaded]
	lea r9, [rel bytesLoaded]
	mov qword [rsp + 32], 0
	call WriteFile

	mov rcx, [rel fileHandle]
	call CloseHandle

	mov rcx, [rel heapHandle]
	xor rdx,rdx
	mov r8, [rel heapPointer]
	call HeapFree

	mov rcx, outFilePath
	call Day2p1

	add rsp,56 
	ret