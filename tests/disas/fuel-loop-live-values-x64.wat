;;! target = "x86_64"
;;! test = "compile"
;;! flags = '-Wfuel=100'

;; Twelve values live across a loop header, more than there are callee-saved
;; registers. The fuel check's call into the host is out of line and preserves
;; all registers, so it adds no spills of its own.

(module
  (func (param i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i32) (result i64)
    (loop $l
      (local.set 0 (i64.add (local.get 0) (local.get 1)))
      (local.set 1 (i64.add (local.get 1) (local.get 2)))
      (local.set 2 (i64.add (local.get 2) (local.get 3)))
      (local.set 3 (i64.add (local.get 3) (local.get 4)))
      (local.set 4 (i64.add (local.get 4) (local.get 5)))
      (local.set 5 (i64.add (local.get 5) (local.get 6)))
      (local.set 6 (i64.add (local.get 6) (local.get 7)))
      (local.set 7 (i64.add (local.get 7) (local.get 8)))
      (local.set 8 (i64.add (local.get 8) (local.get 9)))
      (local.set 9 (i64.add (local.get 9) (local.get 10)))
      (local.set 10 (i64.add (local.get 10) (local.get 11)))
      (local.set 11 (i64.add (local.get 11) (local.get 0)))
      (br_if $l (local.tee 12 (i32.sub (local.get 12) (i32.const 1)))))
    (i64.add (i64.add (i64.add (i64.add (i64.add (i64.add (i64.add (i64.add (i64.add (i64.add (i64.add (local.get 0) (local.get 1)) (local.get 2)) (local.get 3)) (local.get 4)) (local.get 5)) (local.get 6)) (local.get 7)) (local.get 8)) (local.get 9)) (local.get 10)) (local.get 11))))
;; wasm[0]::function[0]:
;;       pushq   %rbp
;;       movq    %rsp, %rbp
;;       movq    8(%rdi), %r10
;;       movq    0x18(%r10), %r10
;;       addq    $0x80, %r10
;;       cmpq    %rsp, %r10
;;       ja      0x196
;;   1c: subq    $0x70, %rsp
;;       movq    %rbx, 0x40(%rsp)
;;       movq    %r12, 0x48(%rsp)
;;       movq    %r13, 0x50(%rsp)
;;       movq    %r14, 0x58(%rsp)
;;       movq    %r15, 0x60(%rsp)
;;       movq    %rdx, %r13
;;       movq    %rcx, %rdx
;;       movq    %r8, %rcx
;;       movq    0x10(%rbp), %r11
;;       movq    %r11, 8(%rsp)
;;       movq    0x18(%rbp), %rax
;;       movq    %rax, 0x10(%rsp)
;;       movq    0x20(%rbp), %rbx
;;       movq    0x28(%rbp), %r10
;;       movq    0x30(%rbp), %rax
;;       movq    %rax, 0x18(%rsp)
;;       movq    0x38(%rbp), %r8
;;       movq    %r8, 0x20(%rsp)
;;       movq    0x40(%rbp), %r12
;;       movq    0x48(%rbp), %rsi
;;       movq    0x50(%rbp), %r14
;;       movq    8(%rdi), %r8
;;       movq    %r8, %rax
;;       movq    (%rax), %r8
;;       movq    %rax, 0x30(%rsp)
;;       leaq    1(%r8), %r15
;;       testq   %r15, %r15
;;       jge     0x164
;;   96: testq   %r15, %r15
;;       jge     0x17d
;;   9f: movq    %rdi, (%rsp)
;;       subl    $1, %r14d
;;       leaq    0x35(%r15), %rax
;;       movq    %rax, 0x28(%rsp)
;;       addq    %rdx, %r13
;;       addq    %rcx, %rdx
;;       addq    %r9, %rcx
;;       movq    8(%rsp), %r11
;;       addq    %r11, %r9
;;       movq    0x10(%rsp), %rax
;;       addq    %rax, %r11
;;       addq    %rbx, %rax
;;       addq    %r10, %rbx
;;       movq    0x18(%rsp), %rdi
;;       addq    %rdi, %r10
;;       movq    0x20(%rsp), %r8
;;       addq    %r8, %rdi
;;       addq    %r12, %r8
;;       addq    %rsi, %r12
;;       addq    %r13, %rsi
;;       testl   %r14d, %r14d
;;       je      0x113
;;   f1: movq    %r8, 0x20(%rsp)
;;       movq    %rdi, 0x18(%rsp)
;;       movq    %rax, 0x10(%rsp)
;;       movq    %r11, 8(%rsp)
;;       movq    0x28(%rsp), %r15
;;       movq    (%rsp), %rdi
;;       jmp     0x96
;;  113: leaq    0x4c(%r15), %r14
;;       movq    0x30(%rsp), %r15
;;       movq    %r14, (%r15)
;;       addq    %r13, %rdx
;;       addq    %rdx, %rcx
;;       addq    %r9, %rcx
;;       addq    %r11, %rcx
;;       addq    %rcx, %rax
;;       addq    %rbx, %rax
;;       addq    %r10, %rax
;;       addq    %rdi, %rax
;;       addq    %r8, %rax
;;       addq    %r12, %rax
;;       addq    %rsi, %rax
;;       movq    0x40(%rsp), %rbx
;;       movq    0x48(%rsp), %r12
;;       movq    0x50(%rsp), %r13
;;       movq    0x58(%rsp), %r14
;;       movq    0x60(%rsp), %r15
;;       addq    $0x70, %rsp
;;       movq    %rbp, %rsp
;;       popq    %rbp
;;       retq    $0x50
;;  164: leaq    1(%r8), %r11
;;  168: movq    0x30(%rsp), %rax
;;  16d: movq    %r11, (%rax)
;;  170: callq   0x2fa
;;  175: movq    (%rax), %r15
;;  178: jmp     0x96
;;  17d: movq    0x30(%rsp), %rax
;;  182: movq    %r15, (%rax)
;;  185: movq    %rdi, (%rsp)
;;  189: callq   0x2fa
;;  18e: movq    (%rax), %r15
;;  191: jmp     0xa3
;;  196: ud2
