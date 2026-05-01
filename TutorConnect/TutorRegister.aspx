<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TutorRegister.aspx.cs"
    Inherits="TutorConnect.TutorRegister" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>TutorConnect — Tutor Registration</title>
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
.inp.inp-error{border-color:#ef4444 !important;box-shadow:0 0 0 3px rgba(239,68,68,.12) !important;}
.inp-icon{position:absolute;left:13px;top:50%;transform:translateY(-50%);
  color:var(--c3);font-size:.82rem;pointer-events:none;}
.lbl{font-size:.74rem;font-weight:600;color:var(--txt2);
  text-transform:uppercase;letter-spacing:.05em;margin-bottom:5px;display:block;}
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
.step-dot{width:28px;height:28px;border-radius:50%;
  background:rgba(255,255,255,.15);border:1.5px solid rgba(255,255,255,.25);
  display:flex;align-items:center;justify-content:center;
  color:#fff;font-size:.72rem;font-weight:700;flex-shrink:0;
  font-family:'Sora',sans-serif;}
.step-line{flex:1;height:1px;background:rgba(255,255,255,.15);}
.pulse{animation:pl 2s infinite;}
@keyframes pl{0%,100%{opacity:1}50%{opacity:.4}}
.fa-in{animation:fu .5s ease;}
@keyframes fu{from{opacity:0;transform:translateY(16px)}to{opacity:1;transform:translateY(0)}}

/* Inline field error text */
.field-error{display:none;font-size:.72rem;color:#ef4444;margin-top:4px;}
.field-error.visible{display:block;}
</style>
</head>

<body class="flex items-center justify-center min-h-screen px-4 py-10">
<div class="orb1"></div>
<div class="orb2"></div>

<form id="frmRegister" runat="server"
      class="w-full max-w-4xl relative z-10 fa-in">

  <div class="grid grid-cols-1 md:grid-cols-2 rounded-2xl overflow-hidden shadow-xl"
       style="border:1px solid var(--border);">

    <!-- ══ LEFT PANEL ══ -->
    <div style="background:linear-gradient(145deg,#1B3C53 0%,#234C6A 60%,#2d5f82 100%);"
         class="p-8 flex flex-col justify-between">

      <div>
        <!-- Brand -->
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

        <!-- Badge -->
        <div class="mb-4 flex items-center gap-2">
          <div style="background:rgba(255,255,255,.1);border:1px solid rgba(255,255,255,.15)"
               class="px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-2">
            <span class="pulse" style="width:6px;height:6px;border-radius:50%;
              background:#4ADE80;display:inline-block"></span>
            <span style="color:rgba(255,255,255,.8)">TUTOR PORTAL</span>
          </div>
        </div>

        <h2 class="fs text-2xl font-bold text-white mb-2">
          Teach. Inspire.<br/>Earn.
        </h2>
        <p style="color:rgba(255,255,255,.65);font-size:.85rem;line-height:1.7;"
           class="mb-8">
          Join thousands of tutors on TutorConnect.<br/>
          Manage sessions, grow your students and<br/>
          build your teaching career.
        </p>

        <!-- How it works steps -->
        <p style="color:rgba(255,255,255,.5);font-size:.72rem;font-weight:600;
           text-transform:uppercase;letter-spacing:.08em;margin-bottom:12px;">
          How it works
        </p>
        <div class="flex flex-col gap-3">
          <div class="feature-item">
            <div class="step-dot">1</div>
            <div>
              <p class="text-sm font-semibold text-white">Create Your Account</p>
              <p style="color:rgba(255,255,255,.55);font-size:.75rem;">
                Register with your name, email and password
              </p>
            </div>
          </div>
          <div class="feature-item">
            <div class="step-dot">2</div>
            <div>
              <p class="text-sm font-semibold text-white">Complete Your Profile</p>
              <p style="color:rgba(255,255,255,.55);font-size:.75rem;">
                Add subjects, qualifications and hourly rate
              </p>
            </div>
          </div>
          <div class="feature-item">
            <div class="step-dot">3</div>
            <div>
              <p class="text-sm font-semibold text-white">Start Teaching</p>
              <p style="color:rgba(255,255,255,.55);font-size:.75rem;">
                Accept bookings and manage your sessions
              </p>
            </div>
          </div>
        </div>
      </div>

      <!-- Bottom crosslink -->
      <div class="mt-8 pt-6" style="border-top:1px solid rgba(255,255,255,.12);">
        <p style="color:rgba(255,255,255,.5);font-size:.75rem;">
          Already have an account?
          <a href="TutorLogin.aspx"
             style="color:#7AB8D9;font-weight:600;text-decoration:none;margin-left:4px;">
            Sign in &rsaquo;
          </a>
        </p>
      </div>
    </div>

    <!-- ══ RIGHT REGISTER FORM ══ -->
    <div style="background:var(--card);" class="p-8 flex flex-col justify-center">

      <!-- Top bar -->
      <div class="flex items-center justify-between mb-7">
        <div>
          <p style="color:var(--txt3);font-size:.75rem;font-weight:600;
             text-transform:uppercase;letter-spacing:.07em;margin-bottom:4px;">
            Get Started
          </p>
          <h3 class="fs text-2xl font-bold" style="color:var(--c1)">Create Account</h3>
        </div>
        <a href="Default.aspx" class="btn-home">
          <i class="fas fa-house" style="font-size:.75rem"></i>
          Home
        </a>
      </div>

      <!-- Server-side Error panel -->
      <asp:Panel ID="pnlError" runat="server" Visible="false">
        <div style="background:#FEE2E2;border:1px solid #FECACA;border-radius:10px;
             padding:10px 14px;display:flex;align-items:center;gap:9px;
             font-size:.82rem;color:#991B1B;margin-bottom:16px;">
          <i class="fas fa-circle-exclamation flex-shrink-0"></i>
          <asp:Label ID="lblError" runat="server" />
        </div>
      </asp:Panel>

      <!-- Full Name -->
      <div class="mb-1">
        <label class="lbl">Full Name</label>
        <div style="position:relative;">
          <i class="fas fa-user inp-icon"></i>
          <asp:TextBox ID="txtFullName" runat="server" CssClass="inp"
            placeholder="Letters only (e.g. Pramod Singh)" />
        </div>
        <span id="errFullName" class="field-error">
          ⚠ Full name must contain letters only — no numbers or symbols.
        </span>
      </div>

      <!-- Email -->
      <div class="mb-1 mt-3">
        <label class="lbl">Email Address</label>
        <div style="position:relative;">
          <i class="fas fa-envelope inp-icon"></i>
          <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"
            CssClass="inp" placeholder="yourname@gmail.com" />
        </div>
        <span id="errEmail" class="field-error">
          ⚠ Email must be a valid @gmail.com address.
        </span>
      </div>

      <!-- Password -->
      <div class="mb-5 mt-3">
        <label class="lbl">Password</label>
        <div style="position:relative;">
          <i class="fas fa-lock inp-icon"></i>
          <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
            CssClass="inp" placeholder="Min 8 chars, letters &amp; numbers"
            style="padding-right:42px;" />
          <button type="button" id="togglePwd"
                  style="position:absolute;right:13px;top:50%;transform:translateY(-50%);
                         background:none;border:none;cursor:pointer;
                         color:var(--txt3);font-size:.82rem;"
                  onclick="togglePassword()">
            <i class="fas fa-eye" id="eyeIcon"></i>
          </button>
        </div>
        <span id="errPassword" class="field-error">
          ⚠ Password must be at least 8 characters and contain letters and numbers.
        </span>
        <p style="font-size:.72rem;color:var(--txt3);margin-top:5px;" id="pwdHint">
          <i class="fas fa-shield-halved" style="margin-right:4px;color:var(--c3)"></i>
          Use at least 8 characters with letters and numbers.
        </p>
      </div>

      <!-- Register button -->
      <asp:Button ID="btnRegister" runat="server"
        Text="Create Tutor Account"
        OnClick="btnRegister_Click"
        OnClientClick="return validateForm();"
        CssClass="btn-primary" />

      <!-- Divider -->
      <div style="display:flex;align-items:center;gap:12px;margin:20px 0;">
        <div style="flex:1;height:1px;background:var(--border);"></div>
        <span style="font-size:.75rem;color:var(--txt3);">Already registered?</span>
        <div style="flex:1;height:1px;background:var(--border);"></div>
      </div>

      <!-- Login link -->
      <a href="TutorLogin.aspx"
         style="display:flex;align-items:center;justify-content:center;gap:8px;
                width:100%;background:var(--bgs);border:1.5px solid var(--border);
                color:var(--c1);border-radius:11px;padding:11px;font-size:.88rem;
                font-weight:600;text-decoration:none;transition:all .2s;"
         onmouseover="this.style.borderColor='var(--c3)';this.style.background='#fff'"
         onmouseout="this.style.borderColor='var(--border)';this.style.background='var(--bgs)'">
        <i class="fas fa-right-to-bracket" style="font-size:.82rem"></i>
        Sign In to Existing Account
      </a>

      <!-- Terms note -->
      <p class="text-center mt-6"
         style="font-size:.72rem;color:var(--txt3);line-height:1.6;">
        By creating an account you agree to our
        <a href="#" style="color:var(--c3);text-decoration:none;">Terms of Service</a>
        and
        <a href="#" style="color:var(--c3);text-decoration:none;">Privacy Policy</a>.
      </p>

    </div>
  </div>

  <!-- Footer -->
  <p class="text-center mt-5" style="font-size:.72rem;color:var(--txt3);">
    &copy; 2026 TutorConnect Pro. All educational rights reserved.
  </p>

</form>

<script>
    /* ── helpers ── */
    function setError(inputId, errId, show) {
        var input = document.getElementById(inputId);
        var err = document.getElementById(errId);
        if (!input || !err) return;
        if (show) {
            input.classList.add('inp-error');
            err.classList.add('visible');
        } else {
            input.classList.remove('inp-error');
            err.classList.remove('visible');
        }
    }

    /* ── real-time listeners ── */
    document.addEventListener('DOMContentLoaded', function () {

        // Full Name — letters and spaces only
        var nameEl = document.getElementById('<%= txtFullName.ClientID %>');
        nameEl.addEventListener('input', function () {
            var ok = /^[A-Za-z\s]+$/.test(this.value.trim()) && this.value.trim() !== '';
            setError('<%= txtFullName.ClientID %>', 'errFullName', !ok);
        });

        // Email — must be @gmail.com
        var emailEl = document.getElementById('<%= txtEmail.ClientID %>');
        emailEl.addEventListener('input', function () {
            var ok = /^[a-zA-Z0-9._%+\-]+@gmail\.com$/.test(this.value.trim());
            setError('<%= txtEmail.ClientID %>', 'errEmail', !ok);
        });

        // Password — min 8 chars, at least one letter and one number
        var passEl = document.getElementById('<%= txtPassword.ClientID %>');
        passEl.addEventListener('input', function () {
            var ok = this.value.length >= 8 &&
                /[A-Za-z]/.test(this.value) &&
                /[0-9]/.test(this.value);
            setError('<%= txtPassword.ClientID %>', 'errPassword', !ok);
        });
    });

    /* ── full validation on submit ── */
    function validateForm() {
        var isValid = true;

        // Full Name
        var name = document.getElementById('<%= txtFullName.ClientID %>').value.trim();
        var nameOk = /^[A-Za-z\s]+$/.test(name) && name !== '';
        setError('<%= txtFullName.ClientID %>', 'errFullName', !nameOk);
        if (!nameOk) isValid = false;

        // Email
        var email   = document.getElementById('<%= txtEmail.ClientID %>').value.trim();
        var emailOk = /^[a-zA-Z0-9._%+\-]+@gmail\.com$/.test(email);
        setError('<%= txtEmail.ClientID %>', 'errEmail', !emailOk);
        if (!emailOk) isValid = false;

        // Password
        var pass    = document.getElementById('<%= txtPassword.ClientID %>').value;
        var passOk  = pass.length >= 8 && /[A-Za-z]/.test(pass) && /[0-9]/.test(pass);
        setError('<%= txtPassword.ClientID %>', 'errPassword', !passOk);
        if (!passOk) isValid = false;

        return isValid;
    }

    /* ── toggle password visibility ── */
    function togglePassword() {
        var inp  = document.getElementById('<%= txtPassword.ClientID %>');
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