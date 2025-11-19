section .text
global kfib

kfib:
    ; creeaza stack frame 
    enter 0, 0

    ; parametrul n de pe stack la offset 8
    mov ecx, [ebp + 8]
    ; parametrul k de pe stack la offset 12
    mov ebx, [ebp + 12]

    push ebx
    push ecx
    call fib
    ; curata stack-ul dupa apel (2 parametri * 4 bytes)
    add esp, 8

    leave
    ret

fib:
    ; creeaza stack frame
    enter 0, 0

    ; parametrul n de pe stack la offset 8
    mov ecx, [ebp + 8]
    ; parametrul k de pe stack la offset 12
    mov ebx, [ebp + 12]

    ; Case 1: n < k
    cmp ecx, ebx
    jl case1

    ; Case 2: n == k
    cmp ecx, ebx
    je case2

    ; Case 3: n > k - sum previous k terms
case3:
    ; initializeaza suma cu 0
    xor eax, eax
    ; contorul pentru k iteratii incepe cu 1
    mov edx, 1

sum_loop:
    ; Calculate F(n - counter)
    ; salveaza suma curenta
    push eax
    ; salveaza contorul
    push edx
    ; salveaza k
    push ebx
    ; salveaza n
    push ecx

    ; n
    mov esi, ecx
    ; n - counter
    sub esi, edx

    ; parametrul k
    push ebx
    ; parametrul (n - counter)
    push esi
    call fib
    ; curata stack-ul dupa apel
    add esp, 8

    ; pop n
    pop ecx
    ; pop k
    pop ebx
    ; pop contorul
    pop edx
    ; salveaza rezultatul F(n-counter)
    mov esi, eax
    ; ia suma precedenta
    pop eax
    ; adauga F(n-counter) la suma
    add eax, esi

    ; contorul++
    inc edx
    cmp edx, ebx
    ; continua daca contorul <= k
    jle sum_loop

    jmp sfarsit

case1:
    ; returneaza 0 pentru n < k
    mov eax, 0
    jmp sfarsit

case2:
    ; returneaza 1 pentru n == k
    mov eax, 1
    jmp sfarsit

sfarsit:
    leave
    ret
