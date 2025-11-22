INCLUDE \masm32\include\masm32rt.inc

.DATA
    X DWORD 200
    Y DWORD 5
    Z DWORD 5

.CODE
start:
    ; X = X - Y * Z + 30

    ; Step 1: Multiply Y * Z using the stack
    mov eax, Y
    push eax           ; push Y
    mov eax, Z
    push eax           ; push Z
    pop ebx            ; ebx = Z
    pop eax            ; eax = Y
    imul eax, ebx      ; eax = Y * Z

    push eax           ; push result of Y*Z

    ; Step 2: X - (Y*Z)
    mov eax, X
    pop ebx            ; ebx = (Y*Z)
    sub eax, ebx       ; eax = X - Y*Z

    push eax           ; push (X - Y*Z)

    ; Step 3: Add 30
    mov eax, 30
    pop ebx            ; ebx = (X - Y*Z)
    add eax, ebx       ; eax = (X - Y*Z) + 30

    mov X, eax         ; store back result into X

    ; Step 4: Display result
    print "Final Value of X = "
    print str$(X), 13, 10

    exit
END start
