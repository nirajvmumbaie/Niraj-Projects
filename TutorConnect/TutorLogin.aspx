<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="TutorLogin.aspx.cs"
    Inherits="TutorConnect.TutorLogin" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>Tutor Login | TutorConnect</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
  background:radial-gradient(circle,rgba(35,76,106,.09),transparent 70%);
  top:-130px;left:-100px;z-index:0;}
.orb2{position:fixed;width:360px;height:360px;border-radius:50%;pointer-events:none;
  background:radial-gradient(circle,rgba(27,60,83,.07),transparent 70%);
  bottom:-80px;right:-80px;z-index:0;}
.inp{width:100%;background:#fff;border:1.5px solid var(--border);
  border-radius:11px;padding:11px 14px 11px 40px;font-size:.88rem;color:var(--txt);
  outline:none;transition:all .3s;font-family:'DM Sans',sans-serif;}
.inp:focus{border-color:var(--c2);box-shadow:0 0 0 3px rgba(35,76,106,.1);}
.inp::placeholder{color:var(--txt3);}
.inp-icon{position:absolute;left:13px;top:50%;transform:translateY(-50%);
  color:var(--c3);font-size:.82rem;pointer-events:none;}
.btn-primary{width:100%;background:linear-gradient(135deg,var(--c2),var(--c1));
  color:#fff;border:none;border-radius:11px;padding:12px;font-size:.9rem;
  font-weight:600;cursor:pointer;transition:all .2s;
  display:flex;align-items:center;justify-content:center;gap:8px;
  font-family:'DM Sans',sans-serif;}
.btn-primary:hover{opacity:.88;transform:translateY(-1px);}
.btn-home{display:inline-flex;align-items:center;gap:7px;
  background:var(--bgs);border:1.5px solid var(--border);
  color:var(--txt2);border-radius:10px;padding:8px 16px;
  font-size:.82rem;font-weight:600;text-decoration:none;transition:all .2s;}
.btn-home:hover{border-color:var(--c3);color:var(--c1);background:#fff;}
.feature-item{display:flex;align-items:center;gap:12px;
  background:rgba(255,255,255,.08);border:1px solid rgba(255,255,255,.12);
  border-radius:12px;padding:12px 14px;}
.feature-icon{width:32px;height:32px;border-radius:9px;
  background:rgba(255,255,255,.15);display:flex;align-items:center;
  justify-content:center;flex-shrink:0;}
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}
.fa-in{animation:fu .5s ease;}
@keyframes fu{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}
</style>
</head>

<body class="flex items-center justify-center min-h-screen px-4 py-10">
<div class="orb1"></div>
<div class="orb2"></div>

<form runat="server" id="frmLogin" class="w-full max-w-4xl relative z-10 fa-in">

  <div class="grid grid-cols-1 md:grid-cols-2 rounded-2xl overflow-hidden shadow-xl"
       style="border:1px solid var(--border);">

    <!-- ══ LEFT PANEL ══ -->
    <div style="background:linear-gradient(145deg,#1B3C53 0%,#234C6A 60%,#2d5f82 100%);"
         class="p-8 flex flex-col justify-between">

      <!-- Brand -->
      <div>
        <div class="flex items-center gap-3 mb-8">
          <div style="background:rgba(255,255,255,.15);border:1px solid rgba(255,255,255,.2)"
               class="w-10 h-10 rounded-xl flex items-center justify-center">
            <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg"
                 style="width:20px;height:20px;">
              <path d="M12 3L2 8.5L12 14L22 8.5L12 3Z" fill="white" fill-opacity="0.95"/>
              <path d="M6 11.2V16.5C6 16.5 8.5 19 12 19C15.5 19 18 16.5 18 16.5V11.2L12 14.5L6 11.2Z"
                    fill="white" fill-opacity="0.75"/>
              <line x1="22" y1="8.5" x2="22" y2="14" stroke="white" stroke-width="1.6"
                    stroke-linecap="round"/>
              <circle cx="22" cy="14.8" r="1.1" fill="white" fill-opacity="0.9"/>
            </svg>
          </div>
          <span class="fs font-bold text-xl text-white">
            Tutor<span style="color:#7AB8D9">Connect</span>
          </span>
        </div>

        <div class="mb-2 flex items-center gap-2">
          <div style="background:rgba(255,255,255,.1);border:1px solid rgba(255,255,255,.15)"
               class="px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-2">
            <span class="pulse" style="width:6px;height:6px;border-radius:50%;
              background:#4ADE80;display:inline-block"></span>
            <span style="color:rgba(255,255,255,.8)">TUTOR PORTAL</span>
          </div>
        </div>

        <h2 class="fs text-2xl font-bold text-white mb-2 mt-4">
          Teach Smarter.<br/>Grow Faster.
        </h2>
        <p style="color:rgba(255,255,255,.65);font-size:.85rem;line-height:1.7;"
           class="mb-8">
          Manage your sessions, connect with students<br/>and track your performance.
        </p>

        <!-- Features -->
        <div class="flex flex-col gap-3">
          <div class="feature-item">
            <div class="feature-icon">
              <i class="fas fa-users" style="color:#7AB8D9;font-size:.82rem"></i>
            </div>
            <div>
              <p class="text-sm font-semibold text-white">Connect with Students</p>
              <p style="color:rgba(255,255,255,.55);font-size:.75rem;">
                Manage bookings and requests
              </p>
            </div>
          </div>
          <div class="feature-item">
            <div class="feature-icon">
              <i class="fas fa-calendar-check" style="color:#7AB8D9;font-size:.82rem"></i>
            </div>
            <div>
              <p class="text-sm font-semibold text-white">Schedule Sessions</p>
              <p style="color:rgba(255,255,255,.55);font-size:.75rem;">
                Set availability and meeting links
              </p>
            </div>
          </div>
          <div class="feature-item">
            <div class="feature-icon">
              <i class="fas fa-chart-line" style="color:#7AB8D9;font-size:.82rem"></i>
            </div>
            <div>
              <p class="text-sm font-semibold text-white">Track Performance</p>
              <p style="color:rgba(255,255,255,.55);font-size:.75rem;">
                View quiz scores and reviews
              </p>
            </div>
          </div>
        </div>
      </div>

      <!-- Bottom link -->
      <div class="mt-8 pt-6" style="border-top:1px solid rgba(255,255,255,.12);">
        <p style="color:rgba(255,255,255,.5);font-size:.75rem;">
          Are you a student?
          <a href="StudentLogin.aspx"
             style="color:#7AB8D9;font-weight:600;text-decoration:none;margin-left:4px;">
            Login here &rsaquo;
          </a>
        </p>
      </div>
    </div>

    <!-- ══ RIGHT LOGIN FORM ══ -->
    <div style="background:var(--card);" class="p-8 flex flex-col justify-center">

      <!-- Top bar -->
      <div class="flex items-center justify-between mb-8">
        <div>
          <p style="color:var(--txt3);font-size:.75rem;font-weight:600;
             text-transform:uppercase;letter-spacing:.07em;margin-bottom:4px;">
            Welcome Back
          </p>
          <h3 class="fs text-2xl font-bold" style="color:var(--c1)">Tutor Login</h3>
        </div>
        <a href="Default.aspx" class="btn-home">
          <i class="fas fa-house" style="font-size:.75rem"></i>
          Home
        </a>
      </div>

      <!-- Error message -->
      <asp:Panel ID="pnlError" runat="server" Visible="false">
        <div style="background:#FEE2E2;border:1px solid #FECACA;border-radius:10px;
             padding:10px 14px;display:flex;align-items:center;gap:9px;
             font-size:.82rem;color:#991B1B;margin-bottom:16px;">
          <i class="fas fa-circle-exclamation flex-shrink-0"></i>
          <asp:Label ID="lblError" runat="server" />
        </div>
      </asp:Panel>

      <!-- Email -->
      <div class="mb-4">
        <label class="block mb-1.5"
               style="font-size:.74rem;font-weight:600;color:var(--txt2);
                      text-transform:uppercase;letter-spacing:.05em;">
          Email Address
        </label>
        <div style="position:relative;">
          <i class="fas fa-envelope inp-icon"></i>
          <asp:TextBox ID="txtEmail" runat="server" CssClass="inp"
            placeholder="tutor@example.com" />
        </div>
      </div>

      <!-- Password -->
      <div class="mb-6">
        <div class="flex items-center justify-between mb-1.5">
          <label style="font-size:.74rem;font-weight:600;color:var(--txt2);
                        text-transform:uppercase;letter-spacing:.05em;">
            Password
          </label>
          
        </div>
        <div style="position:relative;">
          <i class="fas fa-lock inp-icon"></i>
          <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
            CssClass="inp" placeholder="Enter your password"
            style="padding-right:42px;" />
          <button type="button" id="togglePwd"
                  style="position:absolute;right:13px;top:50%;transform:translateY(-50%);
                         background:none;border:none;cursor:pointer;
                         color:var(--txt3);font-size:.82rem;"
                  onclick="togglePassword()">
            <i class="fas fa-eye" id="eyeIcon"></i>
          </button>
        </div>
      </div>

      <!-- Login button -->
      <asp:Button ID="btnLogin" runat="server"
        Text="Sign In"
        OnClick="btnLogin_Click"
        CssClass="btn-primary" />

      <!-- Divider -->
      <div style="display:flex;align-items:center;gap:12px;margin:20px 0;">
        <div style="flex:1;height:1px;background:var(--border);"></div>
        <span style="font-size:.75rem;color:var(--txt3);">New to TutorConnect?</span>
        <div style="flex:1;height:1px;background:var(--border);"></div>
      </div>

      <!-- Register -->
      <a href="TutorRegister.aspx"
         style="display:flex;align-items:center;justify-content:center;gap:8px;
                width:100%;background:var(--bgs);border:1.5px solid var(--border);
                color:var(--c1);border-radius:11px;padding:11px;font-size:.88rem;
                font-weight:600;text-decoration:none;transition:all .2s;"
         onmouseover="this.style.borderColor='var(--c3)';this.style.background='#fff'"
         onmouseout="this.style.borderColor='var(--border)';this.style.background='var(--bgs)'">
        <i class="fas fa-user-plus" style="font-size:.82rem"></i>
        Create an Account
      </a>

      <!-- Footer note -->
      <p class="text-center mt-6"
         style="font-size:.72rem;color:var(--txt3);line-height:1.6;">
        By signing in you agree to our
        <a href="#" style="color:var(--c3);text-decoration:none;">Terms of Service</a>
        and
        <a href="#" style="color:var(--c3);text-decoration:none;">Privacy Policy</a>.
      </p>

    </div>
  </div>

  <!-- Bottom credit -->
  <p class="text-center mt-5" style="font-size:.72rem;color:var(--txt3);">
    &copy; 2026 TutorConnect Pro. All educational rights reserved.
  </p>

</form>

<script>
    function togglePassword() {
        var inp = document.getElementById('<%= txtPassword.ClientID %>');
        var icon = document.getElementById('eyeIcon');
        if (inp.type === 'password') {
            inp.type = 'text';
            icon.className = 'fas fa-eye-slash';
        } else {
            inp.type = 'password';
            icon.className = 'fas fa-eye';
        }
    }
</script>
</body>
</html>