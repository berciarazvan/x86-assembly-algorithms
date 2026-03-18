%include "../include/io.mac"

extern printf
global remove_numbers

section .data
	fmt db "%d", 10, 0

section .text

; function signature: 
; void remove_numbers(int *a, int n, int *target, int *ptr_len);

remove_numbers:
	;; DO NOT MODIFY
	push    ebp
	mov     ebp, esp
	pusha

	mov     esi, [ebp + 8] ; source array
	mov     ebx, [ebp + 12] ; n
	mov     edi, [ebp + 16] ; dest array
	mov     eax, [ebp + 20] ; pointer to dest length -- salvăm în EAX!!!

	;; DO NOT MODIFY
	

	;; Your code starts here
	
	xor ecx, ecx

coppy_loop:	
	cmp ebx, 0
	je end_copy

	mov edx, [esi]

	test edx, 1
	jnz skip

	cmp edx, 0
	jle copy_number

	mov ebp, edx
	dec ebp
	and ebp, edx
	cmp ebp, 0
	je skip

copy_number:
	mov [edi], edx
	add edi, 4
	inc ecx

skip:
	add esi, 4
	dec ebx
	jmp coppy_loop

end_copy:
	mov [eax], ecx
	;; Your code ends here

	;; DO NOT MODIFY
	popa
	leave
	ret
