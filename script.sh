#!/bin/bash
sleep 10  # Wait for DB
mysql -h $DATABASE_HOST -u $DATABASE_USER -p$DATABASE_PASSWORD $DATABASE_NAME < /var/www/html/schema.sql
exec apache2-foreground


