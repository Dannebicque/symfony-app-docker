#!/bin/bash
# Initialisation Container symfony 2024
# Usage : docker exec  -ti symfony-web /root/init.sh
chmod -R 775 /var/www
cp /root/index.php /var/www/html
cp /root/000-default.conf /etc/apache2/sites-enabled
cp /root/001-symfony.conf /etc/apache2/sites-enabled

service apache2 reload
exit

