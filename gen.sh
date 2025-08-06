#!/usr/bin/bash

PALETA="7,0,18,9,24,12,6,3,26,13,2,1,15,8,11,23"

# Genera el asm correspondiente a las piezas del juego
img2cpc -fwp $PALETA -of asm -m 0 -o src/gPiezas -abn -bn Pieza -nt -h 28 -w 14 data/piezas.png
img2cpc -fwp $PALETA -of asm -m 0 -o src/gMiniPiezas -abn -bn MiniPieza -nt -h 16 -w 8 data/miniPiezas.png

# # Genera el asm correspondiente a la fuente para letras y numeros
img2cpc -fwp $PALETA -of asm -m 0 -o src/gFuente -abn -bn Fuente -h 16 -w 8 data/fuente.png
img2cpc -fwp $PALETA -of asm -m 0 -o src/gFuenteColores -abn -bn FuenteColores -h 16 -w 8 data/fuenteColores.png

# # Genera el asm correspondiente a los enemigos
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gEnemigos -abn -bn Enemigo -nt -h 16 -w 8 data/enemigos.png

# # Genera el asm correspondiente a los tiles del escenario
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gTiles -abn -bn Tile -h 8 -w 8 data/tiles.png

# # Genera el asm correspondiente a los numeros y caras del marcador
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gMarcador -abn -bn Marcador -h 16 -w 8 data/marcador.png

# # Genera el asm correspondiente al resto de objetos que pueden aparecer
# img2cpc -fwp $PALETA -of asm -m 0 -o src/gObjetos -abn -bn Objeto -h 8 -w 8 data/objetos.png




# Ensambla todo
echo "Ensamblando todo..."
cd src
pasmo main.asm ../rubik.bin ../rubik.symbol
echo "Creando imagen DSK..."
cd ..
iDSK rubik.dsk -n
iDSK rubik.dsk -i rubik.bin -e 100 -c 100 -t 1

echo "¡HECHO!"