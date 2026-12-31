    use16
    org 100h
    mov si, payload
    push word 0b800h
    pop es
    xor di, di
    mov cx, 3bfh
    xor dx, dx
    xor ax, ax
    cld

decode:
    lodsb
    cmp al, 32
    jc foreground
    stosw
next:
    loop decode
    jmp done

foreground:
    cmp al, 16
    jae background
    and ah, 0f0h
    or ah, al
    jmp next

background:
    cmp al, 24
    je next_line
    ja flash_toggle
    sub al, 16
    shl al, 4               ; Equivalent to four ADD AL,AL instructions
    and ah, 8fh
    or ah, al
    jmp next

next_line:
    add dx, 160
    mov di, dx
    jmp next

flash_toggle:
    cmp al, 27
    jb multi_output
    jnz next
    xor ah, 80h
    jmp next

multi_output:
    cmp al, 25
    mov bx, cx
    lodsb
    mov cl, al
    mov al, 32
    jz start_output
    lodsb
    dec bx
start_output:
    xor ch, ch
    inc cx
    rep stosw
    mov cx, bx
    dec cx
    loopnz decode

done:
    mov cx, FFFFh
    loop $
    xor ah, ah
    int 16h
    int 20h

payload file 'PAYLOAD.BIN'
