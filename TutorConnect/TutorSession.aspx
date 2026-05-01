<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TutorSession.aspx.cs" Inherits="TutorApp.TutorSession" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorHub — Create Session</title>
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
.orb1{position:fixed;width:500px;height:500px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(35,76,106,.09),transparent 70%);top:-140px;left:-100px;z-index:0;}
.orb2{position:fixed;width:380px;height:380px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(27,60,83,.07),transparent 70%);bottom:-80px;right:-80px;z-index:0;}
nav{position:sticky;top:0;z-index:50;background:rgba(255,255,255,.88);
  backdrop-filter:blur(20px);border-bottom:1px solid var(--border);
  box-shadow:0 1px 12px rgba(27,60,83,.07);}
.card{background:var(--card);border:1px solid var(--border);border-radius:18px;
  padding:24px;box-shadow:0 2px 16px rgba(27,60,83,.06);transition:all .3s;}
.card:hover{box-shadow:0 6px 28px rgba(27,60,83,.1);}
.inp{width:100%;background:#F7FAFC;border:1.5px solid var(--border);color:var(--txt);
  border-radius:12px;padding:11px 14px;font-size:.9rem;transition:all .3s;outline:none;}
.inp:focus{border-color:var(--c2);background:#fff;box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.inp::placeholder{color:var(--txt3);}
.inp option{background:#fff;color:var(--txt);}
.inp.ei{padding-left:40px;}
.inp.er{border-color:#e57373!important;box-shadow:0 0 0 3px rgba(229,115,115,.1)!important;}
.iw{position:relative;}
.ii{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:var(--c3);font-size:.82rem;pointer-events:none;}
.lbl{display:block;color:var(--txt2);font-size:.71rem;font-weight:600;letter-spacing:.09em;text-transform:uppercase;margin-bottom:6px;}
.em{color:#d32f2f;font-size:.74rem;margin-top:4px;display:none;align-items:center;gap:4px;}
.em.on{display:flex;}
.bp{background:linear-gradient(135deg,var(--c2),var(--c1));color:#fff;font-weight:600;
  padding:12px 28px;border-radius:12px;border:none;cursor:pointer;font-family:'Sora',sans-serif;
  font-size:.9rem;transition:all .3s;position:relative;overflow:hidden;}
.bp::after{content:'';position:absolute;inset:0;
  background:linear-gradient(90deg,transparent,rgba(255,255,255,.15),transparent);
  transform:translateX(-100%);transition:transform .55s;}
.bp:hover::after{transform:translateX(100%);}
.bp:hover{transform:translateY(-2px);box-shadow:0 10px 28px rgba(27,60,83,.28);}
.bp:active{transform:none;}
.bg2{background:#fff;color:var(--txt2);font-size:.85rem;padding:10px 20px;border-radius:10px;
  border:1.5px solid var(--border);cursor:pointer;transition:all .3s;}
.bg2:hover{background:var(--bgs);color:var(--txt);border-color:var(--c3);}
.bcopy{background:var(--bgs);border:1px solid var(--border);color:var(--c2);border-radius:8px;
  padding:5px 12px;font-size:.74rem;cursor:pointer;transition:all .3s;
  display:inline-flex;align-items:center;gap:5px;flex-shrink:0;}
.bcopy:hover{background:var(--border);color:var(--c1);}
.tg{display:flex;}
.tg .inp{border-radius:12px 0 0 12px;}
.apb{padding:0 14px;border-radius:0 12px 12px 0;border:1.5px solid var(--border);border-left:none;
  background:#F7FAFC;color:var(--txt3);cursor:pointer;font-size:.78rem;font-weight:700;
  transition:all .3s;min-width:52px;}
.apb.am{background:var(--c1);color:#fff;border-color:var(--c1);}
.apb.pm{background:var(--c2);color:#fff;border-color:var(--c2);}
.pwe{position:relative;}
.pwe .inp{padding-right:44px;}
.pet{position:absolute;right:12px;top:50%;transform:translateY(-50%);
  background:none;border:none;color:var(--c3);cursor:pointer;padding:4px;transition:color .2s;}
.pet:hover{color:var(--c1);}
.sid{background:var(--bgs);border:1.5px solid var(--border);border-radius:10px;padding:10px 14px;
  font-family:'Sora',monospace;letter-spacing:.14em;color:var(--c1);font-size:.88rem;font-weight:600;
  display:flex;align-items:center;justify-content:space-between;}
.lkb{background:var(--bgs);border:1.5px solid var(--border);border-radius:10px;padding:10px 14px;
  color:var(--c2);font-size:.82rem;word-break:break-all;display:flex;align-items:center;
  justify-content:space-between;gap:10px;}
.sbox{background:linear-gradient(135deg,#EBF4FF,#F0F8F4);border:1.5px solid #B8D4E8;border-radius:18px;padding:28px;}
.bdg{display:inline-flex;align-items:center;gap:5px;padding:4px 12px;border-radius:20px;font-size:.71rem;font-weight:600;white-space:nowrap;}
.bsch{background:#E8F0F8;color:var(--c1);border:1px solid #B8D0E4;}
.bliv{background:#FFF8E1;color:#B45309;border:1px solid #F9D77A;}
.bdone{background:#E8F8EF;color:#1B6B3A;border:1px solid #A3D9B8;}
.bcanc{background:#FEE8E8;color:#C62828;border:1px solid #F5A5A5;}
.dvd{height:1px;background:var(--border);margin:14px 0;}
.ir{display:flex;align-items:center;gap:8px;color:var(--txt2);font-size:.82rem;}
.ir i{color:var(--c3);width:15px;text-align:center;}
.toast{position:fixed;top:22px;right:22px;border-radius:13px;padding:13px 20px;
  display:flex;align-items:center;gap:10px;transform:translateX(130%);
  transition:transform .5s cubic-bezier(.175,.885,.32,1.275);z-index:9999;
  box-shadow:0 8px 32px rgba(0,0,0,.15);}
.tok{background:#fff;border:1.5px solid #4ade80;box-shadow:0 8px 32px rgba(34,197,94,.15);}
.ter{background:#fff;border:1.5px solid #f87171;box-shadow:0 8px 32px rgba(239,68,68,.12);}
.toast.sh{transform:translateX(0);}
.ch{display:flex;align-items:center;gap:10px;margin-bottom:18px;}
.chi{width:32px;height:32px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:.82rem;flex-shrink:0;}
.chi-blue{background:#E8F0F8;border:1px solid #B8D0E4;color:var(--c1);}
.chi-teal{background:#E6F4F4;border:1px solid #9DCECE;color:#2A7A7A;}
.chi-amber{background:#FFF3E0;border:1px solid #F9C56A;color:#B45309;}
.chi-green{background:#E8F8EF;border:1px solid #A3D9B8;color:#1B6B3A;}
.stat{background:var(--bgs);border:1.5px solid var(--border);border-radius:12px;padding:14px;text-align:center;transition:all .3s;}
.stat:hover{border-color:var(--c3);background:#E4EDF5;}
.pvi{background:var(--bgs);border:1px solid var(--border);border-radius:10px;padding:10px 12px;
  display:flex;align-items:center;gap:10px;transition:all .3s;}
.pvi:hover{border-color:var(--c3);}
.pvi-icon{width:28px;height:28px;border-radius:8px;background:#E8F0F8;display:flex;align-items:center;justify-content:center;flex-shrink:0;}
.stu-card{background:var(--bgs);border:1.5px solid var(--border);border-radius:12px;padding:14px;margin-top:12px;}
.stu-av{width:38px;height:38px;border-radius:50%;background:linear-gradient(135deg,var(--c2),var(--c3));
  display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700;font-size:.95rem;flex-shrink:0;}
.send-row{display:flex;align-items:center;justify-content:space-between;gap:12px;flex-wrap:wrap;
  padding:14px 16px;background:#fff;border:1.5px solid var(--border);border-radius:12px;transition:all .3s;}
.send-row:hover{border-color:var(--c3);box-shadow:0 2px 12px rgba(27,60,83,.07);}
.fa{animation:fu .45s ease;}
.fd{animation:fu .45s ease .15s both;}
.fe{animation:fu .45s ease .28s both;}
@keyframes fu{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}
::-webkit-scrollbar{width:5px;}
::-webkit-scrollbar-thumb{background:rgba(69,104,130,.3);border-radius:4px;}
</style>
</head>
<body>
<div class="orb1"></div><div class="orb2"></div>

<div id="toastEl" class="toast tok">
  <i id="toastIco" class="fas fa-check-circle text-green-500 text-lg"></i>
  <span id="toastTxt" class="text-sm font-semibold" style="color:var(--txt)"></span>
</div>

<form id="frmMain" runat="server">
<asp:ScriptManager ID="sm1" runat="server"/>
<asp:HiddenField ID="hdnSAMPM" runat="server" Value="AM"/>
<asp:HiddenField ID="hdnEAMPM" runat="server" Value="AM"/>
<asp:HiddenField ID="hdnSID"   runat="server"/>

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
      <div class="ir text-sm hidden sm:flex">
        <i class="fas fa-chalkboard-teacher"></i>
        <asp:Label ID="lblW" runat="server" Text="Tutor Dashboard"
          CssClass="font-medium" style="color:var(--txt2)"/>
      </div>
      <div style="background:var(--bgs);border:1.5px solid var(--border)"
           class="w-8 h-8 rounded-full flex items-center justify-center">
        <i class="fas fa-user text-xs" style="color:var(--c2)"></i>
      </div>
      <a href="TutorLogin.aspx" onclick="return confirmLogout()"
         style="color:var(--txt3);font-size:.8rem;text-decoration:none;transition:color .2s"
         onmouseover="this.style.color='var(--c1)'" onmouseout="this.style.color='var(--txt3)'">
        <i class="fas fa-sign-out-alt mr-1"></i>Logout
      </a>
    </div>
  </div>
</nav>

<!-- MAIN -->
<div class="max-w-5xl mx-auto px-4 py-8 relative z-10">

  <!-- Header -->
  <div class="mb-8 fa">
    <div class="flex items-center gap-2 mb-2">
      <div style="background:var(--bgs);border:1px solid var(--border)"
           class="px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-2">
        <span class="pulse" style="width:6px;height:6px;border-radius:50%;background:var(--c2);display:inline-block"></span>
        <span style="color:var(--c2)">TUTOR PANEL</span>
      </div>
    </div>
    <h1 class="fs text-3xl font-bold mb-1" style="color:var(--c1)">
      Create a New <span style="color:var(--c3)">Session</span>
    </h1>
    <p style="color:var(--txt3)" class="text-sm">
      Generate session credentials and share details with your student.
    </p>
  </div>

  <!-- SUCCESS PANEL -->
  <asp:Panel ID="pnlOK" runat="server" Visible="false" CssClass="mb-8 fa">
    <div class="sbox">
      <div class="flex items-center gap-3 mb-6">
        <div style="background:#D4EDDA;border:1.5px solid #A3D9B8"
             class="w-12 h-12 rounded-full flex items-center justify-center flex-shrink-0">
          <i class="fas fa-check-circle text-xl" style="color:#1B6B3A"></i>
        </div>
        <div>
          <h3 class="fs text-lg font-bold" style="color:var(--c1)">Session Created Successfully!</h3>
          <p style="color:var(--txt3)" class="text-xs mt-0.5">Copy credentials and share with your student.</p>
        </div>
      </div>

      <!-- Credentials Grid -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-5">
        <div class="card !shadow-none">
          <p class="lbl mb-2"><i class="fas fa-hashtag mr-1" style="color:var(--c3)"></i>Session ID</p>
          <div class="sid">
            <span id="spOKId"><asp:Label ID="lblOKId" runat="server"/></span>
            <button type="button" class="bcopy" onclick="cpTxt('spOKId','Session ID copied!')">
              <i class="fas fa-copy"></i>
            </button>
          </div>
        </div>
        <div class="card !shadow-none">
          <p class="lbl mb-2"><i class="fas fa-lock mr-1" style="color:var(--c3)"></i>Password</p>
          <div class="flex items-center justify-between gap-2 mt-1">
            <span class="fs font-bold text-xl tracking-widest" style="color:var(--c1)">
              <span id="spOKPwd"><asp:Label ID="lblOKPwd" runat="server"/></span>
            </span>
            <button type="button" class="bcopy" onclick="cpTxt('spOKPwd','Password copied!')">
              <i class="fas fa-copy"></i>
            </button>
          </div>
        </div>
        <div class="card !shadow-none">
          <p class="lbl mb-2"><i class="fas fa-clock mr-1" style="color:var(--c3)"></i>Time</p>
          <p class="text-sm mt-1 font-medium" style="color:var(--c1)">
            <asp:Label ID="lblOKTime" runat="server"/>
          </p>
        </div>
      </div>

      <!-- Join Link -->
      <div class="mb-5">
        <p class="lbl mb-2"><i class="fas fa-link mr-1" style="color:var(--c3)"></i>Meeting Join Link</p>
        <div class="lkb">
          <span id="spOKLink"><asp:Label ID="lblOKLink" runat="server"/></span>
          <button type="button" class="bcopy" onclick="cpTxt('spOKLink','Link copied!')">
            <i class="fas fa-copy"></i>Copy
          </button>
        </div>
      </div>

      <!-- Share Row -->
      <div class="mb-5">
        <p class="lbl mb-3"><i class="fas fa-share-alt mr-1" style="color:var(--c3)"></i>Share Details</p>
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3">
          <div class="send-row">
            <div class="flex items-center gap-3">
              <div class="chi chi-blue"><i class="fas fa-copy"></i></div>
              <div>
                <p class="text-sm font-semibold" style="color:var(--c1)">Copy All Details</p>
                <p class="text-xs" style="color:var(--txt3)">Session ID, password &amp; link</p>
              </div>
            </div>
            <button type="button" class="bp !py-2 !px-5 !text-xs" onclick="cpAll()">
              <i class="fas fa-copy mr-1"></i>Copy
            </button>
          </div>
          <div class="send-row">
            <div class="flex items-center gap-3">
              <div class="chi chi-green"><i class="fas fa-user-graduate"></i></div>
              <div>
                <p class="text-sm font-semibold" style="color:var(--c1)">Student Session Page</p>
                <p class="text-xs" style="color:var(--txt3)">View student's session view</p>
              </div>
            </div>
            <asp:HyperLink ID="hlStudentPage" runat="server"
              CssClass="bp !py-2 !px-5 !text-xs inline-flex items-center gap-1.5"
              NavigateUrl="StudentSession.aspx">
              <i class="fas fa-arrow-right"></i>View
            </asp:HyperLink>
          </div>
        </div>
      </div>

      <div class="flex gap-3 flex-wrap">
        <asp:Button ID="btnNew" runat="server" Text="+ Create Another"
          CssClass="bp" OnClick="btnNew_Click"/>
        <button type="button" class="bg2" onclick="window.location='StudentSession.aspx'">
          <i class="fas fa-user-graduate mr-1.5"></i>Student Sessions
        </button>
      </div>
    </div>
  </asp:Panel>

  <!-- CREATE FORM -->
  <asp:Panel ID="pnlF" runat="server">
    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

      <!-- Left 2/3 -->
      <div class="lg:col-span-2 space-y-5">

        <!-- Card 1: Identity -->
        <div class="card fa">
          <div class="ch">
            <div class="chi chi-blue"><i class="fas fa-id-badge"></i></div>
            <div>
              <h3 class="fs text-sm font-bold" style="color:var(--c1)">Session Identity</h3>
              <p style="color:var(--txt3)" class="text-xs">Auto-generated ID and platform settings</p>
            </div>
          </div>
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
            <div>
              <label class="lbl"><i class="fas fa-hashtag mr-1"></i>Session ID</label>
              <div class="sid">
                <span id="spSID"><asp:Label ID="lblSID" runat="server"/></span>
                <button type="button" class="bcopy" onclick="cpTxt('spSID','ID copied!')">
                  <i class="fas fa-copy"></i>
                </button>
              </div>
            </div>
            <div>
              <label class="lbl"><i class="fas fa-video mr-1"></i>Platform</label>
              <div class="iw">
                <i class="fas fa-satellite-dish ii"></i>
                <asp:DropDownList ID="ddlPlat" runat="server" CssClass="inp ei" onchange="lpv()">
                  <asp:ListItem Value="">— Select Platform —</asp:ListItem>
                  <asp:ListItem Value="Zoom">Zoom</asp:ListItem>
                  <asp:ListItem Value="Meet">Google Meet</asp:ListItem>
                  <asp:ListItem Value="Teams">Microsoft Teams</asp:ListItem>
                  <asp:ListItem Value="Custom">TutorHub Room</asp:ListItem>
                </asp:DropDownList>
              </div>
              <span id="eP" class="em"><i class="fas fa-exclamation-circle"></i>Select a platform.</span>
            </div>
          </div>
          <div class="mt-4">
            <label class="lbl"><i class="fas fa-link mr-1"></i>Meeting Join Link</label>
            <div class="iw">
              <i class="fas fa-link ii"></i>
              <asp:TextBox ID="txtLink" runat="server" CssClass="inp ei"
                placeholder="https://zoom.us/j/..." MaxLength="500" onkeyup="lpv()"/>
            </div>
            <span id="eL" class="em"><i class="fas fa-exclamation-circle"></i>Enter a valid https:// URL.</span>
          </div>
          <div class="mt-4">
            <label class="lbl"><i class="fas fa-lock mr-1"></i>Session Password</label>
            <div class="pwe">
              <asp:TextBox ID="txtPwd" runat="server" CssClass="inp"
                TextMode="Password" placeholder="Min 6 characters" MaxLength="32"/>
              <button type="button" class="pet" onclick="tgPw(this)">
                <i class="fas fa-eye"></i>
              </button>
            </div>
            <span id="ePw" class="em"><i class="fas fa-exclamation-circle"></i>Min 6 characters.</span>
            <p style="color:var(--txt3)" class="text-xs mt-1.5 flex items-center gap-1">
              <i class="fas fa-shield-alt" style="color:var(--c3)"></i>
              Share with your student to authenticate into the session.
            </p>
          </div>
        </div>

        <!-- Card 2: Date & Time -->
        <div class="card fd">
          <div class="ch">
            <div class="chi chi-teal"><i class="fas fa-calendar-alt"></i></div>
            <div>
              <h3 class="fs text-sm font-bold" style="color:var(--c1)">Date &amp; Time</h3>
              <p style="color:var(--txt3)" class="text-xs">Set when the session takes place</p>
            </div>
          </div>
          <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
            <div>
              <label class="lbl"><i class="fas fa-calendar-day mr-1"></i>Date</label>
              <div class="iw">
                <i class="fas fa-calendar ii"></i>
                <asp:TextBox ID="txtDate" runat="server" CssClass="inp ei"
                  TextMode="Date" onchange="lpv()"/>
              </div>
              <span id="eDt" class="em"><i class="fas fa-exclamation-circle"></i>Select a future date.</span>
            </div>
            <div>
              <label class="lbl"><i class="fas fa-play-circle mr-1"></i>Start Time</label>
              <div class="tg">
                <asp:TextBox ID="txtST" runat="server" CssClass="inp" TextMode="Time" onchange="lpv()"/>
                <button type="button" id="bSA" class="apb am" onclick="tgAP('S')">AM</button>
              </div>
              <span id="eST" class="em"><i class="fas fa-exclamation-circle"></i>Enter start time.</span>
            </div>
            <div>
              <label class="lbl"><i class="fas fa-stop-circle mr-1"></i>End Time</label>
              <div class="tg">
                <asp:TextBox ID="txtET" runat="server" CssClass="inp" TextMode="Time" onchange="lpv()"/>
                <button type="button" id="bEA" class="apb am" onclick="tgAP('E')">AM</button>
              </div>
              <span id="eET" class="em"><i class="fas fa-exclamation-circle"></i>End must be after start.</span>
            </div>
          </div>
        </div>

        <!-- Card 3: Student -->
        <div class="card fe">
          <div class="ch">
            <div class="chi chi-amber"><i class="fas fa-user-graduate"></i></div>
            <div>
              <h3 class="fs text-sm font-bold" style="color:var(--c1)">Select Student</h3>
              <p style="color:var(--txt3)" class="text-xs">Choose from your confirmed bookings</p>
            </div>
          </div>
          <div class="iw">
            <i class="fas fa-users ii"></i>
            <asp:DropDownList ID="ddlStu" runat="server" CssClass="inp ei" onchange="onStu(this)">
              <asp:ListItem Value="">— Select confirmed student booking —</asp:ListItem>
            </asp:DropDownList>
          </div>
          <span id="eStu" class="em"><i class="fas fa-exclamation-circle"></i>Please select a student.</span>
          <div id="stuCard" class="stu-card hidden">
            <div class="flex items-center gap-3">
              <div class="stu-av" id="stuAv">S</div>
              <div class="flex-1">
                <p id="stuNm" class="font-semibold text-sm" style="color:var(--c1)">—</p>
                <p id="stuSub" style="color:var(--txt3)" class="text-xs">—</p>
              </div>
              <span class="bdg bsch"><i class="fas fa-circle text-[5px]"></i>Confirmed</span>
            </div>
          </div>
        </div>

        <!-- Actions -->
        <div class="flex items-center gap-3 flex-wrap fa">
          <asp:Button ID="btnCr" runat="server" Text="Create Session"
            CssClass="bp" OnClick="btnCr_Click" OnClientClick="return vf();"/>
          <button type="button" class="bg2" onclick="rf()">
            <i class="fas fa-redo mr-1.5"></i>Reset
          </button>
        </div>

        <!-- Server Error -->
        <asp:Panel ID="pnlErr" runat="server" Visible="false">
          <div style="background:#FEE8E8;border:1.5px solid #F5A5A5"
               class="rounded-xl p-4 flex items-start gap-3">
            <i class="fas fa-exclamation-triangle flex-shrink-0 mt-0.5" style="color:#C62828"></i>
            <asp:Label ID="lblErr" runat="server" CssClass="text-sm" style="color:#7f1d1d"/>
          </div>
        </asp:Panel>
      </div>

      <!-- RIGHT SIDEBAR -->
      <div class="space-y-4 fd">

        <!-- Live Preview -->
        <div class="card">
          <div class="ch !mb-3">
            <div class="chi chi-blue"><i class="fas fa-eye"></i></div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">Live Preview</h4>
          </div>
          <div class="space-y-2">
            <div class="pvi">
              <div class="pvi-icon"><i class="fas fa-hashtag text-xs" style="color:var(--c3)"></i></div>
              <div>
                <p class="text-xs" style="color:var(--txt3)">Session ID</p>
                <p id="pvId" class="text-sm font-semibold" style="color:var(--c1)">—</p>
              </div>
            </div>
            <div class="pvi">
              <div class="pvi-icon"><i class="fas fa-calendar text-xs" style="color:var(--c3)"></i></div>
              <div>
                <p class="text-xs" style="color:var(--txt3)">Date</p>
                <p id="pvDt" class="text-sm font-semibold" style="color:var(--c1)">—</p>
              </div>
            </div>
            <div class="pvi">
              <div class="pvi-icon"><i class="fas fa-clock text-xs" style="color:var(--c3)"></i></div>
              <div>
                <p class="text-xs" style="color:var(--txt3)">Time</p>
                <p id="pvTm" class="text-sm font-semibold" style="color:var(--c1)">—</p>
              </div>
            </div>
            <div class="pvi">
              <div class="pvi-icon"><i class="fas fa-video text-xs" style="color:var(--c3)"></i></div>
              <div>
                <p class="text-xs" style="color:var(--txt3)">Platform</p>
                <p id="pvPl" class="text-sm font-semibold" style="color:var(--c1)">—</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Stats -->
        <div class="card">
          <div class="ch !mb-3">
            <div class="chi chi-teal"><i class="fas fa-chart-bar"></i></div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">Your Stats</h4>
          </div>
          <div class="grid grid-cols-2 gap-2">
            <div class="stat">
              <p class="fs text-2xl font-bold" style="color:var(--c1)">
                <asp:Label ID="lblST" runat="server" Text="0"/>
              </p>
              <p class="text-xs mt-0.5" style="color:var(--txt3)">Total</p>
            </div>
            <div class="stat">
              <p class="fs text-2xl font-bold" style="color:#1B6B3A">
                <asp:Label ID="lblSD" runat="server" Text="0"/>
              </p>
              <p class="text-xs mt-0.5" style="color:var(--txt3)">Done</p>
            </div>
          </div>
        </div>

        <!-- Quick Guide -->
        <div class="card">
          <div class="ch !mb-3">
            <div class="chi chi-green"><i class="fas fa-lightbulb"></i></div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">Quick Guide</h4>
          </div>
          <ul class="space-y-2.5">
            <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
              <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
              Select platform &amp; paste meeting link
            </li>
            <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
              <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
              Set a secure password (min 6 chars)
            </li>
            <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
              <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
              Pick date, start &amp; end time with AM/PM
            </li>
            <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
              <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
              Choose confirmed student booking
            </li>
            <li class="flex items-start gap-2 text-xs" style="color:var(--txt2)">
              <i class="fas fa-check-circle mt-0.5 flex-shrink-0" style="color:var(--c3)"></i>
              Click Create &amp; share credentials!
            </li>
          </ul>
        </div>
      </div>
    </div>
  </asp:Panel>
</div>
</form>

<script>
    function tgAP(w) {
        var b = document.getElementById('b' + w + 'A');
        var h = document.getElementById(w === 'S' ?'<%= hdnSAMPM.ClientID %>' :'<%= hdnEAMPM.ClientID %>');
        var n = b.textContent.trim() === 'AM' ? 'PM' : 'AM';
        b.textContent = n; b.className = 'apb ' + (n === 'AM' ? 'am' : 'pm'); h.value = n; lpv();
    }
    function tgPw(btn) {
        var i = document.getElementById('<%= txtPwd.ClientID %>');
        var ic = btn.querySelector('i');
        if (i.type === 'password') { i.type = 'text'; ic.classList.replace('fa-eye', 'fa-eye-slash'); }
        else { i.type = 'password'; ic.classList.replace('fa-eye-slash', 'fa-eye'); }
    }
    function cpTxt(id, msg) {
        var el = document.getElementById(id);
        if (!el) return;
        navigator.clipboard.writeText(el.textContent.trim())
            .then(function () { shT(msg, 'ok'); })
            .catch(function () { shT('Copy failed', 'er'); });
    }
    function cpAll() {
        var id = document.getElementById('spOKId') ? document.getElementById('spOKId').textContent.trim() : '';
        var pwd = document.getElementById('spOKPwd') ? document.getElementById('spOKPwd').textContent.trim() : '';
        var lnk = document.getElementById('spOKLink') ? document.getElementById('spOKLink').textContent.trim() : '';
        var tm = document.getElementById('<%= lblOKTime.ClientID %>') ? document.getElementById('<%= lblOKTime.ClientID %>').textContent.trim() : '';
        var txt = 'TutorHub Session Details\nSession ID: ' + id + '\nPassword: ' + pwd + '\nTime: ' + tm + '\nJoin Link: ' + lnk;
        navigator.clipboard.writeText(txt)
            .then(function () { shT('All details copied!', 'ok'); })
            .catch(function () { shT('Copy failed', 'er'); });
    }
    function shT(msg, t) {
        var el = document.getElementById('toastEl');
        var ic = document.getElementById('toastIco');
        document.getElementById('toastTxt').textContent = msg;
        el.className = 'toast ' + (t === 'ok' ? 'tok' : 'ter');
        ic.className = t === 'ok' ? 'fas fa-check-circle text-green-500 text-lg' : 'fas fa-times-circle text-red-500 text-lg';
        el.classList.add('sh');
        setTimeout(function () { el.classList.remove('sh'); }, 3000);
    }
    function lpv() {
        var s = document.getElementById('spSID');
        var dt = document.getElementById('<%= txtDate.ClientID %>');
    var st = document.getElementById('<%= txtST.ClientID %>');
    var et = document.getElementById('<%= txtET.ClientID %>');
    var pl = document.getElementById('<%= ddlPlat.ClientID %>');
  var sa=document.getElementById('bSA').textContent.trim();
  var ea=document.getElementById('bEA').textContent.trim();
  document.getElementById('pvId').textContent=s?s.textContent.trim():'—';
  document.getElementById('pvDt').textContent=dt&&dt.value?dt.value:'—';
  document.getElementById('pvPl').textContent=pl&&pl.value?pl.options[pl.selectedIndex].text:'—';
  document.getElementById('pvTm').textContent=(st&&st.value&&et&&et.value)?st.value+' '+sa+' – '+et.value+' '+ea:'—';
}
function onStu(sel){
  var card=document.getElementById('stuCard');
  var o=sel.options[sel.selectedIndex];
  if(sel.value&&o.getAttribute('data-nm')){
    document.getElementById('stuNm').textContent =o.getAttribute('data-nm');
    document.getElementById('stuSub').textContent=o.getAttribute('data-sub')||'N/A';
    document.getElementById('stuAv').textContent =(o.getAttribute('data-nm')||'S').charAt(0).toUpperCase();
    card.classList.remove('hidden');
  }else{card.classList.add('hidden');}
}
function vf(){
  var ok=true;
  function ck(v,id){var el=document.getElementById(id);if(!v){el.classList.add('on');ok=false;}else el.classList.remove('on');}
  var pl=document.getElementById('<%= ddlPlat.ClientID %>');
  var lk=document.getElementById('<%= txtLink.ClientID %>');
  var pw=document.getElementById('<%= txtPwd.ClientID %>');
  var dt=document.getElementById('<%= txtDate.ClientID %>');
  var st=document.getElementById('<%= txtST.ClientID %>');
  var et=document.getElementById('<%= txtET.ClientID %>');
  var su=document.getElementById('<%= ddlStu.ClientID %>');
  ck(pl.value,'eP');
  ck(lk.value&&lk.value.startsWith('http'),'eL');
  ck(pw.value&&pw.value.length>=6,'ePw');
  var dOk=dt.value&&new Date(dt.value)>=new Date(new Date().setHours(0,0,0,0));
  ck(dOk,'eDt');
  ck(st.value,'eST');
  ck(et.value&&et.value>st.value,'eET');
  ck(su.value,'eStu');
  if(!ok)shT('Please fix the highlighted fields.','er');
  return ok;
}
function rf(){
  document.querySelectorAll('.inp').forEach(function(el){
    if(el.tagName==='SELECT')el.selectedIndex=0;else el.value='';
  });
  document.querySelectorAll('.em').forEach(function(el){el.classList.remove('on');});
  document.getElementById('stuCard').classList.add('hidden');
  ['pvId','pvDt','pvTm','pvPl'].forEach(function(id){document.getElementById(id).textContent='—';});
  ['bSA','bEA'].forEach(function(id){var b=document.getElementById(id);b.textContent='AM';b.className='apb am';});
  document.getElementById('<%= hdnSAMPM.ClientID %>').value='AM';
  document.getElementById('<%= hdnEAMPM.ClientID %>').value = 'AM';
    }
    function confirmLogout() { return confirm('Are you sure you want to logout?'); }
    lpv();
</script>
</body>
</html>