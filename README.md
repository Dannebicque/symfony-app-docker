# dannebicque/symfony-app:8.5

Image Docker légère prête pour le développement d'applications Symfony basée sur Debian Bullseye slim et PHP 8.5.

## Description

Image destinée au développement local et CI légère : Apache2 configuré pour Symfony, PHP 8.5 (via les dépôts Sury), Composer, `symfony` CLI et Node.js (via `fnm`). Locales françaises configurées.

## Tags

- `dannebicque/symfony-app:8.5` — PHP 8.5 sur Debian Bullseye slim
- `dannebicque/symfony-app:latest` — pointe sur la version recommandée (optionnel)

## Caractéristiques

- Base : Debian Bullseye slim
- PHP : 8.5 avec extensions courantes (ctype, intl, zip, mbstring, gd, mysql, xml, bcmath, pdo, iconv, simplexml)
- Serveur : Apache2 (mod_rewrite activé)
- Outils inclus : Composer, `symfony` CLI, git, curl, wget, nano
- Node.js : version 20 gérée via `fnm`
- Locales : `fr_FR.UTF-8` et `en_US.UTF-8`
- Port exposé : `80`

Voir le Dockerfile pour les détails : [Dockerfile](Dockerfile)

## Usage rapide

Tirer l'image depuis Docker Hub :

```bash
docker pull dannebicque/symfony-app:8.5
```

Lancer un conteneur pour développement (monter le code source) :

```bash
docker run -d --name symfony -p 8080:80 \
  -v $(pwd):/var/www/html \
  dannebicque/symfony-app:8.5
```

Vérifier la version PHP dans l'image :

```bash
docker run --rm dannebicque/symfony-app:8.5 php -v
```

## Construction locale et push

Si vous modifiez l'image localement, reconstruisez, taggez et poussez :

```bash
docker build -t dannebicque/symfony-app:8.5 . --progress=plain
docker tag dannebicque/symfony-app:8.5 VOTRE_UTILISATEUR/symfony-app:8.5
docker push VOTRE_UTILISATEUR/symfony-app:8.5
```

Avec Docker Compose (si `image:` est défini dans `docker-compose.yml`) :

```bash
docker compose build
docker compose push
```

## Exemple `docker-compose.yml` minimal

```yaml
services:
  web:
    image: dannebicque/symfony-app:8.5
    ports:
      - "8080:80"
    volumes:
      - ./:/var/www/html
```

## Bonnes pratiques

- Montez le code via un volume en développement pour itérations rapides.
- Pour la production, préférez une architecture `php-fpm` + Nginx et désactivez `display_errors`.
- Gérez les permissions (UID/GID) pour éviter des problèmes lors du montage depuis l'hôte.
- N'incluez jamais de secrets en dur dans l'image ; utilisez des variables d'environnement ou des secrets.

## Dépannage rapide

- Logs Apache : `docker logs <container>` ou inspecter `/var/log/apache2/` dans le conteneur.
- Si PHP/Apache ne démarrent pas, vérifiez les modules activés et le fichier `php.ini` (version PHP dans chemin `/etc/php/8.5/apache2/php.ini`).

## Licence

Précisez la licence du projet (ex. MIT) dans le dépôt source si vous souhaitez la publier.
