include \masm32\include\masm32rt.inc
include \masm32\macros\macros.asm
includelib \masm32\lib\masm32.lib
includelib \masm32\lib\gdi32.lib
includelib \masm32\lib\user32.lib
includelib \masm32\lib\kernel32.lib

.code
start:
  mov eax,sval(input("enter first integer"))
  mov ebx,eax
  mov eax,sval(input("enter second integer"))

 cmp ebx,eax
 jg Greater
 jmp Greater

Greater:
   print chr$("Correct"),13,10
   jmp Done

print chr$("Wrong"),13,10
 

 cmp eax,0
 je zero
 jmp zero

zero:
  print chr$("error"),13,10
jmp Done

xor edx,edx
idiv eax
print chr$("Quotient"),13,10
print str$(edx)


imul ebx,eax
print str$(ebx)

cmp ebx,100
jg Higher
jmp Higher

Higher:
 print chr$("high"),13,10

Done:
exit
end start
