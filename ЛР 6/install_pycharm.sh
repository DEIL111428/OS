#!/bin/bash

echo " "
echo "Автор скрипта: Иванов Ф.В."
echo "Группа: 1-2"
echo " "
echo "Начинаю процесс установки PyCharm..."

ARCHIVE_PATH=$(ls $HOME/Загрузки/pycharm-*.tar.gz 2>/dev/null | head -n 1)

if [ -n "$ARCHIVE_PATH" ] && [ -f "$ARCHIVE_PATH" ]; then
    echo "Архив успешно найден. Начинается распаковка..."

    sudo tar -xzf "$ARCHIVE_PATH" -C /opt/

    PYCHARM_DIR=$(ls -d /opt/pycharm-*/ 2>/dev/null | head -n 1)

    if [ -n "$PYCHARM_DIR" ]; then
        echo "Создание символической ссылки..."
        sudo ln -sf "${PYCHARM_DIR}bin/pycharm.sh" /usr/local/bin/pycharm

        echo "Установка успешно завершена!"
        echo "Для запуска IDE введите команду: pycharm"
    else
        echo "Ошибка: Архив распаковался, но папка не найдена."
    fi
else
    echo "Ошибка: Архив PyCharm не найден в директории ~/Загрузки."
    exit 1
fi
