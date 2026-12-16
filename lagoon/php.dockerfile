# lagoon/php.dockerfile
ARG CLI_IMAGE
FROM ${CLI_IMAGE} AS cli

FROM hipages/php-fpm_exporter:2.2.0 AS fpm-exporter

FROM uselagoon/php-8.4-fpm:latest

COPY --from=cli /app /app

# Static Go binary (CGO_ENABLED=0); sits at / in the upstream image
COPY --from=fpm-exporter /php-fpm_exporter /usr/local/bin/php-fpm_exporter
RUN chmod 755 /usr/local/bin/php-fpm_exporter

# Sourced by /lagoon/entrypoints.sh before php-fpm starts
COPY lagoon/65-fpm-exporter.sh /lagoon/entrypoints/65-fpm-exporter.sh
