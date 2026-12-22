    use16
    ; So named because a French AI model (NemoChonk) wrote the code for the main effect
    org 0x100
    mov ax, 0xb800          ; color text-mode video memory
    mov es, ax
    
    xor di, di              ; first character cell
    mov bl, 0x04             ; skip black (0)
    cld                     ; for STOSW
main_loop:
    mov cx, 0xefff
    loop $
    
    mov al, 0x01             ; smiling face
    mov ah, bl              ; colored foreground, black background
    stosw                   ; write it
    
    ; skip black (0)
    inc bl
    cmp bl, 0x10
    jb write_done
    mov bl, 0x1            
    ; end
    
write_done:
    cmp di, 0xfa0           ; 80 * 25 * 2 = 0xfa0 bytes
    jb main_loop
    mov dx, text         ; Load address of exit text
    mov ah, 0x09         ; Print string function
    int 0x21             ; Call DOS interrupt
    int 0x20             ; Exit
    text db "Something went wrong. Please try your call again later.", 0x24
