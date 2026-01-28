@echo off
REM Qwen3-TTS CLI Wrapper for Windows
REM 可从任何目录运行

setlocal

REM 获取脚本所在目录
set "SCRIPT_DIR=%~dp0"

REM 设置 HuggingFace 镜像
if not defined HF_ENDPOINT (
    set "HF_ENDPOINT=https://hf-mirror.com"
)

REM 使用 Python 3.13（已安装，兼容 onnxruntime）
set "PYTHON_EXE=C:\Python313\python.exe"

REM 执行 Python CLI
"%PYTHON_EXE%" "%SCRIPT_DIR%tts_cli.py" %*

endlocal
