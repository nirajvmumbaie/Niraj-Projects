<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Quizzes.aspx.cs" Inherits="TutorConnect.Quizzes" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Quizzes | TutorConnect</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />

    <style>
        :root {
            --navy  : #1B3C53;
            --navy2 : #234C6A;
            --navy3 : #2d5f82;
            --sidebar: #1a2e3b;
            --accent: #4A90D9;
            --bg    : #f0f4f8;
            --card  : #ffffff;
            --muted : #6b7f8e;
        }
        *, *::before, *::after { box-sizing:border-box; margin:0; padding:0; }
        body { font-family:'DM Sans',sans-serif; background:var(--bg); color:var(--navy); min-height:100vh; }
        h1,h2,h3,h4,h5,h6 { font-family:'Sora',sans-serif; }

        .layout { display:flex; min-height:100vh; }

        .sidebar {
            width:210px; background:var(--sidebar);
            display:flex; flex-direction:column; justify-content:space-between;
            padding:26px 16px 22px;
            position:fixed; top:0; left:0; bottom:0; z-index:100;
        }
        .sidebar-logo { display:flex; align-items:center; gap:10px; margin-bottom:34px; }
        .logo-box {
            width:36px; height:36px;
            background:linear-gradient(135deg, var(--accent) 0%, var(--navy2) 100%);
            border-radius:9px; flex-shrink:0;
            display:flex; align-items:center; justify-content:center;
            box-shadow:0 2px 8px rgba(74,144,217,.35);
        }
        .logo-box svg { width:22px; height:22px; display:block; }
        .logo-text { color:#fff; font-weight:600; font-size:1rem; font-family:'Sora',sans-serif; }
        .sidebar-nav { display:flex; flex-direction:column; gap:2px; }
        .nav-item {
            display:flex; align-items:center; gap:11px;
            padding:10px 12px; border-radius:10px;
            color:#93aabb; text-decoration:none;
            font-size:.84rem; font-weight:500;
            transition:background .18s,color .18s;
        }
        .nav-item i { width:17px; text-align:center; font-size:.88rem; }
        .nav-item:hover  { background:rgba(255,255,255,.07); color:#fff; }
        .nav-item.active { background:rgba(255,255,255,.13); color:#fff; }
        .sidebar-bottom { display:flex; flex-direction:column; gap:10px; }
        .sys-status { display:flex; align-items:center; gap:8px; color:#93aabb; font-size:.77rem; }
        .online-dot { width:8px; height:8px; border-radius:50%; background:#4ade80; }
        .btn-logout {
            display:flex; align-items:center; gap:10px;
            padding:10px 12px; border-radius:10px;
            background:rgba(239,68,68,.15); color:#f87171;
            text-decoration:none; font-size:.84rem; font-weight:500;
            transition:background .18s;
        }
        .btn-logout:hover { background:rgba(239,68,68,.26); }

        .main-wrap { margin-left:210px; flex:1; display:flex; flex-direction:column; min-height:100vh; }

        .topbar {
            display:flex; align-items:center; justify-content:space-between;
            padding:15px 30px; background:#fff;
            border-bottom:1px solid #e2e8f0;
            position:sticky; top:0; z-index:50;
        }
        .search-box {
            display:flex; align-items:center; gap:9px;
            background:#f0f4f8; border-radius:10px;
            padding:8px 15px; width:300px;
        }
        .search-box i { color:var(--muted); font-size:.85rem; }
        .search-box input {
            background:transparent; border:none; outline:none;
            font-size:.84rem; width:100%; color:var(--navy);
            font-family:'DM Sans',sans-serif;
        }
        .topbar-right { display:flex; align-items:center; gap:14px; }
        .notif-btn {
            width:38px; height:38px; border-radius:50%; background:#f0f4f8;
            display:flex; align-items:center; justify-content:center;
            border:none; color:var(--muted); cursor:pointer; font-size:.9rem;
        }
        .user-chip { display:flex; align-items:center; gap:10px; }
        .user-info { text-align:right; }
        .user-name { font-size:.86rem; font-weight:600; color:var(--navy); font-family:'Sora',sans-serif; }
        .user-role { font-size:.72rem; color:var(--muted); }
        .avatar {
            width:40px; height:40px; border-radius:50%;
            background:linear-gradient(135deg,var(--navy2),var(--accent));
            display:flex; align-items:center; justify-content:center;
            color:#fff; font-weight:700; font-size:.95rem;
            font-family:'Sora',sans-serif; position:relative; overflow:hidden;
        }
        .avatar-online {
            position:absolute; bottom:1px; right:1px;
            width:10px; height:10px; border-radius:50%;
            background:#4ade80; border:2px solid #fff;
        }

        .content { padding:26px 30px; flex:1; }

        .page-header {
            background:linear-gradient(135deg,var(--navy) 0%,var(--navy3) 55%,#2a6fa8 100%);
            border-radius:20px; padding:28px 32px;
            color:#fff; margin-bottom:24px;
            position:relative; overflow:hidden;
        }
        .page-header::before {
            content:''; position:absolute; top:-40px; right:-40px;
            width:200px; height:200px; border-radius:50%;
            background:rgba(255,255,255,.06);
        }
        .page-header::after {
            content:''; position:absolute; bottom:-50px; right:100px;
            width:160px; height:160px; border-radius:50%;
            background:rgba(255,255,255,.04);
        }
        .page-header h2 { font-size:1.45rem; font-weight:700; margin-bottom:5px; position:relative; z-index:1; }
        .page-header p  { font-size:.86rem; opacity:.8; position:relative; z-index:1; }

        .stats-row {
            display:grid; grid-template-columns:repeat(5,1fr);
            gap:14px; margin-bottom:22px;
        }
        .stat-card {
            background:#fff; border-radius:14px; padding:16px 18px;
            display:flex; align-items:center; gap:12px;
            box-shadow:0 1px 4px rgba(0,0,0,.06);
        }
        .stat-icon {
            width:42px; height:42px; border-radius:11px;
            display:flex; align-items:center; justify-content:center; font-size:1rem; flex-shrink:0;
        }
        .ic-blue   { background:#dbeafe; color:#2563eb; }
        .ic-green  { background:#dcfce7; color:#16a34a; }
        .ic-yellow { background:#fef9c3; color:#ca8a04; }
        .ic-orange { background:#ffedd5; color:#ea580c; }
        .ic-purple { background:#ede9fe; color:#7c3aed; }
        .stat-val  { font-size:1.55rem; font-weight:700; font-family:'Sora',sans-serif; color:var(--navy); line-height:1; }
        .stat-lbl  { font-size:.74rem; color:var(--muted); margin-top:3px; }

        .filter-bar {
            background:#fff; border-radius:14px; padding:14px 20px;
            display:flex; align-items:center; justify-content:space-between;
            margin-bottom:20px;
            box-shadow:0 1px 4px rgba(0,0,0,.06);
        }
        .filter-tabs { display:flex; gap:4px; }
        .filter-tab {
            padding:7px 18px; border-radius:9px;
            font-size:.82rem; font-weight:500;
            cursor:pointer; border:none; background:none; color:var(--muted);
            font-family:'DM Sans',sans-serif; transition:background .15s,color .15s;
            display:flex; align-items:center; gap:6px;
        }
        .filter-tab .tab-count {
            background:#e2e8f0; color:var(--muted); border-radius:20px;
            font-size:.7rem; padding:1px 7px; font-weight:600;
            transition:background .15s,color .15s;
        }
        .filter-tab.active { background:#f0f4f8; color:var(--navy); font-weight:600; }
        .filter-tab.active .tab-count { background:var(--navy); color:#fff; }
        .filter-tab[data-tab="completed"].active  { color:#16a34a; }
        .filter-tab[data-tab="completed"].active .tab-count { background:#16a34a; }
        .filter-tab[data-tab="pending"].active    { color:#ca8a04; }
        .filter-tab[data-tab="pending"].active .tab-count { background:#ca8a04; }
        .filter-tab[data-tab="uncompleted"].active { color:#ea580c; }
        .filter-tab[data-tab="uncompleted"].active .tab-count { background:#ea580c; }

        .filter-right { display:flex; align-items:center; gap:10px; }
        .filter-select {
            border:1.5px solid #e2e8f0; border-radius:9px;
            padding:6px 12px; font-size:.82rem; color:var(--navy);
            font-family:'DM Sans',sans-serif; outline:none; background:#fff;
        }
        .filter-select:focus { border-color:var(--accent); }

        .quiz-grid {
            display:grid;
            grid-template-columns:repeat(auto-fill, minmax(320px, 1fr));
            gap:16px;
        }

        .quiz-card {
            background:#fff; border-radius:16px;
            box-shadow:0 1px 5px rgba(0,0,0,.07);
            overflow:hidden;
            transition:transform .2s, box-shadow .2s;
            display:flex; flex-direction:column;
        }
        .quiz-card:hover { transform:translateY(-3px); box-shadow:0 6px 20px rgba(0,0,0,.1); }
        .quiz-card[data-status="completed"]   { border-left:4px solid #6366f1; }
        .quiz-card[data-status="pending"]     { border-left:4px solid #eab308; }
        .quiz-card[data-status="uncompleted"] { border-left:4px solid #94a3b8; }

        .quiz-card-top { padding:20px 22px 16px; flex:1; }
        .quiz-card-meta {
            display:flex; align-items:center; justify-content:space-between;
            margin-bottom:12px;
        }
        .quiz-subject-badge {
            font-size:.72rem; font-weight:700; padding:3px 10px;
            border-radius:20px; font-family:'Sora',sans-serif;
            text-transform:uppercase; letter-spacing:.04em;
        }
        .badge-blue   { background:#dbeafe; color:#2563eb; }
        .badge-green  { background:#dcfce7; color:#16a34a; }
        .badge-orange { background:#ffedd5; color:#ea580c; }
        .badge-purple { background:#ede9fe; color:#7c3aed; }
        .badge-red    { background:#fee2e2; color:#dc2626; }

        .status-pill {
            font-size:.72rem; font-weight:600; padding:3px 10px;
            border-radius:20px; display:inline-flex; align-items:center; gap:5px;
        }
        .status-pill .pill-dot { width:7px; height:7px; border-radius:50%; }
        .pill-completed   { background:#ede9fe; color:#6366f1; }
        .pill-completed .pill-dot   { background:#6366f1; }
        .pill-pending     { background:#fef9c3; color:#ca8a04; }
        .pill-pending .pill-dot     { background:#eab308; }
        .pill-uncompleted { background:#f1f5f9; color:#64748b; }
        .pill-uncompleted .pill-dot { background:#94a3b8; }

        .quiz-title-text {
            font-size:1rem; font-weight:700; color:var(--navy);
            font-family:'Sora',sans-serif; margin-bottom:8px; line-height:1.4;
        }
        .quiz-info-row { display:flex; gap:16px; flex-wrap:wrap; }
        .quiz-info-item {
            display:flex; align-items:center; gap:5px;
            font-size:.77rem; color:var(--muted);
        }
        .quiz-info-item i { font-size:.73rem; }

        .attempt-bar { padding:14px 22px; border-top:1px solid #f1f5f9; background:#fafbfc; }
        .attempt-bar-top {
            display:flex; justify-content:space-between;
            font-size:.74rem; color:var(--muted); margin-bottom:6px;
        }
        .attempt-progress-track { height:5px; background:#e8eef3; border-radius:3px; overflow:hidden; }
        .attempt-progress-fill {
            height:100%; border-radius:3px;
            background:linear-gradient(90deg,var(--accent),var(--navy2));
            transition:width .4s;
        }

        .quiz-card-footer {
            padding:14px 22px; border-top:1px solid #f1f5f9;
            display:flex; align-items:center; justify-content:space-between;
        }
        .score-chip { display:flex; align-items:center; gap:6px; font-size:.78rem; color:var(--muted); }
        .score-val  { font-weight:700; color:var(--navy); font-family:'Sora',sans-serif; }

        .btn-start {
            padding:8px 20px; border-radius:9px;
            background:var(--navy); color:#fff;
            font-size:.82rem; font-weight:700;
            text-decoration:none; font-family:'Sora',sans-serif;
            border:none; cursor:pointer;
            display:inline-flex; align-items:center; gap:7px;
            transition:background .18s;
        }
        .btn-start:hover { background:var(--navy2); }
        .btn-start.outline {
            background:transparent; color:var(--navy);
            border:1.5px solid #e2e8f0;
        }
        .btn-start.outline:hover { border-color:var(--accent); color:var(--accent); }
        .btn-take   { background:#16a34a !important; }
        .btn-take:hover  { background:#15803d !important; }
        .btn-resume { background:#ca8a04 !important; }
        .btn-resume:hover { background:#a16207 !important; }

        .empty-state { grid-column:1/-1; text-align:center; padding:60px 20px; color:var(--muted); }
        .empty-state i { font-size:2.5rem; margin-bottom:14px; opacity:.4; display:block; }
        .empty-state p { font-size:.9rem; }

        .no-results-msg {
            grid-column:1/-1; text-align:center; padding:50px 20px;
            color:var(--muted); display:none;
        }
        .no-results-msg i { font-size:2rem; margin-bottom:10px; opacity:.35; display:block; }

        .footer {
            padding:18px 30px; border-top:1px solid #e2e8f0; background:#fff;
            display:flex; justify-content:space-between; align-items:center;
            font-size:.76rem; color:var(--muted);
        }
        .footer-links { display:flex; gap:20px; }
        .footer-links a { color:var(--muted); text-decoration:none; }
        .footer-links a:hover { color:var(--navy); }
    </style>
</head>

<body>
<form runat="server" id="frmQuizzes">
<div class="layout">

<!-- SIDEBAR -->
<aside class="sidebar">
    <div>
        <div class="sidebar-logo">
            <div class="logo-box">
                <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                    <path d="M12 3L2 8.5L12 14L22 8.5L12 3Z" fill="white" fill-opacity="0.95"/>
                    <path d="M6 11.2V16.5C6 16.5 8.5 19 12 19C15.5 19 18 16.5 18 16.5V11.2L12 14.5L6 11.2Z" fill="white" fill-opacity="0.75"/>
                    <line x1="22" y1="8.5" x2="22" y2="14" stroke="white" stroke-width="1.6" stroke-linecap="round"/>
                    <circle cx="22" cy="14.8" r="1.1" fill="white" fill-opacity="0.9"/>
                </svg>
            </div>
            <span class="logo-text">TutorConnect</span>
        </div>
        <nav class="sidebar-nav">
            <a href="StudentDashboard.aspx" class="nav-item"><i class="fa-solid fa-table-columns"></i> Dashboard</a>
            <a href="MyRequest.aspx"         class="nav-item"><i class="fa-solid fa-calendar-days"></i> My Sessions</a>
            <a href="FindTutors.aspx"        class="nav-item"><i class="fa-solid fa-users"></i> My Tutors</a>
            <a href="Assignments.aspx"       class="nav-item"><i class="fa-solid fa-clipboard-list"></i> Assignments</a>
            <a href="Quizzes.aspx"           class="nav-item active"><i class="fa-solid fa-circle-question"></i> Quizzes</a>
            <a href="MyReviews.aspx"         class="nav-item"><i class="fa-solid fa-star"></i> Reviews</a>
            <a href="StudentProfile.aspx"    class="nav-item"><i class="fa-solid fa-gear"></i> Settings</a>
        </nav>
    </div>
    <div class="sidebar-bottom">
        <div class="sys-status">
            <div class="online-dot"></div>
            <span>System Online</span>
        </div>
        <a href="StudentLogout.aspx" class="btn-logout">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </div>
</aside>

<!-- MAIN WRAP -->
<div class="main-wrap">

    <!-- TOPBAR -->
    <header class="topbar">
        <div class="search-box">
            <i class="fa-solid fa-magnifying-glass"></i>
            <input type="text" id="txtSearch" placeholder="Search quizzes…" oninput="filterCards(this.value)" />
        </div>
        <div class="topbar-right">
            <button class="notif-btn" type="button">
                <i class="fa-regular fa-bell"></i>
            </button>
            <div class="user-chip">
                <div class="user-info">
                    <div class="user-name">
                        <asp:Label ID="lblStudentName" runat="server" Text="Student" />
                    </div>
                    <div class="user-role">Premium Student</div>
                </div>
                <div class="avatar">
                    <asp:Label ID="lblInitial" runat="server" Text="S" />
                    <div class="avatar-online"></div>
                </div>
            </div>
        </div>
    </header>

    <!-- CONTENT -->
    <div class="content">

        <!-- PAGE HEADER -->
        <div class="page-header">
            <h2><i class="fa-solid fa-circle-question" style="margin-right:10px;opacity:.85;"></i>My Quizzes</h2>
            <p>View all your quizzes — completed, in progress, and not yet started. Start any quiz or review your results.</p>
        </div>

        <!-- STAT CARDS -->
        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-icon ic-blue"><i class="fa-solid fa-list-check"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblTotalQuizzes" runat="server" Text="0" /></div>
                    <div class="stat-lbl">Total Quizzes</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-green"><i class="fa-solid fa-circle-check"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblCompletedQuizzes" runat="server" Text="0" /></div>
                    <div class="stat-lbl">Completed</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-yellow"><i class="fa-solid fa-spinner"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblPendingQuizzes" runat="server" Text="0" /></div>
                    <div class="stat-lbl">In Progress</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-orange"><i class="fa-solid fa-hourglass-start"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblUncompletedQuizzes" runat="server" Text="0" /></div>
                    <div class="stat-lbl">Not Started</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-purple"><i class="fa-solid fa-trophy"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblAvgScore" runat="server" Text="0" />%</div>
                    <div class="stat-lbl">Avg. Score</div>
                </div>
            </div>
        </div>

        <!-- FILTER BAR -->
        <div class="filter-bar">
            <div class="filter-tabs">
                <button type="button" class="filter-tab active" data-tab="all"
                        onclick="filterByStatus('all',this)">
                    All <span class="tab-count" id="cntAll">0</span>
                </button>
                <button type="button" class="filter-tab" data-tab="completed"
                        onclick="filterByStatus('completed',this)">
                    <i class="fa-solid fa-circle-check" style="font-size:.75rem;"></i>
                    Completed <span class="tab-count" id="cntCompleted">0</span>
                </button>
                <button type="button" class="filter-tab" data-tab="pending"
                        onclick="filterByStatus('pending',this)">
                    <i class="fa-solid fa-spinner" style="font-size:.75rem;"></i>
                    In Progress <span class="tab-count" id="cntPending">0</span>
                </button>
                <button type="button" class="filter-tab" data-tab="uncompleted"
                        onclick="filterByStatus('uncompleted',this)">
                    <i class="fa-solid fa-hourglass-start" style="font-size:.75rem;"></i>
                    Not Started <span class="tab-count" id="cntUncompleted">0</span>
                </button>
            </div>
            <div class="filter-right">
                <select class="filter-select" onchange="filterBySort(this.value)">
                    <option value="newest">Newest First</option>
                    <option value="title">By Title</option>
                    <option value="score">By Score</option>
                </select>
            </div>
        </div>

        <!-- QUIZ GRID -->
        <div class="quiz-grid" id="quizGrid">
            <asp:Repeater ID="rptQuizzes" runat="server">
                <ItemTemplate>
                    <div class="quiz-card"
                         data-status='<%# Eval("StatusKey") %>'
                         data-title='<%# Eval("Title").ToString().ToLower() %>'
                         data-date='<%# Eval("CreatedDate", "{0:yyyyMMdd}") %>'
                         data-score='<%# Eval("BestScore") %>'>

                        <div class="quiz-card-top">
                            <div class="quiz-card-meta">
                                <span class='quiz-subject-badge <%# Eval("BadgeClass") %>'>
                                    <%# Eval("SubjectLabel") %>
                                </span>
                                <span class='status-pill pill-<%# Eval("StatusKey") %>'>
                                    <span class='pill-dot'></span>
                                    <%# Eval("Status") %>
                                </span>
                            </div>

                            <div class="quiz-title-text"><%# Eval("Title") %></div>

                            <div class="quiz-info-row">
                                <span class="quiz-info-item">
                                    <i class="fa-solid fa-circle-question"></i>
                                    <%# Eval("NumberOfQuestions") %> Questions
                                </span>
                                <span class="quiz-info-item">
                                    <i class="fa-regular fa-clock"></i>
                                    <%# Eval("TimeLimitMinutes") %> mins
                                </span>
                                <span class="quiz-info-item">
                                    <i class="fa-solid fa-user-tie"></i>
                                    <%# Eval("CreatedByName") %>
                                </span>
                                <span class="quiz-info-item">
                                    <i class="fa-regular fa-calendar"></i>
                                    <%# Eval("CreatedDate", "{0:MMM dd, yyyy}") %>
                                </span>
                            </div>
                        </div>

                        <%# Eval("StatusKey").ToString() == "completed"
                            ? string.Format(
                                @"<div class='attempt-bar'>
                                    <div class='attempt-bar-top'>
                                        <span>Score</span>
                                        <span><b>{0} / {1}</b> correct</span>
                                    </div>
                                    <div class='attempt-progress-track'>
                                        <div class='attempt-progress-fill' style='width:{2}%'></div>
                                    </div>
                                  </div>",
                                Eval("BestScore"), Eval("NumberOfQuestions"), Eval("ScorePct"))
                            : "" %>

                        <div class="quiz-card-footer">
                            <div class="score-chip">
                                <%# Eval("StatusKey").ToString() == "completed"
                                    ? string.Format("<i class='fa-solid fa-chart-simple'></i><span>Score: <span class='score-val'>{0}%</span></span>", Eval("ScorePct"))
                                    : Eval("StatusKey").ToString() == "pending"
                                        ? "<i class='fa-solid fa-hourglass-half' style='color:#ca8a04'></i><span style='color:#ca8a04;font-weight:600;'>In Progress</span>"
                                        : "<i class='fa-solid fa-lock-open' style='color:#94a3b8'></i><span>Ready to start</span>" %>
                            </div>
                            <%# GetActionButton(
                                    Eval("QuizId").ToString(),
                                    Eval("StatusKey").ToString(),
                                    Convert.ToInt32(Eval("CompletedAttempts")),
                                    Eval("LastAttemptId").ToString()) %>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty-state">
                <i class="fa-solid fa-circle-question"></i>
                <p>No quizzes available right now. Check back later!</p>
            </asp:Panel>

            <div class="no-results-msg" id="noResultsMsg">
                <i class="fa-solid fa-filter-circle-xmark"></i>
                <p>No quizzes match this filter.</p>
            </div>
        </div>

    </div><!-- /content -->

    <!-- FOOTER -->
    <footer class="footer">
        <span>&copy; 2024 TutorConnect Pro. All educational rights reserved.</span>
        <div class="footer-links">
            <a href="#">Privacy Policy</a>
            <a href="#">Support Center</a>
            <a href="#">Contact Us</a>
        </div>
    </footer>

</div><!-- /main-wrap -->
</div><!-- /layout -->
</form>

<script>
    var _activeTab = 'all';
    var _searchVal = '';

    window.addEventListener('DOMContentLoaded', function () {
        var cards = document.querySelectorAll('.quiz-card');
        var counts = { all: cards.length, completed: 0, pending: 0, uncompleted: 0 };
        cards.forEach(function (c) {
            var s = c.dataset.status;
            if (counts[s] !== undefined) counts[s]++;
        });
        document.getElementById('cntAll').textContent = counts.all;
        document.getElementById('cntCompleted').textContent = counts.completed;
        document.getElementById('cntPending').textContent = counts.pending;
        document.getElementById('cntUncompleted').textContent = counts.uncompleted;
    });

    function filterByStatus(status, btn) {
        _activeTab = status;
        document.querySelectorAll('.filter-tab').forEach(function (b) { b.classList.remove('active'); });
        btn.classList.add('active');
        applyFilters();
    }

    function filterCards(val) {
        _searchVal = val.toLowerCase();
        applyFilters();
    }

    function applyFilters() {
        var visible = 0;
        document.querySelectorAll('.quiz-card').forEach(function (card) {
            var statusOk = (_activeTab === 'all') || (card.dataset.status === _activeTab);
            var titleOk = (card.dataset.title || '').includes(_searchVal);
            var show = statusOk && titleOk;
            card.style.display = show ? '' : 'none';
            if (show) visible++;
        });
        document.getElementById('noResultsMsg').style.display = visible === 0 ? 'block' : 'none';
    }

    function filterBySort(val) {
        var grid = document.getElementById('quizGrid');
        var cards = Array.from(grid.querySelectorAll('.quiz-card'));
        cards.sort(function (a, b) {
            if (val === 'title')
                return (a.dataset.title || '').localeCompare(b.dataset.title || '');
            if (val === 'score')
                return parseInt(b.dataset.score || 0) - parseInt(a.dataset.score || 0);
            return (b.dataset.date || '').localeCompare(a.dataset.date || '');
        });
        cards.forEach(function (c) { grid.appendChild(c); });
    }
</script>
</body>
</html>