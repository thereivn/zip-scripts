#!/bin/bash

# Проверка количества аргументов
if [ $# -ne 1 ]; then
    echo "Использование: $0 <путь_к_папке>"
    echo "Пример: $0 /home/user/my_folders"
    exit 1
fi

# Получение пути к папке
TARGET_DIR="$1"

# Проверка, что указанный путь является директорией
if [ ! -d "$TARGET_DIR" ]; then
    echo "Ошибка: '$TARGET_DIR' не является директорией или не существует."
    exit 1
fi

# Запрос пароля для всех архивов (один пароль для всех)
read -s -p "Введите пароль для архивов: " PASSWORD
echo  # Переход на новую строку после ввода пароля

# Перебор всех подпапок в указанной директории
for folder in "$TARGET_DIR"/*/; do
    # Проверка, что это действительно директория
    if [ -d "$folder" ]; then
        # Получение имени папки (без пути)
        folder_name=$(basename "$folder")
        
        # Создание ZIP-архива с паролем
        # Название архива: <имя_папки>.zip
        zip -r -P "$PASSWORD" "$TARGET_DIR/$folder_name.zip" "$folder"
        
        # Сообщение об успехе
        echo "Архивирована папка '$folder_name' в '$TARGET_DIR/$folder_name.zip'"
    fi
done

echo "Архивирование завершено."
