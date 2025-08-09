; Pinta el fondo negro sobre el que van las piezas (82x164)
PintaFondoTablero:
   ld HL, POS_TABLERO
   ld A, 164      ; Filas
   ld DE, #7D7    ; #800 - 41 
PintaFondoTablero_bucle_init:
   ld B, 41       ; Columnas (82 pixels/2)
   ld C, 0
PintaFondoTablero_bucle:
   ld (HL), #c0   ; Negro
   inc HL
   djnz PintaFondoTablero_bucle
   add HL, DE     ; Salto a siguiente linea
   jp NC, PintaFondoTablero_bucle_sigue
   ld DE, #C050   ; Cambio de linea de caracteres
   add HL, DE
   ld DE, #7D7    ; #800 - 41    
PintaFondoTablero_bucle_sigue:
   dec A
   cp 0  
   jr NZ, PintaFondoTablero_bucle_init
   ret


; Pinta la pieza en la posicion A (0..24)
PintaPieza:
   ; Posicion de memoria de video donde hay que pintarla
   ld HL, POS_CASILLAS
   ld B, 0
   ld C, A
   add HL, BC
   add HL, BC     ; x2 porque son words
   ld E, (HL)
   inc HL
   ld D, (HL)     ; Guardamos la posicion en DE para despues
   ; Puntero al tipo de pieza (TABLERO + A)
   ld HL, TABLERO
   ld C, A
   add HL, BC
   ld A, (HL)  ; A = tipo de pieza (0 hueco...6 naranja)
   ; Puntero al sprite de esa pieza (TABLA_PIEZAS + TIPO PIEZA*2)
   ld HL, TABLA_PIEZAS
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
   ld A, 28
   call PintaBloque14
   ret

; Pinta las 24+1 piezas del tablero
PintaTablero:
   ; Primero el fondo negro
   call PintaFondoTablero
   ld A, 24
PintaTablero_bucle:
   push AF
   call PintaPieza
   pop AF
   dec A
   cp 255   
   jr NZ, PintaTablero_bucle

   ; RETRO PARLA 2026
   ld HL, #C460 + 56
   ld BC, TEXTO_RETRO
   ld DE, FuenteColorestileset
   call PintaTexto   
   ld HL, #C550 + 56
   ld BC, TEXTO_PARLA
   ld DE, FuenteColorestileset
   call PintaTexto   
   ld HL, #C640 + 58
   ld BC, TEXTO_2026
   ld DE, FuenteColorestileset
   call PintaTexto  

   ret


; Comprueba si se puede hacer el movimiento y actualiza el tablero 
; en caso afirmativo.
MueveArriba:
   ; Movimiento posible si el hueco no esta en 20, 21, 22, 23 o 24
   ld A, (HUECO)
   cp 20
   ret Z
   cp 21
   ret Z
   cp 22
   ret Z
   cp 23
   ret Z
   cp 24
   ret Z

   ; Guardamos la casilla donde estaba el hueco para repintarla
   ld (REPINTA_CASILLA), A
   ; El hueco se mueve hacia abajo
   add A, 5
   ld (HUECO), A
   ; Intercambiamos los valores de las casillas
   ld HL, TABLERO
   ld B, 0
   ld C, A
   add HL, BC     ; Puntero a la casilla donde va a ir el hueco
   ld A, (HL)     ; Guardamos el tipo de ficha que habia antes aqui
   ld (HL), 0     ; Movemos el hueco a esta casilla
   ld C, 5
   scf            ; Set Carry Flag (pone C = 1)  (ChatGPT!)
   ccf            ; Complement Carry Flag (invierte C → si estaba en 1, pasa a 0)   
   sbc HL, BC     ; Resta tambien el bit de carry, asi que lo reseteamos antes
   ld (HL), A     ; Y ponemos la pieza en donde antes estaba el hueco
   ; Activamos el flag para repintar la casilla
   ; y el hueco en la siguiente interrupcion.
   ld A, 1
   ld (REPINTA_FLAG), A
   ret
   ret

MueveAbajo:
   ; Movimiento posible si el hueco no esta en 0, 1, 2, 3 o 40
   ld A, (HUECO)
   cp 0
   ret Z
   cp 1
   ret Z
   cp 2
   ret Z
   cp 3
   ret Z
   cp 4
   ret Z

   ; Guardamos la casilla donde estaba el hueco para repintarla
   ld (REPINTA_CASILLA), A
   ; El hueco se mueve hacia arriba
   sub 5
   ld (HUECO), A
   ; Intercambiamos los valores de las casillas
   ld HL, TABLERO
   ld B, 0
   ld C, A
   add HL, BC     ; Puntero a la casilla donde va a ir el hueco
   ld A, (HL)     ; Guardamos el tipo de ficha que habia antes aqui
   ld (HL), 0     ; Movemos el hueco a esta casilla
   ld C, 5
   add HL, BC     
   ld (HL), A     ; Y ponemos la pieza en donde antes estaba el hueco
   ; Activamos el flag para repintar la casilla
   ; y el hueco en la siguiente interrupcion.
   ld A, 1
   ld (REPINTA_FLAG), A
   ret

MueveDerecha:
   ; Movimiento posible si el hueco no esta en 0, 5, 10, 15 o 20
   ld A, (HUECO)
   cp 0
   ret Z
   cp 5
   ret Z
   cp 10
   ret Z
   cp 15
   ret Z
   cp 20
   ret Z

   ; Guardamos la casilla donde estaba el hueco para repintarla
   ld (REPINTA_CASILLA), A
   ; El hueco se mueve hacia la izquierda
   dec A
   ld (HUECO), A
   ; Intercambiamos los valores de las casillas
   ld HL, TABLERO
   ld B, 0
   ld C, A
   add HL, BC     ; Puntero a la casilla donde va a ir el hueco
   ld A, (HL)     ; Guardamos el tipo de ficha que habia antes aqui
   ld (HL), 0     ; Movemos el hueco a esta casilla
   inc HL      
   ld (HL), A     ; Y ponemos la pieza en donde antes estaba el hueco
   ; Activamos el flag para repintar la casilla
   ; y el hueco en la siguiente interrupcion.
   ld A, 1
   ld (REPINTA_FLAG), A
   ret

MueveIzquierda:
   ; Movimiento posible si el hueco no esta en 4, 9, 14, 19 o 24
   ld A, (HUECO)
   cp 4
   ret Z
   cp 9
   ret Z
   cp 14
   ret Z
   cp 19
   ret Z
   cp 24
   ret Z
   ; Guardamos la casilla donde estaba el hueco para repintarla
   ld (REPINTA_CASILLA), A
   ; El hueco se mueve hacia la derecha
   inc A
   ld (HUECO), A
   ; Intercambiamos los valores de las casillas
   ld HL, TABLERO
   ld B, 0
   ld C, A
   add HL, BC     ; Puntero a la casilla donde va a ir el hueco
   ld A, (HL)     ; Guardamos el tipo de ficha que habia antes aqui
   ld (HL), 0     ; Movemos el hueco a esta casilla
   dec HL      
   ld (HL), A     ; Y ponemos la pieza en donde antes estaba el hueco
   ; Activamos el flag para repintar la casilla
   ; y el hueco en la siguiente interrupcion.
   ld A, 1
   ld (REPINTA_FLAG), A

   ret


; Comprueba si se ha llegado a la solucion
CompruebaTablero:
   ld IY, TABLERO
   ; Comprobamos cada una de las 3x3 casillas del centro
   ld A, (MINI_TABLERO+6)
   cp (IY+6)
   ret NZ
   ld A, (MINI_TABLERO+7)
   cp (IY+7)
   ret NZ   
   ld A, (MINI_TABLERO+8)
   cp (IY+8)
   ret NZ  
   ld A, (MINI_TABLERO+11)
   cp (IY+11)
   ret NZ   
   ld A, (MINI_TABLERO+12)
   cp (IY+12)
   ret NZ      
   ld A, (MINI_TABLERO+13)
   cp (IY+13)
   ret NZ          
   ld A, (MINI_TABLERO+16)
   cp (IY+16)
   ret NZ   
   ld A, (MINI_TABLERO+17)
   cp (IY+17)
   ret NZ  
   ld A, (MINI_TABLERO+18)
   cp (IY+18)
   ret NZ          

   ; Ganador!
   ld HL, FLAG_GANADOR
   ld (HL), 1
   
   ret


; Rutina para mostrar que el tablero se ha completado
JuegoTerminado:

   ld A, COLOR_BRIGHT_BLUE
   call ColorBorde
   ld BC, #FFFF
   call Retardo
   ld A, COLOR_BRIGHT_RED
   call ColorBorde
   ld BC, #FFFF
   call Retardo
   ld A, COLOR_BRIGHT_GREEN
   call ColorBorde
   ld BC, #FFFF
   call Retardo
   ld A, COLOR_BRIGHT_WHITE
   call ColorBorde
   ld BC, #FFFF
   call Retardo
   ld A, COLOR_BRIGHT_YELLOW
   call ColorBorde
   ld BC, #FFFF
   call Retardo
   ld A, COLOR_ORANGE
   call ColorBorde
   ld BC, #FFFF
   call Retardo
   ld A, COLOR_BLUE
   call ColorBorde
   ld BC, #FFFF
   call Retardo
   ret

; Bucle BC veces para retardos
Retardo:
   dec BC
   ld A, B
   cp 0
   jr NZ, Retardo
   ld A, C
   cp 0
   jr NZ, Retardo
   ret


; Rellena aleatoriamente el tablero con las 24 piezas.
; No se pueden colocar mas de 4 piezas del mismo color.
; Para eso usamos el array PIEZAS_DISPONIBLES
; que nos dice cuantas piezas podemos colocar aun
; de cada tipo. Empezamos con 4 piezas de cada tipo
; y quitamos una cuando salga elegida. El array tiene 
; 8 posiciones pero solo usamos de la 1 a la 6
; correspondientes a los seis tipos de piezas.
GeneraTableroAleatorio:
   ld DE, 0    ; Indice a las casilla del tablero
   ; Reseteamos el array de piezas disponibles (4 por tipo)
   ld A, 4
   ld (PIEZAS_DISPONIBLES+1), A
   ld (PIEZAS_DISPONIBLES+2), A
   ld (PIEZAS_DISPONIBLES+3), A
   ld (PIEZAS_DISPONIBLES+4), A
   ld (PIEZAS_DISPONIBLES+5), A
   ld (PIEZAS_DISPONIBLES+6), A
GeneraTableroAleatorio_SacaPieza:
   ; Generamos un numero aleatorio entre 0 y 7
   push DE     ; Guardamos el indice al tablero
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
   jr Z, GeneraTableroAleatorio_SacaPieza ; No hay piezas, prueba otra vez
   dec A       ; Hay piezas disponibles de ese tipo. Cogemos una.
   ld (HL), A  ; Actualizamos las piezas disponibles de ese tipo (una menos)
   ; Colocamos la pieza en la casilla del tablero 
   ld HL, TABLERO
   add HL, DE  ; HL -> casilla del tablero 
   ld (HL), C  ; Colocamos la pieza en la casilla
   inc E       ; Apuntamos a la siguiente casilla del tablero
   ld A, E
   cp 24        ; Hemos terminado de colocar todas las piezas
   jr NZ, GeneraTableroAleatorio_SacaPieza
   ; El hueco estaria en la ultima casilla, que no hemos rellenado. 
   ; Lo intercambiamos por la pieza en la casilla central. Así evitamos que un tablero
   ; pudiera coincidir de inicio con el patron aleatorio.
   inc HL      ; Apunta a la casilla 25
   ld IX, TABLERO
   ld A, (IX+12)  ; Pieza en casilla central
   ld (HL), A     ; La movemos a la casilla 25
   ld (IX+12), 0  ; Ponemos el hueco en el centro
   ld A, 12
   ld (HUECO), A  ; Y guardamos la posicion del hueco

   ret