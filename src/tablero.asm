; Pinta el fondo negro sobre el que van las piezas (82x164)
PintaFondoTablero:
   ld HL, POS_TABLERO
   ld A, 164      ; Filas
   ld DE, #7D7    ; #800 - 41 
PintaFondoTablero_bucle_init:
   ld B, 41       ; Columnas (82 pixels/2)
   ld C, 0
PintaFondoTablero_bucle:
   ld (HL), #00   ; Negro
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
   ld A, 24
PintaTablero_bucle:
   push AF
   call PintaPieza
   pop AF
   dec A
   cp 0
   jr NZ, PintaTablero_bucle
   ret

