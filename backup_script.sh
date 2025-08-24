#!/bin/bash

# --- НАСТРОЙКИ ---
# Папка, которую нужно забэкапить. ИСПОЛЬЗУЕМ $HOME
SOURCE_DIR="$HOME/my_important_data" 
# Папка, куда будут складываться бэкапы. ИСПОЛЬЗУЕМ $HOME
BACKUP_DIR="$HOME/backups"

# --- ЛОГИКА ---
# Создаем папку для бэкапов, если она не существует
mkdir -p "$BACKUP_DIR"

# Формируем имя файла для архива с текущей датой
FILENAME="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"

echo "Creating backup of $SOURCE_DIR..."

# Главная команда: архивируем папку
tar -czvf "$BACKUP_DIR/$FILENAME" "$SOURCE_DIR"

echo "Backup created successfully: $BACKUP_DIR/$FILENAME"
