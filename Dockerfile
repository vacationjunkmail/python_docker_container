FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
#ENV PYTHONUNBUFFERED=1
# Using this and starting the script might work. Need to figure out how to use topci with this setup
#CMD ["python", "consumer.py"]
# To keep container up after starting the container
CMD ["tail", "-f", "/dev/null"]
