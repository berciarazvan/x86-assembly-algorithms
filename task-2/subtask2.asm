%include "../include/io.mac"

; declare your structs here

section .text
    global sort_events
    extern printf
    extern strcmp

sort_events:
    ;; DO NOT MODIFY
    enter 0, 0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here
    cmp ecx, 1
    jle .done     

    dec ecx

.outer_loop:
    push ecx
    mov edi, ecx
    mov ebx, [ebp + 8]

.inner_loop:
    mov edx, ebx
    add edx, 36

    mov al, [ebx + 31]
    mov ah, [edx + 31]

    cmp al, ah
    jb .swap_events
    ja .next_iteration

    movzx eax, word [ebx + 34]
    movzx esi, word [edx + 34]

    cmp eax, esi
    ja .swap_events
    jb .next_iteration

    movzx eax, byte [ebx + 33]
    movzx esi, byte [edx + 33]

    cmp eax, esi
    ja .swap_events
    jb .next_iteration

    movzx eax, byte [ebx + 32]
    movzx esi, byte [edx + 32]

    cmp eax, esi
    ja .swap_events
    jb .next_iteration

    push edx
    push ebx
    call strcmp
    add esp, 8

    cmp eax, 0
    jg .swap_events

.next_iteration:
    add ebx, 36
    dec edi
    jnz .inner_loop

    pop ecx
    dec ecx
    jnz .outer_loop

    jmp .done

.swap_events:
    push edi
    push esi

    sub esp, 36

    mov esi, ebx
    mov edi, esp
    mov ecx, 36
    rep movsb

    mov esi, edx
    mov edi, ebx
    mov ecx, 36
    rep movsb

    mov esi, esp
    mov edi, edx
    mov ecx, 36
    rep movsb

    add esp, 36

    pop esi
    pop edi

    jmp .next_iteration

.done:
    ;; Your code ends here

    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY
