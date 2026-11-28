%macro exit 1 ; %1 is exit code
mov rax, 60
mov rdi, %1
syscall
%endmacro


%macro PRINT 1 ; this most def works
section .data
    %%msg db %1
    %%msglen equ $-%%msg
section .text
    mov rax, 1
    mov rdi, 1
    mov rsi, %%msg
    mov rdx, %%msglen
    syscall
%endmacro

%macro PRINTCC 2 ; i think i meant for this to be PRINT but you can pass along a existing value???? idk TBH theres already a print macro
section .data    ; dont use this one
    %1 db %2
    %%msglen equ $-%1   
section .text
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %%msglen
    syscall
%endmacro

%macro READ 2 ; sys_read, arg 1 is name of BUFFER and %2 is the length, ima test it
section .bss
    %1 resb %2
section .text
    push rax
    push rdi
    push rsi
    push rdx

    mov rax, 0
    mov rdi, 0
    mov rsi, %1
    mov rdx, %2
    syscall

    pop rdx
    pop rsi
    pop rdi
    pop rax
%endmacro