    .section .note.GNU-stack, ""
    .global is_prime
    .global largest_power_unsigned
    .global overflowing_subtract
    .global dumb
    .text

is_prime:
    mov $2, %r8             #i = 2

prime_mainloop:
    cmp %rdi, %r8           # i greater or equal to n to determine if its prime 
    jae prime_num

    mov $0, %rdx            #use the provided segment to determine remainder
    mov %rdi, %rax
    div %r8

    test %rdx, %rdx         #same as if its equal to 0,
    je non_prime

    inc %r8                 #increment i
    jmp prime_mainloop     

prime_num:
    mov $1, %rax            #return 1 = prime
    ret

non_prime:
    mov $0, %rax            #return 0 = non prime
    ret

largest_power_unsigned:
    cmp $2, %rdi            #start at 2, since 1 and 0 yield itsself or 1 respectively
    jb case_powerlessthan2

    mov $1, %rax

main_loop:
    mov %rax, %rcx          
    mul %rdi                #repeatedly mutliply by n each loop

    jc case_unsignedoverflow    #use jc to check for carry flag
    jmp main_loop

case_powerlessthan2:
    mov $1, %rax            #just set default return to 1 since there wasnt a specified return value
    ret

case_unsignedoverflow:
    mov %rcx, %rax          #most recent value before overflow
    ret

overflowing_subtract:
    mov %rdi, %rax
    sub %rsi, %rax          #normal return
    jo signed_overflow      #jumps if overflow is detected

    ret
signed_overflow:
    mov $0, %rax            #return 0 for overflow
    ret

dumb:
    push %rbp
    mov %rsp, %rbp      
    push %rdi               #push a since we're using recursion
    push %rsi               #push b since we're using recursion

    cmp $0, %rdi            #first if case
    je prime_basecase1

    cmp $0, %rsi            #second if case
    je prime_basecase2

    sub $1, %rdi            #subtract a by 1 for dumb call
    sub $1, %rsi            #subtract b by 1 for dumb call
    call dumb

    pop %rsi                #restore a
    pop %rdi                #restore b

    add %rdi, %rax          #this and next two lines are for the a + a + b 
    add %rdi, %rax
    add %rsi, %rax

    mov %rbp, %rsp          #restore rbp
    pop %rbp
    ret

prime_basecase1:
    pop %rsi                #making sure to pop everything i pushed
    pop %rdi
    mov %rsi, %rax          
    inc %rax                #b + 1 condition 
    mov %rbp, %rsp
    pop %rbp
    ret

prime_basecase2:
    pop %rsi                #same thing, making sure to pop everything that was pushed
    pop %rdi
    mov %rdi, %rax          #just returning a
    mov %rbp, %rsp
    pop %rbp
    ret

#Reyan Adzijaj: 301563173 (i put this here since theres no screenshot for this assignment)