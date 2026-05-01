<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="TutorConnect.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>TutorConnect - Find the Perfect Tutor</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet" />
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sora: ['Sora', 'sans-serif'],
                        dm: ['DM Sans', 'sans-serif'],
                    },
                    colors: {
                        primary: '#1B3C53',
                        secondary: '#234C6A',
                        accent: '#456882',
                        skyblue: '#7dd3f7',
                    },
                }
            }
        }
    </script>
    <style>
        body { font-family: 'DM Sans', sans-serif; }
        .font-sora { font-family: 'Sora', sans-serif; }
        .hero-gradient { background: linear-gradient(135deg, #1B3C53 0%, #234C6A 60%, #456882 100%); }
        .cta-gradient  { background: linear-gradient(135deg, #1B3C53, #234C6A); }
        .ham-line { display: block; width: 22px; height: 2px; background: white; border-radius: 2px; transition: all 0.3s; }
        .mob-open .l1 { transform: translateY(7px) rotate(45deg); }
        .mob-open .l2 { opacity: 0; }
        .mob-open .l3 { transform: translateY(-7px) rotate(-45deg); }
        @keyframes float  { 0%,100%{ transform:translateY(0) } 50%{ transform:translateY(-8px) } }
        @keyframes fadeIn { from{ opacity:0; transform:translateY(16px) } to{ opacity:1; transform:translateY(0) } }
        .animate-float    { animation: float 4s ease-in-out infinite; }
        .animate-float-d1 { animation: float 4s ease-in-out 1.2s infinite; }
        .animate-float-d2 { animation: float 4s ease-in-out 2.2s infinite; }
        .animate-fadein   { animation: fadeIn 0.8s ease both; }
        .animate-fadein-d { animation: fadeIn 0.9s 0.2s ease both; opacity: 0; }
    </style>
</head>
<body class="bg-[#E3E3E3] text-[#1a2a35]">
<form id="form1" runat="server">

    <!-- ══════════════════════════ NAVBAR ══════════════════════════ -->
    <nav class="bg-primary sticky top-0 z-50 shadow-lg">
        <div class="max-w-7xl mx-auto px-5 md:px-10 h-16 flex items-center justify-between">

            <!-- Logo -->
            <a href="Default" class="flex items-center gap-2 font-sora font-bold text-xl text-white no-underline">
                <div class="w-10 h-10 bg-skyblue rounded-xl flex items-center justify-center flex-shrink-0">
                    <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                        <polygon points="12,2 22,7 12,12 2,7" fill="#1B3C53"/>
                        <path d="M6 9.5V15.5C6 15.5 8.5 18 12 18C15.5 18 18 15.5 18 15.5V9.5L12 12.5L6 9.5Z" fill="#1B3C53"/>
                        <line x1="22" y1="7" x2="22" y2="13" stroke="#1B3C53" stroke-width="1.8" stroke-linecap="round"/>
                        <circle cx="22" cy="14" r="1.2" fill="#1B3C53"/>
                    </svg>
                </div>
                Tutor<span class="text-skyblue">Connect</span>
            </a>

            <!-- Desktop Nav Links -->
            <ul class="hidden md:flex gap-7 list-none m-0 p-0">
                <li><a href="Default"   class="text-white text-sm font-semibold transition-colors no-underline border-b-2 border-skyblue pb-0.5">Home</a></li>
                <li><a href="FindTutors" class="text-white/75 hover:text-white text-sm transition-colors no-underline">Find Tutors</a></li>
                <li><a href="About"     class="text-white/75 hover:text-white text-sm transition-colors no-underline">About</a></li>
                <li><a href="Contact"   class="text-white/75 hover:text-white text-sm transition-colors no-underline">Contact</a></li>
            </ul>

            <!-- Desktop Buttons -->
            <div class="hidden md:flex gap-2">
                <asp:Button ID="btnStudentLogin" runat="server" Text="Student Login"
                    CssClass="border border-white/40 text-white hover:border-white hover:bg-white/10 px-5 py-2 rounded-lg text-sm font-medium transition-all bg-transparent"
                    OnClick="btnStudentLogin_Click" />
                <asp:Button ID="btnTutorLogin" runat="server" Text="Tutor Login"
                    CssClass="bg-white text-primary hover:bg-blue-50 px-5 py-2 rounded-lg text-sm font-semibold transition-all border-0"
                    OnClick="btnTutorLogin_Click" />
            </div>

            <!-- Hamburger -->
            <button type="button" id="hamburger" onclick="toggleMenu()"
                class="flex md:hidden flex-col gap-[5px] cursor-pointer bg-transparent border-0 p-1">
                <span class="ham-line l1"></span>
                <span class="ham-line l2"></span>
                <span class="ham-line l3"></span>
            </button>
        </div>
    </nav>

    <!-- ══════════════════════════ MOBILE MENU ══════════════════════════ -->
    <div id="mobileMenu" class="hidden fixed top-16 left-0 w-full bg-primary z-40 shadow-2xl px-6 pb-7 pt-3 flex-col">
        <div class="flex items-center gap-2 font-sora font-bold text-lg text-white pb-4 border-b border-white/10 mb-1">
            <div class="w-9 h-9 bg-skyblue rounded-xl flex items-center justify-center flex-shrink-0">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                    <polygon points="12,2 22,7 12,12 2,7" fill="#1B3C53"/>
                    <path d="M6 9.5V15.5C6 15.5 8.5 18 12 18C15.5 18 18 15.5 18 15.5V9.5L12 12.5L6 9.5Z" fill="#1B3C53"/>
                    <line x1="22" y1="7" x2="22" y2="13" stroke="#1B3C53" stroke-width="1.8" stroke-linecap="round"/>
                    <circle cx="22" cy="14" r="1.2" fill="#1B3C53"/>
                </svg>
            </div>
            Tutor<span class="text-skyblue">Connect</span>
        </div>
        <a href="Default"   class="text-white    text-[15px] py-4 border-b border-white/10 no-underline font-semibold">Home</a>
        <a href="FindTutor" class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">Find Tutors</a>
        <a href="About"     class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">About</a>
        <a href="Contact"   class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">Contact</a>
        <div class="flex gap-3 mt-5 flex-wrap">
            <asp:Button ID="btnStudentLoginMob" runat="server" Text="Student Login"
                CssClass="flex-1 border border-white/40 text-white px-4 py-3 rounded-lg text-sm font-medium bg-transparent"
                OnClick="btnStudentLogin_Click" />
            <asp:Button ID="btnTutorLoginMob" runat="server" Text="Tutor Login"
                CssClass="flex-1 bg-white text-primary px-4 py-3 rounded-lg text-sm font-semibold border-0"
                OnClick="btnTutorLogin_Click" />
        </div>
    </div>

    <!-- ══════════════════════════ HERO ══════════════════════════ -->
    <section class="hero-gradient px-5 md:px-10 py-16 md:py-20">
        <div class="max-w-7xl mx-auto grid grid-cols-1 md:grid-cols-2 gap-10 md:gap-12 items-center">

            <!-- Left Text -->
            <div class="animate-fadein text-center md:text-left">
                <div class="inline-flex items-center gap-2 bg-white/10 border border-white/20 rounded-full px-4 py-[5px] text-xs text-white/90 mb-5">
                    <span class="w-[7px] h-[7px] rounded-full bg-emerald-400 inline-block flex-shrink-0"></span>
                    Trusted by 50,000+ students across India
                </div>
                <h1 class="font-sora text-3xl sm:text-4xl md:text-[38px] font-bold text-white leading-tight tracking-tight mb-4">
                    Find the Perfect Tutor for Your Learning Journey
                </h1>
                <p class="text-white/75 text-[15px] leading-relaxed mb-8 max-w-md mx-auto md:mx-0">
                    Connect with verified, expert tutors for any subject — online or in-person. Learn at your pace, on your schedule.
                </p>
                <div class="flex gap-3 flex-wrap justify-center md:justify-start">
                    <asp:Button ID="btnFindTutors" runat="server" Text="Find Tutors"
                        CssClass="bg-white text-primary hover:bg-blue-50 hover:-translate-y-0.5 px-7 py-3 rounded-xl text-sm font-semibold border-0 transition-all"
                        OnClick="btnFindTutors_Click" />
                    <asp:Button ID="btnBecomeTutor" runat="server" Text="Become a Tutor"
                        CssClass="bg-transparent border border-white/50 text-white hover:border-white hover:bg-white/10 px-7 py-3 rounded-xl text-sm font-medium transition-all"
                        OnClick="btnBecomeTutor_Click" />
                </div>
            </div>

            <!-- Right: SVG Illustration -->
            <div class="animate-fadein-d flex justify-center">
                <svg width="100%" viewBox="0 0 380 320" xmlns="http://www.w3.org/2000/svg" class="max-w-sm md:max-w-full">
                    <rect x="40"  y="230" width="300" height="12"  rx="6" fill="#2a5470"/>
                    <rect x="80"  y="242" width="14"  height="40"  rx="4" fill="#1B3C53"/>
                    <rect x="286" y="242" width="14"  height="40"  rx="4" fill="#1B3C53"/>
                    <rect x="110" y="195" width="160" height="36"  rx="6" fill="#234C6A"/>
                    <rect x="126" y="193" width="128" height="4"   rx="2" fill="#1B3C53"/>
                    <rect x="106" y="78"  width="168" height="118" rx="10" fill="#1B3C53"/>
                    <rect x="112" y="84"  width="156" height="106" rx="7"  fill="#0d2233"/>
                    <rect x="118" y="90"  width="90"  height="65"  rx="5"  fill="#1a3a50"/>
                    <circle cx="163" cy="113" r="18" fill="#3b82f6"/>
                    <circle cx="163" cy="104" r="8"  fill="#93c5fd"/>
                    <ellipse cx="163" cy="126" rx="13" ry="8" fill="#93c5fd"/>
                    <rect x="122" y="146" width="82" height="5"  rx="2" fill="#234C6A"/>
                    <rect x="136" y="148" width="54" height="3"  rx="1" fill="#7dd3f7" opacity="0.7"/>
                    <rect x="214" y="90"  width="56" height="40" rx="5" fill="#1a3a50"/>
                    <circle cx="242" cy="105" r="11" fill="#10b981"/>
                    <circle cx="242" cy="100" r="5"  fill="#6ee7b7"/>
                    <ellipse cx="242" cy="116" rx="8" ry="5" fill="#6ee7b7"/>
                    <rect x="118" y="158" width="152" height="24" rx="5" fill="#0d2233"/>
                    <circle cx="138" cy="170" r="8" fill="#234C6A"/>
                    <circle cx="163" cy="170" r="8" fill="#e74c3c"/>
                    <circle cx="188" cy="170" r="8" fill="#234C6A"/>
                    <circle cx="213" cy="170" r="8" fill="#234C6A"/>
                    <circle cx="252" cy="170" r="7" fill="#10b981"/>
                    <circle cx="190" cy="87"  r="3"   fill="#456882"/>
                    <circle cx="190" cy="87"  r="1.5" fill="#7dd3f7"/>
                    <rect x="166" y="204" width="48" height="18" rx="4" fill="#1B3C53" opacity="0.6"/>
                    <g class="animate-float">
                        <rect x="8" y="100" width="88" height="48" rx="10" fill="white" opacity="0.95"/>
                        <text x="52" y="120" text-anchor="middle" font-family="Sora,sans-serif" font-size="9"  fill="#1B3C53" font-weight="600">Today's Topic</text>
                        <text x="52" y="134" text-anchor="middle" font-family="Sora,sans-serif" font-size="11" fill="#3b82f6" font-weight="700">y = mx + c</text>
                        <text x="52" y="144" text-anchor="middle" font-family="Sora,sans-serif" font-size="8"  fill="#6b8393">Linear Equations</text>
                    </g>
                    <g class="animate-float-d1">
                        <rect x="284" y="88" width="90" height="52" rx="10" fill="white" opacity="0.95"/>
                        <text x="329" y="108" text-anchor="middle" font-family="Sora,sans-serif" font-size="9"  fill="#1B3C53" font-weight="600">Session Rating</text>
                        <text x="329" y="124" text-anchor="middle" font-family="Sora,sans-serif" font-size="14" fill="#f59e0b" font-weight="700">&#9733;&#9733;&#9733;&#9733;&#9733;</text>
                        <text x="329" y="136" text-anchor="middle" font-family="Sora,sans-serif" font-size="8"  fill="#6b8393">4.9 / 5.0</text>
                    </g>
                    <g class="animate-float-d2">
                        <rect x="264" y="188" width="108" height="46" rx="10" fill="white" opacity="0.95"/>
                        <circle cx="284" cy="208" r="8" fill="#3b82f6"/>
                        <circle cx="298" cy="208" r="8" fill="#10b981"/>
                        <circle cx="312" cy="208" r="8" fill="#f59e0b"/>
                        <text x="330" y="205" font-family="Sora,sans-serif"    font-size="9" fill="#1B3C53" font-weight="600">+1.2k</text>
                        <text x="330" y="218" font-family="Sora,sans-serif"    font-size="8" fill="#6b8393">Online now</text>
                        <circle cx="276" cy="222" r="3" fill="#10b981"/>
                        <text x="283" y="225" font-family="DM Sans,sans-serif" font-size="8" fill="#6b8393">Live sessions</text>
                    </g>
                    <circle cx="60"  cy="60"  r="5" fill="rgba(125,211,247,0.3)"/>
                    <circle cx="320" cy="55"  r="8" fill="rgba(125,211,247,0.2)"/>
                    <circle cx="30"  cy="200" r="4" fill="rgba(125,211,247,0.25)"/>
                    <circle cx="350" cy="160" r="6" fill="rgba(16,185,129,0.25)"/>
                    <rect x="50" y="215" width="44" height="8" rx="2" fill="#3b82f6"/>
                    <rect x="53" y="208" width="38" height="8" rx="2" fill="#f59e0b"/>
                    <rect x="56" y="201" width="32" height="8" rx="2" fill="#10b981"/>
                    <rect x="306" y="208" width="8"  height="22" rx="3"  fill="#8B6E4E"/>
                    <ellipse cx="310" cy="204" rx="14" ry="12" fill="#10b981"/>
                    <ellipse cx="302" cy="210" rx="9"  ry="7"  fill="#059669"/>
                    <ellipse cx="320" cy="210" rx="9"  ry="7"  fill="#059669"/>
                </svg>
            </div>
        </div>
    </section>

    <!-- ══════════════════════════ FEATURES ══════════════════════════ -->
    <section class="bg-[#E3E3E3] py-16 px-5 md:px-10">
        <div class="max-w-7xl mx-auto">
            <div class="text-center mb-11">
                <span class="inline-block bg-[#e3eef5] text-primary text-xs font-semibold px-4 py-[5px] rounded-full mb-3 tracking-wide">WHY TUTORCONNECT</span>
                <h2 class="font-sora text-2xl md:text-[28px] font-bold text-primary tracking-tight">Everything You Need to Learn Better</h2>
                <p class="text-[#6b8393] text-[15px] mt-2">Simple, smart, and trusted by thousands of students</p>
            </div>
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                <div class="bg-white border border-[#d0dce4] rounded-2xl p-7 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300 cursor-pointer">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center text-2xl mb-4">&#10003;</div>
                    <h3 class="font-sora text-[15px] font-semibold text-primary mb-2">Verified Tutors</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Every tutor is background-checked and credential-verified before joining our platform.</p>
                </div>
                <div class="bg-white border border-[#d0dce4] rounded-2xl p-7 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300 cursor-pointer">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center text-2xl mb-4">&#128203;</div>
                    <h3 class="font-sora text-[15px] font-semibold text-primary mb-2">Tutor Listing</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Browse a filterable list of tutors with subjects, ratings, mode, and availability at a glance.</p>
                </div>
                <div class="bg-white border border-[#d0dce4] rounded-2xl p-7 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300 cursor-pointer">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center text-2xl mb-4">&#128197;</div>
                    <h3 class="font-sora text-[15px] font-semibold text-primary mb-2">Easy Booking</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Schedule sessions instantly. Pick your slot, book in seconds, and get started right away.</p>
                </div>
                <div class="bg-white border border-[#d0dce4] rounded-2xl p-7 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300 cursor-pointer">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center text-2xl mb-4">&#127919;</div>
                    <h3 class="font-sora text-[15px] font-semibold text-primary mb-2">Flexible Learning</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Learn online or offline at your own pace. Switch modes anytime based on your comfort.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- ══════════════════════════ HOW IT WORKS ══════════════════════════ -->
    <section class="bg-white py-16 px-5 md:px-10">
        <div class="max-w-3xl mx-auto">
            <div class="text-center mb-11">
                <span class="inline-block bg-[#e3eef5] text-primary text-xs font-semibold px-4 py-[5px] rounded-full mb-3 tracking-wide">HOW IT WORKS</span>
                <h2 class="font-sora text-2xl md:text-[28px] font-bold text-primary tracking-tight">Start Learning in 3 Simple Steps</h2>
            </div>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-10 md:gap-0">
                <div class="text-center px-5 relative">
                    <div class="hidden md:block absolute top-7 right-[-20px] w-10 h-[2px] bg-gradient-to-r from-[#d0dce4] to-[#456882] rounded z-10"></div>
                    <div class="w-14 h-14 rounded-full bg-primary text-white font-sora text-xl font-bold flex items-center justify-center mx-auto mb-4">1</div>
                    <h3 class="font-sora text-[15px] font-semibold text-primary mb-2">Search a Tutor</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Browse verified tutors by subject, location, and availability that suits you.</p>
                </div>
                <div class="text-center px-5 relative">
                    <div class="hidden md:block absolute top-7 right-[-20px] w-10 h-[2px] bg-gradient-to-r from-[#d0dce4] to-[#456882] rounded z-10"></div>
                    <div class="w-14 h-14 rounded-full bg-primary text-white font-sora text-xl font-bold flex items-center justify-center mx-auto mb-4">2</div>
                    <h3 class="font-sora text-[15px] font-semibold text-primary mb-2">Book a Session</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Choose your preferred slot and book instantly with a single click.</p>
                </div>
                <div class="text-center px-5">
                    <div class="w-14 h-14 rounded-full bg-primary text-white font-sora text-xl font-bold flex items-center justify-center mx-auto mb-4">3</div>
                    <h3 class="font-sora text-[15px] font-semibold text-primary mb-2">Start Learning</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Join your session online or offline and learn from the best tutors.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- ══════════════════════════ CTA ══════════════════════════ -->
    <section class="cta-gradient py-20 px-5 md:px-10 text-center">
        <h2 class="font-sora text-2xl sm:text-3xl md:text-[32px] font-bold text-white mb-3 tracking-tight">Join TutorConnect Today</h2>
        <p class="text-white/70 text-[15px] mb-8">Thousands of students are already learning smarter. Be one of them.</p>
        <div class="flex gap-4 justify-center flex-wrap">
            <asp:Button ID="btnGetStarted" runat="server" Text="Get Started Free"
                CssClass="bg-white text-primary hover:bg-blue-50 hover:-translate-y-0.5 px-7 py-3 rounded-xl text-sm font-semibold border-0 transition-all"
                OnClick="btnGetStarted_Click" />
            <asp:Button ID="btnRegisterTutor" runat="server" Text="Register as Tutor"
                CssClass="bg-transparent border border-white/50 text-white hover:border-white hover:bg-white/10 px-7 py-3 rounded-xl text-sm font-medium transition-all"
                OnClick="btnRegisterTutor_Click" />
        </div>
    </section>

    <!-- ══════════════════════════ FOOTER ══════════════════════════ -->
    <footer class="bg-[#12293a] px-5 md:px-10 pt-12 pb-7">
        <div class="max-w-7xl mx-auto grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8 md:gap-12 mb-10">

            <div>
                <div class="flex items-center gap-2 font-sora font-bold text-lg text-white mb-3">
                    <div class="w-9 h-9 bg-skyblue rounded-xl flex items-center justify-center flex-shrink-0">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <polygon points="12,2 22,7 12,12 2,7" fill="#1B3C53"/>
                            <path d="M6 9.5V15.5C6 15.5 8.5 18 12 18C15.5 18 18 15.5 18 15.5V9.5L12 12.5L6 9.5Z" fill="#1B3C53"/>
                            <line x1="22" y1="7" x2="22" y2="13" stroke="#1B3C53" stroke-width="1.8" stroke-linecap="round"/>
                            <circle cx="22" cy="14" r="1.2" fill="#1B3C53"/>
                        </svg>
                    </div>
                    Tutor<span class="text-skyblue">Connect</span>
                </div>
                <p class="text-[13px] text-white/55 leading-relaxed mb-5">Connecting students with expert tutors across India for a smarter, flexible learning experience.</p>
                <div class="flex gap-2">
                    <a href="#" class="w-9 h-9 rounded-lg bg-white/10 flex items-center justify-center text-xs text-white/70 hover:bg-white/20 hover:text-white transition-all no-underline">in</a>
                    <a href="#" class="w-9 h-9 rounded-lg bg-white/10 flex items-center justify-center text-xs text-white/70 hover:bg-white/20 hover:text-white transition-all no-underline">ig</a>
                    <a href="#" class="w-9 h-9 rounded-lg bg-white/10 flex items-center justify-center text-xs text-white/70 hover:bg-white/20 hover:text-white transition-all no-underline">tw</a>
                </div>
            </div>

            <div>
                <h4 class="font-sora text-[13px] font-semibold text-white mb-4">Quick Links</h4>
                <ul class="list-none p-0 m-0 space-y-[9px]">
                    <li><a href="Default"   class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Home</a></li>
                    <li><a href="FindTutor" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Find Tutors</a></li>
                    <li><a href="#"         class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Become a Tutor</a></li>
                    <li><a href="About"     class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">About Us</a></li>
                </ul>
            </div>

            <div>
                <h4 class="font-sora text-[13px] font-semibold text-white mb-4">Support</h4>
                <ul class="list-none p-0 m-0 space-y-[9px]">
                    <li><a href="#" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Help Center</a></li>
                    <li><a href="#" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Privacy Policy</a></li>
                    <li><a href="#" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Terms of Service</a></li>
                </ul>
            </div>

            <div>
                <h4 class="font-sora text-[13px] font-semibold text-white mb-4">Contact</h4>
                <ul class="list-none p-0 m-0 space-y-[9px]">
                    <li><a href="Contact" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">hello@tutorconnect.in</a></li>
                    <li><a href="#"       class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">+91 98765 43210</a></li>
                    <li><a href="#"       class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Mumbai, India</a></li>
                </ul>
            </div>
        </div>

        <div class="border-t border-white/10 pt-5 max-w-7xl mx-auto flex flex-col sm:flex-row justify-between items-center gap-2 text-xs text-white/35">
            <span>&#169; 2026 TutorConnect. All rights reserved.</span>
            <span>Made with &#9829; in India</span>
        </div>
    </footer>

    <asp:Label ID="lblResult" runat="server" Visible="false" />

</form>

<script>
    function toggleMenu() {
        var h = document.getElementById('hamburger');
        var m = document.getElementById('mobileMenu');
        h.classList.toggle('mob-open');
        m.classList.toggle('hidden');
        m.classList.toggle('flex');
    }
</script>

</body>
</html>