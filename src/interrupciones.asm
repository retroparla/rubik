; ***********************************************************
; Interrupcion 0: repinta el ultimo movimiento
; ***********************************************************

Interrupcion0:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion1
      ld (#39), BC
      
      ; ld A, COLOR_BRIGHT_YELLOW
      ; call ColorBorde

      ; El flag de repintado esta a 1 si ha habido
      ; un movimiento en el anterior frame
      ld A, (REPINTA_FLAG)
      cp 1
      jr NZ, Interrupcion0_Fin

      ; Hay que repintar las casillas HUECO y REPINTA_CASILLA
      ld A, (HUECO)
      call PintaPieza
      ld A, (REPINTA_CASILLA)
      call PintaPieza
      
Interrupcion0_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti
      
; ***********************************************************
; Interrupcion 1: lectura de teclado
; ***********************************************************

Interrupcion1:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion2
      ld (#39), BC

      ; ld A, COLOR_BRIGHT_RED
      ; call ColorBorde

      ; Reseteamos el flag de repintado
      ld A, 0
      ld (REPINTA_FLAG), A

      ; Lee el teclado completo
      call LeerTeclado

Interrupcion1_Fin:      

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 2: comprueba las teclas pulsadas
; ***********************************************************

Interrupcion2:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion3
      ld (#39), BC
      
      ; ld A, COLOR_BRIGHT_WHITE
      ; call ColorBorde

      ld HL, TECLAS_PULSADAS
      ld D, (HL)

      ; Si sigue pulsada la misma tecla, ignorarla
      ; para evitar repeticiones
      ld A, (TECLA_PULSADA)
      cp 0
      jr Z, Interrupcion2_CompruebaTeclas ; No habia tecla pulsada antes
      cp D
      jr Z, Interrupcion2_Fin ; Sigue pulsada la misma tecla, fin      

Interrupcion2_CompruebaTeclas:
      ; Derecha?
      bit KEY_RIGHT, D
      jr Z, Interrupcion2_CompruebaIzquierda
      call MueveDerecha
      jr Interrupcion2_GuardaTecla

Interrupcion2_CompruebaIzquierda:
      ; Izquierda?
      bit KEY_LEFT, D
      jr Z, Interrupcion2_CompruebaArriba
      call MueveIzquierda
      jr Interrupcion2_GuardaTecla

Interrupcion2_CompruebaArriba:
      ; Arriba?
      bit KEY_UP, D
      jr Z, Interrupcion2_CompruebaAbajo
      call MueveArriba
      jr Interrupcion2_GuardaTecla

Interrupcion2_CompruebaAbajo:
      ; Abajo?
      bit KEY_DOWN, D
      jr Z, Interrupcion2_CompruebaEscape
      call MueveAbajo
      jr Interrupcion2_GuardaTecla

Interrupcion2_CompruebaEscape:
      ; ; ESC?
      ; bit KEY_ESCAPE, D
      ; jr Z, Interrupcion1_Fin
      ; pop AF      ; Restauramos la pila y confirmamos salida
      ; pop BC
      ; pop DE
      ; pop HL      
      ; jp ReinciarJuego      

Interrupcion2_GuardaTecla
      ; Guardar la tecla pulsada antes de salir
      ld A, D
      ld (TECLA_PULSADA), A

Interrupcion2_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 3: 
; ***********************************************************

Interrupcion3:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion4
      ld (#39), BC

      ; ld A, COLOR_BRIGHT_GREEN
      ; call ColorBorde



Interrupcion3_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 4: 
; ***********************************************************

Interrupcion4:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion5
      ld (#39), BC
      
      ; ld A, COLOR_BRIGHT_BLUE
      ; call ColorBorde
     

Interrupcion4_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti

; ***********************************************************
; Interrupcion 5: pinta el gato
; ***********************************************************

Interrupcion5:
      push HL
      push DE
      push BC
      push AF

      ; Prepara la siguiente interrupcion
      ld BC, Interrupcion0
      ld (#39), BC

      ; ld A, COLOR_BRIGHT_MAGENTA
      ; call ColorBorde

Interrupcion5_Fin:

      pop AF
      pop BC
      pop DE
      pop HL
      ei
      reti