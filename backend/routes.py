from flask import Blueprint, jsonify, request
from models import *
from sqlalchemy import desc, func
from sqlalchemy.orm import joinedload

# 创建蓝图
api = Blueprint('api', __name__, url_prefix='/api')

def paginate_query(query, page=1, per_page=20):
    """分页查询辅助函数"""
    total = query.count()
    items = query.offset((page - 1) * per_page).limit(per_page).all()
    return {
        'items': [item.to_dict() for item in items],
        'total': total,
        'page': page,
        'per_page': per_page,
        'pages': (total + per_page - 1) // per_page
    }

@api.route('/health')
def health_check():
    """健康检查接口"""
    return jsonify({'status': 'healthy', 'message': 'Stack Exchange API is running'})

# =============================================================================
# 用户相关接口
# =============================================================================

@api.route('/users')
def get_users():
    """获取用户列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    sort_by = request.args.get('sort', 'reputation')  # reputation, creation_date, display_name
    
    query = User.query
    
    # 排序
    if sort_by == 'reputation':
        query = query.order_by(desc(User.reputation))
    elif sort_by == 'creation_date':
        query = query.order_by(desc(User.creation_date))
    elif sort_by == 'display_name':
        query = query.order_by(User.display_name)
    
    return jsonify(paginate_query(query, page, per_page))

@api.route('/users/<int:user_id>')
def get_user(user_id):
    """获取单个用户详情"""
    user = User.query.get_or_404(user_id)
    return jsonify(user.to_dict())

@api.route('/users/top')
def get_top_users():
    """获取声望最高的用户"""
    limit = request.args.get('limit', 10, type=int)
    users = User.query.order_by(desc(User.reputation)).limit(limit).all()
    return jsonify([user.to_dict() for user in users])

# =============================================================================
# 问题相关接口
# =============================================================================

@api.route('/questions')
def get_questions():
    """获取问题列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    sort_by = request.args.get('sort', 'creation_date')  # creation_date, score, view_count
    tag = request.args.get('tag')  # 按标签过滤
    
    query = Question.query.options(joinedload(Question.owner))
    
    # 标签过滤
    if tag:
        query = query.join(QuestionTag).join(Tag).filter(Tag.name == tag)
    
    # 排序
    if sort_by == 'score':
        query = query.order_by(desc(Question.score))
    elif sort_by == 'view_count':
        query = query.order_by(desc(Question.view_count))
    else:  # creation_date
        query = query.order_by(desc(Question.creation_date))
    
    return jsonify(paginate_query(query, page, per_page))

@api.route('/questions/<int:question_id>')
def get_question(question_id):
    """获取单个问题详情"""
    question = Question.query.options(joinedload(Question.owner)).get_or_404(question_id)
    return jsonify(question.to_dict())

@api.route('/questions/hot')
def get_hot_questions():
    """获取热门问题"""
    limit = request.args.get('limit', 10, type=int)
    questions = Question.query.filter(Question.score >= 10)\
        .order_by(desc(Question.score))\
        .limit(limit).all()
    return jsonify([q.to_dict() for q in questions])

@api.route('/questions/<int:question_id>/answers')
def get_question_answers(question_id):
    """获取问题的回答"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 10, type=int)
    
    question = Question.query.get_or_404(question_id)
    query = Answer.query.filter_by(question_id=question_id)\
        .options(joinedload(Answer.owner))\
        .order_by(desc(Answer.is_accepted), desc(Answer.score))
    
    return jsonify(paginate_query(query, page, per_page))

# =============================================================================
# 回答相关接口
# =============================================================================

@api.route('/answers')
def get_answers():
    """获取回答列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    sort_by = request.args.get('sort', 'creation_date')  # creation_date, score
    
    query = Answer.query.options(joinedload(Answer.owner))
    
    # 排序
    if sort_by == 'score':
        query = query.order_by(desc(Answer.score))
    else:  # creation_date
        query = query.order_by(desc(Answer.creation_date))
    
    return jsonify(paginate_query(query, page, per_page))

@api.route('/answers/<int:answer_id>')
def get_answer(answer_id):
    """获取单个回答详情"""
    answer = Answer.query.options(joinedload(Answer.owner)).get_or_404(answer_id)
    return jsonify(answer.to_dict())

@api.route('/answers/top')
def get_top_answers():
    """获取高分回答"""
    limit = request.args.get('limit', 10, type=int)
    answers = Answer.query.filter(Answer.score >= 10)\
        .order_by(desc(Answer.score))\
        .limit(limit).all()
    return jsonify([a.to_dict() for a in answers])

# =============================================================================
# 标签相关接口
# =============================================================================

@api.route('/tags')
def get_tags():
    """获取标签列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    sort_by = request.args.get('sort', 'count')  # count, name
    
    query = Tag.query
    
    # 排序
    if sort_by == 'count':
        query = query.order_by(desc(Tag.count))
    else:  # name
        query = query.order_by(Tag.name)
    
    return jsonify(paginate_query(query, page, per_page))

@api.route('/tags/<int:tag_id>')
def get_tag(tag_id):
    """获取单个标签详情"""
    tag = Tag.query.get_or_404(tag_id)
    return jsonify(tag.to_dict())

@api.route('/tags/popular')
def get_popular_tags():
    """获取热门标签"""
    limit = request.args.get('limit', 20, type=int)
    tags = Tag.query.filter(Tag.count > 0)\
        .order_by(desc(Tag.count))\
        .limit(limit).all()
    return jsonify([tag.to_dict() for tag in tags])

# =============================================================================
# 评论相关接口
# =============================================================================

@api.route('/comments')
def get_comments():
    """获取评论列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    post_type = request.args.get('post_type')  # question, answer
    post_id = request.args.get('post_id', type=int)
    
    query = Comment.query.options(joinedload(Comment.user))
    
    # 过滤
    if post_type:
        query = query.filter_by(post_type=post_type)
    if post_id:
        query = query.filter_by(post_id=post_id)
    
    query = query.order_by(desc(Comment.creation_date))
    
    return jsonify(paginate_query(query, page, per_page))

@api.route('/comments/<int:comment_id>')
def get_comment(comment_id):
    """获取单个评论详情"""
    comment = Comment.query.options(joinedload(Comment.user)).get_or_404(comment_id)
    return jsonify(comment.to_dict())

# =============================================================================
# 徽章相关接口
# =============================================================================

@api.route('/badges')
def get_badges():
    """获取徽章列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    badge_class = request.args.get('class')  # Gold, Silver, Bronze
    
    query = Badge.query
    
    # 过滤
    if badge_class:
        query = query.filter_by(class_type=badge_class)
    
    query = query.order_by(desc(Badge.award_count))
    
    return jsonify(paginate_query(query, page, per_page))

@api.route('/badges/<int:badge_id>')
def get_badge(badge_id):
    """获取单个徽章详情"""
    badge = Badge.query.get_or_404(badge_id)
    return jsonify(badge.to_dict())

# =============================================================================
# 用户徽章关联接口
# =============================================================================

@api.route('/user-badges')
def get_user_badges():
    """获取用户徽章关联列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    user_id = request.args.get('user_id', type=int)
    badge_class = request.args.get('class')  # Gold, Silver, Bronze
    
    query = UserBadge.query.options(
        joinedload(UserBadge.user),
        joinedload(UserBadge.badge)
    )
    
    # 过滤
    if user_id:
        query = query.filter_by(user_id=user_id)
    if badge_class:
        query = query.join(Badge).filter(Badge.class_type == badge_class)
    
    query = query.order_by(desc(UserBadge.award_date))
    
    return jsonify(paginate_query(query, page, per_page))

# =============================================================================
# 问题标签关联接口
# =============================================================================

@api.route('/question-tags')
def get_question_tags():
    """获取问题标签关联列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    question_id = request.args.get('question_id', type=int)
    tag_id = request.args.get('tag_id', type=int)
    
    query = QuestionTag.query.options(
        joinedload(QuestionTag.question),
        joinedload(QuestionTag.tag)
    )
    
    # 过滤
    if question_id:
        query = query.filter_by(question_id=question_id)
    if tag_id:
        query = query.filter_by(tag_id=tag_id)
    
    return jsonify(paginate_query(query, page, per_page))

# =============================================================================
# 投票相关接口
# =============================================================================

@api.route('/votes')
def get_votes():
    """获取投票列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    post_type = request.args.get('post_type')  # question, answer
    vote_type = request.args.get('vote_type')  # up, down, favorite, close, reopen
    user_id = request.args.get('user_id', type=int)
    
    query = Vote.query.options(joinedload(Vote.user))
    
    # 过滤
    if post_type:
        query = query.filter_by(post_type=post_type)
    if vote_type:
        query = query.filter_by(vote_type=vote_type)
    if user_id:
        query = query.filter_by(user_id=user_id)
    
    query = query.order_by(desc(Vote.creation_date))
    
    return jsonify(paginate_query(query, page, per_page))

# =============================================================================
# 编辑历史接口
# =============================================================================

@api.route('/post-history')
def get_post_history():
    """获取编辑历史列表"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    post_type = request.args.get('post_type')  # question, answer
    post_id = request.args.get('post_id', type=int)
    user_id = request.args.get('user_id', type=int)
    
    query = PostHistory.query.options(joinedload(PostHistory.user))
    
    # 过滤
    if post_type:
        query = query.filter_by(post_type=post_type)
    if post_id:
        query = query.filter_by(post_id=post_id)
    if user_id:
        query = query.filter_by(user_id=user_id)
    
    query = query.order_by(desc(PostHistory.creation_date))
    
    return jsonify(paginate_query(query, page, per_page))

# =============================================================================
# 统计相关接口
# =============================================================================

@api.route('/statistics/tags')
def get_tag_statistics():
    """获取标签统计"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    sort_by = request.args.get('sort', 'question_count')  # question_count, avg_question_score
    
    query = TagStatistic.query.options(joinedload(TagStatistic.tag))
    
    # 排序
    if sort_by == 'avg_question_score':
        query = query.order_by(desc(TagStatistic.avg_question_score))
    else:  # question_count
        query = query.order_by(desc(TagStatistic.question_count))
    
    return jsonify(paginate_query(query, page, per_page))

@api.route('/statistics/users')
def get_user_statistics():
    """获取用户统计"""
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    sort_by = request.args.get('sort', 'total_score')  # total_score, question_count, answer_count
    
    query = UserStatistic.query.options(joinedload(UserStatistic.user))
    
    # 排序
    if sort_by == 'question_count':
        query = query.order_by(desc(UserStatistic.question_count))
    elif sort_by == 'answer_count':
        query = query.order_by(desc(UserStatistic.answer_count))
    else:  # total_score
        query = query.order_by(desc(UserStatistic.total_score))
    
    return jsonify(paginate_query(query, page, per_page))

@api.route('/statistics/overview')
def get_overview_statistics():
    """获取概览统计"""
    stats = {
        'users_count': User.query.count(),
        'questions_count': Question.query.count(),
        'answers_count': Answer.query.count(),
        'comments_count': Comment.query.count(),
        'tags_count': Tag.query.count(),
        'badges_count': Badge.query.count(),
        'votes_count': Vote.query.count(),
        'high_score_questions': Question.query.filter(Question.score >= 10).count(),
        'answered_questions': Question.query.filter(Question.answer_count > 0).count(),
        'top_users': [user.to_dict() for user in User.query.order_by(desc(User.reputation)).limit(5).all()],
        'popular_tags': [tag.to_dict() for tag in Tag.query.order_by(desc(Tag.count)).limit(10).all()]
    }
    return jsonify(stats)

# =============================================================================
# 搜索接口
# =============================================================================

@api.route('/search')
def search():
    """全文搜索"""
    query_text = request.args.get('q', '').strip()
    search_type = request.args.get('type', 'all')  # all, questions, answers, users
    page = request.args.get('page', 1, type=int)
    per_page = request.args.get('per_page', 20, type=int)
    
    if not query_text:
        return jsonify({'error': 'Search query is required'}), 400
    
    results = {'questions': [], 'answers': [], 'users': []}
    
    if search_type in ['all', 'questions']:
        # 搜索问题标题和内容
        questions = Question.query.filter(
            db.or_(
                Question.title.contains(query_text),
                Question.body.contains(query_text)
            )
        ).order_by(desc(Question.score)).limit(per_page).all()
        results['questions'] = [q.to_dict() for q in questions]
    
    if search_type in ['all', 'answers']:
        # 搜索回答内容
        answers = Answer.query.filter(
            Answer.body.contains(query_text)
        ).order_by(desc(Answer.score)).limit(per_page).all()
        results['answers'] = [a.to_dict() for a in answers]
    
    if search_type in ['all', 'users']:
        # 搜索用户名
        users = User.query.filter(
            User.display_name.contains(query_text)
        ).order_by(desc(User.reputation)).limit(per_page).all()
        results['users'] = [u.to_dict() for u in users]
    
    return jsonify(results)

# =============================================================================
# 错误处理
# =============================================================================

@api.errorhandler(404)
def not_found(error):
    return jsonify({'error': 'Resource not found'}), 404

@api.errorhandler(400)
def bad_request(error):
    return jsonify({'error': 'Bad request'}), 400

@api.errorhandler(500)
def internal_error(error):
    return jsonify({'error': 'Internal server error'}), 500
