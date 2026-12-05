#!/bin/bash
# script1.sh : pose trois questions et affiche un message de bienvenue.

read -p "Quel est votre prénom ? " prenom
read -p "Quel est votre nom ? " nom
read -p "Quelle est votre formation ? " formation

echo ""
echo "Bonjour $prenom $nom, vous êtes en formation $formation."
