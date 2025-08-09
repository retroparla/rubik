; El pin BUSY esta a 1 cuando no hay nada conectado (por una resistencia pull-up interna)
; Por tanto para notificar que el equipo esta preparado para la conexion
; ponemos D0 a 0.
EnviaREADY:
   ld BC,&EF00    ; D0 = 0
   out (C), C
   ret


EnviaNOREADY:
   ld BC,&EF01    ; D0 = 1
   out (C), C
   ret

; Devuelve en A el estado del pin de entrada BUSY
; A = 0 (READY), A = 1 (NOT READY)
ChequeaREADY:
   ld B, &F5
   in A, (C)
   and %01000000
   ret

EsperaREADY:
   ld B,&F5	      ; I/O port address for PPI 8255 port B
   in A,(C)			; read port B inputs
   and %01000000	; Bit 6 = BUSY (0 ready, 1 not ready)
   cp 0
   jr NZ, EsperaREADY
   ret

BitDelay:
   push BC
   ld B, COMMS_BIT_DELAY
BitDelay_Loop
   djnz BitDelay_Loop
   pop BC
   ret

MedioBitDelay:
   push BC
   ld B, COMMS_BIT_DELAY / 2
MedioBitDelay_Loop:
   djnz MedioBitDelay_Loop
   pop BC
   ret

; Envia un byte por D0 empezando por el bit menos significativo
; A = byte a enviar
EnviaByte:
   ld BC, &EF00
   ld D, 01

   ; Bit de start (HIGH)
   out (C), D
   call BitDelay

   ld E, 8        ; Contador de bits
   ld D, A            ; copiar dato a D

EnviaByte_Bit:
   ld A, D        ; Recuperamos el valor original del dato a enviar
   rra            ; rota bit LSB a carry
   ld D, A        
   sbc A, A       ; A = 0x00 si C=0, A = 0xFF si C=1
   and 1          ; A = 0x01 si bit=1, 0x00 si bit=0
   out (C), A
   call BitDelay

   dec E
   jr NZ, EnviaByte_Bit

   ; Bit de parada (LOW)
   ld BC, &EF00
   nop            ; Igualamos la duracion de cada bit
   out (C), C
   call BitDelay
   call BitDelay  ; x2 para separar un byte de otro
   ret


; Recibe bit de start (HIGH) + 8 bits de datos (LSB) + bit stop (LOW)
; A = byte recibido
RecibeByte:
   ld B, &F5	      ; I/O port address for PPI 8255 port B
   ld E, 8        ; Contador de bits   
RecibeByte_EsperaStart:
   in A, (C)			
   and %01000000  ; Bit 6 (BUSY <-> D0)
   cp 0
   jp Z, RecibeByte_EsperaStart

   ; Esperamos bit y medio para leer "justo" en el centro del siguiente bit
   call MedioBitDelay
   call BitDelay

   ; Leemos los ocho bits siguientes
   ld A, 0        ; Acumulador

RecibeByte_Bit:
   scf            ; Carry = 1
   in D, (C)
   bit 6, D       ; Bit 6 (BUSY <-> D0)
   jr NZ, RecibeByte_NoCero
   ccf            ; Invierte carry (0)
RecibeByte_NoCero:
   rra            ; Mete el bit de carry en A7 y rota a la derecha
   call BitDelay
   dec E
   jr NZ, RecibeByte_Bit

   ; Stop bit (LOW)
   call BitDelay  ; Ignoramos el bit

   ret

; Envia una ristra de E bytes con origen HL
EnviaBytes:
   push HL
   push DE
   ld A, (HL)
   call EnviaByte
   pop DE
   pop HL
   inc HL
   dec E
   jr NZ, EnviaBytes
   ret

; Recibe E bytes y los guarda en HL
RecibeBytes:
   push HL
   push DE
   call RecibeByte
   pop DE
   pop HL
   ld (HL), A
   inc HL
   dec E
   jr NZ, RecibeBytes
   ret
