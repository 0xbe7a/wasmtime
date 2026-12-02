;;! target = "x86_64"
;;! test = "compile"
;;! flags = ["-Wepoch-interruption=y"]

;; Twelve values live across a loop header, more than there are callee-saved
;; registers. The epoch check's call into the host is out of line and preserves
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
;;       addq    $0x90, %r10
;;       cmpq    %rsp, %r10
;;       ja      0x1c6
;;   1c: subq    $0x80, %rsp
;;       movq    %rbx, 0x50(%rsp)
;;       movq    %r12, 0x58(%rsp)
;;       movq    %r13, 0x60(%rsp)
;;       movq    %r14, 0x68(%rsp)
;;       movq    %r15, 0x70(%rsp)
;;       movq    %r9, 0x10(%rsp)
;;       movq    %r8, 8(%rsp)
;;       movq    %rdx, %r15
;;       movq    %rcx, %rdx
;;       movq    0x10(%rbp), %r11
;;       movq    0x18(%rbp), %rax
;;       movq    %rax, 0x18(%rsp)
;;       movq    0x20(%rbp), %rbx
;;       movq    0x28(%rbp), %r10
;;       movq    0x30(%rbp), %rax
;;       movq    %rax, 0x20(%rsp)
;;       movq    0x38(%rbp), %r8
;;       movq    %r8, 0x28(%rsp)
;;       movq    0x40(%rbp), %r12
;;       movq    0x48(%rbp), %rsi
;;       movq    %rsi, 0x30(%rsp)
;;       movq    0x50(%rbp), %r13
;;       movq    0x18(%rdi), %r9
;;       movq    (%r9), %r8
;;       movq    %r9, 0x40(%rsp)
;;       movq    8(%rdi), %r9
;;       movq    %r9, %rax
;;       movq    8(%rax), %r14
;;       movq    %rax, 0x38(%rsp)
;;       cmpq    %r14, %r8
;;       jae     0x18a
;;   a9: movq    0x40(%rsp), %r9
;;       movq    (%r9), %rax
;;       cmpq    %r14, %rax
;;       jae     0x19d
;;   ba: movq    %rdi, (%rsp)
;;       jmp     0xc7
;;   c3: movq    %rdi, (%rsp)
;;       subl    $1, %r13d
;;       addq    %rdx, %r15
;;       movq    8(%rsp), %rcx
;;       addq    %rcx, %rdx
;;       movq    0x10(%rsp), %r9
;;       addq    %r9, %rcx
;;       addq    %r11, %r9
;;       movq    0x18(%rsp), %rax
;;       addq    %rax, %r11
;;       addq    %rbx, %rax
;;       addq    %r10, %rbx
;;       movq    0x20(%rsp), %rdi
;;       addq    %rdi, %r10
;;       movq    0x28(%rsp), %r8
;;       addq    %r8, %rdi
;;       addq    %r12, %r8
;;       movq    0x30(%rsp), %rsi
;;       addq    %rsi, %r12
;;       addq    %r15, %rsi
;;       testl   %r13d, %r13d
;;       je      0x142
;;  116: movq    %rsi, 0x30(%rsp)
;;       movq    %r8, 0x28(%rsp)
;;       movq    %rdi, 0x20(%rsp)
;;       movq    %rax, 0x18(%rsp)
;;       movq    %r9, 0x10(%rsp)
;;       movq    %rcx, 8(%rsp)
;;       movq    0x40(%rsp), %r9
;;       movq    (%rsp), %rdi
;;       jmp     0xae
;;  142: addq    %r15, %rdx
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
;;       movq    0x50(%rsp), %rbx
;;       movq    0x58(%rsp), %r12
;;       movq    0x60(%rsp), %r13
;;       movq    0x68(%rsp), %r14
;;       movq    0x70(%rsp), %r15
;;       addq    $0x80, %rsp
;;       movq    %rbp, %rsp
;;       popq    %rbp
;;       retq    $0x50
;;  18a: callq   0x32a
;;  18f: movq    0x38(%rsp), %rax
;;  194: movq    8(%rax), %r14
;;  198: jmp     0xa9
;;  19d: movq    0x38(%rsp), %rcx
;;  1a2: movq    8(%rcx), %r14
;;  1a6: cmpq    %r14, %rax
;;  1a9: jb      0xc3
;;  1af: movq    %rdi, (%rsp)
;;  1b3: callq   0x32a
;;  1b8: movq    0x38(%rsp), %rsi
;;  1bd: movq    8(%rsi), %r14
;;  1c1: jmp     0xc7
;;  1c6: ud2
