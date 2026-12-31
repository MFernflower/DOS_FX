; A prank program/intro version of newport that uses only 8 bytes
; shoutout to HellMood and sizecoding.org!
use16
org 0x100
les ax, [si]
aas
XS:
mov dx, 0x40
insb
jmp XS
