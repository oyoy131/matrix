# Matrix 视频矩阵分发系统 - Windows 配置指南

## 系统要求

- **操作系统**: Windows 10+ 或 Windows Server 2016+
- **Python版本**: Python 3.8 或更高版本（推荐 Python 3.12+）
- **数据库**: MySQL 5.7+ 
- **缓存**: Redis 3.0+

## 一、环境准备

### 1. 安装 Python
1. 从 [Python官网](https://www.python.org/downloads/) 下载并安装 Python 3.8+
2. 安装时确保勾选 "Add Python to PATH"
3. 验证安装：打开命令提示符，输入 `python --version`

### 2. 安装 MySQL
1. 从 [MySQL官网](https://dev.mysql.com/downloads/mysql/) 下载 MySQL Community Server
2. 安装并设置 root 密码
3. 启动 MySQL 服务
4. 创建数据库：
   ```sql
   CREATE DATABASE matrix CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
   ```

### 3. 安装 Redis
**方案一：使用 Windows Subsystem for Linux (WSL)**
```bash
# 在WSL中安装Redis
sudo apt update
sudo apt install redis-server
sudo service redis-server start
```

**方案二：使用 Docker Desktop**
```bash
# 安装Docker Desktop后运行
docker run -d --name redis -p 6379:6379 redis:latest
```

**方案三：使用 Memurai（Redis Windows版本）**
1. 从 [Memurai官网](https://www.memurai.com/) 下载安装
2. 启动服务

## 二、项目配置

### 1. 下载项目代码
```bash
git clone <项目地址>
cd matrix
```

### 2. 安装Python依赖
```bash
# 使用国内镜像源加速安装
pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple

# 安装playwright浏览器
playwright install chromium
```

### 3. 配置 conf.py 文件
编辑 `conf.py` 文件，修改以下配置：

```python
from pathlib import Path

BASE_DIR = Path(__file__).parent.resolve()
# Windows路径配置 - 修改为你的实际项目路径
BASE_PATH = "C:\\Users\\YourUsername\\matrix\\"  # 注意使用双反斜杠

# 小红书API服务地址
XHS_SERVER = "http://127.0.0.1:5005"

# Redis配置
REDIS_CONF = {
    "host": "127.0.0.1",
    "port": 6379,
    "select_db": 0,
    "password": ""  # 如果Redis设置了密码，填写密码
}

# MySQL配置
MYSQL_CONF = {
    "host": "localhost",
    "port": 3306,
    "database": "matrix",
    "username": "root",
    "password": "your_mysql_password",  # 修改为你的MySQL密码
    "auto_commit": True
}
```

### 4. 导入数据库结构
```bash
# 使用MySQL命令行或图形化工具导入
mysql -u root -p matrix < database/matrix.sql
```

### 5. 创建必要的目录结构
在项目根目录下创建以下目录：
```
matrix/
├── douyin_uploader/account/     # 抖音登录信息存储
├── tencent_uploader/account/    # 视频号登录信息存储  
├── xhs_uploader/account/        # 小红书登录信息存储
├── ks_uploader/account/         # 快手登录信息存储
├── video/                       # 视频文件存储
└── image/                       # 图片文件存储
```

PowerShell命令：
```powershell
New-Item -ItemType Directory -Force -Path "douyin_uploader\account"
New-Item -ItemType Directory -Force -Path "tencent_uploader\account"
New-Item -ItemType Directory -Force -Path "xhs_uploader\account"
New-Item -ItemType Directory -Force -Path "ks_uploader\account"
New-Item -ItemType Directory -Force -Path "video"
New-Item -ItemType Directory -Force -Path "image"
```

## 三、启动小红书API服务

小红书上传需要额外的API服务来生成签名：

```bash
cd xhs-api
python app2024.py
```

服务将在 `http://127.0.0.1:5005` 启动

## 四、使用方法

### 1. 用户登录
```bash
# 抖音登录
python user_queue_login.py 1

# 视频号登录  
python user_queue_login.py 2

# 小红书登录
python user_queue_login.py 3

# 快手登录
python user_queue_login.py 4
```

### 2. 视频上传
```bash
# 启动视频上传队列处理
python publish_video_queue.py
```

## 五、Windows特殊配置

### 1. 防火墙设置
- 确保 MySQL (3306端口) 和 Redis (6379端口) 端口未被防火墙阻止
- 如果使用小红书功能，确保 5005 端口可访问

### 2. 路径处理注意事项
- Windows使用反斜杠 `\` 作为路径分隔符
- 在Python字符串中需要使用双反斜杠 `\\` 或原始字符串 `r"C:\path"`
- `BASE_PATH` 配置必须以双反斜杠结尾

### 3. 字符编码
确保系统支持UTF-8编码，在命令提示符中运行：
```cmd
chcp 65001
```

### 4. 权限设置
- 确保Python进程有读写项目目录的权限
- 如果遇到权限问题，尝试以管理员身份运行

## 六、调试模式

开发调试时可以修改代码中的 `headless=False`，这样可以看到浏览器界面：

```python
# 在各个uploader的main.py中找到类似代码并修改
browser = playwright.chromium.launch(headless=False)  # 改为False可见浏览器
```

## 七、常见问题解决

### 1. MySQL连接失败
- 检查MySQL服务是否启动
- 确认用户名密码正确
- 检查防火墙设置

### 2. Redis连接失败
- 检查Redis服务状态
- 确认端口配置正确

### 3. Playwright安装失败
```bash
# 手动安装浏览器
playwright install --with-deps chromium
```

### 4. 路径错误
- 检查 `BASE_PATH` 配置是否正确
- 确保路径存在且有权限访问

### 5. 编码问题
- 确保所有Python文件使用UTF-8编码
- 设置环境变量：`set PYTHONIOENCODING=utf-8`

## 八、进程管理（可选）

Windows下可以使用以下方式管理进程：

### 1. 使用 Windows Service
可以将Python脚本注册为Windows服务

### 2. 使用任务计划程序
通过Windows任务计划程序定时运行脚本

### 3. 使用 PM2（Node.js进程管理器）
```bash
npm install -g pm2
pm2 start user_queue_login.py --name "login-service" --interpreter python
pm2 start publish_video_queue.py --name "upload-service" --interpreter python
```

## 九、安全建议

1. **数据库安全**：不要使用默认密码，定期更换密码
2. **网络安全**：如果部署在服务器上，配置防火墙规则
3. **文件权限**：确保敏感文件（如cookie、配置文件）权限设置合理
4. **备份**：定期备份数据库和重要配置文件

## 十、技术支持

- 项目问题请在GitHub Issues中反馈
- QQ交流群：912370973
- 确保遵守各平台的服务条款，仅用于学习目的