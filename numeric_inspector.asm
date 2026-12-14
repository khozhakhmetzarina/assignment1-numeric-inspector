; Assignment 1

section .data
    ; Part A: Initialized variables
    byte_value      db  0x2A
    word_value      dw  0x1234
    dword_value     dd  0x12345678
    qword_value     dq  0x1122334455667788

    first_number    dq  125
    second_number   dq  8
    signed_number   dq  -37

    MULTIPLIER      equ 3

section .bss
    ; Part B (Task 2): Storage for copied values
    stored_byte     resq 1
    stored_word     resq 1
    stored_dword    resq 1
    stored_qword    resq 1

    ; Part C: Arithmetic results
    sum_result      resq 1
    sub_result      resq 1
    mul_result      resq 1
    div_quotient    resq 1
    div_remainder   resq 1
    signed_sum      resq 1

section .text
    global main

main:
    mov rbp, rsp

    ; Part B (Task 1): Load values (zero-extended to 64-bit)
    movzx rax, byte [byte_value]
    movzx rbx, word [word_value]
    mov   ecx, dword [dword_value]      ; Writing to 32-bit ECX clears upper 32 bits of RCX
    mov   rdx, qword [qword_value]

    ; Part B (Task 2): Store registers to memory (direct mem-to-mem MOV is invalid)
    mov [stored_byte], rax
    mov [stored_word], rbx
    mov [stored_dword], rcx
    mov [stored_qword], rdx

    mov r8, [first_number]
    mov r9, [second_number]

    ; Part C: Arithmetic operations
    ; 1. Addition
    mov rax, r8
    add rax, r9
    mov [sum_result], rax

    ; 2. Subtraction
    mov rax, r8
    sub rax, r9
    mov [sub_result], rax

    ; 3. Multiplication
    mov rax, r8
    imul rax, r9
    mov [mul_result], rax

    ; 4. Unsigned division (RDX:RAX / R9 -> RAX = quotient, RDX = remainder)
    xor rdx, rdx                        ; Must clear RDX before 64-bit DIV
    mov rax, r8
    div r9
    mov [div_quotient], rax
    mov [div_remainder], rdx

    ; 5. Signed addition (-37 + 8 = -29)
    mov rax, [signed_number]
    add rax, r9
    mov [signed_sum], rax

    ; Exit
    xor eax, eax
    ret
    
        
            
                
                    
                        
                            
                                
                                    
                                        
                                            
                                                
                                                    
                                                        
                                                            
                                                                
                                                                    
                                                                        
                                                                            
                                                                                
                                                                                    
                                                                                        
                                                                                            
                                                                                                
                                                                                                    
                                                                                                        
                                                                                                            
                                                                                                                
                                                                                                                    
                                                                                                                        
                                                                                                                            
                                                                                                                                
                                                                                                                                    
                                                                                                                                        
                                                                                                                                            
                                                                                                                                                
                                                                                                                                                    
                                                                                                                                                        
                                                                                                                                                            
                                                                                                                                                                
                                                                                                                                                                    
                                                                                                                                                                        
                                                                                                                                                                            
                                                                                                                                                                                    ret