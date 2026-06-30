[org 0x0100]

jmp main

paddle_1: dw 1762, 1922, 2082
paddle_2: dw 1918, 2078, 2238

Score_1: dw 0
Score_2: dw 0

Print_Player_1: db 'Player 1 Wins!', 0
Print_Player_2: db 'Player 2 Wins!', 0

Project_Member_1: db 'Sarmad Younus_23F-3019', 0
Project_Member_2: db 'Ahsan Shahid_23F-3000', 0
Message: db 'Welcome to Ping Pong created by:', 0
Press_enter: db 'Press Enter to start the game', 0 

Show_Members:
    pusha
    mov si, Message
    mov di,1810
    mov ah,0x17
    loop_print_1:
	lodsb
	cmp al,0
	jz print_2
	stosw
	jmp loop_print_1
    print_2:
    	mov si, Project_Member_1
    	mov di, 1978
    	mov ah, 0x17
    	loop_print_2:
        	lodsb
        	cmp al, 0
        	jz Print_3
        	stosw
        	jmp loop_print_2
    Print_3:
    	mov di, 2138
    	mov si, Project_Member_2
    	mov ah, 0x17
    	loop_print_3:
        	lodsb
        	cmp al, 0
        	jz Print_4
        	stosw
        	jmp loop_print_3
   Print_4:
	mov di,2450
	mov si, Press_enter
	mov ah,0x97
	loop_print_4:
		lodsb
		cmp al, 0
		jz exit_print_Intro
		stosw
		jmp loop_print_4
    exit_print_Intro:
        	popa
        	ret

clear_screen:
    push ax
    mov ax, 0xB800
    mov es, ax
    push di
    push ax
    push cx
    mov di, 0
    mov ax, 0x1720
    mov cx, 2000
    rep stosw
    pop cx
    pop ax
    pop di
    pop ax
    ret

delay:
    push di
    push cx
    mov cx, 0xFFFF
l1:
    loop l1
    mov cx, 0xFFFF
l2:
    loop l2
mov cx, 0xFFFF
l3:
    loop l3
mov cx, 0xFFFF
l4:
    loop l4
    pop cx
    pop di
    ret

print_boundary:
    pusha
    mov dx, 80
    mov di, 0
    upper:
        mov word[es:di], 0x1E2A
        add di, 2
        dec dx
        jnz upper
    mov dx, 80
    mov di, 3840
    lower:
        mov word[es:di], 0x1E2A
        add di, 2
        dec dx
        jnz lower
    popa
    ret

calculate_di:
    push bx
    xor dx, dx
    mov ax, di
    mov bx, 160
    div bx
    pop bx
    ret    
print_paddle_1:
    push di
    mov di, [paddle_1]
    mov word[es:di], 0x3720
    mov di, [paddle_1 + 2]
    mov word[es:di], 0x3720
    mov di, [paddle_1 + 4]
    mov word[es:di], 0x3720
    pop di
    ret
print_paddle_2:
    push di
    mov di, [paddle_2]
    mov word[es:di], 0x4720
    mov di, [paddle_2 + 2]
    mov word[es:di], 0x4720
    mov di, [paddle_2 + 4]
    mov word[es:di], 0x4720
    pop di
    ret
print_paddle:
    call print_paddle_1
    call print_paddle_2
    ret
exit_move:
    popa
    pop bp
    ret
move_left_paddleup:
    push bp
    mov bp, sp
    pusha
    mov bx, paddle_1
    cmp word[bx], 320
    jle exit_move
    sub word[bx], 160
    sub word[bx + 2], 160
    sub word[bx + 4], 160
    jmp exit_move
move_left_paddledown:
    push bp
    mov bp, sp
    pusha
    mov bx, paddle_1
    add bx, 4
    cmp word[bx], 3680
    jge exit_move
    add word[bx], 160
    add word[bx - 2], 160
    add word[bx - 4], 160
    jmp exit_move

move_right_paddleup:
    push bp
    mov bp, sp
    pusha
    mov bx, paddle_2
    cmp word[bx], 320
    jle exit_move
    sub word[bx], 160
    sub word[bx + 2], 160
    sub word[bx + 4], 160
    jmp exit_move
move_right_paddledown:
    push bp
    mov bp, sp
    pusha
    mov bx, paddle_2
    add bx, 4
    cmp word[bx], 3680
    jge exit_move
    add word[bx], 160
    add word[bx - 2], 160
    add word[bx - 4], 160
    jmp exit_move

Pattern_Line:
    pusha
    mov di, 80
    mov cx, 25
    mov ax, 0x1E2A
loop1:
    mov [es:di], ax
    add di, 160
    loop loop1
    mov cx, 0xFFFF
    Pattern_Delay:
        loop Pattern_Delay
    popa
    ret
Pattern_Square:
    pusha
    mov di, 2000
    sub di, 18
    mov bx, 0
    mov cx, 5
    mov ax, 0x1E2A
    loop_up:
        sub di, 160
        loop loop_up
    mov cx, 10
    outer:
        cmp cx, 0
        jz exit_pattern
        mov dx, 10
        inner:
            cmp dx, 0
            jz decrement
            cmp cx, 1
            jz print_sterik
            cmp dx, 1
            jz print_sterik
            cmp cx, 10
            jz print_sterik
            cmp dx, 10
            jz print_sterik
            add bx, 4
            add di, 4
            dec dx
            jmp inner
        print_sterik:
            mov [es:di], ax
            add di, 4
            add bx, 4
            dec dx
            jmp inner
        decrement:
            dec cx
            add di, 160
            sub di, bx
            mov bx, 0
            jmp outer
    exit_pattern:
        popa
        ret

Pause_game:
    call Input
    cmp al, 'p'
    jnz Pause_game
    ret
Input:
    mov ah, 1
    mov al, 0
    int 0x16
    jz back
    mov ah, 0
    mov al, 0
    int 0x16
    back:
        ret
Pause_1:
    call Pause_game
    jmp back_1
Pause_2:
    call Pause_game
    jmp back_2
Pause_3:
    call Pause_game
    jmp back_3
Pause_4:
    call Pause_game
    jmp back_4

Print_score:
    pusha
    mov bx, [bp + 6]
    mov di, 3700
    mov cl, [bx]
    add cl, 0x30
    mov ch, 0x1B
    mov [es:di], cx

    mov bx, [bp + 4]
    mov di, 3820
    mov cl, [bx]
    add cl, 0x30
    mov ch, 0x1C
    mov [es:di], cx
    popa
    ret
;For Left Paddle
call_move_left_paddleup_1:
    call move_left_paddleup
    jmp back_1
call_move_left_paddleup_2:
    call move_left_paddleup
    jmp back_2
call_move_left_paddleup_3:
    call move_left_paddleup
    jmp back_3
call_move_left_paddleup_4:
    call move_left_paddleup
    jmp back_4
call_move_left_paddledown_1:
    call move_left_paddledown
    jmp back_1
call_move_left_paddledown_2:
    call move_left_paddledown
    jmp back_2
call_move_left_paddledown_3:
    call move_left_paddledown
    jmp back_3
call_move_left_paddledown_4:
    call move_left_paddledown
    jmp back_4
;For Right Paddle
call_move_right_paddleup_1:
    call move_right_paddleup
    jmp back_1
call_move_right_paddleup_2:
    call move_right_paddleup
    jmp back_2
call_move_right_paddleup_3:
    call move_right_paddleup
    jmp back_3
call_move_right_paddleup_4:
    call move_right_paddleup
    jmp back_4
call_move_right_paddledown_1:
    call move_right_paddledown
    jmp back_1
call_move_right_paddledown_2:
    call move_right_paddledown
    jmp back_2
call_move_right_paddledown_3:
    call move_right_paddledown
    jmp back_3
call_move_right_paddledown_4:
    call move_right_paddledown
    jmp back_4

print:
    push bp
    mov bp, sp
    pusha
    mov ah, 0x1F
    mov al, 'O'
    mov di, 2000
move_down_right: 
    call Pattern_Line
    call clear_screen       
    add di, 164             
    mov word [es:di], ax    
    call print_paddle
    call print_boundary
    call Print_score
    call delay
    push ax
    call Input
    cmp al, 'w'
    jz call_move_left_paddleup_1
    cmp al, 's'
    jz call_move_left_paddledown_1
    cmp al, 'i'
    jz call_move_right_paddleup_1
    cmp al, 'k'
    jz call_move_right_paddledown_1
    cmp al, 'p'
    jz Pause_1
back_1:
    pop ax
    push ax
    call calculate_di
    pop ax
    cmp dx, 156
    je check_END_1
    cmp di, 3680
    jl move_down_right
    call Pattern_Square
    jmp move_up_right
check_END_1:
    xor dx, dx
    mov dx, di
    add dx, 2
    cmp dx, [paddle_2]
    je move_down_left
    cmp dx, [paddle_2+2]
    je move_down_left
    cmp dx, [paddle_2+4]
    je move_down_left
    mov si, [bp + 6]
    inc word[si]
    call Print_score
    popa
    pop bp
    ret
move_down_left:
    call Pattern_Line
    call clear_screen
    add di, 156
    mov word [es:di], ax
    call print_paddle
    call print_boundary
    call Print_score
    call delay
    push ax
    call Input
    cmp al, 'w'
    jz call_move_left_paddleup_2
    cmp al, 's'
    jz call_move_left_paddledown_2
    cmp al, 'i'
    jz call_move_right_paddleup_2
    cmp al, 'k'
    jz call_move_right_paddledown_2
    cmp al, 'p'
    jz Pause_2
back_2:
    pop ax
    push ax
    call calculate_di
    pop ax
    cmp dx, 4
    je check_END_2
    cmp di, 3680
    jl move_down_left
    call Pattern_Square
    jmp move_up_left
check_END_2:
    xor dx, dx
    mov dx, di
    sub dx, 2
    cmp dx, [paddle_1]
    je move_down_right
    cmp dx, [paddle_1+2]
    je move_down_right
    cmp dx, [paddle_1+4]
    je move_down_right
    mov si, [bp + 4]
    inc word[si]
    call Print_score
    popa
    pop bp
    ret
move_up_left:
    call Pattern_Line
    call clear_screen
    sub di, 164
    mov word [es:di], ax
    call print_paddle
    call print_boundary
    call Print_score
    call delay
    push ax
    call Input
    cmp al, 'w'
    jz call_move_left_paddleup_3
    cmp al, 's'
    jz call_move_left_paddledown_3
    cmp al, 0x50
    jz call_move_right_paddleup_3
    cmp al, 0x48
    jz call_move_right_paddledown_3
    cmp al, 'p'
    jz Pause_3
back_3:
    pop ax
    push ax
    call calculate_di
    pop ax
    cmp dx, 4
    je check_END_3
    cmp di, 318
    jl move_down_left
    call Pattern_Square
    jmp move_up_left
check_END_3:
    xor dx, dx
    mov dx, di
    sub dx, 2
    cmp dx, [paddle_1]
    je move_up_right
    cmp dx, [paddle_1+2]
    je move_up_right
    cmp dx, [paddle_1+4]
    je move_up_right
    mov si, [bp + 4]
    inc word[si]
    call Print_score
    popa
    pop bp
    ret
move_up_right:
    call Pattern_Line
    call clear_screen
    sub di, 156
    mov word [es:di], ax
    call print_paddle
    call print_boundary
    call Print_score
    call delay
    push ax
    call Input
    cmp al, 'w'
    jz call_move_left_paddleup_4
    cmp al, 's'
    jz call_move_left_paddledown_4
    cmp al, 'i'
    jz call_move_right_paddleup_4
    cmp al, 'k'
    jz call_move_right_paddledown_4
    cmp al, 'p'
    jz Pause_4
back_4:
    pop ax
    push ax
    call calculate_di
    pop ax
    cmp dx, 156
    je check_END_4
    cmp di, 318
    jl move_down_right
    call Pattern_Square
    jmp move_up_right
check_END_4:
    xor dx, dx
    mov dx, di
    add dx, 2
    cmp dx, [paddle_2]
    je move_up_left
    cmp dx, [paddle_2+2]
    je move_up_left
    cmp dx, [paddle_2+4]
    je move_up_left
    mov si, [bp + 6]
    inc word[si]
    call Print_score
    popa
    pop bp
    ret
winner:
    push bp
    mov bp, sp
    pusha
    mov si, [bp + 4]
    mov di, 1986
    mov ah, 0x9E
    loop_print:
        lodsb
        cmp al, 0
        jz exit_print
        stosw
        jmp loop_print
    exit_print:
        popa
        pop bp
        ret
main:
    call clear_screen
    Label:
        call Show_Members
        call Input
        cmp al, 0x0D
        jnz Label
    push Score_1
    push Score_2
    until_Win:
        cmp word[Score_1], 5
        jz exit
        cmp word[Score_2], 5
        jz exit
        call print
        jmp until_Win
exit:
    mov ax, [Score_1]
    cmp ax, [Score_2]
    jg player_1
    push Print_Player_2
    jmp print_wins
player_1:
    push Print_Player_1
print_wins:
    call winner
    mov ax, 0x4c00
    int 0x21