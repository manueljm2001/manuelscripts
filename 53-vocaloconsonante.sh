#!/bin/bash
# Script 53: Identificar si una única letra es vocal o consonante con case

echo -n "Introduce una única letra: "
read letra

case "$letra" in
    [aeiouAEIOU])
        echo "La letra '$letra' es una VOCAL."
        ;;
    [b-df-hj-np-tv-zB-DF-HJ-NP-TV-Z])
        echo "La letra '$letra' es una CONSONANTE."
        ;;
    *)
        echo "Error: Debes introducir exactamente una única letra del alfabeto." >&2
        exit 1
        ;;
esac
