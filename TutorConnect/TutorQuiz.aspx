<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TutorQuiz.aspx.cs" Inherits="TutorConnect.TutorQuiz" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorConnect — Quiz Leaderboard</title>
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
.podium-wrap{display:flex;align-items:flex-end;justify-content:center;gap:12px;padding:20px 0 0;}
.pod{display:flex;flex-direction:column;align-items:center;gap:8px;flex:1;max-width:160px;}
.pod-av{border-radius:50%;display:flex;align-items:center;justify-content:center;
  color:#fff;font-weight:700;font-family:'Sora',sans-serif;flex-shrink:0;
  border:3px solid #fff;box-shadow:0 4px 14px rgba(27,60,83,.18);}
.pod-av.gold  {background:linear-gradient(135deg,#F59E0B,#D97706);width:62px;height:62px;font-size:1.1rem;}
.pod-av.silver{background:linear-gradient(135deg,#94A3B8,#64748B);width:52px;height:52px;font-size:.95rem;}
.pod-av.bronze{background:linear-gradient(135deg,#CD7C4A,#A0522D);width:52px;height:52px;font-size:.95rem;}
.pod-block{width:100%;border-radius:12px 12px 0 0;display:flex;flex-direction:column;
  align-items:center;justify-content:center;padding:12px 8px;min-height:60px;}
.pod-block.gold  {background:linear-gradient(180deg,#FEF3C7,#FDE68A);border:1.5px solid #F59E0B;min-height:90px;}
.pod-block.silver{background:linear-gradient(180deg,#F1F5F9,#E2E8F0);border:1.5px solid #94A3B8;}
.pod-block.bronze{background:linear-gradient(180deg,#FDF4EE,#FAE5D3);border:1.5px solid #CD7C4A;}
.medal{font-size:1.6rem;line-height:1;}
.tbl-wrap{overflow-x:auto;border-radius:14px;border:1px solid var(--border);
  box-shadow:0 2px 12px rgba(27,60,83,.05);}
table{width:100%;border-collapse:collapse;background:var(--card);}
thead tr{background:linear-gradient(135deg,var(--c2),var(--c1));}
thead th{padding:13px 16px;text-align:left;color:#fff;font-size:.78rem;
  font-weight:600;letter-spacing:.07em;text-transform:uppercase;white-space:nowrap;}
thead th:first-child{border-radius:14px 0 0 0;}
thead th:last-child {border-radius:0 14px 0 0;}
tbody tr{border-bottom:1px solid var(--border);transition:all .25s;}
tbody tr:last-child{border-bottom:none;}
tbody tr:hover{background:var(--bgs);}
tbody td{padding:13px 16px;font-size:.88rem;color:var(--txt2);vertical-align:middle;}
tbody tr.top1 td{background:#FFFBEB;}
tbody tr.top2 td{background:#F8FAFC;}
tbody tr.top3 td{background:#FDF8F4;}
.rank-badge{width:30px;height:30px;border-radius:50%;display:inline-flex;align-items:center;
  justify-content:center;font-weight:700;font-size:.78rem;font-family:'Sora',sans-serif;flex-shrink:0;}
.rank-1{background:linear-gradient(135deg,#F59E0B,#D97706);color:#fff;box-shadow:0 2px 8px rgba(245,158,11,.35);}
.rank-2{background:linear-gradient(135deg,#94A3B8,#64748B);color:#fff;box-shadow:0 2px 8px rgba(100,116,139,.25);}
.rank-3{background:linear-gradient(135deg,#CD7C4A,#A0522D);color:#fff;box-shadow:0 2px 8px rgba(160,82,45,.25);}
.rank-n{background:var(--bgs);color:var(--txt2);border:1px solid var(--border);}
.score-bar-bg{background:var(--bgs);border-radius:99px;height:6px;width:80px;
  display:inline-block;vertical-align:middle;margin-left:6px;}
.score-bar-fill{height:6px;border-radius:99px;
  background:linear-gradient(90deg,var(--c2),var(--c3));}
.av-sm{width:34px;height:34px;border-radius:50%;
  background:linear-gradient(135deg,var(--c2),var(--c3));
  display:inline-flex;align-items:center;justify-content:center;
  color:#fff;font-weight:700;font-size:.82rem;flex-shrink:0;}
.bdg{display:inline-flex;align-items:center;gap:4px;padding:3px 10px;
  border-radius:20px;font-size:.7rem;font-weight:600;white-space:nowrap;}
.b-yes {background:#E8F8EF;color:#1B6B3A;border:1px solid #A3D9B8;}
.b-no  {background:#FEE8E8;color:#C62828;border:1px solid #F5A5A5;}
.b-best{background:#EEF2FF;color:#3730A3;border:1px solid #C7D2FE;}
.sel{background:#fff;border:1.5px solid var(--border);color:var(--txt);
  border-radius:11px;padding:9px 34px 9px 12px;font-size:.85rem;outline:none;
  cursor:pointer;transition:all .3s;appearance:none;
  background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%23456882' stroke-width='2'%3E%3Cpath d='M6 9l6 6 6-6'/%3E%3C/svg%3E");
  background-repeat:no-repeat;background-position:right 10px center;}
.sel:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.search-wrap{position:relative;}
.search-wrap i{position:absolute;left:12px;top:50%;transform:translateY(-50%);
  color:var(--c3);font-size:.82rem;pointer-events:none;}
.search-inp{background:#fff;border:1.5px solid var(--border);color:var(--txt);
  border-radius:11px;padding:9px 14px 9px 36px;font-size:.85rem;
  outline:none;transition:all .3s;width:100%;}
.search-inp:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.search-inp::placeholder{color:var(--txt3);}
.fa{animation:fu .45s ease;}
.fd{animation:fu .45s ease .15s both;}
@keyframes fu{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}
.empty{background:var(--card);border:1.5px dashed var(--border);
  border-radius:18px;padding:56px;text-align:center;}
.dvd{height:1px;background:var(--border);margin:14px 0;}
::-webkit-scrollbar{width:5px;height:5px;}
::-webkit-scrollbar-thumb{background:rgba(69,104,130,.3);border-radius:4px;}
</style>
</head>
<body>
<div class="orb1"></div><div class="orb2"></div>

<form id="form1" runat="server">
<asp:ScriptManager ID="sm1" runat="server"/>

<nav>
  <div class="max-w-6xl mx-auto px-4 py-3 flex items-center justify-between">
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
      <a href="TutorLogin.aspx" onclick="return confirm('Logout?')"
         style="color:var(--txt3);font-size:.8rem;text-decoration:none;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt3)'">
        <i class="fas fa-sign-out-alt mr-1"></i>Logout
      </a>
    </div>
  </div>
</nav>

<div class="max-w-6xl mx-auto px-4 py-8 relative z-10">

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
      Quiz <span style="color:var(--c3)">Leaderboard</span>
    </h1>
    <p style="color:var(--txt3)" class="text-sm">
      Student best scores ranked by quiz performance.
    </p>
  </div>

  <div class="grid grid-cols-2 sm:grid-cols-4 gap-4 mb-7 fa">
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#E8F0F8;
           border:1px solid #B8D0E4;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-users" style="color:var(--c1);font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:var(--c1)">
        <asp:Label ID="lblTotalStudents" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Students</p>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#E8F8EF;
           border:1px solid #A3D9B8;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-check-circle" style="color:#1B6B3A;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#1B6B3A">
        <asp:Label ID="lblTotalAttempts" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Attempts</p>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#FFF3E0;
           border:1px solid #F9C56A;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-trophy" style="color:#B45309;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#B45309">
        <asp:Label ID="lblAvgScore" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Avg Score</p>
    </div>
    <div class="stat-card">
      <div style="width:40px;height:40px;border-radius:12px;background:#EEF2FF;
           border:1px solid #C7D2FE;display:flex;align-items:center;
           justify-content:center;margin:0 auto 10px">
        <i class="fas fa-bolt" style="color:#3730A3;font-size:.9rem"></i>
      </div>
      <p class="fs text-3xl font-bold" style="color:#3730A3">
        <asp:Label ID="lblTopScore" runat="server" Text="0"/>
      </p>
      <p class="text-xs mt-1" style="color:var(--txt3)">Top Score</p>
    </div>
  </div>

  <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

    <div class="lg:col-span-2 space-y-5 fa">

      <asp:Panel ID="pnlPodium" runat="server">
        <div class="card !p-5">
          <div class="flex items-center gap-2 mb-1">
            <div style="width:30px;height:30px;border-radius:9px;background:#FFF3E0;
                 border:1px solid #F9C56A;display:flex;align-items:center;justify-content:center">
              <i class="fas fa-trophy text-xs" style="color:#B45309"></i>
            </div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">Top Performers</h4>
          </div>
          <div class="podium-wrap">
            <div class="pod">
              <div class="pod-av silver" id="pod2av">—</div>
              <p class="text-xs font-semibold text-center truncate w-full"
                 style="color:var(--c1);max-width:130px" id="pod2name">—</p>
              <p class="text-xs text-center" style="color:var(--txt3)" id="pod2score">—</p>
              <div class="pod-block silver w-full">
                <span class="medal">🥈</span>
                <span class="text-xs font-bold mt-1" style="color:#64748B">2nd</span>
              </div>
            </div>
            <div class="pod">
              <div class="pod-av gold" id="pod1av">—</div>
              <p class="text-xs font-semibold text-center truncate w-full"
                 style="color:var(--c1);max-width:130px" id="pod1name">—</p>
              <p class="text-xs text-center" style="color:var(--txt3)" id="pod1score">—</p>
              <div class="pod-block gold w-full">
                <span class="medal">🥇</span>
                <span class="text-xs font-bold mt-1" style="color:#D97706">1st</span>
              </div>
            </div>
            <div class="pod">
              <div class="pod-av bronze" id="pod3av">—</div>
              <p class="text-xs font-semibold text-center truncate w-full"
                 style="color:var(--c1);max-width:130px" id="pod3name">—</p>
              <p class="text-xs text-center" style="color:var(--txt3)" id="pod3score">—</p>
              <div class="pod-block bronze w-full">
                <span class="medal">🥉</span>
                <span class="text-xs font-bold mt-1" style="color:#A0522D">3rd</span>
              </div>
            </div>
          </div>
        </div>
      </asp:Panel>

      <div class="card !p-4">
        <div class="flex flex-wrap items-center gap-3">
          <div class="flex items-center gap-2">
            <i class="fas fa-filter text-xs" style="color:var(--c3)"></i>
            <asp:DropDownList ID="ddlQuiz" runat="server"
              AutoPostBack="true" CssClass="sel"
              OnSelectedIndexChanged="ddlQuiz_SelectedIndexChanged"/>
          </div>
          <div class="flex items-center gap-2">
            <i class="fas fa-sort text-xs" style="color:var(--c3)"></i>
            <asp:DropDownList ID="ddlSortBy" runat="server"
              AutoPostBack="true" CssClass="sel"
              OnSelectedIndexChanged="ddlSortBy_SelectedIndexChanged">
              <asp:ListItem Value="Marks_DESC">Marks (Highest)</asp:ListItem>
              <asp:ListItem Value="Marks_ASC">Marks (Lowest)</asp:ListItem>
              <asp:ListItem Value="Time_ASC">Fastest Time</asp:ListItem>
              <asp:ListItem Value="Date_DESC">Latest Attempt</asp:ListItem>
            </asp:DropDownList>
          </div>
          <div class="search-wrap flex-1 min-w-[160px]">
            <i class="fas fa-search"></i>
            <input type="text" class="search-inp" id="searchBox"
              placeholder="Search student..." oninput="searchTable(this.value)"/>
          </div>
        </div>
      </div>

      <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
        <div class="empty">
          <div style="width:64px;height:64px;border-radius:20px;background:var(--bgs);
               border:1.5px solid var(--border);display:flex;align-items:center;
               justify-content:center;margin:0 auto 16px">
            <i class="fas fa-trophy text-2xl" style="color:var(--c3)"></i>
          </div>
          <p class="fs font-semibold" style="color:var(--c1)">No attempts yet</p>
          <p style="color:var(--txt3)" class="text-sm mt-1">
            Student quiz results will appear here once they complete a quiz.
          </p>
        </div>
      </asp:Panel>

      <div class="tbl-wrap" id="tblWrap">
        <asp:GridView ID="gvLeaderboard" runat="server"
          AutoGenerateColumns="False"
          AllowPaging="true"
          PageSize="10"
          OnPageIndexChanging="gvLeaderboard_PageIndexChanging"
          OnRowDataBound="gvLeaderboard_RowDataBound"
          GridLines="None"
          CssClass="w-full">
          <Columns>
            <asp:TemplateField HeaderText="Rank">
              <ItemTemplate>
                <div class="flex items-center gap-2">
                  <asp:Label ID="lblRankBadge" runat="server"/>
                  <asp:Label ID="lblMedal"     runat="server"/>
                </div>
              </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Student">
              <ItemTemplate>
                <div class="flex items-center gap-2">
                  <asp:Label ID="lblAvatar" runat="server"/>
                  <div>
                    <p class="font-semibold text-sm" style="color:var(--c1)">
                      <%# Eval("FullName") %>
                    </p>
                    <p class="text-xs" style="color:var(--txt3)">
                      <%# Eval("QuizTitle") %>
                    </p>
                  </div>
                </div>
              </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Best Score">
              <ItemTemplate>
                <div class="flex items-center gap-1">
                  <span class="fs font-bold text-sm" style="color:var(--c1)">
                    <%# Eval("Marks") %>
                  </span>
                  <div class="score-bar-bg">
                    <asp:Label ID="lblScoreBar" runat="server"
                      CssClass="score-bar-fill" style="display:block"/>
                  </div>
                </div>
              </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Time (min)">
              <ItemTemplate>
                <span class="flex items-center gap-1">
                  <i class="fas fa-clock text-xs" style="color:var(--c3)"></i>
                  <%# Eval("TimeTakenMinutes") %>
                </span>
              </ItemTemplate>
            </asp:TemplateField>
            <asp:BoundField DataField="CompletionDate"
              HeaderText="Completed"
              DataFormatString="{0:dd MMM yyyy}"/>
            <asp:TemplateField HeaderText="In Time">
              <ItemTemplate>
                <asp:Label ID="lblInTime" runat="server"/>
              </ItemTemplate>
            </asp:TemplateField>
          </Columns>
          <PagerStyle HorizontalAlign="Center"/>
        </asp:GridView>
      </div>

    </div>

    <div class="space-y-4 fd">

      <div class="card">
        <div class="flex items-center gap-2 mb-4">
          <div style="width:30px;height:30px;border-radius:9px;background:#E8F0F8;
               border:1px solid #B8D0E4;display:flex;align-items:center;justify-content:center">
            <i class="fas fa-chart-bar text-xs" style="color:var(--c1)"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Score Ranges</h4>
        </div>
        <div class="space-y-2.5">
          <asp:Repeater ID="rptScoreRange" runat="server"
            OnItemDataBound="rptScoreRange_Bound">
            <ItemTemplate>
              <div class="flex items-center gap-2">
                <span class="text-xs font-medium w-16 flex-shrink-0"
                  style="color:var(--txt2)"><%# Eval("Range") %></span>
                <div style="background:var(--bgs);border-radius:99px;height:8px;flex:1;">
                  <asp:Label ID="lblRangeBar" runat="server"
                    style="display:block;height:8px;border-radius:99px;
                           background:linear-gradient(90deg,var(--c2),var(--c3));
                           transition:width .6s ease"/>
                </div>
                <span class="text-xs w-6 text-right flex-shrink-0"
                  style="color:var(--txt3)">
                  <asp:Label ID="lblRangeCnt" runat="server"/>
                </span>
              </div>
            </ItemTemplate>
          </asp:Repeater>
        </div>
      </div>

      <div class="card">
        <div class="flex items-center gap-2 mb-4">
          <div style="width:30px;height:30px;border-radius:9px;background:#E8F8EF;
               border:1px solid #A3D9B8;display:flex;align-items:center;justify-content:center">
            <i class="fas fa-list-ol text-xs" style="color:#1B6B3A"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Quizzes</h4>
        </div>
        <div class="space-y-2">
          <asp:Repeater ID="rptQuizStats" runat="server">
            <ItemTemplate>
              <div style="background:var(--bgs);border:1px solid var(--border);
                   border-radius:10px;padding:10px 12px;transition:all .3s"
                   onmouseover="this.style.borderColor='var(--c3)'"
                   onmouseout="this.style.borderColor='var(--border)'">
                <div class="flex items-center justify-between gap-2">
                  <p class="text-sm font-semibold truncate"
                     style="color:var(--c1);max-width:130px"><%# Eval("Title") %></p>
                  <span class="bdg b-best flex-shrink-0">
                    <%# Eval("AttemptCount") %> attempts
                  </span>
                </div>
                <p class="text-xs mt-1" style="color:var(--txt3)">
                  Avg: <strong style="color:var(--c2)"><%# Eval("AvgMarks") %></strong>
                  &nbsp;·&nbsp;
                  Top: <strong style="color:#B45309"><%# Eval("TopMarks") %></strong>
                </p>
              </div>
            </ItemTemplate>
          </asp:Repeater>
        </div>
      </div>

      <div class="card">
        <div class="flex items-center gap-2 mb-4">
          <div style="width:30px;height:30px;border-radius:9px;background:#FFF3E0;
               border:1px solid #F9C56A;display:flex;align-items:center;justify-content:center">
            <i class="fas fa-lightbulb text-xs" style="color:#B45309"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Quick Info</h4>
        </div>
        <ul class="space-y-2.5">
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Only each student's best score is shown
          </li>
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Filter by quiz to compare per-quiz scores
          </li>
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            Sort by marks, time or completion date
          </li>
          <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
            <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
            🥇🥈🥉 medals awarded to top 3 students
          </li>
        </ul>
      </div>

    </div>
  </div>
</div>
</form>

<script>
    function searchTable(q) {
        q = q.toLowerCase().trim();
        var rows = document.querySelectorAll('#tblWrap tbody tr');
        rows.forEach(function (row) {
            var txt = row.textContent.toLowerCase();
            row.style.display = (!q || txt.includes(q)) ? '' : 'none';
        });
    }
    (function () {
        var rows = document.querySelectorAll('#tblWrap tbody tr');
        var top = [];
        rows.forEach(function (row) {
            if (top.length >= 3) return;
            var cells = row.querySelectorAll('td');
            if (cells.length < 3) return;
            var nameEl = cells[1].querySelector('p');
            var scoreEl = cells[2].querySelector('span');
            if (nameEl && scoreEl) {
                top.push({
                    name: nameEl.textContent.trim(),
                    score: scoreEl.textContent.trim()
                });
            }
        });
        var map = [
            { idx: 1, id: 'pod2' },
            { idx: 0, id: 'pod1' },
            { idx: 2, id: 'pod3' }
        ];
        map.forEach(function (m) {
            var d = top[m.idx];
            if (!d) return;
            var av = document.getElementById(m.id + 'av');
            var nm = document.getElementById(m.id + 'name');
            var sc = document.getElementById(m.id + 'score');
            if (av) av.textContent = d.name.charAt(0).toUpperCase();
            if (nm) nm.textContent = d.name;
            if (sc) sc.textContent = d.score + ' pts';
        });
    })();
</script>
</body>
</html>