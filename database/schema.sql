-- Stack Exchange数据库建表脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS stackoverflow_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE stackoverflow_db;

-- 删除已存在的表 (按依赖关系逆序删除)
DROP TABLE IF EXISTS user_statistics;
DROP TABLE IF EXISTS tag_statistics;
DROP TABLE IF EXISTS post_history;
DROP TABLE IF EXISTS votes;
DROP TABLE IF EXISTS user_badges;
DROP TABLE IF EXISTS question_tags;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS answers;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS badges;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS users;

-- =============================================================================
-- 核心实体表
-- =============================================================================

-- 1. 用户表
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '用户唯一标识',
    display_name VARCHAR(100) NOT NULL COMMENT '显示名称',
    reputation INT DEFAULT 1 COMMENT '声望值',
    creation_date DATETIME NOT NULL COMMENT '注册时间',
    last_access_date DATETIME COMMENT '最后访问时间',
    views INT DEFAULT 0 COMMENT '个人资料查看次数',
    up_votes INT DEFAULT 0 COMMENT '获得的赞数',
    down_votes INT DEFAULT 0 COMMENT '获得的踩数',
    email VARCHAR(255) COMMENT '邮箱地址',
    website_url VARCHAR(500) COMMENT '个人网站',
    location VARCHAR(255) COMMENT '所在地',
    about_me TEXT COMMENT '个人简介',
    
    INDEX idx_reputation (reputation),
    INDEX idx_creation_date (creation_date),
    INDEX idx_display_name (display_name)
) ENGINE=InnoDB COMMENT='用户信息表';

-- 2. 标签表
CREATE TABLE tags (
    tag_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '标签唯一标识',
    name VARCHAR(100) NOT NULL UNIQUE COMMENT '标签名称',
    description TEXT COMMENT '标签描述',
    count INT DEFAULT 0 COMMENT '使用次数',
    excerpt_post_id INT COMMENT '摘录帖子ID',
    wiki_post_id INT COMMENT 'Wiki帖子ID',
    is_required BOOLEAN DEFAULT FALSE COMMENT '是否必需标签',
    is_moderator_only BOOLEAN DEFAULT FALSE COMMENT '是否仅限版主',
    
    INDEX idx_name (name),
    INDEX idx_count (count)
) ENGINE=InnoDB COMMENT='标签信息表';

-- 3. 徽章表
CREATE TABLE badges (
    badge_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '徽章唯一标识',
    name VARCHAR(100) NOT NULL COMMENT '徽章名称',
    class ENUM('Gold', 'Silver', 'Bronze') NOT NULL COMMENT '徽章等级',
    tag_based BOOLEAN DEFAULT FALSE COMMENT '是否基于标签',
    description TEXT COMMENT '徽章描述',
    award_count INT DEFAULT 0 COMMENT '颁发次数',
    
    INDEX idx_class (class),
    INDEX idx_name (name)
) ENGINE=InnoDB COMMENT='徽章信息表';

-- 4. 问题表
CREATE TABLE questions (
    question_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '问题唯一标识',
    title VARCHAR(500) NOT NULL COMMENT '问题标题',
    body TEXT NOT NULL COMMENT '问题内容',
    owner_id INT COMMENT '提问者ID',
    creation_date DATETIME NOT NULL COMMENT '创建时间',
    last_activity_date DATETIME COMMENT '最后活动时间',
    score INT DEFAULT 0 COMMENT '得分',
    view_count INT DEFAULT 0 COMMENT '浏览次数',
    answer_count INT DEFAULT 0 COMMENT '回答数量',
    favorite_count INT DEFAULT 0 COMMENT '收藏次数',
    is_closed BOOLEAN DEFAULT FALSE COMMENT '是否已关闭',
    close_reason VARCHAR(200) COMMENT '关闭原因',
    
    FOREIGN KEY (owner_id) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_score (score),
    INDEX idx_creation_date (creation_date),
    INDEX idx_owner (owner_id),
    INDEX idx_view_count (view_count),
    FULLTEXT idx_title_body (title, body)
) ENGINE=InnoDB COMMENT='问题信息表';

-- 5. 回答表
CREATE TABLE answers (
    answer_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '回答唯一标识',
    question_id INT NOT NULL COMMENT '关联问题ID',
    body TEXT NOT NULL COMMENT '回答内容',
    owner_id INT COMMENT '回答者ID',
    creation_date DATETIME NOT NULL COMMENT '创建时间',
    last_activity_date DATETIME COMMENT '最后活动时间',
    score INT DEFAULT 0 COMMENT '得分',
    is_accepted BOOLEAN DEFAULT FALSE COMMENT '是否被采纳',
    
    FOREIGN KEY (question_id) REFERENCES questions(question_id) ON DELETE CASCADE,
    FOREIGN KEY (owner_id) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_question (question_id),
    INDEX idx_score (score),
    INDEX idx_owner (owner_id),
    INDEX idx_accepted (is_accepted),
    FULLTEXT idx_body (body)
) ENGINE=InnoDB COMMENT='回答信息表';

-- 6. 评论表
CREATE TABLE comments (
    comment_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '评论唯一标识',
    post_type ENUM('question', 'answer') NOT NULL COMMENT '帖子类型',
    post_id INT NOT NULL COMMENT '帖子ID',
    user_id INT COMMENT '评论者ID',
    text TEXT NOT NULL COMMENT '评论内容',
    creation_date DATETIME NOT NULL COMMENT '创建时间',
    score INT DEFAULT 0 COMMENT '得分',
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_post (post_type, post_id),
    INDEX idx_user (user_id),
    INDEX idx_creation_date (creation_date)
) ENGINE=InnoDB COMMENT='评论信息表';

-- =============================================================================
-- 关联表
-- =============================================================================

-- 7. 问题标签关联表
CREATE TABLE question_tags (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '关联唯一标识',
    question_id INT NOT NULL COMMENT '问题ID',
    tag_id INT NOT NULL COMMENT '标签ID',
    
    FOREIGN KEY (question_id) REFERENCES questions(question_id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(tag_id) ON DELETE CASCADE,
    UNIQUE KEY unique_question_tag (question_id, tag_id),
    INDEX idx_question (question_id),
    INDEX idx_tag (tag_id)
) ENGINE=InnoDB COMMENT='问题标签关联表';

-- 8. 用户徽章关联表
CREATE TABLE user_badges (
    id INT PRIMARY KEY AUTO_INCREMENT COMMENT '关联唯一标识',
    user_id INT NOT NULL COMMENT '用户ID',
    badge_id INT NOT NULL COMMENT '徽章ID',
    award_date DATETIME NOT NULL COMMENT '获得时间',
    tag_based_tag VARCHAR(100) COMMENT '基于标签的徽章对应标签',
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (badge_id) REFERENCES badges(badge_id) ON DELETE CASCADE,
    INDEX idx_user (user_id),
    INDEX idx_badge (badge_id),
    INDEX idx_award_date (award_date)
) ENGINE=InnoDB COMMENT='用户徽章关联表';

-- 9. 投票记录表
CREATE TABLE votes (
    vote_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '投票唯一标识',
    post_type ENUM('question', 'answer') NOT NULL COMMENT '帖子类型',
    post_id INT NOT NULL COMMENT '帖子ID',
    user_id INT COMMENT '投票者ID',
    vote_type ENUM('up', 'down', 'favorite', 'close', 'reopen') NOT NULL COMMENT '投票类型',
    creation_date DATETIME NOT NULL COMMENT '投票时间',
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_post (post_type, post_id),
    INDEX idx_user (user_id),
    INDEX idx_vote_type (vote_type),
    INDEX idx_creation_date (creation_date),
    UNIQUE KEY unique_user_post_vote (user_id, post_type, post_id, vote_type)
) ENGINE=InnoDB COMMENT='投票记录表';

-- 10. 编辑历史表
CREATE TABLE post_history (
    history_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '历史记录唯一标识',
    post_type ENUM('question', 'answer') NOT NULL COMMENT '帖子类型',
    post_id INT NOT NULL COMMENT '帖子ID',
    revision_guid VARCHAR(36) COMMENT '修订版本GUID',
    creation_date DATETIME NOT NULL COMMENT '编辑时间',
    user_id INT COMMENT '编辑者ID',
    history_type ENUM('created', 'edited', 'title_edited', 'body_edited', 'tags_edited', 'closed', 'reopened', 'deleted', 'undeleted') NOT NULL COMMENT '历史类型',
    text TEXT COMMENT '编辑后内容',
    comment VARCHAR(500) COMMENT '编辑说明',
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_post (post_type, post_id),
    INDEX idx_user (user_id),
    INDEX idx_creation_date (creation_date),
    INDEX idx_history_type (history_type)
) ENGINE=InnoDB COMMENT='编辑历史表';

-- =============================================================================
-- 统计分析表
-- =============================================================================

-- 11. 标签统计表
CREATE TABLE tag_statistics (
    stat_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '统计唯一标识',
    tag_id INT NOT NULL COMMENT '标签ID',
    question_count INT DEFAULT 0 COMMENT '问题数量',
    answer_count INT DEFAULT 0 COMMENT '回答数量',
    avg_question_score DECIMAL(10,2) DEFAULT 0.00 COMMENT '平均问题得分',
    avg_answer_score DECIMAL(10,2) DEFAULT 0.00 COMMENT '平均回答得分',
    total_views INT DEFAULT 0 COMMENT '总浏览量',
    active_users INT DEFAULT 0 COMMENT '活跃用户数',
    last_updated DATETIME NOT NULL COMMENT '最后更新时间',
    
    FOREIGN KEY (tag_id) REFERENCES tags(tag_id) ON DELETE CASCADE,
    UNIQUE KEY unique_tag_stat (tag_id),
    INDEX idx_question_count (question_count),
    INDEX idx_avg_score (avg_question_score)
) ENGINE=InnoDB COMMENT='标签统计表';

-- 12. 用户统计表
CREATE TABLE user_statistics (
    stat_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '统计唯一标识',
    user_id INT NOT NULL COMMENT '用户ID',
    question_count INT DEFAULT 0 COMMENT '问题数量',
    answer_count INT DEFAULT 0 COMMENT '回答数量',
    comment_count INT DEFAULT 0 COMMENT '评论数量',
    total_score INT DEFAULT 0 COMMENT '总得分',
    accepted_answers INT DEFAULT 0 COMMENT '被采纳回答数',
    badges_gold INT DEFAULT 0 COMMENT '金徽章数',
    badges_silver INT DEFAULT 0 COMMENT '银徽章数',
    badges_bronze INT DEFAULT 0 COMMENT '铜徽章数',
    last_updated DATETIME NOT NULL COMMENT '最后更新时间',
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_stat (user_id),
    INDEX idx_total_score (total_score),
    INDEX idx_question_count (question_count)
) ENGINE=InnoDB COMMENT='用户统计表';

-- =============================================================================
-- 视图定义
-- =============================================================================

-- 高质量问题视图
CREATE VIEW high_quality_questions AS
SELECT 
    q.question_id,
    q.title,
    q.score,
    q.view_count,
    q.answer_count,
    q.creation_date,
    u.display_name as owner_name,
    GROUP_CONCAT(t.name) as tags
FROM questions q
LEFT JOIN users u ON q.owner_id = u.user_id
LEFT JOIN question_tags qt ON q.question_id = qt.question_id
LEFT JOIN tags t ON qt.tag_id = t.tag_id
WHERE q.score >= 10 AND q.answer_count > 0
GROUP BY q.question_id, q.title, q.score, q.view_count, q.answer_count, q.creation_date, u.display_name
ORDER BY q.score DESC;

-- 活跃用户视图
CREATE VIEW active_users AS
SELECT 
    u.user_id,
    u.display_name,
    u.reputation,
    us.question_count,
    us.answer_count,
    us.total_score,
    us.accepted_answers,
    (us.badges_gold * 3 + us.badges_silver * 2 + us.badges_bronze) as badge_score
FROM users u
LEFT JOIN user_statistics us ON u.user_id = us.user_id
WHERE u.reputation > 100
ORDER BY u.reputation DESC;

-- 热门标签视图
CREATE VIEW popular_tags AS
SELECT 
    t.tag_id,
    t.name,
    t.count,
    ts.question_count,
    ts.avg_question_score,
    ts.total_views,
    ts.active_users
FROM tags t
LEFT JOIN tag_statistics ts ON t.tag_id = ts.tag_id
WHERE t.count > 0
ORDER BY t.count DESC;

-- =============================================================================
-- 存储过程
-- =============================================================================

-- 更新标签统计
DELIMITER //
CREATE PROCEDURE UpdateTagStatistics(IN tag_id_param INT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE q_count, a_count, total_views, active_users INT DEFAULT 0;
    DECLARE avg_q_score, avg_a_score DECIMAL(10,2) DEFAULT 0.00;
    
    -- 计算问题相关统计
    SELECT 
        COUNT(*),
        COALESCE(AVG(q.score), 0),
        COALESCE(SUM(q.view_count), 0)
    INTO q_count, avg_q_score, total_views
    FROM questions q
    JOIN question_tags qt ON q.question_id = qt.question_id
    WHERE qt.tag_id = tag_id_param;
    
    -- 计算回答相关统计
    SELECT 
        COUNT(*),
        COALESCE(AVG(a.score), 0)
    INTO a_count, avg_a_score
    FROM answers a
    JOIN questions q ON a.question_id = q.question_id
    JOIN question_tags qt ON q.question_id = qt.question_id
    WHERE qt.tag_id = tag_id_param;
    
    -- 计算活跃用户数
    SELECT COUNT(DISTINCT q.owner_id)
    INTO active_users
    FROM questions q
    JOIN question_tags qt ON q.question_id = qt.question_id
    WHERE qt.tag_id = tag_id_param AND q.owner_id IS NOT NULL;
    
    -- 更新或插入统计数据
    INSERT INTO tag_statistics (tag_id, question_count, answer_count, avg_question_score, avg_answer_score, total_views, active_users, last_updated)
    VALUES (tag_id_param, q_count, a_count, avg_q_score, avg_a_score, total_views, active_users, NOW())
    ON DUPLICATE KEY UPDATE
        question_count = q_count,
        answer_count = a_count,
        avg_question_score = avg_q_score,
        avg_answer_score = avg_a_score,
        total_views = total_views,
        active_users = active_users,
        last_updated = NOW();
END //
DELIMITER ;

-- 更新用户统计
DELIMITER //
CREATE PROCEDURE UpdateUserStatistics(IN user_id_param INT)
BEGIN
    DECLARE q_count, a_count, c_count, total_score, accepted_count INT DEFAULT 0;
    DECLARE gold_count, silver_count, bronze_count INT DEFAULT 0;
    
    -- 计算问题、回答、评论数量和总得分
    SELECT COUNT(*), COALESCE(SUM(score), 0)
    INTO q_count, total_score
    FROM questions
    WHERE owner_id = user_id_param;
    
    SELECT COUNT(*), COALESCE(SUM(score), 0)
    INTO a_count, @temp_score
    FROM answers
    WHERE owner_id = user_id_param;
    
    SET total_score = total_score + @temp_score;
    
    SELECT COUNT(*)
    INTO c_count
    FROM comments
    WHERE user_id = user_id_param;
    
    -- 计算被采纳的回答数
    SELECT COUNT(*)
    INTO accepted_count
    FROM answers
    WHERE owner_id = user_id_param AND is_accepted = TRUE;
    
    -- 计算各等级徽章数
    SELECT 
        SUM(CASE WHEN b.class = 'Gold' THEN 1 ELSE 0 END),
        SUM(CASE WHEN b.class = 'Silver' THEN 1 ELSE 0 END),
        SUM(CASE WHEN b.class = 'Bronze' THEN 1 ELSE 0 END)
    INTO gold_count, silver_count, bronze_count
    FROM user_badges ub
    JOIN badges b ON ub.badge_id = b.badge_id
    WHERE ub.user_id = user_id_param;
    
    -- 更新或插入统计数据
    INSERT INTO user_statistics (user_id, question_count, answer_count, comment_count, total_score, accepted_answers, badges_gold, badges_silver, badges_bronze, last_updated)
    VALUES (user_id_param, q_count, a_count, c_count, total_score, accepted_count, COALESCE(gold_count, 0), COALESCE(silver_count, 0), COALESCE(bronze_count, 0), NOW())
    ON DUPLICATE KEY UPDATE
        question_count = q_count,
        answer_count = a_count,
        comment_count = c_count,
        total_score = total_score,
        accepted_answers = accepted_count,
        badges_gold = COALESCE(gold_count, 0),
        badges_silver = COALESCE(silver_count, 0),
        badges_bronze = COALESCE(bronze_count, 0),
        last_updated = NOW();
END //
DELIMITER ;

-- 显示表创建完成信息
SELECT 'Stack Exchange数据库创建完成！' as 'Status',
       '共创建12张表：6张实体表、4张关联表、2张统计表' as 'Tables',
       '包含3个视图和2个存储过程' as 'Views_Procedures';

-- 显示所有表
SHOW TABLES;
