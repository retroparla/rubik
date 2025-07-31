PALETA:
   ; Color transparente para los sprites con mascara (17)
   DB COLOR_PASTEL_MAGENTA 
   ; Colores del gato (26, 25, 24, 15, 16, 0)
   DB COLOR_BRIGHT_WHITE, COLOR_PASTEL_YELLOW, COLOR_BRIGHT_YELLOW, COLOR_ORANGE, COLOR_PINK, COLOR_BLACK
   ; Color de las sombras de los tiles (3)
   DB COLOR_RED
   ; Color de fondo (19)
   DB COLOR_SEA_GREEN
   DB COLOR_BRIGHT_BLUE, COLOR_MAGENTA
   DB COLOR_MAUVE, COLOR_BRIGHT_RED, COLOR_PURPLE, COLOR_BRIGHT_MAGENTA, COLOR_GREEN

; Posibles colores para el suelo. Varia con cada pantalla.
COLORES_FONDO DB COLOR_PASTEL_CYAN, COLOR_PASTEL_GREEN, COLOR_LIME, COLOR_BRIGHT_CYAN, COLOR_SEA_GREEN, COLOR_BRIGHT_GREEN, COLOR_PASTEL_YELLOW, COLOR_PURPLE

TABLA_SCANLINES DS LINEAS_POR_PANTALLA*2 ; Direcciones de inicio de cada linea de pantalla

MAPA_TECLADO DS 10   ; Estado de todas las teclas del teclado

; Estado actual de las teclas pulsadas
; Bits: (MSB) N/A, ENTER, ESC, FIRE, RIGHT, LEFT, DOWN, UP (LSB)
TECLAS_PULSADAS DB 0

; Direcciones de los tiles del escenario
TABLA_PIEZAS    DW Pieza_0, Pieza_1, Pieza_2, Pieza_3, Pieza_4, Pieza_5, Pieza_6
