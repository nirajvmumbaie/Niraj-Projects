<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentLogout.aspx.cs" Inherits="TutorConnect.StudentLogout" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Logging Out | TutorConnect</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700;800&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet" />
    <style>
        body { font-family: 'DM Sans', sans-serif; }
        h1,h2,h3 { font-family: 'Sora', sans-serif; }

        .logo-box {
            width: 52px; height: 52px;
            background: linear-gradient(135deg, #4A90D9 0%, #234C6A 100%);
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            box-shadow: 0 4px 16px rgba(74,144,217,0.4);
        }
        .logo-box svg { width: 30px; height: 30px; display: block; }

        /* Spinner */
        .spinner {
            width: 48px; height: 48px;
            border: 4px solid #e2e8f0;
            border-top-color: #1B3C53;
            border-radius: 50%;
            animation: spin .8s linear infinite;
        }
        @keyframes spin { to { transform: rotate(360deg); } }

        /* Fade in */
        .fade-in {
            opacity: 0;
            animation: fadeIn .6s ease forwards;
        }
        @keyframes fadeIn { to { opacity: 1; } }

        /* Progress bar */
        .progress-fill {
            width: 0%;
            animation: progress 2.8s ease forwards;
        }
        @keyframes progress { to { width: 100%; } }

        /* Countdown */
        #countdown {
            animation: pulse 1s ease infinite;
        }
        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50%       { opacity: .5; }
        }
    </style>
</head>
<body class="bg-slate-50 min-h-screen flex items-center justify-center p-4">
<form id="form1" runat="server">

    <div class="fade-in w-full max-w-md">

        <!-- CARD -->
        <div class="bg-white rounded-3xl shadow-xl overflow-hidden">

            <!-- TOP GRADIENT STRIP -->
            <div class="h-2 bg-gradient-to-r from-[#1B3C53] via-[#2d5f82] to-[#4A90D9]"></div>

            <div class="px-10 py-12 flex flex-col items-center text-center">

                <!-- LOGO -->
                <div class="logo-box mb-5">
                    <svg viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <path d="M12 3L2 8.5L12 14L22 8.5L12 3Z"
                              fill="white" fill-opacity="0.95"/>
                        <path d="M6 11.2V16.5C6 16.5 8.5 19 12 19C15.5 19 18 16.5 18 16.5V11.2L12 14.5L6 11.2Z"
                              fill="white" fill-opacity="0.75"/>
                        <line x1="22" y1="8.5" x2="22" y2="14"
                              stroke="white" stroke-width="1.6" stroke-linecap="round"/>
                        <circle cx="22" cy="14.8" r="1.1"
                                fill="white" fill-opacity="0.9"/>
                    </svg>
                </div>

                <!-- BRAND -->
                <h1 class="text-2xl font-bold text-[#1B3C53] mb-1" style="font-family:'Sora',sans-serif;">
                    TutorConnect
                </h1>
                <p class="text-sm text-slate-400 mb-8">Student Learning Platform</p>

                <!-- SPINNER -->
                <div class="spinner mb-6"></div>

                <!-- MESSAGE -->
                <h2 class="text-lg font-700 text-[#1B3C53] mb-2" style="font-family:'Sora',sans-serif;">
                    Signing you out...
                </h2>
                <p class="text-sm text-slate-500 mb-6">
                    Your session is being securely ended. You will be redirected in
                    <span id="countdown" class="font-bold text-[#1B3C53]">3</span> seconds.
                </p>

                <!-- PROGRESS BAR -->
                <div class="w-full bg-slate-100 rounded-full h-1.5 mb-8 overflow-hidden">
                    <div class="progress-fill h-full bg-gradient-to-r from-[#1B3C53] to-[#4A90D9] rounded-full"></div>
                </div>

                <!-- DIVIDER -->
                <div class="w-full border-t border-slate-100 mb-6"></div>

                <!-- SESSION ENDED CHIPS -->
                <div class="flex gap-3 flex-wrap justify-center mb-6">
                    <div class="flex items-center gap-2 bg-green-50 text-green-700 text-xs font-600 px-3 py-1.5 rounded-full">
                        <i class="fa-solid fa-shield-halved text-green-500"></i>
                        Session Secured
                    </div>
                    <div class="flex items-center gap-2 bg-blue-50 text-blue-700 text-xs font-600 px-3 py-1.5 rounded-full">
                        <i class="fa-solid fa-cookie-bite text-blue-400"></i>
                        Cookies Cleared
                    </div>
                    <div class="flex items-center gap-2 bg-slate-50 text-slate-600 text-xs font-600 px-3 py-1.5 rounded-full">
                        <i class="fa-solid fa-right-from-bracket text-slate-400"></i>
                        Logged Out
                    </div>
                </div>

                <!-- MANUAL REDIRECT -->
                <p class="text-xs text-slate-400">
                    Not redirected?
                    <a href="StudentLogin.aspx"
                       class="text-[#1B3C53] font-semibold underline underline-offset-2 hover:text-[#234C6A]">
                        Click here to login
                    </a>
                </p>

            </div>

            <!-- BOTTOM STRIP -->
            <div class="bg-slate-50 border-t border-slate-100 px-10 py-4 text-center">
                <p class="text-xs text-slate-400">
                    &copy; 2024 TutorConnect Pro. All educational rights reserved.
                </p>
            </div>

        </div>

    </div>

</form>

<script>
    // Countdown timer
    var seconds = 3;
    var el = document.getElementById('countdown');
    var timer = setInterval(function () {
        seconds--;
        if (el) el.textContent = seconds;
        if (seconds <= 0) {
            clearInterval(timer);
            window.location.href = 'StudentLogin.aspx';
        }
    }, 1000);
</script>
</body>
</html>