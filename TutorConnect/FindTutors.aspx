<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FindTutors.aspx.cs" Inherits="TutorConnect.FindTutors" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width,initial-scale=1.0"/>
    <title>Find a Tutor | TutorConnect</title>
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

        /* LOADER */
        .loader{display:none;position:fixed;inset:0;z-index:200;background:rgba(240,244,248,.85);flex-direction:column;align-items:center;justify-content:center;gap:12px;}
        .loader.show{display:flex;}
        .spin{width:44px;height:44px;border-radius:50%;border:4px solid #E2E8F0;border-top-color:var(--navy);animation:spin .8s linear infinite;}
        @keyframes spin{to{transform:rotate(360deg);}}
        .loader p{font-size:.83rem;color:var(--navy);font-weight:600;}

        /* HERO */
        .hero{background:linear-gradient(135deg,var(--navy),#0F2A3E);padding:44px 1rem 38px;text-align:center;}
        .hero h1{font-size:clamp(1.5rem,3.5vw,2.1rem);color:#fff;font-weight:800;margin-bottom:8px;}
        .hero p{color:rgba(255,255,255,.7);font-size:.9rem;margin-bottom:26px;}
        .sbar{max-width:760px;margin:0 auto;display:flex;gap:10px;flex-wrap:wrap;}
        .sinp{flex:1;min-width:180px;border:none;border-radius:12px;padding:12px 16px;font-size:.88rem;font-family:inherit;outline:none;color:#1E293B;}
        .ssel{border:none;border-radius:12px;padding:12px 16px;font-size:.86rem;font-family:inherit;background:#fff;cursor:pointer;outline:none;color:#1E293B;min-width:140px;}
        .sbtn{background:var(--accent);color:#fff;border:none;border-radius:12px;padding:12px 22px;font-size:.88rem;font-weight:700;cursor:pointer;font-family:inherit;transition:background .2s;display:flex;align-items:center;gap:7px;white-space:nowrap;}
        .sbtn:hover{background:#c96a2a;}
        .hero-stats{display:flex;justify-content:center;gap:28px;margin-top:20px;flex-wrap:wrap;}
        .hstat{color:rgba(255,255,255,.7);font-size:.77rem;display:flex;align-items:center;gap:6px;}
        .hstat strong{color:#fff;font-size:.9rem;}

        /* FILTER BAR */
        .fbar{background:#fff;border-bottom:1px solid var(--border);padding:12px 1rem;}
        .fbar-in{max-width:1280px;margin:0 auto;display:flex;align-items:flex-end;gap:12px;flex-wrap:wrap;}
        .fgrp{display:flex;flex-direction:column;gap:4px;}
        .flbl{font-size:.68rem;color:#94A3B8;font-weight:700;text-transform:uppercase;letter-spacing:.5px;}
        .fsel{border:1.5px solid var(--border);border-radius:10px;padding:8px 12px;font-size:.82rem;font-family:inherit;background:#fff;cursor:pointer;outline:none;color:#1E293B;transition:border-color .2s;}
        .fsel:focus{border-color:var(--navy);}
        .price-wrap{display:flex;align-items:center;gap:8px;}
        .price-wrap input[type=range]{accent-color:var(--navy);cursor:pointer;width:90px;}
        .price-val{font-size:.8rem;font-weight:700;color:var(--navy);min-width:54px;}
        .fbtn{background:var(--navy);color:#fff;border:none;border-radius:10px;padding:9px 18px;font-size:.82rem;font-weight:700;cursor:pointer;font-family:inherit;transition:background .2s;display:inline-flex;align-items:center;gap:6px;}
        .fbtn:hover{background:var(--navy2);}
        .cbtn{background:#fff;color:#64748B;border:1.5px solid var(--border);border-radius:10px;padding:9px 16px;font-size:.82rem;font-weight:600;cursor:pointer;font-family:inherit;transition:all .2s;display:inline-flex;align-items:center;gap:6px;}
        .cbtn:hover{border-color:var(--navy);color:var(--navy);}

        /* WRAP + RESULTS BAR */
        .wrap{max-width:1280px;margin:0 auto;padding:0 1rem;}
        .rbar{padding:14px 0 10px;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:10px;}
        .rbar-left{display:flex;align-items:center;gap:8px;flex-wrap:wrap;}
        .rcount{font-size:.83rem;font-weight:700;color:var(--navy);}
        .tag{font-size:.69rem;font-weight:700;padding:3px 10px;border-radius:999px;display:inline-block;}
        .tag-blue{background:#DBEAFE;color:#1D4ED8;}
        .tag-green{background:#DCFCE7;color:#166534;}
        .sort-row{display:flex;align-items:center;gap:8px;font-size:.8rem;color:#64748B;}
        .sort-sel{border:1.5px solid var(--border);border-radius:9px;padding:7px 12px;font-size:.8rem;font-family:inherit;background:#fff;cursor:pointer;outline:none;color:#1E293B;}

        /* GRID */
        .tgrid{display:grid;grid-template-columns:repeat(3,1fr);gap:20px;padding-bottom:16px;}

        /* TUTOR CARD */
        .tcard{background:#fff;border-radius:20px;box-shadow:0 2px 16px rgba(27,60,83,.07);overflow:hidden;display:flex;flex-direction:column;transition:transform .28s,box-shadow .28s;}
        .tcard:hover{transform:translateY(-5px);box-shadow:0 14px 36px rgba(27,60,83,.13);}
        .tcard-stripe{height:6px;background:linear-gradient(90deg,var(--navy),var(--navy2));}
        .tcard-body{padding:18px 18px 12px;flex:1;position:relative;}
        .tcard-top{display:flex;gap:13px;align-items:flex-start;margin-bottom:12px;}
        .tav-wrap{position:relative;flex-shrink:0;}
        .tav{width:62px;height:62px;border-radius:50%;object-fit:cover;border:2.5px solid var(--navy);display:block;}
        .tav-i{width:62px;height:62px;border-radius:50%;background:linear-gradient(135deg,var(--navy),var(--navy2));color:#fff;display:flex;align-items:center;justify-content:center;font-weight:800;font-size:1.2rem;font-family:'Sora',sans-serif;}
        .online-dot{position:absolute;bottom:2px;right:2px;width:11px;height:11px;background:#22C55E;border-radius:50%;border:2px solid #fff;}
        .tname{font-family:'Sora',sans-serif;font-size:.95rem;font-weight:800;color:var(--navy);line-height:1.2;margin-bottom:3px;padding-right:26px;}
        .tsubj{font-size:.69rem;font-weight:700;color:#2563EB;text-transform:uppercase;letter-spacing:.4px;margin-bottom:3px;}
        .trat{display:flex;align-items:center;gap:4px;font-size:.78rem;font-weight:700;color:var(--navy);}
        .trat i{color:var(--gold);font-size:.72rem;}
        .tmeta{display:flex;flex-direction:column;gap:5px;margin-bottom:10px;}
        .tmetarow{display:flex;align-items:center;gap:7px;font-size:.74rem;color:#64748B;}
        .tmetarow i{color:#CBD5E1;width:12px;text-align:center;font-size:.7rem;}
        .tbio{font-size:.75rem;color:#64748B;line-height:1.65;margin-bottom:10px;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;}
        .tsocial{display:flex;gap:5px;flex-wrap:wrap;margin-bottom:4px;}
        .tcard-foot{padding:12px 18px 16px;border-top:1px solid var(--border);display:flex;align-items:center;justify-content:space-between;gap:10px;}
        .tprice-val{font-weight:800;font-size:1rem;color:var(--navy);}
        .tprice-lbl{font-size:.64rem;color:#94A3B8;}
        .tonline{font-size:.64rem;font-weight:700;background:#DCFCE7;color:#166534;padding:3px 9px;border-radius:999px;display:inline-block;margin-top:3px;}
        .tbtns{display:flex;gap:7px;}
        .tbtn1{background:var(--navy);color:#fff;padding:8px 14px;border-radius:10px;font-size:.76rem;font-weight:700;transition:background .2s;display:inline-flex;align-items:center;gap:5px;white-space:nowrap;}
        .tbtn1:hover{background:var(--navy2);}
        .tbtn2{border:1.5px solid var(--border);color:var(--navy);padding:7px 13px;border-radius:10px;font-size:.76rem;font-weight:700;transition:all .2s;background:#fff;display:inline-flex;align-items:center;gap:5px;white-space:nowrap;}
        .tbtn2:hover{border-color:var(--navy);background:var(--chip);}
        .wish-btn{position:absolute;top:14px;right:14px;background:none;border:none;cursor:pointer;color:#CBD5E1;font-size:1rem;transition:color .2s,transform .2s;padding:4px;border-radius:8px;}
        .wish-btn:hover{color:#EF4444;}
        .wish-btn.active{color:#EF4444;transform:scale(1.2);}

        /* EMPTY */
        .empty{text-align:center;padding:64px 16px;grid-column:1/-1;background:#fff;border-radius:20px;box-shadow:0 2px 16px rgba(27,60,83,.07);}
        .empty-ic{width:72px;height:72px;border-radius:20px;background:var(--chip);display:flex;align-items:center;justify-content:center;margin:0 auto 14px;font-size:1.8rem;}
        .empty h3{font-family:'Sora',sans-serif;font-size:1rem;color:var(--navy);margin-bottom:6px;}
        .empty p{font-size:.82rem;color:#94A3B8;margin-bottom:16px;}
        .empty a{background:var(--navy);color:#fff;padding:9px 20px;border-radius:11px;font-size:.82rem;font-weight:700;display:inline-block;}

        /* PAGINATION */
        .pag{display:flex;flex-direction:column;align-items:center;gap:14px;padding:20px 0 56px;}
        .load-more{background:#fff;border:2px solid var(--border);color:var(--navy);font-weight:700;font-size:.85rem;padding:11px 28px;border-radius:14px;cursor:pointer;font-family:inherit;transition:all .2s;}
        .load-more:hover{border-color:var(--navy);}
        .pag-nums{display:flex;align-items:center;gap:6px;flex-wrap:wrap;justify-content:center;}
        .pag-btn{width:36px;height:36px;display:inline-flex;align-items:center;justify-content:center;border-radius:10px;background:#fff;border:2px solid var(--border);color:var(--navy);font-size:.82rem;font-weight:700;transition:all .2s;text-decoration:none;}
        .pag-btn:hover{border-color:var(--navy);}
        .pag-btn.active{background:var(--navy);color:#fff;border-color:var(--navy);}
        .pag-dot{width:36px;height:36px;display:inline-flex;align-items:center;justify-content:center;font-size:.82rem;color:#94A3B8;}
        .pag-info{font-size:.72rem;color:#94A3B8;text-align:center;}

        /* TOAST */
        .toast{position:fixed;bottom:24px;right:24px;z-index:500;background:var(--navy);color:#fff;border-radius:14px;padding:14px 18px;display:flex;align-items:center;gap:12px;min-width:260px;box-shadow:0 8px 32px rgba(27,60,83,.25);transform:translateY(80px);opacity:0;transition:all .35s cubic-bezier(.22,1,.36,1);pointer-events:none;}
        .toast.show{transform:translateY(0);opacity:1;pointer-events:all;}
        .toast-ic{width:32px;height:32px;border-radius:50%;background:rgba(255,255,255,.15);display:flex;align-items:center;justify-content:center;flex-shrink:0;}
        .toast-close{background:none;border:none;color:rgba(255,255,255,.5);cursor:pointer;font-size:1rem;margin-left:auto;padding:2px;}
        .toast-close:hover{color:#fff;}

        /* ANIMATIONS */
        .fi{opacity:0;transform:translateY(18px);transition:opacity .5s,transform .5s;}
        .fi.v{opacity:1;transform:translateY(0);}

        /* FOOTER */
        footer{background:var(--navy);margin-top:20px;}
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
        @media(max-width:1023px){
            .tgrid{grid-template-columns:repeat(2,1fr);}
            .nav-links{display:none;}
            .hbg{display:block;}
            .fg{grid-template-columns:1fr 1fr;}
        }
        @media(max-width:767px){
            .tgrid{grid-template-columns:1fr;}
            .sbar{flex-direction:column;}
            .sinp,.ssel,.sbtn{width:100%;}
            .sbtn{justify-content:center;}
            .fbar-in{flex-direction:column;align-items:stretch;}
            .fgrp,.fsel,.cbtn{width:100%;}
            .cbtn{justify-content:center;}
            .fg{grid-template-columns:1fr;}
        }
        @media(max-width:479px){
            .tbtns{flex-direction:column;}
            .tbtn1,.tbtn2{justify-content:center;}
            .hero-stats{gap:14px;}
        }
    </style>
</head>
<body>
<form id="form1" runat="server">

<!-- Loader -->
<div id="pgLoader" class="loader">
    <div class="spin"></div>
    <p>Searching Tutors…</p>
</div>

<!-- NAV -->
<nav class="nav">
    <div class="nav-in">
        <a href="StudentDashboard.aspx" class="nav-brand brand">
            <div class="nav-icon">
                <i class="fa-solid fa-graduation-cap" style="color:#fff;font-size:.8rem;"></i>
            </div>
            TutorConnect
        </a>
        <div class="nav-links">
            <a href="StudentDashboard.aspx" class="nav-dash">
                <i class="fa-solid fa-gauge-high" style="margin-right:5px;"></i>Dashboard
            </a>
            <a href="FindTutors.aspx" class="act">Find Tutors</a>
            <a href="StudentSession.aspx">My Sessions</a>
            <a href="Assignments.aspx">Assignments</a>
            <a href="Quizzes.aspx">Quizzes</a>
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
        <a href="FindTutors.aspx" class="hi"><i class="fa-solid fa-magnifying-glass"></i>Find Tutors</a>
        <a href="StudentSession.aspx"><i class="fa-solid fa-calendar-days"></i>My Sessions</a>
        <a href="Assignments.aspx"><i class="fa-solid fa-book-open"></i>Assignments</a>
        <a href="Quizzes.aspx"><i class="fa-solid fa-circle-question"></i>Quizzes</a>
        <a href="StudentProfile.aspx"><i class="fa-solid fa-user"></i>Profile</a>
        <a href="Logout.aspx"><i class="fa-solid fa-right-from-bracket"></i>Logout</a>
    </div>
</nav>

<!-- HERO -->
<div class="hero">
    <h1>Find Your Perfect Tutor</h1>
    <p>Expert tutors for JEE, NEET, CBSE and all competitive exams across India</p>
    <div class="sbar">
        <asp:TextBox ID="txtSearch" runat="server" CssClass="sinp"
            placeholder="Search by name, subject or qualification…" />
        <asp:DropDownList ID="ddlSubject" runat="server" CssClass="ssel">
            <asp:ListItem Text="All Subjects"      Value="" />
            <asp:ListItem Text="Mathematics"       Value="Mathematics" />
            <asp:ListItem Text="Physics"           Value="Physics" />
            <asp:ListItem Text="Chemistry"         Value="Chemistry" />
            <asp:ListItem Text="Biology"           Value="Biology" />
            <asp:ListItem Text="English"           Value="English" />
            <asp:ListItem Text="Computer Science"  Value="Computer Science" />
            <asp:ListItem Text="Economics"         Value="Economics" />
            <asp:ListItem Text="History"           Value="History" />
        </asp:DropDownList>
        <asp:Button ID="btnFilter" runat="server" Text="Search"
            CssClass="sbtn" OnClick="btnFilter_Click"
            OnClientClick="showLoader();" />
    </div>
    <div class="hero-stats">
        <div class="hstat">
            <i class="fa-solid fa-users"></i>
            <strong><asp:Label ID="lblTotalTutors" runat="server" /></strong> Tutors
        </div>
        <div class="hstat">
            <i class="fa-solid fa-star" style="color:var(--gold);"></i>
            <strong>4.8</strong> Avg Rating
        </div>
        <div class="hstat">
            <i class="fa-solid fa-shield-check" style="color:#22C55E;"></i>
            <strong>100%</strong> Verified
        </div>
    </div>
</div>

<!-- FILTER BAR -->
<div class="fbar">
    <div class="fbar-in">
        <div class="fgrp">
            <span class="flbl">Min Rating</span>
            <asp:DropDownList ID="ddlRating" runat="server" CssClass="fsel">
                <asp:ListItem Text="Any Rating" Value="0"   />
                <asp:ListItem Text="4.5+ Stars" Value="4.5" />
                <asp:ListItem Text="4.0+ Stars" Value="4.0" />
                <asp:ListItem Text="3.5+ Stars" Value="3.5" />
            </asp:DropDownList>
        </div>
        <div class="fgrp">
            <span class="flbl">Experience</span>
            <asp:DropDownList ID="ddlExperience" runat="server" CssClass="fsel">
                <asp:ListItem Text="Any Exp."  Value="0"  />
                <asp:ListItem Text="3+ Years"  Value="3"  />
                <asp:ListItem Text="5+ Years"  Value="5"  />
                <asp:ListItem Text="10+ Years" Value="10" />
            </asp:DropDownList>
        </div>
        <div class="fgrp">
            <span class="flbl">Max Price (₹)</span>
            <div class="price-wrap">
                <input type="range" id="priceRange" min="0" max="5000" value="5000"
                       oninput="updatePrice(this.value)" />
                <span id="priceVal" class="price-val">₹5000+</span>
                <asp:HiddenField ID="hdnMaxPrice" runat="server" Value="5000" />
            </div>
        </div>
        <div style="display:flex;gap:8px;align-items:flex-end;">
            <button type="button" class="cbtn" onclick="clearFilters()">
                <i class="fa-solid fa-xmark"></i>Clear
            </button>
            <%-- Hidden server-side clear button triggered by JS --%>
            <asp:Button ID="btnClear" runat="server" style="display:none;"
                OnClick="btnClear_Click" />
        </div>
    </div>
</div>

<!-- RESULTS -->
<div class="wrap">

    <div class="rbar">
        <div class="rbar-left">
            <span class="rcount">
                <i class="fa-solid fa-users" style="color:var(--accent);margin-right:5px;"></i>
                <asp:Label ID="lblCount" runat="server" Text="0" /> tutors found
            </span>
            <asp:Panel ID="pnlSubjectTag" runat="server" Visible="false" CssClass="tag tag-blue">
                <asp:Label ID="lblSubjectTag" runat="server" />
            </asp:Panel>
            <span class="tag tag-green">
                <i class="fa-solid fa-circle" style="font-size:.45rem;margin-right:4px;"></i>
                Available Now
            </span>
        </div>
        <div class="sort-row">
            <i class="fa-solid fa-arrow-up-wide-short" style="color:var(--accent);"></i>
            Sort:
            <asp:DropDownList ID="ddlSort" runat="server" CssClass="sort-sel"
                AutoPostBack="true" OnSelectedIndexChanged="ddlSort_Changed">
                <asp:ListItem Text="Top Rated"         Value="rating"     />
                <asp:ListItem Text="Price: Low → High" Value="price_asc"  />
                <asp:ListItem Text="Price: High → Low" Value="price_desc" />
                <asp:ListItem Text="Most Experienced"  Value="exp"        />
            </asp:DropDownList>
        </div>
    </div>

    <!-- Cards Grid -->
    <div class="tgrid">
        <asp:Repeater ID="rptTutors" runat="server">
            <ItemTemplate>
                <div class="tcard fi">
                    <div class="tcard-stripe"></div>
                    <div class="tcard-body">

                        <button type="button" class="wish-btn" onclick="toggleWish(this)"
                            title="Save to wishlist">
                            <i class="fa-regular fa-heart"></i>
                        </button>

                        <div class="tcard-top">
                            <div class="tav-wrap">
                                <img src='<%# Eval("ProfileImageSrc") %>'
                                     alt='<%# Eval("FullName") %>'
                                     class="tav"
                                     onerror="this.style.display='none';this.nextElementSibling.style.display='flex';" />
                                <div class="tav-i" style="display:none;">
                                    <%# GetInitials(Eval("FullName")) %>
                                </div>
                                <div class="online-dot"></div>
                            </div>
                            <div style="flex:1;min-width:0;">
                                <div class="tname"><%# Eval("FullName") %></div>
                                <div class="tsubj">
                                    <%# Eval("Subject1") %><%# !string.IsNullOrEmpty(Eval("Subject2") != null ? Eval("Subject2").ToString() : "") ? " · " + Eval("Subject2") : "" %>
                                </div>
                                <div class="trat">
                                    <i class="fa-solid fa-star"></i>
                                    <%# string.Format("{0:F1}", Eval("Rating")) %>
                                </div>
                            </div>
                        </div>

                        <div class="tmeta">
                            <div class="tmetarow">
                                <i class="fa-solid fa-graduation-cap"></i>
                                <%# Eval("Qualification") %>
                            </div>
                            <div class="tmetarow">
                                <i class="fa-solid fa-briefcase"></i>
                                <%# Eval("ExperienceYears") %> Years Experience
                            </div>
                        </div>

                        <p class="tbio"><%# Eval("AboutMe") %></p>

                        <div class="tsocial">
                            <%# BuildSocialBadges(
                                Eval("Facebook"), Eval("Instagram"),
                                Eval("Twitter"),  Eval("YouTube"), null) %>
                        </div>

                    </div>
                    <div class="tcard-foot">
                        <div>
                            <div>
                                <span class="tprice-val">&#8377;<%# Eval("PricePerHour") %></span>
                                <span class="tprice-lbl">/hr</span>
                            </div>
                            <span class="tonline">Online Live</span>
                        </div>
                        <div class="tbtns">
                            <a href='<%# "ViewTutor.aspx?TutorID=" + Eval("TutorId") %>'
                               class="tbtn1">
                                <i class="fa-regular fa-eye"></i>View
                            </a>
                            <a href='<%# "StudentBooking.aspx?TutorID=" + Eval("TutorId") %>'
                               class="tbtn2">
                                <i class="fa-regular fa-calendar-plus"></i>Book
                            </a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty fi v">
            <div class="empty-ic">
                <i class="fa-solid fa-user-slash" style="color:var(--navy);"></i>
            </div>
            <h3>No Tutors Found</h3>
            <p>Try adjusting your filters or search keyword.</p>
            <a href="FindTutors.aspx">Clear Search</a>
        </asp:Panel>
    </div>

    <!-- Pagination -->
    <div class="pag">
        <asp:Panel ID="pnlLoadMore" runat="server">
            <asp:Button ID="btnLoadMore" runat="server"
                Text="Load More Tutors ↓"
                CssClass="load-more"
                OnClick="btnLoadMore_Click"
                OnClientClick="showLoader();" />
        </asp:Panel>
        <div class="pag-nums">
            <asp:Repeater ID="rptPages" runat="server">
                <ItemTemplate>
                    <asp:LinkButton ID="lbtnPage" runat="server"
                        Text='<%# Eval("Label") %>'
                        CommandArgument='<%# Eval("Page") %>'
                        OnCommand="lbtnPage_Command"
                        Enabled='<%# !(bool)Eval("IsDots") %>'
                        CssClass='<%# (bool)Eval("IsActive")
                            ? "pag-btn active"
                            : (bool)Eval("IsDots") ? "pag-dot" : "pag-btn" %>' />
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <p class="pag-info">
            Page <asp:Label ID="lblCurrentPage" runat="server" Text="1" />
            of <asp:Label ID="lblTotalPages" runat="server" Text="1" />
            &nbsp;·&nbsp;
            Showing <asp:Label ID="lblPageCount" runat="server" Text="0" />
            of <asp:Label ID="lblTotalCount" runat="server" Text="0" /> results
        </p>
    </div>

</div>

<!-- FOOTER -->
<footer>
    <div class="fg">
        <div>
            <div class="fb">
                <div class="fbi"><i class="fa-solid fa-graduation-cap" style="color:#fff;font-size:.72rem;"></i></div>
                TutorConnect
            </div>
            <p class="fd">India's most trusted tutoring platform for JEE, NEET, CBSE and all major competitive exams.</p>
        </div>
        <div>
            <div class="fct">For Students</div>
            <ul class="fl">
                <li><a href="FindTutors.aspx">Find a Tutor</a></li>
                <li><a href="StudentSession.aspx">My Sessions</a></li>
                <li><a href="Assignments.aspx">Assignments</a></li>
                <li><a href="Quizzes.aspx">Quizzes</a></li>
            </ul>
        </div>
        <div>
            <div class="fct">Account</div>
            <ul class="fl">
                <li><a href="StudentDashboard.aspx">Dashboard</a></li>
                <li><a href="StudentProfile.aspx">My Profile</a></li>
                <li><a href="Logout.aspx">Logout</a></li>
            </ul>
        </div>
        <div>
            <div class="fct">Support</div>
            <ul class="fl">
                <li><a href="Contact.aspx">Contact Us</a></li>
                <li><a href="About.aspx">About</a></li>
            </ul>
        </div>
    </div>
    <div class="fbot">
        <div class="fbi2">
            <p class="fc">&copy; 2024 TutorConnect India. All rights reserved.</p>
        </div>
    </div>
</footer>

<!-- Toast -->
<div id="wishToast" class="toast">
    <div class="toast-ic">
        <i class="fa-solid fa-check" style="color:#22C55E;font-size:.8rem;"></i>
    </div>
    <div>
        <p id="toastTitle" style="font-size:.83rem;font-weight:700;margin-bottom:2px;">
            Added to Wishlist!
        </p>
        <p id="toastSub" style="font-size:.72rem;opacity:.65;">
            Saved tutor to your profile.
        </p>
    </div>
    <button class="toast-close" onclick="closeToast()">
        <i class="fa-solid fa-xmark"></i>
    </button>
</div>

</form>
<script>
    function showLoader() {
        document.getElementById('pgLoader').classList.add('show');
    }
    window.addEventListener('load', function () {
        document.getElementById('pgLoader').classList.remove('show');
    });

    function updatePrice(val) {
        var n = parseInt(val);
        document.getElementById('priceVal').textContent = n >= 5000 ? '₹5000+' : '₹' + n;
        document.getElementById('<%= hdnMaxPrice.ClientID %>').value =
            n >= 5000 ? '5000' : String(n);
    }

    function clearFilters() {
        document.getElementById('<%= btnClear.ClientID %>').click();
    }

    var toastTimer;
    function toggleWish(btn) {
        btn.classList.toggle('active');
        var icon = btn.querySelector('i');
        if (btn.classList.contains('active')) {
            icon.className = 'fa-solid fa-heart';
            showToast('Added to Wishlist!', 'Tutor saved to your profile.');
        } else {
            icon.className = 'fa-regular fa-heart';
            showToast('Removed from Wishlist', 'Tutor removed from saved list.');
        }
    }
    function showToast(title, sub) {
        document.getElementById('toastTitle').textContent = title;
        document.getElementById('toastSub').textContent   = sub;
        var t = document.getElementById('wishToast');
        t.classList.add('show');
        clearTimeout(toastTimer);
        toastTimer = setTimeout(function () { t.classList.remove('show'); }, 3500);
    }
    function closeToast() {
        document.getElementById('wishToast').classList.remove('show');
    }

    var sortEl = document.getElementById('<%= ddlSort.ClientID %>');
    if (sortEl) sortEl.addEventListener('change', function () { showLoader(); });

    (function () {
        var io = new IntersectionObserver(function (entries) {
            entries.forEach(function (e) {
                if (e.isIntersecting) e.target.classList.add('v');
            });
        }, { threshold: 0.06 });
        document.querySelectorAll('.fi').forEach(function (el) { io.observe(el); });
    })();
</script>
</body>
</html>