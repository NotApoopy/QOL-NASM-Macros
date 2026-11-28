; this is basically jump if instructions (e.g je) but without manual label

; also none of these have been tested much, i wrote, looked, tested ~2 and hoped

%macro execE 1 ; execute if equal
    jne %%skip
    %1
%%skip:
%endmacro

%macro execNE 1 ; execute if not equal
    je %%skip
    %1
%%skip:
%endmacro

%macro execNB 1 ; execute if not blue
    jb %%skip
    %1
%%skip:
%endmacro

%macro execS 1 ; execute if S??? idk what js instruction does tbh
    jns %%skip
    %1
%%skip:
%endmacro

%macro execNS 1 ; execute if not S idk what these are, i am just includes
    js %%skip
    %1
%%skip:
%endmacro

%macro execG 1 ; execute if greater, i !remember 1836
    jng %%skip
    %1
%%skip:
%endmacro

%macro execNG 1 ; execute if not greater, i !remember 189
    jg %%skip
    %1
%%skip:
%endmacro

%macro execB 1 ; execute if below
    jnb %%skip
    %1
%%skip:
%endmacro

; YES NO MORE COMMENTING for now..