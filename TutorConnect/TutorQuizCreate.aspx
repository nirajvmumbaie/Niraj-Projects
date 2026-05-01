<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="TutorQuizCreate.aspx.cs"
    Inherits="TutorConnect.TutorQuizCreate" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorConnect — Create Quiz</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
<script src="https://cdn.jsdelivr.net/npm/canvas-confetti@1.6.0/dist/confetti.browser.min.js"></script>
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

/* CARD */
.card{background:var(--card);border:1px solid var(--border);border-radius:18px;
  padding:24px;box-shadow:0 2px 16px rgba(27,60,83,.06);transition:all .3s;}

/* INPUT */
.inp{width:100%;background:#fff;border:1.5px solid var(--border);
  border-radius:11px;padding:11px 14px;font-size:.88rem;color:var(--txt);
  outline:none;transition:all .3s;font-family:'DM Sans',sans-serif;}
.inp:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.inp::placeholder{color:var(--txt3);}
.inp-icon{position:absolute;left:13px;top:50%;transform:translateY(-50%);
  color:var(--c3);font-size:.82rem;pointer-events:none;}
.inp-wrap{position:relative;}
.inp-padded{padding-left:38px;}

/* LABEL */
.lbl{font-size:.74rem;font-weight:600;color:var(--txt2);
  text-transform:uppercase;letter-spacing:.05em;margin-bottom:5px;display:block;}

/* SECTION HEADING */
.sec-head{display:flex;align-items:center;gap:10px;margin-bottom:18px;
  padding-bottom:14px;border-bottom:1px solid var(--border);}
.sec-icon{width:34px;height:34px;border-radius:10px;display:flex;
  align-items:center;justify-content:center;flex-shrink:0;}

/* BUTTONS */
.btn-primary{background:linear-gradient(135deg,var(--c2),var(--c1));color:#fff;
  border:none;border-radius:11px;padding:11px 24px;font-size:.88rem;font-weight:600;
  cursor:pointer;transition:all .2s;display:inline-flex;align-items:center;gap:7px;
  font-family:'DM Sans',sans-serif;}
.btn-primary:hover{opacity:.88;transform:translateY(-1px);}
.btn-primary:disabled{opacity:.5;cursor:not-allowed;transform:none;}
.btn-success{background:linear-gradient(135deg,#065F46,#10B981);color:#fff;
  border:none;border-radius:11px;padding:11px 24px;font-size:.88rem;font-weight:600;
  cursor:pointer;transition:all .2s;display:inline-flex;align-items:center;gap:7px;
  font-family:'DM Sans',sans-serif;}
.btn-success:hover{opacity:.88;transform:translateY(-1px);}
.btn-ghost{background:transparent;color:var(--txt2);
  border:1.5px solid var(--border);border-radius:11px;padding:11px 20px;
  font-size:.85rem;font-weight:500;cursor:pointer;transition:all .2s;
  text-decoration:none;display:inline-flex;align-items:center;gap:6px;}
.btn-ghost:hover{border-color:var(--c3);color:var(--c1);}

/* OPTION BADGE */
.opt-badge{display:inline-flex;align-items:center;justify-content:center;
  width:26px;height:26px;border-radius:8px;font-size:.75rem;font-weight:700;
  flex-shrink:0;font-family:'Sora',sans-serif;}

/* PROGRESS */
.progress-track{background:var(--bgs);border-radius:99px;height:8px;
  overflow:hidden;border:1px solid var(--border);}
.progress-fill{height:100%;border-radius:99px;
  background:linear-gradient(90deg,var(--c2),var(--c3));
  transition:width .5s ease;}

/* QUESTION ITEM */
.q-item{background:var(--bgs);border:1px solid var(--border);border-radius:14px;
  padding:16px;margin-bottom:10px;transition:all .2s;}
.q-item:hover{border-color:var(--c3);}

/* SELECT */
.sel{width:100%;background:#fff;border:1.5px solid var(--border);
  border-radius:11px;padding:11px 14px;font-size:.88rem;color:var(--txt);
  outline:none;transition:all .3s;appearance:none;cursor:pointer;
  background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%23456882' stroke-width='2'%3E%3Cpath d='M6 9l6 6 6-6'/%3E%3C/svg%3E");
  background-repeat:no-repeat;background-position:right 12px center;}
.sel:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}

/* PULSE */
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}

/* FADE */
.fa{animation:fu .45s ease;}
.fd{animation:fu .45s ease .1s both;}
@keyframes fu{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}

/* SUCCESS */
.success-wrap{text-align:center;padding:48px 20px;}

/* DISABLED INPUT */
.inp:disabled,.inp[readonly]{background:var(--bgs);color:var(--txt3);cursor:not-allowed;}

::-webkit-scrollbar{width:5px;}
::-webkit-scrollbar-thumb{background:rgba(69,104,130,.3);border-radius:4px;}
</style>
</head>

<body>
<div class="orb1"></div>
<div class="orb2"></div>

<form id="frmCreate" runat="server">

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
      <a href="TutorQuiz.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-trophy"></i>
        <span class="hidden sm:inline">Leaderboard</span>
      </a>
      <a href="TutorBookings.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-calendar-days"></i>
        <span class="hidden sm:inline">Bookings</span>
      </a>
      <div style="width:1px;height:18px;background:var(--border)"></div>
      <div style="background:var(--bgs);border:1.5px solid var(--border)"
           class="w-8 h-8 rounded-full flex items-center justify-center">
        <i class="fas fa-user text-xs" style="color:var(--c2)"></i>
      </div>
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
      Create New <span style="color:var(--c3)">Quiz</span>
    </h1>
    <p style="color:var(--txt3)" class="text-sm">
      Set quiz details, add questions and publish for your students.
    </p>
  </div>

  <!-- SUCCESS PANEL -->
  <asp:Panel ID="pnlQuizCompleted" runat="server" Visible="false">
    <div class="card fa">
      <div class="success-wrap">
        <div style="width:72px;height:72px;border-radius:20px;background:#D1FAE5;
             border:1.5px solid #A7F3D0;display:flex;align-items:center;
             justify-content:center;margin:0 auto 18px;font-size:2rem;">
          <i class="fas fa-circle-check" style="color:#065F46"></i>
        </div>
        <h2 class="fs text-2xl font-bold mb-3" style="color:var(--c1)">
          Quiz Created Successfully!
        </h2>
        <p class="text-sm mb-6" style="color:var(--txt3);max-width:420px;margin-left:auto;margin-right:auto;">
          <asp:Label ID="lblCompletedQuizInfo" runat="server" />
        </p>
        <div class="flex gap-3 justify-center flex-wrap">
          <asp:Button ID="btnBackDashboard" runat="server"
            Text="Back to Dashboard"
            PostBackUrl="TutorDashboard.aspx"
            CssClass="btn-primary" />
          <a href="TutorQuiz.aspx" class="btn-ghost">
            <i class="fas fa-trophy"></i> View Leaderboard
          </a>
        </div>
      </div>
    </div>
  </asp:Panel>

  <!-- MAIN CONTENT (hidden when quiz completed) -->
  <asp:Panel ID="pnlMain" runat="server">
  <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

    <!-- LEFT: FORM -->
    <div class="lg:col-span-2 flex flex-col gap-5 fa">

      <!-- STEP 1: Quiz Info -->
      <div class="card">
        <div class="sec-head">
          <div class="sec-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
            <i class="fas fa-circle-info" style="color:var(--c1);font-size:.82rem"></i>
          </div>
          <div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">
              Step 1 — Quiz Details
            </h4>
            <p class="text-xs" style="color:var(--txt3)">
              Set the title, question count and time limit
            </p>
          </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-5">
          <div class="md:col-span-3">
            <label class="lbl">Quiz Title</label>
            <div class="inp-wrap">
              <i class="fas fa-pen inp-icon"></i>
              <asp:TextBox ID="txtTitle" runat="server"
                CssClass="inp inp-padded"
                placeholder="e.g. Chapter 5 — Algebra Quiz" />
            </div>
          </div>
          <div>
            <label class="lbl">No. of Questions</label>
            <div class="inp-wrap">
              <i class="fas fa-list-ol inp-icon"></i>
              <asp:TextBox ID="txtNumberOfQuestions" runat="server"
                CssClass="inp inp-padded" placeholder="e.g. 10" />
            </div>
          </div>
          <div>
            <label class="lbl">Time Limit (mins)</label>
            <div class="inp-wrap">
              <i class="fas fa-clock inp-icon"></i>
              <asp:TextBox ID="txtTimeLimit" runat="server"
                CssClass="inp inp-padded" placeholder="e.g. 30" />
            </div>
          </div>
          <div style="display:flex;align-items:flex-end;">
            <asp:Button ID="btnCreateQuiz" runat="server"
              Text="Create Quiz"
              OnClick="btnCreateQuiz_Click"
              CssClass="btn-primary w-full"
              style="justify-content:center;" />
          </div>
        </div>

        <!-- Error / info message -->
        <asp:Panel ID="pnlMsg" runat="server" Visible="false">
          <div style="background:#FEE2E2;border:1px solid #FECACA;border-radius:10px;
               padding:10px 14px;display:flex;align-items:center;gap:9px;
               font-size:.82rem;color:#991B1B;">
            <i class="fas fa-circle-exclamation flex-shrink-0"></i>
            <asp:Label ID="lblMessage" runat="server" />
          </div>
        </asp:Panel>
      </div>

      <!-- STEP 2: Questions Panel -->
      <asp:Panel ID="pnlQuestions" runat="server" Visible="false">
      <div class="card fd">
        <div class="sec-head">
          <div class="sec-icon" style="background:#EEF2FF;border:1px solid #C7D2FE;">
            <i class="fas fa-circle-question" style="color:#3730A3;font-size:.82rem"></i>
          </div>
          <div style="flex:1;">
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">
              Step 2 — Add Questions
            </h4>
            <div class="flex items-center justify-between mt-1">
              <asp:Label ID="lblProgressText" runat="server"
                style="font-size:.75rem;color:var(--txt3);font-weight:600;" />
            </div>
          </div>
        </div>

        <!-- Progress bar -->
        <div class="progress-track mb-6">
          <div id="progressBar" runat="server" class="progress-fill" style="width:0%"></div>
        </div>

        <!-- Question text -->
        <div class="mb-4">
          <label class="lbl">Question Text</label>
          <asp:TextBox ID="txtQuestionText" runat="server"
            TextMode="MultiLine" Rows="3"
            CssClass="inp" placeholder="Type your question here..." />
        </div>

        <!-- Options grid -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
          <div>
            <label class="lbl">
              <span class="opt-badge" style="background:#DBEAFE;color:#1D4ED8;">A</span>
              &nbsp;Option A
            </label>
            <asp:TextBox ID="txtOptionA" runat="server" CssClass="inp"
              placeholder="Option A" />
          </div>
          <div>
            <label class="lbl">
              <span class="opt-badge" style="background:#D1FAE5;color:#065F46;">B</span>
              &nbsp;Option B
            </label>
            <asp:TextBox ID="txtOptionB" runat="server" CssClass="inp"
              placeholder="Option B" />
          </div>
          <div>
            <label class="lbl">
              <span class="opt-badge" style="background:#FEF3C7;color:#B45309;">C</span>
              &nbsp;Option C
            </label>
            <asp:TextBox ID="txtOptionC" runat="server" CssClass="inp"
              placeholder="Option C" />
          </div>
          <div>
            <label class="lbl">
              <span class="opt-badge" style="background:#FEE2E2;color:#991B1B;">D</span>
              &nbsp;Option D
            </label>
            <asp:TextBox ID="txtOptionD" runat="server" CssClass="inp"
              placeholder="Option D" />
          </div>
        </div>

        <!-- Correct answer -->
        <div class="mb-5">
          <label class="lbl">Correct Answer</label>
          <asp:DropDownList ID="ddlCorrectAnswer" runat="server" CssClass="sel">
            <asp:ListItem Value="A">&#9733; Option A</asp:ListItem>
            <asp:ListItem Value="B">&#9733; Option B</asp:ListItem>
            <asp:ListItem Value="C">&#9733; Option C</asp:ListItem>
            <asp:ListItem Value="D">&#9733; Option D</asp:ListItem>
          </asp:DropDownList>
        </div>

        <!-- Question message -->
        <asp:Panel ID="pnlQMsg" runat="server" Visible="false">
          <div style="background:#FEF3C7;border:1px solid #FDE68A;border-radius:10px;
               padding:10px 14px;display:flex;align-items:center;gap:9px;
               font-size:.82rem;color:#B45309;margin-bottom:14px;">
            <i class="fas fa-triangle-exclamation flex-shrink-0"></i>
            <asp:Label ID="lblQuestionMsg" runat="server" />
          </div>
        </asp:Panel>

        <!-- Add + Finish buttons -->
        <div style="display:flex;gap:10px;flex-wrap:wrap;">
          <asp:Button ID="btnAddQuestion" runat="server"
            Text="Add Question"
            OnClick="btnAddQuestion_Click"
            CssClass="btn-primary" />
          <asp:Button ID="btnFinishQuiz" runat="server"
            Text="Finish &amp; Publish Quiz"
            Visible="false"
            OnClick="btnFinishQuiz_Click"
            CssClass="btn-success" />
        </div>
      </div>
      </asp:Panel>

      <!-- ADDED QUESTIONS LIST -->
      <asp:Panel ID="pnlQList" runat="server" Visible="false">
      <div class="card fd">
        <div class="sec-head">
          <div class="sec-icon" style="background:#D1FAE5;border:1px solid #A7F3D0;">
            <i class="fas fa-list-check" style="color:#065F46;font-size:.82rem"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">
            Added Questions
          </h4>
        </div>
        <asp:Repeater ID="rptQuestions" runat="server">
          <ItemTemplate>
            <div class="q-item">
              <div class="flex items-start gap-3">
                <div style="width:28px;height:28px;border-radius:8px;
                     background:linear-gradient(135deg,var(--c2),var(--c3));
                     display:flex;align-items:center;justify-content:center;
                     color:#fff;font-size:.75rem;font-weight:700;flex-shrink:0;
                     font-family:'Sora',sans-serif;">
                  <%# Container.ItemIndex + 1 %>
                </div>
                <div style="flex:1;min-width:0;">
                  <p class="font-semibold text-sm mb-2" style="color:var(--c1);">
                    <%# Eval("QuestionText") %>
                  </p>
                  <div style="display:grid;grid-template-columns:1fr 1fr;gap:6px;">
                    <span style="background:#DBEAFE;color:#1D4ED8;border-radius:7px;
                          padding:4px 10px;font-size:.74rem;font-weight:600;">
                      A: <%# Eval("OptionA") %>
                    </span>
                    <span style="background:#D1FAE5;color:#065F46;border-radius:7px;
                          padding:4px 10px;font-size:.74rem;font-weight:600;">
                      B: <%# Eval("OptionB") %>
                    </span>
                    <span style="background:#FEF3C7;color:#B45309;border-radius:7px;
                          padding:4px 10px;font-size:.74rem;font-weight:600;">
                      C: <%# Eval("OptionC") %>
                    </span>
                    <span style="background:#FEE2E2;color:#991B1B;border-radius:7px;
                          padding:4px 10px;font-size:.74rem;font-weight:600;">
                      D: <%# Eval("OptionD") %>
                    </span>
                  </div>
                  <div style="margin-top:8px;">
                    <span style="background:#D1FAE5;border:1px solid #A7F3D0;
                          color:#065F46;border-radius:20px;padding:3px 10px;
                          font-size:.72rem;font-weight:700;">
                      <i class="fas fa-check mr-1"></i>
                      Correct: <%# Eval("CorrectAnswer") %>
                    </span>
                  </div>
                </div>
              </div>
            </div>
          </ItemTemplate>
        </asp:Repeater>
      </div>
      </asp:Panel>

    </div>

    <!-- RIGHT SIDEBAR -->
    <div class="flex flex-col gap-5 fd">

      <!-- Quiz Preview Card -->
      <div class="card">
        <div class="sec-head" style="margin-bottom:14px;">
          <div class="sec-icon" style="background:#EEF2FF;border:1px solid #C7D2FE;">
            <i class="fas fa-eye" style="color:#3730A3;font-size:.8rem"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Live Preview</h4>
        </div>
        <div style="display:flex;flex-direction:column;gap:8px;">
          <div style="background:var(--bgs);border:1px solid var(--border);
               border-radius:11px;padding:12px 14px;">
            <p class="text-xs" style="color:var(--txt3);margin-bottom:3px;">
              <i class="fas fa-pen mr-1"></i>Title
            </p>
            <p class="font-semibold text-sm" style="color:var(--c1)" id="previewTitle">
              <asp:Label ID="lblPreviewTitle" runat="server" Text="—" />
            </p>
          </div>
          <div style="background:var(--bgs);border:1px solid var(--border);
               border-radius:11px;padding:12px 14px;">
            <p class="text-xs" style="color:var(--txt3);margin-bottom:3px;">
              <i class="fas fa-list-ol mr-1"></i>Questions
            </p>
            <p class="font-semibold text-sm" style="color:var(--c1)">
              <asp:Label ID="lblPreviewQ" runat="server" Text="—" />
            </p>
          </div>
          <div style="background:var(--bgs);border:1px solid var(--border);
               border-radius:11px;padding:12px 14px;">
            <p class="text-xs" style="color:var(--txt3);margin-bottom:3px;">
              <i class="fas fa-clock mr-1"></i>Time Limit
            </p>
            <p class="font-semibold text-sm" style="color:var(--c1)">
              <asp:Label ID="lblPreviewTime" runat="server" Text="—" />
            </p>
          </div>
          <div style="background:var(--bgs);border:1px solid var(--border);
               border-radius:11px;padding:12px 14px;">
            <p class="text-xs" style="color:var(--txt3);margin-bottom:3px;">
              <i class="fas fa-circle-dot mr-1"></i>Status
            </p>
            <asp:Label ID="lblPreviewStatus" runat="server"
              style="display:inline-flex;align-items:center;gap:5px;
                     background:#FEF3C7;color:#B45309;border:1px solid #FDE68A;
                     border-radius:20px;padding:3px 10px;
                     font-size:.72rem;font-weight:700;"
              Text="Not Created" />
          </div>
        </div>
      </div>

      <!-- Tips -->
      <div class="card">
        <div class="sec-head" style="margin-bottom:12px;">
          <div class="sec-icon" style="background:#FEF3C7;border:1px solid #FDE68A;">
            <i class="fas fa-lightbulb" style="color:#B45309;font-size:.8rem"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Tips</h4>
        </div>
        <ul style="display:flex;flex-direction:column;gap:9px;">
          <li style="display:flex;align-items:flex-start;gap:8px;
              font-size:.76rem;color:var(--txt2);">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0"
               style="color:var(--c3)"></i>
            Set a sensible time limit (1–2 min per question)
          </li>
          <li style="display:flex;align-items:flex-start;gap:8px;
              font-size:.76rem;color:var(--txt2);">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0"
               style="color:var(--c3)"></i>
            All 4 options are required before submitting
          </li>
          <li style="display:flex;align-items:flex-start;gap:8px;
              font-size:.76rem;color:var(--txt2);">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0"
               style="color:var(--c3)"></i>
            Quiz is saved as Draft until you finish
          </li>
          <li style="display:flex;align-items:flex-start;gap:8px;
              font-size:.76rem;color:var(--txt2);">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0"
               style="color:var(--c3)"></i>
            Students see the quiz once it is published
          </li>
        </ul>
      </div>

    </div>
  </div>
  </asp:Panel>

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
    function launchConfetti() {
        confetti({ particleCount: 180, spread: 100, origin: { y: 0.55 } });
        setTimeout(function () {
            confetti({ particleCount: 80, spread: 70, origin: { y: 0.4 } });
        }, 600);
    }
</script>
</body>
</html>