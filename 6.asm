INCLUDE \masm32\include\masm32rt.inc

.DATA
    num1 DWORD ?
    num2 DWORD ?

.CODE
start:
    print "Enter first number: "
    mov eax, input()      ; get first number
    mov num1, eax

    print "Enter second number: "
    mov eax, input()      ; get second number
    mov num2, eax

    mov eax, num1
    cmp eax, num2
    je Equal
    jg FirstGreater
    jl SecondGreater

FirstGreater:
    print "First input is greater", 13,10
    jmp Done

SecondGreater:
    print "Second input is greater", 13,10
    jmp Done

Equal:
    print "They are equal", 13,10

Done:
    exit
END start
