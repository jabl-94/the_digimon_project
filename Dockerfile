FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7

WORKDIR /workspace

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

RUN groupadd --system digifarm \
    && useradd --system --gid digifarm --create-home digifarm \
    && mkdir -p /workspace/data \
    && chown digifarm:digifarm /workspace/data

COPY --chown=digifarm:digifarm src ./src

USER digifarm

EXPOSE 8000

CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000", "--no-server-header"]