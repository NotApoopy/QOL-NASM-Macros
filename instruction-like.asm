; instruction-like macros

%macro copy 3-4

    push rsi
    push rdi
    push rcx

    %if %0 == 4
        %if %4 == 0
            cld
            mov rsi, %1
            mov rdi, %2
            mov rcx, %3
            rep movsb
        %elif %4 == 1
            std
            mov rsi, %1
            mov rdi, %2
            mov rcx, %3
            rep movsb
            cld
        %else
            mov rsi, %1
            mov rdi, %2
            mov rcx, %3
            rep movsb
        %endif

    %else
        cld
        mov rsi, %1
        mov rdi, %2
        mov rcx, %3
        rep movsb
    %endif

    pop rcx
    pop rdi
    pop rsi

%endmacro

; instruction-like macros