#!/bin/bash
# script2.sh : script1 + une question avec condition (if / else).
# ${alternance,,} met la réponse en minuscules : "Oui", "OUI" et "oui" sont acceptés.

read -p "Quel est votre prénom ? " prenom
read -p "Quel est votre nom ? " nom
read -p "Quelle est votre formation ? " formation

echo ""
echo "Bonjour $prenom $nom, vous êtes en formation $formation."

read -p "Avez-vous trouvé une alternance ? (oui/non) " alternance

if [ "${alternance,,}" = "oui" ]; then
    echo "J'ai mon alternance"
else
    echo "Je dois encore chercher."
fi
