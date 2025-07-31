; PALETA="0,1,2,3,6,9,12,13,15,18,24,26,0,0,0,0"
PALETA:
   DB COLOR_BLACK, COLOR_BLUE, COLOR_BRIGHT_BLUE, COLOR_RED
   DB COLOR_BRIGHT_RED, COLOR_GREEN, COLOR_YELLOW, COLOR_WHITE
   DB COLOR_ORANGE, COLOR_BRIGHT_GREEN, COLOR_BRIGHT_YELLOW, COLOR_BRIGHT_WHITE


TABLA_SCANLINES DS LINEAS_POR_PANTALLA*2 ; Direcciones de inicio de cada linea de pantalla

MAPA_TECLADO DS 10   ; Estado de todas las teclas del teclado

; Estado actual de las teclas pulsadas
; Bits: (MSB) N/A, ENTER, ESC, FIRE, RIGHT, LEFT, DOWN, UP (LSB)
TECLAS_PULSADAS DB 0

; Direcciones de los sprites de las piezas
TABLA_PIEZAS    DW Pieza_0, Pieza_1, Pieza_2, Pieza_3, Pieza_4, Pieza_5, Pieza_6

; Matriz con las piezas del tablero (5x5)
; 0 hueco, 1 verde, 2 amarilla, 3 roja
; 4 blanca, 5 azul, 6 naranja
TABLERO  DB 0,1,2,3,4
         DB 5,6,1,2,3
         DB 4,5,6,1,2
         DB 3,4,5,6,1
         DB 2,3,4,5,6

; Casilla ocupada por el hueco
HUECO DB 0

; Flag de repintado si ha habido un movimiento
REPINTA_FLAG DB 0

; Casilla de la pieza que se ha movido 
REPINTA_CASILLA DB 0

; 0 si no hay tecla pulsada, 1 si hay tecla pulsada
TECLA_PULSADA DB 0

; Posiciones en la memoria de video de cada una de las 25 casillas del tablero
POS_CASILLAS DW POS_TABLERO + #2001, POS_TABLERO + #2009, POS_TABLERO + #2011, POS_TABLERO + #2019, POS_TABLERO + #2021
             DW POS_TABLERO + #2141, POS_TABLERO + #2149, POS_TABLERO + #2151, POS_TABLERO + #2159, POS_TABLERO + #2161
             DW POS_TABLERO + #2281, POS_TABLERO + #2289, POS_TABLERO + #2291, POS_TABLERO + #2299, POS_TABLERO + #22A1
             DW POS_TABLERO + #23C1, POS_TABLERO + #23C9, POS_TABLERO + #23D1, POS_TABLERO + #23D9, POS_TABLERO + #23E1
             DW POS_TABLERO + #2501, POS_TABLERO + #2509, POS_TABLERO + #2511, POS_TABLERO + #2519, POS_TABLERO + #2521                                       