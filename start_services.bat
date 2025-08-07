@echo off
chcp 65001
echo ================================
echo Matrix视频分发系统 - 服务启动脚本
echo ================================
echo.

:menu
echo 请选择要启动的服务：
echo 1. 启动用户登录服务（抖音）
echo 2. 启动用户登录服务（视频号）
echo 3. 启动用户登录服务（小红书）
echo 4. 启动用户登录服务（快手）
echo 5. 启动视频上传队列服务
echo 6. 启动小红书API服务
echo 7. 查看服务状态
echo 0. 退出
echo.

set /p choice=请输入选项（0-7）：

if "%choice%"=="1" goto login_douyin
if "%choice%"=="2" goto login_tencent
if "%choice%"=="3" goto login_xhs
if "%choice%"=="4" goto login_kuaishou
if "%choice%"=="5" goto upload_service
if "%choice%"=="6" goto xhs_api
if "%choice%"=="7" goto status
if "%choice%"=="0" goto exit
goto invalid

:login_douyin
echo.
echo 启动抖音登录服务...
python user_queue_login.py 1
pause
goto menu

:login_tencent
echo.
echo 启动视频号登录服务...
python user_queue_login.py 2
pause
goto menu

:login_xhs
echo.
echo 启动小红书登录服务...
echo 注意：请确保小红书API服务已启动
python user_queue_login.py 3
pause
goto menu

:login_kuaishou
echo.
echo 启动快手登录服务...
python user_queue_login.py 4
pause
goto menu

:upload_service
echo.
echo 启动视频上传队列服务...
python publish_video_queue.py
pause
goto menu

:xhs_api
echo.
echo 启动小红书API服务...
cd xhs-api
python app2024.py
cd ..
pause
goto menu

:status
echo.
echo 检查服务状态...
echo.
echo MySQL服务状态：
net start | findstr -i mysql
echo.
echo Redis服务状态：
tasklist | findstr -i redis
echo.
echo Python进程：
tasklist | findstr -i python
echo.
pause
goto menu

:invalid
echo 无效选项，请重新选择
goto menu

:exit
echo 退出脚本
exit /b 0