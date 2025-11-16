#!/bin/bash
# Crear varios archivos de logs
touch app.log error.log access.log nginx.log system.log old_app.log old_error.log

# Agregar contenido simulado
echo "INFO - Application started successfully" > app.log
echo "ERROR - Database connection failed" > error.log
echo "GET /index.html 200 OK" > access.log
echo "nginx: worker process started" > nginx.log
echo "System check OK" > system.log
echo "Old app log entry" > old_app.log
echo "Old error log entry" > old_error.log

# Archivos antiguos (10 días)
touch -d "10 days ago" old_app.log old_error.log

# Archivos recientes (2 días)
touch -d "2 days ago" app.log error.log access.log

# Archivos de hoy
touch nginx.log system.log

