FROM debian:bullseye-slim
RUN apt update \
    && apt install -yq --no-install-recommends \
    locales apt-transport-https lsb-release ca-certificates wget unzip curl gnupg2 apache2 nano git sudo whois openssh-client

#Depot Sury Pour librairies PHP8.5
RUN curl -sSLo /usr/share/keyrings/deb.sury.org-php.gpg https://packages.sury.org/php/apt.gpg \
&& echo "deb [signed-by=/usr/share/keyrings/deb.sury.org-php.gpg] https://packages.sury.org/php/ $(lsb_release -sc) main" > /etc/apt/sources.list.d/php.list \
&& apt-get update \
&& apt install -yq php8.5 php8.5-ctype php8.5-mysqli php8.5-intl php8.5-zip php8.5-mbstring php8.5-gd php8.5-mysql \
&& apt install -yq php8.5-xml php8.5-bcmath php8.5-pdo php8.5-iconv php8.5-simplexml

#NodeJS 20 avec fnm (Fast Node Manager)
RUN curl -fsSL https://fnm.vercel.app/install | bash \
    && . /root/.bashrc \
    && fnm use --install-if-missing 20

# Set Locales en FR
RUN echo "en_US.UTF-8 UTF-8" > /etc/locale.gen  \
    &&  echo "fr_FR.UTF-8 UTF-8" >> /etc/locale.gen \
    &&  locale-gen

# Installation de Composer
RUN curl -sS https://getcomposer.org/installer | php -- \
    &&  mv composer.phar /usr/local/bin/composer

# Installation de symfony-cli
RUN curl -sS https://get.symfony.com/cli/installer | bash \
    &&  mv /root/.symfony5/bin/symfony /usr/local/bin


# Intialisation de Git
RUN git config --global user.email "github@mmi-troyes.fr" \
&& git config --global user.name "Github MMI3" 


#Configuration Apache pour Symfony
RUN rm /var/www/html/index.html
COPY app/000-default.conf /root
COPY app/001-symfony.conf /root
COPY app/index.php /root

COPY app/init.sh /root
RUN chmod 750 /root/init.sh

RUN sed -i 's/display_errors = Off/display_errors = On/g' /etc/php/8.5/apache2/php.ini \
&& a2enmod php8.5 \
&& a2enmod rewrite \
&& service apache2 restart

#Utilisateur mmi pour régler les problémes de droits d'accès avec Windows
RUN useradd -m -U mmi --create-home --groups root,sudo -s /bin/bash -p $(mkpasswd 123456)

EXPOSE 80
WORKDIR /var/www/html
ENTRYPOINT ["apachectl"]
CMD ["-D","FOREGROUND"]

 
