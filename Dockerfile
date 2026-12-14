FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
ENV PORT=20000
EXPOSE 20000
# Data files (users.json, coupons.json, ...) live in /app: mount a volume there to keep them
CMD ["python", "app.py"]
