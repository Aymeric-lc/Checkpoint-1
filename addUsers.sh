#!/bin/bash

# Vérification de la Présence d'arguments

if [[ $# -eq 0 ]]
    then
        echo "Il manque les noms d'utilisateurs en argument - Fin du script"
        exit 1
fi


# Création d'une boucle pour récupérer les arguments dans une variable
for user_name in $@
do
    # Vérification de l'existence de l'utilisateur à créer dans le système
    if grep -q "^$user_name:" < /etc/passwd
    then
        echo "L'utilisateur $user_name existe déjà"
    else
        # Création du nouvel utilisateur
        useradd $user_name

        # Vérifier si la création est un succès
        if [[ $? -eq 0 ]]
        then
            echo "L'utilisateur $user_name a été crée"
        else
            echo "Erreur à la création de l'utilisateur $user_name"
        fi
    fi
done
exit 0