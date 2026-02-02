FROM php:8.4-fpm

# Set working directory
WORKDIR /var/www/html

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    zip \
    unzip \
    libzip-dev \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd zip \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Create system user to run Composer and Artisan commands
RUN useradd -G www-data,root -u 1000 -d /home/vibe vibe \
    && mkdir -p /home/vibe/.composer \
    && chown -R vibe:vibe /home/vibe \
    && chown -R vibe:www-data /var/www/html

# Set permissions
RUN chmod -R 755 /var/www/html

# Switch to user
USER vibe

# Expose port 9000 and start php-fpm server
EXPOSE 9000
CMD ["php-fpm"]
