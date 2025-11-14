# 1. Go to the project folder
```
cd <project-folder>
```
# 2. Build and start Docker containers
```
docker compose up -d --build
```
# 3. Enter the PHP container
```
docker exec -it php83 bash
```
# 4. Install Laravel dependencies
```
cd /var/www
composer install
```
# 5. Create .env file (if not present)
```
cp .env.example .nve
```
# 6. Generate Laravel application key
```
php artisan key:generate
```
# 7. Run migrations (if needed)
```
php artisan migrate
```

# 8. Run migrations (if needed)
Open in your browser:
http://localhost:8000

To use laravel.test, add to your /etc/hosts:
```
127.0.0.1 laravel.test
```

# 9. Notes
To enter the PHP container later:
docker exec -it php83 bash

To restart containers:

```
docker compose restart
```


To fix permissions for storage and bootstrap/cache:
```
chmod -R 775 src/storage src/bootstrap/cache
```