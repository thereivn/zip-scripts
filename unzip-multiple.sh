#!/bin/bash

# Проверяем, что переданы параметры
if [ "$#" -ne 3 ]; then
    echo "Использование: $0 <папка_с_архивами> <целевая_папка> <пароль>"
    exit 1
fi

# Получаем параметры
SOURCE_DIR="$1"  # Папка, где находятся ZIP-архивы
TARGET_DIR="$2"  # Папка, куда извлекаем файлы
PASSWORD="$3"    # Пароль для архивов

# Проверяем, существует ли папка с архивами
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Ошибка: Папка '$SOURCE_DIR' не существует!"
    exit 1
fi

# Создаем целевую папку, если она не существует
mkdir -p "$TARGET_DIR"

# Проходим по всем ZIP-архивам в указанной папке
for file in "$SOURCE_DIR"/*.zip; do
    if [ -f "$file" ]; then
        echo "Распаковываем архив: $file"
        unzip -P "$PASSWORD" "$file" -d "$TARGET_DIR" || echo "Ошибка при распаковке: $file"
    else
        echo "Нет ZIP-архивов в папке: $SOURCE_DIR"
    fi
done

echo "Все архивы успешно распакованы в папку: $TARGET_DIR"
