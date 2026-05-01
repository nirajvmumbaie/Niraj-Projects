<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentResources.aspx.cs" Inherits="TutorConnect.StudentResources" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Student Resources | TutorConnect</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
    <link rel="stylesheet" href="StudentResources.css" />
</head>

<body>
<form runat="server" id="frmStudentResources">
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
            <a href="StudentDashboard.aspx"  class="nav-item"><i class="fa-solid fa-table-columns"></i> Dashboard</a>
            <a href="MyRequest.aspx"          class="nav-item"><i class="fa-solid fa-calendar-days"></i> My Sessions</a>
            <a href="FindTutors.aspx"         class="nav-item"><i class="fa-solid fa-users"></i> My Tutors</a>
            <a href="Assignments.aspx"        class="nav-item"><i class="fa-solid fa-clipboard-list"></i> Assignments</a>
            <a href="Quizzes.aspx"            class="nav-item"><i class="fa-solid fa-circle-question"></i> Quizzes</a>
            <a href="MyReviews.aspx"          class="nav-item"><i class="fa-solid fa-star"></i> Reviews</a>
            <a href="StudentResources.aspx"   class="nav-item active"><i class="fa-solid fa-book-open"></i> Resources</a>
            <a href="StudentProfile.aspx"     class="nav-item"><i class="fa-solid fa-gear"></i> Settings</a>
        </nav>
    </div>
    <div class="sidebar-bottom">
        <div class="sys-status">
            <div class="online-dot"></div>
            <span>System Online</span>
        </div>
        <a href="Logout.aspx" class="btn-logout">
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
            <input type="text" placeholder="Search resources..." oninput="filterCards(this.value)" />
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
            <h2><i class="fa-solid fa-book-open" style="margin-right:10px;opacity:.85;"></i>Student Resources</h2>
            <p>Access all learning materials and resources sent to you by your tutors.</p>
        </div>

        <!-- STAT CARDS -->
        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-icon ic-blue"><i class="fa-solid fa-book-open"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblTotalResources" runat="server" Text="0" /></div>
                    <div class="stat-lbl">Total Resources</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-green"><i class="fa-solid fa-user-tie"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblTotalTutors" runat="server" Text="0" /></div>
                    <div class="stat-lbl">Tutors Shared</div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon ic-purple"><i class="fa-regular fa-calendar"></i></div>
                <div>
                    <div class="stat-val"><asp:Label ID="lblLatestDate" runat="server" Text="—" /></div>
                    <div class="stat-lbl">Last Received</div>
                </div>
            </div>
        </div>

        <!-- FILTER BAR -->
        <div class="filter-bar">
            <span style="font-size:.84rem; font-weight:600; color:var(--navy);">
                <i class="fa-solid fa-filter" style="margin-right:6px; color:var(--muted);"></i>
                All Sent Resources
            </span>
            <div>
                <select class="filter-select" onchange="filterBySort(this.value)">
                    <option value="newest">Newest First</option>
                    <option value="oldest">Oldest First</option>
                    <option value="title">By Title</option>
                    <option value="teacher">By Teacher</option>
                </select>
            </div>
        </div>

        <!-- RESOURCE GRID -->
        <div class="resource-grid" id="resourceGrid">
            <asp:Repeater ID="rptResources" runat="server">
                <ItemTemplate>
                    <div class="resource-card"
                         data-title='<%# Eval("Title").ToString().ToLower() %>'
                         data-teacher='<%# Eval("AssignedBy").ToString().ToLower() %>'
                         data-date='<%# Eval("AssignedDate", "{0:yyyyMMdd}") %>'>

                        <div class="resource-card-top">
                            <div class="resource-card-meta">
                                <span class="resource-badge">
                                    <i class="fa-solid fa-paperclip" style="margin-right:4px;"></i> Resource
                                </span>
                                <span class="resource-date">
                                    <i class="fa-regular fa-calendar" style="margin-right:4px;"></i>
                                    <%# Eval("AssignedDate", "{0:MMM dd, yyyy}") %>
                                </span>
                            </div>

                            <div class="resource-title"><%# Eval("Title") %></div>

                            <div class="resource-teacher">
                                <i class="fa-solid fa-user-tie"></i>
                                Sent by <strong style="margin-left:4px;"><%# Eval("AssignedBy") %></strong>
                            </div>
                        </div>

                        <div class="resource-card-footer">
                            <a href='<%# Eval("ResourceLink") %>' target="_blank" class="btn-view">
                                <i class="fa-solid fa-arrow-up-right-from-square"></i> View Resource
                            </a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty-state">
                <i class="fa-solid fa-book-open"></i>
                <p>No resources have been sent to you yet. Check back later.</p>
            </asp:Panel>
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
    function filterCards(val) {
        val = val.toLowerCase();
        document.querySelectorAll('.resource-card').forEach(card => {
            var title = card.dataset.title || '';
            var teacher = card.dataset.teacher || '';
            card.style.display = (title.includes(val) || teacher.includes(val)) ? '' : 'none';
        });
    }

    function filterBySort(val) {
        var grid = document.getElementById('resourceGrid');
        var cards = Array.from(grid.querySelectorAll('.resource-card'));
        cards.sort(function (a, b) {
            if (val === 'title')
                return (a.dataset.title || '').localeCompare(b.dataset.title || '');
            if (val === 'teacher')
                return (a.dataset.teacher || '').localeCompare(b.dataset.teacher || '');
            if (val === 'oldest')
                return (a.dataset.date || '').localeCompare(b.dataset.date || '');
            return (b.dataset.date || '').localeCompare(a.dataset.date || '');
        });
        cards.forEach(c => grid.appendChild(c));
    }
</script>
</body>
</html>