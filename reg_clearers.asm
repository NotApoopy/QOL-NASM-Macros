; these can clear registers, very QOL i know


%macro CLEAR_REG 1 ; clears a single registers
xor %1, %1
%endmacro

%macro CLEAR_GPO_REGS 0 ; clears all the general purpose registers (besides stack pointers and r8 - r15)
    xor rax, rax    
    xor rbx, rbx    
    xor rcx, rcx    
    xor rdx, rdx    
    xor rsi, rsi    
    xor rdi, rdi    
%endmacro

%macro CLEAR_GPO_NREGS 0 ; clears rest of general purpose registers
    xor r8, r8
    xor r9, r9
    xor r10, r10
    xor r11, r11
    xor r12, r12
    xor r13, r13
    xor r14, r14
    xor r15, r15
%endmacro
