<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SessionDetails.aspx.cs" Inherits="TutorConnect.SessionDetails" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Session Details | TutorConnect</title>
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700;800&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet" />
    <style>
        :root {
            --navy : #1B3C53;
            --navy2: #234C6A;
            --navy3: #2d5f82;
            --accent: #4A90D9;
            --bg   : #f0f4f8;
            --muted: #6b7f8e;
        }
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'DM Sans', sans-serif; background: var(--bg); color: var(--navy); min-height: 100vh; }
        h1,h2,h3,h4 { font-family: 'Sora', sans-serif; }

        .sidebar {
            width: 210px; background: #1a2e3b;
            display: flex; flex-direction: column; justify-content: space-between;
            padding: 26px 16px 22px;
            position: fixed; top: 0; left: 0; bottom: 0; z-index: 100;
        }
        .sidebar-logo { display: flex; align-items: center; gap: 10px; margin-bottom: 34px; }
        .logo-box {
            width: 36px; height: 36px; border-radius: 9px; flex-shrink: 0;
            background: linear-gradient(135deg, var(--accent) 0%, var(--navy2) 100%);
            display: flex; align-items: center; justify-content: center;
            box-shadow: 0 2px 8px rgba(74,144,217,0.35);
        }
        .logo-box svg { width: 22px; height: 22px; display: block; }
        .logo-text { color: #fff; font-weight: 600; font-size: 1rem; font-family: 'Sora', sans-serif; }
        .sidebar-nav { display: flex; flex-direction: column; gap: 2px; }
        .nav-item {
            display: flex; align-items: center; gap: 11px;
            padding: 10px 12px; border-radius: 10px;
            color: #93aabb; text-decoration: none;
            font-size: .84rem; font-weight: 500;
            transition: background .18s, color .18s;
        }
        .nav-item i { width: 17px; text-align: center; font-size: .88rem; }
        .nav-item:hover  { background: rgba(255,255,255,.07); color: #fff; }
        .nav-item.active { background: rgba(255,255,255,.13); color: #fff; }
        .sidebar-bottom { display: flex; flex-direction: column; gap: 10px; }
        .sys-status { display: flex; align-items: center; gap: 8px; color: #93aabb; font-size: .77rem; }
        .online-dot { width: 8px; height: 8px; border-radius: 50%; background: #4ade80; }
        .btn-logout {
            display: flex; align-items: center; gap: 10px;
            padding: 10px 12px; border-radius: 10px;
            background: rgba(239,68,68,.15); color: #f87171;
            text-decoration: none; font-size: .84rem; font-weight: 500;
            transition: background .18s;
        }
        .btn-logout:hover { background: rgba(239,68,68,.26); }

        .main-wrap { margin-left: 210px; flex: 1; display: flex; flex-direction: column; min-height: 100vh; }

        .topbar {
            display: flex; align-items: center; gap: 16px;
            padding: 15px 30px; background: #fff;
            border-bottom: 1px solid #e2e8f0;
            position: sticky; top: 0; z-index: 50;
        }
        .btn-back {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 7px 14px; border-radius: 9px;
            border: 1px solid #e2e8f0; background: #fff;
            font-size: .82rem; color: var(--muted);
            text-decoration: none; font-family: 'DM Sans', sans-serif;
            transition: border-color .18s, color .18s;
        }
        .btn-back:hover { border-color: var(--navy); color: var(--navy); }
        .topbar-title { font-size: 1.1rem; font-weight: 700; color: var(--navy); }

        .content { padding: 28px 30px; flex: 1; max-width: 960px; }

        .hero-card {
            background: linear-gradient(135deg, var(--navy) 0%, var(--navy3) 60%, #2a6fa8 100%);
            border-radius: 20px; padding: 28px 30px;
            color: #fff; margin-bottom: 22px;
            display: flex; align-items: center; gap: 22px;
            position: relative; overflow: hidden;
        }
        .hero-card::before {
            content: ''; position: absolute; top: -40px; right: -40px;
            width: 200px; height: 200px; border-radius: 50%;
            background: rgba(255,255,255,.06);
        }
        .tutor-avatar {
            width: 68px; height: 68px; border-radius: 50%;
            background: rgba(255,255,255,.18);
            display: flex; align-items: center; justify-content: center;
            font-size: 1.6rem; font-weight: 700; color: #fff;
            font-family: 'Sora', sans-serif; flex-shrink: 0;
            border: 2px solid rgba(255,255,255,.3);
        }
        .hero-info { flex: 1; }
        .hero-name { font-size: 1.25rem; font-weight: 700; margin-bottom: 3px; }
        .hero-sub  { font-size: .82rem; opacity: .78; margin-bottom: 8px; }
        .hero-rating { display: flex; align-items: center; gap: 5px; font-size: .82rem; }
        .hero-rating i { color: #fbbf24; }
        .btn-join-hero {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 11px 22px; border-radius: 12px;
            background: #fff; color: var(--navy);
            font-size: .85rem; font-weight: 700;
            text-decoration: none; font-family: 'Sora', sans-serif;
            transition: opacity .2s; flex-shrink: 0; position: relative; z-index: 1;
        }
        .btn-join-hero:hover { opacity: .88; }
        .no-link-txt { font-size: .8rem; color: rgba(255,255,255,.6); font-style: italic; }

        .detail-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 18px; }

        .card {
            background: #fff; border-radius: 16px;
            box-shadow: 0 1px 4px rgba(0,0,0,.06);
            padding: 22px;
        }
        .card-title {
            font-size: .8rem; font-weight: 700; color: var(--navy);
            text-transform: uppercase; letter-spacing: .06em;
            margin-bottom: 4px;
        }
        .card-sub { font-size: .74rem; color: var(--muted); margin-bottom: 16px; }

        .detail-row {
            display: flex; align-items: flex-start; gap: 12px;
            padding: 12px 0; border-bottom: 1px solid #f1f5f9;
        }
        .detail-row:last-child { border-bottom: none; }
        .detail-icon {
            width: 34px; height: 34px; background: #f0f4f8;
            border-radius: 9px; display: flex; align-items: center;
            justify-content: center; flex-shrink: 0; color: var(--navy);
        }
        .detail-icon i { font-size: .85rem; }
        .detail-lbl  { font-size: .7rem; color: var(--muted); font-weight: 600; text-transform: uppercase; letter-spacing: .05em; margin-bottom: 2px; }
        .detail-val  { font-size: .88rem; font-weight: 600; color: var(--navy); }
        .detail-hint { font-size: .75rem; color: var(--muted); margin-top: 2px; }

        .badge {
            display: inline-flex; align-items: center; gap: 4px;
            padding: 3px 10px; border-radius: 20px;
            font-size: .72rem; font-weight: 600;
        }
        .badge-green { background: #dcfce7; color: #16a34a; }
        .badge-slate { background: #f1f5f9; color: #475569; }

        .cred-box {
            background: #f8fafc; border: 1px solid #e2e8f0;
            border-radius: 11px; padding: 12px 14px;
            margin-top: 8px;
        }
        .cred-row {
            display: flex; align-items: center; justify-content: space-between;
            gap: 10px; padding: 7px 0;
            border-bottom: 1px solid #edf2f7;
        }
        .cred-row:last-child { border-bottom: none; padding-bottom: 0; }
        .cred-lbl {
            font-size: .72rem; color: var(--muted);
            font-weight: 600; width: 72px; flex-shrink: 0;
        }
        .cred-val {
            font-size: .82rem; font-weight: 600; color: var(--navy);
            flex: 1; word-break: break-all;
            font-family: 'Courier New', monospace;
        }
        .cred-val.link-val { color: var(--accent); text-decoration: none; }
        .cred-val.link-val:hover { text-decoration: underline; }
        .btn-copy {
            padding: 4px 10px; border-radius: 7px;
            background: var(--navy); color: #fff;
            font-size: .7rem; font-weight: 600;
            border: none; cursor: pointer;
            font-family: 'DM Sans', sans-serif;
            display: inline-flex; align-items: center; gap: 4px;
            transition: background .18s; flex-shrink: 0;
        }
        .btn-copy:hover  { background: var(--navy2); }
        .btn-copy.copied { background: #16a34a; }

        .activity-row { display: flex; align-items: center; gap: 10px; padding: 10px 0; }
        .act-dot { width: 10px; height: 10px; border-radius: 50%; background: #22c55e; flex-shrink: 0; }

        .footer {
            padding: 18px 30px; border-top: 1px solid #e2e8f0; background: #fff;
            text-align: center; font-size: .75rem; color: var(--muted); margin-top: auto;
        }
    </style>
</head>
<body>
<form id="form1" runat="server">
<div style="display:flex; min-height:100vh;">

<aside class="sidebar">
    <div>
        <div class="sidebar-logo">
            <div class="logo-box">
                <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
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
            <a href="MyRequest.aspx"         class="nav-item active"><i class="fa-solid fa-calendar-days"></i> My Sessions</a>
            <a href="FindTutors.aspx"        class="nav-item"><i class="fa-solid fa-users"></i> My Tutors</a>
            <a href="Assignments.aspx"       class="nav-item"><i class="fa-solid fa-clipboard-list"></i> Assignments</a>
            <a href="Quizzes.aspx"           class="nav-item"><i class="fa-solid fa-circle-question"></i> Quizzes</a>
            <a href="Messages.aspx"          class="nav-item"><i class="fa-solid fa-message"></i> Messages</a>
            <a href="MyReviews.aspx"         class="nav-item"><i class="fa-solid fa-star"></i> Reviews</a>
            <a href="StudentProfile.aspx"    class="nav-item"><i class="fa-solid fa-gear"></i> Settings</a>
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

<div class="main-wrap">

    <header class="topbar">
        <a href="MyRequest.aspx" class="btn-back">
            <i class="fa-solid fa-chevron-left"></i> Back to Sessions
        </a>
        <span class="topbar-title">Session Details</span>
    </header>

    <div class="content">

        <div class="hero-card">
            <div class="tutor-avatar">
                <asp:Literal ID="litTutorInitial" runat="server">T</asp:Literal>
            </div>
            <div class="hero-info">
                <div class="hero-name"><asp:Literal ID="litTutorName" runat="server" /></div>
                <div class="hero-sub">
                    <asp:Literal ID="litTutorSubject" runat="server" /> &nbsp;&#183;&nbsp;
                    <asp:Literal ID="litTutorEmail" runat="server" />
                </div>
                <div class="hero-rating">
                    <i class="fa-solid fa-star"></i>
                    <strong><asp:Literal ID="litTutorRating" runat="server" /></strong>
                    <span style="opacity:.65;">rating</span>
                </div>
            </div>
            <a id="btnJoin" runat="server" href="#" target="_blank" class="btn-join-hero">
                <i class="fa-solid fa-video"></i>
                <asp:Literal ID="litJoinLabel" runat="server">Join Session</asp:Literal>
            </a>
            <asp:Panel ID="pnlNoLink" runat="server" Visible="false">
                <span class="no-link-txt">Meeting link not available yet.</span>
            </asp:Panel>
        </div>

        <div class="detail-grid">

            <div class="card">
                <div class="card-title">Session Details</div>
                <div class="card-sub">Full information about this booking</div>

                <div class="detail-row">
                    <div class="detail-icon"><i class="fa-solid fa-book"></i></div>
                    <div>
                        <div class="detail-lbl">Subject</div>
                        <div class="detail-val"><asp:Literal ID="litSubject" runat="server" /></div>
                    </div>
                </div>

                <div class="detail-row">
                    <div class="detail-icon"><i class="fa-regular fa-calendar"></i></div>
                    <div>
                        <div class="detail-lbl">Date</div>
                        <div class="detail-val"><asp:Literal ID="litDate" runat="server" /></div>
                    </div>
                </div>

                <div class="detail-row">
                    <div class="detail-icon"><i class="fa-regular fa-clock"></i></div>
                    <div>
                        <div class="detail-lbl">Time</div>
                        <div class="detail-val"><asp:Literal ID="litTime" runat="server" /></div>
                        <div class="detail-hint">Duration: <asp:Literal ID="litDuration" runat="server" /></div>
                    </div>
                </div>

                <div class="detail-row">
                    <div class="detail-icon"><i class="fa-solid fa-laptop"></i></div>
                    <div>
                        <div class="detail-lbl">Platform</div>
                        <div class="detail-val"><asp:Literal ID="litPlatform" runat="server" /></div>
                    </div>
                </div>

                <div class="detail-row">
                    <div class="detail-icon"><i class="fa-solid fa-circle-check"></i></div>
                    <div>
                        <div class="detail-lbl">Status</div>
                        <div style="display:flex; gap:7px; margin-top:4px; flex-wrap:wrap;">
                            <span class="badge badge-green">
                                <i class="fa-solid fa-circle" style="font-size:.45rem;"></i>
                                <asp:Literal ID="litStatus" runat="server" />
                            </span>
                            <span class="badge badge-slate">
                                <asp:Literal ID="litSessionStatus" runat="server" />
                            </span>
                        </div>
                    </div>
                </div>
            </div>

            <div style="display:flex; flex-direction:column; gap:18px;">

                <div class="card">
                    <div class="card-title">Meeting Credentials</div>
                    <div class="card-sub">Use these details to join the session</div>
                    <div class="cred-box">

                        <div class="cred-row">
                            <span class="cred-lbl">Meeting ID</span>
                            <span class="cred-val" id="valMeetingId">
                                <asp:Literal ID="litMeetingId" runat="server" />
                            </span>
                            <button type="button" class="btn-copy" onclick="copyVal('valMeetingId', this)">
                                <i class="fa-regular fa-copy"></i> Copy
                            </button>
                        </div>

                        <div class="cred-row">
                            <span class="cred-lbl">Password</span>
                            <span class="cred-val" id="valPassword">
                                <asp:Literal ID="litPassword" runat="server" />
                            </span>
                            <button type="button" class="btn-copy" onclick="copyVal('valPassword', this)">
                                <i class="fa-regular fa-copy"></i> Copy
                            </button>
                        </div>

                        <div class="cred-row">
                            <span class="cred-lbl">Link</span>
                            <a id="ancMeetingLink" runat="server" class="cred-val link-val" target="_blank">
                                <asp:Literal ID="litMeetingLinkText" runat="server" />
                            </a>
                            <button type="button" class="btn-copy" onclick="copyAnchorHref(this)">
                                <i class="fa-regular fa-copy"></i> Copy
                            </button>
                        </div>

                    </div>
                </div>

                <div class="card">
                    <div class="card-title">Session Activity</div>
                    <div class="card-sub">Live status from the platform</div>
                    <div class="activity-row">
                        <div class="act-dot"></div>
                        <p style="font-size:.84rem; color:var(--muted);">
                            <asp:Literal ID="litSessionActivity" runat="server" />
                        </p>
                    </div>
                </div>

                <div class="card">
                    <div class="card-title">Scheduled Time</div>
                    <div class="card-sub">Confirmed booking window</div>
                    <div class="detail-row" style="border:none; padding-top:0;">
                        <div class="detail-icon"><i class="fa-regular fa-clock"></i></div>
                        <div>
                            <div class="detail-val"><asp:Literal ID="litTimeRepeat" runat="server" /></div>
                            <div class="detail-hint">Duration: <asp:Literal ID="litDurationRepeat" runat="server" /></div>
                        </div>
                    </div>
                </div>

            </div>
        </div>

    </div>

    <footer class="footer">
        &copy; 2024 TutorConnect Pro. All educational rights reserved.
    </footer>

</div>
</div>
</form>

<script>
    function copyVal(elemId, btn) {
        var el = document.getElementById(elemId);
        var txt = el ? el.innerText.trim() : '';
        doCopy(txt, btn);
    }

    function copyAnchorHref(btn) {
        var el = document.getElementById('<%= ancMeetingLink.ClientID %>');
        var txt = el ? (el.getAttribute('href') || '') : '';
        if (txt === '#') txt = '';
        doCopy(txt, btn);
    }

    function doCopy(txt, btn) {
        if (!txt || txt === '\u2014') {
            btn.innerHTML = '<i class="fa-solid fa-xmark"></i> N/A';
            setTimeout(function () { btn.innerHTML = '<i class="fa-regular fa-copy"></i> Copy'; }, 1800);
            return;
        }
        var finish = function () {
            btn.classList.add('copied');
            btn.innerHTML = '<i class="fa-solid fa-check"></i> Copied!';
            setTimeout(function () {
                btn.classList.remove('copied');
                btn.innerHTML = '<i class="fa-regular fa-copy"></i> Copy';
            }, 2000);
        };
        if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(txt).then(finish).catch(function () { fallback(txt, finish); });
        } else {
            fallback(txt, finish);
        }
    }

    function fallback(txt, finish) {
        var ta = document.createElement('textarea');
        ta.value = txt;
        ta.style.position = 'fixed'; ta.style.opacity = '0';
        document.body.appendChild(ta);
        ta.select();
        document.execCommand('copy');
        document.body.removeChild(ta);
        finish();
    }
</script>
</body>
</html>