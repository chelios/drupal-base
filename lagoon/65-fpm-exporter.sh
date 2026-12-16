#!/bin/sh
# Sourced, so never call exit here. Defaults scrape 127.0.0.1:9000/status and serve :9253/metrics.
/usr/local/bin/php-fpm_exporter server &
