# Windows环境配置示例文件
# 请根据你的实际环境修改此文件，然后重命名为 conf.py

from pathlib import Path

BASE_DIR = Path(__file__).parent.resolve()

# Windows路径配置示例 - 请修改为你的实际项目路径
# 方式1：使用双反斜杠
BASE_PATH = "C:\\Users\\YourUsername\\matrix\\"

# 方式2：使用原始字符串（推荐）
# BASE_PATH = r"C:\Users\YourUsername\matrix\"

# 方式3：使用正斜杠（Python会自动转换）
# BASE_PATH = "C:/Users/YourUsername/matrix/"

# 小红书API服务地址（本地运行）
XHS_SERVER = "http://127.0.0.1:5005"

# Redis配置
REDIS_CONF = {
    "host": "127.0.0.1",        # Redis服务器地址
    "port": 6379,               # Redis端口
    "select_db": 0,             # 选择的数据库编号
    "password": ""              # Redis密码（如果设置了密码请填写）
}

# MySQL配置
MYSQL_CONF = {
    "host": "localhost",        # MySQL服务器地址
    "port": 3306,              # MySQL端口
    "database": "matrix",       # 数据库名称
    "username": "root",         # MySQL用户名
    "password": "your_password_here",  # 请修改为你的MySQL密码
    "auto_commit": True
}

# Windows环境特殊配置说明：
# 1. 路径分隔符：Windows使用反斜杠\，在Python字符串中需要转义为\\
# 2. 编码：确保系统支持UTF-8编码
# 3. 权限：确保Python进程有读写项目目录的权限
# 4. 防火墙：确保MySQL(3306)和Redis(6379)端口未被阻止