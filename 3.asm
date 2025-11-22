include \masm32\include\masm32rt.inc

.data
    num db 32 dup(?)

.code
start:
    input "Enter any number: ", num, sizeof num
    mov eax, sval(num)
    print chr$("You entered: ")
    print str$(eax)
    print chr$(13, 10)
    exit
end start
