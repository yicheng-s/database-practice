#!/usr/bin/env python3
"""
Stack Exchange数据库项目服务器启动脚本
用于快速启动开发服务器
"""

import os
import sys
import subprocess
import webbrowser
import time
from pathlib import Path

def check_requirements():
    """检查Python依赖是否已安装"""
    print("🔍 检查Python依赖...")
    
    try:
        import flask
        import flask_sqlalchemy
        import flask_cors
        import pymysql
        print("✅ Python依赖已安装")
        return True
    except ImportError as e:
        print(f"❌ 缺少依赖: {e}")
        print("请运行: pip install -r backend/requirements.txt")
        return False

def check_mysql_connection():
    """检查MySQL连接"""
    print("🔍 检查MySQL连接...")
    
    try:
        import pymysql
        # 这里可以添加数据库连接测试
        print("✅ MySQL驱动已安装")
        return True
    except Exception as e:
        print(f"❌ MySQL连接失败: {e}")
        return False

def start_backend():
    """启动后端服务器"""
    print("🚀 启动后端服务器...")
    
    # 切换到backend目录
    backend_dir = Path(__file__).parent.parent / "backend"
    os.chdir(backend_dir)
    
    # 设置环境变量
    env = os.environ.copy()
    env['FLASK_ENV'] = 'development'
    env['FLASK_DEBUG'] = '1'
    
    # 启动Flask应用
    try:
        subprocess.Popen([sys.executable, "app.py"], env=env)
        print("✅ 后端服务器启动成功")
        print("📍 后端地址: http://localhost:5000")
        return True
    except Exception as e:
        print(f"❌ 后端服务器启动失败: {e}")
        return False

def open_frontend():
    """打开前端页面"""
    print("🌐 打开前端页面...")
    
    frontend_dir = Path(__file__).parent.parent / "frontend"
    index_file = frontend_dir / "index.html"
    
    if index_file.exists():
        # 等待后端服务器启动
        time.sleep(3)
        webbrowser.open(f"file://{index_file.absolute()}")
        print("✅ 前端页面已打开")
        print("📍 前端地址: file://" + str(index_file.absolute()))
        return True
    else:
        print("❌ 找不到前端文件")
        return False

def print_usage_info():
    """打印使用说明"""
    print("\n" + "="*60)
    print("🎉 Stack Exchange数据库项目启动完成!")
    print("="*60)
    print()
    print("📚 使用说明:")
    print("1. 确保MySQL服务正在运行")
    print("2. 确保已创建数据库 'stackoverflow_db'")
    print("3. 确保已执行建表脚本 database/schema.sql")
    print("4. 确保已执行测试数据脚本 database/test_data.sql")
    print()
    print("🔗 访问地址:")
    print("- 后端API: http://localhost:5000")
    print("- 前端页面: 浏览器会自动打开")
    print("- API健康检查: http://localhost:5000/api/health")
    print("- 数据库测试: http://localhost:5000/api/db-test")
    print()
    print("📖 API文档:")
    print("- 用户列表: GET /api/users")
    print("- 问题列表: GET /api/questions")
    print("- 统计概览: GET /api/statistics/overview")
    print("- 搜索接口: GET /api/search?q=关键词")
    print()
    print("⚠️  注意事项:")
    print("- 如果后端启动失败，请检查MySQL连接配置")
    print("- 如果前端显示错误，请检查后端服务是否正常")
    print("- 按 Ctrl+C 停止后端服务器")
    print()
    print("❓ 如有问题，请查看项目文档或联系小组成员")
    print("="*60)

def main():
    """主函数"""
    print("🚀 Stack Exchange数据库项目启动器")
    print("="*50)
    
    # 检查环境
    if not check_requirements():
        return False
    
    if not check_mysql_connection():
        print("⚠️  MySQL连接可能有问题，但继续启动...")
    
    # 启动服务
    if start_backend():
        open_frontend()
        print_usage_info()
        
        # 保持脚本运行
        try:
            print("\n按 Ctrl+C 停止服务器...")
            while True:
                time.sleep(1)
        except KeyboardInterrupt:
            print("\n👋 服务器已停止")
    
    return True

if __name__ == "__main__":
    main()
