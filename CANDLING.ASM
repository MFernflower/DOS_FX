use16
org 0x100
; named for the Loscil track
mov ax, 0x11 ; a werid VGA mode          
int 0x10                
push word 0xA000
pop es                  

parta:
in al, 0x41
stosw
mov ah, 0x01 ; Check if key touched
int 0x16   ; Check if key touched
jz parta  ; if not we start allover again
int 0x20
