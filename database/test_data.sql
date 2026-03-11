-- Stack Exchange测试数据插入脚本
USE stackoverflow_db;

-- 禁用外键检查，加快插入速度
SET FOREIGN_KEY_CHECKS = 0;

-- 清空所有表数据
TRUNCATE TABLE user_statistics;
TRUNCATE TABLE tag_statistics;
TRUNCATE TABLE post_history;
TRUNCATE TABLE votes;
TRUNCATE TABLE user_badges;
TRUNCATE TABLE question_tags;
TRUNCATE TABLE comments;
TRUNCATE TABLE answers;
TRUNCATE TABLE questions;
TRUNCATE TABLE badges;
TRUNCATE TABLE tags;
TRUNCATE TABLE users;

-- =============================================================================
-- 插入用户数据 (25个用户)
-- =============================================================================
INSERT INTO users (user_id, display_name, reputation, creation_date, last_access_date, views, up_votes, down_votes, email, website_url, location, about_me) VALUES
(1, 'Alice Johnson', 15420, '2020-01-15 10:30:00', '2024-09-24 15:45:00', 1250, 380, 12, 'alice@example.com', 'https://alicecodes.dev', 'San Francisco, CA', '全栈开发者，专注于Python和JavaScript'),
(2, 'Bob Smith', 8930, '2020-03-22 14:20:00', '2024-09-23 11:20:00', 850, 220, 8, 'bob@example.com', NULL, 'New York, NY', 'Java后端开发工程师'),
(3, 'Charlie Brown', 12650, '2019-11-08 09:15:00', '2024-09-24 09:30:00', 980, 310, 15, 'charlie@example.com', 'https://charliebrown.tech', 'London, UK', '机器学习研究员'),
(4, 'Diana Prince', 6820, '2021-02-14 16:45:00', '2024-09-22 20:15:00', 450, 180, 6, 'diana@example.com', NULL, 'Toronto, Canada', '前端开发专家'),
(5, 'Eve Adams', 18750, '2019-07-30 11:00:00', '2024-09-24 14:20:00', 1580, 520, 18, 'eve@example.com', 'https://eveadams.io', 'Berlin, Germany', '开源贡献者，Python核心开发者'),
(6, 'Frank Miller', 4320, '2021-06-12 13:30:00', '2024-09-21 17:45:00', 320, 95, 4, 'frank@example.com', NULL, 'Sydney, Australia', 'DevOps工程师'),
(7, 'Grace Lee', 9870, '2020-09-18 08:45:00', '2024-09-24 12:10:00', 720, 250, 9, 'grace@example.com', 'https://gracelee.dev', 'Seoul, South Korea', '数据科学家'),
(8, 'Henry Wilson', 7650, '2020-12-05 15:20:00', '2024-09-23 19:30:00', 580, 190, 7, 'henry@example.com', NULL, 'Austin, TX', 'iOS开发者'),
(9, 'Ivy Chen', 11240, '2019-05-25 10:10:00', '2024-09-24 16:00:00', 890, 280, 11, 'ivy@example.com', 'https://ivychen.com', 'Vancouver, Canada', '云架构师'),
(10, 'Jack Taylor', 5890, '2021-01-20 12:40:00', '2024-09-22 14:25:00', 410, 140, 5, 'jack@example.com', NULL, 'Dublin, Ireland', 'React开发者'),
(11, 'Kate Williams', 13580, '2019-10-14 14:55:00', '2024-09-24 10:15:00', 1120, 340, 14, 'kate@example.com', 'https://katewilliams.tech', 'Amsterdam, Netherlands', '安全专家'),
(12, 'Leo Garcia', 6450, '2021-04-08 09:25:00', '2024-09-23 13:50:00', 380, 160, 6, 'leo@example.com', NULL, 'Madrid, Spain', 'Android开发者'),
(13, 'Mia Rodriguez', 8760, '2020-07-11 16:35:00', '2024-09-24 11:40:00', 640, 210, 8, 'mia@example.com', 'https://miarodriguez.dev', 'Mexico City, Mexico', '数据库专家'),
(14, 'Noah Kim', 10320, '2020-02-28 11:15:00', '2024-09-23 15:20:00', 780, 260, 10, 'noah@example.com', NULL, 'Tokyo, Japan', 'Go语言专家'),
(15, 'Olivia Davis', 7240, '2020-11-16 13:50:00', '2024-09-22 18:10:00', 520, 170, 7, 'olivia@example.com', 'https://oliviadavis.io', 'Stockholm, Sweden', 'Vue.js开发者'),
(16, 'Paul Anderson', 9560, '2019-12-03 15:30:00', '2024-09-24 09:45:00', 710, 240, 9, 'paul@example.com', NULL, 'Copenhagen, Denmark', 'Kubernetes专家'),
(17, 'Quinn Murphy', 5630, '2021-03-25 10:20:00', '2024-09-23 16:35:00', 350, 130, 5, 'quinn@example.com', 'https://quinnmurphy.dev', 'Helsinki, Finland', 'Rust开发者'),
(18, 'Ruby Thompson', 8420, '2020-08-14 12:05:00', '2024-09-24 14:55:00', 610, 200, 8, 'ruby@example.com', NULL, 'Zurich, Switzerland', 'PHP专家'),
(19, 'Sam Wilson', 11680, '2019-09-07 14:40:00', '2024-09-23 12:30:00', 950, 290, 12, 'sam@example.com', 'https://samwilson.tech', 'Vienna, Austria', 'C++专家'),
(20, 'Tina Martinez', 6890, '2021-05-19 11:55:00', '2024-09-22 19:20:00', 460, 155, 6, 'tina@example.com', NULL, 'Barcelona, Spain', 'UI/UX设计师'),
(21, 'Uma Patel', 12340, '2019-08-26 13:25:00', '2024-09-24 13:15:00', 1030, 320, 13, 'uma@example.com', 'https://umapatel.dev', 'Mumbai, India', 'Django专家'),
(22, 'Victor Chang', 7890, '2020-10-12 16:10:00', '2024-09-23 17:25:00', 590, 185, 7, 'victor@example.com', NULL, 'Singapore', 'Node.js开发者'),
(23, 'Wendy Liu', 9120, '2020-04-17 09:35:00', '2024-09-24 15:05:00', 680, 225, 9, 'wendy@example.com', 'https://wendyliu.io', 'Taipei, Taiwan', 'Flutter开发者'),
(24, 'Xavier Scott', 5420, '2021-07-02 14:15:00', '2024-09-22 16:40:00', 340, 125, 5, 'xavier@example.com', NULL, 'Oslo, Norway', '.NET开发者'),
(25, 'Yuki Tanaka', 10780, '2019-06-13 12:20:00', '2024-09-24 11:25:00', 830, 270, 10, 'yuki@example.com', 'https://yukitanaka.dev', 'Osaka, Japan', 'Ruby on Rails专家');

-- =============================================================================
-- 插入标签数据 (20个标签)
-- =============================================================================
INSERT INTO tags (tag_id, name, description, count) VALUES
(1, 'python', 'Python是一种高级编程语言，以其简洁的语法和强大的功能而闻名', 0),
(2, 'javascript', 'JavaScript是一种动态编程语言，主要用于网页开发', 0),
(3, 'java', 'Java是一种面向对象的编程语言，具有跨平台特性', 0),
(4, 'html', 'HTML是用于创建网页的标准标记语言', 0),
(5, 'css', 'CSS是用于描述HTML元素样式的层叠样式表', 0),
(6, 'react', 'React是用于构建用户界面的JavaScript库', 0),
(7, 'node.js', 'Node.js是基于Chrome V8引擎的JavaScript运行时', 0),
(8, 'mysql', 'MySQL是一个开源的关系型数据库管理系统', 0),
(9, 'sql', 'SQL是用于管理关系型数据库的标准查询语言', 0),
(10, 'django', 'Django是一个高级Python Web框架', 0),
(11, 'flask', 'Flask是一个轻量级的Python Web框架', 0),
(12, 'vue.js', 'Vue.js是一个渐进式JavaScript框架', 0),
(13, 'angular', 'Angular是一个用于构建Web应用的平台和框架', 0),
(14, 'docker', 'Docker是一个容器化平台', 0),
(15, 'git', 'Git是一个分布式版本控制系统', 0),
(16, 'machine-learning', '机器学习是人工智能的一个分支', 0),
(17, 'algorithms', '算法是解决问题的一系列步骤', 0),
(18, 'database', '数据库是组织和存储数据的系统', 0),
(19, 'api', 'API是应用程序编程接口', 0),
(20, 'security', '网络安全和信息安全相关内容', 0);

-- =============================================================================
-- 插入徽章数据 (15个徽章)
-- =============================================================================
INSERT INTO badges (badge_id, name, class, tag_based, description, award_count) VALUES
(1, 'Supporter', 'Bronze', FALSE, '首次投票', 0),
(2, 'Editor', 'Bronze', FALSE, '首次编辑帖子', 0),
(3, 'Scholar', 'Bronze', FALSE, '提问并接受答案', 0),
(4, 'Student', 'Bronze', FALSE, '提出第一个问题', 0),
(5, 'Teacher', 'Bronze', FALSE, '回答第一个问题', 0),
(6, 'Nice Question', 'Bronze', FALSE, '问题获得10个赞', 0),
(7, 'Good Question', 'Silver', FALSE, '问题获得25个赞', 0),
(8, 'Great Question', 'Gold', FALSE, '问题获得100个赞', 0),
(9, 'Nice Answer', 'Bronze', FALSE, '回答获得10个赞', 0),
(10, 'Good Answer', 'Silver', FALSE, '回答获得25个赞', 0),
(11, 'Great Answer', 'Gold', FALSE, '回答获得100个赞', 0),
(12, 'Popular Question', 'Bronze', FALSE, '问题浏览量达到1000', 0),
(13, 'Notable Question', 'Silver', FALSE, '问题浏览量达到2500', 0),
(14, 'Famous Question', 'Gold', FALSE, '问题浏览量达到10000', 0),
(15, 'Python', 'Bronze', TRUE, 'Python标签相关贡献', 0);

-- =============================================================================
-- 插入问题数据 (30个问题)
-- =============================================================================
INSERT INTO questions (question_id, title, body, owner_id, creation_date, last_activity_date, score, view_count, answer_count, favorite_count, is_closed, close_reason) VALUES
(1, '如何在Python中读取CSV文件？', '我是Python新手，想知道如何读取CSV文件并处理其中的数据。有什么推荐的库吗？', 1, '2024-01-15 10:30:00', '2024-01-16 14:20:00', 15, 1250, 3, 5, FALSE, NULL),
(2, 'JavaScript中的闭包是什么？', '我听说闭包是JavaScript的重要概念，但是不太理解。能给个简单的例子解释一下吗？', 4, '2024-01-16 09:15:00', '2024-01-17 11:45:00', 23, 1890, 4, 8, FALSE, NULL),
(3, 'MySQL索引的最佳实践', '在设计数据库时，什么时候应该创建索引？有哪些注意事项？', 13, '2024-01-17 14:30:00', '2024-01-18 16:10:00', 18, 920, 2, 3, FALSE, NULL),
(4, 'React Hook useState的用法', '刚开始学习React Hooks，不太理解useState的工作原理，能详细解释一下吗？', 10, '2024-01-18 11:20:00', '2024-01-19 09:30:00', 12, 780, 3, 2, FALSE, NULL),
(5, 'Django vs Flask选择建议', '我想开发一个Web应用，不知道应该选择Django还是Flask，有什么建议吗？', 21, '2024-01-19 16:45:00', '2024-01-20 13:25:00', 28, 1560, 5, 12, FALSE, NULL),
(6, 'Docker容器化Node.js应用', '如何为Node.js应用创建Docker容器？需要注意哪些配置？', 22, '2024-01-20 13:10:00', '2024-01-21 15:40:00', 21, 1120, 4, 7, FALSE, NULL),
(7, 'Git合并冲突解决方法', '在团队开发中经常遇到Git合并冲突，有什么好的解决策略吗？', 16, '2024-01-21 10:50:00', '2024-01-22 12:15:00', 16, 1340, 3, 4, FALSE, NULL),
(8, 'SQL JOIN的不同类型', '数据库查询中的INNER JOIN、LEFT JOIN、RIGHT JOIN有什么区别？', 9, '2024-01-22 15:25:00', '2024-01-23 11:20:00', 19, 980, 2, 6, FALSE, NULL),
(9, 'Vue.js组件通信方式', 'Vue.js中父子组件之间如何传递数据？有哪些方法？', 15, '2024-01-23 09:40:00', '2024-01-24 14:30:00', 14, 750, 3, 3, FALSE, NULL),
(10, 'Python装饰器的实现原理', '装饰器是Python的强大功能，能解释一下它的工作原理吗？', 5, '2024-01-24 12:30:00', '2024-01-25 16:45:00', 25, 1680, 4, 9, FALSE, NULL),
(11, 'REST API设计最佳实践', '设计RESTful API时应该遵循哪些原则？有什么推荐的规范？', 2, '2024-01-25 14:15:00', '2024-01-26 10:20:00', 22, 1450, 5, 8, FALSE, NULL),
(12, 'CSS Flexbox布局详解', 'Flexbox布局相比传统布局有什么优势？如何使用？', 20, '2024-01-26 11:45:00', '2024-01-27 13:30:00', 17, 1190, 3, 5, FALSE, NULL),
(13, 'Java Spring Boot入门', '刚开始学习Spring Boot，有什么推荐的学习路径吗？', 3, '2024-01-27 16:20:00', '2024-01-28 14:50:00', 13, 890, 3, 4, FALSE, NULL),
(14, '机器学习算法选择指南', '面对不同的数据科学问题，如何选择合适的机器学习算法？', 7, '2024-01-28 10:35:00', '2024-01-29 15:15:00', 31, 2140, 6, 15, FALSE, NULL),
(15, 'Angular vs React比较', '在选择前端框架时，Angular和React各有什么优缺点？', 4, '2024-01-29 13:50:00', '2024-01-30 11:40:00', 26, 1750, 4, 11, FALSE, NULL),
(16, 'MongoDB聚合管道用法', 'MongoDB的聚合管道功能很强大，能介绍一些常用的操作吗？', 19, '2024-01-30 09:25:00', '2024-01-31 16:10:00', 20, 1020, 3, 6, FALSE, NULL),
(17, 'Python异步编程asyncio', 'Python的asyncio库如何使用？什么时候应该用异步编程？', 1, '2024-01-31 15:40:00', '2024-02-01 12:25:00', 24, 1530, 4, 10, FALSE, NULL),
(18, 'Kubernetes部署策略', '在Kubernetes中部署应用有哪些不同的策略？', 16, '2024-02-01 11:15:00', '2024-02-02 14:35:00', 18, 950, 2, 5, FALSE, NULL),
(19, 'TypeScript接口详解', 'TypeScript的接口(interface)如何定义和使用？', 8, '2024-02-02 14:30:00', '2024-02-03 10:45:00', 15, 820, 3, 3, FALSE, NULL),
(20, 'Redis缓存策略设计', '在Web应用中如何设计有效的Redis缓存策略？', 6, '2024-02-03 12:10:00', '2024-02-04 15:20:00', 21, 1280, 4, 7, FALSE, NULL),
(21, 'GraphQL vs REST API', 'GraphQL相比REST API有什么优势？什么时候选择GraphQL？', 11, '2024-02-04 16:45:00', '2024-02-05 13:15:00', 19, 1050, 3, 6, FALSE, NULL),
(22, 'Webpack配置优化技巧', '如何优化Webpack配置来提高构建性能？', 23, '2024-02-05 10:20:00', '2024-02-06 14:40:00', 16, 760, 2, 4, FALSE, NULL),
(23, 'Linux服务器安全配置', '新部署的Linux服务器应该如何进行安全配置？', 11, '2024-02-06 13:35:00', '2024-02-07 11:50:00', 27, 1620, 5, 12, FALSE, NULL),
(24, 'PostgreSQL性能调优', 'PostgreSQL数据库性能慢，有什么调优方法？', 13, '2024-02-07 15:10:00', '2024-02-08 16:25:00', 23, 1380, 4, 8, FALSE, NULL),
(25, 'React Native开发经验', '用React Native开发移动应用有什么坑需要注意？', 12, '2024-02-08 09:45:00', '2024-02-09 12:30:00', 14, 670, 3, 3, FALSE, NULL),
(26, 'Nginx反向代理配置', '如何配置Nginx作为反向代理服务器？', 14, '2024-02-09 14:20:00', '2024-02-10 10:15:00', 20, 1150, 3, 6, FALSE, NULL),
(27, 'Python Web爬虫最佳实践', '编写Python爬虫时应该注意哪些问题？', 5, '2024-02-10 11:30:00', '2024-02-11 15:45:00', 22, 1420, 4, 9, FALSE, NULL),
(28, 'AWS部署指南', '如何在AWS上部署和管理Web应用？', 9, '2024-02-11 16:15:00', '2024-02-12 13:20:00', 17, 890, 2, 5, FALSE, NULL),
(29, 'Vue.js状态管理Vuex', 'Vue.js项目什么时候需要使用Vuex进行状态管理？', 15, '2024-02-12 12:40:00', '2024-02-13 14:55:00', 18, 980, 3, 4, FALSE, NULL),
(30, 'DevOps工具链选择', '构建完整的DevOps工具链需要哪些工具？', 6, '2024-02-13 10:25:00', '2024-02-14 16:30:00', 25, 1560, 5, 11, FALSE, NULL);

-- =============================================================================
-- 插入回答数据 (50个回答)
-- =============================================================================
INSERT INTO answers (answer_id, question_id, body, owner_id, creation_date, last_activity_date, score, is_accepted) VALUES
(1, 1, '推荐使用pandas库读取CSV文件：\n\n```python\nimport pandas as pd\ndf = pd.read_csv("file.csv")\nprint(df.head())\n```\n\npandas非常强大，可以轻松处理各种数据格式。', 5, '2024-01-15 12:30:00', '2024-01-15 12:30:00', 18, TRUE),
(2, 1, '如果不想用pandas，标准库的csv模块也很好用：\n\n```python\nimport csv\nwith open("file.csv", "r") as f:\n    reader = csv.reader(f)\n    for row in reader:\n        print(row)\n```', 3, '2024-01-15 14:45:00', '2024-01-15 14:45:00', 8, FALSE),
(3, 1, '对于大文件，推荐使用csv.DictReader：\n\n```python\nimport csv\nwith open("file.csv", "r") as f:\n    reader = csv.DictReader(f)\n    for row in reader:\n        print(row["column_name"])\n```', 21, '2024-01-16 09:15:00', '2024-01-16 09:15:00', 12, FALSE),
(4, 2, '闭包是指函数可以访问其外部作用域的变量：\n\n```javascript\nfunction outer(x) {\n    return function inner(y) {\n        return x + y;\n    };\n}\n\nconst add5 = outer(5);\nconsole.log(add5(3)); // 输出8\n```\n\n内部函数可以访问外部函数的参数x。', 2, '2024-01-16 11:20:00', '2024-01-16 11:20:00', 25, TRUE),
(5, 2, '闭包的经典应用是创建私有变量：\n\n```javascript\nfunction createCounter() {\n    let count = 0;\n    return {\n        increment: () => ++count,\n        get: () => count\n    };\n}\n```', 22, '2024-01-16 13:30:00', '2024-01-16 13:30:00', 15, FALSE),
(6, 2, '要注意闭包可能导致内存泄漏，因为外部变量不会被垃圾回收。', 11, '2024-01-16 15:45:00', '2024-01-16 15:45:00', 8, FALSE),
(7, 2, '在循环中使用闭包要特别小心：\n\n```javascript\n// 错误的做法\nfor (var i = 0; i < 3; i++) {\n    setTimeout(() => console.log(i), 100); // 都输出3\n}\n\n// 正确的做法\nfor (let i = 0; i < 3; i++) {\n    setTimeout(() => console.log(i), 100); // 输出0,1,2\n}\n```', 23, '2024-01-17 08:20:00', '2024-01-17 08:20:00', 19, FALSE),
(8, 3, '索引创建的几个原则：\n\n1. 在WHERE子句中经常使用的列\n2. 在JOIN条件中使用的列\n3. 在ORDER BY中使用的列\n\n但要避免过度索引，因为会影响INSERT/UPDATE性能。', 9, '2024-01-17 16:45:00', '2024-01-17 16:45:00', 22, TRUE),
(9, 3, '复合索引的顺序很重要，遵循最左前缀原则：\n\n```sql\nCREATE INDEX idx_name_age ON users(name, age);\n-- 可以用于: WHERE name = "John"\n-- 可以用于: WHERE name = "John" AND age = 25\n-- 不能用于: WHERE age = 25\n```', 13, '2024-01-18 10:30:00', '2024-01-18 10:30:00', 16, FALSE),
(10, 4, 'useState是React的基础Hook：\n\n```jsx\nimport React, { useState } from "react";\n\nfunction Counter() {\n    const [count, setCount] = useState(0);\n    \n    return (\n        <div>\n            <p>Count: {count}</p>\n            <button onClick={() => setCount(count + 1)}>\n                增加\n            </button>\n        </div>\n    );\n}\n```', 4, '2024-01-18 13:15:00', '2024-01-18 13:15:00', 14, TRUE),
(11, 4, 'useState返回一个数组，第一个元素是当前状态值，第二个是更新函数。状态更新是异步的。', 10, '2024-01-18 15:30:00', '2024-01-18 15:30:00', 9, FALSE),
(12, 4, '如果新状态依赖于前一个状态，使用函数式更新：\n\n```jsx\nsetCount(prevCount => prevCount + 1);\n```', 6, '2024-01-19 09:45:00', '2024-01-19 09:45:00', 11, FALSE),
(13, 5, 'Django和Flask的选择取决于项目需求：\n\n**Django适合：**\n- 大型项目\n- 需要快速开发\n- 需要admin界面\n- 复杂的用户认证\n\n**Flask适合：**\n- 小型项目\n- 需要更多控制权\n- 微服务架构\n- 学习Web开发', 5, '2024-01-19 18:20:00', '2024-01-19 18:20:00', 32, TRUE),
(14, 5, 'Django是"batteries included"，Flask是"micro framework"。初学者推荐Django，经验丰富的开发者可能更喜欢Flask的灵活性。', 21, '2024-01-20 09:30:00', '2024-01-20 09:30:00', 18, FALSE),
(15, 5, '从学习角度，建议先学Flask理解Web开发原理，再学Django提高开发效率。', 1, '2024-01-20 11:45:00', '2024-01-20 11:45:00', 12, FALSE),
(16, 5, '性能方面两者差不多，主要看应用架构和数据库设计。', 14, '2024-01-20 14:10:00', '2024-01-20 14:10:00', 8, FALSE),
(17, 5, '生态系统方面Django更完整，Flask更灵活但需要自己选择组件。', 19, '2024-01-20 16:25:00', '2024-01-20 16:25:00', 15, FALSE),
(18, 6, 'Node.js Docker化的基本步骤：\n\n1. 创建Dockerfile：\n```dockerfile\nFROM node:16-alpine\nWORKDIR /app\nCOPY package*.json ./\nRUN npm ci --only=production\nCOPY . .\nEXPOSE 3000\nCMD ["node", "server.js"]\n```', 7, '2024-01-20 15:40:00', '2024-01-20 15:40:00', 24, TRUE),
(19, 6, '使用.dockerignore文件排除不必要的文件：\n```\nnode_modules\nnpm-debug.log\n.git\n.gitignore\nREADME.md\n.env\n.nyc_output\ncoverage\n.dockerfile\n```', 16, '2024-01-21 10:15:00', '2024-01-21 10:15:00', 16, FALSE),
(20, 6, '多阶段构建可以减小镜像大小：\n```dockerfile\n# 构建阶段\nFROM node:16 AS builder\nWORKDIR /app\nCOPY package*.json ./\nRUN npm ci\nCOPY . .\nRUN npm run build\n\n# 运行阶段\nFROM node:16-alpine\nWORKDIR /app\nCOPY --from=builder /app/dist ./dist\nCOPY --from=builder /app/node_modules ./node_modules\nCMD ["node", "dist/server.js"]\n```', 22, '2024-01-21 12:30:00', '2024-01-21 12:30:00', 19, FALSE),
(21, 6, '生产环境建议使用PM2：\n```dockerfile\nRUN npm install pm2 -g\nCMD ["pm2-runtime", "start", "ecosystem.config.js"]\n```', 14, '2024-01-21 14:45:00', '2024-01-21 14:45:00', 13, FALSE),
(22, 7, 'Git合并冲突的解决步骤：\n\n1. 拉取最新代码：`git pull`\n2. 查看冲突文件：`git status`\n3. 手动编辑冲突文件，删除冲突标记\n4. 添加解决后的文件：`git add .`\n5. 提交：`git commit`', 15, '2024-01-21 13:20:00', '2024-01-21 13:20:00', 18, TRUE),
(23, 7, '推荐使用可视化工具如VSCode的Git扩展或SourceTree来处理冲突，更直观。', 16, '2024-01-21 15:35:00', '2024-01-21 15:35:00', 12, FALSE),
(24, 7, '团队协作建议：\n- 经常拉取最新代码\n- 保持分支简洁\n- 使用rebase而不是merge保持历史清晰\n- 建立代码审查流程', 11, '2024-01-22 09:10:00', '2024-01-22 09:10:00', 15, FALSE),
(25, 8, 'SQL JOIN的区别：\n\n**INNER JOIN：** 只返回两表中匹配的记录\n**LEFT JOIN：** 返回左表所有记录，右表匹配的记录\n**RIGHT JOIN：** 返回右表所有记录，左表匹配的记录\n**FULL OUTER JOIN：** 返回两表所有记录', 9, '2024-01-22 17:30:00', '2024-01-22 17:30:00', 21, TRUE),
(26, 8, '图解说明：\n```\n表A: 1,2,3,4\n表B: 3,4,5,6\n\nINNER JOIN: 3,4\nLEFT JOIN: 1,2,3,4 (B中没有的用NULL)\nRIGHT JOIN: 3,4,5,6 (A中没有的用NULL)\nFULL OUTER: 1,2,3,4,5,6\n```', 13, '2024-01-23 08:45:00', '2024-01-23 08:45:00', 16, FALSE),
(27, 9, 'Vue.js组件通信方式：\n\n**父传子：** props\n```vue\n<!-- 父组件 -->\n<child-component :message="parentMessage" />\n\n<!-- 子组件 -->\nprops: ["message"]\n```\n\n**子传父：** $emit\n```vue\n// 子组件\nthis.$emit("update", data)\n\n// 父组件\n<child @update="handleUpdate" />\n```', 15, '2024-01-23 11:50:00', '2024-01-23 11:50:00', 16, TRUE),
(28, 9, '兄弟组件通信可以通过共同的父组件或者使用EventBus：\n```javascript\n// 创建EventBus\nVue.prototype.$bus = new Vue()\n\n// 发送事件\nthis.$bus.$emit("event-name", data)\n\n// 监听事件\nthis.$bus.$on("event-name", callback)\n```', 12, '2024-01-23 14:15:00', '2024-01-23 14:15:00', 11, FALSE),
(29, 9, '复杂状态管理建议使用Vuex，简单的可以用provide/inject：\n```vue\n// 祖先组件\nprovide: {\n  theme: "dark"\n}\n\n// 后代组件\ninject: ["theme"]\n```', 23, '2024-01-24 10:20:00', '2024-01-24 10:20:00', 8, FALSE),
(30, 10, 'Python装饰器本质上是高阶函数：\n\n```python\ndef my_decorator(func):\n    def wrapper(*args, **kwargs):\n        print("函数执行前")\n        result = func(*args, **kwargs)\n        print("函数执行后")\n        return result\n    return wrapper\n\n@my_decorator\ndef hello():\n    print("Hello World")\n\n# 等价于 hello = my_decorator(hello)\n```', 5, '2024-01-24 14:45:00', '2024-01-24 14:45:00', 28, TRUE),
(31, 10, '装饰器可以带参数：\n```python\ndef repeat(times):\n    def decorator(func):\n        def wrapper(*args, **kwargs):\n            for _ in range(times):\n                result = func(*args, **kwargs)\n            return result\n        return wrapper\n    return decorator\n\n@repeat(3)\ndef greet():\n    print("Hello")\n```', 1, '2024-01-24 16:20:00', '2024-01-24 16:20:00', 19, FALSE),
(32, 10, '类装饰器：\n```python\nclass CountCalls:\n    def __init__(self, func):\n        self.func = func\n        self.count = 0\n    \n    def __call__(self, *args, **kwargs):\n        self.count += 1\n        print(f"调用次数: {self.count}")\n        return self.func(*args, **kwargs)\n```', 3, '2024-01-25 09:30:00', '2024-01-25 09:30:00', 15, FALSE),
(33, 10, 'functools.wraps保持函数元数据：\n```python\nfrom functools import wraps\n\ndef my_decorator(func):\n    @wraps(func)\n    def wrapper(*args, **kwargs):\n        return func(*args, **kwargs)\n    return wrapper\n```', 21, '2024-01-25 11:45:00', '2024-01-25 11:45:00', 12, FALSE),
(34, 11, 'REST API设计原则：\n\n1. **使用HTTP动词**：GET(查询)、POST(创建)、PUT(更新)、DELETE(删除)\n2. **资源导向的URL**：/users/123 而不是 /getUser?id=123\n3. **状态码**：200(成功)、201(创建)、404(未找到)、500(服务器错误)\n4. **版本控制**：/api/v1/users', 2, '2024-01-25 16:30:00', '2024-01-25 16:30:00', 26, TRUE),
(35, 11, 'URL命名规范：\n- 使用名词而非动词\n- 使用复数形式\n- 保持一致性\n- 使用连字符而非下划线\n\n```\nGET /api/v1/users          # 获取用户列表\nGET /api/v1/users/123      # 获取特定用户\nPOST /api/v1/users         # 创建用户\nPUT /api/v1/users/123      # 更新用户\nDELETE /api/v1/users/123   # 删除用户\n```', 11, '2024-01-26 08:15:00', '2024-01-26 08:15:00', 20, FALSE),
(36, 11, '响应格式统一：\n```json\n{\n  "success": true,\n  "data": {...},\n  "message": "操作成功",\n  "code": 200,\n  "timestamp": "2024-01-26T08:15:00Z"\n}\n```', 19, '2024-01-26 10:40:00', '2024-01-26 10:40:00', 16, FALSE),
(37, 11, '分页和过滤：\n```\nGET /api/v1/users?page=1&limit=20&sort=created_at&order=desc&filter=active\n```\n\n响应包含分页信息：\n```json\n{\n  "data": [...],\n  "pagination": {\n    "page": 1,\n    "limit": 20,\n    "total": 100,\n    "pages": 5\n  }\n}\n```', 14, '2024-01-26 12:55:00', '2024-01-26 12:55:00', 18, FALSE),
(38, 11, '错误处理：\n```json\n{\n  "success": false,\n  "error": {\n    "code": "VALIDATION_ERROR",\n    "message": "输入数据无效",\n    "details": [\n      {\n        "field": "email",\n        "message": "邮箱格式不正确"\n      }\n    ]\n  }\n}\n```', 6, '2024-01-26 15:20:00', '2024-01-26 15:20:00', 13, FALSE),
(39, 12, 'Flexbox的主要优势：\n\n1. **一维布局**：专门处理行或列的布局\n2. **自动对齐**：轻松实现垂直居中\n3. **弹性空间分配**：自动调整剩余空间\n4. **响应式友好**：容易适配不同屏幕\n\n```css\n.container {\n  display: flex;\n  justify-content: center; /* 水平居中 */\n  align-items: center;     /* 垂直居中 */\n  height: 100vh;\n}\n```', 20, '2024-01-26 13:50:00', '2024-01-26 13:50:00', 19, TRUE),
(40, 12, '常用的flex属性：\n```css\n.container {\n  display: flex;\n  flex-direction: row;    /* row, column, row-reverse, column-reverse */\n  flex-wrap: wrap;        /* nowrap, wrap, wrap-reverse */\n  justify-content: space-between; /* flex-start, center, space-around, space-evenly */\n  align-items: stretch;   /* flex-start, center, flex-end, baseline */\n}\n\n.item {\n  flex: 1;               /* flex-grow: 1, flex-shrink: 1, flex-basis: 0% */\n  align-self: center;    /* 单独设置对齐方式 */\n}\n```', 4, '2024-01-26 16:15:00', '2024-01-26 16:15:00', 14, FALSE),
(41, 12, '实用的Flexbox布局模式：\n\n**圣杯布局：**\n```css\n.header, .footer { flex: none; }\n.main { flex: 1; display: flex; }\n.sidebar { flex: none; width: 200px; }\n.content { flex: 1; }\n```\n\n**卡片网格：**\n```css\n.grid {\n  display: flex;\n  flex-wrap: wrap;\n  gap: 1rem;\n}\n.card {\n  flex: 1 1 300px; /* 最小宽度300px */\n}\n```', 15, '2024-01-27 09:25:00', '2024-01-27 09:25:00', 12, FALSE),
(42, 13, 'Spring Boot学习路径建议：\n\n**第一阶段：** 基础知识\n1. Java基础和面向对象\n2. Maven/Gradle构建工具\n3. Spring框架核心概念\n\n**第二阶段：** Spring Boot入门\n1. 自动配置原理\n2. Starter依赖\n3. 配置文件(application.yml)\n4. 创建第一个Web应用', 3, '2024-01-27 18:40:00', '2024-01-27 18:40:00', 15, TRUE),
(43, 13, '推荐的学习资源：\n1. 官方文档：spring.io\n2. 书籍：《Spring Boot实战》\n3. 在线课程：慕课网、极客时间\n4. 实战项目：Github上的开源项目\n\n从简单的Hello World开始，逐步添加数据库、安全认证等功能。', 2, '2024-01-28 10:20:00', '2024-01-28 10:20:00', 11, FALSE),
(44, 13, '实践项目建议：\n1. **博客系统**：练习CRUD操作\n2. **用户管理系统**：学习Spring Security\n3. **商城后台**：练习复杂业务逻辑\n4. **微服务项目**：学习Spring Cloud', 8, '2024-01-28 14:35:00', '2024-01-28 14:35:00', 8, FALSE),
(45, 14, '机器学习算法选择指南：\n\n**监督学习：**\n- 线性回归：连续数值预测\n- 逻辑回归：二分类问题\n- 决策树：可解释性强\n- 随机森林：处理过拟合\n- SVM：高维数据\n- 神经网络：复杂模式\n\n**无监督学习：**\n- K-means：聚类分析\n- PCA：降维\n- DBSCAN：密度聚类', 7, '2024-01-28 12:45:00', '2024-01-28 12:45:00', 35, TRUE),
(46, 14, '选择算法的考虑因素：\n\n1. **数据大小**：大数据用线性模型或SGD\n2. **特征数量**：高维用SVM或神经网络\n3. **可解释性**：需要解释用决策树或线性模型\n4. **训练时间**：快速原型用朴素贝叶斯或线性模型\n5. **准确性要求**：高精度用集成方法或深度学习', 3, '2024-01-28 15:20:00', '2024-01-28 15:20:00', 24, FALSE),
(47, 14, '实际工作流程：\n\n1. **数据探索**：了解数据分布和特征\n2. **基准模型**：先试简单模型建立基线\n3. **特征工程**：创建和选择有效特征\n4. **模型选择**：尝试多种算法\n5. **超参数调优**：使用网格搜索或贝叶斯优化\n6. **模型集成**：组合多个模型提高性能', 16, '2024-01-29 09:10:00', '2024-01-29 09:10:00', 19, FALSE),
(48, 14, '推荐的Python库：\n- **Scikit-learn**：传统机器学习\n- **TensorFlow/PyTorch**：深度学习\n- **XGBoost/LightGBM**：梯度提升\n- **Pandas**：数据处理\n- **Matplotlib/Seaborn**：数据可视化', 5, '2024-01-29 11:35:00', '2024-01-29 11:35:00', 16, FALSE),
(49, 14, '避免常见陷阱：\n\n1. **数据泄露**：未来信息不应用于预测\n2. **过拟合**：使用交叉验证评估\n3. **数据不平衡**：使用采样技术或调整权重\n4. **特征缩放**：某些算法需要标准化\n5. **验证集选择**：确保验证集代表性', 1, '2024-01-29 14:50:00', '2024-01-29 14:50:00', 21, FALSE),
(50, 14, '评估指标选择：\n\n**分类：**\n- 准确率：均衡数据集\n- 精确率/召回率：不均衡数据\n- F1分数：精确率和召回率的平衡\n- AUC-ROC：二分类性能\n\n**回归：**\n- MAE：平均绝对误差\n- RMSE：均方根误差\n- R²：决定系数', 13, '2024-01-29 16:25:00', '2024-01-29 16:25:00', 18, FALSE);

-- =============================================================================
-- 插入问题标签关联数据
-- =============================================================================
INSERT INTO question_tags (question_id, tag_id) VALUES
(1, 1), (1, 18),  -- Python, Database
(2, 2),           -- JavaScript
(3, 8), (3, 9), (3, 18),  -- MySQL, SQL, Database
(4, 6), (4, 2),   -- React, JavaScript
(5, 10), (5, 11), (5, 1),  -- Django, Flask, Python
(6, 14), (6, 7),  -- Docker, Node.js
(7, 15),          -- Git
(8, 9), (8, 18),  -- SQL, Database
(9, 12), (9, 2),  -- Vue.js, JavaScript
(10, 1),          -- Python
(11, 19),         -- API
(12, 5), (12, 4), -- CSS, HTML
(13, 3),          -- Java
(14, 16), (14, 1), -- Machine Learning, Python
(15, 13), (15, 6), (15, 2), -- Angular, React, JavaScript
(16, 18),         -- Database
(17, 1),          -- Python
(18, 14),         -- Docker
(19, 2),          -- JavaScript
(20, 18),         -- Database
(21, 19),         -- API
(22, 2),          -- JavaScript
(23, 20),         -- Security
(24, 18),         -- Database
(25, 6), (25, 2), -- React, JavaScript
(26, 20),         -- Security
(27, 1),          -- Python
(28, 14),         -- Docker
(29, 12), (29, 2), -- Vue.js, JavaScript
(30, 14);         -- Docker

-- =============================================================================
-- 插入评论数据 (40个评论)
-- =============================================================================
INSERT INTO comments (post_type, post_id, user_id, text, creation_date, score) VALUES
('question', 1, 3, '这是一个很好的问题，我刚开始学Python时也遇到过。', '2024-01-15 11:15:00', 2),
('question', 2, 5, '闭包确实是JavaScript的难点，需要多练习。', '2024-01-16 10:30:00', 3),
('answer', 1, 1, '感谢分享！pandas确实是处理数据的利器。', '2024-01-15 13:45:00', 5),
('answer', 4, 22, '代码示例很清晰，一下就明白了。', '2024-01-16 12:30:00', 4),
('question', 3, 8, '索引优化是数据库性能的关键。', '2024-01-17 15:20:00', 2),
('answer', 8, 13, '最左前缀原则经常被忽略，很重要的概念。', '2024-01-17 18:10:00', 6),
('question', 5, 14, 'Django vs Flask是永恒的话题。', '2024-01-19 17:30:00', 1),
('answer', 13, 21, '总结得很全面，帮助很大！', '2024-01-19 19:45:00', 7),
('question', 6, 16, 'Docker化部署确实是现代开发的必备技能。', '2024-01-20 14:25:00', 3),
('answer', 18, 22, '多阶段构建真的能显著减小镜像大小。', '2024-01-20 16:50:00', 5),
('question', 7, 11, 'Git冲突处理是团队协作的基本功。', '2024-01-21 11:40:00', 2),
('answer', 22, 16, '可视化工具确实更容易理解冲突。', '2024-01-21 14:15:00', 4),
('question', 10, 1, '装饰器是Python的高级特性，值得深入学习。', '2024-01-24 13:20:00', 4),
('answer', 30, 5, '例子很生动，容易理解装饰器的本质。', '2024-01-24 15:30:00', 8),
('question', 11, 19, 'REST API设计规范很重要，影响系统可维护性。', '2024-01-25 15:45:00', 3),
('answer', 34, 2, '这些原则在实际项目中都很实用。', '2024-01-25 17:15:00', 6),
('question', 14, 16, '机器学习算法选择确实是个难题。', '2024-01-28 11:30:00', 5),
('answer', 45, 7, '分类很清晰，对初学者很有帮助。', '2024-01-28 14:20:00', 9),
('question', 15, 23, '前端框架选择要考虑项目需求和团队技能。', '2024-01-29 14:35:00', 2),
('question', 20, 9, 'Redis缓存策略设计需要考虑业务场景。', '2024-02-03 13:45:00', 3),
('question', 21, 4, 'GraphQL确实是API设计的新趋势。', '2024-02-04 17:30:00', 2),
('question', 23, 6, '服务器安全配置不能忽视，很重要。', '2024-02-06 14:20:00', 4),
('question', 27, 11, 'Python爬虫要注意遵守robots.txt。', '2024-02-10 12:45:00', 3),
('question', 30, 14, 'DevOps工具链选择要考虑团队规模。', '2024-02-13 11:15:00', 2),
('answer', 2, 4, 'csv模块对于简单需求足够了。', '2024-01-15 15:20:00', 3),
('answer', 5, 11, '闭包在事件处理中经常用到。', '2024-01-16 14:15:00', 4),
('answer', 9, 8, '复合索引的设计确实需要仔细考虑。', '2024-01-18 11:45:00', 5),
('answer', 11, 4, 'useState是React Hooks的基础。', '2024-01-18 16:20:00', 2),
('answer', 14, 1, 'Flask的灵活性确实是优势。', '2024-01-20 10:30:00', 6),
('answer', 19, 7, '.dockerignore很容易被忽略。', '2024-01-21 11:30:00', 3),
('answer', 23, 11, '可视化工具确实提高效率。', '2024-01-21 16:40:00', 4),
('answer', 27, 12, '兄弟组件通信EventBus是经典方案。', '2024-01-23 15:30:00', 5),
('answer', 31, 3, '装饰器带参数的用法很巧妙。', '2024-01-24 17:15:00', 7),
('answer', 35, 19, 'API命名规范确实要保持一致。', '2024-01-26 09:30:00', 4),
('answer', 39, 15, 'Flexbox确实解决了很多布局难题。', '2024-01-26 15:40:00', 6),
('answer', 42, 2, 'Spring Boot学习要循序渐进。', '2024-01-27 19:20:00', 3),
('answer', 46, 16, '算法选择要考虑多个维度。', '2024-01-28 16:30:00', 8),
('answer', 25, 9, 'SQL JOIN确实容易混淆。', '2024-01-22 18:45:00', 3),
('answer', 40, 20, 'Flexbox属性需要多练习。', '2024-01-26 17:30:00', 4),
('answer', 49, 5, '避免这些陷阱能提高模型质量。', '2024-01-29 16:10:00', 7);

-- =============================================================================
-- 插入投票数据 (100个投票)
-- =============================================================================
INSERT INTO votes (post_type, post_id, user_id, vote_type, creation_date) VALUES
-- 问题投票
('question', 1, 5, 'up', '2024-01-15 12:00:00'),
('question', 1, 3, 'up', '2024-01-15 13:15:00'),
('question', 1, 21, 'up', '2024-01-15 14:30:00'),
('question', 2, 2, 'up', '2024-01-16 10:45:00'),
('question', 2, 22, 'up', '2024-01-16 11:30:00'),
('question', 2, 11, 'up', '2024-01-16 12:45:00'),
('question', 3, 9, 'up', '2024-01-17 15:45:00'),
('question', 3, 13, 'up', '2024-01-17 16:30:00'),
('question', 4, 6, 'up', '2024-01-18 12:15:00'),
('question', 4, 10, 'up', '2024-01-18 13:45:00'),
('question', 5, 5, 'up', '2024-01-19 17:15:00'),
('question', 5, 21, 'up', '2024-01-19 18:30:00'),
('question', 5, 1, 'up', '2024-01-19 19:45:00'),
('question', 6, 7, 'up', '2024-01-20 14:15:00'),
('question', 6, 16, 'up', '2024-01-20 15:30:00'),
('question', 7, 15, 'up', '2024-01-21 11:30:00'),
('question', 7, 16, 'up', '2024-01-21 12:45:00'),
('question', 8, 9, 'up', '2024-01-22 16:15:00'),
('question', 8, 13, 'up', '2024-01-22 17:30:00'),
('question', 9, 15, 'up', '2024-01-23 10:30:00'),
('question', 10, 1, 'up', '2024-01-24 13:15:00'),
('question', 10, 3, 'up', '2024-01-24 14:30:00'),
('question', 10, 21, 'up', '2024-01-24 15:45:00'),

-- 回答投票 (高分回答)
('answer', 1, 3, 'up', '2024-01-15 13:00:00'),
('answer', 1, 21, 'up', '2024-01-15 14:15:00'),
('answer', 1, 1, 'up', '2024-01-15 15:30:00'),
('answer', 4, 2, 'up', '2024-01-16 12:00:00'),
('answer', 4, 22, 'up', '2024-01-16 13:15:00'),
('answer', 4, 11, 'up', '2024-01-16 14:30:00'),
('answer', 8, 13, 'up', '2024-01-17 17:15:00'),
('answer', 8, 8, 'up', '2024-01-17 18:30:00'),
('answer', 10, 6, 'up', '2024-01-18 14:00:00'),
('answer', 10, 4, 'up', '2024-01-18 15:15:00'),
('answer', 13, 21, 'up', '2024-01-19 19:00:00'),
('answer', 13, 1, 'up', '2024-01-19 20:15:00'),
('answer', 13, 14, 'up', '2024-01-19 21:30:00'),
('answer', 18, 22, 'up', '2024-01-20 16:15:00'),
('answer', 18, 14, 'up', '2024-01-20 17:30:00'),
('answer', 22, 16, 'up', '2024-01-21 14:00:00'),
('answer', 22, 11, 'up', '2024-01-21 15:15:00'),
('answer', 25, 13, 'up', '2024-01-22 18:00:00'),
('answer', 25, 8, 'up', '2024-01-22 19:15:00'),
('answer', 27, 12, 'up', '2024-01-23 12:15:00'),
('answer', 27, 23, 'up', '2024-01-23 13:30:00'),
('answer', 30, 1, 'up', '2024-01-24 15:00:00'),
('answer', 30, 3, 'up', '2024-01-24 16:15:00'),
('answer', 30, 21, 'up', '2024-01-24 17:30:00'),
('answer', 34, 11, 'up', '2024-01-25 17:00:00'),
('answer', 34, 19, 'up', '2024-01-25 18:15:00'),
('answer', 39, 4, 'up', '2024-01-26 14:30:00'),
('answer', 39, 15, 'up', '2024-01-26 15:45:00'),
('answer', 42, 2, 'up', '2024-01-27 19:00:00'),
('answer', 42, 8, 'up', '2024-01-27 20:15:00'),
('answer', 45, 3, 'up', '2024-01-28 13:30:00'),
('answer', 45, 16, 'up', '2024-01-28 14:45:00'),
('answer', 45, 5, 'up', '2024-01-28 16:00:00'),

-- 收藏投票
('question', 5, 14, 'favorite', '2024-01-19 20:00:00'),
('question', 5, 19, 'favorite', '2024-01-19 21:15:00'),
('question', 10, 5, 'favorite', '2024-01-24 16:00:00'),
('question', 10, 1, 'favorite', '2024-01-24 17:15:00'),
('question', 14, 16, 'favorite', '2024-01-28 15:00:00'),
('question', 14, 5, 'favorite', '2024-01-28 16:15:00'),
('question', 14, 1, 'favorite', '2024-01-28 17:30:00'),

-- 一些踩票
('answer', 2, 7, 'down', '2024-01-15 16:00:00'),
('answer', 6, 12, 'down', '2024-01-16 17:00:00'),
('question', 25, 18, 'down', '2024-02-08 11:00:00'),

-- 更多赞票以增加分数
('question', 11, 6, 'up', '2024-01-25 16:00:00'),
('question', 11, 14, 'up', '2024-01-25 17:15:00'),
('question', 11, 19, 'up', '2024-01-25 18:30:00'),
('question', 14, 7, 'up', '2024-01-28 12:15:00'),
('question', 14, 3, 'up', '2024-01-28 13:30:00'),
('question', 14, 16, 'up', '2024-01-28 14:45:00'),
('question', 15, 4, 'up', '2024-01-29 15:00:00'),
('question', 15, 23, 'up', '2024-01-29 16:15:00'),
('question', 23, 6, 'up', '2024-02-06 15:00:00'),
('question', 23, 14, 'up', '2024-02-06 16:15:00'),
('question', 30, 14, 'up', '2024-02-13 11:30:00'),
('question', 30, 6, 'up', '2024-02-13 12:45:00'),

-- 更多回答投票
('answer', 14, 5, 'up', '2024-01-20 11:00:00'),
('answer', 15, 21, 'up', '2024-01-20 12:15:00'),
('answer', 17, 19, 'up', '2024-01-20 17:00:00'),
('answer', 20, 16, 'up', '2024-01-21 13:15:00'),
('answer', 21, 22, 'up', '2024-01-21 15:00:00'),
('answer', 24, 16, 'up', '2024-01-22 10:00:00'),
('answer', 26, 9, 'up', '2024-01-23 09:30:00'),
('answer', 28, 15, 'up', '2024-01-23 15:00:00'),
('answer', 31, 5, 'up', '2024-01-24 17:00:00'),
('answer', 32, 1, 'up', '2024-01-25 10:15:00'),
('answer', 35, 2, 'up', '2024-01-26 09:00:00'),
('answer', 36, 11, 'up', '2024-01-26 11:30:00'),
('answer', 37, 19, 'up', '2024-01-26 13:45:00'),
('answer', 40, 20, 'up', '2024-01-26 17:00:00'),
('answer', 43, 3, 'up', '2024-01-28 11:00:00'),
('answer', 46, 7, 'up', '2024-01-28 16:00:00'),
('answer', 47, 3, 'up', '2024-01-29 10:00:00'),
('answer', 48, 16, 'up', '2024-01-29 12:15:00'),
('answer', 49, 7, 'up', '2024-01-29 15:30:00'),
('answer', 50, 1, 'up', '2024-01-29 17:00:00');

-- =============================================================================
-- 插入用户徽章关联数据
-- =============================================================================
INSERT INTO user_badges (user_id, badge_id, award_date, tag_based_tag) VALUES
-- 基础徽章
(1, 1, '2024-01-15 11:00:00', NULL),  -- Supporter
(1, 4, '2024-01-15 10:30:00', NULL),  -- Student
(1, 5, '2024-01-15 15:00:00', NULL),  -- Teacher
(2, 1, '2024-01-16 09:00:00', NULL),
(2, 5, '2024-01-16 12:00:00', NULL),
(3, 1, '2024-01-17 14:00:00', NULL),
(3, 2, '2024-01-17 16:00:00', NULL),  -- Editor
(4, 1, '2024-01-18 10:00:00', NULL),
(4, 4, '2024-01-18 11:20:00', NULL),
(5, 1, '2024-01-19 15:00:00', NULL),
(5, 4, '2024-01-19 16:45:00', NULL),
(5, 15, '2024-01-24 15:30:00', 'python'),  -- Python标签徽章

-- 质量徽章
(1, 6, '2024-01-16 12:00:00', NULL),  -- Nice Question
(2, 6, '2024-01-17 10:00:00', NULL),
(4, 6, '2024-01-19 12:00:00', NULL),
(5, 7, '2024-01-20 18:00:00', NULL),  -- Good Question
(7, 6, '2024-01-28 16:00:00', NULL),
(5, 9, '2024-01-25 17:00:00', NULL),  -- Nice Answer
(2, 9, '2024-01-26 18:00:00', NULL),
(7, 10, '2024-01-29 15:00:00', NULL), -- Good Answer

-- 浏览量徽章
(1, 12, '2024-01-16 20:00:00', NULL), -- Popular Question
(2, 12, '2024-01-17 21:00:00', NULL),
(4, 12, '2024-01-19 22:00:00', NULL),
(5, 13, '2024-01-21 10:00:00', NULL), -- Notable Question
(7, 12, '2024-01-29 18:00:00', NULL),
(14, 13, '2024-01-30 12:00:00', NULL),

-- 更多用户获得徽章
(6, 1, '2024-01-20 12:00:00', NULL),
(6, 4, '2024-01-20 13:10:00', NULL),
(7, 1, '2024-01-21 09:00:00', NULL),
(8, 1, '2024-01-22 14:00:00', NULL),
(9, 1, '2024-01-22 15:00:00', NULL),
(10, 1, '2024-01-18 12:00:00', NULL),
(10, 4, '2024-01-18 11:20:00', NULL),
(11, 1, '2024-01-25 14:00:00', NULL),
(12, 1, '2024-02-08 10:00:00', NULL),
(13, 1, '2024-01-17 15:00:00', NULL),
(13, 2, '2024-01-18 09:00:00', NULL),
(14, 1, '2024-02-09 13:00:00', NULL),
(15, 1, '2024-01-23 10:00:00', NULL),
(15, 4, '2024-01-23 09:40:00', NULL),
(16, 1, '2024-01-21 11:00:00', NULL),
(21, 1, '2024-01-19 17:00:00', NULL),
(21, 4, '2024-01-19 16:45:00', NULL),
(22, 1, '2024-01-20 14:00:00', NULL),
(23, 1, '2024-02-05 11:00:00', NULL);

-- =============================================================================
-- 插入编辑历史数据
-- =============================================================================
INSERT INTO post_history (post_type, post_id, revision_guid, creation_date, user_id, history_type, text, comment) VALUES
('question', 1, 'a1b2c3d4-e5f6-7890-abcd-ef1234567890', '2024-01-15 10:30:00', 1, 'created', NULL, '创建问题'),
('question', 1, 'b2c3d4e5-f6g7-8901-bcde-f23456789012', '2024-01-15 14:45:00', 1, 'body_edited', NULL, '添加更多细节'),
('answer', 1, 'c3d4e5f6-g7h8-9012-cdef-345678901234', '2024-01-15 12:30:00', 5, 'created', NULL, '创建回答'),
('question', 2, 'd4e5f6g7-h8i9-0123-defg-456789012345', '2024-01-16 09:15:00', 4, 'created', NULL, '创建问题'),
('answer', 4, 'e5f6g7h8-i9j0-1234-efgh-567890123456', '2024-01-16 11:20:00', 2, 'created', NULL, '创建回答'),
('answer', 4, 'f6g7h8i9-j0k1-2345-fghi-678901234567', '2024-01-16 15:30:00', 2, 'body_edited', NULL, '完善代码示例'),
('question', 5, 'g7h8i9j0-k1l2-3456-ghij-789012345678', '2024-01-19 16:45:00', 21, 'created', NULL, '创建问题'),
('answer', 13, 'h8i9j0k1-l2m3-4567-hijk-890123456789', '2024-01-19 18:20:00', 5, 'created', NULL, '创建回答'),
('answer', 13, 'i9j0k1l2-m3n4-5678-ijkl-901234567890', '2024-01-20 09:15:00', 5, 'body_edited', NULL, '添加更多对比'),
('question', 10, 'j0k1l2m3-n4o5-6789-jklm-012345678901', '2024-01-24 12:30:00', 5, 'created', NULL, '创建问题'),
('answer', 30, 'k1l2m3n4-o5p6-7890-klmn-123456789012', '2024-01-24 14:45:00', 5, 'created', NULL, '创建回答'),
('question', 14, 'l2m3n4o5-p6q7-8901-lmno-234567890123', '2024-01-28 10:35:00', 7, 'created', NULL, '创建问题'),
('answer', 45, 'm3n4o5p6-q7r8-9012-mnop-345678901234', '2024-01-28 12:45:00', 7, 'created', NULL, '创建回答'),
('answer', 45, 'n4o5p6q7-r8s9-0123-nopq-456789012345', '2024-01-28 16:20:00', 7, 'body_edited', NULL, '补充算法分类'),
('question', 23, 'o5p6q7r8-s9t0-1234-opqr-567890123456', '2024-02-06 13:35:00', 11, 'created', NULL, '创建问题'),
('question', 3, 'p6q7r8s9-t0u1-2345-pqrs-678901234567', '2024-01-18 11:00:00', 13, 'tags_edited', NULL, '添加相关标签'),
('question', 6, 'q7r8s9t0-u1v2-3456-qrst-789012345678', '2024-01-21 10:30:00', 22, 'title_edited', NULL, '优化标题表达'),
('answer', 18, 'r8s9t0u1-v2w3-4567-rstu-890123456789', '2024-01-20 15:40:00', 7, 'created', NULL, '创建回答'),
('answer', 22, 's9t0u1v2-w3x4-5678-stuv-901234567890', '2024-01-21 13:20:00', 15, 'created', NULL, '创建回答'),
('answer', 34, 't0u1v2w3-x4y5-6789-tuvw-012345678901', '2024-01-25 16:30:00', 2, 'created', NULL, '创建回答');

-- 启用外键检查
SET FOREIGN_KEY_CHECKS = 1;

-- =============================================================================
-- 更新标签使用次数
-- =============================================================================
UPDATE tags SET count = (
    SELECT COUNT(*) FROM question_tags WHERE question_tags.tag_id = tags.tag_id
);

-- =============================================================================
-- 更新问题的回答数量
-- =============================================================================
UPDATE questions SET answer_count = (
    SELECT COUNT(*) FROM answers WHERE answers.question_id = questions.question_id
);

-- =============================================================================
-- 更新问题和回答的得分 (基于投票)
-- =============================================================================
UPDATE questions SET score = (
    SELECT COALESCE(SUM(CASE 
        WHEN vote_type = 'up' THEN 1 
        WHEN vote_type = 'down' THEN -1 
        ELSE 0 
    END), 0)
    FROM votes 
    WHERE votes.post_type = 'question' AND votes.post_id = questions.question_id
);

UPDATE answers SET score = (
    SELECT COALESCE(SUM(CASE 
        WHEN vote_type = 'up' THEN 1 
        WHEN vote_type = 'down' THEN -1 
        ELSE 0 
    END), 0)
    FROM votes 
    WHERE votes.post_type = 'answer' AND votes.post_id = answers.answer_id
);

-- =============================================================================
-- 更新问题的收藏数
-- =============================================================================
UPDATE questions SET favorite_count = (
    SELECT COUNT(*) 
    FROM votes 
    WHERE votes.post_type = 'question' 
    AND votes.post_id = questions.question_id 
    AND votes.vote_type = 'favorite'
);

-- =============================================================================
-- 更新徽章颁发次数
-- =============================================================================
UPDATE badges SET award_count = (
    SELECT COUNT(*) FROM user_badges WHERE user_badges.badge_id = badges.badge_id
);

-- =============================================================================
-- 初始化统计表数据
-- =============================================================================

-- 调用存储过程更新所有标签统计
DELIMITER //
CREATE PROCEDURE UpdateAllTagStatistics()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE tag_id_var INT;
    DECLARE tag_cursor CURSOR FOR SELECT tag_id FROM tags;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN tag_cursor;
    read_loop: LOOP
        FETCH tag_cursor INTO tag_id_var;
        IF done THEN
            LEAVE read_loop;
        END IF;
        CALL UpdateTagStatistics(tag_id_var);
    END LOOP;
    CLOSE tag_cursor;
END //
DELIMITER ;

-- 调用存储过程更新所有用户统计
DELIMITER //
CREATE PROCEDURE UpdateAllUserStatistics()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE user_id_var INT;
    DECLARE user_cursor CURSOR FOR SELECT user_id FROM users;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN user_cursor;
    read_loop: LOOP
        FETCH user_cursor INTO user_id_var;
        IF done THEN
            LEAVE read_loop;
        END IF;
        CALL UpdateUserStatistics(user_id_var);
    END LOOP;
    CLOSE user_cursor;
END //
DELIMITER ;

-- 执行统计更新
CALL UpdateAllTagStatistics();
CALL UpdateAllUserStatistics();

-- 删除临时存储过程
DROP PROCEDURE UpdateAllTagStatistics;
DROP PROCEDURE UpdateAllUserStatistics;

-- =============================================================================
-- 数据插入完成信息
-- =============================================================================
SELECT 
    '测试数据插入完成！' as Status,
    CONCAT('用户: ', (SELECT COUNT(*) FROM users), '个') as Users,
    CONCAT('问题: ', (SELECT COUNT(*) FROM questions), '个') as Questions,
    CONCAT('回答: ', (SELECT COUNT(*) FROM answers), '个') as Answers,
    CONCAT('评论: ', (SELECT COUNT(*) FROM comments), '个') as Comments,
    CONCAT('标签: ', (SELECT COUNT(*) FROM tags), '个') as Tags,
    CONCAT('投票: ', (SELECT COUNT(*) FROM votes), '个') as Votes;

-- 显示一些统计信息
SELECT '=== 热门问题 ===' as Info;
SELECT question_id, title, score, view_count, answer_count 
FROM questions 
ORDER BY score DESC 
LIMIT 5;

SELECT '=== 活跃用户 ===' as Info;
SELECT u.user_id, u.display_name, u.reputation, us.question_count, us.answer_count, us.total_score
FROM users u
LEFT JOIN user_statistics us ON u.user_id = us.user_id
ORDER BY u.reputation DESC
LIMIT 5;

SELECT '=== 热门标签 ===' as Info;
SELECT t.name, t.count, ts.question_count, ts.avg_question_score
FROM tags t
LEFT JOIN tag_statistics ts ON t.tag_id = ts.tag_id
ORDER BY t.count DESC
LIMIT 10;
