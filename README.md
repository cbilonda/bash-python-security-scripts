# Scripts Bash et Python : analyse de logs de connexion

Travaux de scripting réalisés pendant ma formation Bachelor Administrateur Systèmes et Réseaux, spécialisation Cybersécurité, à EFREI. Le même contrôle de sécurité est écrit en Bash et en Python, puis réutilisé dans un projet Ansible (voir [ansible-ssh-hardening](https://github.com/cbilonda/ansible-ssh-hardening)).

## Contenu

| Fichier | Rôle |
|---|---|
| `scripts/script1.sh` | Pose 3 questions (prénom, nom, formation) avec `read` et affiche un message |
| `scripts/script2.sh` | Ajoute une question avec condition `if / else`, insensible à la casse |
| `scripts/security_check.sh` | Analyse un fichier de logs et alerte si le nombre d'échecs atteint le seuil (Bash) |
| `scripts/security_check.py` | Même contrôle en Python, avec lecture possible depuis un pipe |
| `exemples/login.log` | Fichier de logs de test (4 échecs) |

## security_check : fonctionnement

Le script lit un fichier de logs où chaque ligne est `SUCCESS utilisateur` ou `FAILED utilisateur`, compte les échecs et compare au seuil (3 par défaut). Il écrit un rapport `rapport.txt` et déclenche une alerte si le seuil est atteint.

### Codes retour

| Code | Signification |
|---|---|
| 0 | Aucune alerte |
| 1 | Paramètre manquant (pas de fichier de logs) |
| 2 | Fichier de logs introuvable |
| 3 | Alerte : seuil d'échecs atteint ou dépassé |

### Utilisation

```bash
chmod +x scripts/*.sh

./scripts/security_check.sh exemples/login.log
python3 scripts/security_check.py exemples/login.log

# Python : lecture depuis un pipe
cat exemples/login.log | python3 scripts/security_check.py -
```

Résultat avec le fichier d'exemple :

```
ALERTE : 4 échecs de connexion (seuil : 3)
```

Le code retour est alors `3` (vérifiable avec `echo $?`).

## Notions mises en pratique

| Notion | Bash | Python |
|---|---|---|
| Variables et constantes | `SEUIL=3` | `SEUIL = 3` |
| Paramètres du script | `$1`, `$#` | `sys.argv` |
| Conditions et boucles | `if`, `while read` | `if`, `for` |
| Fonctions | `compter_echecs()` | `def compter_echecs()` |
| Codes retour | `exit 3` | `sys.exit(3)` |
| Flux stdin / stdout / stderr | `>&2`, `tee`, `<` | `sys.stdin`, `print(file=sys.stderr)` |
| Redirection et rapport | `>`, `>>` | `open(..., "w")` |
| Pipe | `grep -c` | `cat fichier \| python3 script -` |

## Ce que j'ai appris

- Écrire un script robuste : vérifier les paramètres, gérer les erreurs, renvoyer des codes retour exploitables
- Séparer sortie normale (stdout) et erreurs (stderr)
- Déboguer avec `bash -x` (par exemple une comparaison qui échoue à cause d'une majuscule, réglée avec `${variable,,}`)
- Écrire la même logique dans deux langages et comparer leurs approches
- Intégrer ces scripts dans une automatisation Ansible
