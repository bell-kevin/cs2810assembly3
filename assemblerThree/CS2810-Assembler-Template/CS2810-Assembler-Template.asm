TITLE CS2810 Assembler Template

INCLUDE Irvine32.inc

.data
;Enter Data Here
semester db "CS2810 Spring Semester 2024", 0 
assignment db "Assembler Assignment #3", 0
studentName db "Kevin Bell", 0
prompt db "Enter MP3 frame header in hex format: ", 0
versionId db "MPEG Audio Version ID: ", 0
layerDescription db "Layer Description: ", 0
samplingRate db "Sampling Rate: ", 0

.code
main PROC
;Enter Code Below Here
call Clrscr

; Display the header information
mov dh, 12      ; Row number
mov dl, 12      ; Column number
call Gotoxy    ; Position the cursor
mov edx, OFFSET semester ; Load the address of the semester string
call WriteString ; Output the string to the terminal

mov dh, 13
mov dl, 12
call Gotoxy
mov edx, OFFSET assignment
call WriteString

mov dh, 14
mov dl, 12
call Gotoxy
mov edx, OFFSET studentName
call WriteString

; Prompt for and read the MP3 frame header
mov dh, 16
mov dl, 12
call Gotoxy
mov edx, OFFSET prompt
call WriteString
call ReadHex  ; Read the hex value into EAX

; Decode the frame header (replace with your decoding logic)
mov dh, 17
mov dl, 12
call Gotoxy
mov edx, OFFSET versionId
call WriteString
call ReadHex
; ... (display version ID)

mov dh, 18
mov dl, 12
call Gotoxy
mov edx, OFFSET layerDescription
call WriteString
call ReadHex
; ... (display layer description)

mov dh, 19
mov dl, 12
call Gotoxy
mov edx, OFFSET samplingRate
call WriteString
call ReadHex
; ... (display sampling rate)

; Wait for user input
xor ecx, ecx
call ReadChar ; Pause to display output

exit
main ENDP
END main
