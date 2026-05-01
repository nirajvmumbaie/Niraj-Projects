<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="TutorProfile.aspx.cs"
    Inherits="TutorConnect.TutorProfile" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorConnect — Tutor Profile</title>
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

/* CARD */
.card{background:var(--card);border:1px solid var(--border);border-radius:18px;
  padding:24px;box-shadow:0 2px 16px rgba(27,60,83,.06);transition:all .3s;}

/* INPUT */
.inp{width:100%;background:#fff;border:1.5px solid var(--border);
  border-radius:11px;padding:10px 14px;font-size:.85rem;color:var(--txt);
  outline:none;transition:all .3s;font-family:'DM Sans',sans-serif;}
.inp:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.inp::placeholder{color:var(--txt3);}

/* LABEL */
.lbl{font-size:.74rem;font-weight:600;color:var(--txt2);
  text-transform:uppercase;letter-spacing:.05em;margin-bottom:5px;display:block;}

/* SECTION TITLE */
.sec-title{display:flex;align-items:center;gap:10px;margin-bottom:20px;
  padding-bottom:12px;border-bottom:1px solid var(--border);}
.sec-icon{width:32px;height:32px;border-radius:9px;display:flex;
  align-items:center;justify-content:center;flex-shrink:0;}

/* AVATAR RING */
.av-ring{width:100px;height:100px;border-radius:50%;
  border:3px solid var(--c2);box-shadow:0 4px 16px rgba(27,60,83,.18);
  object-fit:cover;display:block;margin:0 auto;}
.av-placeholder{width:100px;height:100px;border-radius:50%;
  background:linear-gradient(135deg,var(--c2),var(--c3));
  display:flex;align-items:center;justify-content:center;
  color:#fff;font-size:2rem;font-weight:700;margin:0 auto;
  border:3px solid rgba(255,255,255,.3);font-family:'Sora',sans-serif;}

/* SOCIAL BTN */
.soc-btn{width:36px;height:36px;border-radius:10px;
  background:var(--bgs);border:1px solid var(--border);
  display:flex;align-items:center;justify-content:center;
  color:var(--c3);font-size:.9rem;transition:all .2s;text-decoration:none;}
.soc-btn:hover{background:var(--c2);color:#fff;border-color:var(--c2);}

/* STAT CHIP */
.stat-chip{background:var(--bgs);border:1px solid var(--border);
  border-radius:12px;padding:12px 16px;text-align:center;}

/* FILE INPUT */
.file-wrap{background:var(--bgs);border:1.5px dashed var(--border);
  border-radius:12px;padding:14px;text-align:center;
  cursor:pointer;transition:all .2s;}
.file-wrap:hover{border-color:var(--c3);}
.file-wrap input{display:none;}

/* BTN */
.btn-primary{background:linear-gradient(135deg,var(--c2),var(--c1));color:#fff;
  border:none;border-radius:11px;padding:11px 28px;font-size:.85rem;font-weight:600;
  cursor:pointer;transition:all .2s;display:inline-flex;align-items:center;gap:7px;}
.btn-primary:hover{opacity:.88;transform:translateY(-1px);}
.btn-ghost{background:transparent;color:var(--txt2);
  border:1.5px solid var(--border);border-radius:11px;padding:11px 20px;
  font-size:.85rem;font-weight:500;cursor:pointer;transition:all .2s;
  text-decoration:none;display:inline-flex;align-items:center;gap:6px;}
.btn-ghost:hover{border-color:var(--c3);color:var(--c1);}

/* TOAST */
.toast{position:fixed;bottom:24px;right:24px;z-index:500;
  background:var(--c1);color:#fff;border-radius:14px;
  padding:14px 18px;display:flex;align-items:center;gap:12px;
  min-width:240px;box-shadow:0 8px 32px rgba(27,60,83,.25);
  transform:translateY(80px);opacity:0;
  transition:all .35s cubic-bezier(.22,1,.36,1);pointer-events:none;}
.toast.show{transform:translateY(0);opacity:1;}

/* PULSE */
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}

/* FADE */
.fa{animation:fu .45s ease;}
@keyframes fu{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:translateY(0)}}

/* LOADER */
#pageLoader{position:fixed;inset:0;background:#fff;
  display:flex;align-items:center;justify-content:center;z-index:200;}
.spin{width:40px;height:40px;border:4px solid var(--border);
  border-top-color:var(--c1);border-radius:50%;animation:sp 1s linear infinite;}
@keyframes sp{to{transform:rotate(360deg)}}

/* SUCCESS BANNER */
.success-banner{background:#D1FAE5;border:1px solid #A7F3D0;border-radius:12px;
  padding:12px 16px;display:flex;align-items:center;gap:10px;
  font-size:.84rem;color:#065F46;margin-bottom:20px;}

::-webkit-scrollbar{width:5px;}
::-webkit-scrollbar-thumb{background:rgba(69,104,130,.3);border-radius:4px;}
</style>
</head>

<body>
<div class="orb1"></div>
<div class="orb2"></div>
<div id="pageLoader"><div class="spin"></div></div>

<form id="frmProfile" runat="server">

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
      <span class="hidden sm:inline text-sm font-medium" style="color:var(--c1)">
        <asp:Label ID="lblNavName" runat="server" Text="Tutor" />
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
      My <span style="color:var(--c3)">Profile</span>
    </h1>
    <p style="color:var(--txt3)" class="text-sm">
      Update your personal info, subjects, and media.
    </p>
  </div>

  <!-- SUCCESS BANNER -->
  <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
    <div class="success-banner fa">
      <i class="fas fa-circle-check"></i>
      <span>Profile updated successfully!</span>
    </div>
  </asp:Panel>

  <asp:Label ID="lblMessage" runat="server"
    CssClass="text-red-600 text-sm block mb-4" />

  <!-- TWO COL LAYOUT -->
  <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

    <!-- ── LEFT SIDEBAR ── -->
    <div class="flex flex-col gap-5 fa">

      <!-- AVATAR CARD -->
      <div class="card text-center">
        <div class="flex items-center gap-2 mb-4 justify-center">
          <div class="sec-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
            <i class="fas fa-user" style="color:var(--c1);font-size:.8rem"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Profile Photo</h4>
        </div>

        <!-- Avatar image / placeholder -->
        <div style="position:relative;display:inline-block;margin-bottom:16px;">
          <asp:Image ID="imgProfile" runat="server" CssClass="av-ring"
            style="display:none;" />
          <div class="av-placeholder" id="avPlaceholder">
            <asp:Label ID="lblAvatarInitial" runat="server" Text="T" />
          </div>
          <!-- Online dot -->
          <div style="position:absolute;bottom:4px;right:4px;width:14px;height:14px;
               border-radius:50%;background:#22C55E;border:2px solid #fff;"></div>
        </div>

        <p class="fs font-bold text-base mb-0.5" style="color:var(--c1)">
          <asp:Label ID="lblName" runat="server" Text="Tutor Name" />
        </p>
        <p class="text-xs mb-3" style="color:var(--txt3)">
          <asp:Label ID="lblQualification" runat="server" Text="Qualification" />
        </p>

        <!-- Star rating -->
        <div class="flex items-center justify-center gap-1 mb-4">
          <asp:Literal ID="litStars" runat="server" />
          <span class="text-xs font-semibold ml-1" style="color:var(--c1)">
            <asp:Label ID="lblRating" runat="server" Text="0.0" />
          </span>
        </div>

        <!-- Upload -->
        <div class="file-wrap" onclick="document.getElementById('<%= fuImage.ClientID %>').click()">
          <i class="fas fa-camera mb-1 block" style="color:var(--c3);font-size:1.1rem"></i>
          <p class="text-xs" style="color:var(--txt3)">Click to upload photo</p>
          <asp:FileUpload ID="fuImage" runat="server" style="display:none;" />
        </div>
      </div>

      <!-- SOCIAL CARD -->
      <div class="card">
        <div class="sec-title">
          <div class="sec-icon" style="background:#EEF2FF;border:1px solid #C7D2FE;">
            <i class="fas fa-share-nodes" style="color:#3730A3;font-size:.8rem"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Social Links</h4>
        </div>

        <div class="flex flex-col gap-3">
          <div>
            <label class="lbl"><i class="fab fa-facebook mr-1"></i>Facebook</label>
            <asp:TextBox ID="txtFacebook" runat="server" CssClass="inp"
              placeholder="https://facebook.com/..." />
          </div>
          <div>
            <label class="lbl"><i class="fab fa-twitter mr-1"></i>Twitter / X</label>
            <asp:TextBox ID="txtTwitter" runat="server" CssClass="inp"
              placeholder="https://twitter.com/..." />
          </div>
          <div>
            <label class="lbl"><i class="fab fa-instagram mr-1"></i>Instagram</label>
            <asp:TextBox ID="txtInstagram" runat="server" CssClass="inp"
              placeholder="https://instagram.com/..." />
          </div>
          <div>
            <label class="lbl"><i class="fab fa-youtube mr-1"></i>YouTube</label>
            <asp:TextBox ID="txtYouTube" runat="server" CssClass="inp"
              placeholder="https://youtube.com/..." />
          </div>
        </div>

        <!-- Social icon links (display only) -->
        <div class="flex gap-2 mt-4 justify-center">
          <asp:HyperLink ID="lnkFacebook" runat="server" Target="_blank" CssClass="soc-btn">
            <i class="fab fa-facebook"></i>
          </asp:HyperLink>
          <asp:HyperLink ID="lnkTwitter" runat="server" Target="_blank" CssClass="soc-btn">
            <i class="fab fa-twitter"></i>
          </asp:HyperLink>
          <asp:HyperLink ID="lnkInstagram" runat="server" Target="_blank" CssClass="soc-btn">
            <i class="fab fa-instagram"></i>
          </asp:HyperLink>
          <asp:HyperLink ID="lnkYouTube" runat="server" Target="_blank" CssClass="soc-btn">
            <i class="fab fa-youtube"></i>
          </asp:HyperLink>
        </div>
      </div>

      <!-- QUICK STATS -->
      <div class="card">
        <div class="sec-title">
          <div class="sec-icon" style="background:#D1FAE5;border:1px solid #A7F3D0;">
            <i class="fas fa-chart-simple" style="color:#065F46;font-size:.8rem"></i>
          </div>
          <h4 class="fs text-sm font-bold" style="color:var(--c1)">Quick Stats</h4>
        </div>
        <div class="grid grid-cols-2 gap-3">
          <div class="stat-chip">
            <p class="fs text-xl font-bold" style="color:var(--c1)">
              <asp:Label ID="lblTotalSessions" runat="server" Text="0" />
            </p>
            <p class="text-xs mt-0.5" style="color:var(--txt3)">Sessions</p>
          </div>
          <div class="stat-chip">
            <p class="fs text-xl font-bold" style="color:var(--c1)">
              <asp:Label ID="lblTotalStudents" runat="server" Text="0" />
            </p>
            <p class="text-xs mt-0.5" style="color:var(--txt3)">Students</p>
          </div>
          <div class="stat-chip">
            <p class="fs text-xl font-bold" style="color:#B45309">
              <asp:Label ID="lblRatingStat" runat="server" Text="0.0" />
            </p>
            <p class="text-xs mt-0.5" style="color:var(--txt3)">Rating</p>
          </div>
          <div class="stat-chip">
            <p class="fs text-xl font-bold" style="color:#1D4ED8">
              <asp:Label ID="lblReviewCount" runat="server" Text="0" />
            </p>
            <p class="text-xs mt-0.5" style="color:var(--txt3)">Reviews</p>
          </div>
        </div>
      </div>

    </div>

    <!-- ── RIGHT FORM ── -->
    <div class="lg:col-span-2 flex flex-col gap-5 fa">

      <!-- PERSONAL INFO -->
      <div class="card">
        <div class="sec-title">
          <div class="sec-icon" style="background:#E8F0F8;border:1px solid #B8D0E4;">
            <i class="fas fa-id-card" style="color:var(--c1);font-size:.8rem"></i>
          </div>
          <div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">Personal Information</h4>
            <p class="text-xs" style="color:var(--txt3)">Your public profile details</p>
          </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="lbl">Full Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="inp"
              placeholder="e.g. Pramod Singh" />
          </div>
          <div>
            <label class="lbl">Qualification</label>
            <asp:TextBox ID="txtQualification" runat="server" CssClass="inp"
              placeholder="e.g. M.Sc Mathematics" />
          </div>
          <div>
            <label class="lbl">Experience (Years)</label>
            <asp:TextBox ID="txtExperience" runat="server" CssClass="inp"
              placeholder="e.g. 5" />
          </div>
          <div>
            <label class="lbl">Hourly Rate (&#8377;)</label>
            <asp:TextBox ID="txtPrice" runat="server" CssClass="inp"
              placeholder="e.g. 500" />
          </div>
        </div>

        <div class="mt-4">
          <label class="lbl">About Me</label>
          <asp:TextBox ID="txtAbout" runat="server" CssClass="inp"
            TextMode="MultiLine"
            placeholder="Write a short bio about yourself, your teaching style and experience..."
            style="min-height:110px;resize:vertical;" />
        </div>
      </div>

      <!-- SUBJECTS -->
      <div class="card">
        <div class="sec-title">
          <div class="sec-icon" style="background:#FEF3C7;border:1px solid #FDE68A;">
            <i class="fas fa-book" style="color:#B45309;font-size:.8rem"></i>
          </div>
          <div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">Subjects Taught</h4>
            <p class="text-xs" style="color:var(--txt3)">Add up to 2 subjects</p>
          </div>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="lbl">Subject 1</label>
            <asp:TextBox ID="txtSubject1" runat="server" CssClass="inp"
              placeholder="e.g. Mathematics" />
          </div>
          <div>
            <label class="lbl">Subject 2</label>
            <asp:TextBox ID="txtSubject2" runat="server" CssClass="inp"
              placeholder="e.g. Physics" />
          </div>
        </div>
      </div>

      <!-- MEDIA -->
      <div class="card">
        <div class="sec-title">
          <div class="sec-icon" style="background:#EEF2FF;border:1px solid #C7D2FE;">
            <i class="fas fa-photo-film" style="color:#3730A3;font-size:.8rem"></i>
          </div>
          <div>
            <h4 class="fs text-sm font-bold" style="color:var(--c1)">Introduction Video</h4>
            <p class="text-xs" style="color:var(--txt3)">Upload a short intro video for students</p>
          </div>
        </div>

        <div class="file-wrap mb-4"
             onclick="document.getElementById('<%= fuVideo.ClientID %>').click()">
          <i class="fas fa-video mb-1 block" style="color:var(--c3);font-size:1.2rem"></i>
          <p class="text-xs font-semibold" style="color:var(--c2)">Click to upload video</p>
          <p class="text-xs mt-0.5" style="color:var(--txt3)">MP4, MOV up to 50MB</p>
          <asp:FileUpload ID="fuVideo" runat="server" style="display:none;" />
        </div>

        <video id="videoPreview" runat="server" ClientIDMode="Static"
               controls
               style="width:100%;border-radius:12px;border:1px solid var(--border);
                      box-shadow:0 2px 12px rgba(27,60,83,.08);display:none;">
        </video>
      </div>

      <!-- ACTIONS -->
      <div style="display:flex;align-items:center;justify-content:flex-end;gap:12px;"
           class="fa">
        <a href="TutorDashboard.aspx" class="btn-ghost">
          <i class="fas fa-xmark"></i> Cancel
        </a>
        <asp:Button ID="btnSave" runat="server"
          Text="Save Profile"
          CssClass="btn-primary"
          OnClick="btnSave_Click" />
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

<!-- TOAST -->
<div id="toastBox" class="toast">
  <div style="width:30px;height:30px;border-radius:50%;background:rgba(255,255,255,.15);
       display:flex;align-items:center;justify-content:center;flex-shrink:0;">
    <i class="fas fa-check" style="color:#22C55E;font-size:.8rem"></i>
  </div>
  <div>
    <p style="font-size:.82rem;font-weight:700;margin-bottom:2px;">Profile Saved!</p>
    <p style="font-size:.72rem;opacity:.65;">Your changes have been updated.</p>
  </div>
</div>

</form>

<script>
    window.onload = function () {
        document.getElementById('pageLoader').style.display = 'none';

        // Show video if src set
        var vid = document.getElementById('videoPreview');
        if (vid && vid.getAttribute('src') && vid.getAttribute('src') !== '') {
            vid.style.display = 'block';
        }

        // Show image if loaded
        var img = document.getElementById('<%= imgProfile.ClientID %>');
    if (img && img.src && img.src.indexOf('data:') === 0) {
        img.style.display = 'block';
        document.getElementById('avPlaceholder').style.display = 'none';
    }

    // Toast on saved param
    if (window.location.search.indexOf('saved=1') > -1) {
        var t = document.getElementById('toastBox');
        t.classList.add('show');
        setTimeout(function () { t.classList.remove('show'); }, 3500);
    }
};

// Preview uploaded image
document.addEventListener('change', function (e) {
    if (e.target.id === '<%= fuImage.ClientID %>') {
        var file = e.target.files[0];
        if (!file) return;
        var reader = new FileReader();
        reader.onload = function (ev) {
            var img = document.getElementById('<%= imgProfile.ClientID %>');
            img.src = ev.target.result;
            img.style.display = 'block';
            document.getElementById('avPlaceholder').style.display = 'none';
        };
        reader.readAsDataURL(file);
    }
    if (e.target.id === '<%= fuVideo.ClientID %>') {
        var file = e.target.files[0];
        if (!file) return;
        var vid = document.getElementById('videoPreview');
        vid.src = URL.createObjectURL(file);
        vid.style.display = 'block';
    }
});
</script>
</body>
</html>