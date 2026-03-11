from datetime import datetime
from flask_sqlalchemy import SQLAlchemy

db = SQLAlchemy()

class User(db.Model):
    """用户模型"""
    __tablename__ = 'users'
    
    user_id = db.Column(db.Integer, primary_key=True)
    display_name = db.Column(db.String(100), nullable=False)
    reputation = db.Column(db.Integer, default=1)
    creation_date = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    last_access_date = db.Column(db.DateTime)
    views = db.Column(db.Integer, default=0)
    up_votes = db.Column(db.Integer, default=0)
    down_votes = db.Column(db.Integer, default=0)
    email = db.Column(db.String(255))
    website_url = db.Column(db.String(500))
    location = db.Column(db.String(255))
    about_me = db.Column(db.Text)
    
    # 关系
    questions = db.relationship('Question', backref='owner', lazy='dynamic')
    answers = db.relationship('Answer', backref='owner', lazy='dynamic')
    comments = db.relationship('Comment', backref='user', lazy='dynamic')
    votes = db.relationship('Vote', backref='user', lazy='dynamic')
    badges = db.relationship('UserBadge', backref='user', lazy='dynamic')
    statistics = db.relationship('UserStatistic', backref='user', uselist=False)
    
    def to_dict(self):
        return {
            'user_id': self.user_id,
            'display_name': self.display_name,
            'reputation': self.reputation,
            'creation_date': self.creation_date.isoformat() if self.creation_date else None,
            'last_access_date': self.last_access_date.isoformat() if self.last_access_date else None,
            'views': self.views,
            'up_votes': self.up_votes,
            'down_votes': self.down_votes,
            'email': self.email,
            'website_url': self.website_url,
            'location': self.location,
            'about_me': self.about_me
        }

class Tag(db.Model):
    """标签模型"""
    __tablename__ = 'tags'
    
    tag_id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False, unique=True)
    description = db.Column(db.Text)
    count = db.Column(db.Integer, default=0)
    excerpt_post_id = db.Column(db.Integer)
    wiki_post_id = db.Column(db.Integer)
    is_required = db.Column(db.Boolean, default=False)
    is_moderator_only = db.Column(db.Boolean, default=False)
    
    # 关系
    questions = db.relationship('QuestionTag', backref='tag', lazy='dynamic')
    statistics = db.relationship('TagStatistic', backref='tag', uselist=False)
    
    def to_dict(self):
        return {
            'tag_id': self.tag_id,
            'name': self.name,
            'description': self.description,
            'count': self.count,
            'excerpt_post_id': self.excerpt_post_id,
            'wiki_post_id': self.wiki_post_id,
            'is_required': self.is_required,
            'is_moderator_only': self.is_moderator_only
        }

class Badge(db.Model):
    """徽章模型"""
    __tablename__ = 'badges'
    
    badge_id = db.Column(db.Integer, primary_key=True)
    name = db.Column(db.String(100), nullable=False)
    class_type = db.Column('class', db.Enum('Gold', 'Silver', 'Bronze'), nullable=False)
    tag_based = db.Column(db.Boolean, default=False)
    description = db.Column(db.Text)
    award_count = db.Column(db.Integer, default=0)
    
    # 关系
    users = db.relationship('UserBadge', backref='badge', lazy='dynamic')
    
    def to_dict(self):
        return {
            'badge_id': self.badge_id,
            'name': self.name,
            'class': self.class_type,
            'tag_based': self.tag_based,
            'description': self.description,
            'award_count': self.award_count
        }

class Question(db.Model):
    """问题模型"""
    __tablename__ = 'questions'
    
    question_id = db.Column(db.Integer, primary_key=True)
    title = db.Column(db.String(500), nullable=False)
    body = db.Column(db.Text, nullable=False)
    owner_id = db.Column(db.Integer, db.ForeignKey('users.user_id'))
    creation_date = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    last_activity_date = db.Column(db.DateTime)
    score = db.Column(db.Integer, default=0)
    view_count = db.Column(db.Integer, default=0)
    answer_count = db.Column(db.Integer, default=0)
    favorite_count = db.Column(db.Integer, default=0)
    is_closed = db.Column(db.Boolean, default=False)
    close_reason = db.Column(db.String(200))
    
    # 关系
    answers = db.relationship('Answer', backref='question', lazy='dynamic')
    comments = db.relationship('Comment', lazy='dynamic', 
                             primaryjoin="and_(Comment.post_type=='question', Comment.post_id==Question.question_id)")
    tags = db.relationship('QuestionTag', backref='question', lazy='dynamic')
    votes = db.relationship('Vote', lazy='dynamic',
                          primaryjoin="and_(Vote.post_type=='question', Vote.post_id==Question.question_id)")
    
    def to_dict(self):
        return {
            'question_id': self.question_id,
            'title': self.title,
            'body': self.body,
            'owner_id': self.owner_id,
            'owner_name': self.owner.display_name if self.owner else None,
            'creation_date': self.creation_date.isoformat() if self.creation_date else None,
            'last_activity_date': self.last_activity_date.isoformat() if self.last_activity_date else None,
            'score': self.score,
            'view_count': self.view_count,
            'answer_count': self.answer_count,
            'favorite_count': self.favorite_count,
            'is_closed': self.is_closed,
            'close_reason': self.close_reason,
            'tags': [qt.tag.name for qt in self.tags]
        }

class Answer(db.Model):
    """回答模型"""
    __tablename__ = 'answers'
    
    answer_id = db.Column(db.Integer, primary_key=True)
    question_id = db.Column(db.Integer, db.ForeignKey('questions.question_id'), nullable=False)
    body = db.Column(db.Text, nullable=False)
    owner_id = db.Column(db.Integer, db.ForeignKey('users.user_id'))
    creation_date = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    last_activity_date = db.Column(db.DateTime)
    score = db.Column(db.Integer, default=0)
    is_accepted = db.Column(db.Boolean, default=False)
    
    # 关系
    comments = db.relationship('Comment', lazy='dynamic',
                             primaryjoin="and_(Comment.post_type=='answer', Comment.post_id==Answer.answer_id)")
    votes = db.relationship('Vote', lazy='dynamic',
                          primaryjoin="and_(Vote.post_type=='answer', Vote.post_id==Answer.answer_id)")
    
    def to_dict(self):
        return {
            'answer_id': self.answer_id,
            'question_id': self.question_id,
            'body': self.body,
            'owner_id': self.owner_id,
            'owner_name': self.owner.display_name if self.owner else None,
            'creation_date': self.creation_date.isoformat() if self.creation_date else None,
            'last_activity_date': self.last_activity_date.isoformat() if self.last_activity_date else None,
            'score': self.score,
            'is_accepted': self.is_accepted
        }

class Comment(db.Model):
    """评论模型"""
    __tablename__ = 'comments'
    
    comment_id = db.Column(db.Integer, primary_key=True)
    post_type = db.Column(db.Enum('question', 'answer'), nullable=False)
    post_id = db.Column(db.Integer, nullable=False)
    user_id = db.Column(db.Integer, db.ForeignKey('users.user_id'))
    text = db.Column(db.Text, nullable=False)
    creation_date = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    score = db.Column(db.Integer, default=0)
    
    def to_dict(self):
        return {
            'comment_id': self.comment_id,
            'post_type': self.post_type,
            'post_id': self.post_id,
            'user_id': self.user_id,
            'user_name': self.user.display_name if self.user else None,
            'text': self.text,
            'creation_date': self.creation_date.isoformat() if self.creation_date else None,
            'score': self.score
        }

class QuestionTag(db.Model):
    """问题标签关联模型"""
    __tablename__ = 'question_tags'
    
    id = db.Column(db.Integer, primary_key=True)
    question_id = db.Column(db.Integer, db.ForeignKey('questions.question_id'), nullable=False)
    tag_id = db.Column(db.Integer, db.ForeignKey('tags.tag_id'), nullable=False)
    
    def to_dict(self):
        return {
            'id': self.id,
            'question_id': self.question_id,
            'tag_id': self.tag_id,
            'question_title': self.question.title if self.question else None,
            'tag_name': self.tag.name if self.tag else None
        }

class UserBadge(db.Model):
    """用户徽章关联模型"""
    __tablename__ = 'user_badges'
    
    id = db.Column(db.Integer, primary_key=True)
    user_id = db.Column(db.Integer, db.ForeignKey('users.user_id'), nullable=False)
    badge_id = db.Column(db.Integer, db.ForeignKey('badges.badge_id'), nullable=False)
    award_date = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    tag_based_tag = db.Column(db.String(100))
    
    def to_dict(self):
        return {
            'id': self.id,
            'user_id': self.user_id,
            'badge_id': self.badge_id,
            'user_name': self.user.display_name if self.user else None,
            'badge_name': self.badge.name if self.badge else None,
            'badge_class': self.badge.class_type if self.badge else None,
            'award_date': self.award_date.isoformat() if self.award_date else None,
            'tag_based_tag': self.tag_based_tag
        }

class Vote(db.Model):
    """投票模型"""
    __tablename__ = 'votes'
    
    vote_id = db.Column(db.Integer, primary_key=True)
    post_type = db.Column(db.Enum('question', 'answer'), nullable=False)
    post_id = db.Column(db.Integer, nullable=False)
    user_id = db.Column(db.Integer, db.ForeignKey('users.user_id'))
    vote_type = db.Column(db.Enum('up', 'down', 'favorite', 'close', 'reopen'), nullable=False)
    creation_date = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    
    def to_dict(self):
        return {
            'vote_id': self.vote_id,
            'post_type': self.post_type,
            'post_id': self.post_id,
            'user_id': self.user_id,
            'user_name': self.user.display_name if self.user else None,
            'vote_type': self.vote_type,
            'creation_date': self.creation_date.isoformat() if self.creation_date else None
        }

class PostHistory(db.Model):
    """编辑历史模型"""
    __tablename__ = 'post_history'
    
    history_id = db.Column(db.Integer, primary_key=True)
    post_type = db.Column(db.Enum('question', 'answer'), nullable=False)
    post_id = db.Column(db.Integer, nullable=False)
    revision_guid = db.Column(db.String(36))
    creation_date = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    user_id = db.Column(db.Integer, db.ForeignKey('users.user_id'))
    history_type = db.Column(db.Enum('created', 'edited', 'title_edited', 'body_edited', 
                                   'tags_edited', 'closed', 'reopened', 'deleted', 'undeleted'), nullable=False)
    text = db.Column(db.Text)
    comment = db.Column(db.String(500))
    
    def to_dict(self):
        return {
            'history_id': self.history_id,
            'post_type': self.post_type,
            'post_id': self.post_id,
            'revision_guid': self.revision_guid,
            'creation_date': self.creation_date.isoformat() if self.creation_date else None,
            'user_id': self.user_id,
            'user_name': self.user.display_name if self.user else None,
            'history_type': self.history_type,
            'text': self.text,
            'comment': self.comment
        }

class TagStatistic(db.Model):
    """标签统计模型"""
    __tablename__ = 'tag_statistics'
    
    stat_id = db.Column(db.Integer, primary_key=True)
    tag_id = db.Column(db.Integer, db.ForeignKey('tags.tag_id'), nullable=False)
    question_count = db.Column(db.Integer, default=0)
    answer_count = db.Column(db.Integer, default=0)
    avg_question_score = db.Column(db.Numeric(10, 2), default=0.00)
    avg_answer_score = db.Column(db.Numeric(10, 2), default=0.00)
    total_views = db.Column(db.Integer, default=0)
    active_users = db.Column(db.Integer, default=0)
    last_updated = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    
    def to_dict(self):
        return {
            'stat_id': self.stat_id,
            'tag_id': self.tag_id,
            'tag_name': self.tag.name if self.tag else None,
            'question_count': self.question_count,
            'answer_count': self.answer_count,
            'avg_question_score': float(self.avg_question_score),
            'avg_answer_score': float(self.avg_answer_score),
            'total_views': self.total_views,
            'active_users': self.active_users,
            'last_updated': self.last_updated.isoformat() if self.last_updated else None
        }

class UserStatistic(db.Model):
    """用户统计模型"""
    __tablename__ = 'user_statistics'
    
    stat_id = db.Column(db.Integer, primary_key=True)
    user_id = db.Column(db.Integer, db.ForeignKey('users.user_id'), nullable=False)
    question_count = db.Column(db.Integer, default=0)
    answer_count = db.Column(db.Integer, default=0)
    comment_count = db.Column(db.Integer, default=0)
    total_score = db.Column(db.Integer, default=0)
    accepted_answers = db.Column(db.Integer, default=0)
    badges_gold = db.Column(db.Integer, default=0)
    badges_silver = db.Column(db.Integer, default=0)
    badges_bronze = db.Column(db.Integer, default=0)
    last_updated = db.Column(db.DateTime, nullable=False, default=datetime.utcnow)
    
    def to_dict(self):
        return {
            'stat_id': self.stat_id,
            'user_id': self.user_id,
            'user_name': self.user.display_name if self.user else None,
            'question_count': self.question_count,
            'answer_count': self.answer_count,
            'comment_count': self.comment_count,
            'total_score': self.total_score,
            'accepted_answers': self.accepted_answers,
            'badges_gold': self.badges_gold,
            'badges_silver': self.badges_silver,
            'badges_bronze': self.badges_bronze,
            'last_updated': self.last_updated.isoformat() if self.last_updated else None
        }
