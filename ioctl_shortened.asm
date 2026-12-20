; ioctl TERMINAL macros

%macro TCGETS 2

    push rdi
    push rsi
    push rdx
    push rcx
    push r11

    mov rax, 16
    mov rdi, %1
    mov rsi, 0x5401
    mov rdx, %2
    syscall


    pop r11
    pop rcx
    pop rdx
    pop rsi
    pop rdi
%endmacro

%macro TCSETS 2

    push rdi
    push rsi
    push rdx
    push rcx
    push r11

    mov rax, 16
    mov rdi, %1
    mov rsi, 0x5402
    mov rdx, %2
    syscall


    pop r11
    pop rcx
    pop rdx
    pop rsi
    pop rdi
%endmacro

; ioctl TERMINAL macros

