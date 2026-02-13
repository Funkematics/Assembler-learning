.section .data
char:
  .ascii "Ztest"

.section .text
.globl _start

_start:
  #Print leter 'A'
  movq $1, %rax           #write syscall
  movq $1, %rdi           #stdout
  leaq char(%rip), %rsi   #Address of 'A'
  movq $5, %rdx           #print 1 byte
  syscall

  #Do it again
  movq $1, %rax           #write syscall
  movq $1, %rdi           #stdout
  leaq char(%rip), %rsi   #Address of 'A'
  movq $5, %rdx           #print 1 byte
  syscall

  movq $60, %rax
  movq $0, %rdi
  syscall
