# صورة رسمية فيها Chromium وكل مكتبات النظام المطلوبة (نسخة playwright لازم تطابق requirements.txt)
FROM mcr.microsoft.com/playwright/python:v1.49.0-noble

WORKDIR /app
ENV PYTHONUNBUFFERED=1 \
    PYTHONIOENCODING=utf-8

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Railway بيحقن PORT تلقائيًا، و server.py بيقراه
CMD ["python3", "server.py"]
