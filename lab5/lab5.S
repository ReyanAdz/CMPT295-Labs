    .section .note.GNU-stack, ""
    .global fibonacci
    .global polynomial1
    .global polynomial2
    .global is_odd1
    .global is_odd2
    .global mul1
    .global mul2
    .text
fibonacci:
    cmp $1, %rdi        # i <= n
    jle fib_basecase

fibonacci_recursive:
    push %rbp           
    mov %rsp, %rbp
    push %rdi

    dec %rdi            #same as n-1
    call fibonacci
    mov (%rsp), %rdi    #dereference

    push %rax           #save fib(n-1) since we also get fib(n-2)

    sub $2, %rdi        
    call fibonacci      #now get fib(n-2)

    pop %r8
    pop %rdi
    add %r8, %rax       #fib(n-1) + fib(n-2)
    pop %rbp
    ret

fib_basecase:
    mov %rdi, %rax
    ret

polynomial1:
    imul %rdi, %rsi     #multiplying exhaustively
    imul %rdi, %rsi
    imul %rdi, %rsi
    mov %rsi, %rax

    imul %rdi, %rdx
    imul %rdi, %rdx
    add %rdx, %rax

    imul %rdi, %rcx
    add %rcx, %rax

    add %r8, %rax

    ret

polynomial2:
    imul %rdi, %rsi     #just x*(x*(a*x + b) + c) + d 
    add %rdx, %rsi

    imul %rdi, %rsi
    add %rcx, %rsi

    imul %rdi, %rsi
    add %r8, %rsi

    mov %rsi, %rax
    ret

is_odd1:
    mov $2, %r8         #the following code is just adapted from the lecture slides
    mov $0, %rdx
    mov %rdi, %rax
    idiv %r8

is_odd2:
    mov %rdi, %rax
    and $1, %rax        #complete bitwise and operation
    ret

mul1:
    mov $65537, %rax
    mov %rdi, %rcx
    mul %rcx            #multiplies rcx by rax
    ret

mul2:
    mov %rdi, %rax
    shl $16, %rdi       #shifting left by 2^16 which is same as multiplying by 65537
    add %rdi, %rax
    
    ret

