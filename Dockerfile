FROM python:3.12-slim
RUN pip install --no-cache-dir 'markitdown[all]>=0.1.0'
EXPOSE 3001
# Use python -m to avoid PATH issues with entry point scripts
CMD ["python", "-m", "markitdown_mcp", "--http", "--host", "0.0.0.0", "--port", "3001"]
