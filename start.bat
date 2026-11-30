@echo off
setlocal
pushd "%~dp0"
if errorlevel 1 exit /b 1

if not exist ".venv\Scripts\python.exe" (
    echo Project Python environment not found. Run uv sync --locked first.
    popd
    pause
    exit /b 1
)

set "PYTHONPATH=%CD%\src"
set "UEBA_LLM=gemma4"
set "UEBA_RAG=hybrid"

".venv\Scripts\python.exe" -m streamlit run "src\ueba\app.py" %*
set "UEBA_EXIT_CODE=%ERRORLEVEL%"
popd
exit /b %UEBA_EXIT_CODE%
