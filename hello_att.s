# hello_att.s
.section .data
msg:
  .ascii "Hello, World!\n"
  len = . - msg

.section .text
.globl _start

_start:
  #write(1, msg, len)
  movq $1, %rax         # syscall: write
  movq $1, %rdi         # fd: stdout
  leaq msg(%rip), %rsi  # message (position-independent)
  movq $len, %rdx       #length
  syscall

  #exit(0)
  movq $60, %rax        # syscall: exit
  xorq %rdi, %rdi       # status : 0
  syscall
