#!/bin/bash

# Carpeta de logs de prueba (la carpeta actual)
LOG_DIR="$(pwd)"
# Carpeta de backup dentro de tu directorio
BACKUP_DIR="$LOG_DIR/backup/logs"
# Archivo de log del script
SCRIPT_LOG="$LOG_DIR/cleanup_logs.log"

# Crear carpeta de backup si no existe
mkdir -p "$BACKUP_DIR"

# Buscar archivos mayores a 7 días
OLD_FILES=$(find "$LOG_DIR" -maxdepth 1 -type f -name "*.log" -mtime +7)

if [ -z "$OLD_FILES" ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') - No hay archivos antiguos para comprimir." >> "$SCRIPT_LOG"
    exit 0
fi

for FILE in $OLD_FILES; do
    BASENAME=$(basename "$FILE")
    TIMESTAMP=$(date '+%Y%m%d%H%M%S')
    TAR_FILE="$BACKUP_DIR/${BASENAME%.log}_$TIMESTAMP.tar.gz"

    # Comprimir
    tar -czf "$TAR_FILE" -C "$LOG_DIR" "$BASENAME"
    
    if [ $? -eq 0 ]; then
        # Comprimir exitoso, eliminar original
        rm "$FILE"
        echo "$(date '+%Y-%m-%d %H:%M:%S') - $BASENAME comprimido y movido a $TAR_FILE" >> "$SCRIPT_LOG"
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') - ERROR al comprimir $BASENAME" >> "$SCRIPT_LOG"
    fi
done

