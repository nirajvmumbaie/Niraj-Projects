<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyReviews.aspx.cs" Inherits="TutorConnect.MyReviews" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width,initial-scale=1.0"/>
    <title>My Reviews | TutorConnect</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Sora:wght@700;800&display=swap" rel="stylesheet"/>
    <style>
        :root{--navy:#1B3C53;--navy2:#234C6A;--accent:#E07B39;--gold:#F5A623;--bg:#F0F4F8;--border:#E2E8F0;--chip:#EBF5FB;}
        *,*::before,*::after{box-sizing:border-box;margin:0;padding:0;}
        body{font-family:'Plus Jakarta Sans',sans-serif;background:var(--bg);color:#1E293B;overflow-x:hidden;}
        a{text-decoration:none;} img{max-width:100%;display:block;}
        h1,h2,h3,.brand{font-family:'Sora',sans-serif;}

        /* NAV */
        .nav{background:var(--navy);position:sticky;top:0;z-index:100;box-shadow:0 2px 12px rgba(27,60,83,.4);}
        .nav-in{max-width:1280px;margin:0 auto;padding:0 1rem;height:64px;display:flex;align-items:center;justify-content:space-between;gap:12px;}
        .nav-brand{display:flex;align-items:center;gap:8px;color:#fff;font-weight:800;font-size:1.1rem;flex-shrink:0;}
        .nav-icon{
            width:32px;height:32px;border-radius:8px;
            background:linear-gradient(135deg,#4A90D9 0%,#234C6A 100%);
            display:flex;align-items:center;justify-content:center;
            box-shadow:0 2px 6px rgba(74,144,217,0.35);
            flex-shrink:0;
        }
        .nav-icon svg{width:18px;height:18px;display:block;}
        .nav-links{display:flex;align-items:center;gap:22px;}
        .nav-links a{color:#CBD5E1;font-size:.875rem;transition:color .2s;white-space:nowrap;}
        .nav-links a:hover{color:#fff;} .nav-links a.act{color:#fff;}
        .nav-dash{background:rgba(255,255,255,.12);padding:6px 14px;border-radius:8px;border:1px solid rgba(255,255,255,.2);font-weight:700!important;}
        .nav-r{display:flex;align-items:center;gap:10px;flex-shrink:0;}
        .nav-out{color:rgba(255,255,255,.8);font-size:.875rem;transition:color .2s;white-space:nowrap;}
        .nav-out:hover{color:#fff;}
        .hbg{display:none;background:none;border:none;cursor:pointer;color:#fff;padding:6px 8px;border-radius:8px;}
        .hbg:hover{background:rgba(255,255,255,.1);}
        .mob-menu{display:none;flex-direction:column;background:var(--navy2);border-top:1px solid rgba(255,255,255,.1);}
        .mob-menu.open{display:flex;}
        .mob-menu a{padding:13px 20px;color:#CBD5E1;font-size:.9rem;border-bottom:1px solid rgba(255,255,255,.07);display:flex;align-items:center;gap:12px;transition:background .2s,color .2s;}
        .mob-menu a:hover,.mob-menu a.hi{color:#fff;background:rgba(255,255,255,.08);}
        .mob-menu a i{width:16px;text-align:center;}

        /* PAGE HEADER */
        .phead{background:linear-gradient(135deg,var(--navy),#0F2A3E);padding:28px 1rem 24px;}
        .phead-in{max-width:1280px;margin:0 auto;}
        .phead h1{font-size:clamp(1.2rem,2.5vw,1.6rem);color:#fff;font-weight:800;}
        .phead p{color:rgba(255,255,255,.65);font-size:.82rem;margin-top:3px;}

        /* LAYOUT */
        .wrap{max-width:1100px;margin:0 auto;padding:0 1rem;}
        .bc{padding:12px 0 2px;display:flex;align-items:center;gap:6px;font-size:.75rem;color:#64748B;flex-wrap:wrap;}
        .bc a{color:#64748B;} .bc a:hover{color:var(--navy);} .bc .cur{color:var(--navy);font-weight:700;}
        .pg{padding:16px 0 56px;display:grid;grid-template-columns:1fr 320px;gap:22px;align-items:start;}
        .main{display:flex;flex-direction:column;gap:18px;}

        /* CARD */
        .card{background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);overflow:hidden;}
        .card-p{padding:22px;}
        .st{display:flex;align-items:center;gap:10px;font-weight:700;font-size:.95rem;color:var(--navy);margin-bottom:16px;}
        .st::after{content:'';flex:1;height:1.5px;background:var(--border);}

        /* STAT STRIP */
        .stats{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;}
        .scard{background:#fff;border-radius:16px;box-shadow:0 2px 14px rgba(27,60,83,.07);padding:16px 18px;display:flex;align-items:center;gap:13px;transition:transform .25s,box-shadow .25s;}
        .scard:hover{transform:translateY(-3px);box-shadow:0 10px 26px rgba(27,60,83,.11);}
        .sic{width:44px;height:44px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:1rem;flex-shrink:0;}
        .sv{font-family:'Sora',sans-serif;font-size:1.5rem;font-weight:800;color:var(--navy);line-height:1;}
        .sl{font-size:.72rem;color:#64748B;margin-top:3px;}

        /* FILTER BAR */
        .fbar{background:#fff;border-radius:14px;box-shadow:0 2px 14px rgba(27,60,83,.07);padding:14px 18px;display:flex;align-items:center;gap:10px;flex-wrap:wrap;}
        .tab-btn{padding:7px 16px;border-radius:10px;font-size:.8rem;font-weight:700;border:1.5px solid var(--border);background:#fff;color:#64748B;cursor:pointer;font-family:inherit;transition:all .2s;white-space:nowrap;}
        .tab-btn:hover{border-color:var(--navy);color:var(--navy);}
        .tab-btn.on{background:var(--navy);color:#fff;border-color:var(--navy);}
        .fsel{border:1.5px solid var(--border);border-radius:10px;padding:8px 12px;font-size:.82rem;font-family:inherit;background:#fff;cursor:pointer;outline:none;color:#1E293B;transition:border-color .2s;margin-left:auto;}
        .fsel:focus{border-color:var(--navy);}

        /* REVIEW CARD */
        .rcard{background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);overflow:hidden;transition:transform .25s,box-shadow .25s;}
        .rcard:hover{transform:translateY(-3px);box-shadow:0 10px 28px rgba(27,60,83,.11);}
        .rcard-stripe{height:5px;background:linear-gradient(90deg,var(--gold),#FBBF24);}
        .rcard-body{padding:18px 20px;}
        .rcard-top{display:flex;align-items:flex-start;gap:14px;}
        .tav{width:54px;height:54px;border-radius:13px;object-fit:cover;border:2px solid var(--navy);display:block;flex-shrink:0;}
        .tav-i{width:54px;height:54px;border-radius:13px;background:linear-gradient(135deg,var(--navy),var(--navy2));color:#fff;display:flex;align-items:center;justify-content:center;font-weight:800;font-size:1rem;flex-shrink:0;font-family:'Sora',sans-serif;}
        .rcard-info{flex:1;min-width:0;}
        .rcard-name{font-family:'Sora',sans-serif;font-weight:800;font-size:.97rem;color:var(--navy);margin-bottom:2px;}
        .rcard-subj{font-size:.75rem;color:#64748B;margin-bottom:6px;display:flex;align-items:center;gap:5px;}
        .rcard-subj i{color:var(--accent);font-size:.68rem;}
        .stars-row{display:flex;align-items:center;gap:3px;}
        .star{font-size:1.05rem;color:#E2E8F0;cursor:default;}
        .star.filled{color:var(--gold);}
        .rcard-right{display:flex;flex-direction:column;align-items:flex-end;gap:6px;flex-shrink:0;}
        .rcard-date{font-size:.7rem;color:#94A3B8;white-space:nowrap;}
        .edit-btn{background:var(--chip);color:var(--navy);border:1px solid #C7DFF0;padding:5px 12px;border-radius:9px;font-size:.74rem;font-weight:700;cursor:pointer;font-family:inherit;transition:all .2s;display:inline-flex;align-items:center;gap:5px;}
        .edit-btn:hover{background:var(--navy);color:#fff;border-color:var(--navy);}
        .delete-btn{background:#FEE2E2;color:#DC2626;border:1px solid #FECACA;padding:5px 12px;border-radius:9px;font-size:.74rem;font-weight:700;cursor:pointer;font-family:inherit;transition:all .2s;display:inline-flex;align-items:center;gap:5px;}
        .delete-btn:hover{background:#DC2626;color:#fff;}
        .rcard-divider{height:1px;background:var(--border);margin:13px 0;}
        .review-text{font-size:.83rem;color:#475569;line-height:1.7;}

        /* PENDING REVIEW CARD */
        .pcard{background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);overflow:hidden;border:2px dashed var(--border);transition:border-color .25s;}
        .pcard:hover{border-color:var(--navy);}
        .pcard-body{padding:18px 20px;display:flex;align-items:center;gap:14px;}
        .pcard-info{flex:1;min-width:0;}
        .pcard-name{font-family:'Sora',sans-serif;font-weight:800;font-size:.9rem;color:var(--navy);margin-bottom:2px;}
        .pcard-meta{font-size:.74rem;color:#94A3B8;}
        .write-btn{background:var(--navy);color:#fff;padding:9px 18px;border-radius:11px;font-size:.78rem;font-weight:700;border:none;cursor:pointer;font-family:inherit;transition:background .2s;display:inline-flex;align-items:center;gap:6px;white-space:nowrap;flex-shrink:0;}
        .write-btn:hover{background:var(--navy2);}

        /* EMPTY */
        .empty{text-align:center;padding:56px 16px;background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);}
        .empty-ic{width:72px;height:72px;border-radius:20px;background:var(--chip);display:flex;align-items:center;justify-content:center;margin:0 auto 14px;font-size:1.8rem;}
        .empty h3{font-family:'Sora',sans-serif;font-size:1rem;color:var(--navy);margin-bottom:6px;}
        .empty p{font-size:.82rem;color:#94A3B8;margin-bottom:18px;}
        .empty a{background:var(--navy);color:#fff;padding:10px 22px;border-radius:12px;font-size:.83rem;font-weight:700;}

        /* SIDEBAR */
        .side{display:flex;flex-direction:column;gap:16px;}
        .side-card{background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);padding:20px;}

        /* RATING SUMMARY */
        .rat-big{text-align:center;padding:16px 0 14px;border-bottom:1px solid var(--border);margin-bottom:14px;}
        .rat-num{font-family:'Sora',sans-serif;font-size:3rem;font-weight:800;color:var(--navy);line-height:1;}
        .rat-stars{display:flex;justify-content:center;gap:4px;margin:6px 0 4px;}
        .rat-star{font-size:1.2rem;color:#E2E8F0;}
        .rat-star.filled{color:var(--gold);}
        .rat-lbl{font-size:.75rem;color:#94A3B8;}
        .bar-row{display:flex;align-items:center;gap:8px;margin-bottom:7px;}
        .bar-lbl{font-size:.74rem;color:#64748B;width:14px;text-align:right;flex-shrink:0;}
        .bar-track{flex:1;height:7px;background:#F1F5F9;border-radius:99px;overflow:hidden;}
        .bar-fill{height:100%;background:var(--gold);border-radius:99px;transition:width .6s ease;}
        .bar-count{font-size:.72rem;color:#94A3B8;width:18px;text-align:right;flex-shrink:0;}

        /* WRITE REVIEW MODAL */
        .modal-bg{display:none;position:fixed;inset:0;background:rgba(0,0,0,.45);z-index:300;align-items:flex-start;justify-content:center;padding-top:60px;overflow-y:auto;}
        .modal-bg.open{display:flex;}
        .modal{background:#fff;border-radius:20px;padding:28px;max-width:520px;width:90%;box-shadow:0 20px 60px rgba(0,0,0,.2);animation:popIn .3s ease;margin-bottom:20px;}
        @keyframes popIn{from{opacity:0;transform:scale(.92);}to{opacity:1;transform:scale(1);}}
        .modal-title{font-family:'Sora',sans-serif;font-size:1.05rem;color:var(--navy);font-weight:800;margin-bottom:4px;}
        .modal-sub{font-size:.78rem;color:#94A3B8;margin-bottom:20px;}
        .flabel{font-size:.8rem;font-weight:700;color:var(--navy);margin-bottom:6px;display:block;}
        .star-picker{display:flex;gap:6px;margin-bottom:16px;}
        .sp-star{font-size:1.8rem;color:#E2E8F0;cursor:pointer;transition:color .15s,transform .15s;}
        .sp-star:hover,.sp-star.sel{color:var(--gold);transform:scale(1.15);}
        .ftxt{width:100%;border:1.5px solid var(--border);border-radius:11px;padding:10px 14px;font-size:.85rem;font-family:inherit;outline:none;resize:vertical;min-height:100px;transition:border-color .2s;color:#1E293B;}
        .ftxt:focus{border-color:var(--navy);}
        .fhint{font-size:.7rem;color:#94A3B8;margin-top:5px;margin-bottom:16px;}
        .modal-btns{display:flex;gap:10px;}
        .modal-close{flex:1;padding:11px;border-radius:12px;border:2px solid var(--border);background:#fff;color:#64748B;font-weight:700;font-size:.85rem;cursor:pointer;font-family:inherit;transition:all .2s;}
        .modal-close:hover{border-color:var(--navy);color:var(--navy);}
        .modal-submit{flex:1;padding:11px;border-radius:12px;border:none;background:var(--navy);color:#fff;font-weight:700;font-size:.85rem;cursor:pointer;font-family:inherit;transition:background .2s;}
        .modal-submit:hover{background:var(--navy2);}
        .modal-err{background:#FEE2E2;color:#DC2626;border-radius:9px;padding:9px 13px;font-size:.78rem;font-weight:600;margin-bottom:12px;display:none;}
        .modal-err.show{display:block;}

        /* DELETE MODAL */
        .del-modal{background:#fff;border-radius:20px;padding:28px;max-width:380px;width:90%;box-shadow:0 20px 60px rgba(0,0,0,.2);animation:popIn .3s ease;}

        /* TOAST */
        .toast{position:fixed;bottom:24px;right:24px;z-index:500;background:var(--navy);color:#fff;border-radius:14px;padding:14px 18px;display:flex;align-items:center;gap:12px;min-width:260px;box-shadow:0 8px 32px rgba(27,60,83,.25);transform:translateY(80px);opacity:0;transition:all .35s cubic-bezier(.22,1,.36,1);pointer-events:none;}
        .toast.show{transform:translateY(0);opacity:1;pointer-events:all;}
        .toast-ic{width:32px;height:32px;border-radius:50%;background:rgba(255,255,255,.15);display:flex;align-items:center;justify-content:center;flex-shrink:0;}

        /* ANIMATIONS */
        .fi{opacity:0;transform:translateY(16px);transition:opacity .5s,transform .5s;}
        .fi.v{opacity:1;transform:translateY(0);}

        /* FOOTER */
        footer{background:var(--navy);margin-top:40px;}
        .fg{max-width:1280px;margin:0 auto;padding:36px 1rem 24px;display:grid;grid-template-columns:1.3fr 1fr 1fr 1fr;gap:28px;}
        .fb{font-weight:800;color:#fff;display:flex;align-items:center;gap:8px;margin-bottom:8px;font-family:'Sora',sans-serif;}
        .fbi{
            width:26px;height:26px;border-radius:7px;
            background:linear-gradient(135deg,#4A90D9 0%,#234C6A 100%);
            display:flex;align-items:center;justify-content:center;flex-shrink:0;
        }
        .fbi svg{width:14px;height:14px;display:block;}
        .fd{color:rgba(255,255,255,.6);font-size:.78rem;line-height:1.6;}
        .fct{color:#fff;font-weight:700;font-size:.88rem;margin-bottom:10px;}
        .fl{list-style:none;display:flex;flex-direction:column;gap:7px;}
        .fl a{color:rgba(255,255,255,.6);font-size:.78rem;transition:color .2s;}
        .fl a:hover{color:#fff;}
        .fbot{border-top:1px solid rgba(255,255,255,.1);}
        .fbi2{max-width:1280px;margin:0 auto;padding:12px 1rem;display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:7px;}
        .fc{color:rgba(255,255,255,.4);font-size:.72rem;}

        /* RESPONSIVE */
        @media(max-width:1023px){.pg{grid-template-columns:1fr;}.side{display:grid;grid-template-columns:1fr 1fr;gap:16px;}.nav-links{display:none;}.hbg{display:block;}.fg{grid-template-columns:1fr 1fr;}}
        @media(max-width:767px){.stats{grid-template-columns:1fr 1fr;}.side{grid-template-columns:1fr;}.fg{grid-template-columns:1fr;}}
        @media(max-width:479px){.stats{grid-template-columns:1fr 1fr;}.rcard-top{flex-wrap:wrap;}.rcard-right{flex-direction:row;width:100%;justify-content:space-between;align-items:center;}}
    </style>
</head>
<body>
<form runat="server">

<!-- NAV -->
<nav class="nav">
    <div class="nav-in">
        <a href="StudentDashboard.aspx" class="nav-brand brand">
            <div class="nav-icon">
                <!-- Graduation Cap SVG -->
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
            TutorConnect
        </a>
        <div class="nav-links">
            <a href="StudentDashboard.aspx" class="nav-dash">
                <i class="fa-solid fa-gauge-high" style="margin-right:5px;"></i>Dashboard
            </a>
            <a href="FindTutors.aspx">Find Tutors</a>
            <a href="MyRequest.aspx">My Requests</a>
            <a href="MyReviews.aspx" class="act">My Reviews</a>
            <a href="Assignments.aspx">Assignments</a>
            <a href="StudentProfile.aspx">Profile</a>
        </div>
        <div class="nav-r">
            <a href="StudentLogout.aspx" class="nav-out">Logout</a>
            <button class="hbg" type="button"
                onclick="document.getElementById('mm').classList.toggle('open')">
                <i class="fa-solid fa-bars" style="font-size:1.1rem;"></i>
            </button>
        </div>
    </div>
    <div class="mob-menu" id="mm">
        <a href="StudentDashboard.aspx"><i class="fa-solid fa-gauge-high"></i>Dashboard</a>
        <a href="FindTutors.aspx"><i class="fa-solid fa-magnifying-glass"></i>Find Tutors</a>
        <a href="MyRequest.aspx"><i class="fa-solid fa-clock-rotate-left"></i>My Requests</a>
        <a href="MyReviews.aspx" class="hi"><i class="fa-solid fa-star"></i>My Reviews</a>
        <a href="Assignments.aspx"><i class="fa-solid fa-book-open"></i>Assignments</a>
        <a href="StudentProfile.aspx"><i class="fa-solid fa-user"></i>Profile</a>
        <a href="Logout.aspx"><i class="fa-solid fa-right-from-bracket"></i>Logout</a>
    </div>
</nav>

<!-- PAGE HEADER -->
<div class="phead">
    <div class="phead-in">
        <h1>My Reviews</h1>
        <p>Reviews you've written and sessions awaiting your feedback</p>
    </div>
</div>

<!-- BREADCRUMB -->
<div class="wrap">
    <nav class="bc">
        <a href="StudentDashboard.aspx">Home</a>
        <i class="fa-solid fa-chevron-right" style="font-size:.55rem;"></i>
        <span class="cur">My Reviews</span>
    </nav>
</div>

<div class="wrap">
<div class="pg">

  <!-- ══ LEFT ══ -->
  <div class="main">

    <!-- STAT STRIP -->
    <div class="stats fi">
        <div class="scard">
            <div class="sic" style="background:#FFF7ED;">
                <i class="fa-solid fa-star" style="color:var(--gold);"></i>
            </div>
            <div>
                <div class="sv"><asp:Label ID="lblTotalReviews" runat="server" Text="0" /></div>
                <div class="sl">Reviews Written</div>
            </div>
        </div>
        <div class="scard">
            <div class="sic" style="background:#EFF6FF;">
                <i class="fa-solid fa-chart-line" style="color:#2563EB;"></i>
            </div>
            <div>
                <div class="sv"><asp:Label ID="lblAvgRating" runat="server" Text="—" /></div>
                <div class="sl">Avg Rating Given</div>
            </div>
        </div>
        <div class="scard">
            <div class="sic" style="background:#F0FDF4;">
                <i class="fa-solid fa-pen-to-square" style="color:#16A34A;"></i>
            </div>
            <div>
                <div class="sv"><asp:Label ID="lblPending" runat="server" Text="0" /></div>
                <div class="sl">Awaiting Review</div>
            </div>
        </div>
    </div>

    <!-- PENDING REVIEWS -->
    <asp:Panel ID="pnlPending" runat="server" Visible="false">
        <div class="card card-p fi">
            <div class="st">Sessions Awaiting Your Review</div>
            <div style="display:flex;flex-direction:column;gap:10px;">
                <asp:Repeater ID="rptPending" runat="server"
                    OnItemDataBound="rptPending_ItemDataBound">
                    <ItemTemplate>
                        <div class="pcard">
                            <div class="pcard-body">
                                <asp:Literal ID="litPendingAvatar" runat="server" />
                                <div class="pcard-info">
                                    <div class="pcard-name"><%# Eval("TutorName") %></div>
                                    <div class="pcard-meta">
                                        <i class="fa-solid fa-book" style="color:var(--accent);margin-right:4px;font-size:.65rem;"></i><%# Eval("Subject") %>
                                        &nbsp;·&nbsp;
                                        <i class="fa-solid fa-calendar" style="color:#94A3B8;margin-right:4px;font-size:.65rem;"></i><%# Eval("SessionDate", "{0:dd MMM yyyy}") %>
                                    </div>
                                </div>
                                <button type="button" class="write-btn"
                                    onclick='openWriteModal(
                                        <%# Eval("BookingId") %>,
                                        <%# Eval("TutorId") %>,
                                        "<%# Server.HtmlEncode(Eval("TutorName").ToString()) %>",
                                        "<%# Server.HtmlEncode(Eval("Subject").ToString()) %>",
                                        0, "")'>
                                    <i class="fa-solid fa-pen-to-square"></i>Write Review
                                </button>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </asp:Panel>

    <!-- FILTER BAR -->
    <div class="fbar fi">
        <button type="button" class="tab-btn on" onclick="filterReviews('all', this)">All</button>
        <button type="button" class="tab-btn" onclick="filterReviews('5', this)">
            <i class="fa-solid fa-star" style="color:var(--gold);margin-right:3px;"></i>5 Stars
        </button>
        <button type="button" class="tab-btn" onclick="filterReviews('4', this)">4 Stars</button>
        <button type="button" class="tab-btn" onclick="filterReviews('3', this)">3 Stars</button>
        <asp:DropDownList ID="ddlSort" runat="server" CssClass="fsel"
            AutoPostBack="true" OnSelectedIndexChanged="ddlSort_Changed">
            <asp:ListItem Text="Newest First" Value="newest"  />
            <asp:ListItem Text="Oldest First" Value="oldest"  />
            <asp:ListItem Text="Rating: High" Value="rat_hi"  />
            <asp:ListItem Text="Rating: Low"  Value="rat_lo"  />
        </asp:DropDownList>
    </div>

    <!-- REVIEWS LIST -->
    <div id="reviewList" style="display:flex;flex-direction:column;gap:14px;">
        <asp:Repeater ID="rptReviews" runat="server"
            OnItemDataBound="rptReviews_ItemDataBound">
            <ItemTemplate>
                <div class="rcard fi" data-rating='<%# Eval("Rating") %>'>
                    <div class="rcard-stripe"></div>
                    <div class="rcard-body">
                        <div class="rcard-top">
                            <asp:Literal ID="litAvatar" runat="server" />
                            <div class="rcard-info">
                                <div class="rcard-name"><%# Eval("TutorName") %></div>
                                <div class="rcard-subj">
                                    <i class="fa-solid fa-book"></i><%# Eval("Subject") %>
                                </div>
                                <div class="stars-row">
                                    <asp:Literal ID="litStars" runat="server" />
                                    <span style="font-size:.78rem;font-weight:700;color:var(--navy);margin-left:6px;">
                                        <%# Eval("Rating") %>.0
                                    </span>
                                </div>
                            </div>
                            <div class="rcard-right">
                                <div class="rcard-date">
                                    <i class="fa-regular fa-calendar" style="margin-right:3px;"></i>
                                    <%# Eval("CreatedAt", "{0:dd MMM yyyy}") %>
                                </div>
                                <button type="button" class="edit-btn"
                                    onclick='openWriteModal(
                                        <%# Eval("BookingId") %>,
                                        <%# Eval("TutorId") %>,
                                        "<%# Server.HtmlEncode(Eval("TutorName").ToString()) %>",
                                        "<%# Server.HtmlEncode(Eval("Subject").ToString()) %>",
                                        <%# Eval("Rating") %>,
                                        "<%# Server.HtmlEncode(Eval("ReviewText").ToString().Replace("\"","&quot;")) %>")'>
                                    <i class="fa-solid fa-pen"></i>Edit
                                </button>
                                <button type="button" class="delete-btn"
                                    onclick='openDeleteModal(<%# Eval("ReviewId") %>)'>
                                    <i class="fa-solid fa-trash"></i>Delete
                                </button>
                            </div>
                        </div>
                        <div class="rcard-divider"></div>
                        <p class="review-text"><%# Eval("ReviewText") %></p>
                        <div style="margin-top:10px;font-size:.72rem;color:#94A3B8;">
                            <i class="fa-solid fa-graduation-cap" style="margin-right:4px;"></i>
                            Session on <%# Eval("SessionDate", "{0:dd MMM yyyy}") %>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- EMPTY -->
    <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty fi v">
        <div class="empty-ic">
            <i class="fa-solid fa-star-half-stroke" style="color:var(--navy);"></i>
        </div>
        <h3>No Reviews Yet</h3>
        <p>Complete sessions to unlock the ability to leave reviews.</p>
        <a href="FindTutors.aspx">
            <i class="fa-solid fa-magnifying-glass" style="margin-right:6px;"></i>Find a Tutor
        </a>
    </asp:Panel>

  </div>
  <!-- ══ END LEFT ══ -->

  <!-- ══ RIGHT SIDEBAR ══ -->
  <div class="side">

    <!-- RATING SUMMARY -->
    <div class="side-card fi">
        <div class="st">Your Rating Summary</div>
        <div class="rat-big">
            <div class="rat-num"><asp:Label ID="lblSideAvg" runat="server" Text="—" /></div>
            <div class="rat-stars">
                <asp:Literal ID="litSideStars" runat="server" />
            </div>
            <div class="rat-lbl"><asp:Label ID="lblSideTotal" runat="server" Text="0 reviews given" /></div>
        </div>
        <asp:Repeater ID="rptBars" runat="server">
            <ItemTemplate>
                <div class="bar-row">
                    <span class="bar-lbl"><%# Eval("Star") %></span>
                    <div class="bar-track">
                        <div class="bar-fill" style='width:<%# Eval("Pct") %>%;'></div>
                    </div>
                    <span class="bar-count"><%# Eval("Count") %></span>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- TIPS CARD -->
    <div class="side-card fi">
        <div class="st">Review Tips</div>
        <div style="display:flex;flex-direction:column;gap:10px;">
            <div style="display:flex;gap:10px;align-items:flex-start;">
                <div style="width:28px;height:28px;border-radius:8px;background:#EFF6FF;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                    <i class="fa-solid fa-check" style="color:#2563EB;font-size:.72rem;"></i>
                </div>
                <p style="font-size:.77rem;color:#64748B;line-height:1.6;">Be honest and specific about what helped you most.</p>
            </div>
            <div style="display:flex;gap:10px;align-items:flex-start;">
                <div style="width:28px;height:28px;border-radius:8px;background:#FFF7ED;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                    <i class="fa-solid fa-star" style="color:var(--gold);font-size:.72rem;"></i>
                </div>
                <p style="font-size:.77rem;color:#64748B;line-height:1.6;">Rate based on teaching quality, clarity and punctuality.</p>
            </div>
            <div style="display:flex;gap:10px;align-items:flex-start;">
                <div style="width:28px;height:28px;border-radius:8px;background:#F0FDF4;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
                    <i class="fa-solid fa-users" style="color:#16A34A;font-size:.72rem;"></i>
                </div>
                <p style="font-size:.77rem;color:#64748B;line-height:1.6;">Your review helps other students choose the right tutor.</p>
            </div>
        </div>
    </div>

  </div>
  <!-- ══ END RIGHT ══ -->

</div>
</div>

<!-- WRITE / EDIT REVIEW MODAL -->
<div class="modal-bg" id="writeModal">
    <div class="modal">
        <div style="width:44px;height:44px;border-radius:13px;background:#FFF7ED;display:flex;align-items:center;justify-content:center;margin-bottom:12px;">
            <i class="fa-solid fa-star" style="color:var(--gold);font-size:1.1rem;"></i>
        </div>
        <div class="modal-title" id="modalTitle">Write a Review</div>
        <div class="modal-sub" id="modalSub">Share your experience</div>
        <div class="modal-err" id="modalErr">Please select a star rating.</div>

        <label class="flabel">Your Rating</label>
        <div class="star-picker" id="starPicker">
            <span class="sp-star" data-val="1" onclick="pickStar(1)">&#9733;</span>
            <span class="sp-star" data-val="2" onclick="pickStar(2)">&#9733;</span>
            <span class="sp-star" data-val="3" onclick="pickStar(3)">&#9733;</span>
            <span class="sp-star" data-val="4" onclick="pickStar(4)">&#9733;</span>
            <span class="sp-star" data-val="5" onclick="pickStar(5)">&#9733;</span>
        </div>

        <label class="flabel">Your Review</label>
        <textarea id="reviewText" class="ftxt"
            placeholder="Describe your experience — what did you learn, how was the teaching style?…"></textarea>
        <div class="fhint" id="charCount">0 / 500 characters</div>

        <div class="modal-btns">
            <button type="button" class="modal-close" onclick="closeWriteModal()">Cancel</button>
            <button type="button" class="modal-submit" onclick="submitReview()">
                <i class="fa-solid fa-paper-plane" style="margin-right:6px;"></i>Submit Review
            </button>
        </div>
    </div>
</div>

<!-- DELETE CONFIRM MODAL -->
<div class="modal-bg" id="deleteModal">
    <div class="del-modal" style="margin-top:60px;">
        <div style="width:48px;height:48px;border-radius:14px;background:#FEE2E2;display:flex;align-items:center;justify-content:center;margin-bottom:14px;">
            <i class="fa-solid fa-trash" style="color:#DC2626;font-size:1.1rem;"></i>
        </div>
        <h3 style="font-family:'Sora',sans-serif;font-size:1rem;color:var(--navy);margin-bottom:8px;">Delete This Review?</h3>
        <p style="font-size:.82rem;color:#64748B;line-height:1.6;margin-bottom:20px;">This action cannot be undone. Your review will be permanently removed.</p>
        <div class="modal-btns">
            <button type="button" class="modal-close" onclick="closeDeleteModal()">Keep Review</button>
            <button type="button" class="modal-submit" style="background:#DC2626;"
                onclick="confirmDelete()">Yes, Delete</button>
        </div>
    </div>
</div>

<!-- HIDDEN SERVER FIELDS -->
<asp:HiddenField ID="hfBookingId"  runat="server" />
<asp:HiddenField ID="hfTutorId"    runat="server" />
<asp:HiddenField ID="hfRating"     runat="server" />
<asp:HiddenField ID="hfReviewText" runat="server" />
<asp:HiddenField ID="hfReviewId"   runat="server" />
<asp:HiddenField ID="hfAction"     runat="server" />
<asp:Button ID="btnSubmitTrigger" runat="server" style="display:none;"
    OnClick="btnSubmitTrigger_Click" />
<asp:Button ID="btnDeleteTrigger" runat="server" style="display:none;"
    OnClick="btnDeleteTrigger_Click" />

<!-- TOAST -->
<div id="toastBox" class="toast">
    <div class="toast-ic" id="toastIc"></div>
    <div>
        <p id="toastTitle" style="font-size:.83rem;font-weight:700;margin-bottom:2px;"></p>
        <p id="toastSub"   style="font-size:.72rem;opacity:.65;"></p>
    </div>
</div>

<!-- FOOTER -->
<footer>
    <div class="fg">
        <div>
            <div class="fb">
                <div class="fbi">
                    <!-- Graduation Cap SVG -->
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
                TutorConnect
            </div>
            <p class="fd">India's most trusted tutoring platform for JEE, NEET, CBSE and all major competitive exams.</p>
        </div>
        <div><div class="fct">For Students</div><ul class="fl"><li><a href="FindTutors.aspx">Find a Tutor</a></li><li><a href="MyRequest.aspx">My Requests</a></li><li><a href="MyReviews.aspx">My Reviews</a></li></ul></div>
        <div><div class="fct">Account</div><ul class="fl"><li><a href="StudentDashboard.aspx">Dashboard</a></li><li><a href="StudentProfile.aspx">My Profile</a></li><li><a href="Logout.aspx">Logout</a></li></ul></div>
        <div><div class="fct">Support</div><ul class="fl"><li><a href="Contact.aspx">Contact Us</a></li><li><a href="About.aspx">About</a></li></ul></div>
    </div>
    <div class="fbot"><div class="fbi2">
        <p class="fc">&copy; 2024 TutorConnect India. All rights reserved.</p>
    </div></div>
</footer>

</form>
<script>
    function filterReviews(val, btn) {
        document.querySelectorAll('.tab-btn').forEach(function (b) { b.classList.remove('on'); });
        btn.classList.add('on');
        document.querySelectorAll('.rcard').forEach(function (c) {
            c.style.display = (val === 'all' || c.dataset.rating === val) ? '' : 'none';
        });
    }

    var selectedRating = 0;
    function pickStar(val) {
        selectedRating = val;
        document.querySelectorAll('.sp-star').forEach(function (s) {
            s.classList.toggle('sel', parseInt(s.dataset.val) <= val);
        });
        document.getElementById('modalErr').classList.remove('show');
    }

    var modalBookingId = 0, modalTutorId = 0;
    function openWriteModal(bookingId, tutorId, tutorName, subject, rating, reviewText) {
        modalBookingId = bookingId;
        modalTutorId   = tutorId;
        selectedRating = parseInt(rating) || 0;

        document.getElementById('modalTitle').textContent =
            rating > 0 ? 'Edit Your Review' : 'Write a Review';
        document.getElementById('modalSub').textContent =
            tutorName + ' · ' + subject;

        document.querySelectorAll('.sp-star').forEach(function (s) {
            s.classList.toggle('sel', parseInt(s.dataset.val) <= selectedRating);
        });

        var ta = document.getElementById('reviewText');
        ta.value = reviewText
            ? reviewText.replace(/&amp;/g,'&').replace(/&quot;/g,'"').replace(/&#39;/g,"'")
            : '';
        updateCharCount(ta);

        document.getElementById('modalErr').classList.remove('show');
        document.getElementById('writeModal').classList.add('open');
    }
    function closeWriteModal() {
        document.getElementById('writeModal').classList.remove('open');
    }
    function submitReview() {
        if (selectedRating === 0) {
            document.getElementById('modalErr').classList.add('show');
            return;
        }
        var txt = document.getElementById('reviewText').value.trim();

        document.getElementById('<%= hfBookingId.ClientID %>').value  = modalBookingId;
        document.getElementById('<%= hfTutorId.ClientID %>').value    = modalTutorId;
        document.getElementById('<%= hfRating.ClientID %>').value     = selectedRating;
        document.getElementById('<%= hfReviewText.ClientID %>').value = txt;
        document.getElementById('<%= hfAction.ClientID %>').value     = 'save';

        closeWriteModal();
        document.getElementById('<%= btnSubmitTrigger.ClientID %>').click();
    }

    var pendingDeleteId = 0;
    function openDeleteModal(reviewId) {
        pendingDeleteId = reviewId;
        document.getElementById('deleteModal').classList.add('open');
    }
    function closeDeleteModal() {
        document.getElementById('deleteModal').classList.remove('open');
        pendingDeleteId = 0;
    }
    function confirmDelete() {
        document.getElementById('<%= hfReviewId.ClientID %>').value = pendingDeleteId;
        closeDeleteModal();
        document.getElementById('<%= btnDeleteTrigger.ClientID %>').click();
    }

    function updateCharCount(el) {
        document.getElementById('charCount').textContent =
            el.value.length + ' / 500 characters';
    }
    document.getElementById('reviewText').addEventListener('input', function () {
        updateCharCount(this);
        if (this.value.length > 500) this.value = this.value.substring(0, 500);
    });

    var toastTimer;
    function showToast(title, sub, ok) {
        document.getElementById('toastIc').innerHTML = ok
            ? "<i class='fa-solid fa-check' style='color:#22C55E;font-size:.8rem;'></i>"
            : "<i class='fa-solid fa-trash' style='color:#FCD34D;font-size:.8rem;'></i>";
        document.getElementById('toastTitle').textContent = title;
        document.getElementById('toastSub').textContent = sub;
        var t = document.getElementById('toastBox');
        t.classList.add('show');
        clearTimeout(toastTimer);
        toastTimer = setTimeout(function () { t.classList.remove('show'); }, 3500);
    }

    (function () {
        var q = new URLSearchParams(location.search);
        if (q.get('saved') === '1')
            showToast('Review Submitted!', 'Thank you for your feedback.', true);
        else if (q.get('deleted') === '1')
            showToast('Review Deleted', 'Your review has been removed.', false);
    })();

    (function () {
        var io = new IntersectionObserver(function (entries) {
            entries.forEach(function (e) { if (e.isIntersecting) e.target.classList.add('v'); });
        }, { threshold: 0.06 });
        document.querySelectorAll('.fi').forEach(function (el) { io.observe(el); });
    })();
</script>
</body>
</html>