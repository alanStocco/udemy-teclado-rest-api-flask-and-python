FROM python:3.15-rc-slim-trixie
# EXPOSE 5000 # Gunicorn will listen on port 80 
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade -r requirements.txt
## Copy all files from current directory to /app in container
COPY . . 
# CMD ["flask", "run", "--host", "0.0.0.0"] # Local
# CMD ["gunicorn", "--bind", "0.0.0.0:80", "app:create_app()"] # Production without migration
# Running database migrations in production
CMD ["/bin/bash", "docker-entrypoint.sh"] 