use16
org 0x100
mov ax, 0x0013          ; mode '13h'
int 0x10                ; set video mode to 320x200 pixels, 256 colors
push word 0xa000
pop es                  ; set es segment to video memory
ABC:
mov dx, 0x40
insw
mov ah,0x01
int 0x16
jz ABC
int 0x20
