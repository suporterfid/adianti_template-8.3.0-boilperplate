FROM php:8.4-apache

RUN apt-get update && apt-get install -y \
    libicu-dev \
    && docker-php-ext-configure intl \
    && docker-php-ext-install intl

# Update packages and install required dependencies
RUN apt-get update && apt-get install -y \
    wget \
    g++ \
    curl \
    git \
    gnupg2 \
    libpng-dev \
    libzip-dev \
    unzip \
    libpq-dev \
    cron

# Enable PHP extensions required for Adianti Framework
RUN docker-php-ext-install \
    gd \
    mysqli \
    pdo_mysql \
    pdo_pgsql \
    zip \
    intl \
    calendar

# Install Composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Alias to run Composer without extra configurations
RUN alias composer="php -n /usr/local/bin/composer"

# Enable Apache mod_rewrite (required for Adianti Framework)
RUN a2enmod rewrite

# Set working directory
WORKDIR /var/www/html

# Cron job to run Adianti scheduler every 5 minutes
RUN echo "*/5 * * * * root cd /var/www/html && php cmd.php \"class=SystemScheduleService&method=run\" >> /var/log/adianti-schedule.log 2>&1" > /etc/cron.d/adianti-schedule \
    && chmod 0644 /etc/cron.d/adianti-schedule

# Start cron and Apache when container starts
CMD ["bash", "-c", "service cron start && apache2-foreground"]

# Expose default Apache port
EXPOSE 80
