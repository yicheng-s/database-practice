# Stack Exchange数据库逆向工程项目

## 项目概述
本项目是对Stack Exchange Data Dump进行逆向工程，设计本地关系数据库，将零散数据拆分为12张关联表，支持高票回答分析、标签热度统计等研究。

## 项目结构
```
数据库项目/
├── README.md                 # 项目说明
├── docs/                     # 文档目录
│   ├── 需求分析文档.md
│   ├── 数据库设计文档.md
│   └── 答辩PPT.pptx
├── database/                 # 数据库相关
│   ├── schema.sql           # 建表脚本
│   ├── test_data.sql        # 测试数据
│   └── er_diagram.png       # E-R图
├── backend/                  # 后端代码
│   ├── app.py              # Flask主程序
│   ├── models.py           # 数据模型
│   ├── routes.py           # 路由定义
│   └── requirements.txt    # Python依赖
├── frontend/                 # 前端代码
│   ├── index.html          # 主页
│   ├── static/             # 静态资源
│   └── templates/          # 页面模板
└── scripts/                  # 工具脚本
    └── data_import.py      # 数据导入脚本
```

## 技术栈
- **数据库**: MySQL 8.0
- **后端**: Python Flask + SQLAlchemy
- **前端**: HTML + CSS + JavaScript
- **工具**: Draw.io (E-R图), PowerPoint (答辩)

## 运行说明
1. 安装MySQL数据库
2. 执行 `database/schema.sql` 创建表结构
3. 执行 `database/test_data.sql` 导入测试数据
4. 安装Python依赖: `pip install -r backend/requirements.txt`
5. 运行后端: `python backend/app.py`
6. 浏览器访问: `http://localhost:5000`

## 项目亮点
- 12张表的完整关系设计
- 主键外键约束完善
- 支持复杂查询分析
- 简洁的前端展示界面
- 完整的项目文档
