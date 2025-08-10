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

   ; Ponemos la linea BUSY a 1 para indicar que no estamos 
   ; esperando el modo multijugador
   call EnviaNOREADY

BucleMenuPrincipal:
   ; Mostramos el menu principal y esperamos la seleccion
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
   ld A, #CF
   call LimpiaPantalla
   ld A, COLOR_BLUE
   call ColorBorde

   ld A, (NUM_JUGADORES)
   cp 2
   jr Z, IniciaJuego_2Jugadores

   ; Un jugador:
   ; 1. Genera el tablero aleatorio.
   ; 2. Genera el patron aleatorio.
   ; 3. Bucle principal del juego.

   call GeneraTableroAleatorio
   call PintaTablero
   call GeneraPatronesAleatorios
   jp IniciaJuego

IniciaJuego_2Jugadores:

   ; Dos jugadores:
   ; 1. Comprueba entrada BUSY
   ; 2. Si el otro oponente ya estaba preparado,
   ; recibimos el tablero y el patron y empezamos.
   ; 3. Si el otro oponente no esta preparado,
   ; quedamos a la espera y cuando se conecte
   ; le enviamos el tablero y el patron.
   ; 4. Comienza el juego.
   ; 5. Si ganamos, notificamos al oponente.
   ; 6. Una vez por frame, comprobamos si el
   ; oponente ha ganado.

   ; 1. Comprobamos si el otro oponente ya nos estaba 
   ; esperando con la linea BUSY a 0
   call ChequeaREADY
   cp 0     ; El oponente ya esta preparado y sera el MASTER
   jp Z, IniciaJuego_2JugadoresNoMaster

   ; El oponente no esta preparado. Ponemos nuestro BUSY a 0 y le esperamos.
   ; En cada ciclo de este bucle comprobamos si el oponente se ha conectado
   ; o si el jugador ha presionado ESCAPE para volver al menu principal.
   call MuestraPantallaEspera
   call EnviaREADY
EsperaOponente:
   call ChequeaREADY
   cp 0  ; Oponente preparado, empezamos juego
   jr Z, OponenteListo
   ; Leemos la fila 48 del teclado (X,Z,CAPSLOCK,A,TAB,Q,ESC,2,1)
   ld A, #48
   call LeerFilaTeclado
   bit 2, A    ; ESC pulsado?
   jp Z, InicioCodigo   ; Cancelamos y volvemos al menu
   jr EsperaOponente    ; Ni READY ni ESC, seguimos en el bucle...

OponenteListo:
   ; El oponente ya se ha conectado y nosotros somos MASTER.
   ; Generamos tanto el tablero como el patron y se lo enviamos
   ld A, #CF
   call LimpiaPantalla
      
   call GeneraTableroAleatorio
   ld HL, TABLERO
   ld E, 25
   call EnviaBytes

   call PintaTablero

   call GeneraPatronesAleatorios
   ld HL, MINI_TABLERO
   ld E, 25
   call EnviaBytes

   jp IniciaJuego


IniciaJuego_2JugadoresNoMaster:


   ; El oponente nos estaba esperando. Ponemos nuestro READY a 0.
   call EnviaREADY
   ; Esperamos a que nos mande el tablero completo
   ld HL, TABLERO
   ld E, 25
   call RecibeBytes
   ; Lo pintamos
   call PintaTablero
   ; Y luego recibimos el mini tablero con el patron a jugar
   ld HL, MINI_TABLERO
   ld E, 25
   call RecibeBytes
   ; Lo pintamos tambien y comienza el juego
   call PintaMiniTablero
   ; Posicion inicial del hueco
   ld A, 12
   ld (HUECO), A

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
   jp InicioCodigo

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

