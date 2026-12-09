extern PrintText
extern NumToAscii

extern OpenFile
extern ReadFile
extern GetProcessHeap
extern HeapAlloc
extern HeapFree
extern GetFileSizeEx
extern CloseHandle


global Day3p1

section .data
	newLine db 10

section .bss
	ofstruct resb 136
	fileHandle resq 1
	fileSize resq 1
	heapHandle resq 1
	heapPointer resq 1
	heapEndPointer resq 1
	bytesLoaded resd 1
	sideLen resd 1
	heapSideLen resd 1

section .text

Day3p1:
	sub rsp, 48

	push rbx

	; OpenFile call - getting file handle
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

	mov r11,[rel heapPointer]
sideLenLoop:
  inc [rel heapSideLen]

  cmp [r11],10 ; \n
  je start

  inc r11

  cmp [r11],13 ; \r
  je sideLenLoop

  inc [rel sideLen]

  jmp sideLenLoop

start:
  mov r11,[rel heapPointer] ; index x
  dec r11
  mov r9, [rel heapPointer] ; lineStart
  xor r10,r10 ; counter

  mov eax,[rel bytesLoaded]
  add rax,[rel heapPointer]
  mov [rel heapEndPointer],rax
loop:
  inc r11


  cmp r11, [rel heapEndPointer]
  jae end

  cmp [r11],13
  je loop

  cmp [r11],10
  je loop

  cmp [r11],'#'
  je checkTreeSquares
  
  ; Check if we are at end of the line
  mov edx, [rel sideLen]
  lea rcx,[r9 + rdx - 1]
  cmp r11,rcx
  jae moveToNewLine

  jmp loop

moveToNewLine:
  mov eax,[rel heapSideLen]
  add r9,rax
  mov r11,r9
  dec r11
  jmp loop

checkTreeSquares:
  xor r8,r8 ; offset (square side len)

  ; end of line
  mov eax,[rel sideLen]
  lea rbx,[r9 + rax - 1]

  mov eax,[rel sideLen]
  lea rbx,[r9 + rax - 1]
  
squareLoop:
  inc r8

  ; check right

  ; check if overflow
  lea rcx,[r11 + r8]
  cmp rcx, rbx
  jae loop

  cmp [rcx],'#'
  jne squareLoop


  ; Check down 

  ; check if overflow
  mov eax, [rel heapSideLen]
  mul r8
  lea rcx, [r11 + rax]
  cmp rcx, [rel heapEndPointer]
  jae loop

  cmp [rcx],'#'
  jne squareLoop

  ; Check diagonal

  mov eax, [rel heapSideLen]
  mul r8
  add rax,r8
  lea rcx, [r11 + rax]

  cmp [rcx],'#'
  jne squareLoop

  inc r10
  jmp squareLoop

end:
  mov rcx,r10
  call NumToAscii

  mov rcx, rax
  call PrintText

	mov rcx, [rel heapHandle]
	xor rdx,rdx
	mov r8, [rel heapPointer]
	call HeapFree

	mov rcx, [rel fileHandle]
	call CloseHandle

	pop rbx

	add rsp,48
	ret
