org   #100 

INCLUDE "constantes.asm"

InicioCodigo:
   di ; Deshabilita interrupciones y el firmware del CPC

   ld SP, #7F00       ; Pila 
   ld BC, #C9FB      ; 0038 EI + RET
   ld (#38), BC
 
   ; Inicializacion paleta, borde, modo de video
   ld HL, PALETA
   ld B, 16
   call ColoresPaleta

   ld A, 0  
   call ModoPantalla

   ; Fondo de pantalla azul oscuro
   ld A, #c0
   call LimpiaPantalla

   call PintaFondoTablero
   call PintaTablero
  
IniciaJuego:

   ; Instalamos nuestra rutina de servicio de interrupciones
   ; justo después del VSync
   di 
   call VSync
   ld A, #C3         ; JP
   ld (#38), A       ; 0038 JP
   ld HL, Interrupcion0      
   ld (#39), HL      ; 0038 JP Int0
   ei    ; Restaura interrupciones

Loop: 
   jr Loop

INCLUDE "teclado.asm"
INCLUDE "tablero.asm"
INCLUDE "gPiezas.asm"
INCLUDE "interrupciones.asm"
INCLUDE "graficos.asm"
INCLUDE "variables.asm"

