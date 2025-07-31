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