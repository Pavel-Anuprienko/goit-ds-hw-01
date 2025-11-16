FROM python:3.10

WORKDIR /app

COPY pyproject.toml ./
RUN pip install poetry
RUN poetry install --no-root
COPY . .


ENTRYPOINT ["poetry", "run", "python", "hw1.py"]