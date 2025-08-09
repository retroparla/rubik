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