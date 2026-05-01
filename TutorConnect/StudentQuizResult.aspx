<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="StudentQuizResult.aspx.cs"
    Inherits="TutorConnect.StudentQuizResult" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Quiz Result | TutorConnect</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700;800&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
    <style>
        :root {
            --navy:#1B3C53; --navy2:#234C6A; --accent:#4A90D9;
            --bg:#f0f4f8; --muted:#6b7f8e; --green:#16a34a;
            --red:#dc2626; --card:#ffffff;
        }
        *,*::before,*::after{box-sizing:border-box;margin:0;padding:0;}
        body{font-family:'DM Sans',sans-serif;background:var(--bg);color:var(--navy);min-height:100vh;}
        h1,h2,h3,h4{font-family:'Sora',sans-serif;}

        /* TOPBAR */
        .topbar{background:var(--navy);height:56px;display:flex;align-items:center;justify-content:space-between;padding:0 32px;position:sticky;top:0;z-index:100;}
        .tc-logo{display:flex;align-items:center;gap:10px;}
        .tc-logo-box{width:30px;height:30px;background:#fff;border-radius:6px;}
        .tc-logo-text{color:#fff;font-weight:700;font-size:.95rem;font-family:'Sora',sans-serif;}
        .top-center{color:#fff;font-weight:700;font-size:1rem;font-family:'Sora',sans-serif;}
        .top-user{display:flex;align-items:center;gap:10px;}
        .top-user-info{text-align:right;}
        .top-user-name{color:#fff;font-size:.86rem;font-weight:600;font-family:'Sora',sans-serif;}
        .top-user-role{color:rgba(255,255,255,.6);font-size:.72rem;}
        .top-avatar{width:36px;height:36px;border-radius:50%;background:linear-gradient(135deg,#4A90D9,#234C6A);display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700;font-size:.85rem;font-family:'Sora',sans-serif;}

        /* PAGE */
        .page-wrap{max-width:900px;margin:0 auto;padding:28px 20px 48px;}

        /* ACTION BAR */
        .action-bar{display:flex;align-items:center;justify-content:space-between;margin-bottom:22px;flex-wrap:wrap;gap:10px;}
        .nav-links{display:flex;gap:8px;}
        .back-link{display:flex;align-items:center;gap:7px;color:var(--muted);font-size:.84rem;text-decoration:none;font-weight:500;padding:8px 16px;border-radius:9px;border:1.5px solid #e2e8f0;background:#fff;transition:all .18s;}
        .back-link:hover{color:var(--navy);border-color:var(--accent);}
        .back-link i{font-size:.78rem;}
        .action-btns{display:flex;gap:10px;}
        .btn-print{display:flex;align-items:center;gap:7px;padding:9px 18px;border-radius:10px;border:1.5px solid #e2e8f0;background:#fff;color:var(--navy);font-size:.83rem;font-weight:600;cursor:pointer;font-family:'Sora',sans-serif;}
        .btn-print:hover{border-color:var(--accent);}
        .btn-pdf{display:flex;align-items:center;gap:7px;padding:9px 18px;border-radius:10px;background:var(--navy);color:#fff;font-size:.83rem;font-weight:600;cursor:pointer;border:none;font-family:'Sora',sans-serif;}
        .btn-pdf:hover{background:var(--navy2);}

        /* ══ NOT ATTEMPTED PANEL ══ */
        .na-wrap{display:flex;justify-content:center;padding:30px 0 60px;}
        .na-card{
            background:#fff;border-radius:20px;
            box-shadow:0 4px 20px rgba(0,0,0,.09);
            padding:50px 44px;max-width:540px;width:100%;
            border-top:5px solid #94a3b8;text-align:center;
        }
        .na-icon{
            width:86px;height:86px;border-radius:50%;
            background:#f1f5f9;margin:0 auto 24px;
            display:flex;align-items:center;justify-content:center;
        }
        .na-icon i{font-size:2.2rem;color:#94a3b8;}
        .na-badge{
            display:inline-flex;align-items:center;gap:6px;
            background:#fee2e2;color:#dc2626;
            font-size:.72rem;font-weight:700;
            padding:4px 12px;border-radius:20px;
            text-transform:uppercase;letter-spacing:.05em;
            margin-bottom:16px;
        }
        .na-title{font-size:1.45rem;font-weight:800;font-family:'Sora',sans-serif;color:var(--navy);margin-bottom:10px;}
        .na-sub{font-size:.88rem;color:var(--muted);line-height:1.75;margin-bottom:28px;}
        .na-info-box{
            background:#f8fafc;border-radius:14px;border:1px solid #e2e8f0;
            padding:18px 22px;margin-bottom:30px;text-align:left;
        }
        .na-info-title{font-size:.95rem;font-weight:700;font-family:'Sora',sans-serif;color:var(--navy);margin-bottom:12px;}
        .na-meta{display:flex;gap:18px;flex-wrap:wrap;}
        .na-meta-item{display:flex;align-items:center;gap:6px;font-size:.8rem;color:var(--muted);}
        .na-meta-item i{font-size:.75rem;}
        .na-divider{height:1px;background:#e2e8f0;margin:24px 0;}
        .na-hint{font-size:.82rem;color:var(--muted);margin-bottom:22px;line-height:1.6;}
        .na-hint strong{color:var(--navy);}
        .na-btns{display:flex;gap:12px;justify-content:center;flex-wrap:wrap;}
        .btn-take-now{
            display:inline-flex;align-items:center;gap:8px;
            padding:12px 28px;border-radius:11px;
            background:#16a34a;color:#fff;
            font-size:.9rem;font-weight:700;
            font-family:'Sora',sans-serif;
            text-decoration:none;transition:background .18s;
        }
        .btn-take-now:hover{background:#15803d;}
        .btn-to-quizzes{
            display:inline-flex;align-items:center;gap:8px;
            padding:12px 22px;border-radius:11px;
            background:transparent;color:var(--navy);
            font-size:.9rem;font-weight:600;
            font-family:'Sora',sans-serif;
            text-decoration:none;border:1.5px solid #e2e8f0;
            transition:all .18s;
        }
        .btn-to-quizzes:hover{border-color:var(--accent);color:var(--accent);}

        /* ══ HERO CARD ══ */
        .hero-card{background:#fff;border-radius:20px;box-shadow:0 2px 12px rgba(0,0,0,.07);margin-bottom:20px;display:grid;grid-template-columns:280px 1fr;overflow:hidden;}
        .hero-left{display:flex;flex-direction:column;align-items:center;justify-content:center;padding:36px 24px;border-right:1px solid #f1f5f9;}
        .circle-wrap{position:relative;width:160px;height:160px;margin-bottom:20px;}
        .circle-svg{transform:rotate(-90deg);}
        .circle-bg{fill:none;stroke:#e8eef3;stroke-width:12;}
        .circle-fill{fill:none;stroke-width:12;stroke-linecap:round;transition:stroke-dashoffset .8s ease;}
        .circle-score{position:absolute;inset:0;display:flex;flex-direction:column;align-items:center;justify-content:center;}
        .score-pct{font-size:2rem;font-weight:800;font-family:'Sora',sans-serif;line-height:1;}
        .score-lbl{font-size:.72rem;font-weight:600;color:var(--muted);text-transform:uppercase;letter-spacing:.08em;margin-top:3px;}
        .verdict{font-size:1.4rem;font-weight:800;font-family:'Sora',sans-serif;color:var(--navy);margin-bottom:6px;}
        .verdict-sub{font-size:.82rem;color:var(--muted);text-align:center;line-height:1.6;max-width:200px;}

        /* Hero right */
        .hero-right{padding:28px 32px;}
        .quiz-name-big{font-size:1.45rem;font-weight:800;color:var(--navy);margin-bottom:4px;font-family:'Sora',sans-serif;}
        .quiz-sub-meta{display:flex;align-items:center;gap:8px;font-size:.8rem;color:var(--muted);margin-bottom:18px;}
        .grade-val{font-size:2rem;font-weight:800;font-family:'Sora',sans-serif;color:var(--green);line-height:1;}
        .grade-lbl{font-size:.7rem;color:var(--muted);text-transform:uppercase;letter-spacing:.07em;margin-top:2px;}
        .meta-row{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-bottom:18px;}
        .meta-item-lbl{font-size:.68rem;color:var(--muted);font-weight:600;text-transform:uppercase;letter-spacing:.06em;margin-bottom:4px;display:flex;align-items:center;gap:5px;}
        .meta-item-val{font-size:.95rem;font-weight:700;color:var(--navy);font-family:'Sora',sans-serif;}
        .insight-box{background:#f8fafc;border-radius:12px;padding:13px 16px;display:flex;align-items:flex-start;gap:11px;border:1px solid #e8eef3;font-size:.82rem;color:var(--navy);line-height:1.6;}
        .insight-icon{width:30px;height:30px;border-radius:8px;background:linear-gradient(135deg,var(--accent),var(--navy2));display:flex;align-items:center;justify-content:center;flex-shrink:0;}
        .insight-icon i{color:#fff;font-size:.78rem;}

        /* ══ TWO COLUMN ══ */
        .result-layout{display:grid;grid-template-columns:1fr 280px;gap:20px;align-items:start;}
        .section-title{font-size:1rem;font-weight:700;color:var(--navy);font-family:'Sora',sans-serif;margin-bottom:4px;}
        .section-sub{font-size:.78rem;color:var(--muted);margin-bottom:16px;}

        /* Question cards */
        .q-review-item{background:#fff;border-radius:14px;margin-bottom:12px;overflow:hidden;box-shadow:0 1px 4px rgba(0,0,0,.06);border:1.5px solid #e8eef3;}
        .q-review-item.wrong{border-color:#fca5a5;}
        .q-review-header{display:flex;align-items:flex-start;gap:12px;padding:16px 18px 14px;}
        .q-num{width:24px;height:24px;border-radius:50%;background:var(--bg);display:flex;align-items:center;justify-content:center;font-size:.72rem;font-weight:700;color:var(--muted);font-family:'Sora',sans-serif;flex-shrink:0;margin-top:1px;}
        .q-review-text{flex:1;font-size:.9rem;font-weight:600;color:var(--navy);line-height:1.5;}
        .q-status-icon{flex-shrink:0;font-size:1rem;margin-top:2px;}
        .q-status-icon.correct{color:var(--green);}
        .q-status-icon.wrong{color:var(--red);}
        .q-review-body{padding:0 18px 16px;}
        .answer-chip{margin-bottom:8px;}
        .answer-chip-lbl{font-size:.65rem;font-weight:700;color:var(--muted);text-transform:uppercase;letter-spacing:.08em;margin-bottom:4px;}
        .answer-chip-val{padding:9px 14px;border-radius:9px;font-size:.85rem;font-weight:500;}
        .chip-correct{background:#dcfce7;color:#15803d;}
        .chip-wrong{background:#fee2e2;color:var(--red);}
        .chip-neutral{background:#f0f4f8;color:var(--navy);}
        .correct-label{float:right;font-size:.73rem;font-weight:700;color:var(--green);}
        .wrong-label{float:right;font-size:.73rem;font-weight:700;color:var(--red);}
        .view-exp-toggle{display:flex;align-items:center;justify-content:space-between;padding:11px 18px;border-top:1px solid #f1f5f9;font-size:.8rem;color:var(--muted);cursor:pointer;font-weight:500;user-select:none;}
        .view-exp-toggle:hover{color:var(--navy);}
        .view-exp-toggle i{transition:transform .2s;}
        .exp-body{padding:12px 18px 16px;background:#f8fafc;font-size:.82rem;color:var(--navy);line-height:1.7;border-top:1px solid #f1f5f9;display:none;}
        .exp-body.open{display:block;}
        .btn-view-all{width:100%;padding:13px;border-radius:12px;border:1.5px solid #e2e8f0;background:#fff;color:var(--navy);font-size:.88rem;font-weight:600;cursor:pointer;font-family:'Sora',sans-serif;margin-top:4px;display:flex;align-items:center;justify-content:center;gap:8px;}
        .btn-view-all:hover{border-color:var(--accent);color:var(--accent);}

        /* Sidebar */
        .sidebar-panel{display:flex;flex-direction:column;gap:14px;position:sticky;top:76px;}
        .side-card{background:#fff;border-radius:14px;padding:18px;box-shadow:0 1px 4px rgba(0,0,0,.06);}
        .side-card-title{font-size:.76rem;font-weight:700;color:var(--muted);text-transform:uppercase;letter-spacing:.07em;margin-bottom:12px;display:flex;align-items:center;gap:6px;}
        .perf-top{display:flex;align-items:center;gap:14px;margin-bottom:12px;}
        .perf-pct-big{font-size:1.6rem;font-weight:800;font-family:'Sora',sans-serif;color:var(--green);}
        .perf-label{font-size:.88rem;font-weight:700;color:var(--navy);font-family:'Sora',sans-serif;}
        .perf-sub{font-size:.76rem;color:var(--muted);line-height:1.5;}
        .breakdown-bar{height:22px;border-radius:6px;overflow:hidden;display:flex;margin:8px 0;}
        .bar-correct{background:var(--accent);display:flex;align-items:center;justify-content:center;font-size:.72rem;font-weight:700;color:#fff;transition:width .6s;}
        .bar-wrong{background:#ef4444;display:flex;align-items:center;justify-content:center;font-size:.72rem;font-weight:700;color:#fff;transition:width .6s;}
        .stats-mini{display:grid;grid-template-columns:1fr 1fr;gap:10px;margin-top:12px;}
        .stat-mini-box{background:#f8fafc;border-radius:10px;padding:10px 12px;border:1px solid #e8eef3;}
        .stat-mini-lbl{font-size:.67rem;color:var(--muted);text-transform:uppercase;letter-spacing:.05em;}
        .stat-mini-val{font-size:1.15rem;font-weight:700;font-family:'Sora',sans-serif;color:var(--navy);}
        .time-row{display:flex;justify-content:space-between;align-items:center;padding:7px 0;border-bottom:1px solid #f1f5f9;font-size:.82rem;}
        .time-row:last-child{border-bottom:none;}
        .time-row-lbl{color:var(--muted);}
        .time-row-val{font-weight:700;color:var(--navy);font-family:'Sora',sans-serif;}
        .optimized{color:var(--green)!important;}
        .coach-tip{background:linear-gradient(135deg,var(--navy),var(--navy2));border-radius:12px;padding:16px;color:#fff;font-size:.82rem;line-height:1.65;}
        .coach-tip-title{font-weight:700;font-family:'Sora',sans-serif;margin-bottom:6px;display:flex;align-items:center;gap:7px;font-size:.85rem;}
        .coach-tip-title i{color:#fbbf24;}
        .help-box{display:flex;align-items:center;justify-content:space-between;padding:12px 14px;background:#f8fafc;border-radius:10px;border:1px solid #e8eef3;cursor:pointer;}
        .help-left{display:flex;align-items:center;gap:9px;}
        .help-icon{width:32px;height:32px;border-radius:8px;background:#dbeafe;display:flex;align-items:center;justify-content:center;}
        .help-icon i{color:var(--accent);font-size:.8rem;}
        .help-title{font-size:.84rem;font-weight:600;color:var(--navy);font-family:'Sora',sans-serif;}
        .help-sub{font-size:.73rem;color:var(--muted);}

        .footer{text-align:center;padding:28px 20px 20px;font-size:.78rem;color:var(--muted);}
        .footer strong{color:var(--navy);}
        .footer-links{display:flex;gap:18px;justify-content:center;margin-top:7px;}
        .footer-links a{color:var(--muted);text-decoration:none;}
        .footer-links a:hover{color:var(--navy);}

        @media print{
            .topbar,.action-bar,.btn-view-all,.sidebar-panel,.na-btns{display:none;}
            .result-layout{grid-template-columns:1fr;}
        }
    </style>
</head>
<body>
<form runat="server" id="frmResult">

    <!-- TOPBAR -->
    <header class="topbar">
        <div class="tc-logo">
            <div class="tc-logo-box"></div>
            <span class="tc-logo-text">TutorConnect</span>
        </div>
        <span class="top-center">Quiz Result</span>
        <div class="top-user">
            <div class="top-user-info">
                <div class="top-user-name"><asp:Label ID="lblStudentName" runat="server" Text="Student" /></div>
                <div class="top-user-role">Student</div>
            </div>
            <div class="top-avatar">
                <asp:Label ID="lblInitial" runat="server" Text="S" />
            </div>
        </div>
    </header>

    <div class="page-wrap">

        <!-- ACTION BAR (always visible) -->
        <div class="action-bar">
            <div class="nav-links">
                <a href="StudentDashboard.aspx" class="back-link">
                    <i class="fa-solid fa-table-columns"></i> Dashboard
                </a>
                <a href="Quizzes.aspx" class="back-link">
                    <i class="fa-solid fa-circle-question"></i> My Quizzes
                </a>
            </div>
            <div class="action-btns">
                <asp:Panel ID="heroCard" runat="server"><%-- used as visibility anchor only below --%></asp:Panel>
                <button type="button" class="btn-print" onclick="window.print()">
                    <i class="fa-regular fa-print"></i> Print
                </button>
                <asp:Button ID="btnDownloadPdf" runat="server" Text="Download PDF"
                    CssClass="btn-pdf" OnClick="btnDownloadPdf_Click" />
            </div>
        </div>

        <%-- ══ NOT ATTEMPTED PANEL ══ --%>
        <asp:Panel ID="pnlNotAttempted" runat="server" Visible="false">
            <asp:HiddenField ID="hfNotAttemptedQuizId" runat="server" Value="0" />
            <div class="na-wrap">
                <div class="na-card">
                    <div class="na-icon">
                        <i class="fa-solid fa-lock"></i>
                    </div>
                    <div class="na-badge">
                        <i class="fa-solid fa-circle-xmark"></i> Not Attempted
                    </div>
                    <div class="na-title">You Haven't Taken This Quiz Yet</div>
                    <div class="na-sub">
                        Results are only available after you complete the quiz.<br />
                        Start the quiz now to see your score and a full question-by-question review here.
                    </div>

                    <div class="na-info-box">
                        <div class="na-info-title">
                            <i class="fa-solid fa-circle-question" style="color:var(--accent);margin-right:6px;"></i>
                            <asp:Label ID="lblNATitle" runat="server" Text="Quiz" />
                        </div>
                        <div class="na-meta">
                            <div class="na-meta-item">
                                <i class="fa-solid fa-list-ol"></i>
                                <asp:Label ID="lblNAQuestions" runat="server" Text="0" /> Questions
                            </div>
                            <div class="na-meta-item">
                                <i class="fa-regular fa-clock"></i>
                                <asp:Label ID="lblNATime" runat="server" Text="0" /> mins
                            </div>
                            <div class="na-meta-item">
                                <i class="fa-solid fa-user-tie"></i>
                                <asp:Label ID="lblNATutor" runat="server" Text="Instructor" />
                            </div>
                        </div>
                    </div>

                    <div class="na-divider"></div>
                    <div class="na-hint">
                        <strong>One attempt only.</strong> Make sure you're ready before you start.
                        Once submitted, your result will appear on this page.
                    </div>

                    <div class="na-btns">
                        <a href='<%# "TakeQuiz.aspx?quizId=" + hfNotAttemptedQuizId.Value %>'
                           class="btn-take-now" id="lnkStartQuiz" runat="server">
                            <i class="fa-solid fa-play"></i> Start Quiz Now
                        </a>
                        <a href="Quizzes.aspx" class="btn-to-quizzes">
                            <i class="fa-solid fa-arrow-left"></i> Back to Quizzes
                        </a>
                    </div>
                </div>
            </div>
        </asp:Panel>

        <%-- ══ RESULT PANELS ══ --%>
        <asp:Panel ID="resultLayout" runat="server" Visible="false">

            <!-- HERO CARD -->
            <div class="hero-card">
                <div class="hero-left">
                    <div class="circle-wrap">
                        <svg class="circle-svg" width="160" height="160" viewBox="0 0 160 160">
                            <circle class="circle-bg"   cx="80" cy="80" r="68" />
                            <circle class="circle-fill" cx="80" cy="80" r="68"
                                id="scoreCircle"
                                stroke="#16a34a"
                                stroke-dasharray="427.26"
                                stroke-dashoffset="427.26" />
                        </svg>
                        <div class="circle-score">
                            <span class="score-pct" id="scorePctDisplay">0%</span>
                            <span class="score-lbl">SCORE</span>
                        </div>
                    </div>
                    <div class="verdict"><asp:Label ID="lblVerdict" runat="server" Text="Good Job!" /></div>
                    <div class="verdict-sub"><asp:Label ID="lblVerdictSub" runat="server" Text="" /></div>
                </div>

                <div class="hero-right">
                    <div style="display:flex;align-items:flex-start;justify-content:space-between;margin-bottom:4px;">
                        <div>
                            <div class="quiz-name-big"><asp:Label ID="lblQuizTitle" runat="server" Text="Quiz" /></div>
                            <div class="quiz-sub-meta">
                                <i class="fa-solid fa-book"></i>
                                <asp:Label ID="lblQuizMeta" runat="server" Text="Module Review" />
                            </div>
                        </div>
                        <div>
                            <div class="grade-val"><asp:Label ID="lblGrade" runat="server" Text="A" /></div>
                            <div class="grade-lbl">Final Grade</div>
                        </div>
                    </div>

                    <div class="meta-row">
                        <div>
                            <div class="meta-item-lbl"><i class="fa-regular fa-calendar"></i> Date Submitted</div>
                            <div class="meta-item-val"><asp:Label ID="lblDateSubmitted" runat="server" Text="—" /></div>
                        </div>
                        <div>
                            <div class="meta-item-lbl"><i class="fa-regular fa-clock"></i> Time Taken</div>
                            <div class="meta-item-val"><asp:Label ID="lblTimeTaken" runat="server" Text="—" /></div>
                        </div>
                        <div>
                            <div class="meta-item-lbl"><i class="fa-solid fa-star"></i> Total Marks</div>
                            <div class="meta-item-val"><asp:Label ID="lblTotalMarks" runat="server" Text="—" /></div>
                        </div>
                    </div>

                    <div class="insight-box">
                        <div class="insight-icon"><i class="fa-solid fa-bolt"></i></div>
                        <span><asp:Label ID="lblInsight" runat="server" Text="Keep up the great work!" /></span>
                    </div>
                </div>
            </div>

            <!-- TWO-COLUMN LAYOUT -->
            <div class="result-layout">

                <!-- LEFT: Questions -->
                <div>
                    <div class="section-title">Detailed Question Review</div>
                    <div class="section-sub">
                        Showing <asp:Label ID="lblShowingCount" runat="server" Text="0" /> Questions
                    </div>

                    <asp:Repeater ID="rptQuestions" runat="server">
                        <ItemTemplate>
                            <div class='q-review-item <%# (bool)Eval("IsCorrect") ? "" : "wrong" %>'>
                                <div class="q-review-header">
                                    <div class="q-num"><%# Eval("QuestionNumber") %></div>
                                    <div class="q-review-text"><%# Eval("QuestionText") %></div>
                                    <i class='fa-solid q-status-icon <%# (bool)Eval("IsCorrect") ? "fa-circle-check correct" : "fa-circle-xmark wrong" %>'></i>
                                </div>

                                <div class="q-review-body">
                                    <div class="answer-chip">
                                        <div class="answer-chip-lbl">Your Answer</div>
                                        <div class='answer-chip-val <%# (bool)Eval("IsCorrect") ? "chip-correct" : "chip-wrong" %>'>
                                            <%# Eval("SelectedAnswerText") %>
                                            <%# (bool)Eval("IsCorrect")
                                                ? "<span class='correct-label'>✓ Correct</span>"
                                                : "<span class='wrong-label'>✗ Wrong</span>" %>
                                        </div>
                                    </div>

                                    <%# !(bool)Eval("IsCorrect")
                                        ? "<div class='answer-chip'>" +
                                          "<div class='answer-chip-lbl'>Correct Answer</div>" +
                                          "<div class='answer-chip-val chip-neutral'>" + Eval("CorrectAnswerText") + "</div>" +
                                          "</div>"
                                        : "" %>
                                </div>

                                <div class="view-exp-toggle">
                                    <span>View Explanation</span>
                                    <i class="fa-solid fa-chevron-down"></i>
                                </div>
                                <div class="exp-body">
                                    <asp:Label runat="server" Text='<%# Eval("Explanation") %>' />
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <asp:Panel ID="pnlViewAll" runat="server" Visible="false">
                        <asp:Button ID="btnViewAll" runat="server" Text="View All Questions"
                            CssClass="btn-view-all" OnClick="btnViewAll_Click" />
                    </asp:Panel>
                </div>

                <!-- RIGHT: Sidebar -->
                <div class="sidebar-panel">

                    <div class="side-card">
                        <div class="side-card-title"><i class="fa-solid fa-chart-bar"></i> Performance Analytics</div>
                        <div class="perf-top">
                            <div class="perf-pct-big"><asp:Label ID="lblSidePct" runat="server" Text="0%" /></div>
                            <div>
                                <div class="perf-label"><asp:Label ID="lblPerfLabel" runat="server" Text="Good Score" /></div>
                                <div class="perf-sub"><asp:Label ID="lblPerfSub" runat="server" Text="" /></div>
                            </div>
                        </div>

                        <div style="font-size:.72rem;color:var(--muted);font-weight:700;text-transform:uppercase;letter-spacing:.06em;margin-bottom:6px;display:flex;justify-content:space-between;">
                            <span>Question Breakdown</span>
                            <span style="display:flex;gap:8px;">
                                <span style="color:var(--accent);">● Correct</span>
                                <span style="color:#ef4444;">● Wrong</span>
                            </span>
                        </div>
                        <div class="breakdown-bar">
                            <div class="bar-correct" id="barCorrect" style="width:0%">
                                <asp:Label ID="lblBarCorrectPct" runat="server" Text="" />
                            </div>
                            <div class="bar-wrong" id="barWrong" style="width:100%">
                                <asp:Label ID="lblBarWrongPct" runat="server" Text="" />
                            </div>
                        </div>

                        <div class="stats-mini">
                            <div class="stat-mini-box">
                                <div class="stat-mini-lbl">Total Questions</div>
                                <div class="stat-mini-val"><asp:Label ID="lblTotalAttempted" runat="server" Text="0" /></div>
                            </div>
                            <div class="stat-mini-box">
                                <div class="stat-mini-lbl">Global Rank</div>
                                <div class="stat-mini-val"><asp:Label ID="lblGlobalRank" runat="server" Text="—" /></div>
                            </div>
                            <div class="stat-mini-box">
                                <div class="stat-mini-lbl">Correct</div>
                                <div class="stat-mini-val" style="color:var(--green);"><asp:Label ID="lblCorrectCount" runat="server" Text="0" /></div>
                            </div>
                            <div class="stat-mini-box">
                                <div class="stat-mini-lbl">Incorrect</div>
                                <div class="stat-mini-val" style="color:var(--red);"><asp:Label ID="lblIncorrectCount" runat="server" Text="0" /></div>
                            </div>
                        </div>
                    </div>

                    <div class="side-card">
                        <div class="side-card-title"><i class="fa-regular fa-clock"></i> Time Analysis</div>
                        <div class="time-row">
                            <span class="time-row-lbl">Avg per Question</span>
                            <span class="time-row-val"><asp:Label ID="lblAvgTime" runat="server" Text="0 sec" /></span>
                        </div>
                        <div class="time-row">
                            <span class="time-row-lbl">Pace</span>
                            <span class="time-row-val optimized"><asp:Label ID="lblPace" runat="server" Text="Optimized" /></span>
                        </div>
                    </div>

                    <div class="coach-tip">
                        <div class="coach-tip-title"><i class="fa-solid fa-lightbulb"></i> Coach Tip</div>
                        <asp:Label ID="lblCoachTip" runat="server" Text="Keep practising!" />
                    </div>

                    <div class="side-card" style="padding:0;">
                        <div class="help-box">
                            <div class="help-left">
                                <div class="help-icon"><i class="fa-solid fa-book-open"></i></div>
                                <div>
                                    <div class="help-title">Need help with these topics?</div>
                                    <div class="help-sub"><asp:Label ID="lblHelpSub" runat="server" Text="Book a 1:1 session with your tutor" /></div>
                                </div>
                            </div>
                            <i class="fa-solid fa-chevron-right" style="color:var(--muted);font-size:.8rem;"></i>
                        </div>
                    </div>

                </div>
            </div>

        </asp:Panel><%-- /resultLayout --%>

        <div class="footer">
            Powered by <strong>TutorConnect</strong> &bull; &copy; 2024 All Rights Reserved
            <div class="footer-links">
                <a href="#">Privacy Policy</a>
                <a href="#">Terms of Service</a>
                <a href="#">Help Center</a>
            </div>
        </div>

    </div><%-- /page-wrap --%>

<%-- Hidden fields for JS --%>
<asp:HiddenField ID="hfScorePct"   runat="server" Value="0" />
<asp:HiddenField ID="hfCorrectPct" runat="server" Value="0" />
<asp:HiddenField ID="hfWrongPct"   runat="server" Value="100" />

<script>
    // ── Score circle animation ──
    window.addEventListener('load', function () {
        var pct    = parseInt(document.getElementById('<%= hfScorePct.ClientID %>').value)   || 0;
        var cpct   = parseInt(document.getElementById('<%= hfCorrectPct.ClientID %>').value) || 0;
        var wpct   = parseInt(document.getElementById('<%= hfWrongPct.ClientID %>').value) || 100;
        var circle = document.getElementById('scoreCircle');
        var display = document.getElementById('scorePctDisplay');
        if (!circle || !display) return;

        var total = 2 * Math.PI * 68;
        var colour = pct >= 80 ? '#16a34a' : pct >= 60 ? '#f59e0b' : '#ef4444';
        circle.setAttribute('stroke', colour);
        display.style.color = colour;

        setTimeout(function () {
            circle.style.transition = 'stroke-dashoffset 1.2s ease';
            circle.setAttribute('stroke-dashoffset', total - (pct / 100) * total);
        }, 200);

        // Counter
        var cur = 0, step = Math.max(1, Math.ceil(pct / 60));
        var iv = setInterval(function () {
            cur = Math.min(cur + step, pct);
            display.innerText = cur + '%';
            if (cur >= pct) clearInterval(iv);
        }, 20);

        // Breakdown bar
        var bc = document.getElementById('barCorrect');
        var bw = document.getElementById('barWrong');
        if (bc && bw) {
            bc.style.width = cpct + '%';
            bw.style.width = wpct + '%';
        }
    });

    // ── Explanation toggle ──
    document.addEventListener('click', function (e) {
        var toggle = e.target.closest('.view-exp-toggle');
        if (!toggle) return;
        var body = toggle.nextElementSibling;
        if (!body || !body.classList.contains('exp-body')) return;
        body.classList.toggle('open');
        var icon = toggle.querySelector('i');
        if (icon) icon.style.transform = body.classList.contains('open') ? 'rotate(180deg)' : '';
    });
</script>

</form>
</body>
</html>