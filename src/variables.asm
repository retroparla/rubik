; PALETA="7,0,18,9,24,12,6,3,26,13,2,1,15,8,11,23"
PALETA:
   DB COLOR_PURPLE, COLOR_BLACK  ; Color 0 = transparente
   DB COLOR_BRIGHT_GREEN, COLOR_GREEN
   DB COLOR_BRIGHT_YELLOW, COLOR_YELLOW
   DB COLOR_BRIGHT_RED, COLOR_RED
   DB COLOR_BRIGHT_WHITE, COLOR_WHITE
   DB COLOR_BRIGHT_BLUE, COLOR_BLUE
   DB COLOR_ORANGE, COLOR_RED 
   DB COLOR_SKY_BLUE, COLOR_BRIGHT_WHITE

PALETA_DISP_1 DB COLOR_PURPLE, COLOR_BLACK
              DB COLOR_ORANGE, COLOR_RED
              DB COLOR_BRIGHT_GREEN, COLOR_GREEN
              DB COLOR_BRIGHT_YELLOW, COLOR_YELLOW
              DB COLOR_BRIGHT_RED, COLOR_RED
              DB COLOR_BRIGHT_WHITE, COLOR_WHITE
              DB COLOR_BRIGHT_BLUE, COLOR_BLUE
              DB COLOR_SKY_BLUE, COLOR_BRIGHT_WHITE

PALETA_DISP_2 DB COLOR_PURPLE, COLOR_BLACK
              DB COLOR_BRIGHT_BLUE, COLOR_BLUE
              DB COLOR_ORANGE, COLOR_RED
              DB COLOR_BRIGHT_GREEN, COLOR_GREEN
              DB COLOR_BRIGHT_YELLOW, COLOR_YELLOW
              DB COLOR_BRIGHT_RED, COLOR_RED
              DB COLOR_BRIGHT_WHITE, COLOR_WHITE
              DB COLOR_SKY_BLUE, COLOR_BRIGHT_WHITE

PALETA_DISP_3 DB COLOR_PURPLE, COLOR_BLACK
              DB COLOR_BRIGHT_WHITE, COLOR_WHITE
              DB COLOR_BRIGHT_BLUE, COLOR_BLUE
              DB COLOR_ORANGE, COLOR_RED
              DB COLOR_BRIGHT_GREEN, COLOR_GREEN
              DB COLOR_BRIGHT_YELLOW, COLOR_YELLOW
              DB COLOR_BRIGHT_RED, COLOR_RED
              DB COLOR_SKY_BLUE, COLOR_BRIGHT_WHITE

PALETA_DISP_4 DB COLOR_PURPLE, COLOR_BLACK
              DB COLOR_BRIGHT_RED, COLOR_RED
              DB COLOR_BRIGHT_WHITE, COLOR_WHITE
              DB COLOR_BRIGHT_BLUE, COLOR_BLUE
              DB COLOR_ORANGE, COLOR_RED
              DB COLOR_BRIGHT_GREEN, COLOR_GREEN
              DB COLOR_BRIGHT_YELLOW, COLOR_YELLOW
              DB COLOR_SKY_BLUE, COLOR_BRIGHT_WHITE

PALETA_DISP_5 DB COLOR_PURPLE, COLOR_BLACK
              DB COLOR_BRIGHT_YELLOW, COLOR_YELLOW
              DB COLOR_BRIGHT_RED, COLOR_RED
              DB COLOR_BRIGHT_WHITE, COLOR_WHITE 
              DB COLOR_BRIGHT_BLUE, COLOR_BLUE
              DB COLOR_ORANGE, COLOR_RED
              DB COLOR_BRIGHT_GREEN, COLOR_GREEN
              DB COLOR_SKY_BLUE, COLOR_BRIGHT_WHITE

TABLA_SCANLINES DS LINEAS_POR_PANTALLA*2 ; Direcciones de inicio de cada linea de pantalla

MAPA_TECLADO DS 10   ; Estado de todas las teclas del teclado

; Estado actual de las teclas pulsadas
; Bits: (MSB) N/A, ENTER, ESC, FIRE, RIGHT, LEFT, DOWN, UP (LSB)
TECLAS_PULSADAS DB 0

; Direcciones de los sprites de las piezas
TABLA_PIEZAS    DW Pieza_0, Pieza_1, Pieza_2, Pieza_3, Pieza_4, Pieza_5, Pieza_6
TABLA_MINI_PIEZAS    DW MiniPieza_0, MiniPieza_1, MiniPieza_2, MiniPieza_3, MiniPieza_4, MiniPieza_5, MiniPieza_6

; Matriz con las piezas del tablero (5x5)
; 0 hueco, 1 verde, 2 amarilla, 3 roja
; 4 blanca, 5 azul, 6 naranja
TABLERO  DB 1,2,3,4,5
         DB 6,1,2,3,4
         DB 5,6,0,1,2
         DB 3,4,5,6,1
         DB 2,3,4,5,6
         
MINI_TABLERO  DB 0,0,0,0,0
              DB 0,1,2,2,0
              DB 0,3,1,2,0
              DB 0,3,3,1,0
              DB 0,0,0,0,0

; Numero de jugadores en la partida actual
NUM_JUGADORES DB 0

; Array 3x3 temporal usado al generar el patron aleatorio
MINI_TABLERO_TEMP DB 0,0,0,0,0,0,0,0,0     

; Casilla ocupada por el hueco
HUECO DB 0

; Flag de repintado si ha habido un movimiento
REPINTA_FLAG DB 0

; Casilla de la pieza que se ha movido 
REPINTA_CASILLA DB 0

; 1 cuando el jugador soluciona el tablero
FLAG_GANADOR DB 0

; 0 si no hay tecla pulsada, 1 si hay tecla pulsada
TECLA_PULSADA DB 0

; Posiciones en la memoria de video de cada una de las 25 casillas del tablero
POS_CASILLAS DW POS_TABLERO + #2001, POS_TABLERO + #2009, POS_TABLERO + #2011, POS_TABLERO + #2019, POS_TABLERO + #2021
             DW POS_TABLERO + #2141, POS_TABLERO + #2149, POS_TABLERO + #2151, POS_TABLERO + #2159, POS_TABLERO + #2161
             DW POS_TABLERO + #2281, POS_TABLERO + #2289, POS_TABLERO + #2291, POS_TABLERO + #2299, POS_TABLERO + #22A1
             DW POS_TABLERO + #23C1, POS_TABLERO + #23C9, POS_TABLERO + #23D1, POS_TABLERO + #23D9, POS_TABLERO + #23E1
             DW POS_TABLERO + #2501, POS_TABLERO + #2509, POS_TABLERO + #2511, POS_TABLERO + #2519, POS_TABLERO + #2521                                       

; Posiciones en la memoria de video de cada una de las 25 casillas del mini tablero
POS_MINI_CASILLAS DW POS_MINI_TABLERO + 4, POS_MINI_TABLERO + 8, POS_MINI_TABLERO + 12, POS_MINI_TABLERO + 16, POS_MINI_TABLERO + 20
                  DW POS_MINI_TABLERO + 4 + #A0, POS_MINI_TABLERO + 8 + #A0, POS_MINI_TABLERO + 12 + #A0, POS_MINI_TABLERO + 16 + #A0, POS_MINI_TABLERO + 20 + #A0
                  DW POS_MINI_TABLERO + 4 + #140, POS_MINI_TABLERO + 8 + #140, POS_MINI_TABLERO + 12 + #140, POS_MINI_TABLERO + 16 + #140, POS_MINI_TABLERO + 20 + #140
                  DW POS_MINI_TABLERO + 4 + #1E0, POS_MINI_TABLERO + 8 + #1E0, POS_MINI_TABLERO + 12 + #1E0, POS_MINI_TABLERO + 16 + #1E0, POS_MINI_TABLERO + 20 + #1E0
                  DW POS_MINI_TABLERO + 4 + #280, POS_MINI_TABLERO + 8 + #280, POS_MINI_TABLERO + 12 + #280, POS_MINI_TABLERO + 16 + #280, POS_MINI_TABLERO + 20 + #280

; Pila de piezas disponibles por cada tipo, utilizado para generar el patron aleatorio.
; Ocho elementos porque generamos numeros aleatorios entre 0 y 7.
PIEZAS_DISPONIBLES DB 0, 4, 4, 4, 4, 4, 4, 0

; Textos
TEXTO_RETRO DB "RETRO", #FF
TEXTO_PARLA DB "PARLA", #FF
TEXTO_2026 DB 56,54,56,60,#FF

TEXTO_RUBIK DB "RUBIK",97,"S",64,"RACE",#FF
TEXTO_JUGADORES DB 55,96,56,64,"JUGADORES",#FF
TEXTO_UNO_DOS DB 55,96,56,#FF
TEXTO_ESPERANDO DB 64,64,"ESPERANDO",64,#FF
TEXTO_OPONENTE DB 64,64,64,"OPONENTE",64,64,#FF
TEXTO_SALIR_JUEGO DB "@@[SALIR@S","\\","N]@@", #FF

RANDSEED DW #475F

; Buffer de memoria usado para guardar el fondo al pintar el texto de salir del juego
BUFFER_PANTALLA DS 80*16   ; 80 bytes por linea * 16 lineas

ORG #7F00   ; Alineamos la tabla de mascaras a 256 bytes para acelerar la busqueda
               ;    0    1    2    3    4    5    6    7    8    9    A    B    C    D    E    F
TABLA_MASCARAS DB #FF, #AA, #55, #00, #AA, #AA, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 0
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 1
               DB #55, #00, #55, #00, #00, #00, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 2
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 3
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 4
               DB #AA, #AA, #00, #00, #AA, #AA, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 5
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 6
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 7
               DB #55, #00, #55, #00, #00, #00, #00, #00, #55, #00, #55, #00, #00, #00, #00, #00   ; 8
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; 9
               DB #55, #00, #55, #00, #00, #00, #00, #00, #00, #00, #55, #00, #00, #00, #00, #00   ; A
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; B
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; C
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; D
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; E
               DB #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00, #00   ; F