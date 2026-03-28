# 实用工具集合

本项目包含多个实用的脚本工具，涵盖网络爬虫、文件下载和网络管理等功能。

## 📁 项目结构

```
├── 爬虫.py          # Python 网页爬虫应用（带 GUI 界面）
├── 登录.py          # 模型加载脚本
├── 下载.cmd         # Windows 下载工具调用脚本
└── 网络.cmd         # Windows 网络接口管理脚本
```

## 🔧 工具说明

### 1. 爬虫.py (`爬虫.py`)

基于 Python 和 Tkinter 的图形化网页爬虫应用。

**功能特点：**
- 图形用户界面 (GUI)
- 百度搜索内容抓取
- 自动生成 Word 文档保存搜索结果

**依赖库：**
```bash
pip install requests beautifulsoup4 python-docx
```

**使用方法：**
```bash
python 爬虫.py
```

运行后在输入框中输入搜索关键词，点击"搜索并生成 Word 文档"按钮，程序会自动搜索并将结果保存到 `.docx` 文件中。

---

### 2. 登录.py (`登录.py`)

用于加载机器学习模型的脚本。

**依赖库：**
```bash
pip install modelscope
```

---

### 3. 下载.cmd (`下载.cmd`)

Windows 批处理脚本，支持调用多种下载工具。

**支持的下载工具：**
- 迅雷 (Thunder)
- IDM (Internet Download Manager)
- Aria2

**使用方法：**
```cmd
下载.cmd <下载地址> [下载工具选择] [保存路径]
```

**示例：**
```cmd
下载.cmd https://example.com/file.zip
```

运行后会弹出菜单选择下载工具，并启动相应的下载程序。

**注意事项：**
- 需要预先安装对应的下载软件
- 默认下载路径为 `%USERPROFILE%\Downloads`
- 下载完成后会播放提示音

---

### 4. 网络.cmd (`网络.cmd`)

Windows 网络接口管理脚本，可快速启用/禁用有线网络连接。

**使用方法：**
```cmd
:: 切换网络状态（根据当前状态自动切换）
网络.cmd

:: 永久启用网络
网络.cmd on

:: 永久禁用网络
网络.cmd off
```

**功能特点：**
- 自动检测有线局域网接口
- 支持三种操作模式：切换、启用、禁用
- 操作完成后显示提示信息

**注意：** 需要以管理员权限运行此脚本。

---

## ⚠️ 注意事项

1. **系统要求**
   - `.cmd` 脚本仅适用于 Windows 系统
   - Python 脚本需要安装 Python 3.x

2. **权限要求**
   - `网络.cmd` 需要管理员权限才能修改网络接口状态
   - `下载.cmd` 中配置的下载工具路径可能需要根据实际情况调整

3. **依赖安装**
   在使用 Python 脚本前，请确保安装所有必需的依赖库：
   ```bash
   pip install requests beautifulsoup4 python-docx modelscope
   ```

## 📝 许可证

本项目仅供学习和参考使用。

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！
