; rcx - 1. parameter, rdx - 2. parametr, r8 - 3. parametr, r9 - 4. parametr, další parametry na zázobníku

; fuck ass windows "wrappery" protože windows nema fixní syscalls jako linux a normální program je prej ani nemuže používat, takže se musí používat tyto wrappery pro nějaký kernell dll
extern GetStdHandle
extern WriteFile

global helloWorld

section .data
    msg db "Hello World!", 13, 10 ; 13 a 10 je \r\n což je nový řádek ve windows
    msgLen equ $-msg

section .bss
writtenData resd 1

section .text
helloWorld:
    sub rsp, 40 ; reserve space for WriteFile parameters (40 bytes), a ta adresa by měla být dělitelná 16 protože windows, idk

    mov rcx, -11 ; Získáná STD_OUTPUT_HANDLE coz rika ze budeme vypisovat (do konzole)
    call GetStdHandle

    mov rcx, rax ; handle vyse jsem si vyzadal handle pro stdout
    lea rdx, [rel msg] ; buffer s daty
    mov r8,msgLen ; delka dat
    lea r9, [rel writtenData] ; zapíše do writtenData kolik bajtů dat se actualy zapsalo
    mov qword [rsp + 32], 0 ; pro nějakou asynchroní sračku, ma to být NULL pokud se to nepoužívá
    call WriteFile

    add rsp,40 ; posunutí pointru na stack spatky

    ret ; prostě return