
%define O_RDONLY      0x00
%define O_WRONLY      0x1
%define O_RDWR	      0x2
%define O_CREAT	      0x40
%define O_EXCL	      0x80
%define O_TRUNC	      0x200
%define O_APPEND      0x400
%define O_NONBLOCK    0x800
%define O_DIRECTORY   0x10000
%define O_CLOEXEC	  0x80000

%macro WRITE 3
    
    push rdi
    push rsi
    push rdx
    push rcx
    push r11

    mov rax, 1
    mov rdi, %1
    mov rsi, %2
    mov rdx, %3
    syscall

    pop r11
    pop rcx
    pop rdx
    pop rsi
    pop rdi
%endmacro


%macro exit 1           ; also you may need {} for some of these
    mov rax, 60         ; %0 IS macro arg count and %1-19034143924234 are arguments
    mov rdi, %1
    syscall
%endmacro

%macro PRINT 1  ; yo where the comments gone??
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

%macro OPEN 2-3                     ; i cant read in github.dev
    mov rax, 2
    mov rdi, %1                       ;      %3 is mode
    mov rsi, %2
    %if %0 == 3
        mov rdx, %3
    %endif    
    syscall
%endmacro
    
%macro CLOSE 1                              ; %1 is fd
    mov rdi, %1 
    mov rax, 3
    syscall
%endmacro


%macro READ 2
section .bss
    %1 resb %2
section .text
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
%endmacro

; the CC macros are just normal ones but with more options


%macro PRINTCC 2
    mov rax, 1
    mov rdi, 1
    mov rsi, %1
    mov rdx, %2
    syscall
%endmacro



%macro READCC 2-3
    %if %0 == 2
        section .bss
            %1 resb %2
        section .text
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
    %elif %0 == 3
        section .bss
            %2 resb %3

        section .text
            push rdi
            push rsi
            push rdx

            mov rdi, %1
            mov rax, 0
            mov rsi, %2
            mov rdx, %3
            syscall

            pop rdx
            pop rsi
            pop rdi
    %endif
%endmacro