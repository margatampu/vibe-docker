#!/bin/bash

echo "🔧 Updating Laravel .env file with local MySQL settings..."

if [ ! -f "src/.env" ]; then
    echo "❌ src/.env file not found!"
    exit 1
fi

# Backup the .env file
cp src/.env src/.env.backup

# Update database configuration
sed -i.bak 's/DB_HOST=.*/DB_HOST=host.docker.internal/' src/.env
sed -i.bak 's/DB_DATABASE=.*/DB_DATABASE=neo_docker/' src/.env
sed -i.bak 's/DB_USERNAME=.*/DB_USERNAME=root/' src/.env
sed -i.bak 's/DB_PASSWORD=.*/DB_PASSWORD=password/' src/.env

# Remove backup file created by sed
rm -f src/.env.bak

echo "✅ Updated .env file with local MySQL configuration:"
echo "   DB_HOST=host.docker.internal"
echo "   DB_DATABASE=neo_docker"
echo "   DB_USERNAME=root"
echo "   DB_PASSWORD=password"
echo ""
echo "📝 Backup saved to src/.env.backup"
