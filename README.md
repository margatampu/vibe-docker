# Laravel Docker Project

A complete Docker setup for Laravel development with PHP 8.2, MySQL 8.0, and Nginx.

## 🚀 Quick Start

### Prerequisites
- Docker Desktop (or Docker Engine + Docker Compose)
- Git

### Installation

1. **Run the setup script:**
   ```bash
   chmod +x setup.sh
   ./setup.sh
   ```

   This will:
   - Install the latest Laravel framework
   - Build Docker containers
   - Configure the environment
   - Run database migrations

2. **Access your application:**
   - Laravel app: http://localhost:8080
   - **Note:** Uses local MySQL (not Docker MySQL)

## 📁 Project Structure

```
.
├── docker-compose.yml    # Docker services configuration
├── Dockerfile            # PHP-FPM container configuration
├── nginx/
│   └── default.conf      # Nginx server configuration
├── src/                  # Laravel application (created by setup)
├── setup.sh              # Setup script
└── README.md             # This file
```

## 🐳 Docker Services

- **nginx**: Web server (port 8080)
- **php**: PHP-FPM 8.4 with Laravel dependencies
- **mysql**: MySQL 8.0 database (optional, not used by default - uses local MySQL instead)
- **composer**: Composer service for dependency management

## 🔧 Common Commands

### Start containers
```bash
docker-compose up -d
```

### Stop containers
```bash
docker-compose down
```

### View logs
```bash
docker-compose logs -f
```

### Access PHP container
```bash
docker-compose exec php bash
```

### Run Artisan commands
```bash
docker-compose exec php php artisan [command]
```

### Run Composer commands
```bash
docker-compose exec php composer [command]
```

### Run migrations
```bash
docker-compose exec php php artisan migrate
```

### Clear cache
```bash
docker-compose exec php php artisan cache:clear
docker-compose exec php php artisan config:clear
docker-compose exec php php artisan view:clear
```

## 🔐 Database Configuration

This project is configured to use **local MySQL** (not the Docker MySQL container).

Database credentials:
- **Host**: host.docker.internal (for Docker containers to access host MySQL)
- **Database**: neo_docker
- **Username**: root
- **Password**: password

**Important:** Make sure your local MySQL server is running before starting the Docker containers.

To change these settings, edit `src/.env` or run `./update-env.sh`.

## 📝 Environment Variables

The Laravel `.env` file is located in the `src/` directory. The setup script automatically configures it for Docker.

## 🛠️ Development

### Adding PHP Extensions

Edit the `Dockerfile` and add the extension to the `docker-php-ext-install` command, then rebuild:

```bash
docker-compose build php
docker-compose up -d
```

### Changing PHP Version

Edit the `FROM` line in `Dockerfile`:
```dockerfile
FROM php:8.1-fpm  # or 8.0, 8.2, etc.
```

Then rebuild:
```bash
docker-compose build php
docker-compose up -d
```

## 🐛 Troubleshooting

### Permission Issues
```bash
docker-compose exec php chmod -R 775 storage bootstrap/cache
docker-compose exec php chown -R www-data:www-data storage bootstrap/cache
```

### Database Connection Issues
- **Ensure your local MySQL server is running** (not the Docker MySQL container)
- Check database credentials in `src/.env`
- Verify MySQL is accessible: `mysql -u root -ppassword -e "SHOW DATABASES;"`
- If using Docker MySQL instead, update `src/.env` to use `DB_HOST=mysql`

### Port Already in Use
If port 8080 or 3306 is already in use, edit `docker-compose.yml` to use different ports.

## 📚 Additional Resources

- [Laravel Documentation](https://laravel.com/docs)
- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)

## 📄 License

This project is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
