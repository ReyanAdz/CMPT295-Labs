    .section .note.GNU-stack,"",@progbits
    .text
    .globl  calculate
    .type   calculate, @function
calculate:
    push    %rbp #Save call-preserved regs
    mov     %rsp, %rbp

    push    %rbx               
    push    %r12             

    mov     %rdi, %rbx     

    mov     %rbx, %rcx          
    add     $3, %rcx          

    mov     %rcx, %r12 # sum = a   

    mov     %rbx, %rdi          
    mov     %rcx, %rsi       
    call    f                  
    add     %rax, %r12 # sum += b

    mov     %rax, %rdi      
    mov     %rbx, %rsi      
    call    f                  
    add     %rax, %r12 # sum += c

    mov     %rbx, %rdi          
    mov     %rax, %rsi          
    call    f                  
    add     %rax, %r12 # sum += d

    mov     %r12, %rax

    pop     %r12# restore the call-preserved regs
    pop     %rbx
    leave
    ret
