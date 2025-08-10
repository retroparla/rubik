; ***********************************************************
; ColorPaleta: establece un color de la paleta
; D: pen number
; E: color number
; Modifica: BC
; ***********************************************************
ColorPaleta:
      ld BC, #7F00   ; Pen selection en gate array
      out (C), D     ; #7F00 + pen number
      out (C), E     ; #7F40 + color number
      ret

; ***********************************************************
; ColoresPaleta: establece una paleta completa
; HL: array de X colores
; B: numero de colores en el array
; Modifica: BC, HL, DE
; ***********************************************************
ColoresPaleta:
      ld D, 0        ; Indice del color
ColoresPaleta_Loop:
      ld E, (HL)
      push BC
      call ColorPaleta 
      pop BC
      inc D
      inc HL
      djnz ColoresPaleta_Loop
      ret

; ***********************************************************
; TablaScanlines: inicializa la tabla con la direccion
; de memoria de cada linea de pantalla para acelerar
; la conversion de coordenadas X, Y a memoria de video
; ***********************************************************
TablaScanlines:
   ld IX, TABLA_SCANLINES  ; Inicio de la tabla
   ld HL, MEM_VIDEO        ; Primera linea
   ld A, LINEAS_POR_PANTALLA ; Contador sobre la tabla
TablaScanlines_Bucle:
   ld (IX+0), L
   ld (IX+1), H
   inc IX
   inc IX
   ld BC, #800             ; Siguiente linea
   add HL, BC              
   jr NC, TablaScanlines_SigLinea   
   ld BC, #C050
   add HL, BC
TablaScanlines_SigLinea:
   dec A
   jr NZ, TablaScanlines_Bucle
   ret

; ***********************************************************
; CoordenadasVideo: transforma las coordenadas X (0..79),
; Y (0..199) a posicion en memoria de video (C000...FFFF)
; usando la tabla TABLA_SCANLINES
; D: coordenada X (0..79)
; E: coordenada Y (0..199)
; HL: posicion correspondiente en memoria de pantalla
; ***********************************************************
CoordenadasVideo:
   ld HL, TABLA_SCANLINES  ; HL apunta al inicio de la tabla
   ld B, 0
   ld C, E                 ; Coordenada Y en BC
   add HL, BC
   add HL, BC              ; HL apunta a TABLA_SCANLINES[Y*2] (words, no bytes)
   ld C, D                 ; Coordenada X en BC
   ld E, (HL)              ; LSB de la direccion del inicio de linea (little endian)
   inc HL
   ld D, (HL)              ; MSB de la direccion del inicio de linea 
   ex DE, HL               ; Intercambiamos registros
   add HL, BC              ; Sumamos la coordenada X
   ret
   
; ***********************************************************
; ModoPantalla: establece el modo grafico
; A = modo (0, 1 o 2)
; Modifica: BC
; ***********************************************************
ModoPantalla:
      ld BC, #7F8C   ; Upper#Lower ROM disabled
      add A, C
      out (C), A  ; #7F8C + modo pantalla
      ret

; ***********************************************************
; LimpiaPantalla: borra pantalla con color A
; A: byte a usar
; Modifica: HL, DE, BC
; ***********************************************************
LimpiaPantalla:
      ld HL, MEM_VIDEO
      ld E, L
      ld D, H
      inc DE         ; DE = HL + 1 (#C001)
      ld (HL), A     ; Byte a volcar en pantalla
      ld BC, MEM_VIDEO_TAM - 1 ; 16Kb - 1 (porque DE va uno por delante)
      ldir           ; Copia de HL (que siempre es 0) a DE (que es HL+1)
      ret            ; e incrementa HL y DE y decrementa BC

; ***********************************************************
; ColorBorde: establece el color del borde
; A: color elegido
; Modifica: BC
; ***********************************************************
ColorBorde:
      ld BC, #7F10
      out (C), C  ; Seleccion borde en gate array 
      out (C), A  ; Puerto #7F40 + color
      ret

; ***********************************************************
; VSync: espera al comienzo del retrazo vertical
; ***********************************************************
VSync:
      ld B, #F5            ;; PPI port B input
VSync_Bucle:
      in A, (C)            ;; [4] read PPI port B input
                           ;; (bit 0 = "1" if vsync is active,
                           ;;  or bit 0 = "0" if vsync is in-active)
      rra                  ;; [1] put bit 0 into carry flag
      jp NC, VSync_Bucle   ;; [3] if carry not set, loop, otherwise continue
      ret


; ***********************************************************
; PintaBloque16: pinta un bloque de 16 pixels de ancho
; HL: destino en memoria de video
; DE: origen del sprite
; A: altura del bloque (8 para tiles, 16 para sprites)
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque16:
         ex DE, HL   ; HL origen del sprite, DE destino en pantalla
         ldi         ; Copiamos los 16 pixels (8 bytes) de ancho
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi                  
         ld BC, #7F8 ; Primer pixel de la siguiente linea (#800 - 8 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaBloque16_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaBloque16_SiguienteLinea
         dec A
         jp NZ, PintaBloque16
         ret   

; ***********************************************************
; PintaBloque8: pinta un bloque de 8 pixels de ancho
; HL: destino en memoria de video
; DE: origen del sprite
; A: altura del bloque (8 para tiles, 16 para sprites)
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque8:
         ex DE, HL   ; HL origen del sprite, DE destino en pantalla
         ldi         ; Copiamos los 8 pixels (4 bytes) de ancho
         ldi
         ldi
         ldi
         ld BC, #7FC ; Primer pixel de la siguiente linea (#800 - 4 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaBloque8_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaBloque8_SiguienteLinea
         dec A
         jp NZ, PintaBloque8
         ret   


; ***********************************************************
; PintaBloque14: pinta un bloque de 14 pixels de ancho 
; HL: destino en memoria de video
; DE: origen del sprite
; A: altura del bloque 
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque14:
         ex DE, HL   ; HL origen del sprite, DE destino en pantalla
         ldi         ; Copiamos los 14 pixels (7 bytes) de ancho
         ldi
         ldi
         ldi
         ldi
         ldi
         ldi         
         ld BC, #7F9 ; Primer pixel de la siguiente linea (#800 - 7 bytes) 
         ex DE, HL   ; Ahora, destino en memoria de video en HL
         add HL, BC
         jp NC, PintaBloque14_SiguienteLinea
         ld BC, #C050
         add HL, BC
PintaBloque14_SiguienteLinea
         dec A
         jp NZ, PintaBloque14
         ret   

; ***********************************************************
; PintaBloque8Mask: imprime sprite de 16 pixels de ancho 
; usando la tabla de mascaras
; HL: destino en memoria de video
; A: alto del bloque 
; DE: origen del sprite
; Modifica: DE, BC, HL, A
; ***********************************************************
PintaBloque8Mask:
   ld BC, TABLA_MASCARAS
   ex AF, AF'  ; Preservamos A (alto del bloque)
   ; Desenrollamos la rutina de copiado de una linea (4 bytes)
   ; Primer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Segundo byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Tercer byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla
   ; Cuarto byte
   ld A, (DE)   ; Byte de pantalla en A
   ld C, A      ; B no varia, C es el indice en la tabla
   ld A, (BC)   ; Traemos el valor de la tabla
   and (HL)     ; AND con mascara
   or C         ; OR con sprite
   ld (HL), A   ; Volcamos a pantalla
   inc DE       ; Siguiente byte en sprite
   inc HL       ; Siguiente pixel en pantalla    

   ld BC, #7FC ; Primer pixel de la siguiente linea (#800 - 4 bytes) 
   add HL, BC
   jp NC, PintaBloque8Mask_SiguienteLinea
   ld BC, #C050
   add HL, BC
PintaBloque8Mask_SiguienteLinea
   ex AF, AF'  ; Recuperamos contador de lineas
   dec A
   jp NZ, PintaBloque8Mask
   ret


   ; ***********************************************************
; GuardaFondoPantalla: guarda A lineas completas de pixels
; en el buffer BUFFER_PANTALLA o viceversa.
; A: numero de lineas completas
; HL: direccion de memoria de video de origen
; HL tiene que estar alineada a una fila de texto (C000, C050, C0A0, C0F0...)
; ***********************************************************
GuardaFondoPantalla:
      ld DE, BUFFER_PANTALLA
GuardaFondoPantalla_Bucle:
      ; Copia una linea completa de la pantalla
      ld BC, 80    ; 80 bytes
      ldir
      ; Saltamos a la siguiente linea de pantalla
      ld BC, #7B0  ; #800 - 80 bytes del ultimo ldir
      add HL, BC
      jr NC, GuardaFondoPantalla_BucleCont   
      ld BC, #C050 ; Pasamos a la siguiente linea de texto
      add HL, BC    
GuardaFondoPantalla_BucleCont:        
      ; Hemos terminado?
      dec A
      cp 0
      jr NZ, GuardaFondoPantalla_Bucle
      ret

; ***********************************************************
; RestauraFondoPantalla: vuelve a pintar el fondo guardado
; en el buffer BUFFER_PANTALLA.
; A: numero de lineas completas
; HL: direccion de inicio de la memoria de video, alineada 
; a una fila de texto (C000, C050, C0A0, C0F0...)
; ***********************************************************
RestauraFondoPantalla:
      ld DE, BUFFER_PANTALLA
RestauraFondoPantalla_Bucle:
      ex DE, HL   ; HL->BUFFER_PANTALLA, DE->memoria de video
      ; Copia una linea completa de la pantalla
      ld BC, 80    ; 80 bytes
      ldir
      ; Saltamos a la siguiente linea de pantalla
      ld BC, #7B0
      ex DE, HL   ; HL->memoria de video, DE->BUFFER_PANTALLA
      add HL, BC
      jr NC, RestauraFondoPantalla_BucleCont   
      ld BC, #C050 ; Pasamos a la siguiente linea de texto
      add HL, BC    
RestauraFondoPantalla_BucleCont:           
      ; Hemos terminado?
      dec A
      cp 0
      jr NZ, RestauraFondoPantalla_Bucle
      ret 