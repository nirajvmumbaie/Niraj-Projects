<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="StudentDashboard.aspx.cs"
    Inherits="TutorConnect.StudentDashboard" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Student Dashboard | TutorConnect</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        :root {
            --navy  : #1B3C53;
            --navy2 : #234C6A;
            --navy3 : #2d5f82;
            --sidebar: #1a2e3b;
            --accent: #4A90D9;
            --bg    : #f0f4f8;
            --card  : #ffffff;
            --text  : #1a2e3b;
            --muted : #6b7f8e;
        }

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--bg);
            color: var(--text);
            min-height: 100vh;
        }
        h1,h2,h3,h4,h5,h6 { font-family: 'Sora', sans-serif; }

        .layout { display: flex; min-height: 100vh; }

        /* ══ SIDEBAR ══ */
        .sidebar {
            width: 210px;
            background: var(--sidebar);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 26px 16px 22px;
            position: fixed;
            top: 0; left: 0; bottom: 0;
            z-index: 100;
        }
        .sidebar-logo {
            display: flex; align-items: center; gap: 10px;
            margin-bottom: 34px;
        }
        .logo-box {
            width: 36px; height: 36px;
            background: linear-gradient(135deg, var(--accent) 0%, var(--navy2) 100%);
            border-radius: 9px;
            flex-shrink: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 2px 8px rgba(74,144,217,0.35);
        }
        .logo-box svg { width: 22px; height: 22px; display: block; }
        .logo-text { color:#fff; font-weight:600; font-size:1rem; font-family:'Sora',sans-serif; }

        .sidebar-nav { display:flex; flex-direction:column; gap:2px; }
        .nav-item {
            display:flex; align-items:center; gap:11px;
            padding:10px 12px; border-radius:10px;
            color:#93aabb; text-decoration:none;
            font-size:.84rem; font-weight:500;
            transition:background .18s, color .18s;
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

        /* ══ MAIN ══ */
        .main-wrap {
            margin-left:210px; flex:1;
            display:flex; flex-direction:column; min-height:100vh;
        }

        /* ══ TOPBAR ══ */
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
            font-size:.84rem; width:100%; color:var(--text);
            font-family:'DM Sans',sans-serif;
        }
        .topbar-right { display:flex; align-items:center; gap:14px; }

        .notif-wrap { position:relative; }
        .notif-btn {
            width:38px; height:38px; border-radius:50%;
            background:#f0f4f8;
            display:flex; align-items:center; justify-content:center;
            border:none; color:var(--muted); cursor:pointer; font-size:.9rem;
        }
        .notif-count {
            position:absolute; top:-3px; right:-3px;
            min-width:18px; height:18px; border-radius:9px;
            background:#ef4444; border:2px solid #fff;
            display:flex; align-items:center; justify-content:center;
            font-size:.62rem; font-weight:700; color:#fff; padding:0 3px;
        }

        .user-chip { display:flex; align-items:center; gap:10px; }
        .user-info { text-align:right; }
        .user-name { font-size:.86rem; font-weight:600; color:var(--text); font-family:'Sora',sans-serif; }
        .user-role { font-size:.72rem; color:var(--muted); }
        .avatar {
            width:40px; height:40px; border-radius:50%;
            background:linear-gradient(135deg,var(--navy2),var(--accent));
            display:flex; align-items:center; justify-content:center;
            color:#fff; font-weight:700; font-size:.95rem;
            font-family:'Sora',sans-serif; position:relative; overflow:hidden;
        }
        .avatar img { width:100%; height:100%; object-fit:cover; border-radius:50%; }
        .avatar-online {
            position:absolute; bottom:1px; right:1px;
            width:10px; height:10px; border-radius:50%;
            background:#4ade80; border:2px solid #fff;
        }

        /* ══ CONTENT ══ */
        .content { padding:26px 30px; flex:1; }

        /* ══ HERO BANNER ══ */
        .hero-banner {
            background:linear-gradient(135deg,var(--navy) 0%,var(--navy3) 55%,#2a6fa8 100%);
            border-radius:20px; padding:30px 34px;
            color:#fff; margin-bottom:24px;
            position:relative; overflow:hidden;
        }
        .hero-banner::before {
            content:''; position:absolute; top:-40px; right:-40px;
            width:220px; height:220px; border-radius:50%; background:rgba(255,255,255,.06);
        }
        .hero-banner::after {
            content:''; position:absolute; bottom:-60px; right:80px;
            width:180px; height:180px; border-radius:50%; background:rgba(255,255,255,.04);
        }
        .hero-banner h2 { font-size:1.55rem; font-weight:700; margin-bottom:6px; }
        .hero-banner p  { font-size:.875rem; opacity:.82; margin-bottom:22px; }
        .hero-actions { display:flex; gap:12px; position:relative; z-index:1; }
        .btn-hero-primary {
            padding:9px 22px; border-radius:10px;
            background:#fff; color:var(--navy);
            font-weight:600; font-size:.84rem;
            border:none; cursor:pointer; text-decoration:none;
            font-family:'Sora',sans-serif; transition:opacity .2s;
        }
        .btn-hero-primary:hover { opacity:.88; }
        .btn-hero-secondary {
            padding:9px 22px; border-radius:10px;
            background:rgba(255,255,255,.15); color:#fff;
            font-weight:500; font-size:.84rem;
            border:1px solid rgba(255,255,255,.32);
            cursor:pointer; text-decoration:none;
            font-family:'DM Sans',sans-serif; transition:background .2s;
        }
        .btn-hero-secondary:hover { background:rgba(255,255,255,.24); }

        /* ══ STAT CARDS ══ */
        .stats-grid {
            display:grid; grid-template-columns:repeat(4,1fr);
            gap:14px; margin-bottom:24px;
        }
        .stat-card {
            background:#fff; border-radius:16px; padding:18px 20px;
            display:flex; align-items:center; gap:14px;
            box-shadow:0 1px 4px rgba(0,0,0,.06);
        }
        .stat-icon {
            width:46px; height:46px; border-radius:13px;
            display:flex; align-items:center; justify-content:center;
            font-size:1.05rem; flex-shrink:0;
        }
        .ic-blue   { background:#dbeafe; color:#2563eb; }
        .ic-green  { background:#dcfce7; color:#16a34a; }
        .ic-orange { background:#ffedd5; color:#ea580c; }
        .ic-purple { background:#ede9fe; color:#7c3aed; }
        .stat-val  { font-size:1.65rem; font-weight:700; font-family:'Sora',sans-serif; color:var(--navy); line-height:1; }
        .stat-lbl  { font-size:.76rem; color:var(--muted); margin-top:4px; }

        /* ══ TWO-COL GRID ══ */
        .two-col {
            display:grid; grid-template-columns:1fr 340px;
            gap:18px; margin-bottom:20px;
        }

        /* ══ CARD ══ */
        .card {
            background:#fff; border-radius:16px; padding:22px;
            box-shadow:0 1px 4px rgba(0,0,0,.06);
        }
        .card-header {
            display:flex; justify-content:space-between; align-items:flex-start;
            margin-bottom:18px;
        }
        .card-title { font-size:.95rem; font-weight:600; color:var(--navy); font-family:'Sora',sans-serif; }
        .card-sub   { font-size:.77rem; color:var(--muted); margin-top:2px; }
        .view-all   { font-size:.77rem; color:var(--accent); text-decoration:none; font-weight:500; white-space:nowrap; }
        .view-all:hover { text-decoration:underline; }

        /* ══ SESSION ITEMS ══ */
        .session-item {
            display:flex; align-items:center; gap:13px;
            padding:13px 0; border-bottom:1px solid #f1f5f9;
        }
        .session-item:last-child { border-bottom:none; padding-bottom:0; }
        .tutor-av {
            width:44px; height:44px; border-radius:50%;
            background:linear-gradient(135deg,#a5c5e0,#5a8bb0);
            display:flex; align-items:center; justify-content:center;
            color:#fff; font-weight:600; font-size:.85rem;
            flex-shrink:0; font-family:'Sora',sans-serif; overflow:hidden;
        }
        .tutor-av img { width:100%; height:100%; object-fit:cover; }
        .s-info { flex:1; min-width:0; }
        .s-subject { font-size:.88rem; font-weight:600; color:var(--navy); white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }
        .s-meta    { font-size:.76rem; color:var(--muted); display:flex; gap:12px; margin-top:3px; flex-wrap:wrap; }
        .s-meta i  { margin-right:3px; }
        .btn-join {
            padding:7px 15px; border-radius:8px;
            background:var(--navy2); color:#fff;
            font-size:.78rem; font-weight:600;
            border:none; cursor:pointer; text-decoration:none;
            font-family:'Sora',sans-serif; white-space:nowrap; transition:background .18s;
        }
        .btn-join:hover { background:var(--navy3); }

        /* ══ CHART ══ */
        .chart-wrap { height:158px; }

        /* ══ SYSTEM UPDATE BOX ══ */
        .sys-update {
            background:#f8fafc; border-radius:12px;
            padding:14px; margin-top:18px;
        }
        .su-title {
            display:flex; align-items:center; gap:8px;
            font-weight:600; font-size:.87rem; color:var(--navy); margin-bottom:7px;
        }
        .su-title i { color:var(--muted); }
        .sys-update p { font-size:.78rem; color:var(--muted); line-height:1.65; }
        .sys-update a { font-size:.78rem; color:var(--accent); font-weight:500; text-decoration:none; margin-top:6px; display:inline-block; }

        /* ══ ASSIGNMENTS TABLE ══ */
        .assign-tbl { width:100%; border-collapse:collapse; }
        .assign-tbl th {
            text-align:left; font-size:.69rem; font-weight:600;
            color:var(--muted); text-transform:uppercase;
            letter-spacing:.05em; padding:0 0 10px;
            border-bottom:1px solid #e2e8f0;
        }
        .assign-tbl td {
            padding:12px 0; font-size:.83rem;
            border-bottom:1px solid #f1f5f9; vertical-align:middle;
        }
        .assign-tbl tr:last-child td { border-bottom:none; }
        .a-title { font-weight:600; color:var(--navy); }
        .a-sub   { font-size:.74rem; color:var(--muted); margin-top:2px; }

        /* ══ BADGES ══ */
        .badge { display:inline-block; padding:3px 10px; border-radius:20px; font-size:.72rem; font-weight:600; }
        .badge-progress  { background:#dbeafe; color:#2563eb; }
        .badge-overdue   { background:#fee2e2; color:#dc2626; }
        .badge-completed { background:#dcfce7; color:#16a34a; }
        .badge-warning   { background:#fef3c7; color:#d97706; }

        .btn-dots { background:none; border:none; color:var(--muted); cursor:pointer; font-size:1rem; padding:0 4px; }

        /* ══ TAB PILLS ══ */
        .tab-pills { display:flex; gap:4px; }
        .tab-pill {
            padding:4px 12px; border-radius:6px;
            font-size:.76rem; font-weight:500;
            cursor:pointer; border:none; background:none; color:var(--muted);
            font-family:'DM Sans',sans-serif;
        }
        .tab-pill.active { background:#f0f4f8; color:var(--navy); }

        /* ══ ACTIVITY LOG ══ */
        .activity-item {
            display:flex; gap:11px;
            padding:11px 0; border-bottom:1px solid #f1f5f9;
        }
        .activity-item:last-child { border-bottom:none; }
        .ac-icon {
            width:33px; height:33px; border-radius:50%;
            background:#f0f4f8;
            display:flex; align-items:center; justify-content:center;
            color:var(--muted); font-size:.78rem; flex-shrink:0;
        }
        .ac-text { font-size:.82rem; font-weight:500; color:var(--navy); }
        .ac-time { font-size:.72rem; color:var(--muted); margin-top:2px; }

        /* ══ COMPLETED SESSIONS ══ */
        .completed-item {
            display:flex; align-items:center; gap:12px;
            padding:12px 0; border-bottom:1px solid #f1f5f9;
        }
        .completed-item:last-child { border-bottom:none; }
        .btn-review {
            padding:5px 13px; border-radius:8px;
            background:linear-gradient(135deg,var(--navy),var(--navy2));
            color:#fff; font-size:.76rem; font-weight:600;
            text-decoration:none; white-space:nowrap; font-family:'Sora',sans-serif;
        }
        .reviewed-badge {
            display:flex; align-items:center; gap:5px;
            color:#16a34a; font-size:.78rem; font-weight:600;
        }

        /* ══ FOOTER ══ */
        .footer {
            padding:18px 30px; border-top:1px solid #e2e8f0;
            background:#fff;
            display:flex; justify-content:space-between; align-items:center;
            font-size:.76rem; color:var(--muted);
        }
        .footer-links { display:flex; gap:20px; }
        .footer-links a { color:var(--muted); text-decoration:none; }
        .footer-links a:hover { color:var(--navy); }

        .empty-msg { font-size:.82rem; color:var(--muted); padding:14px 0; display:block; }
    </style>
</head>

<body>
<form runat="server" id="frmDashboard">
<div class="layout">

<!-- ══════════════════ SIDEBAR ══════════════════ -->
<aside class="sidebar">
    <div>
        <div class="sidebar-logo">
            <div class="logo-box">
                <!-- Graduation Cap SVG Logo -->
                <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                    <path d="M12 3L2 8.5L12 14L22 8.5L12 3Z"
                          fill="white" fill-opacity="0.95"/>
                    <path d="M6 11.2V16.5C6 16.5 8.5 19 12 19C15.5 19 18 16.5 18 16.5V11.2L12 14.5L6 11.2Z"
                          fill="white" fill-opacity="0.75"/>
                    <line x1="22" y1="8.5" x2="22" y2="14"
                          stroke="white" stroke-width="1.6" stroke-linecap="round"/>
                    <circle cx="22" cy="14.8" r="1.1"
                            fill="white" fill-opacity="0.9"/>
                </svg>
            </div>
            <span class="logo-text">TutorConnect</span>
        </div>
        <nav class="sidebar-nav">
            <a href="StudentDashboard.aspx"  class="nav-item active"><i class="fa-solid fa-table-columns"></i> Dashboard</a>
            <a href="MyRequest.aspx"          class="nav-item"><i class="fa-solid fa-calendar-days"></i> My Request</a>
            <a href="FindTutors.aspx"         class="nav-item"><i class="fa-solid fa-users"></i> My Tutors</a>
            <a href="Assignments.aspx"        class="nav-item"><i class="fa-solid fa-clipboard-list"></i> Assignments</a>
            <a href="Quizzes.aspx"            class="nav-item"><i class="fa-solid fa-circle-question"></i> Quizzes</a>
            <a href="StudentReviews.aspx"     class="nav-item"><i class="fa-solid fa-star"></i> Reviews</a>
            <a href="StudentSession.aspx"     class="nav-item"><i class="fa-solid fa-clipboard"></i> My Sessions</a>
            <a href="StudentProfile.aspx"     class="nav-item"><i class="fa-solid fa-gear"></i> Settings</a>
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

<!-- ══════════════════ MAIN WRAP ══════════════════ -->
<div class="main-wrap">

    <!-- ── TOPBAR ── -->
    <header class="topbar">
        <div class="search-box">
            <i class="fa-solid fa-magnifying-glass"></i>
            <input type="text" placeholder="Search courses, tutors, or assignments..." />
        </div>
        <div class="topbar-right">
            <div class="notif-wrap">
                <button class="notif-btn" type="button" title="Notifications">
                    <i class="fa-regular fa-bell"></i>
                </button>
                <asp:Label ID="lblNotifCount" runat="server" CssClass="notif-count" Visible="false" />
            </div>
            <div class="user-chip">
                <div class="user-info">
                    <div class="user-name">
                        <asp:Label ID="lblStudentName" runat="server" Text="Student" />
                    </div>
                    <div class="user-role">Premium Student</div>
                </div>
                <div class="avatar">
                    <asp:Label ID="lblAvatarInitial" runat="server" Text="S" />
                    <div class="avatar-online"></div>
                </div>
            </div>
        </div>
    </header>

    <!-- ── CONTENT ── -->
    <div class="content">

        <!-- HERO BANNER -->
        <div class="hero-banner">
            <h2>Welcome Back, <asp:Label ID="lblHeroName" runat="server" />! 👋</h2>
            <p>You have <asp:Label ID="lblUpcomingCount" runat="server" Text="0" /> sessions scheduled. Ready to crush your goals?</p>
            <div class="hero-actions">
                <a href="MyRequest.aspx"  class="btn-hero-primary">My Sessions</a>
                <a href="FindTutors.aspx" class="btn-hero-secondary">Find Tutors</a>
            </div>
        </div>

        <!-- ── STAT CARDS ── -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon ic-blue"><i class="fa-regular fa-calendar-check"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblUpcomingSessions" runat="server" Text="0" /></div>
                    <div class="stat-lbl">Upcoming Sessions</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-green"><i class="fa-solid fa-circle-check"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblCompleted" runat="server" Text="0" /></div>
                    <div class="stat-lbl">Completed Lessons</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-orange"><i class="fa-solid fa-file-lines"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblPendingAssignments" runat="server" Text="0" /></div>
                    <div class="stat-lbl">Pending Assignments</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-purple"><i class="fa-solid fa-graduation-cap"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblProgress" runat="server" Text="0" />%</div>
                    <div class="stat-lbl">Overall Progress</div>
                </div>
            </div>
        </div>

        <!-- ── ROW 1 : UPCOMING SESSIONS + STUDY PERFORMANCE ── -->
        <div class="two-col">

            <!-- Upcoming Sessions -->
            <div class="card">
                <div class="card-header">
                    <div>
                        <div class="card-title">Upcoming Sessions</div>
                        <div class="card-sub">Your schedule for the next 48 hours</div>
                    </div>
                    <a href="MyRequest.aspx" class="view-all">View All &rsaquo;</a>
                </div>

                <asp:Repeater ID="rptUpcoming" runat="server">
                    <ItemTemplate>
                        <div class="session-item">
                            <div class="tutor-av">
                                <%# GetInitials(Eval("TutorName").ToString()) %>
                            </div>
                            <div class="s-info">
                                <div class="s-subject"><%# Eval("Subject") %></div>
                                <div class="s-meta">
                                    <span><i class="fa-solid fa-user"></i><%# Eval("TutorName") %></span>
                                    <span><i class="fa-regular fa-clock"></i><%# Eval("SessionTime") %></span>
                                    <span><i class="fa-solid fa-hourglass-half"></i><%# Eval("SessionDurationMinutes") %> min</span>
                                </div>
                            </div>
                            <a href='<%# GetJoinHref(Eval("MeetingLink"), Eval("BookingId")) %>'
                               class="btn-join" target="_blank">Join Session</a>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <asp:Label ID="lblNoUpcoming" runat="server" Visible="false"
                    Text="No upcoming sessions scheduled." CssClass="empty-msg" />
            </div>

            <!-- Study Performance + System Update -->
            <div class="card">
                <div class="card-header">
                    <div>
                        <div class="card-title">Study Performance</div>
                        <div class="card-sub">Weekly score analytics</div>
                    </div>
                </div>
                <div class="chart-wrap">
                    <canvas id="perfChart"></canvas>
                </div>
                <div class="sys-update">
                    <div class="su-title">
                        <i class="fa-regular fa-clock"></i> System Update
                    </div>
                    <p>The virtual classroom platform will undergo maintenance this Sunday from 2 AM to 4 AM EST.</p>
                    <a href="#">Read Full Details &rsaquo;</a>
                </div>
            </div>
        </div>

        <!-- ── ROW 2 : ASSIGNMENTS + ACTIVITY LOG ── -->
        <div class="two-col">

            <!-- Assignments Overview -->
            <div class="card">
                <div class="card-header">
                    <div class="card-title">Assignments Overview</div>
                    <div class="tab-pills">
                        <button class="tab-pill active" type="button">Recent</button>
                        <button class="tab-pill"        type="button">Due Soon</button>
                    </div>
                </div>

                <table class="assign-tbl">
                    <thead>
                        <tr>
                            <th>Subject &amp; Task</th>
                            <th>Deadline</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptAssignments" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td>
                                        <div class="a-title"><%# Eval("Title") %></div>
                                        <div class="a-sub">Assigned by: <%# Eval("AssignedBy") %></div>
                                    </td>
                                    <td><%# Eval("DueDate", "{0:MMM dd, yyyy}") %></td>
                                    <td>
                                        <span class='badge <%# GetBadgeClass(Eval("Status").ToString()) %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                    <td><button class="btn-dots" type="button">&#8230;</button></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>

                <asp:Label ID="lblNoAssignments" runat="server" Visible="false"
                    Text="No assignments found." CssClass="empty-msg" />
            </div>

            <!-- RIGHT COLUMN : Activity Log + Completed Sessions -->
            <div class="card">

                <div class="card-header">
                    <div class="card-title">Activity Log</div>
                    <a href="StudentSessionHistory.aspx" class="view-all">View All</a>
                </div>

                <asp:Repeater ID="rptActivity" runat="server">
                    <ItemTemplate>
                        <div class="activity-item">
                            <div class="ac-icon">
                                <i class='<%# Eval("Icon") %>'></i>
                            </div>
                            <div>
                                <div class="ac-text"><%# Eval("Description") %></div>
                                <div class="ac-time"><%# Eval("TimeAgo") %></div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <div style="margin-top:14px;">
                    <a href="StudentSessionHistory.aspx"
                       style="display:block;text-align:center;padding:9px;background:#f0f4f8;
                              border-radius:10px;font-size:.8rem;font-weight:600;
                              color:var(--navy);text-decoration:none;">
                        View Older Activity
                    </a>
                </div>

                <!-- Completed Sessions -->
                <div style="margin-top:20px;border-top:1px solid #f1f5f9;padding-top:18px;">
                    <div class="card-title" style="margin-bottom:12px;">Completed Sessions</div>

                    <asp:Repeater ID="rptCompleted" runat="server">
                        <ItemTemplate>
                            <div class="completed-item">
                                <div class="tutor-av" style="width:38px;height:38px;font-size:.78rem;flex-shrink:0;">
                                    <%# GetInitials(Eval("TutorName").ToString()) %>
                                </div>
                                <div class="s-info">
                                    <div class="s-subject"><%# Eval("Subject") %></div>
                                    <div class="s-meta">
                                        <span><i class="fa-regular fa-calendar"></i><%# Eval("SessionDate") %></span>
                                        <span><%# Eval("TutorName") %></span>
                                    </div>
                                </div>
                                <%# Convert.ToBoolean(Eval("CanReview"))
                                    ? "<a href='StudentReviews.aspx?bookingId=" + Eval("BookingId") +
                                      "' class='btn-review'><i class='fa fa-pen'></i> Review</a>"
                                    : "<span class='reviewed-badge'><i class='fa fa-check'></i> Reviewed</span>"
                                %>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

            </div>
        </div>

    </div><!-- /content -->

    <!-- ── FOOTER ── -->
    <footer class="footer">
        <span>&copy; 2023 TutorConnect Pro. All educational rights reserved.</span>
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
(function () {
    var ctx = document.getElementById('perfChart');
    if (!ctx) return;
    new Chart(ctx, {
        type: 'line',
        data: {
            labels: ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'],
            datasets: [{
                data: <%: PerformanceJson %>,
                borderColor: '#234C6A',
                backgroundColor: 'rgba(35,76,106,.13)',
                tension: .42,
                fill: true,
                pointRadius: 3,
                pointBackgroundColor: '#234C6A',
                pointBorderColor: '#fff',
                pointBorderWidth: 1.5
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                x: { grid: { display: false }, ticks: { font: { size: 10 } } },
                y: {
                    min: 0, max: 100,
                    ticks: { stepSize: 25, font: { size: 10 } },
                    grid: { color: '#f1f5f9' }
                }
            }
        }
    });
    })();

    document.querySelectorAll('.tab-pill').forEach(function (btn) {
        btn.addEventListener('click', function () {
            btn.closest('.tab-pills')
                .querySelectorAll('.tab-pill')
                .forEach(function (b) { b.classList.remove('active'); });
            btn.classList.add('active');
        });
    });
</script>
</body>
</html>