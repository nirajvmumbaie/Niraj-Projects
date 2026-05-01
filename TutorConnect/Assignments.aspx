<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Assignments.aspx.cs" Inherits="TutorConnect.Assignments" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1.0"/>
<title>My Assignments – TutorConnect</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet"/>
<script src="https://cdn.tailwindcss.com"></script>
<script>tailwind.config={theme:{extend:{colors:{primary:'#1B3C53',secondary:'#234C6A',accent:'#456882'}}}}</script>
<style>
*{font-family:'Inter',sans-serif}body{background:#F4F6F9}
::-webkit-scrollbar{width:3px}::-webkit-scrollbar-thumb{background:#456882;border-radius:4px}
.badge-pending  {background:#FEF9EC;color:#A16207;border:1px solid #FDE68A}
.badge-upcoming {background:#EEF2FF;color:#4338CA;border:1px solid #C7D2FE}
.badge-completed{background:#ECFDF5;color:#065F46;border:1px solid #A7F3D0}
.badge-overdue  {background:#FFF1F2;color:#9F1239;border:1px solid #FECDD3}
.chip-math   {background:#EFF6FF;color:#1D4ED8;border:1px solid #BFDBFE}
.chip-english{background:#F0FDF4;color:#15803D;border:1px solid #BBF7D0}
.chip-science{background:#FFF7ED;color:#C2410C;border:1px solid #FED7AA}
.chip-history{background:#FAF5FF;color:#7E22CE;border:1px solid #E9D5FF}
.chip-default{background:#F8FAFC;color:#475569;border:1px solid #E2E8F0}
.acard{transition:transform .18s cubic-bezier(.4,0,.2,1),box-shadow .18s}
.acard:hover{transform:translateY(-2px);box-shadow:0 8px 28px rgba(27,60,83,.12)}
.tab-on {background:#1B3C53;color:#fff}
.tab-off{background:#fff;color:#64748B;border:1px solid #E2E8F0}
.tab-off:hover{border-color:#456882;color:#234C6A}
.uzone{border:1.5px dashed #CBD5E1;border-radius:12px;padding:24px;text-align:center;cursor:pointer;transition:.15s}
.uzone:hover,.uzone.dov{border-color:#234C6A;background:#EFF6FF}
#dBd,#sBd{backdrop-filter:blur(6px);animation:fi .2s ease}
@keyframes fi{from{opacity:0}to{opacity:1}}
@keyframes su{from{transform:translateY(24px);opacity:0}to{transform:translateY(0);opacity:1}}
.sheet{animation:su .2s cubic-bezier(.4,0,.2,1)}
.pbar{transition:width .7s cubic-bezier(.4,0,.2,1)}
.si-b{background:linear-gradient(135deg,#EFF6FF,#DBEAFE)}
.si-a{background:linear-gradient(135deg,#FFFBEB,#FEF3C7)}
.si-g{background:linear-gradient(135deg,#ECFDF5,#D1FAE5)}
.inp{width:100%;padding:10px 12px 10px 38px;border:1px solid #D1D9E0;border-radius:10px;font-size:13px;color:#1E293B;background:#fff;outline:none;transition:border-color .15s,box-shadow .15s}
.inp:focus{border-color:#234C6A;box-shadow:0 0 0 3px rgba(35,76,106,.12)}
.inp::placeholder{color:#94A3B8}
textarea.inp{padding-top:10px;resize:none}
.ok{background:#ECFDF5;border:1px solid #A7F3D0;color:#065F46;border-radius:12px;padding:12px 16px;font-size:13px;font-weight:500;display:flex;align-items:center;gap:8px}
.er{background:#FFF1F2;border:1px solid #FECDD3;color:#9F1239;border-radius:12px;padding:12px 16px;font-size:13px;font-weight:500;display:flex;align-items:center;gap:8px}
.req{color:#E11D48}
</style>
</head>
<body class="min-h-screen pb-24">
<form id="form1" runat="server">

<%-- HEADER --%>
<header class="bg-primary sticky top-0 z-40" style="box-shadow:0 4px 24px rgba(27,60,83,.18)">
  <div class="max-w-2xl mx-auto px-4 py-3.5 flex items-center justify-between">
    <div class="flex items-center gap-3">
      <div class="w-9 h-9 rounded-xl flex items-center justify-center" style="background:rgba(255,255,255,.13)">
        <svg width="20" height="20" fill="none" stroke="#fff" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
          <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
          <polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/>
        </svg>
      </div>
      <div>
        <p class="text-white font-semibold text-base leading-tight">My Assignments</p>
        <p class="text-white/50 text-xs mt-0.5"><asp:Literal ID="ltlTerm" runat="server"/></p>
      </div>
    </div>
    <div class="flex items-center gap-2">
      <button type="button" class="w-9 h-9 rounded-xl flex items-center justify-center relative" style="background:rgba(255,255,255,.10)">
        <svg width="18" height="18" fill="none" stroke="#fff" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
          <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/>
        </svg>
        <span class="absolute top-1.5 right-1.5 w-2 h-2 bg-red-400 rounded-full ring-2 ring-primary"></span>
      </button>
      <div class="w-9 h-9 rounded-xl flex items-center justify-center text-white font-semibold text-sm"
           style="background:rgba(69,104,130,.7);border:1.5px solid rgba(255,255,255,.25)">
        <asp:Literal ID="ltlInitial" runat="server">S</asp:Literal>
      </div>
    </div>
  </div>
</header>

<main class="max-w-2xl mx-auto px-4 pt-5">

  <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="mb-4">
    <asp:Literal ID="ltlMsg" runat="server"/>
  </asp:Panel>

  <%-- STATS --%>
  <div class="bg-white rounded-2xl border border-gray-100 p-4 mb-5" style="box-shadow:0 2px 12px rgba(27,60,83,.07)">
    <div class="flex items-center justify-between mb-3">
      <span class="text-sm font-semibold text-gray-700">Overview</span>
    </div>
    <div class="grid grid-cols-3 divide-x divide-gray-100">
      <div class="flex flex-col items-center pr-4">
        <div class="w-11 h-11 rounded-xl flex items-center justify-center mb-2 si-b">
          <svg width="19" height="19" fill="none" stroke="#234C6A" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
            <polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/>
          </svg>
        </div>
        <span class="text-2xl font-bold text-primary"><asp:Literal ID="ltlTotal" runat="server">0</asp:Literal></span>
        <span class="text-xs text-gray-400 uppercase tracking-wide mt-0.5">Total</span>
      </div>
      <div class="flex flex-col items-center px-4">
        <div class="w-11 h-11 rounded-xl flex items-center justify-center mb-2 si-a">
          <svg width="19" height="19" fill="none" stroke="#D97706" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
            <circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>
          </svg>
        </div>
        <span class="text-2xl font-bold" style="color:#D97706"><asp:Literal ID="ltlPending" runat="server">0</asp:Literal></span>
        <span class="text-xs text-gray-400 uppercase tracking-wide mt-0.5">Pending</span>
      </div>
      <div class="flex flex-col items-center pl-4">
        <div class="w-11 h-11 rounded-xl flex items-center justify-center mb-2 si-g">
          <svg width="19" height="19" fill="none" stroke="#059669" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/>
          </svg>
        </div>
        <span class="text-2xl font-bold" style="color:#059669"><asp:Literal ID="ltlDone" runat="server">0</asp:Literal></span>
        <span class="text-xs text-gray-400 uppercase tracking-wide mt-0.5">Done</span>
      </div>
    </div>
    <div class="mt-4 pt-3 border-t border-gray-50">
      <div class="flex justify-between text-xs text-gray-400 mb-2">
        <span>Completion rate</span>
        <span class="font-semibold text-secondary"><asp:Literal ID="ltlPercent" runat="server">0</asp:Literal>%</span>
      </div>
      <div class="w-full bg-gray-100 rounded-full h-2 overflow-hidden">
        <div id="progressBar" class="pbar h-2 rounded-full"
             style="background:linear-gradient(90deg,#1B3C53,#456882);width:0%"
             data-width="<%# ProgressPercent %>%"></div>
      </div>
    </div>
  </div>

  <%-- TABS --%>
  <div class="flex gap-2 mb-5 overflow-x-auto pb-1">
    <asp:LinkButton ID="btnTabAll"       runat="server" CommandArgument="All"       OnCommand="FilterTab_Command" CssClass="shrink-0 px-4 py-2 rounded-full text-xs font-semibold tab-on  transition-all">All</asp:LinkButton>
    <asp:LinkButton ID="btnTabPending"   runat="server" CommandArgument="Pending"   OnCommand="FilterTab_Command" CssClass="shrink-0 px-4 py-2 rounded-full text-xs font-semibold tab-off transition-all">Pending</asp:LinkButton>
    <asp:LinkButton ID="btnTabUpcoming"  runat="server" CommandArgument="Upcoming"  OnCommand="FilterTab_Command" CssClass="shrink-0 px-4 py-2 rounded-full text-xs font-semibold tab-off transition-all">Upcoming</asp:LinkButton>
    <asp:LinkButton ID="btnTabCompleted" runat="server" CommandArgument="Completed" OnCommand="FilterTab_Command" CssClass="shrink-0 px-4 py-2 rounded-full text-xs font-semibold tab-off transition-all">Completed</asp:LinkButton>
  </div>

  <%-- EMPTY STATE --%>
  <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
    <div class="flex flex-col items-center py-24 text-center">
      <div class="w-20 h-20 rounded-2xl flex items-center justify-center mb-4 si-b">
        <svg width="36" height="36" fill="none" stroke="#234C6A" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
          <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
          <polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/>
        </svg>
      </div>
      <h3 class="text-base font-semibold text-gray-500 mb-1">No assignments found</h3>
      <p class="text-sm text-gray-400 max-w-xs leading-relaxed">Your tutors haven't sent any assignments here yet.</p>
    </div>
  </asp:Panel>

  <%-- CARDS --%>
  <asp:Repeater ID="rptAssignments" runat="server" OnItemCommand="rptAssignments_ItemCommand">
    <ItemTemplate>
    <article class="acard bg-white rounded-2xl border border-gray-100 mb-4" style="box-shadow:0 2px 12px rgba(27,60,83,.07)">
      <div class="p-4">
        <div class="flex items-center justify-between mb-3">
          <span class='<%# GetSubjectChip(Eval("Subject").ToString()) %> text-xs font-semibold px-3 py-1 rounded-full'><%# Eval("Subject") %></span>
          <span class='<%# GetStatusBadge(Eval("AssignmentStatus").ToString()) %> text-xs font-semibold px-3 py-1 rounded-full'>
            <%# GetStatusIcon(Eval("AssignmentStatus").ToString()) %><%# Eval("AssignmentStatus").ToString().ToUpper() %>
          </span>
        </div>
        <h3 class="font-semibold text-gray-800 text-sm leading-snug mb-3"><%# Eval("Title") %></h3>
        <div class="grid grid-cols-2 gap-3 mb-3">
          <div>
            <p class="text-xs text-gray-400 uppercase tracking-wider mb-1">Assigned</p>
            <div class="flex items-center gap-1.5 text-xs text-gray-600 font-medium">
              <svg width="13" height="13" fill="none" stroke="#94A3B8" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
              <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %>
            </div>
          </div>
          <div>
            <p class="text-xs text-gray-400 uppercase tracking-wider mb-1">Deadline</p>
            <div class='<%# "flex items-center gap-1.5 text-xs font-semibold " + GetDeadlineClass(Eval("DueDate"),Eval("AssignmentStatus").ToString()) %>'>
              <svg width="13" height="13" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
              <%# Eval("DueDate") != DBNull.Value ? Convert.ToDateTime(Eval("DueDate")).ToString("MMM dd, yyyy") : "No deadline" %>
            </div>
          </div>
        </div>
        <div class="flex items-center justify-between py-3 border-t border-b border-gray-50 mb-3">
          <div class="flex items-center gap-2.5">
            <div class="w-8 h-8 rounded-full flex items-center justify-center text-white font-semibold text-xs shrink-0"
                 style="background:linear-gradient(135deg,#1B3C53,#456882)">
              <%# Eval("TutorName").ToString().Length > 0 ? Eval("TutorName").ToString()[0].ToString().ToUpper() : "T" %>
            </div>
            <div>
              <p class="text-xs text-gray-400">Tutor</p>
              <p class="text-xs font-semibold text-gray-700"><%# Eval("TutorName") %></p>
            </div>
          </div>
          <asp:Panel runat="server" Visible='<%# Eval("Grade") != DBNull.Value %>'>
            <span style="font-size:11px;font-weight:600;padding:4px 10px;border-radius:8px;background:#ECFDF5;color:#065F46;border:1px solid #A7F3D0">
              Grade: <%# Eval("Grade") %>
            </span>
          </asp:Panel>
        </div>
        <asp:Panel runat="server" Visible='<%# Eval("AssignmentStatus").ToString() != "Completed" %>'>
          <asp:LinkButton runat="server" CommandName="Submit" CommandArgument='<%# Eval("AssignmentId") %>'
            CssClass="block w-full text-center text-white font-semibold py-3 rounded-xl text-sm mb-3 transition-all"
            style="background:linear-gradient(135deg,#1B3C53,#234C6A);box-shadow:0 4px 14px rgba(27,60,83,.25)">
            <svg width="14" height="14" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"
                 style="display:inline;vertical-align:middle;margin-right:5px;margin-top:-2px">
              <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/>
            </svg>
            Submit Assignment
          </asp:LinkButton>
        </asp:Panel>
        <asp:Panel runat="server" Visible='<%# Eval("AssignmentStatus").ToString() == "Completed" %>'>
          <div class="flex items-center justify-center gap-2 text-sm font-semibold py-2.5 rounded-xl mb-3"
               style="background:#ECFDF5;border:1px solid #A7F3D0;color:#065F46">
            <svg width="15" height="15" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
              <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/>
            </svg>
            Submitted Successfully
          </div>
        </asp:Panel>
        <div class="flex items-center justify-center gap-6 pt-2 border-t border-gray-50">
          <asp:LinkButton runat="server" CommandName="Details" CommandArgument='<%# Eval("AssignmentId") %>'
            CssClass="text-xs text-gray-500 font-medium hover:text-secondary transition-colors flex items-center gap-1">
            <svg width="12" height="12" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
            View Details
          </asp:LinkButton>
          <asp:LinkButton runat="server" CommandName="Resources" CommandArgument='<%# Eval("AssignmentId") %>'
            CssClass="text-xs text-gray-500 font-medium hover:text-secondary transition-colors flex items-center gap-1">
            <svg width="12" height="12" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><path d="M21.44 11.05l-9.19 9.19a6 6 0 0 1-8.49-8.49l9.19-9.19a4 4 0 0 1 5.66 5.66l-9.2 9.19a2 2 0 0 1-2.83-2.83l8.49-8.48"/></svg>
            Resources
          </asp:LinkButton>
        </div>
      </div>
    </article>
    </ItemTemplate>
  </asp:Repeater>

</main>

<%-- DETAIL MODAL --%>
<asp:Panel ID="pnlDetail" runat="server" Visible="false">
  <div id="dBd" class="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-0 sm:p-4" style="background:rgba(15,23,42,.55)">
    <div class="sheet bg-white w-full max-w-lg rounded-t-3xl sm:rounded-2xl overflow-hidden" style="max-height:92vh;box-shadow:0 24px 60px rgba(27,60,83,.22)">
      <div class="sm:hidden w-10 h-1 bg-gray-200 rounded-full mx-auto mt-3 mb-2"></div>
      <div class="sticky top-0 bg-white px-5 pt-4 pb-3.5 border-b border-gray-100 flex items-center justify-between z-10">
        <h2 class="text-sm font-semibold text-primary">Assignment Details</h2>
        <asp:LinkButton ID="btnCloseDetail" runat="server" OnClick="btnCloseDetail_Click"
          CssClass="w-8 h-8 flex items-center justify-center rounded-full transition-colors"
          style="background:#F1F5F9;color:#64748B">
          <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
        </asp:LinkButton>
      </div>
      <div class="p-5 overflow-y-auto" style="max-height:calc(92vh - 68px)">
        <asp:Literal ID="ltlDetailContent" runat="server"/>
      </div>
    </div>
  </div>
</asp:Panel>

<%-- SUBMIT MODAL --%>
<asp:Panel ID="pnlSubmit" runat="server" Visible="false">
  <div id="sBd" class="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-0 sm:p-4" style="background:rgba(15,23,42,.55)">
    <div class="sheet bg-white w-full max-w-lg rounded-t-3xl sm:rounded-2xl overflow-hidden" style="box-shadow:0 24px 60px rgba(27,60,83,.22)">
      <div class="sm:hidden w-10 h-1 bg-gray-200 rounded-full mx-auto mt-3 mb-2"></div>
      <div class="px-5 pt-4 pb-3.5 border-b border-gray-100 flex items-center justify-between">
        <div>
          <h2 class="text-sm font-semibold text-primary">Submit Assignment</h2>
          <p class="text-xs text-gray-400 mt-0.5"><asp:Literal ID="ltlSubmitTitle" runat="server"/></p>
        </div>
        <asp:LinkButton ID="btnCloseSubmit" runat="server" OnClick="btnCloseSubmit_Click"
          CssClass="w-8 h-8 flex items-center justify-center rounded-full"
          style="background:#F1F5F9;color:#64748B">
          <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
        </asp:LinkButton>
      </div>
      <div class="p-5 overflow-y-auto" style="max-height:calc(92vh - 68px)">
        <asp:HiddenField ID="hfSubmitId" runat="server"/>
        <asp:Panel ID="pnlInstructions" runat="server"
          CssClass="rounded-xl p-4 mb-4 flex items-start gap-3"
          style="background:#FFFBEB;border:1px solid #FDE68A">
          <svg width="15" height="15" fill="none" stroke="#D97706" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24" class="shrink-0 mt-0.5">
            <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
          </svg>
          <div>
            <p class="text-xs font-semibold mb-1" style="color:#92400E">Instructions</p>
            <p class="text-xs leading-relaxed" style="color:#B45309"><asp:Literal ID="ltlInstructions" runat="server"/></p>
          </div>
        </asp:Panel>
        <asp:Panel ID="pnlDlWarn" runat="server" Visible="false"
          CssClass="rounded-xl p-3 mb-4 flex items-center gap-2.5"
          style="background:#FFF1F2;border:1px solid #FECDD3">
          <svg width="15" height="15" fill="none" stroke="#E11D48" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24" class="shrink-0">
            <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/>
            <line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/>
          </svg>
          <p class="text-xs font-semibold" style="color:#9F1239"><asp:Literal ID="ltlDlWarn" runat="server"/></p>
        </asp:Panel>
        <asp:ValidationSummary ID="valSummary" runat="server" ValidationGroup="SF"
          CssClass="text-xs rounded-xl px-4 py-3 mb-4"
          style="background:#FFF1F2;border:1px solid #FECDD3;color:#9F1239"/>
        <div class="mb-4">
          <label class="block text-xs font-semibold uppercase tracking-wider mb-1.5" style="color:#64748B">
            Notes <span class="normal-case font-normal" style="color:#CBD5E1">(optional)</span>
          </label>
          <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="3" MaxLength="1000"
            placeholder="Add any notes for your tutor…" CssClass="inp"/>
        </div>
        <div class="mb-5">
          <label class="block text-xs font-semibold uppercase tracking-wider mb-1.5" style="color:#64748B">
            Upload PDF <span class="req">*</span>
          </label>
          <div id="uZone" class="uzone"
               onclick="document.getElementById('<%= fuPdf.ClientID %>').click()"
               ondragover="dOv(event)" ondragleave="dLv(event)" ondrop="dDp(event)">
            <div id="upD">
              <div class="w-10 h-10 rounded-xl flex items-center justify-center mx-auto mb-2" style="background:linear-gradient(135deg,#EFF6FF,#DBEAFE)">
                <svg width="20" height="20" fill="none" stroke="#234C6A" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                  <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/>
                </svg>
              </div>
              <p class="text-sm font-semibold text-gray-600 mb-0.5">Drop PDF here or click to browse</p>
              <p class="text-xs text-gray-400">PDF only · Max 10 MB</p>
            </div>
            <div id="upS" class="hidden">
              <div class="w-10 h-10 rounded-xl flex items-center justify-center mx-auto mb-2" style="background:linear-gradient(135deg,#ECFDF5,#D1FAE5)">
                <svg width="20" height="20" fill="none" stroke="#059669" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24">
                  <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/>
                </svg>
              </div>
              <p id="sFn" class="text-sm font-semibold mb-0.5" style="color:#059669"></p>
              <p class="text-xs text-gray-400">Click to change</p>
            </div>
          </div>
          <asp:FileUpload ID="fuPdf" runat="server" CssClass="hidden" onchange="fSel(this)"/>
          <asp:RequiredFieldValidator ID="rfvPdf" runat="server" ControlToValidate="fuPdf"
            ValidationGroup="SF" ErrorMessage="Please upload your assignment PDF."
            Display="Dynamic" CssClass="text-xs mt-1.5 block" style="color:#E11D48"/>
        </div>
        <asp:Button ID="btnSubmit" runat="server" Text="Submit Assignment"
          ValidationGroup="SF" OnClick="btnSubmit_Click"
          CssClass="w-full text-white font-semibold py-3.5 rounded-xl text-sm cursor-pointer transition-all"
          style="background:linear-gradient(135deg,#1B3C53,#234C6A);border:none;box-shadow:0 6px 20px rgba(27,60,83,.28)"/>
        <p class="text-center text-xs mt-3" style="color:#94A3B8">Your tutor will be notified once submitted.</p>
      </div>
    </div>
  </div>
</asp:Panel>

<%-- BOTTOM NAV --%>
<nav class="fixed bottom-0 left-0 right-0 z-30 bg-white border-t border-gray-100" style="box-shadow:0 -4px 20px rgba(27,60,83,.08)">
  <div class="max-w-2xl mx-auto px-2">
    <div class="flex items-center justify-around py-2">
      <a href="StudentDashboard.aspx" class="flex flex-col items-center gap-1 px-5 py-2 rounded-xl hover:bg-gray-50 transition-colors" style="color:#94A3B8">
        <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
        <span class="text-xs font-medium">Home</span>
      </a>
      <a href="Assignments.aspx" class="flex flex-col items-center gap-1 px-5 py-2 rounded-xl" style="background:#EFF6FF;color:#1B3C53">
        <svg width="20" height="20" fill="none" stroke="#1B3C53" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/></svg>
        <span class="text-xs font-semibold">Tasks</span>
      </a>
      <a href="StudentBooking.aspx" class="flex flex-col items-center gap-1 px-5 py-2 rounded-xl hover:bg-gray-50 transition-colors" style="color:#94A3B8">
        <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/><polyline points="9 16 11 18 15 14"/></svg>
        <span class="text-xs font-medium">History</span>
      </a>
      <a href="FindTutors.aspx" class="flex flex-col items-center gap-1 px-5 py-2 rounded-xl hover:bg-gray-50 transition-colors" style="color:#94A3B8">
        <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
        <span class="text-xs font-medium">Tutors</span>
      </a>
    </div>
  </div>
</nav>

<script>
function fSel(i){
  if(!i.files||!i.files[0])return;
  var f=i.files[0];
  if(f.type!=='application/pdf'){alert('PDF only');i.value='';return}
  if(f.size>10485760){alert('Max 10 MB');i.value='';return}
  document.getElementById('sFn').textContent=f.name;
  document.getElementById('upD').classList.add('hidden');
  document.getElementById('upS').classList.remove('hidden');
}
function dOv(e){e.preventDefault();document.getElementById('uZone').classList.add('dov')}
function dLv(){document.getElementById('uZone').classList.remove('dov')}
function dDp(e){
  e.preventDefault();dLv();
  var f=e.dataTransfer.files;
  if(f.length&&f[0].type==='application/pdf'){
    document.getElementById('sFn').textContent=f[0].name;
    document.getElementById('upD').classList.add('hidden');
    document.getElementById('upS').classList.remove('hidden');
  } else alert('PDF only');
}
document.addEventListener('DOMContentLoaded',function(){
  var b=document.getElementById('progressBar');
  if(b){var t=b.getAttribute('data-width');b.style.width='0%';setTimeout(function(){b.style.width=t},150)}
});
</script>
</form>
</body>
</html>