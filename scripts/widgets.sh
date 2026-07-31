#!/bin/bash

ALPHA="--override=colors-dark.alpha=0.5"

# Terminal vazio
foot --title="Terminal Vazio" $ALPHA &

sleep 0.2

# Unimatrix
foot --title="Matrix" $ALPHA -e unimatrix -a -b -c white -s 90 -l knnssss &

sleep 0.2

# Relógio
foot --title="Clock" $ALPHA -e tty-clock -c -C 7 &

sleep 0.2

# Visualizador de áudio
foot --title="Cava" $ALPHA -e cava &
