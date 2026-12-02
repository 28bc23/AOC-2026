; Prints data to console, Pointer to data in rcx, length of data in rdx, need reservation of 32 byts

extern GetStdHandle
extern WriteFile

global PrintText

section .bss
writtenData resd 1

section .text
PrintText:
    sub rsp, 40

    ; save parameters to stack
    mov [rsp + 48], rcx
    mov [rsp + 56], rdx

    mov rcx, -11 ; Get handle for console output
    call GetStdHandle

    mov dword [rel writtenData], 0

    mov rcx, rax
    mov rdx, [rsp + 48]
    mov r8, [rsp + 56]
    lea r9, [rel writtenData]
    mov qword [rsp + 32], 0
    call WriteFile

    mov eax, [rel writtenData] ; return of how many bytes ware actualy written

    add rsp,40

    ret