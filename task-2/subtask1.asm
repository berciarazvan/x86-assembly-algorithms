%include "../include/io.mac"

; declare your structs here

section .data

section .text
    global check_events
    extern printf

check_events:
    ;; DO NOT MODIFY
    enter 0,0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here
.loop_events:
    cmp ecx, 0
    je .end_loop

    movzx edx, byte [ebx + 32]    
    movzx esi, byte [ebx + 33]    
    movzx edi, word [ebx + 34] 

    mov byte [ebx + 31], 1

    cmp edi, 1990
    jl .set_invalid
    cmp edi, 2030
    jg .set_invalid

    cmp esi, 1
    jl .set_invalid
    cmp esi, 12
    jg .set_invalid

    mov eax, 31

    cmp esi, 2
    je .set_february
    cmp esi, 4
    je .set_thirty
    cmp esi, 6
    je .set_thirty
    cmp esi, 9
    je .set_thirty
    cmp esi, 11
    je .set_thirty
    jmp .check_day

.set_february:
    mov eax, 28
    jmp .check_day

.set_thirty:
    mov eax, 30

.check_day:
    cmp edx, 1
    jl .set_invalid
    cmp edx, eax
    jg .set_invalid

.next_event:
    add ebx, 36      
    dec ecx
    jmp .loop_events

.set_invalid:
    mov byte [ebx + 31], 0
    jmp .next_event

.end_loop:
    ;; Your code ends here
    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY