#!/bin/bash

ALPHA="--override=colors-dark.alpha=0.5"

# Terminal vazio
foot --title="Terminal Vazio R " $ALPHA &

sleep 0.2

# Unimatrix
foot --title="Matrix R" $ALPHA -e unimatrix -a -b -c white -s 90 -l knnssss &

sleep 0.2

# Pipes
foot --title="Pipes" $ALPHA -e pipes.sh -t 3 -s 10 -r 0 -C &

sleep 0.2

# Relogio
foot --title="Clock R" $ALPHA -e tty-clock -c -C 7 &
