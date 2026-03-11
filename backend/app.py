import os
from flask import Flask, jsonify
from flask_cors import CORS
from config import config
from models import db
from routes import api

def create_app(config_name=None):
    """应用工厂函数"""
    if config_name is None:
        config_name = os.getenv('FLASK_ENV', 'default')
    
    app = Flask(__name__)
    app.config.from_object(config[config_name])
    
    # 初始化扩展
    db.init_app(app)
    CORS(app, origins=app.config['CORS_ORIGINS'])
    
    # 注册蓝图
    app.register_blueprint(api)
    
    # 首页路由
    @app.route('/')
    def index():
        return jsonify({
            'message': 'Stack Exchange数据库API',
            'version': '1.0.0',
            'description': '这是一个Stack Exchange数据的关系数据库API',
            'endpoints': {
                'health': '/api/health',
                'users': '/api/users',
                'questions': '/api/questions',
                'answers': '/api/answers',
                'tags': '/api/tags',
                'comments': '/api/comments',
                'badges': '/api/badges',
                'statistics': '/api/statistics/overview',
                'search': '/api/search'
            },
            'documentation': 'https://github.com/your-username/stackoverflow-db',
            'author': '数据库实践小组'
        })
    
    # 数据库连接测试
    @app.route('/api/db-test')
    def test_database():
        try:
            # 测试数据库连接
            result = db.session.execute(db.text('SELECT 1')).fetchone()
            if result:
                # 获取基本统计信息
                from models import User, Question, Answer, Tag
                stats = {
                    'database_connection': 'success',
                    'users_count': User.query.count(),
                    'questions_count': Question.query.count(),
                    'answers_count': Answer.query.count(),
                    'tags_count': Tag.query.count()
                }
                return jsonify(stats)
            else:
                return jsonify({'database_connection': 'failed'}), 500
        except Exception as e:
            return jsonify({'database_connection': 'failed', 'error': str(e)}), 500
    
    # 错误处理
    @app.errorhandler(404)
    def not_found(error):
        return jsonify({'error': 'API endpoint not found'}), 404
    
    @app.errorhandler(500)
    def internal_error(error):
        return jsonify({'error': 'Internal server error'}), 500
    
    return app

if __name__ == '__main__':
    # 创建应用实例
    app = create_app()
    
    # 开发环境下可以创建数据库表
    with app.app_context():
        try:
            # 测试数据库连接
            db.session.execute(db.text('SELECT 1'))
            print("✅ 数据库连接成功")
        except Exception as e:
            print(f"❌ 数据库连接失败: {e}")
            print("请确保:")
            print("1. MySQL服务正在运行")
            print("2. 数据库 'stackoverflow_db' 已创建")
            print("3. 用户名和密码配置正确")
            print("4. 已执行建表脚本 database/schema.sql")
    
    # 启动应用
    print("🚀 启动Stack Exchange API服务...")
    print("📍 访问地址: http://localhost:5000")
    print("📊 API文档: http://localhost:5000/api/health")
    print("🔍 数据库测试: http://localhost:5000/api/db-test")
    
    app.run(
        host='0.0.0.0',
        port=5000,
        debug=app.config['DEBUG']
    )
