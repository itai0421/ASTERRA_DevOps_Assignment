FROM osgeo/gdal:alpine-small-latest

WORKDIR /app

# Install Python + pip
RUN apk add --no-cache python3 py3-pip

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY service.py .

EXPOSE 5000

CMD ["python3", "service.py"]

