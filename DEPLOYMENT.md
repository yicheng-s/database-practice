# Stack Exchange数据库项目部署说明

## 环境要求

### 系统要求
- **操作系统**：Windows 10/11, macOS 10.15+, Ubuntu 18.04+
- **Python版本**：Python 3.8+
- **数据库**：MySQL 8.0+
- **浏览器**：Chrome 88+, Firefox 85+, Safari 14+

### 软件依赖
- MySQL Server 8.0
- Python 3.8+
- pip包管理器

## 快速开始（5分钟部署）

### 1. 克隆项目
```bash
git clone https://github.com/yicheng-s/database-practice.git
cd stackoverflow-db
```

### 2. 数据库设置
```sql
-- 1. 启动MySQL服务
-- 2. 创建数据库
CREATE DATABASE stackoverflow_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 3. 执行建表脚本
mysql -u root -p stackoverflow_db < database/schema.sql

-- 4. 导入测试数据
mysql -u root -p stackoverflow_db < database/test_data.sql
```

### 3. 后端部署
```bash
# 进入后端目录
cd backend

# 安装Python依赖
pip install -r requirements.txt

# 配置环境变量（复制并修改）
cp env_example.txt .env
# 编辑.env文件，设置数据库连接信息

# 启动后端服务
python app.py
```

### 4. 前端访问
```bash
# 打开前端页面
# 方式1：直接用浏览器打开 frontend/index.html
# 方式2：使用简单HTTP服务器
cd frontend
python -m http.server 8080
# 然后访问 http://localhost:8080
```

### 5. 验证部署
- 后端API：http://localhost:5000/api/health
- 数据库测试：http://localhost:5000/api/db-test
- 前端界面：http://localhost:8080（或直接打开HTML文件）

## 详细部署步骤

### 步骤1：环境准备

#### 1.1 安装MySQL
**Windows：**
1. 下载MySQL Installer：https://dev.mysql.com/downloads/installer/
2. 选择"Custom"安装类型
3. 安装MySQL Server 8.0和MySQL Workbench
4. 设置root用户密码

**macOS：**
```bash
# 使用Homebrew安装
brew install mysql
brew services start mysql
mysql_secure_installation
```

**Linux (Ubuntu)：**
```bash
sudo apt update
sudo apt install mysql-server
sudo mysql_secure_installation
```

#### 1.2 安装Python
确保Python 3.8+已安装：
```bash
python --version
pip --version
```

### 步骤2：数据库初始化

#### 2.1 创建数据库
```sql
-- 连接MySQL
mysql -u root -p

-- 创建数据库
CREATE DATABASE stackoverflow_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- 验证数据库创建
SHOW DATABASES;
USE stackoverflow_db;
```

#### 2.2 执行建表脚本
```bash
# 在项目根目录执行
mysql -u root -p stackoverflow_db < database/schema.sql

# 验证表创建
mysql -u root -p -e "USE stackoverflow_db; SHOW TABLES;"
```

#### 2.3 导入测试数据
```bash
# 导入测试数据
mysql -u root -p stackoverflow_db < database/test_data.sql

# 验证数据导入
mysql -u root -p -e "USE stackoverflow_db; SELECT COUNT(*) FROM users;"
```

### 步骤3：后端部署

#### 3.1 安装依赖
```bash
cd backend
pip install -r requirements.txt
```

如果遇到依赖安装问题：
```bash
# 升级pip
pip install --upgrade pip

# 使用国内源（可选）
pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple/
```

#### 3.2 配置环境变量
```bash
# 复制环境变量模板
cp env_example.txt .env

# 编辑.env文件
# Windows: notepad .env
# macOS/Linux: nano .env
```

.env文件内容示例：
```
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=stackoverflow_db
SECRET_KEY=your-secret-key-here
DEBUG=true
FLASK_ENV=development
```

#### 3.3 测试数据库连接
```bash
python -c "
import pymysql
try:
    conn = pymysql.connect(
        host='localhost',
        user='root',
        password='your_password',
        database='stackoverflow_db'
    )
    print('✅ 数据库连接成功')
    conn.close()
except Exception as e:
    print(f'❌ 数据库连接失败: {e}')
"
```

#### 3.4 启动后端服务
```bash
python app.py
```

预期输出：
```
✅ 数据库连接成功
🚀 启动Stack Exchange API服务...
📍 访问地址: http://localhost:5000
📊 API文档: http://localhost:5000/api/health
🔍 数据库测试: http://localhost:5000/api/db-test
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:5000
 * Running on http://localhost:5000
```

### 步骤4：前端部署

#### 4.1 方式1：直接打开HTML文件
```bash
# Windows
start frontend/index.html

# macOS
open frontend/index.html

# Linux
xdg-open frontend/index.html
```

#### 4.2 方式2：使用HTTP服务器
```bash
cd frontend

# Python 3
python -m http.server 8080

# 或者使用Node.js (如果已安装)
npx http-server -p 8080

# 然后访问 http://localhost:8080
```

#### 4.3 配置API地址
如果后端不是运行在默认端口，需要修改前端配置：
```javascript
// 编辑 frontend/static/js/app.js
const API_BASE_URL = 'http://localhost:5000/api';
```

### 步骤5：功能验证

#### 5.1 API接口测试
```bash
# 健康检查
curl http://localhost:5000/api/health

# 数据库连接测试
curl http://localhost:5000/api/db-test

# 获取用户列表
curl http://localhost:5000/api/users

# 获取统计概览
curl http://localhost:5000/api/statistics/overview
```

#### 5.2 前端功能测试
1. 打开前端页面
2. 检查概览页面统计数据是否显示
3. 测试用户、问题、回答等页面
4. 测试搜索功能
5. 验证分页、排序功能

## 常见问题解决

### 问题1：数据库连接失败
**症状**：`OperationalError: (2003, "Can't connect to MySQL server")`

**解决方案**：
```bash
# 检查MySQL服务状态
# Windows
net start mysql

# macOS
brew services start mysql

# Linux
sudo systemctl start mysql

# 检查端口是否被占用
netstat -an | grep 3306
```

### 问题2：Python依赖安装失败
**症状**：`pip install` 报错

**解决方案**：
```bash
# 升级pip
python -m pip install --upgrade pip

# 使用虚拟环境
python -m venv venv
source venv/bin/activate  # Linux/macOS
venv\Scripts\activate     # Windows
pip install -r requirements.txt
```

### 问题3：跨域访问问题
**症状**：前端无法访问后端API

**解决方案**：
1. 确保Flask-CORS已安装
2. 检查CORS配置是否正确
3. 使用HTTP服务器而不是直接打开HTML文件

### 问题4：中文字符显示问题
**症状**：中文字符显示为乱码

**解决方案**：
```sql
-- 检查数据库字符集
SHOW VARIABLES LIKE 'character_set%';

-- 确保使用utf8mb4
ALTER DATABASE stackoverflow_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 问题5：端口冲突
**症状**：`Address already in use`

**解决方案**：
```bash
# 查找占用端口的进程
# Windows
netstat -ano | findstr 5000

# macOS/Linux
lsof -i :5000

# 杀死进程或更换端口
# 在app.py中修改端口号
app.run(port=5001)
```

## 生产部署建议

### 1. 安全配置
```python
# 生产环境配置
DEBUG = False
SECRET_KEY = 'your-strong-secret-key'
SQLALCHEMY_ECHO = False

# 数据库连接池
SQLALCHEMY_ENGINE_OPTIONS = {
    'pool_size': 20,
    'pool_recycle': 120,
    'pool_pre_ping': True
}
```

### 2. Web服务器
```bash
# 使用Gunicorn部署
pip install gunicorn
gunicorn -w 4 -b 0.0.0.0:5000 app:app

# 或使用uWSGI
pip install uwsgi
uwsgi --http 0.0.0.0:5000 --module app:app
```

### 3. 反向代理
```nginx
# Nginx配置示例
server {
    listen 80;
    server_name your-domain.com;
    
    location /api/ {
        proxy_pass http://localhost:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
    
    location / {
        root /path/to/frontend;
        index index.html;
    }
}
```

### 4. 数据库优化
```sql
-- 生产环境优化
SET GLOBAL innodb_buffer_pool_size = 1G;
SET GLOBAL max_connections = 200;
SET GLOBAL query_cache_type = 1;
SET GLOBAL query_cache_size = 64M;
```

## 快速启动脚本

项目提供了快速启动脚本：
```bash
# 使用启动脚本
python scripts/start_server.py
```

该脚本会自动：
1. 检查Python依赖
2. 启动后端服务器
3. 打开前端页面
4. 显示使用说明