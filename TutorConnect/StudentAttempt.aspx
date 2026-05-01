<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="StudentAttempt.aspx.cs"
    Inherits="TutorConnect.StudentAttempt" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Quiz | TutorConnect</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
    <style>
        :root { --navy:#1B3C53; --navy2:#234C6A; --accent:#4A90D9; --bg:#f0f4f8; --muted:#6b7f8e; }
        *, *::before, *::after { box-sizing:border-box; margin:0; padding:0; }
        body { font-family:'DM Sans',sans-serif; background:var(--bg); color:var(--navy); min-height:100vh; user-select:none; }
        h1,h2,h3 { font-family:'Sora',sans-serif; }
        .topbar { background:var(--navy); display:flex; align-items:center; justify-content:space-between; padding:0 28px; height:54px; position:sticky; top:0; z-index:200; }
        .topbar-left { display:flex; align-items:center; gap:18px; }
        .tc-logo { display:flex; align-items:center; gap:9px; }
        .tc-logo-box {
            width:36px; height:36px;
            background:linear-gradient(135deg,#4A90D9 0%,#234C6A 100%);
            border-radius:9px;
            display:flex; align-items:center; justify-content:center;
            box-shadow:0 2px 8px rgba(74,144,217,0.35);
            flex-shrink:0;
        }
        .tc-logo-box svg { width:22px; height:22px; display:block; }
        .tc-logo-text { color:#fff; font-weight:700; font-size:.95rem; font-family:'Sora',sans-serif; }
        .topbar-divider { width:1px; height:24px; background:rgba(255,255,255,.2); }
        .quiz-title-bar { color:rgba(255,255,255,.88); font-size:.87rem; font-weight:500; max-width:360px; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }
        .topbar-right { display:flex; align-items:center; gap:14px; }
        .timer-box { display:flex; align-items:center; gap:7px; background:rgba(239,68,68,.18); border:1px solid rgba(239,68,68,.4); border-radius:8px; padding:5px 14px; color:#fca5a5; font-size:.9rem; font-weight:700; font-family:'Sora',sans-serif; }
        .timer-box.warning { background:rgba(239,68,68,.38); animation:blink 1s infinite; }
        @keyframes blink { 0%,100%{opacity:1} 50%{opacity:.55} }
        .btn-submit-top { padding:7px 18px; border-radius:8px; background:rgba(255,255,255,.12); border:1px solid rgba(255,255,255,.28); color:#fff; font-size:.83rem; font-weight:600; cursor:pointer; font-family:'Sora',sans-serif; }
        .top-avatar { width:34px; height:34px; border-radius:50%; background:linear-gradient(135deg,#4A90D9,#234C6A); display:flex; align-items:center; justify-content:center; color:#fff; font-weight:700; font-size:.82rem; font-family:'Sora',sans-serif; }
        .sec-banner { background:#f8fafc; border-bottom:1px solid #e2e8f0; text-align:center; padding:7px; font-size:.76rem; color:var(--muted); display:flex; align-items:center; justify-content:center; gap:6px; }
        .quiz-layout { max-width:1100px; margin:0 auto; padding:26px 20px; display:grid; grid-template-columns:1fr 300px; gap:22px; align-items:start; }
        .question-card { background:#fff; border-radius:16px; box-shadow:0 1px 6px rgba(0,0,0,.07); overflow:hidden; }
        .q-header { display:flex; align-items:center; justify-content:space-between; padding:14px 22px; border-bottom:1px solid #f1f5f9; }
        .q-badge { background:var(--accent); color:#fff; font-size:.76rem; font-weight:700; padding:4px 12px; border-radius:6px; font-family:'Sora',sans-serif; }
        .q-secure { display:flex; align-items:center; gap:6px; color:var(--muted); font-size:.76rem; }
        .q-meta { display:flex; align-items:center; gap:16px; font-size:.78rem; }
        .q-points { color:var(--muted); }
        .q-diff-medium { color:var(--accent); font-weight:600; }
        .q-diff-easy { color:#16a34a; font-weight:600; }
        .q-diff-hard { color:#dc2626; font-weight:600; }
        .q-body { padding:28px 28px 10px; }
        .q-text { font-size:1.06rem; font-weight:700; line-height:1.7; color:var(--navy); margin-bottom:20px; font-family:'Sora',sans-serif; }
        .q-image { width:100%; max-height:230px; object-fit:cover; border-radius:10px; margin-bottom:24px; border:1px solid #e2e8f0; }
        .options-list { display:flex; flex-direction:column; gap:12px; padding:0 28px 22px; }
        .option-item { display:flex; align-items:center; border:1.5px solid #e2e8f0; border-radius:12px; padding:14px 18px; cursor:pointer; transition:border-color .18s,background .18s; }
        .option-item:hover { border-color:var(--accent); background:#f0f7ff; }
        .option-item.selected { border-color:var(--navy2); background:#f0f5fa; }
        .opt-letter { width:32px; height:32px; border-radius:50%; background:#f0f4f8; display:flex; align-items:center; justify-content:center; font-size:.82rem; font-weight:700; color:var(--muted); font-family:'Sora',sans-serif; flex-shrink:0; transition:background .18s,color .18s; }
        .option-item.selected .opt-letter { background:var(--navy2); color:#fff; }
        .opt-text { flex:1; margin-left:14px; font-size:.92rem; color:var(--navy); font-weight:500; }
        .opt-check { color:var(--navy2); font-size:.9rem; opacity:0; transition:opacity .18s; }
        .option-item.selected .opt-check { opacity:1; }
        .q-footer { display:flex; align-items:center; justify-content:space-between; padding:16px 28px; border-top:1px solid #f1f5f9; }
        .q-footer-left { display:flex; gap:10px; }
        .btn-prev { padding:8px 18px; border-radius:9px; border:1.5px solid #e2e8f0; background:#fff; color:var(--navy); font-size:.83rem; font-weight:600; cursor:pointer; font-family:'Sora',sans-serif; }
        .btn-prev:hover { border-color:var(--accent); }
        .btn-mark { padding:8px 18px; border-radius:9px; border:1.5px solid #e2e8f0; background:#fff; color:var(--muted); font-size:.83rem; font-weight:500; cursor:pointer; font-family:'DM Sans',sans-serif; }
        .btn-mark:hover { border-color:var(--accent); color:var(--navy); }
        .btn-next { padding:9px 22px; border-radius:9px; background:var(--accent); color:#fff; font-size:.85rem; font-weight:700; cursor:pointer; border:none; font-family:'Sora',sans-serif; }
        .btn-next:hover { background:#3a7fc9; }
        .instructions { margin-top:14px; background:#f8fafc; border-radius:12px; padding:13px 18px; font-size:.77rem; color:var(--muted); line-height:1.7; border:1px solid #e8eef3; }
        .instructions strong { color:var(--navy); }
        .sidebar-panel { background:#fff; border-radius:16px; box-shadow:0 1px 6px rgba(0,0,0,.07); padding:20px; position:sticky; top:76px; }
        .sidebar-title { display:flex; align-items:center; gap:8px; font-family:'Sora',sans-serif; font-size:.92rem; font-weight:700; color:var(--navy); margin-bottom:16px; }
        .sidebar-title i { color:var(--muted); }
        .progress-stats { display:grid; grid-template-columns:1fr 1fr; gap:10px; margin-bottom:16px; }
        .prog-box { background:#f8fafc; border-radius:10px; padding:11px 12px; border:1px solid #e8eef3; }
        .prog-box-top { display:flex; align-items:center; gap:6px; margin-bottom:4px; }
        .prog-box-icon { color:var(--muted); font-size:.72rem; }
        .prog-box-label { font-size:.68rem; color:var(--muted); font-weight:500; text-transform:uppercase; letter-spacing:.04em; }
        .prog-box-val { font-size:1.45rem; font-weight:700; font-family:'Sora',sans-serif; color:var(--navy); line-height:1; }
        .prog-bar-wrap { margin-bottom:18px; }
        .prog-bar-top { display:flex; justify-content:space-between; font-size:.75rem; color:var(--muted); margin-bottom:5px; }
        .prog-bar-track { height:6px; background:#e8eef3; border-radius:3px; overflow:hidden; }
        .prog-bar-fill { height:100%; background:var(--accent); border-radius:3px; transition:width .4s ease; width:0; }
        .nav-label { font-size:.72rem; color:var(--muted); font-weight:600; text-transform:uppercase; letter-spacing:.05em; margin-bottom:10px; }
        .q-nav-grid { display:grid; grid-template-columns:repeat(5,1fr); gap:6px; margin-bottom:18px; }
        .q-nav-btn { width:100%; aspect-ratio:1; border-radius:50%; border:1.5px solid #e2e8f0; background:#fff; color:var(--muted); font-size:.78rem; font-weight:600; cursor:pointer; display:flex; align-items:center; justify-content:center; font-family:'Sora',sans-serif; }
        .q-nav-btn:hover { border-color:var(--accent); color:var(--navy); }
        .q-nav-btn.answered { background:#e8f4e8; border-color:#86d986; color:#16a34a; }
        .q-nav-btn.current  { background:var(--accent); border-color:var(--accent); color:#fff; }
        .q-nav-btn.marked   { background:#fee2e2; border-color:#fca5a5; color:#dc2626; }
        .legend { margin-bottom:18px; }
        .legend-title { font-size:.7rem; color:var(--muted); font-weight:700; text-transform:uppercase; letter-spacing:.06em; margin-bottom:8px; }
        .legend-grid { display:grid; grid-template-columns:1fr 1fr; gap:5px; }
        .legend-item { display:flex; align-items:center; gap:6px; font-size:.73rem; color:var(--muted); }
        .legend-dot { width:10px; height:10px; border-radius:50%; flex-shrink:0; }
        .ld-answered   { background:#86d986; }
        .ld-marked     { background:#fca5a5; }
        .ld-current    { background:var(--accent); }
        .ld-notvisited { background:#fff; border:1.5px solid #e2e8f0; }
        .btn-finalize { width:100%; padding:12px; background:linear-gradient(135deg,var(--navy),var(--navy2)); color:#fff; border:none; border-radius:10px; font-size:.88rem; font-weight:700; font-family:'Sora',sans-serif; cursor:pointer; }
        .toast { position:fixed; bottom:28px; left:50%; transform:translateX(-50%); background:#1a2e3b; color:#fff; padding:11px 22px; border-radius:10px; font-size:.83rem; display:flex; align-items:center; gap:9px; box-shadow:0 4px 20px rgba(0,0,0,.22); z-index:9999; opacity:0; pointer-events:none; transition:opacity .3s; }
        .toast.show { opacity:1; }
        .toast i { color:#4ade80; }
        .modal-overlay { position:fixed; inset:0; background:rgba(0,0,0,.45); z-index:500; display:none; align-items:center; justify-content:center; }
        .modal-overlay.open { display:flex; }
        .modal-box { background:#fff; border-radius:16px; padding:32px; max-width:420px; width:90%; box-shadow:0 8px 40px rgba(0,0,0,.18); }
        .modal-box h3 { font-size:1.1rem; font-weight:700; color:var(--navy); margin-bottom:8px; font-family:'Sora',sans-serif; }
        .modal-box p  { font-size:.85rem; color:var(--muted); line-height:1.65; margin-bottom:22px; }
        .modal-stats { display:flex; gap:12px; margin-bottom:22px; }
        .modal-stat { flex:1; background:#f8fafc; border-radius:10px; padding:12px; text-align:center; }
        .modal-stat-val { font-size:1.4rem; font-weight:700; font-family:'Sora',sans-serif; color:var(--navy); }
        .modal-stat-lbl { font-size:.72rem; color:var(--muted); margin-top:2px; }
        .modal-actions { display:flex; gap:10px; }
        .btn-modal-cancel { flex:1; padding:10px; border-radius:9px; border:1.5px solid #e2e8f0; background:#fff; color:var(--navy); font-weight:600; font-size:.84rem; cursor:pointer; font-family:'Sora',sans-serif; }
        .btn-modal-submit { flex:1; padding:10px; border-radius:9px; background:var(--navy); color:#fff; font-weight:700; font-size:.84rem; border:none; cursor:pointer; font-family:'Sora',sans-serif; }
    </style>
</head>
<body>
<form runat="server" id="frmQuiz">

    <asp:HiddenField ID="hfAttemptId"      runat="server" />
    <asp:HiddenField ID="hfQuizId"         runat="server" />
    <asp:HiddenField ID="hfCurrentIndex"   runat="server" Value="0" />
    <asp:HiddenField ID="hfTotalQuestions" runat="server" Value="0" />
    <asp:HiddenField ID="hfAnswersJson"    runat="server" Value="{}" />
    <asp:HiddenField ID="hfMarkedJson"     runat="server" Value="[]" />
    <asp:HiddenField ID="hfTimeLimitSec"   runat="server" Value="0" />
    <asp:HiddenField ID="hfSelectedOption" runat="server" />
    <asp:HiddenField ID="hfProgPct"        runat="server" Value="0" />
    <asp:HiddenField ID="hfNavAction"      runat="server" Value="" />

    <header class="topbar">
        <div class="topbar-left">
            <div class="tc-logo">
                <div class="tc-logo-box">
                    <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M12 3L2 8.5L12 14L22 8.5L12 3Z" fill="white" fill-opacity="0.95"/>
                        <path d="M6 11.2V16.5C6 16.5 8.5 19 12 19C15.5 19 18 16.5 18 16.5V11.2L12 14.5L6 11.2Z" fill="white" fill-opacity="0.75"/>
                        <line x1="22" y1="8.5" x2="22" y2="14" stroke="white" stroke-width="1.6" stroke-linecap="round"/>
                        <circle cx="22" cy="14.8" r="1.1" fill="white" fill-opacity="0.9"/>
                    </svg>
                </div>
                <span class="tc-logo-text">TutorConnect</span>
            </div>
            <div class="topbar-divider"></div>
            <span class="quiz-title-bar"><asp:Label ID="lblQuizTitle" runat="server" Text="Quiz" /></span>
        </div>
        <div class="topbar-right">
            <div class="timer-box" id="timerBox">
                <i class="fa-regular fa-clock"></i>
                <span id="timerDisplay">--:--</span>
            </div>
            <button type="button" class="btn-submit-top" onclick="openSubmitModal()">Submit Quiz</button>
            <div class="top-avatar"><asp:Label ID="lblTopInitial" runat="server" Text="S" /></div>
        </div>
    </header>

    <div class="sec-banner">
        <i class="fa-regular fa-circle-info"></i>
        Do not refresh this page or navigate away. Your session is being monitored for secure examination.
    </div>

    <div class="quiz-layout">
        <div>
            <div class="question-card">
                <div class="q-header">
                    <div style="display:flex;align-items:center;gap:10px;">
                        <span class="q-badge"><asp:Label ID="lblQBadge" runat="server" Text="Question 1 of 1" /></span>
                        <span class="q-secure"><i class="fa-solid fa-shield-halved"></i> Secure Context</span>
                    </div>
                    <div class="q-meta">
                        <span class="q-points">Points: <asp:Label ID="lblPoints" runat="server" Text="4.0" /></span>
                        <span>Difficulty: <asp:Label ID="lblDifficulty" runat="server" Text="Medium" CssClass="q-diff-medium" /></span>
                    </div>
                </div>
                <div class="q-body">
                    <div class="q-text"><asp:Label ID="lblQuestionText" runat="server" Text="" /></div>
                    <asp:Image ID="imgQuestion" runat="server" CssClass="q-image" Visible="false" AlternateText="Question Image" />
                </div>
                <div class="options-list">
                    <div class="option-item" id="optA" onclick="selectOption('A')">
                        <span class="opt-letter">A</span>
                        <span class="opt-text"><asp:Label ID="lblOptA" runat="server" Text="" /></span>
                        <i class="fa-solid fa-check opt-check"></i>
                    </div>
                    <div class="option-item" id="optB" onclick="selectOption('B')">
                        <span class="opt-letter">B</span>
                        <span class="opt-text"><asp:Label ID="lblOptB" runat="server" Text="" /></span>
                        <i class="fa-solid fa-check opt-check"></i>
                    </div>
                    <div class="option-item" id="optC" onclick="selectOption('C')">
                        <span class="opt-letter">C</span>
                        <span class="opt-text"><asp:Label ID="lblOptC" runat="server" Text="" /></span>
                        <i class="fa-solid fa-check opt-check"></i>
                    </div>
                    <div class="option-item" id="optD" onclick="selectOption('D')">
                        <span class="opt-letter">D</span>
                        <span class="opt-text"><asp:Label ID="lblOptD" runat="server" Text="" /></span>
                        <i class="fa-solid fa-check opt-check"></i>
                    </div>
                </div>
                <div class="q-footer">
                    <div class="q-footer-left">
                        <asp:Button ID="btnPrev" runat="server" Text="Previous"
                            CssClass="btn-prev" OnClick="btnPrev_Click" />
                        <asp:Button ID="btnMark" runat="server" Text="Mark for Review"
                            CssClass="btn-mark" OnClick="btnMark_Click" />
                    </div>
                    <asp:Button ID="btnNext" runat="server" Text="Save and Next"
                        CssClass="btn-next" OnClick="btnNext_Click" />
                </div>
            </div>
            <div class="instructions">
                <i class="fa-regular fa-circle-info" style="margin-right:5px;"></i>
                <strong>Instructions:</strong> Answers are automatically saved as you click Next.
                You can navigate between questions using the sidebar grid.
                Ensure you have answered all questions before final submission.
            </div>
        </div>

        <div class="sidebar-panel">
            <div class="sidebar-title"><i class="fa-regular fa-circle-question"></i> Exam Progress</div>
            <div class="progress-stats">
                <div class="prog-box">
                    <div class="prog-box-top"><i class="fa-solid fa-circle-check prog-box-icon"></i><span class="prog-box-label">Answered</span></div>
                    <div class="prog-box-val"><asp:Label ID="lblAnsweredCount"   runat="server" Text="0" /></div>
                </div>
                <div class="prog-box">
                    <div class="prog-box-top"><i class="fa-regular fa-clock prog-box-icon"></i><span class="prog-box-label">Not Visited</span></div>
                    <div class="prog-box-val"><asp:Label ID="lblNotVisitedCount" runat="server" Text="0" /></div>
                </div>
                <div class="prog-box">
                    <div class="prog-box-top"><i class="fa-solid fa-bookmark prog-box-icon"></i><span class="prog-box-label">Marked</span></div>
                    <div class="prog-box-val"><asp:Label ID="lblMarkedCount"     runat="server" Text="0" /></div>
                </div>
                <div class="prog-box">
                    <div class="prog-box-top"><i class="fa-solid fa-arrow-right prog-box-icon"></i><span class="prog-box-label">Remaining</span></div>
                    <div class="prog-box-val"><asp:Label ID="lblRemainingCount"  runat="server" Text="0" /></div>
                </div>
            </div>
            <div class="prog-bar-wrap">
                <div class="prog-bar-top">
                    <span>Questions Navigation</span>
                    <span><asp:Label ID="lblProgressPct" runat="server" Text="0" />% Complete</span>
                </div>
                <div class="prog-bar-track">
                    <div class="prog-bar-fill" id="progBarFill"></div>
                </div>
            </div>
            <div class="nav-label">Questions Navigation</div>
            <div class="q-nav-grid">
                <asp:Repeater ID="rptNavButtons" runat="server">
                    <ItemTemplate>
                        <button type="button"
                            class='q-nav-btn <%# Eval("CssState") %>'
                            onclick='navToQuestion(<%# Eval("Index") %>)'>
                            <%# Eval("DisplayNum") %>
                        </button>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
            <div class="legend">
                <div class="legend-title">Legend</div>
                <div class="legend-grid">
                    <div class="legend-item"><div class="legend-dot ld-answered"></div> Answered</div>
                    <div class="legend-item"><div class="legend-dot ld-marked"></div> Not Answered</div>
                    <div class="legend-item"><div class="legend-dot ld-marked"></div> Marked</div>
                    <div class="legend-item"><div class="legend-dot ld-current"></div> Current</div>
                    <div class="legend-item"><div class="legend-dot ld-notvisited"></div> Not Visited</div>
                </div>
            </div>
            <button type="button" class="btn-finalize" onclick="openSubmitModal()">Finalize and Submit</button>
        </div>
    </div>

    <div class="modal-overlay" id="submitModal">
        <div class="modal-box">
            <h3>Submit Quiz?</h3>
            <p>Once submitted, you cannot change your answers. Please review your progress below.</p>
            <div class="modal-stats">
                <div class="modal-stat"><div class="modal-stat-val" id="mAnswered">0</div><div class="modal-stat-lbl">Answered</div></div>
                <div class="modal-stat"><div class="modal-stat-val" id="mUnanswered">0</div><div class="modal-stat-lbl">Unanswered</div></div>
                <div class="modal-stat"><div class="modal-stat-val" id="mMarked">0</div><div class="modal-stat-lbl">Marked</div></div>
            </div>
            <div class="modal-actions">
                <button type="button" class="btn-modal-cancel" onclick="closeSubmitModal()">Continue Exam</button>
                <asp:Button ID="btnFinalSubmit" runat="server" Text="Submit Now"
                    CssClass="btn-modal-submit" OnClick="btnFinalSubmit_Click" />
            </div>
        </div>
    </div>

    <div class="toast" id="toast">
        <i class="fa-solid fa-circle-check"></i>
        <span id="toastMsg">Answer saved successfully</span>
    </div>

<script>
    var hfSelected = document.getElementById('<%= hfSelectedOption.ClientID %>');
    var hfIndex = document.getElementById('<%= hfCurrentIndex.ClientID %>');
    var hfTotal = document.getElementById('<%= hfTotalQuestions.ClientID %>');
    var hfTimeSec = document.getElementById('<%= hfTimeLimitSec.ClientID %>');
    var hfProgPct   = document.getElementById('<%= hfProgPct.ClientID %>');
    var hfNavAction = document.getElementById('<%= hfNavAction.ClientID %>');

    var totalQ      = parseInt(hfTotal.value)   || 0;
    var timeSec     = parseInt(hfTimeSec.value) || 0;
    var timerIntvl;

    // ── Progress bar width via JS ──────────────────────────────────────────
    document.getElementById('progBarFill').style.width =
        (parseInt(hfProgPct.value) || 0) + '%';

    // ── Restore selected answer highlight after every postback ─────────────
    (function () {
        var saved = hfSelected.value;
        if (saved) highlightOption(saved);
    })();

    // ── Timer: only starts once questions are loaded ───────────────────────
    function startTimer() {
        if (timeSec <= 0 || totalQ === 0) return;
        timerIntvl = setInterval(function () {
            if (timeSec <= 0) {
                clearInterval(timerIntvl);
                quizSubmitted = true;
                document.getElementById('<%= btnFinalSubmit.ClientID %>').click();
                return;
            }
            timeSec--;
            var m = Math.floor(timeSec / 60);
            var s = timeSec % 60;
            document.getElementById('timerDisplay').innerText =
                String(m).padStart(2, '0') + ':' + String(s).padStart(2, '0');
            if (timeSec < 120)
                document.getElementById('timerBox').classList.add('warning');
        }, 1000);
    }

    // ── Leave-guard: warn if navigating away mid-quiz ──────────────────────
    var quizSubmitted = false;

    window.addEventListener('beforeunload', function (e) {
        if (!quizSubmitted && totalQ > 0) {
            e.preventDefault();
            e.returnValue = '';
        }
    });

    // Mark as submitted so the redirect after final submit is not blocked
    document.getElementById('<%= btnFinalSubmit.ClientID %>')
        .addEventListener('click', function () {
            quizSubmitted = true;
        });

    // ── Option selection ───────────────────────────────────────────────────
    function highlightOption(letter) {
        ['A', 'B', 'C', 'D'].forEach(function (l) {
            var el = document.getElementById('opt' + l);
            if (el) el.classList.remove('selected');
        });
        var el = document.getElementById('opt' + letter);
        if (el) el.classList.add('selected');
    }

    function selectOption(letter) {
        highlightOption(letter);
        hfSelected.value = letter;
    }

    // ── Sidebar navigation ─────────────────────────────────────────────────
    function navToQuestion(idx) {
        hfIndex.value     = idx;
        hfNavAction.value = 'nav';
        document.getElementById('<%= btnNext.ClientID %>').click();
    }

    // ── Submit modal ───────────────────────────────────────────────────────
    function openSubmitModal() {
        var ans = parseInt(document.getElementById('<%= lblAnsweredCount.ClientID %>').innerText) || 0;
        var mkd = parseInt(document.getElementById('<%= lblMarkedCount.ClientID %>').innerText) || 0;
        document.getElementById('mAnswered').innerText = ans;
        document.getElementById('mUnanswered').innerText = Math.max(0, totalQ - ans);
        document.getElementById('mMarked').innerText = mkd;
        document.getElementById('submitModal').classList.add('open');
    }

    function closeSubmitModal() {
        document.getElementById('submitModal').classList.remove('open');
    }

    // ── Toast ──────────────────────────────────────────────────────────────
    function showToast(msg) {
        var t = document.getElementById('toast');
        document.getElementById('toastMsg').innerText = msg;
        t.classList.add('show');
        setTimeout(function () { t.classList.remove('show'); }, 2800);
    }

    // ── Kick off timer after page fully loads ──────────────────────────────
    window.addEventListener('load', startTimer);
</script>
</form>
</body>
</html>