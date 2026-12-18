; My favorute macros!!
; these are basically cmp smth, jmp to entire label for just some code
; these shorten it :D

; exec IF

%macro execE 1+
    jne %%skip
    %1
%%skip:
%endmacro

%macro execNE 1+
    je %%skip
    %1
%%skip:
%endmacro

%macro execS 1+
    jns %%skip
    %1
%%skip:
%endmacro

%macro execNS 1+
    js %%skip
    %1
%%skip:
%endmacro

%macro execG 1+
    jng %%skip
    %1
%%skip:
%endmacro

%macro execNG 1+
    jg %%skip
    %1
%%skip:
%endmacro

%macro execGE 1+
    jnge %%skip
    %1
%%skip:
%endmacro

%macro execNGE 1+
    jge %%skip
    %1
%%skip:
%endmacro

%macro execLE 1+
    jnle %%skip
    %1
%%skip:
%endmacro


%macro execNLE 1+
    jle %%skip
    %1
%%skip:
%endmacro


%macro execL 1+
    jnl %%skip
    %1
%%skip:
%endmacro

%macro execNL 1+
    jl %%skip
    %1
%%skip:
%endmacro

%macro execB 1+
    jnb %%skip
    %1
%%skip:
%endmacro

%macro execNB 1+
    jb %%skip
    %1
%%skip:
%endmacro

%macro execZ 1+
    jnz %%skip
    %1
%%skip:
%endmacro

%macro execNZ 1+
    jz %%skip
    %1
%%skip:
%endmacro

%macro execP 1+
    jnp %%skip
    %1
%%skip:
%endmacro

%macro execNP 1+
    jp %%skip
    %1
%%skip:
%endmacro

%macro execNO 1+
    jo %%skip
    %1
%%skip:
%endmacro

%macro execO 1+
    jno %%skip
    %1
%%skip:
%endmacro

%macro execNZOP 1+
    jz %%skip
    jo %%skip
    jp %%skip

    %1
%%skip:
%endmacro


; i aint COMMENTING all that
; its the oppisate of the jmp instructions
; and also have the indenifier like execE, je and i added some custom ones like execNZOP because i can, if it was a jmp instruction it would be jnzop which is kinda like jnae