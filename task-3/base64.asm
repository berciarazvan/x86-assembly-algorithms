%include "../include/io.mac"

extern printf
global base64

section .data
	alphabet db 'A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z'
	         db 'a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z'
	         db '0','1','2','3','4','5','6','7','8','9','+','/'
	fmt      db "%d",10,0

section .text

base64:
	;; DO NOT MODIFY

    push ebp
    mov  ebp, esp
	pusha

	mov esi, [ebp + 8]   ; source array
	mov ebx, [ebp + 12]  ; n
	mov edi, [ebp + 16]  ; dest array
	mov edx, [ebp + 20]  ; pointer to dest length

	;; DO NOT MODIFY


	; -- Your code starts here --

    xor eax, eax
    xor ecx, ecx

.loop:
    mov ebx, [ebp + 12]
    cmp eax, ebx
    jge .end

    movzx ebx, byte [esi + eax]
    shl   ebx, 16
    movzx edx, byte [esi + eax + 1]
    shl   edx, 8
    or    ebx, edx
    movzx edx, byte [esi + eax + 2]
    or    ebx, edx

    mov   edx, ebx
    shr   edx, 18
    and   edx, 0x3F
    mov   dl, [alphabet + edx]
    mov   [edi + ecx], dl
    inc   ecx

    mov   edx, ebx
    shr   edx, 12
    and   edx, 0x3F
    mov   dl, [alphabet + edx]
    mov   [edi + ecx], dl
    inc   ecx

    mov   edx, ebx
    shr   edx, 6
    and   edx, 0x3F
    mov   dl, [alphabet + edx]
    mov   [edi + ecx], dl
    inc   ecx

    mov   edx, ebx
    and   edx, 0x3F
    mov   dl, [alphabet + edx]
    mov   [edi + ecx], dl
    inc   ecx

    add   eax, 3
    jmp   .loop

.end:
    mov   edx, [ebp + 20]
    mov   [edx], ecx

	; -- Your code ends here --

	popa
	leave
	ret

	;; DO NOT MODIFY
