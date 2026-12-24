    ; So named because a French AI model (NemoChonk) wrote the code for the main effect, It's pretty good at writing code, I only had to edit the output a tiny bit!
    use16
    org 0x100
    mov ax, 0xb800          ; color text-mode video memory
    mov es, ax
    
    xor di, di              ; first character cell
    mov bl, 0x04             ; skip black (0)
    cld                     ; for STOSW
main_loop:
    mov cx, 0xffff          
    loop $
    
    mov al, 0x01             ; smiling face
    mov ah, bl              ; colored foreground, black background
    stosw                   ; write it
    inc bl                  ; next color in lineup
    cmp bl, 0x10
    jb write_done
    mov bl, 0x4             

write_done:
    cmp di, 0xfa0           ; 80 * 25 * 2 = 0xfa0 bytes
    jb main_loop
    mov dx, text         ; Load address of exit text
    mov ah, 0x09         ; Print string function
    int 0x21             ; Call DOS interrupt
    int 0x20             ; Exit
    text db "Something went wrong. Please try your call again later.$"
