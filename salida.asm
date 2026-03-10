section .data
fmt_str_d db "%d", 0
fmt_str_s db "%s", 0
fmt_newline db 10, 0
string_0 db ",", 0

section .text
extern printf
extern ExitProcess
default rel

global _main_impl
_main_impl:
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov rax, 1
    mov [rbp - 8], rax
    jmp ETIQUETA_2
ETIQUETA_1:
    mov rax, [rbp - 8]
    mov rdx, rax
    lea rcx, [fmt_str_d]
    sub rsp, 32
    call printf
    add rsp, 32
    lea rax, [string_0]
    mov rdx, rax
    lea rcx, [fmt_str_s]
    sub rsp, 32
    call printf
    add rsp, 32
ETIQUETA_3:
    mov rax, [rbp - 8]
    push rax
    mov rax, 1
    mov rbx, rax
    pop rax
    add rax, rbx
    mov [rbp - 8], rax
ETIQUETA_2:
    mov rax, [rbp - 8]
    push rax
    mov rax, 5
    mov rbx, rax
    pop rax
    cmp rax, rbx
    jle ETIQUETA_5
    mov rax, 0
    jmp ETIQUETA_6
ETIQUETA_5:
    mov rax, 1
ETIQUETA_6:
    test rax, rax
    jnz ETIQUETA_1
ETIQUETA_4:
    mov rax, 0
    mov rsp, rbp
    pop rbp
    ret
global main
main:
    sub rsp, 40
    call _main_impl
    xor rcx, rcx
    call ExitProcess
    add rsp, 40