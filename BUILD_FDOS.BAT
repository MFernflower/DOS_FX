@echo off
cwsdpmi -p
echo DOS_FX BUILDSCRIPT FOR FREEDOS SYSTEMS
for %%f in (*.ASM) do C:\DEVEL\FASM\fasm.exe %%f 
if not exist bin_out mkdir bin_out
move /Y *.COM bin_out
cwsdpmi -u
