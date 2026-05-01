<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="TutorAssignment.aspx.cs"
    Inherits="TutorConnect.TutorAssignment" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorConnect — Assignments</title>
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
  padding:22px;box-shadow:0 2px 16px rgba(27,60,83,.06);}

/* INPUT */
.inp{width:100%;background:#fff;border:1.5px solid var(--border);
  border-radius:11px;padding:10px 14px 10px 38px;font-size:.85rem;color:var(--txt);
  outline:none;transition:all .3s;font-family:'DM Sans',sans-serif;}
.inp:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.inp::placeholder{color:var(--txt3);}
.inp.no-icon{padding-left:14px;}
select.inp{appearance:none;cursor:pointer;
  background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%23456882' stroke-width='2'%3E%3Cpath d='M6 9l6 6 6-6'/%3E%3C/svg%3E");
  background-repeat:no-repeat;background-position:right 12px center;}
textarea.inp{padding-top:10px;resize:vertical;}
.inp:disabled,.inp[readonly]{background:var(--bgs);color:var(--txt3);}

/* LABEL */
.lbl{font-size:.72rem;font-weight:600;color:var(--txt2);
  text-transform:uppercase;letter-spacing:.05em;display:block;margin-bottom:5px;}
.req{color:#E11D48;}
.hint{font-size:.7rem;color:var(--txt3);margin-top:3px;}

/* FIELD WRAP */
.fw{position:relative;}
.fi{position:absolute;left:12px;top:50%;transform:translateY(-50%);
  color:var(--c3);font-size:.8rem;pointer-events:none;}
.fit{position:absolute;left:12px;top:12px;
  color:var(--c3);font-size:.8rem;pointer-events:none;}

/* SECTION HEADING */
.sec-head{display:flex;align-items:center;gap:10px;margin-bottom:18px;
  padding-bottom:12px;border-bottom:1px solid var(--border);}
.sec-icon{width:32px;height:32px;border-radius:9px;display:flex;
  align-items:center;justify-content:center;flex-shrink:0;}
.nd{width:26px;height:26px;border-radius:50%;
  background:linear-gradient(135deg,var(--c2),var(--c3));
  display:flex;align-items:center;justify-content:center;
  color:#fff;font-size:.72rem;font-weight:700;flex-shrink:0;
  font-family:'Sora',sans-serif;}

/* BUTTONS */
.btnp{font-size:.85rem;font-weight:600;color:#fff;
  padding:10px 22px;border-radius:11px;border:none;cursor:pointer;
  background:linear-gradient(135deg,var(--c2),var(--c1));
  box-shadow:0 4px 12px rgba(27,60,83,.22);transition:all .2s;
  display:inline-flex;align-items:center;gap:7px;
  font-family:'DM Sans',sans-serif;}
.btnp:hover{opacity:.88;transform:translateY(-1px);}
.btns{font-size:.85rem;font-weight:600;color:var(--txt2);
  padding:10px 18px;border-radius:11px;
  border:1.5px solid var(--border);background:#fff;cursor:pointer;
  transition:all .2s;display:inline-flex;align-items:center;gap:6px;
  font-family:'DM Sans',sans-serif;}
.btns:hover{border-color:var(--c3);color:var(--c1);}

/* UPLOAD ZONE */
.uzone{border:1.5px dashed var(--border);border-radius:12px;padding:18px;
  text-align:center;cursor:pointer;transition:.2s;background:var(--bgs);}
.uzone:hover,.uzone.dov{border-color:var(--c2);background:#EFF6FF;}

/* ASSIGNMENT CARD */
.acard{background:var(--card);border:1px solid var(--border);border-radius:14px;
  overflow:hidden;margin-bottom:10px;transition:all .25s;}
.acard:hover{box-shadow:0 6px 22px rgba(27,60,83,.1);transform:translateY(-2px);}
.acard-stripe{height:4px;}

/* BADGES */
.bdg{display:inline-flex;align-items:center;gap:4px;padding:3px 10px;
  border-radius:20px;font-size:.7rem;font-weight:600;white-space:nowrap;}

/* ACTION BTNS */
.ac{cursor:pointer;display:inline-flex;align-items:center;gap:5px;
  font-size:.72rem;font-weight:600;padding:5px 11px;
  border-radius:8px;border:none;transition:.15s;text-decoration:none;}

/* ALERTS */
.ok{background:#ECFDF5;border:1px solid #A7F3D0;color:#065F46;
  border-radius:11px;padding:11px 14px;font-size:.82rem;font-weight:500;
  display:flex;align-items:center;gap:8px;}
.er{background:#FFF1F2;border:1px solid #FECDD3;color:#9F1239;
  border-radius:11px;padding:11px 14px;font-size:.82rem;font-weight:500;
  display:flex;align-items:center;gap:8px;}

/* EMPTY */
.empty{text-align:center;padding:48px 20px;}

/* PULSE */
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}

/* FADE */
.fa{animation:fu .45s ease;}
.fd{animation:fu .45s ease .1s both;}
@keyframes fu{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}

::-webkit-scrollbar{width:5px;}
::-webkit-scrollbar-thumb{background:rgba(69,104,130,.3);border-radius:4px;}
</style>
</head>

<body>
<div class="orb1"></div>
<div class="orb2"></div>

<form id="form1" runat="server">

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
      <a href="TutorBookings.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-calendar-days"></i>
        <span class="hidden sm:inline">Bookings</span>
      </a>
      <a href="TutorQuiz.aspx"
         style="color:var(--txt2);font-size:.83rem;text-decoration:none;
                display:flex;align-items:center;gap:5px;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'"
         onmouseout="this.style.color='var(--txt2)'">
        <i class="fas fa-trophy"></i>
        <span class="hidden sm:inline">Quizzes</span>
      </a>
      <div style="width:1px;height:18px;background:var(--border)"></div>
      <div style="background:var(--bgs);border:1.5px solid var(--border)"
           class="w-8 h-8 rounded-full flex items-center justify-center">
        <i class="fas fa-user text-xs" style="color:var(--c2)"></i>
      </div>
      <span class="hidden sm:inline text-sm font-medium" style="color:var(--c1)">
        <asp:Literal ID="ltlName" runat="server"/>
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
      Manage <span style="color:var(--c3)">Assignments</span>
    </h1>
    <p style="color:var(--txt3)" class="text-sm">
      Create assignments, share resources and grade student submissions.
    </p>
  </div>

  <!-- MESSAGE -->
  <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="mb-5 fa">
    <asp:Literal ID="ltlMsg" runat="server"/>
  </asp:Panel>

  <div class="grid grid-cols-1 lg:grid-cols-5 gap-6">

    <!-- ══ LEFT: FORM ══ -->
    <div class="lg:col-span-2 flex flex-col gap-5 fa">

      <!-- STEP 1: Assignment Details -->
      <div class="card">
        <div class="sec-head">
          <div class="nd">1</div>
          <div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">New Assignment</h4>
            <p class="text-xs" style="color:var(--txt3)">Fill in the assignment details</p>
          </div>
        </div>

        <div style="display:flex;flex-direction:column;gap:14px;">

          <div>
            <label class="lbl">Title <span class="req">*</span></label>
            <div class="fw">
              <i class="fas fa-file-lines fi"></i>
              <asp:TextBox ID="txtTitle" runat="server" MaxLength="150"
                placeholder="Assignment title" CssClass="inp"/>
            </div>
          </div>

          <div>
            <label class="lbl">Student <span class="req">*</span></label>
            <div class="fw">
              <i class="fas fa-user fi"></i>
              <asp:DropDownList ID="ddlS" runat="server" CssClass="inp"/>
            </div>
          </div>

          <div class="grid grid-cols-2 gap-3">
            <div>
              <label class="lbl">Subject</label>
              <div class="fw">
                <i class="fas fa-book fi"></i>
                <asp:DropDownList ID="ddlSubj" runat="server" CssClass="inp">
                  <asp:ListItem Value="">-- Subject --</asp:ListItem>
                  <asp:ListItem>Mathematics</asp:ListItem>
                  <asp:ListItem>English</asp:ListItem>
                  <asp:ListItem>Physics</asp:ListItem>
                  <asp:ListItem>Chemistry</asp:ListItem>
                  <asp:ListItem>Biology</asp:ListItem>
                  <asp:ListItem>History</asp:ListItem>
                  <asp:ListItem>Economics</asp:ListItem>
                  <asp:ListItem>General</asp:ListItem>
                </asp:DropDownList>
              </div>
            </div>
            <div>
              <label class="lbl">Deadline <span class="req">*</span></label>
              <div class="fw">
                <i class="fas fa-calendar fi"></i>
                <asp:TextBox ID="txtDL" runat="server" TextMode="Date" CssClass="inp"/>
              </div>
            </div>
          </div>

          <div>
            <label class="lbl">Instructions <span class="req">*</span></label>
            <div class="fw">
              <i class="fas fa-align-left fit"></i>
              <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" Rows="4"
                MaxLength="1000"
                placeholder="Chapters, questions, requirements…"
                CssClass="inp" style="padding-left:38px;"/>
            </div>
          </div>

        </div>
      </div>

      <!-- STEP 2: Resources -->
      <div class="card fd">
        <div class="sec-head">
          <div class="nd">2</div>
          <div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">Resources</h4>
            <p class="text-xs" style="color:var(--txt3)">
              Attach links or files (optional)
            </p>
          </div>
        </div>

        <div style="display:flex;flex-direction:column;gap:14px;">

          <div>
            <label class="lbl">Resource Title</label>
            <div class="fw">
              <i class="fas fa-tag fi"></i>
              <asp:TextBox ID="txtResTitle" runat="server" MaxLength="100"
                placeholder="e.g. Chapter 5 Notes" CssClass="inp"/>
            </div>
          </div>

          <div>
            <label class="lbl">Resource URL</label>
            <div class="fw">
              <i class="fas fa-link fi"></i>
              <asp:TextBox ID="txtResLink" runat="server"
                placeholder="https://" CssClass="inp"/>
            </div>
            <p class="hint">YouTube, Drive, Khan Academy etc.</p>
          </div>

          <div>
            <label class="lbl">
              Upload File
              <span class="hint" style="text-transform:none;letter-spacing:0;
                display:inline;margin-left:4px;">(PDF/DOCX/XLSX · 10MB)</span>
            </label>
            <div id="uZone" class="uzone"
                 onclick="document.getElementById('<%= fuFile.ClientID %>').click()"
                 ondragover="dOv(event)" ondragleave="dLv(event)" ondrop="dDp(event)">
              <div id="upD">
                <i class="fas fa-cloud-arrow-up mb-2 block"
                   style="color:var(--c3);font-size:1.4rem"></i>
                <p class="text-xs font-semibold" style="color:var(--txt2)">
                  Drop or click to upload
                </p>
                <p class="text-xs mt-0.5" style="color:var(--txt3)">
                  PDF, DOCX, XLSX · Max 10 MB
                </p>
              </div>
              <div id="upS" class="hidden">
                <i class="fas fa-circle-check mb-1 block"
                   style="color:#059669;font-size:1.4rem"></i>
                <p id="sFn" class="text-xs font-semibold" style="color:#059669"></p>
              </div>
              <asp:FileUpload ID="fuFile" runat="server"
                CssClass="hidden" onchange="fSel(this)"/>
            </div>
          </div>

        </div>
      </div>

      <div style="display:flex;justify-content:flex-end;">
        <asp:Button ID="btnCreate" runat="server"
          Text="Create Assignment"
          OnClick="btnCreate_Click"
          CssClass="btnp" />
      </div>

    </div>

    <!-- ══ RIGHT: LIST ══ -->
    <div class="lg:col-span-3 fd">
      <div class="card">
        <div class="sec-head">
          <div class="sec-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
            <i class="fas fa-list-check" style="color:var(--c1);font-size:.8rem"></i>
          </div>
          <div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">All Assignments</h4>
            <p class="text-xs" style="color:var(--txt3)">
              Track submissions and add grades
            </p>
          </div>
        </div>

        <!-- Empty state -->
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
          <div class="empty">
            <div style="width:56px;height:56px;border-radius:16px;background:var(--bgs);
                 border:1.5px solid var(--border);display:flex;align-items:center;
                 justify-content:center;margin:0 auto 14px;">
              <i class="fas fa-clipboard-list text-xl" style="color:var(--txt3)"></i>
            </div>
            <p class="fs font-semibold text-sm" style="color:var(--c1)">
              No assignments yet
            </p>
            <p class="text-xs mt-1" style="color:var(--txt3)">
              Create your first one using the form on the left.
            </p>
          </div>
        </asp:Panel>

        <!-- Assignment cards -->
        <asp:Repeater ID="rpt" runat="server" OnItemCommand="rpt_Command">
          <ItemTemplate>
          <div class="acard">
            <div class="acard-stripe"
                 style='<%# "background:" + GetStripeColor(Eval("Status").ToString()) %>'>
            </div>
            <div style="padding:14px 16px;">

              <!-- Title + Badge -->
              <div style="display:flex;align-items:flex-start;
                   justify-content:space-between;gap:10px;margin-bottom:10px;">
                <div style="flex:1;min-width:0;">
                  <p class="fs font-bold text-sm truncate" style="color:var(--c1);">
                    <%# Eval("Title") %>
                  </p>
                  <div style="display:flex;align-items:center;gap:5px;margin-top:3px;">
                    <i class="fas fa-user" style="color:var(--txt3);font-size:.65rem"></i>
                    <span style="font-size:.75rem;color:var(--txt2);">
                      <%# Eval("Student") %>
                    </span>
                  </div>
                </div>
                <span class='bdg' style='<%# GetBadge(Eval("Status").ToString()) %>'>
                  <%# Eval("Status").ToString().ToUpper() %>
                </span>
              </div>

              <!-- Meta chips -->
              <div style="display:grid;grid-template-columns:1fr 1fr;
                   gap:8px;margin-bottom:12px;">
                <div style="background:var(--bgs);border:1px solid var(--border);
                     border-radius:9px;padding:8px 10px;">
                  <p style="font-size:.68rem;color:var(--txt3);
                     text-transform:uppercase;letter-spacing:.04em;
                     margin-bottom:2px;">Deadline</p>
                  <p style='font-size:.82rem;font-weight:600;
                     color:<%# GetDlColor(Eval("DueDate"),Eval("Status").ToString()) %>;'>
                    <%# Eval("DueDate") != DBNull.Value
                        ? Convert.ToDateTime(Eval("DueDate")).ToString("MMM dd, yyyy")
                        : "—" %>
                  </p>
                </div>
                <div style="background:var(--bgs);border:1px solid var(--border);
                     border-radius:9px;padding:8px 10px;">
                  <p style="font-size:.68rem;color:var(--txt3);
                     text-transform:uppercase;letter-spacing:.04em;
                     margin-bottom:2px;">Submitted</p>
                  <p style="font-size:.82rem;font-weight:600;color:var(--txt);">
                    <%# Eval("SubmittedAt") != DBNull.Value
                        ? Convert.ToDateTime(Eval("SubmittedAt")).ToString("MMM dd")
                        : "—" %>
                  </p>
                </div>
              </div>

              <!-- Action buttons -->
              <div style="display:flex;align-items:center;gap:7px;flex-wrap:wrap;">

                <asp:Panel runat="server"
                  Visible='<%# Eval("FilePath") != DBNull.Value %>'>
                  <asp:LinkButton runat="server" CommandName="ViewPdf"
                    CommandArgument='<%# Eval("FilePath") %>'
                    CssClass="ac"
                    style="background:#DBEAFE;color:#1D4ED8;border:1px solid #BFDBFE;">
                    <i class="fas fa-file-pdf" style="font-size:.7rem"></i>
                    View PDF
                  </asp:LinkButton>
                </asp:Panel>

                <asp:Panel runat="server"
                  Visible='<%# Eval("Grade") != DBNull.Value %>'>
                  <span style="font-size:.72rem;font-weight:600;padding:4px 10px;
                        border-radius:8px;background:#D1FAE5;color:#065F46;
                        border:1px solid #A7F3D0;display:inline-flex;
                        align-items:center;gap:4px;">
                    <i class="fas fa-graduation-cap" style="font-size:.65rem"></i>
                    Grade: <%# Eval("Grade") %>
                  </span>
                </asp:Panel>

                <asp:Panel runat="server"
                  Visible='<%# Eval("FilePath") != DBNull.Value %>'>
                  <asp:LinkButton runat="server" CommandName="Grade"
                    CommandArgument='<%# Eval("Id").ToString() + "|" + Eval("StudentId").ToString() %>'
                    CssClass="ac"
                    style="background:var(--bgs);color:var(--txt2);border:1px solid var(--border);">
                    <i class="fas fa-award" style="font-size:.7rem"></i>
                    Grade
                  </asp:LinkButton>
                </asp:Panel>

              </div>
            </div>
          </div>
          </ItemTemplate>
        </asp:Repeater>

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

<!-- ══ GRADE MODAL ══ -->
<asp:Panel ID="pnlGrade" runat="server" Visible="false">
  <div style="position:fixed;inset:0;background:rgba(15,23,42,.5);z-index:100;
       display:flex;align-items:center;justify-content:center;padding:16px;">
    <div style="background:#fff;border-radius:18px;padding:26px;
         width:100%;max-width:380px;
         box-shadow:0 20px 50px rgba(27,60,83,.22);
         border:1px solid var(--border);">

      <div style="display:flex;align-items:center;gap:10px;margin-bottom:18px;">
        <div style="width:36px;height:36px;border-radius:10px;
             background:#FEF3C7;border:1px solid #FDE68A;
             display:flex;align-items:center;justify-content:center;flex-shrink:0;">
          <i class="fas fa-graduation-cap" style="color:#B45309;font-size:.85rem"></i>
        </div>
        <div>
          <h3 class="fs font-bold text-sm" style="color:var(--c1);">Add Grade</h3>
          <p style="font-size:.72rem;color:var(--txt3);">
            Enter score or letter grade
          </p>
        </div>
      </div>

      <asp:HiddenField ID="hfA" runat="server"/>
      <asp:HiddenField ID="hfS" runat="server"/>

      <label class="lbl">Grade / Score</label>
      <div class="fw" style="margin-bottom:18px;">
        <i class="fas fa-award fi"></i>
        <asp:TextBox ID="txtGrade" runat="server" MaxLength="20"
          placeholder="e.g. A+, 85/100, Pass" CssClass="inp"/>
      </div>

      <div style="display:flex;gap:10px;justify-content:flex-end;">
        <asp:Button ID="btnCancelGrade" runat="server"
          Text="Cancel"
          OnClick="btnCancelGrade_Click"
          CssClass="btns"/>
        <asp:Button ID="btnGrade" runat="server"
          Text="Save Grade"
          OnClick="btnGrade_Click"
          CssClass="btnp"/>
      </div>
    </div>
  </div>
</asp:Panel>

</form>

<script>
    function fSel(i) {
        if (!i.files || !i.files[0]) return;
        var f = i.files[0], ext = f.name.split('.').pop().toLowerCase();
        if (!['pdf', 'docx', 'xlsx'].includes(ext)) {
            alert('PDF/DOCX/XLSX only'); i.value = ''; return;
        }
        if (f.size > 10485760) { alert('Max 10MB'); i.value = ''; return; }
        document.getElementById('sFn').textContent = f.name;
        document.getElementById('upD').classList.add('hidden');
        document.getElementById('upS').classList.remove('hidden');
    }
    function dOv(e) {
        e.preventDefault();
        document.getElementById('uZone').classList.add('dov');
    }
    function dLv() {
        document.getElementById('uZone').classList.remove('dov');
    }
    function dDp(e) {
        e.preventDefault(); dLv();
        if (e.dataTransfer.files.length)
            fSel({ files: e.dataTransfer.files, value: '' });
    }
</script>
</body>
</html>