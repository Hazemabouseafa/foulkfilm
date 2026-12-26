FROM wordpress:php8.3-apache
COPY foulk-film/ /opt/foulk-film/
COPY --chmod=755 deploy/start.sh /usr/local/bin/foulk-start
RUN php -r 'exit(class_exists("ZipArchive") ? 0 : 1);' \
 && printf '%s\n' '<Directory /var/www/html>' 'FallbackResource /index.php' '</Directory>' > /etc/apache2/conf-available/foulk.conf \
 && a2enconf foulk
ENTRYPOINT ["foulk-start"]
CMD ["apache2-foreground"]

