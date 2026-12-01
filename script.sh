#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Erreur : Veuillez entrer votre nom en argument après le nom du script."
    exit 1
fi

calculer_moyenne() {
    local somme=0
    for i in "$@"
    do
        somme=$((somme + i))
    done
    local moy=$((somme / $#))
    echo $moy
}

afficher_mention() {
    if [ $1 -ge 16 ]; then
        echo "Très Bien"
    elif [ $1 -ge 12 ]; then
        echo "Assez Bien"
    elif [ $1 -ge 10 ]; then
        echo "Passable"
    else
        echo "Ajourné"
    fi
}

echo "Bonjour $1 !"
read -p "Entrez vos notes sur la même ligne séparées par un espace : " -a notes

while true
do
    echo "--- MENU ---"
    echo "1. Afficher toutes les notes et leur nombre"
    echo "2. Calculer la moyenne et la mention"
    echo "3. Quitter"
    read -p "Choisissez votre option : " choix

    case $choix in
        1)
            echo "Les notes sont : ${notes[@]}"
            echo "Leur nombre est : ${#notes[@]}"
            ;;
        2)
            m=$(calculer_moyenne "${notes[@]}")
            echo "La moyenne est : $m"
            afficher_mention $m
            ;;
        3)
            echo "Au revoir $1 !"
            break
            ;;
        *)
            echo "Choix invalide !"
            ;;
    esac
done
