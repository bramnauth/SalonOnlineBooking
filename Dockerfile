# Use official PHP image with Apache
FROM php:8.2-apache

# Enable mod_rewrite (not required but useful)
RUN a2enmod rewrite

# Copy project files to server directory
COPY . /var/www/html/

# Create a writable users.json location (Render’s disk is read-only except /var)
RUN touch /var/users.json && chmod 666 /var/users.json

# Expose port 80 for web traffic
EXPOSE 80
