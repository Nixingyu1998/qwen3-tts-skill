# Qwen3-TTS Skill for Claude

本地 GPU 加速语音克隆工具，基于 [Qwen3-TTS](https://github.com/Qwen/Qwen3-TTS) 模型。

## ✨ 特性

- ✅ **零样本语音克隆** - 只需一段参考音频即可克隆任意声音
- ✅ **批量生成** - 模型只加载一次，高效处理多条文本
- ✅ **GPU 加速** - 使用 CUDA 加速，生成速度快
- ✅ **内置音色** - 提供多种预置音色，开箱即用
- ✅ **自定义音色** - 轻松添加自己的声音
- ✅ **Windows/Linux** - 完全适配 Windows 和 Linux 环境

## 📦 安装

### 快速开始

```bash
# 1. 克隆或下载项目
cd qwen3-tts

# 2. 安装依赖
python install.py

# 3. 生成语音
./qwen-tts --voice "寒冰射手" --text "你好" --out output.wav
```

### Windows

```powershell
cd qwen3-tts
qwen-tts.bat --voice "寒冰射手" --text "你好" --out output.wav
```

## 🚀 使用示例

### 单条合成

```bash
qwen-tts --voice "寒冰射手" --text "今天天气不错" --out weather.wav
```

### 批量生成

```bash
# 方式 1: 命令行多个文本
qwen-tts --voice "寒冰射手" --texts "第一句" "第二句" "第三句" --out-dir outputs

# 方式 2: 从文件读取
qwen-tts --voice "寒冰射手" --batch-file texts.txt --out-dir outputs
```

### 自定义声音克隆

```bash
qwen-tts --ref-audio /path/to/my_voice.wav --text "这是我的声音" --out output.wav
```

## 📁 项目结构

```
qwen3-tts/
├── install.py              # 依赖安装脚本
├── qwen-tts               # Linux Bash 启动脚本
├── qwen-tts.bat           # Windows 批处理启动脚本
├── qwen3_tts_client.py    # Python API 客户端
├── tts_cli.py             # CLI 主程序
├── README.md              # 本文档
├── SKILL.md               # Claude Skill 配置
├── LICENSE                # MIT 许可证
├── .gitignore            # Git 忽略文件
└── assets/               # 资源目录
    └── voices/           # 音色目录
        ├── 寒冰射手.mp3 + .txt
        ├── 布里茨.mp3 + .txt
        ├── 赵信.mp3 + .txt
        └── 测试.wav + .txt
```

## 🔧 环境要求

- **GPU**: NVIDIA GPU（4GB+ 显存）
- **CUDA**: 11.6+
- **Python**: 3.10 - 3.13（不支持 3.14）
- **系统**: Windows / Linux

## 📖 参数说明

| 参数 | 说明 |
|------|------|
| `--voice` | 内置音色名称 |
| `--ref-audio` | 自定义参考音频路径 |
| `--text` | 要合成的文本（单条）|
| `--texts` | 多个文本（批量）|
| `--batch-file` | 批量文本文件（每行一句）|
| `--out` | 输出文件路径 |
| `--out-dir` | 输出目录（批量）|
| `--list-voices` | 列出所有内置音色 |
| `--language` | 语言（Chinese/English）|

## 🎤 内置音色

| 名称 | 说明 |
|------|------|
| 寒冰射手 | 游戏角色配音风格 |
| 布里茨 | 机器人风格配音 |
| 赵信 | 游戏角色配音风格 |
| 测试 | 测试音色 |

## 💡 添加自定义音色

将参考音频和对应文本放入 `assets/voices/`：

```
assets/voices/
├── 你的音色.wav   # 参考音频（5-10秒为佳）
└── 你的音色.txt   # 对应的文字内容
```

## ⚠️ 注意事项

- 首次运行会自动下载模型（~2.34 GB）
- 需要有效的 NVIDIA 驱动和 CUDA
- MP3 格式需要安装 ffmpeg（推荐使用 WAV）
- 模型缓存到 `~/.cache/huggingface`

## 🔗 相关链接

- [Qwen3-TTS 原项目](https://github.com/Qwen/Qwen3-TTS)
- [模型地址](https://huggingface.co/Qwen/Qwen3-TTS-12Hz-0.6B-Base)
- [HuggingFace 镜像](https://hf-mirror.com)

## 📄 License

MIT License - 详见 [LICENSE](LICENSE) 文件

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 🙏 致谢

- [Qwen Team](https://github.com/Qwen)
- 所有贡献者

---

**让 AI 配音变得简单！** 🎙
