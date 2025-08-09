; Pinta la mini pieza en la posicion A (0..24)
PintaMiniPieza:
   ; Posicion de memoria de video donde hay que pintarla
   ld HL, POS_MINI_CASILLAS
   ld B, 0
   ld C, A
   add HL, BC
   add HL, BC     ; x2 porque son words
   ld E, (HL)
   inc HL
   ld D, (HL)     ; Guardamos la posicion en DE para despues
   ; Puntero al tipo de pieza (TABLERO + A)
   ld HL, MINI_TABLERO
   ld C, A
   add HL, BC
   ld A, (HL)  ; A = tipo de pieza (0 hueco...6 naranja)
   ; Puntero al sprite de esa pieza (TABLA_PIEZAS + TIPO PIEZA*2)
   ld HL, TABLA_MINI_PIEZAS
   sla A       ; A = A * 2
   ld C, A
   add HL, BC  
   ld C, (HL)
   inc HL
   ld B, (HL)
   ld H, B     ; Pasamos el puntero al sprite a HL
   ld L, C
   ; Pintamos la pieza
   ex DE, HL   ; HL memoria de video, DE origen del sprite
   ld A, 16
   call PintaBloque8
   ret



; Pinta las 24+1 piezas del tablero
PintaMiniTablero:
   ld A, 24
PintaMiniTablero_bucle:
   push AF
   call PintaMiniPieza
   pop AF
   dec A
   cp 255   
   jr NZ, PintaMiniTablero_bucle
   ret   

; ***********************************************************
; Random: A = numero aleatorio entre 0 y  255
; ***********************************************************
Random:
      ld HL, (RANDSEED)
      ld A, R
      ld D, A
      ld E, (HL)
      add HL, DE
      add A, L
      xor H
      ld (RANDSEED), HL
      ret


; Generamos varios mini tableros aleatorios para
; crear el efecto de animacion. El ultimo sera
; el patron que se jugara finalmente.
GeneraPatronesAleatorios:
   ld B, 30
GeneraPatronesAleatorios_Loop:
   push BC
   call GeneraPatronAleatorio
   call PintaMiniTablero
   ld BC, #1000
   call Retardo
   pop BC
   djnz GeneraPatronesAleatorios_Loop
   ret

; Genera un patron aleatorio de 3x3 piezas.
; No se pueden colocar mas de 4 piezas del mismo color.
; Para eso usamos el array PIEZAS_DISPONIBLES
; que nos dice cuantas piezas podemos colocar aun
; de cada tipo. Empezamos con 4 piezas de cada tipo
; y quitamos una cuando salga elegida. El array tiene 
; 8 posiciones pero solo usamos de la 1 a la 6
; correspondientes a los seis tipos de piezas.
; Usamos un mini tablero temporal de 3x3 por facilidad de acceso
GeneraPatronAleatorio:
   ld DE, 0    ; Indice a las casilla del minitablero temporal
   ; Reseteamos el array de piezas disponibles (4 por tipo)
   ld A, 4
   ld (PIEZAS_DISPONIBLES+1), A
   ld (PIEZAS_DISPONIBLES+2), A
   ld (PIEZAS_DISPONIBLES+3), A
   ld (PIEZAS_DISPONIBLES+4), A
   ld (PIEZAS_DISPONIBLES+5), A
   ld (PIEZAS_DISPONIBLES+6), A
GeneraPatronAleatorio_SacaPieza:
   ; Generamos un numero aleatorio entre 0 y 7
   push DE     ; Guardamos el indice al minitablero temporal
   call Random
   pop DE
   and %00000111  
   ; Comprobamos si quedan piezas disponibles de ese tipo
   ; (0 y 7 van a fallar siempre porque no existe ese tipo)
   ld HL, PIEZAS_DISPONIBLES
   ld B, 0
   ld C, A
   add HL, BC
   ld A, (HL)  ; A = numero de piezas disponibles de ese tipo
   cp 0        ; Quedan piezas de ese color?
   jr Z, GeneraPatronAleatorio_SacaPieza ; No hay piezas, prueba otra vez
   dec A       ; Hay piezas disponibles de ese tipo. Cogemos una.
   ld (HL), A  ; Actualizamos las piezas disponibles de ese tipo (una menos)
   ; Colocamos la pieza en la casilla del mini tablero temporal
   ld HL, MINI_TABLERO_TEMP
   add HL, DE  ; HL -> casilla del minitablero temporal
   ld (HL), C  ; Colocamos la pieza en la casilla
   inc E       ; Apuntamos a la siguiente casilla del tablero
   ld A, E
   cp 9        ; Hemos terminado de colocar todas las piezas
   jr NZ, GeneraPatronAleatorio_SacaPieza
   ; Copiamos del mini tablero temporal 3x3 al mini tablero 5x5
   ld IX, MINI_TABLERO
   ld A, (MINI_TABLERO_TEMP)
   ld (IX+6), A
   ld A, (MINI_TABLERO_TEMP+1)
   ld (IX+7), A
   ld A, (MINI_TABLERO_TEMP+2)
   ld (IX+8), A
   ld A, (MINI_TABLERO_TEMP+3)
   ld (IX+11), A
   ld A, (MINI_TABLERO_TEMP+4)
   ld (IX+12), A
   ld A, (MINI_TABLERO_TEMP+5)
   ld (IX+13), A
   ld A, (MINI_TABLERO_TEMP+6)
   ld (IX+16), A
   ld A, (MINI_TABLERO_TEMP+7)
   ld (IX+17), A
   ld A, (MINI_TABLERO_TEMP+8)
   ld (IX+18), A
   ret


   ; Recibe las 9 piezas a traves del puerto paralelo
   RecibePatron:
      ld IX, MINI_TABLERO
      call RecibeByte
      ld (IX+6), A
      call RecibeByte
      ld (IX+7), A
      call RecibeByte
      ld (IX+8), A
      call RecibeByte
      ld (IX+11), A
      call RecibeByte
      ld (IX+12), A
      call RecibeByte
      ld (IX+13), A
      call RecibeByte
      ld (IX+16), A
      call RecibeByte
      ld (IX+17), A
      call RecibeByte
      ld (IX+18), A
      ret

