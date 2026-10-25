# Базовый образ
FROM python:3.11-slim

# Установка рабочей директории в контейнере
WORKDIR .

# Копирование зависимостей и их установка
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копирование исходного кода
COPY index.py . 
COPY codes/ ./codes/ 
COPY imports/ ./imports/ 
COPY static/ ./static/ 
COPY views/ ./views/ 
COPY xml/ ./xml/


# Открытие порта внутри контейнера
EXPOSE 8080

# Запуск приложения с помощью Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "index:app"]
