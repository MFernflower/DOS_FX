    use16
    ; So named because a French AI model (NemoChonk) wrote the code for the main effect
    org 0x100
    mov ax, 0xb800          ; color text-mode video memory
    mov es, ax
    xor di, di              ; first character cell
    cld                     ; for STOSW
    mov bl, 0x1             ; skip black (0)

next_cell:
    mov cx, 0xefff
    loop $
no_key:
    mov al, 0x1             ; smiling face
    mov ah, bl              ; colored foreground, black background
    stosw                   ; write it

    inc bl
    cmp bl, 0x10
    jb color_ok
    mov bl, 0x1             ; skip black (0)

color_ok:
    cmp di, 0xfa0           ; 80 * 25 * 2 = 0xfa0 bytes
    jb next_cell
    mov dx, text         ; Load address of exit text
    mov ah, 0x09         ; Print string function
    int 0x21             ; Call DOS interrupt
    int 0x20             ; Exit
    text db "This PC is currently high, please try again later", 0x21, 0x24
