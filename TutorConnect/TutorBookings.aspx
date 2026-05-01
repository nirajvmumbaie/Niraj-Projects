<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="TutorBookings.aspx.cs"
    Inherits="TutorConnect.TutorBookings" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorConnect — Bookings</title>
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
body{background:var(--bg);color:var(--txt);min-height:100vh;
  background-image:linear-gradient(rgba(69,104,130,.06) 1px,transparent 1px),
                   linear-gradient(90deg,rgba(69,104,130,.06) 1px,transparent 1px);
  background-size:44px 44px;}
.orb1{position:fixed;width:480px;height:480px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(35,76,106,.08),transparent 70%);
  top:-130px;left:-100px;z-index:0;}
.orb2{position:fixed;width:360px;height:360px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(27,60,83,.06),transparent 70%);
  bottom:-80px;right:-80px;z-index:0;}

/* NAV */
nav{position:sticky;top:0;z-index:50;background:rgba(255,255,255,.9);
  backdrop-filter:blur(20px);border-bottom:1px solid var(--border);
  box-shadow:0 1px 12px rgba(27,60,83,.07);}

/* CARDS */
.card{background:var(--card);border:1px solid var(--border);border-radius:18px;
  padding:24px;box-shadow:0 2px 16px rgba(27,60,83,.06);transition:all .3s;}
.card:hover{box-shadow:0 6px 28px rgba(27,60,83,.1);}
.stat-card{background:var(--card);border:1px solid var(--border);border-radius:16px;
  padding:20px;box-shadow:0 2px 12px rgba(27,60,83,.05);transition:all .3s;text-align:center;}
.stat-card:hover{transform:translateY(-2px);box-shadow:0 8px 24px rgba(27,60,83,.1);}

/* BOOKING CARD */
.booking-card{background:var(--card);border:1px solid var(--border);border-radius:16px;
  overflow:hidden;box-shadow:0 2px 12px rgba(27,60,83,.05);transition:all .3s;}
.booking-card:hover{transform:translateY(-3px);box-shadow:0 10px 28px rgba(27,60,83,.11);}
.card-stripe{height:4px;}
.card-body{padding:18px 20px;}

/* AVATAR */
.av{width:38px;height:38px;border-radius:50%;
  background:linear-gradient(135deg,var(--c2),var(--c3));
  display:flex;align-items:center;justify-content:center;
  color:#fff;font-weight:700;font-size:.85rem;flex-shrink:0;
  font-family:'Sora',sans-serif;}

/* DETAIL CHIP */
.detail-chip{background:var(--bgs);border:1px solid var(--border);
  border-radius:10px;padding:10px 12px;
  display:flex;flex-direction:column;gap:6px;}
.detail-row-item{display:flex;align-items:center;gap:8px;
  font-size:.75rem;color:var(--txt2);}
.detail-row-item i{width:14px;text-align:center;color:var(--c3);font-size:.72rem;}

/* BADGES */
.bdg{display:inline-flex;align-items:center;gap:4px;padding:3px 10px;
  border-radius:20px;font-size:.7rem;font-weight:600;white-space:nowrap;}
.b-pending {background:#FEF3C7;color:#B45309;border:1px solid #FDE68A;}
.b-confirmed{background:#DBEAFE;color:#1D4ED8;border:1px solid #BFDBFE;}
.b-completed{background:#D1FAE5;color:#065F46;border:1px solid #A7F3D0;}
.b-rejected {background:#FEE2E2;color:#991B1B;border:1px solid #FECACA;}

/* BUTTONS */
.btn-accept{background:linear-gradient(135deg,var(--c2),var(--c1));color:#fff;
  border:none;border-radius:10px;padding:9px 0;font-size:.78rem;font-weight:600;
  cursor:pointer;transition:all .2s;width:100%;display:flex;
  align-items:center;justify-content:center;gap:6px;text-decoration:none;}
.btn-accept:hover{opacity:.88;transform:translateY(-1px);}
.btn-reject{background:var(--bgs);color:var(--txt2);
  border:1px solid var(--border);border-radius:10px;padding:9px 0;
  font-size:.78rem;font-weight:600;cursor:pointer;transition:all .2s;width:100%;
  display:flex;align-items:center;justify-content:center;gap:6px;text-decoration:none;}
.btn-reject:hover{background:#FEE2E2;color:#991B1B;border-color:#FECACA;}
.btn-complete{background:linear-gradient(135deg,#065F46,#047857);color:#fff;
  border:none;border-radius:10px;padding:9px 0;font-size:.78rem;font-weight:600;
  cursor:pointer;transition:all .2s;width:100%;display:flex;
  align-items:center;justify-content:center;gap:6px;text-decoration:none;}
.btn-complete:hover{opacity:.88;transform:translateY(-1px);}

/* SECTION HEADING */
.sec-head{display:flex;align-items:center;gap:10px;margin-bottom:16px;}
.sec-icon{width:34px;height:34px;border-radius:10px;display:flex;
  align-items:center;justify-content:center;flex-shrink:0;}

/* EMPTY */
.empty{background:var(--card);border:1.5px dashed var(--border);
  border-radius:18px;padding:48px;text-align:center;}

/* PULSE */
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}

/* FADE IN */
.fa{animation:fu .45s ease;}
.fd{animation:fu .45s ease .15s both;}
@keyframes fu{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}

/* DIVIDER */
.dvd{height:1px;background:var(--border);margin:14px 0;}

::-webkit-scrollbar{width:5px;height:5px;}
::-webkit-scrollbar-thumb{background:rgba(69,104,130,.3);border-radius:4px;}
</style>
</head>

<body>
<div class="orb1"></div>
<div class="orb2"></div>

<form id="frmBookings" runat="server">

<!-- ══ NAV ══ -->
<nav>
  <div class="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between">
    <div class="flex items-center gap-3">
      <div style="background:linear-gradient(135deg,var(--c2),var(--c1))"
           class="w-9 h-9 rounded-xl flex items-center justify-center shadow-md">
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
      <span class="fs font-bold text-lg" style="color:var(--c1)">
        Tutor<span style="color:var(--c3)">Connect</span>
      </span>
    </div>

    <div class="flex items-center gap-3">
      <a href="TutorDashboard.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-gauge-high"></i>
        <span class="hidden sm:inline">Dashboard</span>
      </a>
      <a href="TutorSession.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-calendar-plus"></i>
        <span class="hidden sm:inline">Sessions</span>
      </a>
      <a href="TutorQuiz.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-circle-question"></i>
        <span class="hidden sm:inline">Quizzes</span>
      </a>
      <a href="TutorReviews.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-star"></i>
        <span class="hidden sm:inline">Reviews</span>
      </a>
      <div style="width:1px;height:18px;background:var(--border)"></div>
      <div style="background:var(--bgs);border:1.5px solid var(--border)"
           class="w-8 h-8 rounded-full flex items-center justify-center">
        <i class="fas fa-user text-xs" style="color:var(--c2)"></i>
      </div>
      <span class="hidden sm:inline text-sm font-medium" style="color:var(--c1)">
        <asp:Label ID="lblTutorName" runat="server" Text="Tutor" />
      </span>
      <a href="Logout.aspx"
         style="color:var(--txt3);font-size:.8rem;text-decoration:none;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt3)'">
        <i class="fas fa-sign-out-alt mr-1"></i>Logout
      </a>
    </div>
  </div>
</nav>

<!-- ══ PAGE ══ -->
<div class="max-w-6xl mx-auto px-4 py-8 relative z-10">

  <!-- PAGE HEADER -->
  <div class="mb-7 fa">
    <div class="flex items-center gap-2 mb-2">
      <div style="background:var(--bgs);border:1px solid var(--border)"
           class="px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-2">
        <span class="pulse" style="width:6px;height:6px;border-radius:50%;
          background:var(--c2);display:inline-block"></span>
        <span style="color:var(--c2)">TUTOR PANEL</span>
      </div>
    </div>
    <h1 class="fs text-3xl font-bold mb-1" style="color:var(--c1)">
      Manage <span style="color:var(--c3)">Bookings</span>
    </h1>
    <p style="color:var(--txt3)" class="text-sm">
      Review requests, confirm sessions and track completions.
    </p>
  </div>

  <!-- STAT CARDS -->
  <div class="grid grid-cols-2 sm:grid-cols-4 gap-4 mb-8 fa">
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#FEF3C7;
           border:1px solid #FDE68A;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-clock" style="color:#B45309;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#B45309">
        <asp:Label ID="lblPendingCount" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Pending</p>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#DBEAFE;
           border:1px solid #BFDBFE;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-calendar-check" style="color:#1D4ED8;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#1D4ED8">
        <asp:Label ID="lblConfirmedCount" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Confirmed</p>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#D1FAE5;
           border:1px solid #A7F3D0;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-circle-check" style="color:#065F46;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#065F46">
        <asp:Label ID="lblCompletedCount" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Completed</p>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#FEE2E2;
           border:1px solid #FECACA;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-xmark" style="color:#991B1B;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#991B1B">
        <asp:Label ID="lblRejectedCount" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Rejected</p>
    </div>
  </div>

  <asp:Label ID="lblMessage" runat="server" CssClass="text-red-600 mb-4 block text-sm" />

  <!-- ══ PENDING ══ -->
  <div class="mb-10 fa">
    <div class="sec-head">
      <div class="sec-icon" style="background:#FEF3C7;border:1px solid #FDE68A;">
        <i class="fas fa-clock" style="color:#B45309;font-size:.82rem"></i>
      </div>
      <div>
        <h2 class="fs text-base font-bold" style="color:var(--c1)">Pending Requests</h2>
        <p class="text-xs" style="color:var(--txt3)">Awaiting your approval</p>
      </div>
    </div>

    <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-5">
      <asp:Repeater ID="rptPending" runat="server" OnItemCommand="rptPending_ItemCommand">
        <ItemTemplate>
        <div class="booking-card">
          <div class="card-stripe" style="background:linear-gradient(90deg,#F59E0B,#FCD34D)"></div>
          <div class="card-body">
            <div class="flex items-center gap-3 mb-3">
              <div class="av">
                <%# Eval("StudentName").ToString().Length > 0
                    ? Eval("StudentName").ToString().Substring(0,1).ToUpper() : "S" %>
              </div>
              <div class="min-w-0 flex-1">
                <p class="font-semibold text-sm truncate" style="color:var(--c1)">
                  <%# Eval("StudentName") %>
                </p>
                <p class="text-xs truncate" style="color:var(--txt3)">
                  <%# Eval("Subject") %>
                </p>
              </div>
              <span class="bdg b-pending flex-shrink-0">Pending</span>
            </div>

            <div class="detail-chip mb-4">
              <div class="detail-row-item">
                <i class="fas fa-calendar"></i>
                <span><%# Eval("SessionDate", "{0:dddd, dd MMM yyyy}") %></span>
              </div>
              <div class="detail-row-item">
                <i class="fas fa-clock"></i>
                <span><%# Eval("SessionStartTime") %></span>
              </div>
              <div class="detail-row-item">
                <i class="fas fa-book"></i>
                <span><%# Eval("Subject") %></span>
              </div>
            </div>

            <div class="flex gap-2">
              <asp:LinkButton runat="server" CommandName="Accept"
                  CommandArgument='<%# Eval("BookingId") %>'
                  CssClass="btn-accept" style="flex:1;">
                <i class="fas fa-check"></i> Accept
              </asp:LinkButton>
              <asp:LinkButton runat="server" CommandName="Reject"
                  CommandArgument='<%# Eval("BookingId") %>'
                  CssClass="btn-reject" style="flex:1;">
                <i class="fas fa-xmark"></i> Reject
              </asp:LinkButton>
            </div>
          </div>
        </div>
        </ItemTemplate>
      </asp:Repeater>
    </div>

    <asp:Panel ID="pnlNoPending" runat="server" Visible="false">
      <div class="empty">
        <div style="width:56px;height:56px;border-radius:16px;background:var(--bgs);
             border:1.5px solid var(--border);display:flex;align-items:center;
             justify-content:center;margin:0 auto 14px">
          <i class="fas fa-clock text-xl" style="color:var(--txt3)"></i>
        </div>
        <p class="fs font-semibold text-sm" style="color:var(--c1)">No pending requests</p>
        <p class="text-xs mt-1" style="color:var(--txt3)">
          New booking requests will appear here.
        </p>
      </div>
    </asp:Panel>
  </div>

  <!-- ══ CONFIRMED ══ -->
  <div class="mb-10 fd">
    <div class="sec-head">
      <div class="sec-icon" style="background:#DBEAFE;border:1px solid #BFDBFE;">
        <i class="fas fa-calendar-check" style="color:#1D4ED8;font-size:.82rem"></i>
      </div>
      <div>
        <h2 class="fs text-base font-bold" style="color:var(--c1)">Confirmed Sessions</h2>
        <p class="text-xs" style="color:var(--txt3)">Upcoming sessions ready to start</p>
      </div>
    </div>

    <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-5">
      <asp:Repeater ID="rptConfirmed" runat="server" OnItemCommand="rptConfirmed_ItemCommand">
        <ItemTemplate>
        <div class="booking-card">
          <div class="card-stripe" style="background:linear-gradient(90deg,#3B82F6,#60A5FA)"></div>
          <div class="card-body">
            <div class="flex items-center gap-3 mb-3">
              <div class="av" style="background:linear-gradient(135deg,#1D4ED8,#3B82F6)">
                <%# Eval("StudentName").ToString().Length > 0
                    ? Eval("StudentName").ToString().Substring(0,1).ToUpper() : "S" %>
              </div>
              <div class="min-w-0 flex-1">
                <p class="font-semibold text-sm truncate" style="color:var(--c1)">
                  <%# Eval("StudentName") %>
                </p>
                <p class="text-xs truncate" style="color:var(--txt3)">
                  <%# Eval("Subject") %>
                </p>
              </div>
              <span class="bdg b-confirmed flex-shrink-0">Confirmed</span>
            </div>

            <div class="detail-chip mb-4">
              <div class="detail-row-item">
                <i class="fas fa-calendar"></i>
                <span><%# Eval("SessionDate", "{0:dddd, dd MMM yyyy}") %></span>
              </div>
              <div class="detail-row-item">
                <i class="fas fa-clock"></i>
                <span><%# Eval("SessionStartTime") %></span>
              </div>
              <div class="detail-row-item">
                <i class="fas fa-book"></i>
                <span><%# Eval("Subject") %></span>
              </div>
            </div>

            <asp:LinkButton runat="server" CommandName="Complete"
                CommandArgument='<%# Eval("BookingId") %>'
                CssClass="btn-complete">
              <i class="fas fa-circle-check"></i> Mark as Completed
            </asp:LinkButton>
          </div>
        </div>
        </ItemTemplate>
      </asp:Repeater>
    </div>

    <asp:Panel ID="pnlNoConfirmed" runat="server" Visible="false">
      <div class="empty">
        <div style="width:56px;height:56px;border-radius:16px;background:var(--bgs);
             border:1.5px solid var(--border);display:flex;align-items:center;
             justify-content:center;margin:0 auto 14px">
          <i class="fas fa-calendar-check text-xl" style="color:var(--txt3)"></i>
        </div>
        <p class="fs font-semibold text-sm" style="color:var(--c1)">No confirmed sessions</p>
        <p class="text-xs mt-1" style="color:var(--txt3)">
          Accept pending requests to see them here.
        </p>
      </div>
    </asp:Panel>
  </div>

  <!-- ══ COMPLETED ══ -->
  <div class="mb-6 fd">
    <div class="sec-head">
      <div class="sec-icon" style="background:#D1FAE5;border:1px solid #A7F3D0;">
        <i class="fas fa-circle-check" style="color:#065F46;font-size:.82rem"></i>
      </div>
      <div>
        <h2 class="fs text-base font-bold" style="color:var(--c1)">Completed Sessions</h2>
        <p class="text-xs" style="color:var(--txt3)">Sessions that have been finished</p>
      </div>
    </div>

    <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-5">
      <asp:Repeater ID="rptCompleted" runat="server">
        <ItemTemplate>
        <div class="booking-card" style="opacity:.92;">
          <div class="card-stripe" style="background:linear-gradient(90deg,#10B981,#34D399)"></div>
          <div class="card-body">
            <div class="flex items-center gap-3 mb-3">
              <div class="av" style="background:linear-gradient(135deg,#065F46,#10B981)">
                <%# Eval("StudentName").ToString().Length > 0
                    ? Eval("StudentName").ToString().Substring(0,1).ToUpper() : "S" %>
              </div>
              <div class="min-w-0 flex-1">
                <p class="font-semibold text-sm truncate" style="color:var(--c1)">
                  <%# Eval("StudentName") %>
                </p>
                <p class="text-xs truncate" style="color:var(--txt3)">
                  <%# Eval("Subject") %>
                </p>
              </div>
              <span class="bdg b-completed flex-shrink-0">
                <i class="fas fa-check" style="font-size:.6rem"></i> Done
              </span>
            </div>

            <div class="detail-chip">
              <div class="detail-row-item">
                <i class="fas fa-calendar"></i>
                <span><%# Eval("SessionDate", "{0:dddd, dd MMM yyyy}") %></span>
              </div>
              <div class="detail-row-item">
                <i class="fas fa-clock"></i>
                <span><%# Eval("SessionStartTime") %></span>
              </div>
              <div class="detail-row-item">
                <i class="fas fa-book"></i>
                <span><%# Eval("Subject") %></span>
              </div>
            </div>
          </div>
        </div>
        </ItemTemplate>
      </asp:Repeater>
    </div>

    <asp:Panel ID="pnlNoCompleted" runat="server" Visible="false">
      <div class="empty">
        <div style="width:56px;height:56px;border-radius:16px;background:var(--bgs);
             border:1.5px solid var(--border);display:flex;align-items:center;
             justify-content:center;margin:0 auto 14px">
          <i class="fas fa-circle-check text-xl" style="color:var(--txt3)"></i>
        </div>
        <p class="fs font-semibold text-sm" style="color:var(--c1)">No completed sessions yet</p>
        <p class="text-xs mt-1" style="color:var(--txt3)">
          Completed sessions will show up here.
        </p>
      </div>
    </asp:Panel>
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
</body>
</html>