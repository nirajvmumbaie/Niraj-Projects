<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentProfile.aspx.cs" Inherits="TutorConnect.StudentProfile" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width,initial-scale=1.0"/>
    <title>My Profile | TutorConnect</title>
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
        .nav-links a:hover{color:#fff;}
        .nav-links a.act{color:#fff;}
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
        .wrap{max-width:780px;margin:0 auto;padding:0 1rem;}
        .bc{padding:12px 0 2px;display:flex;align-items:center;gap:6px;font-size:.75rem;color:#64748B;flex-wrap:wrap;}
        .bc a{color:#64748B;} .bc a:hover{color:var(--navy);} .bc .cur{color:var(--navy);font-weight:700;}
        .pg{padding:16px 0 56px;display:flex;flex-direction:column;gap:18px;}

        /* CARD */
        .card{background:#fff;border-radius:18px;box-shadow:0 2px 16px rgba(27,60,83,.07);padding:24px;}
        .st{display:flex;align-items:center;gap:10px;font-weight:700;font-size:.95rem;color:var(--navy);margin-bottom:18px;}
        .st::after{content:'';flex:1;height:1.5px;background:var(--border);}

        /* PROFILE HEADER */
        .phead{display:flex;align-items:center;gap:20px;flex-wrap:wrap;}
        .pav{width:84px;height:84px;border-radius:18px;object-fit:cover;border:3px solid var(--navy);flex-shrink:0;}
        .pav-i{width:84px;height:84px;border-radius:18px;background:linear-gradient(135deg,var(--navy),var(--navy2));color:#fff;display:flex;align-items:center;justify-content:center;font-weight:800;font-size:1.9rem;flex-shrink:0;font-family:'Sora',sans-serif;border:3px solid var(--navy);}
        .pname{font-family:'Sora',sans-serif;font-size:1.25rem;font-weight:800;color:var(--navy);line-height:1.2;}
        .pemail{font-size:.8rem;color:#64748B;margin-top:4px;display:flex;align-items:center;gap:5px;}
        .pmember{font-size:.72rem;color:#94A3B8;margin-top:4px;display:flex;align-items:center;gap:5px;}

        /* INFO ROWS */
        .info-row{display:flex;align-items:center;gap:12px;font-size:.83rem;padding:11px 0;border-bottom:1px solid #F1F5F9;}
        .info-row:last-child{border-bottom:none;}
        .info-icon{width:32px;height:32px;border-radius:9px;display:flex;align-items:center;justify-content:center;font-size:.78rem;flex-shrink:0;}
        .info-label{font-weight:700;color:#94A3B8;font-size:.74rem;width:100px;flex-shrink:0;}
        .info-val{color:#1E293B;font-weight:600;}

        /* FORM */
        .fl{display:flex;flex-direction:column;gap:16px;}
        .two{display:grid;grid-template-columns:1fr 1fr;gap:16px;}
        .fgrp{display:flex;flex-direction:column;}
        .flabel{font-size:.8rem;font-weight:700;color:var(--navy);margin-bottom:6px;display:flex;align-items:center;gap:5px;}
        .finp{width:100%;border:1.5px solid var(--border);border-radius:11px;padding:10px 14px;font-size:.875rem;font-family:inherit;outline:none;color:#1E293B;transition:border-color .2s,box-shadow .2s;}
        .finp:focus{border-color:var(--navy);box-shadow:0 0 0 3px rgba(27,60,83,.08);}
        .finp[readonly]{background:#F8FAFC;color:#94A3B8;cursor:not-allowed;}
        .fsel{width:100%;border:1.5px solid var(--border);border-radius:11px;padding:10px 14px;font-size:.875rem;font-family:inherit;outline:none;background:#fff;cursor:pointer;color:#1E293B;transition:border-color .2s;}
        .fsel:focus{border-color:var(--navy);}
        .fhint{font-size:.7rem;color:#94A3B8;margin-top:4px;}

        /* BUTTON */
        .btn1{background:var(--navy);color:#fff;padding:11px 28px;border-radius:12px;font-weight:700;font-size:.9rem;border:none;cursor:pointer;font-family:inherit;transition:background .2s,transform .15s;display:inline-flex;align-items:center;gap:8px;}
        .btn1:hover{background:var(--navy2);transform:translateY(-1px);}

        /* MESSAGE */
        .msg{padding:11px 15px;border-radius:11px;font-size:.83rem;font-weight:600;display:flex;align-items:center;gap:6px;margin-bottom:4px;}
        .msg-ok{background:#DCFCE7;color:#166534;border:1px solid #BBF7D0;}
        .msg-err{background:#FEE2E2;color:#DC2626;border:1px solid #FECACA;}

        /* DANGER ZONE */
        .dzone{border:1.5px solid #FECACA;border-radius:14px;padding:18px 22px;display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap;}
        .dzone-t{font-weight:700;font-size:.88rem;color:#DC2626;margin-bottom:3px;}
        .dzone-s{font-size:.76rem;color:#94A3B8;}
        .btn-danger{background:#FEE2E2;color:#DC2626;border:1.5px solid #FECACA;padding:9px 18px;border-radius:11px;font-weight:700;font-size:.82rem;cursor:pointer;font-family:inherit;transition:all .2s;}
        .btn-danger:hover{background:#DC2626;color:#fff;}

        /* ANIMATIONS */
        .fi{opacity:0;transform:translateY(16px);transition:opacity .5s,transform .5s;}
        .fi.v{opacity:1;transform:translateY(0);}

        /* FOOTER */
        footer{background:var(--navy);margin-top:40px;}
        .fg{max-width:1280px;margin:0 auto;padding:32px 1rem 24px;display:grid;grid-template-columns:1.3fr 1fr 1fr 1fr;gap:28px;}
        .fb{font-weight:800;color:#fff;display:flex;align-items:center;gap:8px;margin-bottom:8px;font-family:'Sora',sans-serif;font-size:1rem;}
        .fbi{
            width:26px;height:26px;border-radius:7px;
            background:linear-gradient(135deg,#4A90D9 0%,#234C6A 100%);
            display:flex;align-items:center;justify-content:center;flex-shrink:0;
        }
        .fbi svg{width:14px;height:14px;display:block;}
        .fd{color:rgba(255,255,255,.6);font-size:.78rem;line-height:1.6;}
        .fct{color:#fff;font-weight:700;font-size:.88rem;margin-bottom:10px;}
        .fl2{list-style:none;display:flex;flex-direction:column;gap:7px;}
        .fl2 a{color:rgba(255,255,255,.6);font-size:.78rem;transition:color .2s;}
        .fl2 a:hover{color:#fff;}
        .fbot{border-top:1px solid rgba(255,255,255,.1);}
        .fbi2{max-width:1280px;margin:0 auto;padding:12px 1rem;display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:7px;}
        .fc{color:rgba(255,255,255,.4);font-size:.72rem;}

        /* RESPONSIVE */
        @media(max-width:767px){
            .two{grid-template-columns:1fr;}
            .nav-links{display:none;}
            .hbg{display:block;}
            .fg{grid-template-columns:1fr 1fr;}
        }
        @media(max-width:499px){
            .phead{justify-content:center;text-align:center;}
            .pav,.pav-i{width:72px;height:72px;font-size:1.5rem;}
            .fg{grid-template-columns:1fr;}
        }
    </style>
</head>
<body>
<form runat="server">

<!-- NAV -->
<nav class="nav">
    <div class="nav-in">
        <a href="StudentDashboard.aspx" class="nav-brand brand">
            <div class="nav-icon">
                <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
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
            <a href="MyRequest.aspx">My Sessions</a>
            <a href="Assignments.aspx">Assignments</a>
            <a href="Quizzes.aspx">Quizzes</a>
            <a href="MyReviews.aspx">Reviews</a>
            <a href="StudentProfile.aspx" class="act">Profile</a>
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
        <a href="MyRequest.aspx"><i class="fa-solid fa-calendar-days"></i>My Sessions</a>
        <a href="Assignments.aspx"><i class="fa-solid fa-clipboard-list"></i>Assignments</a>
        <a href="Quizzes.aspx"><i class="fa-solid fa-circle-question"></i>Quizzes</a>
        <a href="MyReviews.aspx"><i class="fa-solid fa-star"></i>Reviews</a>
        <a href="StudentProfile.aspx" class="hi"><i class="fa-solid fa-user"></i>Profile</a>
        <a href="StudentLogout.aspx"><i class="fa-solid fa-right-from-bracket"></i>Logout</a>
    </div>
</nav>

<!-- BREADCRUMB -->
<div class="wrap">
    <nav class="bc">
        <a href="StudentDashboard.aspx">Home</a>
        <i class="fa-solid fa-chevron-right" style="font-size:.55rem;"></i>
        <a href="StudentDashboard.aspx">Dashboard</a>
        <i class="fa-solid fa-chevron-right" style="font-size:.55rem;"></i>
        <span class="cur">My Profile</span>
    </nav>
</div>

<div class="wrap">
<div class="pg">

    <!-- Profile Header Card -->
    <div class="card fi">
        <div class="phead">
            <asp:Literal ID="litAvatar" runat="server" />
            <div>
                <div class="pname"><asp:Label ID="lblName" runat="server" /></div>
                <div class="pemail">
                    <i class="fa-solid fa-envelope" style="color:var(--accent);font-size:.73rem;"></i>
                    <asp:Label ID="lblEmail" runat="server" />
                </div>
                <div class="pmember">
                    <i class="fa-solid fa-calendar-check" style="color:#CBD5E1;font-size:.68rem;"></i>
                    Member since <asp:Label ID="lblMember" runat="server" />
                </div>
            </div>
        </div>
    </div>

    <!-- Profile Details Card -->
    <div class="card fi">
        <div class="st">Profile Details</div>
        <div class="info-row">
            <div class="info-icon" style="background:#EFF6FF;">
                <i class="fa-solid fa-user" style="color:#2563EB;"></i>
            </div>
            <span class="info-label">Full Name</span>
            <span class="info-val"><asp:Label ID="lblInfoName" runat="server" /></span>
        </div>
        <div class="info-row">
            <div class="info-icon" style="background:#FFF7ED;">
                <i class="fa-solid fa-phone" style="color:var(--accent);"></i>
            </div>
            <span class="info-label">Phone</span>
            <span class="info-val"><asp:Label ID="lblInfoPhone" runat="server" /></span>
        </div>
        <div class="info-row">
            <div class="info-icon" style="background:#F0FDF4;">
                <i class="fa-solid fa-graduation-cap" style="color:#16A34A;"></i>
            </div>
            <span class="info-label">Education</span>
            <span class="info-val"><asp:Label ID="lblInfoEdu" runat="server" /></span>
        </div>
        <div class="info-row">
            <div class="info-icon" style="background:#FDF4FF;">
                <i class="fa-solid fa-envelope" style="color:#9333EA;"></i>
            </div>
            <span class="info-label">Email</span>
            <span class="info-val"><asp:Label ID="lblInfoEmail" runat="server" /></span>
        </div>
    </div>

    <!-- Edit Form Card -->
    <div class="card fi">
        <div class="st">Edit Profile</div>

        <asp:Label ID="lblMsg" runat="server" Visible="false" />

        <div class="fl">
            <div class="two">
                <div class="fgrp">
                    <div class="flabel">
                        <i class="fa-solid fa-user" style="color:var(--accent);"></i>
                        Full Name
                    </div>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="finp"
                        MaxLength="100" placeholder="Your full name" />
                </div>
                <div class="fgrp">
                    <div class="flabel">
                        <i class="fa-solid fa-phone" style="color:var(--accent);"></i>
                        Phone Number
                    </div>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="finp"
                        MaxLength="20" placeholder="+91 98765 43210" />
                </div>
            </div>

            <div class="two">
                <div class="fgrp">
                    <div class="flabel">
                        <i class="fa-solid fa-graduation-cap" style="color:var(--accent);"></i>
                        Education Level
                    </div>
                    <asp:DropDownList ID="ddlEducation" runat="server" CssClass="fsel">
                        <asp:ListItem Value="Class 9">Class 9</asp:ListItem>
                        <asp:ListItem Value="Class 10">Class 10 (CBSE / ICSE)</asp:ListItem>
                        <asp:ListItem Value="Class 11">Class 11</asp:ListItem>
                        <asp:ListItem Value="Class 12">Class 12</asp:ListItem>
                        <asp:ListItem Value="Dropper">Dropper / Repeater</asp:ListItem>
                        <asp:ListItem Value="Undergraduate">Undergraduate</asp:ListItem>
                        <asp:ListItem Value="Postgraduate">Postgraduate</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="fgrp">
                    <div class="flabel">
                        <i class="fa-solid fa-envelope" style="color:var(--accent);"></i>
                        Email Address
                    </div>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="finp"
                        ReadOnly="true" />
                    <div class="fhint">
                        <i class="fa-solid fa-lock" style="margin-right:3px;"></i>
                        Email cannot be changed
                    </div>
                </div>
            </div>

            <div>
                <asp:Button ID="btnSave" runat="server" CssClass="btn1"
                    OnClick="btnSave_Click"
                    Text="Save Changes" />
            </div>
        </div>
    </div>

    <!-- Danger Zone Card -->
    <div class="card fi">
        <div class="st">Account</div>
        <div class="dzone">
            <div>
                <div class="dzone-t">
                    <i class="fa-solid fa-right-from-bracket" style="margin-right:6px;"></i>
                    Sign Out
                </div>
                <div class="dzone-s">
                    Log out of your TutorConnect account on this device.
                </div>
            </div>
            <a href="Logout.aspx" class="btn-danger">Logout</a>
        </div>
    </div>

</div>
</div>

<!-- FOOTER -->
<footer>
    <div class="fg">
        <div>
            <div class="fb">
                <div class="fbi">
                    <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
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
            <p class="fd">India's most trusted tutoring platform for JEE, NEET, CBSE, and all major competitive exams.</p>
        </div>
        <div>
            <div class="fct">For Students</div>
            <ul class="fl2">
                <li><a href="FindTutors.aspx">Find a Tutor</a></li>
                <li><a href="MyRequest.aspx">My Sessions</a></li>
                <li><a href="Assignments.aspx">Assignments</a></li>
            </ul>
        </div>
        <div>
            <div class="fct">Account</div>
            <ul class="fl2">
                <li><a href="StudentDashboard.aspx">Dashboard</a></li>
                <li><a href="StudentProfile.aspx">My Profile</a></li>
                <li><a href="StudentLogout.aspx">Logout</a></li>
            </ul>
        </div>
        <div>
            <div class="fct">Support</div>
            <ul class="fl2">
                <li><a href="#">Help Center</a></li>
                <li><a href="#">Trust &amp; Safety</a></li>
                <li><a href="#">Contact Us</a></li>
            </ul>
        </div>
    </div>
    <div class="fbot">
        <div class="fbi2">
            <p class="fc">&copy; 2024 TutorConnect India. All rights reserved.</p>
            <div style="display:flex;gap:14px;">
                <a href="#" style="color:rgba(255,255,255,.4);font-size:.72rem;">Privacy Policy</a>
                <a href="#" style="color:rgba(255,255,255,.4);font-size:.72rem;">Terms of Service</a>
            </div>
        </div>
    </div>
</footer>

</form>
<script>
    (function () {
        var io = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) entry.target.classList.add('v');
            });
        }, { threshold: 0.06 });
        document.querySelectorAll('.fi').forEach(function (el) { io.observe(el); });
    })();
</script>
</body>
</html>