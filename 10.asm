include \masm32\include\masm32rt.inc
include \masm32\macros\macros.asm
includelib \masm32\lib\masm32.lib
includelib \masm32\lib\gdi32.lib
includelib \masm32\lib\user32.lib
includelib \masm32\lib\kernel32.lib

.data
   X dd 200
   Y DD 5
   Z dD 5

.code
 start:
  mov eax,X
  push eax
  mov eax,Z
  push eax
  pop ebx
  pop eax
  imul eax,ebx
  push eax

  mov eax,X
  pop ebx
  sub eax,ebx

  mov eax,30
  pop ebx
  add eax,ebx

  mov X,eax

print chr$("display"),13,10
print str$(X),13,10

  exit
  end start
   
