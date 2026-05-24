FROM python:3.11-slim


LABEL maintainer="Fernando"
LABEL version="1.0.0"
LABEL description="NoticeBoard Flask Application"

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .
RUN useradd -m appuser && chown -R appuser:appuser /app
USER appuser
EXPOSE 5000

CMD ["python", "run.py"]