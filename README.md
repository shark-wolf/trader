项目结构：

trader/
│
├─ backend/                        # Python 后端服务
│   ├─ app.py                      # FastAPI 主入口
│   ├─ config.py                   # 基础配置（路径、默认参数等）
│   ├─ core/
│   │   ├─ strategy_manager.py     # 策略管理、策略权重分配
│   │   ├─ trade_manager.py        # 下单/平仓/多空逻辑 + 仓位管理
│   │   ├─ risk_manager.py         # 最大回撤、夏普比率计算 + 风控触发
│   │   ├─ backtester.py           # 历史回测（支持多空）模块
│   │   ├─ param_optimizer.py      # 自动调参（Optuna 集成）
│   │   └─ config_manager.py       # 配置加密存储/读取（SQLite + AES）
│   │
│   ├─ exchange/
│   │   ├─ ccxt_client.py          # CCXT 封装 + 限频/重试
│   │   ├─ multi_exchange_manager.py # 多交易所统一接口
│   │   └─ latency_checker.py      # 交易所延迟检测 (REST + WebSocket)
│   │
│   ├─ websocket/
│   │   └─ log_ws.py               # WebSocket 日志推送（交易日志 + 风控 + 延迟）
│   │
│   ├─ models/
│   │   ├─ trade.py                # 交易对象
│   │   ├─ strategy.py             # 策略对象
│   │   ├─ risk_event.py           # 风控事件对象
│   │   └─ latency_event.py        # 延迟检测对象
│   │
│   └─ utils/
│       ├─ logger.py               # 本地日志 + WebSocket 推送封装
│       └─ helpers.py              # 公共工具函数
│
├─ frontend/                        # Flutter 桌面应用
│   ├─ lib/
│   │   ├─ main.dart                # 启动入口
│   │   ├─ pages/                   # 页面模块
│   │   │   ├─ dashboard.dart       # 总览 + 风控 + 延迟监控
│   │   │   ├─ trade_monitor.dart   # 实盘监控
│   │   │   ├─ strategy_manager.dart# 策略管理
│   │   │   ├─ strategy_allocation.dart # 策略分配/权重
│   │   │   ├─ trade_pair_manager.dart # 交易对管理
│   │   │   ├─ exchange_manager.dart   # 交易所管理 + 延迟显示
│   │   │   ├─ backtest_page.dart      # 回测/自动调参（多空）
│   │   │   ├─ log_page.dart           # WebSocket 实时日志
│   │   │   └─ config_page.dart        # 配置管理（加密保存/读取）
│   │   │
│   │   ├─ widgets/                 # 公共组件
│   │   │   ├─ trade_list.dart
│   │   │   ├─ strategy_card.dart
│   │   │   ├─ risk_card.dart
│   │   │   ├─ websocket_log_list.dart
│   │   │   └─ config_form.dart       # 配置输入表单
│   │   │
│   │   ├─ models/                  # 前端数据模型
│   │   └─ services/                # WebSocket + API 服务封装
│   │       ├─ api_service.dart
│   │       ├─ websocket_service.dart
│   │       └─ config_service.dart   # 加密配置读写接口
│   │
│   └─ assets/                      # UI 资源（图标/图片）
│
├─ scripts/                          # 辅助脚本
│   ├─ run_backend.bat               # Windows 一键启动后端
│   ├─ run_frontend.bat              # Windows 一键启动 Flutter 桌面端
│   └─ build_exe.bat                 # 打包 EXE 脚本（Flutter + Python）
│
├─ requirements.txt                  # Python 后端依赖（fastapi, uvicorn, ccxt, optuna, cryptography, websockets…）
├─ pubspec.yaml                       # Flutter 依赖
└─ README.md
