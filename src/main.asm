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
   ld A, #f3
   call LimpiaPantalla
   ld A, COLOR_SKY_BLUE
   call ColorBorde

   ; Menu principal
   call MenuPrincipal

   ; Volvemos a colocar la paleta original
   ld HL, PALETA
   ld B, 16
   call ColoresPaleta

   ; Y borramos la pantalla
   ld A, #f3
   call LimpiaPantalla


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

   call PintaFondoTablero
   call PintaTablero

IniciaJuego:



   ld B, 30
TEST_LOOP:
   push BC
   call GeneraPatronAleatorio
   call PintaMiniTablero
   ld BC, #1000
   call Retardo
   pop BC
   djnz TEST_LOOP

   
  
   ; Instalamos nuestra rutina de servicio de interrupciones
   ; justo después del VSync
   di 
   call VSync
   ld A, #C3         ; JP
   ld (#38), A       ; 0038 JP
   ld HL, Interrupcion0      
   ld (#39), HL      ; 0038 JP Int0
   ei    ; Restaura interrupciones

   ; Resetea el flag de juego terminado
   ld HL, FLAG_GANADOR
   ld (HL), 0

Loop: 
   ld A, (FLAG_GANADOR)
   cp 1
   jr NZ, Loop

   ; Ganador!
   call JuegoTerminado
   jr IniciaJuego

INCLUDE "menu.asm"
INCLUDE "teclado.asm"
INCLUDE "tablero.asm"
INCLUDE "texto.asm"
INCLUDE "miniTablero.asm"
INCLUDE "gPiezas.asm"
INCLUDE "gMiniPiezas.asm"
INCLUDE "gFuente.asm"
INCLUDE "gFuenteColores.asm"
INCLUDE "interrupciones.asm"
INCLUDE "graficos.asm"
INCLUDE "variables.asm"

