use16
org 0x100
.start:
     mov ax, 0xB800
     mov es, ax
     xor di, di
     mov cx, 2000

.mloop:
    mov al, [es:di]
    cmp al, 0x20
    je .next
    in al, 0x40
    mov [es:di + 1], al

.next: ; Advance without trashing everything
    add di, 2
    inc bl
    cmp bl, 0x10
    jb .no_wrap
    mov bl, 0x01
.no_wrap:
    ; Delay setup
    push cx
    mov cx, 0xFFFE
.hold:
    loop .hold
    pop cx
    dec cx
    jnz .mloop
    int 0x20
