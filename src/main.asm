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

BucleMenuPrincipal:
   ; Mostramso el menu principal y esperamos la seleccion
   ; del numero de jugadores
   call MenuPrincipal

   ; Salimos del menu principal al pulsar una tecla.
   ; Si no es 1 o 2, volvemos a mostrar el menu.
   ; Leemos la fila 48 del teclado (X,Z,CAPSLOCK,A,TAB,Q,ESC,2,1)
   ld A, #48
   call LeerFilaTeclado
   bit 0, A    ; 1 pulsado?
   jp NZ, BucleMenuPrincipal_Comprueba2Jugadores
   ld A, 1  
   ld (NUM_JUGADORES), A   ; Un jugador 
   jp ComienzaJuego
BucleMenuPrincipal_Comprueba2Jugadores:
   bit 1, A    ; 2 pulsado?
   jp NZ, BucleMenuPrincipal  ; Ni 1 ni 2, vuelve a mostrar el menu
   ld A, 2
   ld (NUM_JUGADORES), A   ; Dos jugadores


ComienzaJuego:

   ; Volvemos a colocar la paleta original
   ld HL, PALETA
   ld B, 16
   call ColoresPaleta

   ; Y borramos la pantalla con azul oscuro
   ld A, #cf
   call LimpiaPantalla
   ld A, COLOR_BLUE
   call ColorBorde

   ld A, (NUM_JUGADORES)
   cp 2
   jr Z, IniciaJuego_2Jugadores


IniciaJuego_2Jugadores:


   ; Un jugador:
   ; 1. Genera el tablero aleatorio.
   ; 2. Genera el patron aleatorio.
   ; 3. Bucle principal del juego.

   call GeneraTableroAleatorio
   call PintaFondoTablero
   call PintaTablero
   call GeneraPatronesAleatorios
  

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

   ; Resetea el flag de juego terminado
   ld HL, FLAG_GANADOR
   ld (HL), 0

Loop: 
   ld A, (FLAG_GANADOR)
   cp 1
   jr NZ, Loop

   ; Ganador!
   call JuegoTerminado
   jr InicioCodigo

INCLUDE "comms.asm"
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

