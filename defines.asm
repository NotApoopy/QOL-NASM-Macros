; these ones defines things in .data from .text,

%macro DEFINEBYTES 2+
    section .data
        %1 db %2
    section .text
%endmacro

%macro RESERVEBYTES 2+
    section .bss
        %1 resb %2
    section .text
%endmacro

%macro DEFINEWORD 2+
    section .data
        %1 dw %2
    section .text
%endmacro

%macro RESERVEWORD 2+
    section .bss
        %1 resw %2
    section .text
%endmacro

; have 0 order i am just pasting from my original file

; wait thats it?
; i aint gonna add more too much time