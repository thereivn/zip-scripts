#!/bin/bash

# Функция для удаления архивов в указанной папке
delete_archives() {
    local dir="$1"
    
    # Проверяем, существует ли папка
    if [ ! -d "$dir" ]; then
        echo "Ошибка: Папка '$dir' не существует."
        exit 1
    fi
    
    echo "Удаление архивов в папке: $dir"
    
    # Находим и удаляем файлы с расширениями архивов
    find "$dir" -type f \( \
        -name "*.zip" -o \
        -name "*.tar" -o \
        -name "*.tar.gz" -o \
        -name "*.tgz" -o \
        -name "*.tar.bz2" -o \
        -name "*.tbz2" -o \
        -name "*.tar.xz" -o \
        -name "*.txz" -o \
        -name "*.7z" -o \
        -name "*.rar" -o \
        -name "*.arj" -o \
        -name "*.lzh" -o \
        -name "*.cab" -o \
        -name "*.deb" -o \
        -name "*.rpm" -o \
        -name "*.iso" -o \
        -name "*.dmg" -o \
        -name "*.bz2" -o \
        -name "*.gz" -o \
        -name "*.xz" \
    \) -exec rm -v {} \;
    
    echo "Удаление завершено."
}

# Основная логика
if [ $# -eq 0 ]; then
    # Если аргумент не указан, используем текущую директорию
    target_dir="."
else
    # Используем указанную папку
    target_dir="$1"
fi

delete_archives "$target_dir"