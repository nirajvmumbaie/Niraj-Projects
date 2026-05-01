<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="TutorDashboard.aspx.cs"
    Inherits="TutorConnect.TutorDashboard" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorConnect — Tutor Dashboard</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
<style>
*{font-family:'DM Sans',sans-serif;box-sizing:border-box;margin:0;padding:0}
.fs{font-family:'Sora',sans-serif}
:root{
  --c1:#1B3C53;--c2:#234C6A;--c3:#456882;
  --bg:#F0F4F8;--bgs:#E8EEF4;--card:#FFFFFF;
  --border:#D1DCE8;--txt:#1B3C53;--txt2:#456882;--txt3:#7A9BB5;
}
body{background:var(--bg);min-height:100vh;
  background-image:linear-gradient(rgba(69,104,130,.06) 1px,transparent 1px),
                   linear-gradient(90deg,rgba(69,104,130,.06) 1px,transparent 1px);
  background-size:44px 44px;}
.orb1{position:fixed;width:500px;height:500px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(35,76,106,.08),transparent 70%);
  top:-150px;left:-120px;z-index:0;}
.orb2{position:fixed;width:400px;height:400px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(27,60,83,.06),transparent 70%);
  bottom:-100px;right:-100px;z-index:0;}

/* NAV */
nav{position:sticky;top:0;z-index:50;background:rgba(255,255,255,.9);
  backdrop-filter:blur(20px);border-bottom:1px solid var(--border);
  box-shadow:0 1px 12px rgba(27,60,83,.07);}

/* CARD */
.card{background:var(--card);border:1px solid var(--border);border-radius:18px;
  padding:24px;box-shadow:0 2px 16px rgba(27,60,83,.06);transition:all .3s;}
.card:hover{box-shadow:0 6px 28px rgba(27,60,83,.1);}

/* STAT CARD */
.stat-card{background:var(--card);border:1px solid var(--border);border-radius:16px;
  padding:20px 22px;box-shadow:0 2px 12px rgba(27,60,83,.05);
  transition:all .3s;display:flex;align-items:center;gap:16px;}
.stat-card:hover{transform:translateY(-3px);box-shadow:0 10px 28px rgba(27,60,83,.1);}
.stat-icon{width:48px;height:48px;border-radius:13px;display:flex;
  align-items:center;justify-content:center;flex-shrink:0;font-size:1.1rem;}

/* ACTION CARD */
.action-card{background:var(--card);border:1px solid var(--border);border-radius:18px;
  padding:22px;box-shadow:0 2px 14px rgba(27,60,83,.06);
  transition:all .3s;display:flex;flex-direction:column;gap:10px;}
.action-card:hover{transform:translateY(-4px);box-shadow:0 12px 32px rgba(27,60,83,.12);}
.action-icon{width:44px;height:44px;border-radius:12px;display:flex;
  align-items:center;justify-content:center;font-size:1rem;flex-shrink:0;}
.btn-action{display:inline-flex;align-items:center;gap:7px;
  background:linear-gradient(135deg,var(--c2),var(--c1));color:#fff;
  border:none;border-radius:10px;padding:9px 18px;font-size:.8rem;font-weight:600;
  cursor:pointer;text-decoration:none;transition:all .2s;
  font-family:'DM Sans',sans-serif;margin-top:auto;}
.btn-action:hover{opacity:.88;transform:translateY(-1px);}

/* QUICK LINK */
.qlink{display:flex;align-items:center;gap:10px;
  background:var(--bgs);border:1px solid var(--border);border-radius:12px;
  padding:11px 14px;text-decoration:none;transition:all .2s;color:var(--txt2);}
.qlink:hover{border-color:var(--c3);color:var(--c1);background:#fff;}
.qlink-icon{width:30px;height:30px;border-radius:8px;display:flex;
  align-items:center;justify-content:center;flex-shrink:0;font-size:.78rem;}

/* SECTION HEADING */
.sec-head{display:flex;align-items:center;gap:10px;margin-bottom:16px;}
.sec-icon{width:32px;height:32px;border-radius:9px;display:flex;
  align-items:center;justify-content:center;flex-shrink:0;}

/* HERO BANNER */
.hero-banner{background:linear-gradient(135deg,#1B3C53 0%,#234C6A 55%,#2d5f82 100%);
  border-radius:20px;padding:32px 36px;color:#fff;
  position:relative;overflow:hidden;margin-bottom:24px;}
.hero-banner::before{content:'';position:absolute;top:-50px;right:-50px;
  width:240px;height:240px;border-radius:50%;
  background:rgba(255,255,255,.05);}
.hero-banner::after{content:'';position:absolute;bottom:-60px;right:100px;
  width:180px;height:180px;border-radius:50%;
  background:rgba(255,255,255,.04);}

/* PULSE */
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}

/* FADE */
.fa{animation:fu .45s ease;}
.fd{animation:fu .45s ease .1s both;}
.fc{animation:fu .45s ease .2s both;}
@keyframes fu{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}

/* LOADER */
#pageLoader{position:fixed;inset:0;background:#fff;
  display:flex;align-items:center;justify-content:center;z-index:200;}
.spin{width:40px;height:40px;border:4px solid var(--border);
  border-top-color:var(--c1);border-radius:50%;animation:sp 1s linear infinite;}
@keyframes sp{to{transform:rotate(360deg)}}

::-webkit-scrollbar{width:5px;}
::-webkit-scrollbar-thumb{background:rgba(69,104,130,.3);border-radius:4px;}
</style>
</head>

<body>
<div class="orb1"></div>
<div class="orb2"></div>
<div id="pageLoader"><div class="spin"></div></div>

<form id="frmDashboard" runat="server">

<!-- ══ NAV ══ -->
<nav>
  <div class="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between gap-4">

    <!-- Brand -->
    <a href="TutorDashboard.aspx"
       style="display:flex;align-items:center;gap:10px;text-decoration:none;">
      <div style="background:linear-gradient(135deg,var(--c2),var(--c1))"
           class="w-9 h-9 rounded-xl flex items-center justify-center shadow-md flex-shrink-0">
        <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg"
             style="width:18px;height:18px;">
          <path d="M12 3L2 8.5L12 14L22 8.5L12 3Z" fill="white" fill-opacity="0.95"/>
          <path d="M6 11.2V16.5C6 16.5 8.5 19 12 19C15.5 19 18 16.5 18 16.5V11.2L12 14.5L6 11.2Z"
                fill="white" fill-opacity="0.75"/>
          <line x1="22" y1="8.5" x2="22" y2="14" stroke="white" stroke-width="1.6"
                stroke-linecap="round"/>
          <circle cx="22" cy="14.8" r="1.1" fill="white" fill-opacity="0.9"/>
        </svg>
      </div>
      <span class="fs font-bold text-lg hidden sm:block" style="color:var(--c1)">
        Tutor<span style="color:var(--c3)">Connect</span>
      </span>
    </a>

    <!-- Nav links -->
    <div class="hidden md:flex items-center gap-1">
      <a href="TutorDashboard.aspx"
         style="color:var(--c1);font-size:.82rem;text-decoration:none;font-weight:600;
                background:var(--bgs);border:1px solid var(--border);
                padding:6px 12px;border-radius:9px;
                display:flex;align-items:center;gap:5px;">
        <i class="fas fa-gauge-high" style="font-size:.75rem"></i> Dashboard
      </a>
      <a href="TutorBookings.aspx"
         style="color:var(--txt2);font-size:.82rem;text-decoration:none;
                padding:6px 12px;border-radius:9px;display:flex;align-items:center;
                gap:5px;transition:all .2s;"
         onmouseover="this.style.background='var(--bgs)';this.style.color='var(--c1)'"
         onmouseout="this.style.background='transparent';this.style.color='var(--txt2)'">
        <i class="fas fa-calendar-days" style="font-size:.75rem"></i> Bookings
      </a>
      <a href="TutorSession.aspx"
         style="color:var(--txt2);font-size:.82rem;text-decoration:none;
                padding:6px 12px;border-radius:9px;display:flex;align-items:center;
                gap:5px;transition:all .2s;"
         onmouseover="this.style.background='var(--bgs)';this.style.color='var(--c1)'"
         onmouseout="this.style.background='transparent';this.style.color='var(--txt2)'">
        <i class="fas fa-video" style="font-size:.75rem"></i> Sessions
      </a>
      <a href="TutorAssignment.aspx"
         style="color:var(--txt2);font-size:.82rem;text-decoration:none;
                padding:6px 12px;border-radius:9px;display:flex;align-items:center;
                gap:5px;transition:all .2s;"
         onmouseover="this.style.background='var(--bgs)';this.style.color='var(--c1)'"
         onmouseout="this.style.background='transparent';this.style.color='var(--txt2)'">
        <i class="fas fa-clipboard-list" style="font-size:.75rem"></i> Assignments
      </a>
      <a href="TutorQuiz.aspx"
         style="color:var(--txt2);font-size:.82rem;text-decoration:none;
                padding:6px 12px;border-radius:9px;display:flex;align-items:center;
                gap:5px;transition:all .2s;"
         onmouseover="this.style.background='var(--bgs)';this.style.color='var(--c1)'"
         onmouseout="this.style.background='transparent';this.style.color='var(--txt2)'">
        <i class="fas fa-circle-question" style="font-size:.75rem"></i> Quizzes
      </a>
      <a href="TutorReviews.aspx"
         style="color:var(--txt2);font-size:.82rem;text-decoration:none;
                padding:6px 12px;border-radius:9px;display:flex;align-items:center;
                gap:5px;transition:all .2s;"
         onmouseover="this.style.background='var(--bgs)';this.style.color='var(--c1)'"
         onmouseout="this.style.background='transparent';this.style.color='var(--txt2)'">
        <i class="fas fa-star" style="font-size:.75rem"></i> Reviews
      </a>
    </div>

    <!-- Right -->
    <div class="flex items-center gap-3 flex-shrink-0">
      <div style="background:var(--bgs);border:1.5px solid var(--border)"
           class="w-8 h-8 rounded-full flex items-center justify-center">
        <i class="fas fa-user text-xs" style="color:var(--c2)"></i>
      </div>
      <span class="hidden sm:block text-sm font-semibold" style="color:var(--c1)">
        <asp:Label ID="lblNavName" runat="server" Text="Tutor" />
      </span>
      <a href="TutorProfile.aspx"
         style="color:var(--txt2);font-size:.8rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s;"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-gear text-xs"></i>
        <span class="hidden sm:inline">Profile</span>
      </a>
      <asp:Button ID="btnLogout" runat="server" Text="Logout"
        OnClick="btnLogout_Click"
        style="background:rgba(239,68,68,.1);color:#DC2626;border:1px solid #FECACA;
               border-radius:9px;padding:6px 14px;font-size:.8rem;font-weight:600;
               cursor:pointer;font-family:'DM Sans',sans-serif;transition:all .2s;"
        onmouseover="this.style.background='rgba(239,68,68,.18)'"
        onmouseout="this.style.background='rgba(239,68,68,.1)'" />
    </div>

  </div>
</nav>

<!-- ══ PAGE ══ -->
<div class="max-w-6xl mx-auto px-4 py-8 relative z-10">

  <!-- HERO BANNER -->
  <div class="hero-banner fa">
    <div style="position:relative;z-index:1;">
      <div class="flex items-center gap-2 mb-3">
        <div style="background:rgba(255,255,255,.1);border:1px solid rgba(255,255,255,.15)"
             class="px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-2">
          <span class="pulse" style="width:6px;height:6px;border-radius:50%;
            background:#4ADE80;display:inline-block"></span>
          <span style="color:rgba(255,255,255,.85)">TUTOR PANEL</span>
        </div>
      </div>
      <h1 class="fs text-3xl font-bold text-white mb-2">
        Welcome back, <asp:Label ID="lblTutorName" runat="server"
          style="color:#7AB8D9" />!
      </h1>
      <p style="color:rgba(255,255,255,.7);font-size:.88rem;max-width:520px;line-height:1.7;">
        Manage your sessions, track earnings, review student feedback
        and grow your teaching performance — all in one place.
      </p>
      <div class="flex gap-3 mt-5 flex-wrap">
        <a href="TutorBookings.aspx"
           style="display:inline-flex;align-items:center;gap:7px;
                  background:#fff;color:var(--c1);border-radius:10px;
                  padding:9px 20px;font-size:.83rem;font-weight:700;
                  text-decoration:none;transition:opacity .2s;font-family:'Sora',sans-serif;"
           onmouseover="this.style.opacity='.88'"
           onmouseout="this.style.opacity='1'">
          <i class="fas fa-calendar-days"></i> View Bookings
        </a>
        <a href="TutorSession.aspx"
           style="display:inline-flex;align-items:center;gap:7px;
                  background:rgba(255,255,255,.15);color:#fff;
                  border:1px solid rgba(255,255,255,.25);
                  border-radius:10px;padding:9px 20px;font-size:.83rem;font-weight:600;
                  text-decoration:none;transition:background .2s;"
           onmouseover="this.style.background='rgba(255,255,255,.22)'"
           onmouseout="this.style.background='rgba(255,255,255,.15)'">
          <i class="fas fa-video"></i> Start Session
        </a>
      </div>
    </div>
  </div>

  <!-- STAT CARDS -->
  <div class="grid grid-cols-2 lg:grid-cols-4 gap-4 mb-8 fd">
    <div class="stat-card">
      <div class="stat-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
        <i class="fas fa-calendar-check" style="color:var(--c1)"></i>
      </div>
      <div>
        <p class="text-xs" style="color:var(--txt3);margin-bottom:3px;">Total Bookings</p>
        <p class="fs text-2xl font-bold" style="color:var(--c1)">
          <asp:Label ID="lblTotalBookings" runat="server" Text="0"/>
        </p>
      </div>
    </div>
    <div class="stat-card">
      <div class="stat-icon" style="background:#DBEAFE;border:1px solid #BFDBFE;">
        <i class="fas fa-clock" style="color:#1D4ED8"></i>
      </div>
      <div>
        <p class="text-xs" style="color:var(--txt3);margin-bottom:3px;">Upcoming</p>
        <p class="fs text-2xl font-bold" style="color:#1D4ED8">
          <asp:Label ID="lblUpcoming" runat="server" Text="0"/>
        </p>
      </div>
    </div>
    <div class="stat-card">
      <div class="stat-icon" style="background:#FEF3C7;border:1px solid #FDE68A;">
        <i class="fas fa-star" style="color:#B45309"></i>
      </div>
      <div>
        <p class="text-xs" style="color:var(--txt3);margin-bottom:3px;">Avg Rating</p>
        <p class="fs text-2xl font-bold" style="color:#B45309">
          <asp:Label ID="lblRating" runat="server" Text="0.0"/>
        </p>
      </div>
    </div>
    <div class="stat-card">
      <div class="stat-icon" style="background:#D1FAE5;border:1px solid #A7F3D0;">
        <i class="fas fa-indian-rupee-sign" style="color:#065F46"></i>
      </div>
      <div>
        <p class="text-xs" style="color:var(--txt3);margin-bottom:3px;">Earnings</p>
        <p class="fs text-2xl font-bold" style="color:#065F46">
          &#8377;<asp:Label ID="lblEarnings" runat="server" Text="0"/>
        </p>
      </div>
    </div>
  </div>

  <!-- TWO COLUMN -->
  <div class="grid grid-cols-1 lg:grid-cols-3 gap-6 fc">

    <!-- ACTION CARDS (left 2 cols) -->
    <div class="lg:col-span-2">
      <div class="sec-head">
        <div class="sec-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
          <i class="fas fa-bolt" style="color:var(--c1);font-size:.8rem"></i>
        </div>
        <div>
          <h2 class="fs text-sm font-bold" style="color:var(--c1)">Quick Actions</h2>
          <p class="text-xs" style="color:var(--txt3)">Jump to any section</p>
        </div>
      </div>

      <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">

        <!-- Profile -->
        <div class="action-card">
          <div class="flex items-center gap-3">
            <div class="action-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
              <i class="fas fa-user" style="color:var(--c1)"></i>
            </div>
            <div>
              <p class="fs font-bold text-sm" style="color:var(--c1)">My Profile</p>
              <p class="text-xs" style="color:var(--txt3)">Subjects &amp; availability</p>
            </div>
          </div>
          <p class="text-xs" style="color:var(--txt2);line-height:1.6;">
            Update your bio, qualifications, hourly rate and profile photo.
          </p>
          <a href="TutorProfile.aspx" class="btn-action">
            <i class="fas fa-pen" style="font-size:.75rem"></i> Edit Profile
          </a>
        </div>

        <!-- Bookings -->
        <div class="action-card">
          <div class="flex items-center gap-3">
            <div class="action-icon" style="background:#DBEAFE;border:1px solid #BFDBFE;">
              <i class="fas fa-calendar-days" style="color:#1D4ED8"></i>
            </div>
            <div>
              <p class="fs font-bold text-sm" style="color:var(--c1)">Bookings</p>
              <p class="text-xs" style="color:var(--txt3)">Manage reservations</p>
            </div>
          </div>
          <p class="text-xs" style="color:var(--txt2);line-height:1.6;">
            Accept, reject or complete student booking requests.
          </p>
          <a href="TutorBookings.aspx" class="btn-action"
             style="background:linear-gradient(135deg,#1D4ED8,#2563EB)">
            <i class="fas fa-calendar-check" style="font-size:.75rem"></i> View Bookings
          </a>
        </div>

        <!-- Sessions -->
        <div class="action-card">
          <div class="flex items-center gap-3">
            <div class="action-icon" style="background:#EEF2FF;border:1px solid #C7D2FE;">
              <i class="fas fa-video" style="color:#3730A3"></i>
            </div>
            <div>
              <p class="fs font-bold text-sm" style="color:var(--c1)">Sessions</p>
              <p class="text-xs" style="color:var(--txt3)">Start or join live sessions</p>
            </div>
          </div>
          <p class="text-xs" style="color:var(--txt2);line-height:1.6;">
            Create meeting links, set passwords and go live with students.
          </p>
          <a href="TutorSession.aspx" class="btn-action"
             style="background:linear-gradient(135deg,#3730A3,#4F46E5)">
            <i class="fas fa-video" style="font-size:.75rem"></i> Join Session
          </a>
        </div>

        <!-- Assignments -->
        <div class="action-card">
          <div class="flex items-center gap-3">
            <div class="action-icon" style="background:#FEF3C7;border:1px solid #FDE68A;">
              <i class="fas fa-clipboard-list" style="color:#B45309"></i>
            </div>
            <div>
              <p class="fs font-bold text-sm" style="color:var(--c1)">Assignments</p>
              <p class="text-xs" style="color:var(--txt3)">Assign &amp; track homework</p>
            </div>
          </div>
          <p class="text-xs" style="color:var(--txt2);line-height:1.6;">
            Create assignments and monitor student submission progress.
          </p>
          <a href="TutorAssignment.aspx" class="btn-action"
             style="background:linear-gradient(135deg,#B45309,#D97706)">
            <i class="fas fa-clipboard-list" style="font-size:.75rem"></i> Assignments
          </a>
        </div>

        <!-- Quizzes -->
        <div class="action-card">
          <div class="flex items-center gap-3">
            <div class="action-icon" style="background:#F0FDF4;border:1px solid #A7F3D0;">
              <i class="fas fa-circle-question" style="color:#065F46"></i>
            </div>
            <div>
              <p class="fs font-bold text-sm" style="color:var(--c1)">Quizzes</p>
              <p class="text-xs" style="color:var(--txt3)">Leaderboard &amp; scores</p>
            </div>
          </div>
          <p class="text-xs" style="color:var(--txt2);line-height:1.6;">
            View student quiz attempts, scores and rankings.
          </p>
          <a href="TutorQuiz.aspx" class="btn-action"
             style="background:linear-gradient(135deg,#065F46,#10B981)">
            <i class="fas fa-trophy" style="font-size:.75rem"></i> View Quizzes
          </a>
        </div>

        <!-- Reviews -->
        <div class="action-card">
          <div class="flex items-center gap-3">
            <div class="action-icon" style="background:#FFF7ED;border:1px solid #FED7AA;">
              <i class="fas fa-star" style="color:#EA580C"></i>
            </div>
            <div>
              <p class="fs font-bold text-sm" style="color:var(--c1)">Reviews</p>
              <p class="text-xs" style="color:var(--txt3)">Student feedback</p>
            </div>
          </div>
          <p class="text-xs" style="color:var(--txt2);line-height:1.6;">
            Read student ratings and feedback to improve your teaching.
          </p>
          <a href="TutorReviews.aspx" class="btn-action"
             style="background:linear-gradient(135deg,#EA580C,#F97316)">
            <i class="fas fa-star" style="font-size:.75rem"></i> Read Reviews
          </a>
        </div>

      </div>
    </div>

    <!-- RIGHT SIDEBAR -->
    <div class="flex flex-col gap-5">

      <!-- Quick Nav -->
      <div class="card">
        <div class="sec-head" style="margin-bottom:14px;">
          <div class="sec-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
            <i class="fas fa-compass" style="color:var(--c1);font-size:.8rem"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">All Pages</h4>
        </div>
        <div style="display:flex;flex-direction:column;gap:6px;">
          <a href="TutorDashboard.aspx" class="qlink">
            <div class="qlink-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
              <i class="fas fa-gauge-high" style="color:var(--c1)"></i>
            </div>
            <span class="text-sm font-medium">Dashboard</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:var(--txt3)"></i>
          </a>
          <a href="TutorProfile.aspx" class="qlink">
            <div class="qlink-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
              <i class="fas fa-user" style="color:var(--c1)"></i>
            </div>
            <span class="text-sm font-medium">My Profile</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:var(--txt3)"></i>
          </a>
          <a href="TutorBookings.aspx" class="qlink">
            <div class="qlink-icon" style="background:#DBEAFE;border:1px solid #BFDBFE;">
              <i class="fas fa-calendar-days" style="color:#1D4ED8"></i>
            </div>
            <span class="text-sm font-medium">Bookings</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:var(--txt3)"></i>
          </a>
          <a href="TutorSession.aspx" class="qlink">
            <div class="qlink-icon" style="background:#EEF2FF;border:1px solid #C7D2FE;">
              <i class="fas fa-video" style="color:#3730A3"></i>
            </div>
            <span class="text-sm font-medium">Sessions</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:var(--txt3)"></i>
          </a>
          <a href="TutorAssignment.aspx" class="qlink">
            <div class="qlink-icon" style="background:#FEF3C7;border:1px solid #FDE68A;">
              <i class="fas fa-clipboard-list" style="color:#B45309"></i>
            </div>
            <span class="text-sm font-medium">Assignments</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:var(--txt3)"></i>
          </a>
          <a href="TutorQuiz.aspx" class="qlink">
            <div class="qlink-icon" style="background:#F0FDF4;border:1px solid #A7F3D0;">
              <i class="fas fa-circle-question" style="color:#065F46"></i>
            </div>
            <span class="text-sm font-medium">Quizzes</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:var(--txt3)"></i>
          </a>
          <a href="TutorQuizCreate.aspx" class="qlink">
            <div class="qlink-icon" style="background:#F0FDF4;border:1px solid #A7F3D0;">
              <i class="fas fa-plus-circle" style="color:#065F46"></i>
            </div>
            <span class="text-sm font-medium">Create Quiz</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:var(--txt3)"></i>
          </a>
          <a href="TutorReviews.aspx" class="qlink">
            <div class="qlink-icon" style="background:#FFF7ED;border:1px solid #FED7AA;">
              <i class="fas fa-star" style="color:#EA580C"></i>
            </div>
            <span class="text-sm font-medium">Reviews</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:var(--txt3)"></i>
          </a>
          <a href="Logout.aspx" class="qlink"
             style="background:#FEF2F2;border-color:#FECACA;"
             onmouseover="this.style.borderColor='#F87171'"
             onmouseout="this.style.borderColor='#FECACA'">
            <div class="qlink-icon" style="background:#FEE2E2;border:1px solid #FECACA;">
              <i class="fas fa-right-from-bracket" style="color:#DC2626"></i>
            </div>
            <span class="text-sm font-medium" style="color:#DC2626">Logout</span>
            <i class="fas fa-chevron-right ml-auto text-xs" style="color:#FCA5A5"></i>
          </a>
        </div>
      </div>

      <!-- Info card -->
      <div class="card">
        <div class="sec-head" style="margin-bottom:12px;">
          <div class="sec-icon" style="background:#FEF3C7;border:1px solid #FDE68A;">
            <i class="fas fa-lightbulb" style="color:#B45309;font-size:.8rem"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Quick Tips</h4>
        </div>
        <ul style="display:flex;flex-direction:column;gap:8px;">
          <li style="display:flex;align-items:flex-start;gap:8px;font-size:.76rem;color:var(--txt2);">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Complete your profile to attract more students
          </li>
          <li style="display:flex;align-items:flex-start;gap:8px;font-size:.76rem;color:var(--txt2);">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Set your meeting link before a session starts
          </li>
          <li style="display:flex;align-items:flex-start;gap:8px;font-size:.76rem;color:var(--txt2);">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Create quizzes to track student progress
          </li>
          <li style="display:flex;align-items:flex-start;gap:8px;font-size:.76rem;color:var(--txt2);">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Respond to reviews to build your reputation
          </li>
        </ul>
      </div>

    </div>
  </div>

</div>

<!-- FOOTER -->
<div style="border-top:1px solid var(--border);background:rgba(255,255,255,.7);
     backdrop-filter:blur(10px);margin-top:20px;">
  <div class="max-w-6xl mx-auto px-4 py-4 flex justify-between items-center">
    <p class="text-xs" style="color:var(--txt3)">
      &copy; 2024 TutorConnect Pro. All educational rights reserved.
    </p>
    <div class="flex gap-4">
      <a href="#" class="text-xs no-underline" style="color:var(--txt3)"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt3)'">Privacy</a>
      <a href="#" class="text-xs no-underline" style="color:var(--txt3)"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt3)'">Support</a>
    </div>
  </div>
</div>

</form>

<script>
    window.onload = function () {
        document.getElementById('pageLoader').style.display = 'none';
    };
</script>
</body>
</html>