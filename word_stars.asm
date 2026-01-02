; This program reads text from standard input and,
; in response to each input line, prints as many
; asterisks as the length of
;  a) the longest word in the line
;  b) the last word in the line

global _start

section .data
star        db      "*"
star_len    equ     $-star

new_line    db      10
nl_len      equ     $-new_line

section .bss
char        resb    1
char_len    equ     $-char

section .text
_start:
    xor     edi, edi        ; max word

reset_counter:
    xor     esi, esi        ; current word

mainlp:
    mov     eax, 3          ; read call
    mov     ebx, 0          ; standard input
    mov     ecx, char
    mov     edx, char_len
    int     80h
    
    cmp     eax, 1          ; we check the input
    jne     eof_reached     ;  result for error and EOF

    mov     al, [char]

    cmp     al, 32          ; space check
	je      word_is_finished
	cmp     al, 10          ; new line check
	je      data_analysis

	inc     esi
	jmp     mainlp

word_is_finished:
    cmp     esi, edi        ; we check if the maximum
    jle     reset_counter   ;  values needs to be
    mov     edi, esi        ;   recalcutated
    jmp     reset_counter

eof_reached:
data_analysis:
    cmp     edi, 0          ; if the maximum values
    je      check_end       ;  is equal to 0, we check
	cmp     esi, 0          ;  the program for termanation
	je      _start

	cmp     esi, edi        ; we compare the length of the
	jle     print_stars     ;  last word with the maximum
	mov     edi, esi

print_stars:
    mov     ebx, 1          ; standard output
    mov     ecx, star
    mov     edx, star_len
lp1:
    mov     eax, 4          ; write call
    int     80h
    dec     edi
    jnz     lp1

    mov     ecx, new_line   ; new line
    mov     edx, nl_len
    mov     eax, 4          ; write call
    int     80h

    mov     ecx, star
    mov     edx, star_len
lp2:
    mov     eax, 4          ; write call
    int     80h
    dec     esi
	jnz     lp2

    mov     ecx, new_line   ; new line
    mov     edx, nl_len
    mov     eax, 4
    int     80h

    jmp     _start

check_end:
    cmp     eax, 1          ; we check for EOF and
    jne     end_program     ;  errors

end_program:
    mov     eax, 1          ; _exit call
    mov     ebx, 0          ; success code
    int     80h
