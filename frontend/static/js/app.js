// Stack Exchange数据库管理系统前端JavaScript
const API_BASE_URL = 'http://localhost:5000/api';

// 全局变量
let currentPage = 1;
let currentDataType = '';
let currentFilters = {};

// 页面加载完成后执行
document.addEventListener('DOMContentLoaded', function() {
    showOverview();
    checkAPIConnection();
});

// 检查API连接
async function checkAPIConnection() {
    try {
        const response = await fetch(`${API_BASE_URL}/health`);
        if (!response.ok) {
            throw new Error('API连接失败');
        }
        console.log('✅ API连接正常');
    } catch (error) {
        console.error('❌ API连接失败:', error);
        showError('无法连接到后端API服务，请确保后端服务已启动');
    }
}

// 显示概览页面
async function showOverview() {
    hideAllSections();
    document.getElementById('overview-section').style.display = 'block';
    document.getElementById('current-page').textContent = '概览';
    
    try {
        showLoading();
        const response = await fetch(`${API_BASE_URL}/statistics/overview`);
        const data = await response.json();
        
        if (response.ok) {
            updateOverviewStats(data);
            displayTopUsers(data.top_users);
            displayPopularTags(data.popular_tags);
        } else {
            throw new Error(data.error || '获取概览数据失败');
        }
    } catch (error) {
        console.error('获取概览数据失败:', error);
        showError('获取概览数据失败: ' + error.message);
    } finally {
        hideLoading();
    }
}

// 更新概览统计数据
function updateOverviewStats(data) {
    document.getElementById('users-count').textContent = data.users_count || 0;
    document.getElementById('questions-count').textContent = data.questions_count || 0;
    document.getElementById('answers-count').textContent = data.answers_count || 0;
    document.getElementById('tags-count').textContent = data.tags_count || 0;
    
    // 添加数字动画效果
    const numbers = document.querySelectorAll('[id$="-count"]');
    numbers.forEach(num => num.classList.add('stats-number'));
}

// 显示顶级用户
function displayTopUsers(users) {
    const container = document.getElementById('top-users');
    if (!users || users.length === 0) {
        container.innerHTML = '<p class="text-muted">暂无数据</p>';
        return;
    }
    
    const html = users.map((user, index) => `
        <div class="d-flex align-items-center mb-2">
            <div class="user-avatar">${user.display_name.charAt(0).toUpperCase()}</div>
            <div class="flex-grow-1">
                <h6 class="mb-1">${user.display_name}</h6>
                <small class="text-muted">声望: ${user.reputation.toLocaleString()}</small>
            </div>
            <span class="badge bg-primary">#${index + 1}</span>
        </div>
    `).join('');
    
    container.innerHTML = html;
}

// 显示热门标签
function displayPopularTags(tags) {
    const container = document.getElementById('popular-tags');
    if (!tags || tags.length === 0) {
        container.innerHTML = '<p class="text-muted">暂无数据</p>';
        return;
    }
    
    const html = tags.map(tag => `
        <a href="#" class="tag" onclick="loadData('questions', {tag: '${tag.name}'})">${tag.name}</a>
    `).join('');
    
    container.innerHTML = html;
}

// 加载数据
async function loadData(dataType, filters = {}) {
    currentDataType = dataType;
    currentFilters = filters;
    currentPage = 1;
    
    hideAllSections();
    document.getElementById('data-section').style.display = 'block';
    document.getElementById('search-section').style.display = 'flex';
    document.getElementById('breadcrumb').style.display = 'block';
    document.getElementById('current-page').textContent = getDataTypeTitle(dataType);
    
    await fetchAndDisplayData();
}

// 获取数据类型标题
function getDataTypeTitle(dataType) {
    const titles = {
        'users': '用户管理',
        'questions': '问题管理',
        'answers': '回答管理',
        'tags': '标签管理',
        'comments': '评论管理',
        'badges': '徽章管理',
        'votes': '投票记录',
        'user-badges': '用户徽章',
        'question-tags': '问题标签',
        'post-history': '编辑历史'
    };
    return titles[dataType] || '数据管理';
}

// 获取并显示数据
async function fetchAndDisplayData() {
    try {
        showLoading();
        
        // 构建API URL
        let url = `${API_BASE_URL}/${currentDataType}?page=${currentPage}`;
        
        // 添加过滤参数
        Object.entries(currentFilters).forEach(([key, value]) => {
            if (value) url += `&${key}=${encodeURIComponent(value)}`;
        });
        
        const response = await fetch(url);
        const data = await response.json();
        
        if (response.ok) {
            displayDataTable(data);
            displayPagination(data);
        } else {
            throw new Error(data.error || '获取数据失败');
        }
    } catch (error) {
        console.error('获取数据失败:', error);
        showError('获取数据失败: ' + error.message);
    } finally {
        hideLoading();
    }
}

// 显示数据表格
function displayDataTable(data) {
    const title = document.getElementById('data-title');
    title.textContent = getDataTypeTitle(currentDataType);
    
    const tableHeader = document.getElementById('table-header');
    const tableBody = document.getElementById('table-body');
    
    if (!data.items || data.items.length === 0) {
        tableHeader.innerHTML = '';
        tableBody.innerHTML = '<tr><td colspan="100%" class="text-center text-muted">暂无数据</td></tr>';
        return;
    }
    
    // 生成表头
    const headers = getTableHeaders(currentDataType);
    tableHeader.innerHTML = `<tr>${headers.map(h => `<th>${h.label}</th>`).join('')}</tr>`;
    
    // 生成表格数据
    const rows = data.items.map(item => {
        const cells = headers.map(header => {
            const value = getNestedValue(item, header.key);
            return `<td>${formatCellValue(value, header.type, item)}</td>`;
        });
        return `<tr>${cells.join('')}</tr>`;
    });
    
    tableBody.innerHTML = rows.join('');
}

// 获取表格列头配置
function getTableHeaders(dataType) {
    const headerConfigs = {
        'users': [
            { key: 'user_id', label: 'ID', type: 'number' },
            { key: 'display_name', label: '用户名', type: 'text' },
            { key: 'reputation', label: '声望', type: 'number' },
            { key: 'creation_date', label: '注册时间', type: 'date' },
            { key: 'location', label: '位置', type: 'text' },
            { key: 'views', label: '浏览量', type: 'number' }
        ],
        'questions': [
            { key: 'question_id', label: 'ID', type: 'number' },
            { key: 'title', label: '标题', type: 'text' },
            { key: 'owner_name', label: '提问者', type: 'text' },
            { key: 'score', label: '得分', type: 'score' },
            { key: 'view_count', label: '浏览量', type: 'number' },
            { key: 'answer_count', label: '回答数', type: 'number' },
            { key: 'creation_date', label: '创建时间', type: 'date' },
            { key: 'tags', label: '标签', type: 'tags' }
        ],
        'answers': [
            { key: 'answer_id', label: 'ID', type: 'number' },
            { key: 'question_id', label: '问题ID', type: 'number' },
            { key: 'owner_name', label: '回答者', type: 'text' },
            { key: 'score', label: '得分', type: 'score' },
            { key: 'is_accepted', label: '已采纳', type: 'boolean' },
            { key: 'creation_date', label: '创建时间', type: 'date' },
            { key: 'body', label: '内容预览', type: 'text-truncate' }
        ],
        'tags': [
            { key: 'tag_id', label: 'ID', type: 'number' },
            { key: 'name', label: '标签名', type: 'tag' },
            { key: 'description', label: '描述', type: 'text-truncate' },
            { key: 'count', label: '使用次数', type: 'number' },
            { key: 'is_required', label: '必需标签', type: 'boolean' }
        ],
        'comments': [
            { key: 'comment_id', label: 'ID', type: 'number' },
            { key: 'post_type', label: '类型', type: 'text' },
            { key: 'post_id', label: '帖子ID', type: 'number' },
            { key: 'user_name', label: '评论者', type: 'text' },
            { key: 'text', label: '评论内容', type: 'text-truncate' },
            { key: 'score', label: '得分', type: 'score' },
            { key: 'creation_date', label: '创建时间', type: 'date' }
        ],
        'badges': [
            { key: 'badge_id', label: 'ID', type: 'number' },
            { key: 'name', label: '徽章名', type: 'text' },
            { key: 'class', label: '等级', type: 'badge-class' },
            { key: 'description', label: '描述', type: 'text-truncate' },
            { key: 'award_count', label: '颁发次数', type: 'number' },
            { key: 'tag_based', label: '基于标签', type: 'boolean' }
        ],
        'votes': [
            { key: 'vote_id', label: 'ID', type: 'number' },
            { key: 'post_type', label: '类型', type: 'text' },
            { key: 'post_id', label: '帖子ID', type: 'number' },
            { key: 'user_name', label: '投票者', type: 'text' },
            { key: 'vote_type', label: '投票类型', type: 'vote-type' },
            { key: 'creation_date', label: '投票时间', type: 'date' }
        ],
        'user-badges': [
            { key: 'id', label: 'ID', type: 'number' },
            { key: 'user_name', label: '用户', type: 'text' },
            { key: 'badge_name', label: '徽章', type: 'text' },
            { key: 'badge_class', label: '等级', type: 'badge-class' },
            { key: 'award_date', label: '获得时间', type: 'date' },
            { key: 'tag_based_tag', label: '关联标签', type: 'text' }
        ],
        'question-tags': [
            { key: 'id', label: 'ID', type: 'number' },
            { key: 'question_id', label: '问题ID', type: 'number' },
            { key: 'question_title', label: '问题标题', type: 'text-truncate' },
            { key: 'tag_id', label: '标签ID', type: 'number' },
            { key: 'tag_name', label: '标签名', type: 'tag' }
        ],
        'post-history': [
            { key: 'history_id', label: 'ID', type: 'number' },
            { key: 'post_type', label: '类型', type: 'text' },
            { key: 'post_id', label: '帖子ID', type: 'number' },
            { key: 'user_name', label: '编辑者', type: 'text' },
            { key: 'history_type', label: '操作类型', type: 'text' },
            { key: 'creation_date', label: '编辑时间', type: 'date' },
            { key: 'comment', label: '编辑说明', type: 'text-truncate' }
        ]
    };
    
    return headerConfigs[dataType] || [];
}

// 格式化单元格值
function formatCellValue(value, type, item) {
    if (value === null || value === undefined) {
        return '<span class="text-muted">-</span>';
    }
    
    switch (type) {
        case 'date':
            return new Date(value).toLocaleString('zh-CN');
        case 'boolean':
            return value ? '<span class="badge bg-success">是</span>' : '<span class="badge bg-secondary">否</span>';
        case 'score':
            const scoreClass = value > 0 ? 'positive' : value < 0 ? 'negative' : 'neutral';
            return `<span class="score ${scoreClass}">${value}</span>`;
        case 'badge-class':
            const badgeClass = value === 'Gold' ? 'bg-gold' : value === 'Silver' ? 'bg-silver' : 'bg-bronze';
            return `<span class="badge ${badgeClass}">${value}</span>`;
        case 'vote-type':
            const voteClass = value === 'up' ? 'text-success' : value === 'down' ? 'text-danger' : 'text-info';
            return `<span class="${voteClass}"><i class="fas fa-${value === 'up' ? 'thumbs-up' : value === 'down' ? 'thumbs-down' : 'star'}"></i> ${value}</span>`;
        case 'tag':
            return `<span class="tag">${value}</span>`;
        case 'tags':
            if (Array.isArray(value)) {
                return value.map(tag => `<span class="tag">${tag}</span>`).join(' ');
            }
            return value;
        case 'text-truncate':
            return value.length > 100 ? 
                `<span title="${value.replace(/"/g, '&quot;')}">${value.substring(0, 100)}...</span>` : 
                value;
        case 'number':
            return typeof value === 'number' ? value.toLocaleString() : value;
        default:
            return value;
    }
}

// 显示分页
function displayPagination(data) {
    const paginationSection = document.getElementById('pagination-section');
    const pagination = document.getElementById('pagination');
    const paginationInfo = document.getElementById('pagination-info');
    
    if (data.pages <= 1) {
        paginationSection.style.display = 'none';
        return;
    }
    
    paginationSection.style.display = 'block';
    
    // 生成分页按钮
    let paginationHTML = '';
    
    // 上一页
    if (data.page > 1) {
        paginationHTML += `<li class="page-item"><a class="page-link" href="#" onclick="changePage(${data.page - 1})">上一页</a></li>`;
    }
    
    // 页码
    const startPage = Math.max(1, data.page - 2);
    const endPage = Math.min(data.pages, data.page + 2);
    
    if (startPage > 1) {
        paginationHTML += `<li class="page-item"><a class="page-link" href="#" onclick="changePage(1)">1</a></li>`;
        if (startPage > 2) {
            paginationHTML += `<li class="page-item disabled"><span class="page-link">...</span></li>`;
        }
    }
    
    for (let i = startPage; i <= endPage; i++) {
        const activeClass = i === data.page ? 'active' : '';
        paginationHTML += `<li class="page-item ${activeClass}"><a class="page-link" href="#" onclick="changePage(${i})">${i}</a></li>`;
    }
    
    if (endPage < data.pages) {
        if (endPage < data.pages - 1) {
            paginationHTML += `<li class="page-item disabled"><span class="page-link">...</span></li>`;
        }
        paginationHTML += `<li class="page-item"><a class="page-link" href="#" onclick="changePage(${data.pages})">${data.pages}</a></li>`;
    }
    
    // 下一页
    if (data.page < data.pages) {
        paginationHTML += `<li class="page-item"><a class="page-link" href="#" onclick="changePage(${data.page + 1})">下一页</a></li>`;
    }
    
    pagination.innerHTML = paginationHTML;
    
    // 分页信息
    const start = (data.page - 1) * data.per_page + 1;
    const end = Math.min(data.page * data.per_page, data.total);
    paginationInfo.textContent = `显示 ${start}-${end} 条，共 ${data.total} 条记录`;
}

// 切换页码
function changePage(page) {
    currentPage = page;
    fetchAndDisplayData();
}

// 搜索功能
async function performSearch() {
    const query = document.getElementById('searchInput').value.trim();
    const searchType = document.getElementById('searchType').value;
    
    if (!query) {
        alert('请输入搜索关键词');
        return;
    }
    
    try {
        showLoading();
        const response = await fetch(`${API_BASE_URL}/search?q=${encodeURIComponent(query)}&type=${searchType}`);
        const data = await response.json();
        
        if (response.ok) {
            displaySearchResults(data, query);
        } else {
            throw new Error(data.error || '搜索失败');
        }
    } catch (error) {
        console.error('搜索失败:', error);
        showError('搜索失败: ' + error.message);
    } finally {
        hideLoading();
    }
}

// 显示搜索结果
function displaySearchResults(data, query) {
    hideAllSections();
    document.getElementById('data-section').style.display = 'block';
    document.getElementById('current-page').textContent = `搜索结果: "${query}"`;
    
    const tableHeader = document.getElementById('table-header');
    const tableBody = document.getElementById('table-body');
    
    let allResults = [];
    
    // 合并所有搜索结果
    if (data.questions && data.questions.length > 0) {
        allResults = allResults.concat(data.questions.map(item => ({...item, type: '问题'})));
    }
    if (data.answers && data.answers.length > 0) {
        allResults = allResults.concat(data.answers.map(item => ({...item, type: '回答'})));
    }
    if (data.users && data.users.length > 0) {
        allResults = allResults.concat(data.users.map(item => ({...item, type: '用户'})));
    }
    
    if (allResults.length === 0) {
        tableHeader.innerHTML = '';
        tableBody.innerHTML = '<tr><td colspan="100%" class="text-center text-muted">未找到相关结果</td></tr>';
        return;
    }
    
    // 显示搜索结果
    tableHeader.innerHTML = '<tr><th>类型</th><th>标题/名称</th><th>内容预览</th><th>得分/声望</th><th>创建时间</th></tr>';
    
    const rows = allResults.map(item => {
        let title = '', content = '', score = '', date = '';
        
        if (item.type === '问题') {
            title = item.title;
            content = item.body ? item.body.substring(0, 100) + '...' : '';
            score = item.score;
            date = item.creation_date;
        } else if (item.type === '回答') {
            title = `回答 #${item.answer_id}`;
            content = item.body ? item.body.substring(0, 100) + '...' : '';
            score = item.score;
            date = item.creation_date;
        } else if (item.type === '用户') {
            title = item.display_name;
            content = item.about_me ? item.about_me.substring(0, 100) + '...' : item.location || '';
            score = item.reputation;
            date = item.creation_date;
        }
        
        return `
            <tr>
                <td><span class="badge bg-secondary">${item.type}</span></td>
                <td>${title}</td>
                <td>${content}</td>
                <td>${score || '-'}</td>
                <td>${date ? new Date(date).toLocaleString('zh-CN') : '-'}</td>
            </tr>
        `;
    });
    
    tableBody.innerHTML = rows.join('');
    document.getElementById('pagination-section').style.display = 'none';
}

// 加载统计数据
async function loadStatistics(statType) {
    currentDataType = `statistics/${statType}`;
    hideAllSections();
    document.getElementById('data-section').style.display = 'block';
    document.getElementById('current-page').textContent = statType === 'tags' ? '标签统计' : '用户统计';
    
    await fetchAndDisplayData();
}

// 刷新数据
function refreshData() {
    if (currentDataType) {
        fetchAndDisplayData();
    } else {
        showOverview();
    }
}

// 导出数据（简单实现）
function exportData() {
    // 这里可以实现数据导出功能
    alert('导出功能开发中...');
}

// 获取嵌套对象值
function getNestedValue(obj, path) {
    return path.split('.').reduce((current, key) => current && current[key], obj);
}

// 工具函数
function hideAllSections() {
    document.getElementById('overview-section').style.display = 'none';
    document.getElementById('data-section').style.display = 'none';
    document.getElementById('search-section').style.display = 'none';
    document.getElementById('breadcrumb').style.display = 'none';
}

function showLoading() {
    document.getElementById('loading').style.display = 'block';
    document.getElementById('error').style.display = 'none';
}

function hideLoading() {
    document.getElementById('loading').style.display = 'none';
}

function showError(message) {
    document.getElementById('error-message').textContent = message;
    document.getElementById('error').style.display = 'block';
    hideLoading();
}

// 回车搜索
document.addEventListener('keypress', function(e) {
    if (e.key === 'Enter' && document.getElementById('searchInput') === document.activeElement) {
        performSearch();
    }
});
