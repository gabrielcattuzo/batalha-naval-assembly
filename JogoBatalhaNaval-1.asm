title batalha naval
.model small
.stack 100h
PULA_LINHA MACRO
    MOV AH, 2
    MOV DL, 10     ; caractere LF para a tela
    INT 21h        ; exibe
    MOV DL, 13     ; caractere CR para a tela
    INT 21h        ; exibe
ENDM

.data
    ; mensagens de introdução
    MSG0 DB 13,10, 'Seja Bem-Vindo a Batalha Naval$' 
    MSG1 DB 13,10, 'Prepare-se para a Batalha Naval!$'
    MSG2 DB 13,10, 'Lembre-se, uma batalha so sera vencida com vitorias nos campos de batalha!$'
    MSG3 DB 13,10, 'Se esta pronto, eu nao sei, mas as embarcacoes estao posicionadas para combate.$'
    MSG4 DB 13,10, 'A Matriz impressa não corresponde a real, as ? sao posicoes possiveis onde podem haver embarcacoes ou nada...$'
    MSG5 DB 13,10, 'Escolha um numero de 0 a 2 para selecionar uma matriz aleatoria: $'

    ; Definições das matrizes

MATRIZ0  DB 1, 0, 0, 0, 1, 0, 0, 0, 1, 0
         DB 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
         DB 0, 1, 0, 0, 0, 1, 0, 0, 0, 0
         DB 0, 0, 0, 1, 0, 0, 0, 0, 0, 0
         DB 1, 0, 0, 0, 0, 0, 1, 0, 1, 0
         DB 0, 0, 0, 0, 1, 0, 0, 0, 0, 0
         DB 1, 0, 0, 0, 0, 0, 0, 1, 0, 1
         DB 0, 0, 1, 0, 0, 0, 0, 0, 0, 0
         DB 0, 0, 0, 0, 1, 0, 0, 1, 0, 0
         DB 1, 0, 1, 0, 0, 0, 0, 0, 0, 1

MATRIZ1  DB 0, 0, 0, 0, 0, 1, 0, 0, 0, 0
         DB 1, 0, 1, 0, 0, 0, 0, 0, 1, 0
         DB 0, 0, 0, 0, 0, 0, 1, 0, 0, 0
         DB 0, 1, 0, 1, 0, 0, 0, 0, 0, 0
         DB 0, 0, 0, 0, 0, 1, 0, 1, 0, 0
         DB 1, 0, 0, 0, 0, 0, 0, 0, 0, 1
         DB 0, 0, 1, 0, 0, 0, 0, 0, 0, 0
         DB 1, 0, 0, 0, 0, 1, 0, 0, 0, 0
         DB 0, 0, 1, 0, 0, 0, 0, 1, 0, 0
         DB 1, 0, 0, 0, 1, 0, 0, 0, 0, 1

MATRIZ2  DB 0, 0, 0, 1, 0, 0, 1, 0, 0, 0
         DB 1, 0, 0, 0, 0, 0, 0, 0, 0, 1
         DB 0, 0, 0, 0, 0, 0, 1, 0, 0, 0
         DB 0, 0, 1, 0, 1, 0, 0, 0, 0, 1
         DB 1, 0, 0, 0, 0, 0, 1, 0, 0, 0
         DB 0, 0, 1, 0, 0, 0, 0, 0, 0, 1
         DB 0, 0, 0, 0, 0, 1, 0, 0, 0, 0
         DB 1, 0, 0, 1, 0, 0, 0, 0, 0, 0
         DB 0, 0, 0, 0, 0, 0, 1, 0, 0, 0
         DB 1, 0, 1, 0, 0, 0, 0, 0, 0, 1

        tabuleiro db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'
                  db '_', '_', '_', '_', '_', '_', '_', '_', '_', '_'

    ; mensagens para funcionamento do programa
    msg_acertou db 'Parabens! Voce acertou!$'
    msg_errou db 'Que pena! Voce errou.$'
    msg_tentativas_excedidas db 'Tentativas esgotadas!$'
    msg_continuar db 'Deseja continuar? (s/n): $'
    prompt_linha db 'Digite a linha (0-9): $'
    prompt_coluna db 'Digite a coluna (0-9): $'
    msg_tabuleiro db 'Estado atual do tabuleiro:', 13, 10, '$'
    msg_vitoria db 'Parabens! Voce destruiu todas as embarcacoes! Voce venceu!$'
    msg_derrota db 'Poxa, parece que voce perdeu, nao destruiu todas as embarcacoes!'

    ; definição de variáveis e da matriz que vai ser colada
    contador_acertos db 19
    entrada_linha db 0
    entrada_coluna db 0
    tentativas db 19
    resposta db 0
    matriz db 100 dup(0) ; Matriz de jogo
.code
main:
    mov ax, @data
    mov ds, ax

    ; Exibe mensagens de boas-vindas
    call exibe_boas_vindas

    ; Pergunta ao usuário qual matriz escolher
    call pergunta_matriz

    ; Inicializa o tabuleiro e imprime a matriz inicial
    call imprime_matriz

    ; Entra no loop de tentativas
    call tentativa_loop
    jmp fim

; Função para exibir boas-vindas
exibe_boas_vindas:
    LEA DX, MSG0
    MOV AH, 09
    INT 21H
    PULA_LINHA
    LEA DX, MSG1
    MOV AH, 09
    INT 21H
    PULA_LINHA
    LEA DX, MSG2
    MOV AH, 09
    INT 21H
    PULA_LINHA
    ret

pergunta_matriz:
    ; Exibir mensagem para escolher a matriz
    mov dx, offset msg5
    call imprime_mensagem
    call le_e_valida_matriz
    jmp copia_matriz

; Função para imprimir mensagem
copia_matriz:
    mov di, 0
    mov cx, 100          ; Copia 100 bytes (10x10)
copia_loop:
    mov al, [si]        ; Carrega o valor da matriz selecionada
    mov [matriz + di], al ; Copia para a matriz de jogo
    inc si
    inc di
    loop copia_loop
    ret

le_e_valida_matriz:
    mov ah, 01h ; Lê uma tecla do usuário
    int 21h
    sub al, '0' ; Converte de ASCII para número
    cmp al, 0
    jb erro_opcao
    cmp al, 3
    ja erro_opcao

    ; Se a opção for válida, escolha a matriz correspondente
    cmp al, 1
    je escolhe_matriz1
    cmp al, 2
    je escolhe_matriz2
    cmp al, 3
    je escolhe_matriz3
    jmp fim_jogo

    ; Função para escolher a matriz
escolhe_matriz1:
    mov si, offset MATRIZ0
    jmp copia_matriz

escolhe_matriz2:
    mov si, offset MATRIZ1
    jmp copia_matriz

escolhe_matriz3:
    mov si, offset MATRIZ2
    jmp copia_matriz

    ; função para um possível erro
erro_opcao:
    mov dx, offset msg_tentativas_excedidas
    call imprime_mensagem
    jmp pergunta_matriz ; Repete a pergunta

; contar tentativas e ver se é vitória ou derrota
tentativa_loop:
tentativa:
    call pede_linha
    call pede_coluna
    call verifica_tentativa
    call imprime_tabuleiro ; Imprime o tabuleiro após cada tentativa

; contabiliza tentativas, para finalizar
    cmp tentativas, 0
    jle fim_jogo 
    call pergunta_continuar
    cmp resposta, 's'        ; Se a resposta for 's'
    je tentativa             ; Repete a tentativa
    cmp resposta, 'n'        ; Se a resposta for 'n'
    je fim_jogo              ; Termina o jogo
    jmp tentativa            ; Se não for 's' nem 'n', repete a pergunta

vitoria:
    PULA_LINHA
    mov dx, offset msg_vitoria ; Mensagem de vitória
    call imprime_mensagem
    jmp FIM

; se no fim jogo for constatado que o jogador venceu, os acertos por causa do DEC contador vai ser 0
fim_jogo:
    PULA_LINHA
    cmp contador_acertos, 0 ; Verifica se todas as embarcações foram atingidas
    je vitoria ; Se todas as embarcações foram atingidas, vai para a vitória
    mov dx, offset msg_derrota ; Mensagem de derrota
    mov dx, offset msg_tentativas_excedidas
    call imprime_mensagem
    ret
    ; verifica se a tentativa é valida e se acertou ou errou
verifica_tentativa:
    mov al, entrada_linha
    mov ah, 0
    mov bl, 10
    mul bl
    add al, entrada_coluna
    mov si, ax
    dec tentativas

    mov al, matriz[si]
    cmp al, 1
    je acertou

    ; Se errou
    mov tabuleiro[si], 'X'
    PULA_LINHA
    mov dx, offset msg_errou
    call imprime_mensagem
    PULA_LINHA
    ret

acertou:
    dec contador_acertos
    mov tabuleiro[si], 'O'
    PULA_LINHA
    mov dx, offset msg_acertou
    call imprime_mensagem
    PULA_LINHA
    ret
 ; pergunta se quer continuar a cada tiro
pergunta_continuar:
    PULA_LINHA
    mov dx, offset msg_continuar
    call imprime_mensagem

    ; Aqui vamos pegar a entrada do usuário
    mov ah, 01h
    int 21h            ; Lê a tecla pressionada
    mov resposta, al   ; Salva a resposta na variável de resposta
    ret
 ; pede a linha do tiro
pede_linha:
    PULA_LINHA
    mov dx, offset prompt_linha
    call imprime_mensagem

    call le_e_valida_linha
    ret
 ; verifica se a linha é válida
le_e_valida_linha:
    mov ah, 01h
    int 21h
    sub al, '0'
    cmp al, 0
    jb linha_invalida
    cmp al, 9
    ja linha_invalida
    mov entrada_linha, al
    ret
; se a linha for inválida fecha
linha_invalida:
    mov dx, offset msg_tentativas_excedidas
    call imprime_mensagem
    jmp pede_linha ; Repete a pergunta
; verifica a coluna
pede_coluna:
    PULA_LINHA
    mov dx, offset prompt_coluna
    call imprime_mensagem

    call le_e_valida_coluna
    ret
; se a coluna for valida
le_e_valida_coluna:
    mov ah, 01h
    int 21h
    sub al, '0'
    cmp al, 0
    jb coluna_invalida
    cmp al, 9
    ja coluna_invalida
    mov entrada_coluna, al
    ret

; coluna invalida
coluna_invalida:
    mov dx, offset msg_tentativas_excedidas
    call imprime_mensagem
    jmp pede_coluna ; Repete a pergunta

; imprime a mensagem carregada
imprime_mensagem:
    mov ah, 09h
    int 21h
    ret

; impressão da matriz via linha e coluna 
imprime_matriz:
    PULA_LINHA
    mov dx, offset msg_tabuleiro
    call imprime_mensagem

    mov si, 0
    mov cx, 10
imprime_linha_matriz:
    mov bx, 0
imprime_coluna_matriz:
    mov al, matriz[si]
    add al, '0'
    mov dl, al
    mov ah, 02h
    int 21h

    ; Imprime o caractere correspondente
    mov dl, '_'
    mov ah, 02h
    int 21h

    inc si
    inc bx
    cmp bx, 10
    jl imprime_coluna_matriz

    ; Nova linha após imprimir uma linha da matriz
    mov dl, 13
    mov ah, 02h
    int 21h
    mov dl, 10
    mov ah, 02h
    int 21h

    loop imprime_linha_matriz
    ret

; função para imprimir tabuleiro via linha e coluna
imprime_tabuleiro:
    PULA_LINHA
    mov dx, offset msg_tabuleiro
    call imprime_mensagem

    mov si, 0
    mov cx, 10
imprime_linha_tabuleiro:
    mov bx, 0
imprime_coluna_tabuleiro:
    mov al, tabuleiro[si]
    mov dl, al
    mov ah, 02h
    int 21h

    ; Imprime um espaço entre as colunas
    mov dl, ' '
    mov ah, 02h
    int 21h

    inc si
    inc bx
    cmp bx, 10
    jl imprime_coluna_tabuleiro

    ; Nova linha após imprimir uma linha do tabuleiro
    mov dl, 13
    mov ah, 02h
    int 21h
    mov dl, 10
    mov ah, 02h
    int 21h

    loop imprime_linha_tabuleiro
    ret

;  função para pular linha
PULA_LINHA:
    mov dl, 13
    mov ah, 02h
    int 21h
    mov dl, 10
    mov ah, 02h
    int 21h
    ret

fim:
    ; Finaliza o programa
    mov ah, 4Ch
    int 21h
end main