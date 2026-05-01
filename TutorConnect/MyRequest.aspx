<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyRequest.aspx.cs" Inherits="TutorConnect.MyRequest" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width,initial-scale=1.0"/>
    <title>My Requests | TutorConnect</title>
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
        .nav-icon{width:32px;height:32px;border-radius:8px;background:rgba(255,255,255,.2);display:flex;align-items:center;justify-content:center;}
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
        .phead-in{max-width:1280px;margin:0 auto;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:12px;}
        .phead h1{font-size:clamp(1.2rem,2.5vw,1.6rem);color:#fff;font-weight:800;}
        .phead p{color:rgba(255,255,255,.65);font-size:.82rem;margin-top:3px;}
        .phead-btn{background:var(--accent);color:#fff;padding:9px 18px;border-radius:11px;font-size:.83rem;font-weight:700;transition:background .2s;display:flex;align-items:center;gap:7px;}
        .phead-btn:hover{background:#c96a2a;}

        /* LAYOUT */
        .wrap{max-width:1100px;margin:0 auto;padding:0 1rem;}
        .bc{padding:12px 0 2px;display:flex;align-items:center;gap:6px;font-size:.75rem;color:#64748B;flex-wrap:wrap;}
        .bc a{color:#64748B;} .bc a:hover{color:var(--navy);} .bc .cur{color:var(--navy);font-weight:700;}
        .pg{padding:16px 0 56px;display:flex;flex-direction:column;gap:18px;}

        /* STAT STRIP */
        .stats{display:grid;grid-template-columns:repeat(4,1fr);gap:14px;}
        .scard{background:#fff;border-radius:16px;box-shadow:0 2px 14px rgba(27,60,83,.07);padding:16px 18px;display:flex;align-items:center;gap:14px;transition:transform .25s,box-shadow .25s;}
        .scard:hover{transform:translateY(-3px);box-shadow:0 10px 26px rgba(27,60,83,.11);}
        .sic{width:44px;height:44px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:1rem;flex-shrink:0;}
        .sv{font-family:'Sora',sans-serif;font-size:1.5rem;font-weight:800;color:var(--navy);line-height:1;}
        .sl{font-size:.72rem;color:#64748B;margin-top:3px;}

        /* FILTER BAR */
        .fbar{background:#fff;border-radius:14px;box-shadow:0 2px 14px rgba(27,60,83,.07);padding:14px 18px;display:flex;align-items:center;gap:10px;flex-wrap:wrap;}
        .fbar-left{display:flex;align-items:center;gap:8px;flex:1;flex-wrap:wrap;}
        .tab-btn{padding:7px 16px;border-radius:10px;font-size:.8rem;font-weight:700;border:1.5px solid var(--border);background:#fff;color:#64748B;cursor:pointer;font-family:inherit;transition:all .2s;white-space:nowrap;}
        .tab-btn:hover{border-color:var(--navy);color:var(--navy);}
        .tab-btn.on{background:var(--navy);color:#fff;border-color:var(--navy);}
        .fsel{border:1.5px solid var(--border);border-radius:10px;padding:8px 12px;font-size:.82rem;font-family:inherit;background:#fff;cursor:pointer;outline:none;color:#1E293B;transition:border-color .2s;}
        .fsel:focus{border-color:var(--navy);}

        /* REQUEST CARD */
        .rcard{background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);overflow:hidden;transition:transform .25s,box-shadow .25s;}
        .rcard:hover{transform:translateY(-3px);box-shadow:0 10px 28px rgba(27,60,83,.11);}
        .rcard-stripe{height:5px;}
        .stripe-pending{background:linear-gradient(90deg,#F59E0B,#FBBF24);}
        .stripe-confirmed{background:linear-gradient(90deg,#16A34A,#22C55E);}
        .stripe-completed{background:linear-gradient(90deg,#2563EB,#3B82F6);}
        .stripe-cancelled{background:linear-gradient(90deg,#DC2626,#EF4444);}
        .rcard-body{padding:18px 20px;}
        .rcard-top{display:flex;align-items:flex-start;gap:14px;}
        .tav{width:54px;height:54px;border-radius:13px;object-fit:cover;border:2px solid var(--navy);display:block;flex-shrink:0;}
        .tav-i{width:54px;height:54px;border-radius:13px;background:linear-gradient(135deg,var(--navy),var(--navy2));color:#fff;display:flex;align-items:center;justify-content:center;font-weight:800;font-size:1rem;flex-shrink:0;font-family:'Sora',sans-serif;}
        .rcard-info{flex:1;min-width:0;}
        .rcard-name{font-family:'Sora',sans-serif;font-weight:800;font-size:.97rem;color:var(--navy);margin-bottom:2px;}
        .rcard-subj{font-size:.78rem;font-weight:700;color:var(--accent);margin-bottom:6px;}
        .rcard-meta{display:flex;flex-wrap:wrap;gap:12px;font-size:.74rem;color:#64748B;}
        .rcard-meta span{display:flex;align-items:center;gap:4px;}
        .rcard-meta i{color:#CBD5E1;font-size:.68rem;}
        .badge{font-size:.66rem;font-weight:700;padding:3px 11px;border-radius:999px;display:inline-flex;align-items:center;gap:4px;white-space:nowrap;}
        .badge-pending{background:#FEF3C7;color:#92400E;}
        .badge-confirmed{background:#DCFCE7;color:#166534;}
        .badge-completed{background:#DBEAFE;color:#1D4ED8;}
        .badge-cancelled{background:#FEE2E2;color:#DC2626;}
        .rcard-right{display:flex;flex-direction:column;align-items:flex-end;gap:8px;flex-shrink:0;}
        .rcard-price{font-family:'Sora',sans-serif;font-weight:800;font-size:1.1rem;color:var(--navy);}
        .rcard-price span{font-size:.68rem;color:#94A3B8;font-weight:400;}
        .rcard-divider{height:1px;background:var(--border);margin:14px 0;}
        .rcard-bottom{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:10px;}
        .rcard-msg{font-size:.77rem;color:#475569;flex:1;min-width:0;display:flex;align-items:flex-start;gap:6px;}
        .rcard-msg i{color:var(--accent);flex-shrink:0;margin-top:2px;font-size:.7rem;}
        .rcard-msg p{overflow:hidden;text-overflow:ellipsis;white-space:nowrap;}
        .rcard-actions{display:flex;gap:7px;flex-shrink:0;}
        .btn-view{background:var(--navy);color:#fff;padding:7px 16px;border-radius:10px;font-size:.76rem;font-weight:700;transition:background .2s;display:inline-flex;align-items:center;gap:5px;white-space:nowrap;}
        .btn-view:hover{background:var(--navy2);}
        .btn-cancel{background:#FEE2E2;color:#DC2626;padding:7px 14px;border-radius:10px;font-size:.76rem;font-weight:700;border:none;cursor:pointer;font-family:inherit;transition:all .2s;display:inline-flex;align-items:center;gap:5px;}
        .btn-cancel:hover{background:#DC2626;color:#fff;}

        /* EMPTY */
        .empty{text-align:center;padding:64px 16px;background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);}
        .empty-ic{width:72px;height:72px;border-radius:20px;background:var(--chip);display:flex;align-items:center;justify-content:center;margin:0 auto 14px;font-size:1.8rem;}
        .empty h3{font-family:'Sora',sans-serif;font-size:1rem;color:var(--navy);margin-bottom:6px;}
        .empty p{font-size:.82rem;color:#94A3B8;margin-bottom:18px;}
        .empty a{background:var(--navy);color:#fff;padding:10px 22px;border-radius:12px;font-size:.83rem;font-weight:700;}

        /* TOAST */
        .toast{position:fixed;bottom:24px;right:24px;z-index:500;background:var(--navy);color:#fff;border-radius:14px;padding:14px 18px;display:flex;align-items:center;gap:12px;min-width:260px;box-shadow:0 8px 32px rgba(27,60,83,.25);transform:translateY(80px);opacity:0;transition:all .35s cubic-bezier(.22,1,.36,1);pointer-events:none;}
        .toast.show{transform:translateY(0);opacity:1;pointer-events:all;}
        .toast-ic{width:32px;height:32px;border-radius:50%;display:flex;align-items:center;justify-content:center;flex-shrink:0;}

        /* CANCEL MODAL */
        .modal-bg{display:none;position:fixed;inset:0;background:rgba(0,0,0,.45);z-index:300;align-items:center;justify-content:center;}
        .modal-bg.open{display:flex;}
        .modal{background:#fff;border-radius:20px;padding:28px;max-width:400px;width:90%;box-shadow:0 20px 60px rgba(0,0,0,.2);animation:popIn .3s ease;}
        @keyframes popIn{from{opacity:0;transform:scale(.92);}to{opacity:1;transform:scale(1);}}
        .modal h3{font-family:'Sora',sans-serif;font-size:1.05rem;color:var(--navy);margin-bottom:8px;}
        .modal p{font-size:.83rem;color:#64748B;line-height:1.6;margin-bottom:20px;}
        .modal-btns{display:flex;gap:10px;}
        .modal-cancel{flex:1;padding:10px;border-radius:12px;border:2px solid var(--border);background:#fff;color:#64748B;font-weight:700;font-size:.85rem;cursor:pointer;font-family:inherit;transition:all .2s;}
        .modal-cancel:hover{border-color:var(--navy);color:var(--navy);}
        .modal-confirm{flex:1;padding:10px;border-radius:12px;border:none;background:#DC2626;color:#fff;font-weight:700;font-size:.85rem;cursor:pointer;font-family:inherit;transition:background .2s;}
        .modal-confirm:hover{background:#B91C1C;}

        /* ANIMATIONS */
        .fi{opacity:0;transform:translateY(16px);transition:opacity .5s,transform .5s;}
        .fi.v{opacity:1;transform:translateY(0);}

        /* FOOTER */
        footer{background:var(--navy);margin-top:40px;}
        .fg{max-width:1280px;margin:0 auto;padding:36px 1rem 24px;display:grid;grid-template-columns:1.3fr 1fr 1fr 1fr;gap:28px;}
        .fb{font-weight:800;color:#fff;display:flex;align-items:center;gap:8px;margin-bottom:8px;font-family:'Sora',sans-serif;}
        .fbi{width:26px;height:26px;border-radius:7px;background:rgba(255,255,255,.2);display:flex;align-items:center;justify-content:center;flex-shrink:0;}
        .fd{color:rgba(255,255,255,.6);font-size:.78rem;line-height:1.6;}
        .fct{color:#fff;font-weight:700;font-size:.88rem;margin-bottom:10px;}
        .fl{list-style:none;display:flex;flex-direction:column;gap:7px;}
        .fl a{color:rgba(255,255,255,.6);font-size:.78rem;transition:color .2s;}
        .fl a:hover{color:#fff;}
        .fbot{border-top:1px solid rgba(255,255,255,.1);}
        .fbi2{max-width:1280px;margin:0 auto;padding:12px 1rem;display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:7px;}
        .fc{color:rgba(255,255,255,.4);font-size:.72rem;}

        /* RESPONSIVE */
        @media(max-width:1023px){.stats{grid-template-columns:repeat(2,1fr);}.nav-links{display:none;}.hbg{display:block;}.fg{grid-template-columns:1fr 1fr;}}
        @media(max-width:767px){.stats{grid-template-columns:repeat(2,1fr);}.rcard-top{flex-wrap:wrap;}.rcard-right{flex-direction:row;align-items:center;width:100%;justify-content:space-between;}.fg{grid-template-columns:1fr;}}
        @media(max-width:479px){.stats{grid-template-columns:1fr 1fr;}.rcard-actions{flex-direction:column;width:100%;}.btn-view,.btn-cancel{justify-content:center;width:100%;}}
    </style>
</head>
<body>
<form runat="server">

<!-- NAV -->
<nav class="nav">
    <div class="nav-in">
        <a href="StudentDashboard.aspx" class="nav-brand brand">
            <div class="nav-icon"><i class="fa-solid fa-graduation-cap" style="color:#fff;font-size:.8rem;"></i></div>
            TutorConnect
        </a>
        <div class="nav-links">
            <a href="StudentDashboard.aspx" class="nav-dash">
                <i class="fa-solid fa-gauge-high" style="margin-right:5px;"></i>Dashboard
            </a>
            <a href="FindTutors.aspx">Find Tutors</a>
            <a href="MyRequest.aspx" class="act">My Requests</a>
            <a href="StudentSession.aspx">My Sessions</a>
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
        <a href="MyRequest.aspx" class="hi"><i class="fa-solid fa-clock-rotate-left"></i>My Requests</a>
        <a href="StudentSession.aspx"><i class="fa-solid fa-calendar-days"></i>My Sessions</a>
        <a href="Assignments.aspx"><i class="fa-solid fa-book-open"></i>Assignments</a>
        <a href="StudentProfile.aspx"><i class="fa-solid fa-user"></i>Profile</a>
        <a href="Logout.aspx"><i class="fa-solid fa-right-from-bracket"></i>Logout</a>
    </div>
</nav>

<!-- PAGE HEADER -->
<div class="phead">
    <div class="phead-in">
        <div>
            <h1>My Booking Requests</h1>
            <p>Track and manage all your session requests</p>
        </div>
        <a href="FindTutors.aspx" class="phead-btn">
            <i class="fa-solid fa-plus"></i>New Request
        </a>
    </div>
</div>

<!-- BREADCRUMB -->
<div class="wrap">
    <nav class="bc">
        <a href="StudentDashboard.aspx">Home</a>
        <i class="fa-solid fa-chevron-right" style="font-size:.55rem;"></i>
        <span class="cur">My Requests</span>
    </nav>
</div>

<div class="wrap">
<div class="pg">

    <!-- STAT STRIP -->
    <div class="stats fi">
        <div class="scard">
            <div class="sic" style="background:#EFF6FF;">
                <i class="fa-solid fa-list-check" style="color:#2563EB;"></i>
            </div>
            <div>
                <div class="sv"><asp:Label ID="lblTotal" runat="server" Text="0" /></div>
                <div class="sl">Total Requests</div>
            </div>
        </div>
        <div class="scard">
            <div class="sic" style="background:#FFF7ED;">
                <i class="fa-solid fa-hourglass-half" style="color:var(--accent);"></i>
            </div>
            <div>
                <div class="sv"><asp:Label ID="lblPending" runat="server" Text="0" /></div>
                <div class="sl">Pending</div>
            </div>
        </div>
        <div class="scard">
            <div class="sic" style="background:#F0FDF4;">
                <i class="fa-solid fa-circle-check" style="color:#16A34A;"></i>
            </div>
            <div>
                <div class="sv"><asp:Label ID="lblConfirmed" runat="server" Text="0" /></div>
                <div class="sl">Confirmed</div>
            </div>
        </div>
        <div class="scard">
            <div class="sic" style="background:#F0F9FF;">
                <i class="fa-solid fa-flag-checkered" style="color:#0EA5E9;"></i>
            </div>
            <div>
                <div class="sv"><asp:Label ID="lblCompleted" runat="server" Text="0" /></div>
                <div class="sl">Completed</div>
            </div>
        </div>
    </div>

    <!-- FILTER BAR -->
    <div class="fbar fi">
        <div class="fbar-left">
            <button type="button" class="tab-btn on" id="tabAll"
                onclick="filterCards('all', this)">
                All
            </button>
            <button type="button" class="tab-btn" id="tabPending"
                onclick="filterCards('pending', this)">
                <i class="fa-solid fa-hourglass-half" style="margin-right:4px;"></i>Pending
            </button>
            <button type="button" class="tab-btn" id="tabConfirmed"
                onclick="filterCards('confirmed', this)">
                <i class="fa-solid fa-circle-check" style="margin-right:4px;"></i>Confirmed
            </button>
            <button type="button" class="tab-btn" id="tabCompleted"
                onclick="filterCards('completed', this)">
                <i class="fa-solid fa-flag-checkered" style="margin-right:4px;"></i>Completed
            </button>
            <button type="button" class="tab-btn" id="tabCancelled"
                onclick="filterCards('cancelled', this)">
                <i class="fa-solid fa-ban" style="margin-right:4px;"></i>Cancelled
            </button>
        </div>
        <asp:DropDownList ID="ddlSort" runat="server" CssClass="fsel"
            AutoPostBack="true" OnSelectedIndexChanged="ddlSort_Changed">
            <asp:ListItem Text="Newest First"  Value="newest"  />
            <asp:ListItem Text="Oldest First"  Value="oldest"  />
            <asp:ListItem Text="Session Date"  Value="session" />
            <asp:ListItem Text="Price: High"   Value="price_hi"/>
            <asp:ListItem Text="Price: Low"    Value="price_lo"/>
        </asp:DropDownList>
    </div>

    <!-- REQUEST CARDS -->
    <div id="cardList" style="display:flex;flex-direction:column;gap:14px;">
        <asp:Repeater ID="rptRequests" runat="server"
            OnItemDataBound="rptRequests_ItemDataBound"
            OnItemCommand="rptRequests_ItemCommand">
            <ItemTemplate>
                <div class="rcard fi" data-status='<%# Eval("Status").ToString().ToLower() %>'>
                    <div class='rcard-stripe stripe-<%# Eval("Status").ToString().ToLower() %>'></div>
                    <div class="rcard-body">
                        <div class="rcard-top">
                            <asp:Literal ID="litAvatar" runat="server" />
                            <div class="rcard-info">
                                <div class="rcard-name"><%# Eval("TutorName") %></div>
                                <div class="rcard-subj">
                                    <i class="fa-solid fa-book" style="margin-right:4px;"></i>
                                    <%# Eval("Subject") %>
                                </div>
                                <div class="rcard-meta">
                                    <span>
                                        <i class="fa-solid fa-calendar"></i>
                                        <%# Eval("SessionDate", "{0:dd MMM yyyy}") %>
                                    </span>
                                    <span>
                                        <i class="fa-solid fa-clock"></i>
                                        <%# Eval("SessionStartTime") %>
                                    </span>
                                    <span>
                                        <i class="fa-solid fa-hourglass-half"></i>
                                        <%# Eval("SessionDurationMinutes") %> min
                                    </span>
                                    <span>
                                        <i class="fa-solid fa-calendar-plus"></i>
                                        Requested <%# Eval("CreatedAt", "{0:dd MMM yyyy}") %>
                                    </span>
                                </div>
                            </div>
                            <div class="rcard-right">
                                <div class="rcard-price">
                                    &#8377;<%# string.Format("{0:N0}", Eval("TotalAmount")) %>
                                    <span>total</span>
                                </div>
                                <span class='badge badge-<%# Eval("Status").ToString().ToLower() %>'>
                                    <asp:Literal ID="litStatusIcon" runat="server" />
                                    <%# Eval("Status") %>
                                </span>
                            </div>
                        </div>

                        <asp:Panel ID="pnlMsg" runat="server" Visible="false">
                            <div class="rcard-divider"></div>
                            <div class="rcard-msg">
                                <i class="fa-solid fa-message"></i>
                                <p><asp:Label ID="lblMsg" runat="server" /></p>
                            </div>
                        </asp:Panel>

                        <div class="rcard-divider"></div>
                        <div class="rcard-bottom">
                            <div style="font-size:.72rem;color:#94A3B8;">
                                &#8377;<%# Eval("PricePerHour") %>/hr &nbsp;·&nbsp;
                                <%# Eval("SessionDurationMinutes") %> min session
                            </div>
                            <div class="rcard-actions">
                                <a href='<%# "ViewTutor.aspx?TutorID=" + Eval("TutorId") %>'
                                   class="btn-view">
                                    <i class="fa-regular fa-eye"></i>View Tutor
                                </a>
                                <asp:Literal ID="litCancelBtn" runat="server" />
                            </div>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <!-- EMPTY STATE -->
    <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty fi v">
        <div class="empty-ic">
            <i class="fa-solid fa-calendar-xmark" style="color:var(--navy);"></i>
        </div>
        <h3>No Requests Found</h3>
        <p>You haven't made any booking requests yet.</p>
        <a href="FindTutors.aspx">
            <i class="fa-solid fa-magnifying-glass" style="margin-right:6px;"></i>Find a Tutor
        </a>
    </asp:Panel>

    <!-- HIDDEN CANCEL TRIGGER -->
    <asp:Button ID="btnCancelTrigger" runat="server" style="display:none;"
        OnClick="btnCancelTrigger_Click" />
    <asp:HiddenField ID="hfCancelId" runat="server" />

</div>
</div>

<!-- CANCEL MODAL -->
<div class="modal-bg" id="cancelModal">
    <div class="modal">
        <div style="width:48px;height:48px;border-radius:14px;background:#FEE2E2;display:flex;align-items:center;justify-content:center;margin-bottom:14px;">
            <i class="fa-solid fa-triangle-exclamation" style="color:#DC2626;font-size:1.2rem;"></i>
        </div>
        <h3>Cancel This Request?</h3>
        <p>Are you sure you want to cancel this booking request? This action cannot be undone.</p>
        <div class="modal-btns">
            <button type="button" class="modal-cancel" onclick="closeModal()">Keep Request</button>
            <button type="button" class="modal-confirm" onclick="confirmCancel()">Yes, Cancel</button>
        </div>
    </div>
</div>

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
            <div class="fb"><div class="fbi"><i class="fa-solid fa-graduation-cap" style="color:#fff;font-size:.72rem;"></i></div>TutorConnect</div>
            <p class="fd">India's most trusted tutoring platform for JEE, NEET, CBSE and all major competitive exams.</p>
        </div>
        <div><div class="fct">For Students</div><ul class="fl"><li><a href="FindTutors.aspx">Find a Tutor</a></li><li><a href="MyRequest.aspx">My Requests</a></li><li><a href="StudentSession.aspx">My Sessions</a></li></ul></div>
        <div><div class="fct">Account</div><ul class="fl"><li><a href="StudentDashboard.aspx">Dashboard</a></li><li><a href="StudentProfile.aspx">My Profile</a></li><li><a href="Logout.aspx">Logout</a></li></ul></div>
        <div><div class="fct">Support</div><ul class="fl"><li><a href="Contact.aspx">Contact Us</a></li><li><a href="About.aspx">About</a></li></ul></div>
    </div>
    <div class="fbot"><div class="fbi2">
        <p class="fc">&copy; 2024 TutorConnect India. All rights reserved.</p>
    </div></div>
</footer>

</form>
<script>
    // Filter tabs
    function filterCards(status, btn) {
        document.querySelectorAll('.tab-btn').forEach(function (b) { b.classList.remove('on'); });
        btn.classList.add('on');
        document.querySelectorAll('.rcard').forEach(function (c) {
            c.style.display = (status === 'all' || c.dataset.status === status) ? '' : 'none';
        });
    }

    // Cancel modal
    var pendingCancelId = '';
    function openCancelModal(bookingId) {
        pendingCancelId = bookingId;
        document.getElementById('cancelModal').classList.add('open');
    }
    function closeModal() {
        document.getElementById('cancelModal').classList.remove('open');
        pendingCancelId = '';
    }
    function confirmCancel() {
        if (!pendingCancelId) return;
        document.getElementById('<%= hfCancelId.ClientID %>').value = pendingCancelId;
        document.getElementById('cancelModal').classList.remove('open');
        document.getElementById('<%= btnCancelTrigger.ClientID %>').click();
    }

    // Toast
    var toastTimer;
    function showToast(title, sub, ok) {
        var ic = document.getElementById('toastIc');
        ic.innerHTML = ok
            ? "<i class='fa-solid fa-check' style='color:#22C55E;font-size:.8rem;'></i>"
            : "<i class='fa-solid fa-triangle-exclamation' style='color:#FCD34D;font-size:.8rem;'></i>";
        ic.style.background = 'rgba(255,255,255,.15)';
        document.getElementById('toastTitle').textContent = title;
        document.getElementById('toastSub').textContent = sub;
        var t = document.getElementById('toastBox');
        t.classList.add('show');
        clearTimeout(toastTimer);
        toastTimer = setTimeout(function () { t.classList.remove('show'); }, 3500);
    }

    // Show toast from server-side redirect flag
    (function () {
        var q = new URLSearchParams(location.search);
        if (q.get('cancelled') === '1')
            showToast('Request Cancelled', 'Your booking request has been cancelled.', false);
    })();

    // Scroll animation
    (function () {
        var io = new IntersectionObserver(function (entries) {
            entries.forEach(function (e) { if (e.isIntersecting) e.target.classList.add('v'); });
        }, { threshold: 0.06 });
        document.querySelectorAll('.fi').forEach(function (el) { io.observe(el); });
    })();
</script>
</body>
</html>