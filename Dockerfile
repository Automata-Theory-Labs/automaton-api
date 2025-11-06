FROM ubuntu

WORKDIR /code
ENV FLASK_APP=server.py
ENV FLASK_RUN_HOST=0.0.0.0

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 python3-venv python3-pip graphviz \
 && rm -rf /var/lib/apt/lists/*

COPY requirements.txt requirements.txt

# Create venv and install deps there
RUN python3 -m venv venv && \
    . venv/bin/activate && \
    pip install -r requirements.txt

EXPOSE 5000
COPY . .

CMD ["venv/bin/flask", "run"]
