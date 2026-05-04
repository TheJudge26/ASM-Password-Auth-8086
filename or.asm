.model small      ; EXE memory model
.stack 100h       ; Reserve stack memory

.data
    ; Valid Username: 'abc'
    user db 'abc' 
    
    ; Valid Password: '123' (Encrypted)
    pass db 64h, 67h, 66h  
    
    key  db 55h            ; Encryption key

    msg1 db 'User: $'
    msg2 db 0Dh,0Ah,'Pass: $'
    msg3 db 0Dh,0Ah,'Access Granted$'
    msg4 db 0Dh,0Ah,'Access DENIED$'

    buf1 db 20 dup(0)      
    buf2 db 20 dup(0)
    
    len1 db 0
    len2 db 0

.code
main:
    mov ax, @data
    mov ds, ax

    ; --- STEP 1: GET USERNAME ---
    mov ah, 9              ;Print String
    lea dx, msg1
    int 21h

    mov si, 0

read_user_loop:
    mov ah, 1              ; Read char with echo
    int 21h
    
    ; --- BACKSPACE CHECK  ---
    cmp al, 8              ; Check if Backspace (ASCII 8) was pressed
    je handle_bs_user      ; If yes, go to handler
    
    cmp al, 13             ; Check if ENTER key
    je finish_user_read
    
    mov [buf1+si], al      ; Store char in buffer
    inc si                 ; Move to next slot
    cmp si, 19             ; Safety limit
    jl read_user_loop
    jmp finish_user_read   ; If full, finish

handle_bs_user:   ;!important
    cmp si, 0              ; Can't delete if empty
    je read_user_loop      ; Just ignore
    dec si                 ; Move index back
    
    ; Visual delete sequence
    mov ah, 2              ;Print Single Char
    mov dl, 32             ; Print Space (overwrite old char)
    int 21h
    mov dl, 8              ; Print Backspace (move cursor back again)
    int 21h
    
    jmp read_user_loop     ; Go back to reading

finish_user_read:
    mov bx, si             ; Save length

    ; --- STEP 2: VERIFY USERNAME ---
    cmp bx, 3          
    jne bad                 ;"abcdfg"

    mov si, 0
check_user_chars:
    mov al, [user+si]
    cmp al, [buf1+si]
    jne bad
    inc si
    cmp si, 3
    jl check_user_chars

    ; --- STEP 3: GET PASSWORD ---
    mov ah, 9
    lea dx, msg2
    int 21h

    mov si, 0

read_pass_loop:
    mov ah, 8              ; Read char WITHOUT echo
    int 21h
    
    ; --- BACKSPACE CHECK (PASSWORD) ---
    cmp al, 8              ; Check for Backspace
    je handle_bs_pass
    
    cmp al, 13             ; Check for Enter
    je finish_pass_read
    
    xor al, key            ; Encrypt immediately
    mov [buf2+si], al      ; Store encrypted char
    
    ; Print '*' 
    mov ah, 2
    mov dl, '*'
    int 21h
    
    inc si
    cmp si, 19
    jl read_pass_loop
    jmp finish_pass_read

handle_bs_pass:
    cmp si, 0
    je read_pass_loop
    dec si
    
    ; Visual delete for password is slightly manual since we used NO ECHO
    mov ah, 2
    mov dl, 8              ; Manually print Backspace (move left over the *)
    int 21h
    mov dl, 32             ; Print Space (erase the *)
    int 21h
    mov dl, 8              ; Print Backspace (move left again)
    int 21h
    
    jmp read_pass_loop

finish_pass_read:
    mov bx, si             ; Save length

    ; --- STEP 4: VERIFY PASSWORD ---
    cmp bx, 3
    jne bad

    mov si, 0
check_pass_chars:
    mov al, [pass+si]
    cmp al, [buf2+si]
    jne bad
    inc si
    cmp si, 3
    jl check_pass_chars

    ; --- STEP 5: ACCESS GRANTED ---
    mov ah, 9
    lea dx, msg3
    int 21h
    jmp exit_program

bad:
    ; --- STEP 6: ACCESS DENIED ---
    mov ah, 9
    lea dx, msg4
    int 21h

exit_program:
    mov ah, 4Ch
    int 21h

end main