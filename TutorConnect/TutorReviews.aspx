<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TutorReviews.aspx.cs" Inherits="TutorApp.TutorReviews" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorHub — My Reviews</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
<style>
*{font-family:'DM Sans',sans-serif;box-sizing:border-box;margin:0;padding:0}
.fs{font-family:'Sora',sans-serif}
:root{
  --c1:#1B3C53;--c2:#234C6A;--c3:#456882;--c4:#E3E3E3;
  --bg:#F0F4F8;--bgs:#E8EEF4;--card:#FFFFFF;
  --border:#D1DCE8;--txt:#1B3C53;--txt2:#456882;--txt3:#7A9BB5;
}
body{background:var(--bg);color:var(--txt);min-height:100vh;
  background-image:linear-gradient(rgba(69,104,130,.06) 1px,transparent 1px),
                   linear-gradient(90deg,rgba(69,104,130,.06) 1px,transparent 1px);
  background-size:44px 44px;}
.orb1{position:fixed;width:480px;height:480px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(35,76,106,.08),transparent 70%);top:-130px;left:-100px;z-index:0;}
.orb2{position:fixed;width:360px;height:360px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(27,60,83,.06),transparent 70%);bottom:-80px;right:-80px;z-index:0;}
nav{position:sticky;top:0;z-index:50;background:rgba(255,255,255,.9);
  backdrop-filter:blur(20px);border-bottom:1px solid var(--border);
  box-shadow:0 1px 12px rgba(27,60,83,.07);}
.card{background:var(--card);border:1px solid var(--border);border-radius:18px;
  padding:24px;box-shadow:0 2px 16px rgba(27,60,83,.06);transition:all .3s;}
.card:hover{box-shadow:0 6px 28px rgba(27,60,83,.1);}
.stat-card{background:var(--card);border:1px solid var(--border);border-radius:16px;
  padding:20px;box-shadow:0 2px 12px rgba(27,60,83,.05);transition:all .3s;text-align:center;}
.stat-card:hover{transform:translateY(-2px);box-shadow:0 8px 24px rgba(27,60,83,.1);}
.rv-card{background:var(--card);border:1px solid var(--border);border-radius:16px;
  padding:22px;box-shadow:0 2px 12px rgba(27,60,83,.05);transition:all .35s;
  position:relative;overflow:hidden;}
.rv-card::before{content:'';position:absolute;left:0;top:0;bottom:0;width:4px;border-radius:4px 0 0 4px;}
.rv-card.r5::before{background:linear-gradient(180deg,#1B6B3A,#2E9B57);}
.rv-card.r4::before{background:linear-gradient(180deg,#234C6A,#456882);}
.rv-card.r3::before{background:linear-gradient(180deg,#B45309,#D97706);}
.rv-card.r2::before{background:linear-gradient(180deg,#C62828,#E53935);}
.rv-card.r1::before{background:linear-gradient(180deg,#6D1B1B,#C62828);}
.rv-card:hover{box-shadow:0 8px 28px rgba(27,60,83,.12);transform:translateY(-2px);}
.star-f{color:#F59E0B;}
.star-e{color:#D1DCE8;}
.stars{display:inline-flex;gap:2px;font-size:1rem;}
.av{width:42px;height:42px;border-radius:50%;background:linear-gradient(135deg,var(--c2),var(--c3));
  display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700;font-size:1rem;flex-shrink:0;}
.av-sm{width:34px;height:34px;font-size:.82rem;}
.inp{width:100%;background:#F7FAFC;border:1.5px solid var(--border);color:var(--txt);
  border-radius:12px;padding:11px 14px;font-size:.9rem;transition:all .3s;outline:none;}
.inp:focus{border-color:var(--c2);background:#fff;box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.inp::placeholder{color:var(--txt3);}
.inp.er{border-color:#e57373!important;box-shadow:0 0 0 3px rgba(229,115,115,.1)!important;}
.lbl{display:block;color:var(--txt2);font-size:.71rem;font-weight:600;
  letter-spacing:.09em;text-transform:uppercase;margin-bottom:6px;}
.em{color:#d32f2f;font-size:.74rem;margin-top:4px;display:none;align-items:center;gap:4px;}
.em.on{display:flex;}
.bp{background:linear-gradient(135deg,var(--c2),var(--c1));color:#fff;font-weight:600;
  padding:10px 22px;border-radius:11px;border:none;cursor:pointer;font-family:'Sora',sans-serif;
  font-size:.88rem;transition:all .3s;position:relative;overflow:hidden;}
.bp::after{content:'';position:absolute;inset:0;
  background:linear-gradient(90deg,transparent,rgba(255,255,255,.15),transparent);
  transform:translateX(-100%);transition:transform .55s;}
.bp:hover::after{transform:translateX(100%);}
.bp:hover{transform:translateY(-2px);box-shadow:0 10px 28px rgba(27,60,83,.28);}
.bp:active{transform:none;}
.bg2{background:#fff;color:var(--txt2);font-size:.85rem;padding:9px 18px;border-radius:10px;
  border:1.5px solid var(--border);cursor:pointer;transition:all .3s;}
.bg2:hover{background:var(--bgs);color:var(--txt);border-color:var(--c3);}
.ftab{padding:8px 18px;border-radius:9px;font-size:.83rem;font-weight:500;cursor:pointer;
  color:var(--txt2);border:1.5px solid transparent;background:transparent;transition:all .3s;}
.ftab.on{background:var(--c1);color:#fff;border-color:var(--c1);box-shadow:0 4px 12px rgba(27,60,83,.22);}
.ftab:not(.on):hover{background:var(--bgs);border-color:var(--border);}
.reply-box{background:#F0F7FF;border:1.5px solid #B8D4E8;border-radius:12px;padding:14px 16px;margin-top:14px;}
.bar-bg{background:var(--bgs);border-radius:99px;height:8px;flex:1;}
.bar-fill{height:8px;border-radius:99px;background:linear-gradient(90deg,var(--c2),var(--c3));transition:width .6s cubic-bezier(.4,0,.2,1);}
.bdg{display:inline-flex;align-items:center;gap:4px;padding:3px 10px;border-radius:20px;font-size:.7rem;font-weight:600;white-space:nowrap;}
.b-verified{background:#E8F8EF;color:#1B6B3A;border:1px solid #A3D9B8;}
.b-replied{background:#E8F0F8;color:var(--c1);border:1px solid #B8D0E4;}
.sel-sort{background:#fff;border:1.5px solid var(--border);color:var(--txt);
  border-radius:10px;padding:8px 32px 8px 12px;font-size:.84rem;outline:none;cursor:pointer;
  transition:all .3s;appearance:none;
  background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%23456882' stroke-width='2'%3E%3Cpath d='M6 9l6 6 6-6'/%3E%3C/svg%3E");
  background-repeat:no-repeat;background-position:right 10px center;}
.sel-sort:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.toast{position:fixed;top:22px;right:22px;border-radius:13px;padding:13px 20px;
  display:flex;align-items:center;gap:10px;transform:translateX(130%);
  transition:transform .5s cubic-bezier(.175,.885,.32,1.275);z-index:9999;
  box-shadow:0 8px 32px rgba(0,0,0,.15);}
.tok{background:#fff;border:1.5px solid #4ade80;box-shadow:0 8px 32px rgba(34,197,94,.15);}
.ter{background:#fff;border:1.5px solid #f87171;box-shadow:0 8px 32px rgba(239,68,68,.12);}
.toast.sh{transform:translateX(0);}
.modal-overlay{position:fixed;inset:0;background:rgba(15,34,51,.45);backdrop-filter:blur(4px);
  z-index:100;display:flex;align-items:center;justify-content:center;padding:16px;}
.modal-box{background:#fff;border-radius:20px;padding:28px;width:100%;max-width:480px;
  box-shadow:0 20px 60px rgba(27,60,83,.2);animation:fu .35s ease;}
.dvd{height:1px;background:var(--border);margin:14px 0;}
.fa{animation:fu .45s ease;}
.fd{animation:fu .45s ease .15s both;}
@keyframes fu{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}
.empty{background:var(--card);border:1.5px dashed var(--border);border-radius:18px;padding:56px;text-align:center;}
.search-wrap{position:relative;}
.search-wrap i{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:var(--c3);font-size:.82rem;pointer-events:none;}
.search-inp{width:100%;background:#fff;border:1.5px solid var(--border);color:var(--txt);
  border-radius:11px;padding:9px 14px 9px 38px;font-size:.88rem;outline:none;transition:all .3s;}
.search-inp:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.search-inp::placeholder{color:var(--txt3);}
::-webkit-scrollbar{width:5px;}
::-webkit-scrollbar-thumb{background:rgba(69,104,130,.3);border-radius:4px;}
</style>
</head>
<body>
<div class="orb1"></div>
<div class="orb2"></div>

<!-- Toast — outside form is fine (display only) -->
<div id="toastEl" class="toast tok">
  <i id="toastIco" class="fas fa-check-circle text-green-500 text-lg"></i>
  <span id="toastTxt" class="text-sm font-semibold" style="color:var(--txt)"></span>
</div>

<!-- ══════════════════════════════════════════════════════════
     FORM — wraps EVERYTHING including modal and hidden fields
     ══════════════════════════════════════════════════════════ -->
<form id="frmMain" runat="server">
<asp:ScriptManager ID="sm1" runat="server"/>

<!-- Hidden fields INSIDE form -->
<asp:HiddenField ID="hdnReviewId"  runat="server"/>
<asp:HiddenField ID="hdnReplyText" runat="server"/>

<!-- ══════ REPLY MODAL — INSIDE form ══════ -->
<div id="replyModal" class="modal-overlay" style="display:none">
  <div class="modal-box">
    <div class="flex items-center justify-between mb-4">
      <div>
        <h3 class="fs text-base font-bold" style="color:var(--c1)">Reply to Review</h3>
        <p style="color:var(--txt3)" class="text-xs mt-0.5">Your reply will be visible to the student.</p>
      </div>
      <button type="button" onclick="closeModal()"
        style="background:var(--bgs);border:1px solid var(--border);border-radius:8px;
               width:32px;height:32px;display:flex;align-items:center;
               justify-content:center;cursor:pointer">
        <i class="fas fa-times text-sm" style="color:var(--txt3)"></i>
      </button>
    </div>

    <!-- Review preview -->
    <div id="modalReviewPreview" style="background:var(--bgs);border:1px solid var(--border);
         border-radius:12px;padding:14px;margin-bottom:16px;">
      <div class="flex items-center gap-2 mb-2">
        <div id="modalAvatar" class="av av-sm">S</div>
        <div>
          <p id="modalStudentName" class="text-sm font-semibold" style="color:var(--c1)">—</p>
          <div id="modalStars" class="stars" style="font-size:.85rem"></div>
        </div>
      </div>
      <p id="modalReviewText" class="text-sm" style="color:var(--txt2)">—</p>
    </div>

    <!-- Reply textarea -->
    <div id="replyFormWrap">
      <label class="lbl"><i class="fas fa-reply mr-1"></i>Your Reply</label>
      <textarea id="txtReplyModal" class="inp" rows="4"
        placeholder="Write a thoughtful reply to your student's review..."
        style="resize:vertical;min-height:100px"></textarea>
      <span id="eReply" class="em">
        <i class="fas fa-exclamation-circle"></i>Reply must be at least 10 characters.
      </span>
      <p style="color:var(--txt3)" class="text-xs mt-1.5 flex items-center gap-1">
        <i class="fas fa-info-circle" style="color:var(--c3)"></i>
        Be professional and thank your student for their feedback.
      </p>
    </div>

    <div class="dvd"></div>
    <div class="flex gap-3">
      <!-- btnSubmitReply IS inside form — error is now fixed -->
      <asp:Button ID="btnSubmitReply" runat="server" Text="Post Reply"
        CssClass="bp flex-1" OnClick="btnSubmitReply_Click"
        OnClientClick="return submitReply();"/>
      <button type="button" class="bg2" onclick="closeModal()">Cancel</button>
    </div>

    <asp:Panel ID="pnlReplyErr" runat="server" Visible="false">
      <div style="background:#FEE8E8;border:1.5px solid #F5A5A5"
           class="rounded-xl p-3 flex items-start gap-2 mt-3">
        <i class="fas fa-exclamation-triangle flex-shrink-0 mt-0.5"
           style="color:#C62828;font-size:.82rem"></i>
        <asp:Label ID="lblReplyErr" runat="server"
          CssClass="text-xs" style="color:#7f1d1d"/>
      </div>
    </asp:Panel>
  </div>
</div>
<!-- END MODAL -->

<!-- NAV -->
<nav>
  <div class="max-w-5xl mx-auto px-4 py-3 flex items-center justify-between">
    <div class="flex items-center gap-3">
      <div style="background:linear-gradient(135deg,var(--c2),var(--c1))"
           class="w-9 h-9 rounded-xl flex items-center justify-center shadow-md">
        <i class="fas fa-graduation-cap text-white text-sm"></i>
      </div>
      <span class="fs font-bold text-lg" style="color:var(--c1)">
        Tutor<span style="color:var(--c3)">Connect</span>
      </span>
    </div>
    <div class="flex items-center gap-3">
      <a href="TutorSession.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-calendar-plus"></i>
        <span class="hidden sm:inline">Sessions</span>
      </a>
      <div style="width:1px;height:18px;background:var(--border)"></div>
      <div style="background:var(--bgs);border:1.5px solid var(--border)"
           class="w-8 h-8 rounded-full flex items-center justify-center">
        <i class="fas fa-user text-xs" style="color:var(--c2)"></i>
      </div>
      <asp:Label ID="lblW" runat="server"
        CssClass="text-sm font-medium hidden sm:block"
        style="color:var(--txt2)" Text="Tutor"/>
      <a href="TutorLogin.aspx" onclick="return confirm('Logout?')"
         style="color:var(--txt3);font-size:.8rem;text-decoration:none;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt3)'">
        <i class="fas fa-sign-out-alt mr-1"></i>Logout
      </a>
    </div>
  </div>
</nav>

<!-- MAIN -->
<div class="max-w-5xl mx-auto px-4 py-8 relative z-10">

  <!-- Header -->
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
      Student <span style="color:var(--c3)">Reviews</span>
    </h1>
    <p style="color:var(--txt3)" class="text-sm">
      Read feedback from your students and reply to their reviews.
    </p>
  </div>

  <!-- STATS ROW -->
  <div class="grid grid-cols-2 sm:grid-cols-4 gap-4 mb-7 fa">
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#E8F0F8;
           border:1px solid #B8D0E4;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-star" style="color:var(--c1);font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:var(--c1)">
        <asp:Label ID="lblAvgRating" runat="server" Text="0.0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Avg Rating</p>
      <div id="avgStars" class="stars mt-1" style="justify-content:center;display:flex"></div>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#E8F8EF;
           border:1px solid #A3D9B8;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-comments" style="color:#1B6B3A;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#1B6B3A">
        <asp:Label ID="lblTotalReviews" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Total Reviews</p>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#FFF3E0;
           border:1px solid #F9C56A;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-reply" style="color:#B45309;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#B45309">
        <asp:Label ID="lblReplied" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Replied</p>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#FEE8E8;
           border:1px solid #F5A5A5;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-clock" style="color:#C62828;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#C62828">
        <asp:Label ID="lblPending" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Pending Reply</p>
    </div>
  </div>

  <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

    <!-- LEFT: Reviews -->
    <div class="lg:col-span-2 space-y-4 fa">

      <!-- Filters & Search -->
      <div class="card !p-4">
        <div class="flex flex-wrap items-center gap-3">
          <div class="flex gap-1 flex-wrap">
            <button type="button" class="ftab on" onclick="flt(this,'all')">
              <i class="fas fa-list mr-1"></i>All
            </button>
            <button type="button" class="ftab" onclick="flt(this,'5')">
              <i class="fas fa-star mr-1" style="color:#F59E0B"></i>5★
            </button>
            <button type="button" class="ftab" onclick="flt(this,'4')">
              <i class="fas fa-star mr-1" style="color:#F59E0B"></i>4★
            </button>
            <button type="button" class="ftab" onclick="flt(this,'3')">
              <i class="fas fa-star mr-1" style="color:#F59E0B"></i>3★
            </button>
            <button type="button" class="ftab" onclick="flt(this,'low')">
              <i class="fas fa-arrow-down mr-1"></i>1-2★
            </button>
            <button type="button" class="ftab" onclick="flt(this,'pending')">
              <i class="fas fa-clock mr-1"></i>Pending
            </button>
          </div>
          <div class="search-wrap flex-1 min-w-[160px]">
            <i class="fas fa-search"></i>
            <input type="text" class="search-inp" id="searchBox"
              placeholder="Search reviews..." oninput="searchReviews(this.value)"/>
          </div>
          <select class="sel-sort" onchange="sortReviews(this.value)" id="sortSel">
            <option value="newest">Newest First</option>
            <option value="oldest">Oldest First</option>
            <option value="highest">Highest Rating</option>
            <option value="lowest">Lowest Rating</option>
          </select>
        </div>
      </div>

      <!-- No Reviews -->
      <asp:Panel ID="pnlNoReviews" runat="server" Visible="false">
        <div class="empty">
          <div style="width:64px;height:64px;border-radius:20px;background:var(--bgs);
               border:1.5px solid var(--border);display:flex;align-items:center;
               justify-content:center;margin:0 auto 16px">
            <i class="fas fa-star-half-alt text-2xl" style="color:var(--c3)"></i>
          </div>
          <p class="fs font-semibold" style="color:var(--c1)">No reviews yet</p>
          <p style="color:var(--txt3)" class="text-sm mt-1">
            Reviews from your students will appear here after completed sessions.
          </p>
        </div>
      </asp:Panel>

      <!-- Reviews -->
      <div id="reviewsList">
        <asp:Repeater ID="rptReviews" runat="server"
          OnItemDataBound="rptReviews_Bound"
          OnItemCommand="rptReviews_Command">
          <ItemTemplate>
            <div class='rv-card <%# "r" + Eval("Rating") %>'
                 data-rating='<%# Eval("Rating") %>'
                 data-text='<%# Eval("ReviewText").ToString().ToLower() %>'
                 data-date='<%# Eval("CreatedAt") %>'
                 data-replied='<%# Eval("TutorReply") != null && Eval("TutorReply").ToString() != "" ? "1" : "0" %>'>

              <div class="flex flex-wrap items-start justify-between gap-3 mb-3">
                <div class="flex items-center gap-3">
                  <div class="av">
                    <%# Eval("StudentName").ToString().Length > 0 ? Eval("StudentName").ToString().Substring(0,1).ToUpper() : "S" %>
                  </div>
                  <div>
                    <p class="font-semibold text-sm" style="color:var(--c1)"><%# Eval("StudentName") %></p>
                    <p style="color:var(--txt3)" class="text-xs">
                      <%# Eval("Subject") %> &nbsp;·&nbsp; <%# Eval("CreatedAt", "{0:MMM dd, yyyy}") %>
                    </p>
                  </div>
                </div>
                <div class="flex items-center gap-2 flex-wrap">
                  <asp:Label ID="lblStars" runat="server" CssClass="stars"/>
                  <asp:Panel ID="pnlVerified" runat="server" Visible="false">
                    <span class="bdg b-verified"><i class="fas fa-check-circle"></i>Verified</span>
                  </asp:Panel>
                  <asp:Panel ID="pnlRepliedBadge" runat="server" Visible="false">
                    <span class="bdg b-replied"><i class="fas fa-reply"></i>Replied</span>
                  </asp:Panel>
                </div>
              </div>

              <div class="flex items-center gap-2 mb-3">
                <asp:Label ID="lblRatingNum" runat="server"
                  CssClass="fs font-bold text-xl" style="color:var(--c1)"/>
                <span style="color:var(--txt3);font-size:.75rem">/ 5</span>
              </div>

              <p class="text-sm leading-relaxed" style="color:var(--txt2)">
                <%# Eval("ReviewText") %>
              </p>

              <!-- Existing Reply -->
              <asp:Panel ID="pnlExistingReply" runat="server" Visible="false">
                <div class="reply-box">
                  <div class="flex items-center gap-2 mb-2">
                    <div style="width:26px;height:26px;border-radius:8px;
                         background:linear-gradient(135deg,var(--c2),var(--c1));
                         display:flex;align-items:center;justify-content:center;flex-shrink:0">
                      <i class="fas fa-chalkboard-teacher text-white" style="font-size:.65rem"></i>
                    </div>
                    <p class="text-xs font-semibold" style="color:var(--c1)">
                      Your Reply
                      <asp:Label ID="lblReplyDate" runat="server"
                        CssClass="font-normal ml-1" style="color:var(--txt3)"/>
                    </p>
                  </div>
                  <p class="text-sm" style="color:var(--txt2)">
                    <asp:Label ID="lblReplyText" runat="server"/>
                  </p>
                  <div class="flex justify-end mt-2">
                    <asp:LinkButton ID="lbEditReply" runat="server"
                      CssClass="text-xs font-medium flex items-center gap-1"
                      style="color:var(--c3);text-decoration:none"
                      CommandName="EditReply">
                      <i class="fas fa-pen"></i> Edit Reply
                    </asp:LinkButton>
                  </div>
                </div>
              </asp:Panel>

              <!-- Reply Button -->
              <asp:Panel ID="pnlReplyBtn" runat="server">
                <div class="flex justify-end mt-3">
                  <asp:LinkButton ID="lbReply" runat="server"
                    CssClass="bp !py-2 !px-4 !text-xs inline-flex items-center gap-1.5"
                    CommandName="OpenReply">
                    <i class="fas fa-reply"></i> Write Reply
                  </asp:LinkButton>
                </div>
              </asp:Panel>

            </div>
          </ItemTemplate>
        </asp:Repeater>
      </div>
    </div>

    <!-- RIGHT SIDEBAR -->
    <div class="space-y-4 fd">

      <!-- Rating Breakdown -->
      <div class="card">
        <div class="flex items-center gap-2 mb-4">
          <div style="width:30px;height:30px;border-radius:9px;background:#E8F0F8;
               border:1px solid #B8D0E4;display:flex;align-items:center;justify-content:center">
            <i class="fas fa-chart-bar text-xs" style="color:var(--c1)"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Rating Breakdown</h4>
        </div>
        <div class="space-y-2.5">
          <asp:Repeater ID="rptBreakdown" runat="server" OnItemDataBound="rptBreakdown_Bound">
            <ItemTemplate>
              <div class="flex items-center gap-2">
                <span class="text-xs font-semibold w-4 text-right" style="color:var(--c1)">
                  <%# Eval("Star") %>
                </span>
                <i class="fas fa-star text-xs" style="color:#F59E0B"></i>
                <div class="bar-bg flex-1">
                  <asp:Label ID="lblBar" runat="server" CssClass="bar-fill" style="display:block"/>
                </div>
                <span class="text-xs w-5 text-right" style="color:var(--txt3)">
                  <asp:Label ID="lblBarCount" runat="server"/>
                </span>
              </div>
            </ItemTemplate>
          </asp:Repeater>
        </div>
        <div class="dvd"></div>
        <div class="flex items-center justify-between">
          <div>
            <p class="fs text-3xl font-bold" style="color:var(--c1)">
              <asp:Label ID="lblOverallScore" runat="server" Text="0.0"/>
            </p>
            <div id="overallStars" class="stars mt-1"></div>
          </div>
          <div class="text-right">
            <p class="text-sm font-semibold" style="color:var(--c1)">
              <asp:Label ID="lblTotalCount" runat="server" Text="0"/> reviews
            </p>
            <p class="text-xs" style="color:var(--txt3)">from verified students</p>
          </div>
        </div>
      </div>

      <!-- Response Rate -->
      <div class="card">
        <div class="flex items-center gap-2 mb-4">
          <div style="width:30px;height:30px;border-radius:9px;background:#E8F8EF;
               border:1px solid #A3D9B8;display:flex;align-items:center;justify-content:center">
            <i class="fas fa-reply text-xs" style="color:#1B6B3A"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Response Rate</h4>
        </div>
        <div class="text-center py-2">
          <p class="fs text-4xl font-bold" style="color:var(--c1)">
            <asp:Label ID="lblResponseRate" runat="server" Text="0"/>%
          </p>
          <p class="text-xs mt-1" style="color:var(--txt3)">of reviews replied</p>
          <div style="background:var(--bgs);border-radius:99px;height:8px;margin-top:10px;overflow:hidden">
            <asp:Label ID="lblRateBar" runat="server"
              style="display:block;height:8px;border-radius:99px;
                     background:linear-gradient(90deg,#234C6A,#456882);
                     transition:width .6s ease"/>
          </div>
        </div>
      </div>

      <!-- Tips -->
      <div class="card">
        <div class="flex items-center gap-2 mb-4">
          <div style="width:30px;height:30px;border-radius:9px;background:#FFF3E0;
               border:1px solid #F9C56A;display:flex;align-items:center;justify-content:center">
            <i class="fas fa-lightbulb text-xs" style="color:#B45309"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Reply Tips</h4>
        </div>
        <ul class="space-y-2.5">
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Thank the student for their feedback
          </li>
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Address specific points they mentioned
          </li>
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Keep replies professional and positive
          </li>
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Respond within 48 hours for best impact
          </li>
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            High response rate boosts your profile
          </li>
        </ul>
      </div>

    </div>
  </div>
</div>
</form>
<!-- END FORM -->

<script>
function flt(btn,type){
  document.querySelectorAll('.ftab').forEach(function(b){b.classList.remove('on');});
  btn.classList.add('on');
  document.querySelectorAll('.rv-card').forEach(function(c){
    var r=parseInt(c.getAttribute('data-rating'));
    var rep=c.getAttribute('data-replied');
    var show=true;
    if(type==='5')       show=r===5;
    else if(type==='4')  show=r===4;
    else if(type==='3')  show=r===3;
    else if(type==='low')show=r<=2;
    else if(type==='pending') show=rep==='0';
    c.style.display=show?'':'none';
  });
}
function searchReviews(q){
  q=q.toLowerCase().trim();
  document.querySelectorAll('.rv-card').forEach(function(c){
    var txt=c.getAttribute('data-text')||'';
    c.style.display=(!q||txt.includes(q))?'':'none';
  });
}
function sortReviews(val){
  var list=document.getElementById('reviewsList');
  var cards=Array.from(list.querySelectorAll('.rv-card'));
  cards.sort(function(a,b){
    if(val==='highest') return parseInt(b.getAttribute('data-rating'))-parseInt(a.getAttribute('data-rating'));
    if(val==='lowest')  return parseInt(a.getAttribute('data-rating'))-parseInt(b.getAttribute('data-rating'));
    if(val==='oldest')  return new Date(a.getAttribute('data-date'))-new Date(b.getAttribute('data-date'));
    return new Date(b.getAttribute('data-date'))-new Date(a.getAttribute('data-date'));
  });
  cards.forEach(function(c){list.appendChild(c);});
}
function openReplyModal(reviewId,studentName,rating,reviewText){
  document.getElementById('<%= hdnReviewId.ClientID %>').value=reviewId;
  document.getElementById('modalStudentName').textContent=studentName;
  document.getElementById('modalReviewText').textContent=reviewText;
  document.getElementById('modalAvatar').textContent=studentName.charAt(0).toUpperCase();
  document.getElementById('txtReplyModal').value='';
  document.getElementById('eReply').classList.remove('on');
  buildModalStars(rating);
  document.getElementById('replyModal').style.display='flex';
}
function openEditModal(reviewId,existingReply,studentName,rating,reviewText){
  document.getElementById('<%= hdnReviewId.ClientID %>').value=reviewId;
  document.getElementById('modalStudentName').textContent=studentName;
  document.getElementById('modalReviewText').textContent=reviewText;
  document.getElementById('modalAvatar').textContent=studentName.charAt(0).toUpperCase();
  document.getElementById('txtReplyModal').value=existingReply;
  document.getElementById('eReply').classList.remove('on');
  buildModalStars(rating);
  document.getElementById('replyModal').style.display='flex';
}
function buildModalStars(rating){
  var el=document.getElementById('modalStars');
  el.innerHTML='';
  for(var i=1;i<=5;i++){
    var s=document.createElement('span');
    s.className=i<=rating?'star-f':'star-e';
    s.textContent='★';
    el.appendChild(s);
  }
}
function closeModal(){
  document.getElementById('replyModal').style.display='none';
}
function submitReply(){
  var txt=document.getElementById('txtReplyModal').value.trim();
  var eEl=document.getElementById('eReply');
  if(!txt||txt.length<10){eEl.classList.add('on');return false;}
  eEl.classList.remove('on');
  document.getElementById('<%= hdnReplyText.ClientID %>').value=txt;
  return true;
}
function shT(msg,t){
  var el=document.getElementById('toastEl');
  var ic=document.getElementById('toastIco');
  document.getElementById('toastTxt').textContent=msg;
  el.className='toast '+(t==='ok'?'tok':'ter');
  ic.className=t==='ok'?'fas fa-check-circle text-green-500 text-lg':'fas fa-times-circle text-red-500 text-lg';
  el.classList.add('sh');
  setTimeout(function(){el.classList.remove('sh');},3200);
}
function buildAvgStars(avg){
  ['avgStars','overallStars'].forEach(function(id){
    var el=document.getElementById(id);
    if(!el)return;
    el.innerHTML='';
    for(var i=1;i<=5;i++){
      var s=document.createElement('span');
      s.className=i<=Math.round(avg)?'star-f':'star-e';
      s.textContent='★';
      el.appendChild(s);
    }
  });
}
(function(){
  var avgEl=document.getElementById('<%= lblAvgRating.ClientID %>');
        if (avgEl) { buildAvgStars(parseFloat(avgEl.textContent) || 0); }
    })();
</script>
</body>
</html>