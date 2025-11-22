include \masm32\include\masm32rt.inc
include \masm32\macros\macros.asm
includelib \masm32\lib\masm32.lib
includelib \masm32\lib\gdi32.lib
includelib \masm32\lib\user32.lib
includelib \masm32\lib\kernel32.lib

.code
start:
   mov eax,sval(input("enter first number:"))
   mov ebx,sval(input("enter second number:"))
   add eax,ebx
   print chr$("addition is ")
   print str$(eax)
    exit
end start
