<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewTutor.aspx.cs" Inherits="TutorConnect.ViewTutor" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width,initial-scale=1.0"/>
    <title><asp:Literal ID="litPageTitle" runat="server" /> | TutorConnect</title>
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

        /* LAYOUT */
        .wrap{max-width:1100px;margin:0 auto;padding:0 1rem;}
        .bc{padding:12px 0 2px;display:flex;align-items:center;gap:6px;font-size:.75rem;color:#64748B;flex-wrap:wrap;}
        .bc a{color:#64748B;} .bc a:hover{color:var(--navy);} .bc .cur{color:var(--navy);font-weight:700;}
        .pg{padding:16px 0 56px;display:grid;grid-template-columns:1fr 300px;gap:22px;align-items:start;}
        .main{display:flex;flex-direction:column;gap:18px;min-width:0;}

        /* CARD */
        .card{background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);overflow:hidden;}
        .card-p{padding:22px;}
        .card-stripe{height:6px;background:linear-gradient(90deg,var(--navy),var(--navy2));}
        .st{display:flex;align-items:center;gap:10px;font-weight:700;font-size:.95rem;color:var(--navy);margin-bottom:16px;}
        .st::after{content:'';flex:1;height:1.5px;background:var(--border);}

        /* HERO */
        .hero-body{display:flex;gap:20px;align-items:flex-start;}
        .av-wrap{position:relative;flex-shrink:0;}
        .tav{width:110px;height:110px;border-radius:18px;object-fit:cover;border:3px solid var(--navy);display:block;}
        .tav-i{width:110px;height:110px;border-radius:18px;background:linear-gradient(135deg,var(--navy),var(--navy2));color:#fff;display:flex;align-items:center;justify-content:center;font-weight:800;font-size:2rem;font-family:'Sora',sans-serif;}
        .online-dot{position:absolute;bottom:4px;right:4px;width:14px;height:14px;background:#22C55E;border-radius:50%;border:2.5px solid #fff;}
        .hero-info{flex:1;min-width:0;}
        .hero-name{font-size:clamp(1.3rem,2.5vw,1.8rem);color:var(--navy);font-weight:800;line-height:1.2;margin-bottom:4px;}
        .hero-qual{font-size:.83rem;color:#64748B;margin-bottom:8px;}
        .vbadge{background:#DBEAFE;color:#1D4ED8;font-size:.68rem;padding:3px 10px;border-radius:999px;font-weight:700;display:inline-flex;align-items:center;gap:4px;}
        .subj-row{display:flex;flex-wrap:wrap;gap:6px;margin:10px 0;}
        .chip{background:var(--chip);color:var(--navy);border:1px solid #C7DFF0;font-size:.72rem;padding:4px 12px;border-radius:999px;font-weight:600;}
        .stats{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-top:14px;}
        .sbox{background:#F0F7FF;border-radius:12px;padding:12px 8px;text-align:center;}
        .sv{font-size:1.1rem;font-weight:800;color:var(--navy);display:flex;align-items:center;justify-content:center;gap:4px;}
        .sl{font-size:.63rem;color:#64748B;margin-top:3px;}

        /* ABOUT */
        .about-text{font-size:.84rem;color:#475569;line-height:1.75;}
        .info-grid{display:grid;grid-template-columns:1fr 1fr;gap:14px;margin-top:16px;}
        .info-item{display:flex;flex-direction:column;gap:4px;}
        .info-label{font-size:.72rem;font-weight:700;color:#94A3B8;text-transform:uppercase;letter-spacing:.4px;display:flex;align-items:center;gap:5px;}
        .info-label i{color:var(--accent);}
        .info-val{font-size:.83rem;color:#1E293B;font-weight:600;}

        /* SOCIAL */
        .soc-row{display:flex;gap:8px;flex-wrap:wrap;}
        .soc{width:38px;height:38px;border-radius:11px;display:flex;align-items:center;justify-content:center;color:#fff;font-size:.88rem;transition:opacity .2s;flex-shrink:0;}
        .soc:hover{opacity:.8;}

        /* VIDEO */
        .vid-wrap{aspect-ratio:16/9;background:#0F172A;border-radius:13px;overflow:hidden;}
        .vid-wrap video{width:100%;height:100%;object-fit:contain;display:block;}
        .vid-empty{aspect-ratio:16/9;background:#F8FAFC;border-radius:13px;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:8px;color:#94A3B8;border:2px dashed var(--border);}
        .vid-empty i{font-size:2rem;}
        .vid-empty p{font-size:.8rem;}

        /* SIMILAR */
        .sim-row{display:flex;align-items:center;gap:10px;padding:10px 0;border-bottom:1px solid #F1F5F9;transition:background .2s;border-radius:8px;}
        .sim-row:last-child{border-bottom:none;}
        .sim-row:hover{background:#F8FAFC;}
        .sim-av{width:42px;height:42px;border-radius:11px;object-fit:cover;border:2px solid var(--navy);flex-shrink:0;display:block;}
        .sim-av-i{width:42px;height:42px;border-radius:11px;background:linear-gradient(135deg,var(--navy),var(--navy2));color:#fff;display:flex;align-items:center;justify-content:center;font-weight:800;font-size:.82rem;flex-shrink:0;}
        .sim-info{flex:1;min-width:0;}
        .sim-name{font-weight:700;font-size:.83rem;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;color:var(--navy);}
        .sim-sub{font-size:.7rem;color:#94A3B8;margin-top:1px;}
        .sim-rat{font-size:.7rem;color:var(--gold);font-weight:700;}
        .sim-btn{font-size:.72rem;font-weight:700;color:var(--navy);background:var(--chip);padding:5px 11px;border-radius:8px;white-space:nowrap;flex-shrink:0;border:1px solid #C7DFF0;transition:background .2s;}
        .sim-btn:hover{background:#D4EAF7;}

        /* CTA */
        .cta-card{background:linear-gradient(135deg,var(--navy),#0F2A3E);border-radius:18px;padding:20px;}
        .cta-title{font-family:'Sora',sans-serif;font-weight:800;font-size:1rem;color:#fff;margin-bottom:5px;display:flex;align-items:center;gap:7px;}
        .cta-sub{font-size:.77rem;color:rgba(255,255,255,.7);margin-bottom:14px;line-height:1.6;}
        .cta-btn{display:block;text-align:center;background:#fff;color:var(--navy);font-weight:700;font-size:.85rem;padding:11px;border-radius:12px;transition:background .2s;}
        .cta-btn:hover{background:#F1F5F9;}
        .cta-note{text-align:center;font-size:.67rem;color:rgba(255,255,255,.4);margin-top:9px;}

        /* BOOK CARD */
        .book-card{background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);padding:20px;position:sticky;top:82px;}
        .price-big{font-family:'Sora',sans-serif;font-size:1.9rem;font-weight:800;color:var(--navy);}
        .price-lbl{font-size:.75rem;color:#64748B;margin-top:2px;}
        .btn1{display:block;text-align:center;background:var(--navy);color:#fff;padding:12px;border-radius:13px;font-weight:700;font-size:.9rem;transition:background .2s,transform .15s;margin-top:14px;}
        .btn1:hover{background:var(--navy2);transform:translateY(-1px);}
        .btn2{display:block;text-align:center;border:2px solid var(--navy);color:var(--navy);padding:10px;border-radius:13px;font-weight:700;font-size:.9rem;transition:all .2s;margin-top:8px;background:#fff;}
        .btn2:hover{background:var(--navy);color:#fff;}
        .trust-row{display:flex;align-items:center;gap:8px;font-size:.74rem;color:#475569;padding:7px 0;border-bottom:1px solid #F1F5F9;}
        .trust-row:last-child{border-bottom:none;}
        .trust-ic{width:26px;height:26px;border-radius:8px;display:flex;align-items:center;justify-content:center;font-size:.7rem;flex-shrink:0;}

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
        @media(max-width:1023px){
            .pg{grid-template-columns:1fr;}
            .book-card{position:static;}
            .nav-links{display:none;}
            .hbg{display:block;}
            .fg{grid-template-columns:1fr 1fr;}
        }
        @media(max-width:767px){
            .hero-body{flex-wrap:wrap;justify-content:center;text-align:center;}
            .hero-info{width:100%;}
            .subj-row{justify-content:center;}
            .info-grid{grid-template-columns:1fr;}
            .fg{grid-template-columns:1fr;}
        }
        @media(max-width:479px){
            .tav,.tav-i{width:88px;height:88px;font-size:1.6rem;}
            .stats{grid-template-columns:1fr 1fr;}
        }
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
            <a href="FindTutors.aspx" class="act">Find Tutors</a>
            <a href="StudentSession.aspx">My Sessions</a>
            <a href="Assignments.aspx">Assignments</a>
            <a href="Quizzes.aspx">Quizzes</a>
            <a href="StudentProfile.aspx">Profile</a>
        </div>
        <div class="nav-r">
            <a href="Logout.aspx" class="nav-out">Logout</a>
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

<!-- BREADCRUMB -->
<div class="wrap">
    <nav class="bc">
        <a href="StudentDashboard.aspx">Home</a>
        <i class="fa-solid fa-chevron-right" style="font-size:.55rem;"></i>
        <a href="FindTutors.aspx">Find Tutors</a>
        <i class="fa-solid fa-chevron-right" style="font-size:.55rem;"></i>
        <span class="cur"><asp:Label ID="lblBreadcrumb" runat="server" /></span>
    </nav>
</div>

<div class="wrap">
<div class="pg">

  <!-- LEFT -->
  <div class="main">

    <!-- HERO -->
    <div class="card fi">
        <div class="card-stripe"></div>
        <div class="card-p">
            <div class="hero-body">
                <div class="av-wrap">
                    <asp:Literal ID="litAvatar" runat="server" />
                    <div class="online-dot"></div>
                </div>
                <div class="hero-info">
                    <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;margin-bottom:4px;">
                        <h1 class="hero-name"><asp:Label ID="lblFullName" runat="server" /></h1>
                        <span class="vbadge"><i class="fa-solid fa-shield-check"></i>Verified</span>
                    </div>
                    <div class="hero-qual">
                        <asp:Label ID="lblQualification" runat="server" />
                        &nbsp;&middot;&nbsp;
                        <asp:Label ID="lblExperience" runat="server" />
                    </div>
                    <div class="subj-row">
                        <asp:Literal ID="litSubjectChips" runat="server" />
                    </div>
                    <div class="stats">
                        <div class="sbox">
                            <div class="sv">
                                <asp:Label ID="lblRating" runat="server" />
                                <i class="fa-solid fa-star" style="color:var(--gold);font-size:.75rem;"></i>
                            </div>
                            <div class="sl">Rating</div>
                        </div>
                        <div class="sbox">
                            <div class="sv"><asp:Label ID="lblSessions" runat="server" /></div>
                            <div class="sl">Sessions</div>
                        </div>
                        <div class="sbox">
                            <div class="sv">&#8377;<asp:Label ID="lblPrice" runat="server" /></div>
                            <div class="sl">Per Hour</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ABOUT -->
    <div class="card card-p fi">
        <div class="st">About <asp:Label ID="lblFirstName" runat="server" /></div>
        <p class="about-text"><asp:Label ID="lblAboutMe" runat="server" /></p>
        <div class="info-grid">
            <div class="info-item">
                <div class="info-label"><i class="fa-solid fa-graduation-cap"></i>Qualification</div>
                <div class="info-val"><asp:Label ID="lblQualDetail" runat="server" /></div>
            </div>
            <div class="info-item">
                <div class="info-label"><i class="fa-solid fa-briefcase"></i>Experience</div>
                <div class="info-val"><asp:Label ID="lblExpDetail" runat="server" /></div>
            </div>
            <div class="info-item">
                <div class="info-label"><i class="fa-solid fa-book"></i>Subject 1</div>
                <div class="info-val"><asp:Label ID="lblSubject1" runat="server" /></div>
            </div>
            <div class="info-item">
                <div class="info-label"><i class="fa-solid fa-book-open"></i>Subject 2</div>
                <div class="info-val"><asp:Label ID="lblSubject2" runat="server" /></div>
            </div>
        </div>
    </div>

    <!-- SOCIAL -->
    <asp:Panel ID="pnlSocial" runat="server" Visible="false" CssClass="card card-p fi">
        <div class="st">Connect</div>
        <div class="soc-row">
            <asp:Literal ID="litSocial" runat="server" />
        </div>
    </asp:Panel>

    <!-- VIDEO -->
    <div class="card card-p fi">
        <div class="st">Introduction Video</div>
        <asp:Panel ID="pnlVideo" runat="server" Visible="false">
            <div class="vid-wrap">
                <asp:Literal ID="litVideo" runat="server" />
            </div>
        </asp:Panel>
        <asp:Panel ID="pnlNoVideo" runat="server">
            <div class="vid-empty">
                <i class="fa-solid fa-video-slash"></i>
                <p>No intro video uploaded yet</p>
            </div>
        </asp:Panel>
    </div>

    <!-- SIMILAR -->
    <div class="card card-p fi">
        <div class="st">Similar Tutors</div>
        <asp:Repeater ID="rptSimilar" runat="server"
            OnItemDataBound="rptSimilar_ItemDataBound">
            <ItemTemplate>
                <div class="sim-row">
                    <asp:Literal ID="litSimAvatar" runat="server" />
                    <div class="sim-info">
                        <div class="sim-name"><%# Eval("FullName") %></div>
                        <div class="sim-sub"><%# Eval("Subject1") %></div>
                        <div class="sim-rat">&#9733; <%# Eval("Rating") == DBNull.Value ? "New" : string.Format("{0:F1}", Eval("Rating")) %></div>
                    </div>
                    <a href='<%# "ViewTutor.aspx?TutorID=" + Eval("TutorId") %>'
                       class="sim-btn">View</a>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <asp:Panel ID="pnlNoSimilar" runat="server" Visible="false">
            <p style="font-size:.8rem;color:#94A3B8;text-align:center;padding:12px 0;">
                No similar tutors found.
            </p>
        </asp:Panel>
    </div>

  </div>
  <!-- END LEFT -->

  <!-- RIGHT -->
  <div>

    <!-- BOOK CARD -->
    <div class="book-card fi">
        <div style="text-align:center;padding-bottom:14px;border-bottom:1px solid var(--border);margin-bottom:14px;">
            <div class="price-big">&#8377;<asp:Label ID="lblPriceCard" runat="server" /></div>
            <div class="price-lbl">per hour &nbsp;·&nbsp; Online Live</div>
        </div>
        <asp:HyperLink ID="lnkBook" runat="server" CssClass="btn1">
            <i class="fa-solid fa-calendar-check" style="margin-right:6px;"></i>Book a Session
        </asp:HyperLink>
        <asp:HyperLink ID="lnkMsg" runat="server" CssClass="btn2">
            <i class="fa-regular fa-comment-dots" style="margin-right:6px;"></i>Session Booked
        </asp:HyperLink>
        <div style="margin-top:16px;display:flex;flex-direction:column;gap:2px;">
            <div class="trust-row">
                <div class="trust-ic" style="background:#DCFCE7;">
                    <i class="fa-solid fa-shield-check" style="color:#16A34A;"></i>
                </div>Background verified tutor
            </div>
            <div class="trust-row">
                <div class="trust-ic" style="background:#DBEAFE;">
                    <i class="fa-solid fa-rotate-left" style="color:#2563EB;"></i>
                </div>100% money-back guarantee
            </div>
            <div class="trust-row">
                <div class="trust-ic" style="background:#FEF3C7;">
                    <i class="fa-solid fa-star" style="color:#D97706;"></i>
                </div>
                &#8377;<asp:Label ID="lblTrustPrice" runat="server" />/hr &nbsp;·&nbsp;
                <asp:Label ID="lblTrustRating" runat="server" /> &#9733;
            </div>
            <div class="trust-row">
                <div class="trust-ic" style="background:#F3E8FF;">
                    <i class="fa-solid fa-headset" style="color:#7C3AED;"></i>
                </div>24×7 support available
            </div>
        </div>
    </div>

    <!-- CTA -->
    <div class="cta-card fi" style="margin-top:16px;">
        <div class="cta-title">
            <i class="fa-solid fa-rocket" style="color:var(--accent);"></i>Ready to Learn?
        </div>
        <p class="cta-sub">
            Book your first session with
            <strong style="color:#fff;"><asp:Label ID="lblCTAName" runat="server" /></strong>
            and get one step closer to your goal.
        </p>
        <asp:HyperLink ID="lnkCTABook" runat="server" CssClass="cta-btn">
            <i class="fa-solid fa-calendar-check" style="color:var(--accent);margin-right:5px;"></i>
            Book A Session
        </asp:HyperLink>
        <p class="cta-note">
            <i class="fa-solid fa-shield-check" style="margin-right:3px;"></i>
            100% Money-Back Guarantee
        </p>
    </div>

  </div>
  <!-- END RIGHT -->

</div>
</div>

<!-- FOOTER -->
<footer>
    <div class="fg">
        <div>
            <div class="fb"><div class="fbi"><i class="fa-solid fa-graduation-cap" style="color:#fff;font-size:.72rem;"></i></div>TutorConnect</div>
            <p class="fd">India's most trusted tutoring platform for JEE, NEET, CBSE and all major competitive exams.</p>
        </div>
        <div><div class="fct">For Students</div><ul class="fl"><li><a href="FindTutors.aspx">Find a Tutor</a></li><li><a href="StudentSession.aspx">My Sessions</a></li><li><a href="Assignments.aspx">Assignments</a></li><li><a href="Quizzes.aspx">Quizzes</a></li></ul></div>
        <div><div class="fct">Account</div><ul class="fl"><li><a href="StudentDashboard.aspx">Dashboard</a></li><li><a href="StudentProfile.aspx">My Profile</a></li><li><a href="Logout.aspx">Logout</a></li></ul></div>
        <div><div class="fct">Support</div><ul class="fl"><li><a href="Contact.aspx">Contact Us</a></li><li><a href="About.aspx">About</a></li></ul></div>
    </div>
    <div class="fbot"><div class="fbi2">
        <p class="fc">&copy; 2024 TutorConnect India. All rights reserved.</p>
    </div></div>
</footer>

</form>
<script>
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