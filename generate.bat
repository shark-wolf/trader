@echo off
set PROJECT_NAME=trader

:: 创建目录
mkdir %PROJECT_NAME%\backend\core
mkdir %PROJECT_NAME%\backend\exchange
mkdir %PROJECT_NAME%\backend\websocket
mkdir %PROJECT_NAME%\backend\models
mkdir %PROJECT_NAME%\backend\utils
mkdir %PROJECT_NAME%\frontend\lib\pages
mkdir %PROJECT_NAME%\frontend\lib\widgets
mkdir %PROJECT_NAME%\frontend\lib\models
mkdir %PROJECT_NAME%\frontend\lib\services
mkdir %PROJECT_NAME%\frontend\assets
mkdir %PROJECT_NAME%\scripts

:: 创建空文件
type nul > %PROJECT_NAME%\backend\app.py
type nul > %PROJECT_NAME%\backend\config.py
type nul > %PROJECT_NAME%\backend\requirements.txt

type nul > %PROJECT_NAME%\backend\core\strategy_manager.py
type nul > %PROJECT_NAME%\backend\core\trade_manager.py
type nul > %PROJECT_NAME%\backend\core\risk_manager.py
type nul > %PROJECT_NAME%\backend\core\backtester.py
type nul > %PROJECT_NAME%\backend\core\param_optimizer.py
type nul > %PROJECT_NAME%\backend\core\config_manager.py

type nul > %PROJECT_NAME%\backend\exchange\ccxt_client.py
type nul > %PROJECT_NAME%\backend\exchange\multi_exchange_manager.py
type nul > %PROJECT_NAME%\backend\exchange\latency_checker.py

type nul > %PROJECT_NAME%\backend\websocket\log_ws.py

type nul > %PROJECT_NAME%\backend\models\trade.py
type nul > %PROJECT_NAME%\backend\models\strategy.py
type nul > %PROJECT_NAME%\backend\models\risk_event.py
type nul > %PROJECT_NAME%\backend\models\latency_event.py

type nul > %PROJECT_NAME%\backend\utils\logger.py
type nul > %PROJECT_NAME%\backend\utils\helpers.py

:: Flutter 前端空文件
type nul > %PROJECT_NAME%\frontend\lib\main.dart
type nul > %PROJECT_NAME%\frontend\lib\pubspec.yaml

type nul > %PROJECT_NAME%\frontend\lib\pages\dashboard.dart
type nul > %PROJECT_NAME%\frontend\lib\pages\trade_monitor.dart
type nul > %PROJECT_NAME%\frontend\lib\pages\strategy_manager.dart
type nul > %PROJECT_NAME%\frontend\lib\pages\strategy_allocation.dart
type nul > %PROJECT_NAME%\frontend\lib\pages\trade_pair_manager.dart
type nul > %PROJECT_NAME%\frontend\lib\pages\exchange_manager.dart
type nul > %PROJECT_NAME%\frontend\lib\pages\backtest_page.dart
type nul > %PROJECT_NAME%\frontend\lib\pages\log_page.dart
type nul > %PROJECT_NAME%\frontend\lib\pages\config_page.dart

type nul > %PROJECT_NAME%\frontend\lib\widgets\trade_list.dart
type nul > %PROJECT_NAME%\frontend\lib\widgets\strategy_card.dart
type nul > %PROJECT_NAME%\frontend\lib\widgets\risk_card.dart
type nul > %PROJECT_NAME%\frontend\lib\widgets\websocket_log_list.dart
type nul > %PROJECT_NAME%\frontend\lib\widgets\config_form.dart

type nul > %PROJECT_NAME%\frontend\lib\services\api_service.dart
type nul > %PROJECT_NAME%\frontend\lib\services\websocket_service.dart
type nul > %PROJECT_NAME%\frontend\lib\services\config_service.dart

:: 脚本
type nul > %PROJECT_NAME%\scripts\run_backend.bat
type nul > %PROJECT_NAME%\scripts\run_frontend.bat
type nul > %PROJECT_NAME%\scripts\build_exe.bat

:: 根目录
type nul > %PROJECT_NAME%\README.md

echo 项目结构已生成: %PROJECT_NAME%
pause