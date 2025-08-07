@echo off
chcp 65001
echo ================================
echo Matrix视频分发系统 - Windows安装脚本
echo ================================
echo.

echo 正在检查Python环境...
python --version
if errorlevel 1 (
    echo 错误：未找到Python，请先安装Python 3.8+
    pause
    exit /b 1
)

echo.
echo 正在安装Python依赖包...
pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
if errorlevel 1 (
    echo 错误：依赖包安装失败
    pause
    exit /b 1
)

echo.
echo 正在安装Playwright浏览器...
playwright install chromium
if errorlevel 1 (
    echo 错误：Playwright安装失败
    pause
    exit /b 1
)

echo.
echo 正在创建必要的目录结构...
if not exist "douyin_uploader\account" mkdir "douyin_uploader\account"
if not exist "tencent_uploader\account" mkdir "tencent_uploader\account"
if not exist "xhs_uploader\account" mkdir "xhs_uploader\account"
if not exist "ks_uploader\account" mkdir "ks_uploader\account"
if not exist "video" mkdir "video"
if not exist "image" mkdir "image"

echo.
echo 正在复制配置文件模板...
if not exist "conf.py" (
    copy "conf_windows_example.py" "conf.py"
    echo 已创建配置文件 conf.py，请编辑此文件设置你的数据库和Redis连接信息
) else (
    echo 配置文件 conf.py 已存在，跳过复制
)

echo.
echo ================================
echo 安装完成！
echo ================================
echo.
echo 接下来需要手动完成以下步骤：
echo 1. 安装并启动MySQL数据库
echo 2. 安装并启动Redis服务
echo 3. 编辑 conf.py 文件，配置数据库和Redis连接信息
echo 4. 导入数据库结构：mysql -u root -p matrix ^< database/matrix.sql
echo 5. 如需使用小红书功能，启动API服务：cd xhs-api ^&^& python app2024.py
echo.
echo 详细配置说明请参考：Windows配置指南.md
echo.
pause