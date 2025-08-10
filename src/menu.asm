; Muestra el menu principal con la animacion de colores
MenuPrincipal:

   ; Fondo de pantalla azul claro
   ld A, #3f
   call LimpiaPantalla
   ld A, COLOR_SKY_BLUE
   call ColorBorde

   ld HL, #C0A1
   ld DE, Pieza_1
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 7
   ld DE, Pieza_2
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 14
   ld DE, Pieza_3
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 21
   ld DE, Pieza_4
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 28
   ld DE, Pieza_5
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 35
   ld DE, Pieza_6
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 42
   ld DE, Pieza_1
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 49
   ld DE, Pieza_2
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 56
   ld DE, Pieza_3
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 63
   ld DE, Pieza_4
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 70
   ld DE, Pieza_5
   ld A, 28
   call PintaBloque14

   ld HL, #C0A1 + 70
   ld DE, Pieza_5
   ld A, 28
   call PintaBloque14

   ld HL, #E191 + 70
   ld DE, Pieza_6
   ld A, 28
   call PintaBloque14

   ld HL, #C2D1 + 70
   ld DE, Pieza_1
   ld A, 28
   call PintaBloque14

   ld HL, #E3C1 + 70
   ld DE, Pieza_2
   ld A, 28
   call PintaBloque14

   ld HL, #C501 + 70
   ld DE, Pieza_3
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 70
   ld DE, Pieza_4
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 63
   ld DE, Pieza_5
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 56
   ld DE, Pieza_6
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 49
   ld DE, Pieza_1
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 42
   ld DE, Pieza_2
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 35
   ld DE, Pieza_3
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 28
   ld DE, Pieza_4
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 21
   ld DE, Pieza_5
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 14
   ld DE, Pieza_6
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 + 7
   ld DE, Pieza_1
   ld A, 28
   call PintaBloque14

   ld HL, #E5F1 
   ld DE, Pieza_2
   ld A, 28
   call PintaBloque14

   ld HL, #C501
   ld DE, Pieza_3
   ld A, 28
   call PintaBloque14

   ld HL, #E3C1
   ld DE, Pieza_4
   ld A, 28
   call PintaBloque14

   ld HL, #C2D1
   ld DE, Pieza_5
   ld A, 28
   call PintaBloque14

   ld HL, #E191
   ld DE, Pieza_6
   ld A, 28
   call PintaBloque14

   ; Textos
   ld HL, #C2D0 + 15
   ld BC, TEXTO_RUBIK
   ld DE, FuenteColorestileset
   call PintaTexto   

   ld HL, #C460 + 13
   ld BC, TEXTO_JUGADORES
   ld DE, Fuentetileset
   call PintaTexto   

MenuPrincipal_EsperaTecla:
   ld BC, 600
   call EsperaTecla
   cp 0
   ret NZ
   call VSync
   ld HL, PALETA_DISP_1
   ld B, 16
   call ColoresPaleta

   ld BC, 600
   call EsperaTecla
   cp 0
   ret NZ
   call VSync
   ld HL, PALETA_DISP_2
   ld B, 16
   call ColoresPaleta

   ld BC, 600
   call EsperaTecla
   cp 0
   ret NZ
   call VSync
   ld HL, PALETA_DISP_3
   ld B, 16
   call ColoresPaleta

   ld BC, 600
   call EsperaTecla
   cp 0
   ret NZ
   call VSync
   ld HL, PALETA_DISP_4
   ld B, 16
   call ColoresPaleta

   ld BC, 600
   call EsperaTecla
   cp 0
   ret NZ
   call VSync
   ld HL, PALETA_DISP_5
   ld B, 16
   call ColoresPaleta

   ld BC, 600
   call EsperaTecla
   cp 0
   ret NZ
   call VSync
   ld HL, PALETA
   ld B, 16
   call ColoresPaleta

   jr MenuPrincipal_EsperaTecla

   ret


; Muestra el texto mientras esperamos a que
; el oponente se conecte
MuestraPantallaEspera:
   
   ld HL, #C2D0 + 15
   ld BC, TEXTO_ESPERANDO
   ld DE, Fuentetileset
   call PintaTexto   

   ld HL, #C460 + 13
   ld BC, TEXTO_OPONENTE
   ld DE, Fuentetileset
   call PintaTexto  

   ret


; Al pulsar ESC se pregunta al jugador si realmente
; quiere volver al menu principal.
ReiniciarJuego:
   di    ; Paramos el bucle de interrupciones
   ; Antes de mostrar el texto de confirmacion,
   ; guardamos el fondo que va a sobreescribir para
   ; luego poder restaurarlo en caso de que el 
   ; jugador elija no salir
   ld HL, #C370
   ld A, 16
   call GuardaFondoPantalla

   ; Mostramos el texto
   ld HL, #C370 + 8
   ld BC, TEXTO_SALIR_JUEGO
   ld DE, Fuentetileset
   call PintaTexto

ReiniciaJuego_EsperaESC:
   ; Esperamos a que se suelte la tecla ESC
   ld B, 0
   ld C, 1   ; Numero de veces que comprueba el teclado
   call EsperaTecla
   cp 0        ; Ninguna tecla pulsada
   jp NZ, ReiniciaJuego_EsperaESC

ReiniciaJuego_EsperaRespuesta:
   ; Esperamos a que el jugador elija Si o No
   ; Leemos la fila 47 del teclado (X, C, D, S, W, E, 3, 4)
   ld A, #47
   call LeerFilaTeclado
   bit 4, A    ; S pulsada?
   jp NZ, ReiniciaJuego_CompruebaNo    ; S no pulsada, comprobamos la N
   jp InicioCodigo   ; Reiniciamos el juego
ReiniciaJuego_CompruebaNo:
   ; Leemos la fila 45 del teclado (Espacio, N, J, H, Y, U, 7, 8)
   ld A, #45
   call LeerFilaTeclado
   bit 6, A    ; N pulsada?
   jp NZ, ReiniciaJuego_EsperaRespuesta    ; N no pulsada, volvemos a leer

   ; Restauramos el fondo borrado por el texto
   ld HL, #C370
   ld A, 16
   call RestauraFondoPantalla

   ; Continuamos el juego, esperamos al retrazo vertical 
   ; y volvemos a habilitar las interrupciones
   call VSync
   ld A, #C3         ; JP
   ld (#38), A       ; 0038 JP
   ld HL, Interrupcion0      
   ld (#39), HL      ; 0038 JP Int0
   ei    ; Restaura interrupciones
   jp Loop     ; Vuelve al bucle principal

