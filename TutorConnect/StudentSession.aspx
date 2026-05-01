<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentSession.aspx.cs" Inherits="TutorConnect.StudentSession" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Sessions | TutorConnect</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        * { font-family: 'Inter', sans-serif; }
        .nav-item { display:flex; align-items:center; gap:12px; padding:10px 16px; border-radius:8px; color:#cbd5e1; font-size:14px; cursor:pointer; text-decoration:none; transition:all .15s; }
        .nav-item:hover { background:rgba(255,255,255,.1); color:#fff; }
        .nav-item.active { background:rgba(255,255,255,.15); color:#fff; font-weight:500; }
        .stat-card { background:#fff; border-radius:16px; padding:20px 24px; border:1px solid #f1f5f9; box-shadow:0 1px 3px rgba(0,0,0,.05); display:flex; align-items:center; gap:16px; }
        .session-card { background:#fff; border-radius:16px; border:1px solid #f1f5f9; box-shadow:0 1px 3px rgba(0,0,0,.04); margin-bottom:16px; overflow:hidden; }
        .session-card.live-card { border-left:3px solid #1B3C53; }
        .badge { display:inline-flex; align-items:center; padding:4px 10px; border-radius:999px; font-size:11px; font-weight:600; gap:5px; }
        .star { color:#d1d5db; font-size:22px; cursor:pointer; transition:color .15s; }
        .star.active, .star:hover { color:#f59e0b; }
        .form-input { width:100%; border:1px solid #e2e8f0; border-radius:10px; padding:10px 14px; font-size:13px; color:#334155; outline:none; box-sizing:border-box; resize:none; }
        .form-input:focus { border-color:#1B3C53; box-shadow:0 0 0 3px rgba(27,60,83,.1); }
    </style>
</head>
<body style="background:#f8fafc; margin:0; min-height:100vh;">
<form id="form1" runat="server">
<div style="display:flex; min-height:100vh;">

    <!-- ===== SIDEBAR ===== -->
    <aside style="width:210px; background:#1B3C53; display:flex; flex-direction:column; padding:24px 12px; position:fixed; height:100%; z-index:20; box-sizing:border-box;">
        <div style="display:flex; align-items:center; gap:8px; padding:0 12px; margin-bottom:36px;">
            <div style="width:32px; height:32px; background:rgba(255,255,255,.15); border-radius:8px; display:flex; align-items:center; justify-content:center;">
                <svg width="18" height="18" fill="white" viewBox="0 0 20 20"><path d="M10.394 2.08a1 1 0 00-.788 0l-7 3a1 1 0 000 1.84L5.25 8.051a.999.999 0 01.356-.257l4-1.714a1 1 0 11.788 1.838L7.667 9.088l1.94.831a1 1 0 00.787 0l7-3a1 1 0 000-1.838l-7-3z"/></svg>
            </div>
            <span style="color:#fff; font-weight:700; font-size:16px;">TutorConnect</span>
        </div>
        <nav style="display:flex; flex-direction:column; gap:2px; flex:1;">
            <a href="StudentDashboard.aspx" class="nav-item">
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2V6zm10 0a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2v-2zm10 0a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2v-2z"/></svg>
                Dashboard
            </a>
            <a href="FindTutors.aspx" class="nav-item">
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
                My Tutors
            </a>
            <a href="StudentSessions.aspx" class="nav-item active">
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/></svg>
                Student Sessions
            </a>
            <a href="Assignments.aspx" class="nav-item">
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/></svg>
                Assignments
            </a>
            <a href="StudentResources.aspx" class="nav-item">
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253"/></svg>
                Resources
            </a>
            <a href="Quizzes.aspx" class="nav-item">
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M11 4a2 2 0 114 0v1a1 1 0 001 1h3a1 1 0 011 1v3a1 1 0 01-1 1h-1a2 2 0 100 4h1a1 1 0 011 1v3a1 1 0 01-1 1h-3a1 1 0 01-1-1v-1a2 2 0 10-4 0v1a1 1 0 01-1 1H7a1 1 0 01-1-1v-3a1 1 0 00-1-1H4a2 2 0 110-4h1a1 1 0 001-1V7a1 1 0 011-1h3a1 1 0 001-1V4z"/></svg>
                Quizzes
            </a>
            <a href="StudentReviews.aspx" class="nav-item">
                <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.538 1.118l-3.976-2.888a1 1 0 00-1.176 0l-3.976 2.888c-.783.57-1.838-.197-1.538-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.38-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"/></svg>
                Reviews
            </a>
            <div style="margin-top:16px; border-top:1px solid rgba(255,255,255,.1); padding-top:16px;">
                <p style="color:#64748b; font-size:10px; font-weight:600; text-transform:uppercase; letter-spacing:.08em; padding:0 16px; margin-bottom:8px;">Account</p>
                <a href="Settings.aspx" class="nav-item">
                    <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z"/><path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
                    Settings
                </a>
            </div>
        </nav>
        <a href="StudentLogin.aspx" class="nav-item" style="margin-top:auto;">
            <svg width="16" height="16" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"/></svg>
            Logout
        </a>
    </aside>

    <!-- ===== MAIN ===== -->
    <main style="margin-left:210px; flex:1; display:flex; flex-direction:column;">

        <!-- TOPBAR -->
        <header style="background:#fff; border-bottom:1px solid #f1f5f9; padding:14px 32px; display:flex; align-items:center; justify-content:space-between; position:sticky; top:0; z-index:10;">
            <h1 style="font-size:22px; font-weight:700; color:#0f172a; margin:0;">My Sessions</h1>
            <div style="display:flex; align-items:center; gap:16px;">
                <div style="position:relative;">
                    <svg style="position:absolute; left:10px; top:50%; transform:translateY(-50%);" width="15" height="15" fill="none" stroke="#94a3b8" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/></svg>
                    <input type="text" placeholder="Search sessions, tutors..." style="padding:8px 14px 8px 32px; font-size:13px; background:#f8fafc; border:1px solid #e2e8f0; border-radius:10px; outline:none; width:220px;" />
                </div>
                <button type="button" style="position:relative; background:none; border:none; cursor:pointer; padding:6px;">
                    <svg width="20" height="20" fill="none" stroke="#64748b" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9"/></svg>
                    <span style="position:absolute; top:4px; right:4px; width:7px; height:7px; background:#ef4444; border-radius:50%; border:2px solid #fff;"></span>
                </button>
                <div style="display:flex; align-items:center; gap:10px;">
                    <div style="text-align:right;">
                        <p style="font-size:13px; font-weight:600; color:#0f172a; margin:0;"><asp:Literal ID="litStudentName" runat="server" Text="Student" /></p>
                        <p style="font-size:11px; color:#94a3b8; margin:0;">Premium Student</p>
                    </div>
                    <div style="width:36px; height:36px; border-radius:50%; background:#1B3C53; display:flex; align-items:center; justify-content:center; color:#fff; font-size:13px; font-weight:700; overflow:hidden; position:relative;">
                        <asp:Literal ID="litStudentInitial" runat="server" Text="S" />
                        <span style="position:absolute; bottom:1px; right:1px; width:8px; height:8px; background:#22c55e; border-radius:50%; border:1.5px solid #fff;"></span>
                    </div>
                </div>
            </div>
        </header>

        <!-- BODY -->
        <div style="flex:1; padding:28px 32px;">

            <!-- STAT CARDS -->
            <div style="display:grid; grid-template-columns:repeat(4,1fr); gap:16px; margin-bottom:32px;">
                <div class="stat-card">
                    <div style="width:42px; height:42px; background:#f1f5f9; border-radius:12px; display:flex; align-items:center; justify-content:center; flex-shrink:0;">
                        <svg width="20" height="20" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/></svg>
                    </div>
                    <div>
                        <p style="font-size:11px; color:#94a3b8; text-transform:uppercase; letter-spacing:.06em; font-weight:600; margin:0 0 2px;">Upcoming Sessions</p>
                        <p style="font-size:28px; font-weight:700; color:#0f172a; margin:0; line-height:1;">
                            <asp:Literal ID="litUpcoming" runat="server" Text="0" />
                        </p>
                        <p style="font-size:11px; color:#22c55e; margin:0; font-weight:500;">
                            +<asp:Literal ID="litUpcomingWeek" runat="server" Text="0" /> this week
                        </p>
                    </div>
                </div>
                <div class="stat-card">
                    <div style="width:42px; height:42px; background:#f1f5f9; border-radius:12px; display:flex; align-items:center; justify-content:center; flex-shrink:0;">
                        <svg width="20" height="20" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                    </div>
                    <div>
                        <p style="font-size:11px; color:#94a3b8; text-transform:uppercase; letter-spacing:.06em; font-weight:600; margin:0 0 2px;">Completed Sessions</p>
                        <p style="font-size:28px; font-weight:700; color:#0f172a; margin:0; line-height:1;">
                            <asp:Literal ID="litCompleted" runat="server" Text="0" />
                        </p>
                    </div>
                </div>
                <div class="stat-card">
                    <div style="width:42px; height:42px; background:#f1f5f9; border-radius:12px; display:flex; align-items:center; justify-content:center; flex-shrink:0;">
                        <svg width="20" height="20" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                    </div>
                    <div>
                        <p style="font-size:11px; color:#94a3b8; text-transform:uppercase; letter-spacing:.06em; font-weight:600; margin:0 0 2px;">Total Hours Learned</p>
                        <p style="font-size:28px; font-weight:700; color:#0f172a; margin:0; line-height:1;">
                            <asp:Literal ID="litTotalHours" runat="server" Text="0" />
                        </p>
                    </div>
                </div>
                <div class="stat-card">
                    <div style="width:42px; height:42px; background:#f1f5f9; border-radius:12px; display:flex; align-items:center; justify-content:center; flex-shrink:0;">
                        <svg width="20" height="20" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                    </div>
                    <div>
                        <p style="font-size:11px; color:#94a3b8; text-transform:uppercase; letter-spacing:.06em; font-weight:600; margin:0 0 2px;">Next Session</p>
                        <p style="font-size:22px; font-weight:700; color:#0f172a; margin:0; line-height:1; font-variant-numeric:tabular-nums;">
                            <asp:Literal ID="litNextSession" runat="server" Text="--:--:--" />
                        </p>
                    </div>
                </div>
            </div>

            <!-- UPCOMING SESSIONS HEADER -->
            <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom:16px;">
                <div style="display:flex; align-items:center; gap:10px;">
                    <h2 style="font-size:18px; font-weight:700; color:#0f172a; margin:0;">My Upcoming Sessions</h2>
                    <span style="background:#f1f5f9; color:#64748b; font-size:12px; font-weight:600; padding:3px 10px; border-radius:999px;">
                        <asp:Literal ID="litTotalUpcoming" runat="server" Text="0" /> Total
                    </span>
                </div>
                <div style="display:flex; gap:10px; align-items:center;">
                    <div style="position:relative;">
                        <svg style="position:absolute; left:10px; top:50%; transform:translateY(-50%);" width="14" height="14" fill="none" stroke="#94a3b8" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/></svg>
                        <asp:TextBox ID="txtFilter" runat="server" placeholder="Filter by tutor name..."
                            style="padding:8px 14px 8px 30px; font-size:13px; background:#fff; border:1px solid #e2e8f0; border-radius:10px; outline:none; width:200px;"
                            AutoPostBack="true" OnTextChanged="txtFilter_TextChanged" />
                    </div>
                    <button type="button" style="display:flex; align-items:center; gap:6px; padding:8px 16px; background:#fff; border:1px solid #e2e8f0; border-radius:10px; font-size:13px; color:#64748b; cursor:pointer;">
                        <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2a1 1 0 01-.293.707L13 13.414V19a1 1 0 01-.553.894l-4 2A1 1 0 017 21v-7.586L3.293 6.707A1 1 0 013 6V4z"/></svg>
                        Filter
                    </button>
                </div>
            </div>

            <!-- SESSION CARDS -->
            <asp:Repeater ID="rptSessions" runat="server" OnItemCommand="rptSessions_ItemCommand">
                <ItemTemplate>
                    <div class="session-card <%# (bool)Eval("IsLive") ? "live-card" : "" %>">
                        <div style="padding:20px 24px; display:flex; align-items:center; gap:16px;">

                            <!-- Avatar -->
                            <div style="width:52px; height:52px; border-radius:50%; background:#e2e8f0; overflow:hidden; flex-shrink:0; position:relative;">
                                <div style="width:100%; height:100%; background:linear-gradient(135deg,#1B3C53,#456882); display:flex; align-items:center; justify-content:center; color:#fff; font-size:18px; font-weight:700;">
                                    <%# Eval("TutorName") != null ? Eval("TutorName").ToString().Substring(0,1) : "T" %>
                                </div>
                                <%# (bool)Eval("IsLive") ? "<span style=\"position:absolute;bottom:2px;right:2px;width:12px;height:12px;background:#22c55e;border-radius:50%;border:2px solid #fff;\"></span>" : "" %>
                            </div>

                            <!-- Tutor Info -->
                            <div style="flex:1; min-width:0;">
                                <div style="display:flex; align-items:center; gap:8px; margin-bottom:2px;">
                                    <p style="font-size:15px; font-weight:600; color:#0f172a; margin:0;"><%# Eval("TutorName") %></p>
                                </div>
                                <p style="font-size:13px; color:#64748b; margin:0 0 4px;"><%# Eval("Subject") %></p>
                                <div style="display:flex; align-items:center; gap:3px;">
                                    <svg width="12" height="12" fill="#f59e0b" viewBox="0 0 20 20"><path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"/></svg>
                                    <span style="font-size:12px; color:#64748b; font-weight:500;"><%# Eval("TutorRating") %></span>
                                </div>
                            </div>

                            <!-- Date/Time -->
                            <div style="display:flex; align-items:center; gap:8px; min-width:180px;">
                                <svg width="16" height="16" fill="none" stroke="#94a3b8" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/></svg>
                                <div>
                                    <p style="font-size:13px; font-weight:600; color:#0f172a; margin:0;"><%# Eval("SessionDateLabel") %></p>
                                    <p style="font-size:12px; color:#64748b; margin:0;"><%# Eval("SessionTimeLabel") %></p>
                                </div>
                            </div>

                            <!-- Badges -->
                            <div style="display:flex; gap:6px; align-items:center;">
                                <span class="badge" style="background:#f1f5f9; color:#475569;">
                                    <svg width="11" height="11" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17H3a2 2 0 01-2-2V5a2 2 0 012-2h14a2 2 0 012 2v10a2 2 0 01-2 2h-2"/></svg>
                                    <%# Eval("MeetingPlatform") %>
                                </span>
                                <%# (bool)Eval("IsLive")
                                    ? "<span class=\"badge\" style=\"background:#fee2e2; color:#dc2626;\">● Live</span>"
                                    : "<span class=\"badge\" style=\"background:#f0fdf4; color:#16a34a;\">Scheduled</span>" %>
                            </div>

                            <!-- Actions -->
                            <div style="display:flex; align-items:center; gap:8px; margin-left:auto;">
                                <asp:LinkButton CommandName="ViewDetails" CommandArgument='<%# Eval("BookingId") %>'
                                    runat="server"
                                    style="padding:8px 16px; border:1px solid #e2e8f0; border-radius:10px; font-size:13px; font-weight:500; color:#334155; text-decoration:none; background:#fff; cursor:pointer;">
                                    View Details
                                </asp:LinkButton>
                                <asp:LinkButton CommandName="JoinSession" CommandArgument='<%# Eval("MeetingLink") %>'
                                    runat="server"
                                    style="padding:8px 18px; background:#1B3C53; color:#fff; border-radius:10px; font-size:13px; font-weight:600; text-decoration:none; border:none; cursor:pointer;">
                                    <%# (bool)Eval("IsLive") ? "Join Now" : "Join Session" %>
                                </asp:LinkButton>
                                <button type="button" style="padding:6px 8px; background:none; border:none; cursor:pointer; color:#94a3b8;">
                                    <svg width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M12 5v.01M12 12v.01M12 19v.01M12 6a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2zm0 7a1 1 0 110-2 1 1 0 010 2z"/></svg>
                                </button>
                            </div>
                        </div>

                        <!-- Attachment Row -->
                        <div style="padding:10px 24px 14px; border-top:1px solid #f8fafc; display:flex; align-items:center; justify-content:space-between;">
                            <div style="display:flex; gap:16px;">
                                <a href="#" style="display:flex; align-items:center; gap:5px; font-size:12px; color:#64748b; text-decoration:none;">
                                    <svg width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"/></svg>
                                    StudyMaterials.pdf
                                </a>
                                <a href="#" style="display:flex; align-items:center; gap:5px; font-size:12px; color:#64748b; text-decoration:none;">
                                    <svg width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/></svg>
                                    Homework_Assignment.docx
                                </a>
                            </div>
                            <p style="font-size:12px; color:#94a3b8; margin:0; font-style:italic;">
                                Next topic: "Advanced Linear Algebra – Eigenvalues"
                            </p>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoSessions" runat="server" Visible="false">
                <div style="background:#fff; border-radius:16px; border:1px solid #f1f5f9; padding:60px; text-align:center; color:#94a3b8; font-size:15px;">
                    No upcoming sessions found.
                </div>
            </asp:Panel>

            <!-- BOTTOM SECTION: Learning Progress + Quick Review -->
            <div style="display:grid; grid-template-columns:1fr 320px; gap:20px; margin-top:28px;">

                <!-- Learning Progress Chart -->
                <div style="background:#fff; border-radius:16px; border:1px solid #f1f5f9; box-shadow:0 1px 3px rgba(0,0,0,.04); padding:24px;">
                    <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom:20px;">
                        <div>
                            <h3 style="font-size:15px; font-weight:600; color:#0f172a; margin:0 0 3px;">Learning Progress</h3>
                            <p style="font-size:12px; color:#94a3b8; margin:0;">Visual trend of your quiz performance across sessions</p>
                        </div>
                        <a href="#" style="font-size:13px; color:#1B3C53; font-weight:500; text-decoration:none;">Details</a>
                    </div>
                    <canvas id="progressChart" height="100"></canvas>
                </div>

                <!-- Quick Review -->
                <div style="background:#fff; border-radius:16px; border:1px solid #f1f5f9; box-shadow:0 1px 3px rgba(0,0,0,.04); padding:24px;">
                    <h3 style="font-size:15px; font-weight:600; color:#0f172a; margin:0 0 4px;">Quick Review</h3>
                    <p style="font-size:12px; color:#94a3b8; margin:0 0 20px;">
                        Rate your last session with <asp:Literal ID="litLastTutorName" runat="server" Text="your tutor" />
                    </p>

                    <!-- Toast -->
                    <asp:Panel ID="pnlReviewToast" runat="server" Visible="false">
                        <div style="margin-bottom:12px; padding:10px 14px; border-radius:10px; font-size:13px; background:#f0fdf4; color:#16a34a; border:1px solid #bbf7d0;">
                            <asp:Literal ID="litReviewToast" runat="server" />
                        </div>
                    </asp:Panel>
                    <asp:Panel ID="pnlReviewError" runat="server" Visible="false">
                        <div style="margin-bottom:12px; padding:10px 14px; border-radius:10px; font-size:13px; background:#fef2f2; color:#dc2626; border:1px solid #fecaca;">
                            <asp:Literal ID="litReviewError" runat="server" />
                        </div>
                    </asp:Panel>

                    <!-- Star Rating -->
                    <div style="display:flex; justify-content:center; gap:8px; margin-bottom:20px;">
                        <asp:HiddenField ID="hfRating" runat="server" Value="0" />
                        <span class="star" onclick="setRating(1)" id="star1">★</span>
                        <span class="star" onclick="setRating(2)" id="star2">★</span>
                        <span class="star" onclick="setRating(3)" id="star3">★</span>
                        <span class="star" onclick="setRating(4)" id="star4">★</span>
                        <span class="star" onclick="setRating(5)" id="star5">★</span>
                    </div>

                    <!-- Comment -->
                    <div style="margin-bottom:16px;">
                        <div style="display:flex; align-items:center; justify-content:space-between; margin-bottom:8px; cursor:pointer;" onclick="toggleComment()">
                            <label style="font-size:13px; font-weight:500; color:#334155; cursor:pointer;">Add Comments</label>
                            <svg id="commentChevron" width="16" height="16" fill="none" stroke="#64748b" stroke-width="2" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7"/></svg>
                        </div>
                        <div id="commentBox">
                            <asp:TextBox ID="txtReviewComment" runat="server" TextMode="MultiLine" Rows="3"
                                CssClass="form-input"
                                placeholder="What did you like about the session?"></asp:TextBox>
                        </div>
                    </div>

                    <!-- Hidden fields for review -->
                    <asp:HiddenField ID="hfReviewBookingId" runat="server" Value="0" />
                    <asp:HiddenField ID="hfReviewTutorId"   runat="server" Value="0" />

                    <asp:Button ID="btnSubmitReview" runat="server"
                        Text="Submit Review"
                        style="width:100%; background:#1B3C53; color:#fff; padding:12px; border-radius:12px; font-size:14px; font-weight:600; border:none; cursor:pointer;"
                        OnClick="btnSubmitReview_Click" />
                </div>
            </div>

        </div>

        <!-- FOOTER -->
        <footer style="padding:20px 32px; text-align:center; border-top:1px solid #f1f5f9; background:#fff;">
            <p style="font-size:12px; color:#94a3b8; margin:0;">
                © 2024 TutorConnect. All rights reserved. •
                <a href="#" style="color:#94a3b8; text-decoration:none;">Privacy Policy</a> •
                <a href="#" style="color:#94a3b8; text-decoration:none;">Help Center</a>
            </p>
        </footer>
    </main>
</div>

<asp:HiddenField ID="hfCountdown" runat="server" Value="" />

<script>
// ── STAR RATING ──────────────────────────────
function setRating(val) {
    document.getElementById('<%= hfRating.ClientID %>').value = val;
    for (var i = 1; i <= 5; i++) {
        var s = document.getElementById('star' + i);
        s.classList.toggle('active', i <= val);
    }
}

// ── COMMENT TOGGLE ───────────────────────────
function toggleComment() {
    var box = document.getElementById('commentBox');
    var chv = document.getElementById('commentChevron');
    var open = box.style.display !== 'none';
    box.style.display = open ? 'none' : 'block';
    chv.style.transform = open ? 'rotate(-90deg)' : 'rotate(0deg)';
}

// ── COUNTDOWN TIMER ──────────────────────────
(function() {
    var target = document.getElementById('<%= hfCountdown.ClientID %>').value;
    var el = document.getElementById('countdownDisplay');
    if (!target || !el) return;
    var end = new Date(target).getTime();
    function tick() {
        var now = new Date().getTime();
        var diff = end - now;
        if (diff <= 0) { el.innerText = '00:00:00'; return; }
        var h = Math.floor(diff / 3600000);
        var m = Math.floor((diff % 3600000) / 60000);
        var s = Math.floor((diff % 60000) / 1000);
        el.innerText =
            String(h).padStart(2,'0') + ':' +
            String(m).padStart(2,'0') + ':' +
            String(s).padStart(2,'0');
        setTimeout(tick, 1000);
    }
    tick();
})();

// ── CHART ────────────────────────────────────
window.addEventListener('load', function() {
    var ctx = document.getElementById('progressChart');
    if (!ctx) return;
    new Chart(ctx, {
        type: 'line',
        data: {
            labels: ['W2','W3','W4','W5'],
            datasets: [{
                data: [65, 72, 80, 88],
                borderColor: '#1B3C53',
                backgroundColor: 'rgba(27,60,83,.08)',
                borderWidth: 2.5,
                pointRadius: 0,
                fill: true,
                tension: 0.4
            }]
        },
        options: {
            plugins: { legend: { display: false } },
            scales: {
                x: { grid: { display: false }, ticks: { color: '#94a3b8', font: { size: 11 } } },
                y: { display: false }
            }
        }
    });
});
</script>

</form>
</body>
</html>