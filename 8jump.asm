include \masm32\include\masm32rt.inc
include \masm32\macros\macros.asm
includelib \masm32\lib\masm32.lib
includelib \masm32\lib\gdi32.lib
includelib \masm32\lib\user32.lib
includelib \masm32\lib\kernel32.

.code
 start:
   mov eax,sval(input("enter first number"))
   mov ebx,eax

   mov eax,sval(input("enter second number"))
   
  cmp ebx,eax 
  je Equal
  jg FirstGreater
  jl SecondGreater

FirstGreater:
print "first input is greater",13,10
jmp Done

SecondGreater:
print "second input is greater",13,10
jmp Done 

Equal:
print "both are equal"
Done:
exit
end start
