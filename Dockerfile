FROM python:3.13-alpine
WORKDIR /app
COPY app.py ./
COPY public ./public
USER nobody
CMD ["python","app.py"]
