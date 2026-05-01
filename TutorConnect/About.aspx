<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="TutorConnect.About" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>About Us - TutorConnect</title>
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
        @keyframes fadeIn { from { opacity:0; transform:translateY(16px) } to { opacity:1; transform:translateY(0) } }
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
                <li><a href="Default"    class="text-white/75 hover:text-white text-sm transition-colors no-underline">Home</a></li>
                <li><a href="FindTutors" class="text-white/75 hover:text-white text-sm transition-colors no-underline">Find Tutors</a></li>
                <li><a href="About"      class="text-white text-sm font-semibold transition-colors no-underline border-b-2 border-skyblue pb-0.5">About</a></li>
                <li><a href="Contact"    class="text-white/75 hover:text-white text-sm transition-colors no-underline">Contact</a></li>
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
        <a href="Default"    class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">Home</a>
        <a href="FindTutors" class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">Find Tutors</a>
        <a href="About"      class="text-white    text-[15px] py-4 border-b border-white/10 no-underline font-semibold">About</a>
        <a href="Contact"    class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">Contact</a>
        <div class="flex gap-3 mt-5 flex-wrap">
            <asp:Button ID="btnStudentLoginMob" runat="server" Text="Student Login"
                CssClass="flex-1 border border-white/40 text-white px-4 py-3 rounded-lg text-sm font-medium bg-transparent"
                OnClick="btnStudentLogin_Click" />
            <asp:Button ID="btnTutorLoginMob" runat="server" Text="Tutor Login"
                CssClass="flex-1 bg-white text-primary px-4 py-3 rounded-lg text-sm font-semibold border-0"
                OnClick="btnTutorLogin_Click" />
        </div>
    </div>

    <!-- ══════════════════════════ PAGE HERO ══════════════════════════ -->
    <section class="hero-gradient px-5 md:px-10 py-14 md:py-20">
        <div class="max-w-7xl mx-auto text-center animate-fadein">
            <div class="inline-flex items-center gap-2 bg-white/10 border border-white/20 rounded-full px-4 py-[5px] text-xs text-white/90 mb-4">
                <svg class="w-3.5 h-3.5 flex-shrink-0" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <polygon points="12,2 22,7 12,12 2,7"/><path d="M6 9.5V15.5C6 15.5 8.5 18 12 18C15.5 18 18 15.5 18 15.5V9.5L12 12.5L6 9.5Z"/>
                </svg>
                About TutorConnect
            </div>
            <h1 class="font-sora text-3xl sm:text-4xl md:text-[42px] font-bold text-white leading-tight tracking-tight mb-4">
                Learning That Connects.<br/>Results That Matter.
            </h1>
            <p class="text-white/70 text-[15px] max-w-2xl mx-auto leading-relaxed animate-fadein-d">
                TutorConnect is a trusted online tutoring marketplace bringing qualified tutors and eager learners together — making quality education simple, accessible, and effective for everyone.
            </p>
        </div>
    </section>

    <!-- ══════════════════════════ STATS STRIP ══════════════════════════ -->
    <section class="bg-[#E3E3E3] px-5 md:px-10 py-10">
        <div class="max-w-5xl mx-auto grid grid-cols-2 sm:grid-cols-4 gap-5">
            <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 text-center hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                <p class="font-sora text-2xl font-bold text-primary mb-1">10,000+</p>
                <p class="text-[13px] text-[#6b8393]">Active Students</p>
            </div>
            <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 text-center hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                <p class="font-sora text-2xl font-bold text-primary mb-1">1,500+</p>
                <p class="text-[13px] text-[#6b8393]">Verified Tutors</p>
            </div>
            <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 text-center hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                <p class="font-sora text-2xl font-bold text-primary mb-1">500+</p>
                <p class="text-[13px] text-[#6b8393]">Subjects Covered</p>
            </div>
            <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 text-center hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                <p class="font-sora text-2xl font-bold text-primary mb-1">4.9★</p>
                <p class="text-[13px] text-[#6b8393]">Average Rating</p>
            </div>
        </div>
    </section>

    <!-- ══════════════════════════ WHAT IS TUTORCONNECT ══════════════════════════ -->
    <section class="bg-white px-5 md:px-10 py-14">
        <div class="max-w-5xl mx-auto">
            <div class="flex items-center gap-2 mb-3">
                <span class="inline-block bg-[#e3eef5] text-primary text-xs font-semibold px-4 py-[5px] rounded-full tracking-wide">OUR PLATFORM</span>
            </div>
            <h2 class="font-sora text-2xl md:text-[30px] font-bold text-primary tracking-tight mb-4">What is TutorConnect?</h2>
            <p class="text-[15px] text-[#6b8393] leading-relaxed mb-3 max-w-3xl">
                TutorConnect is an online platform where students, parents, and professionals can find and book expert tutors across hundreds of subjects — all in one place. From live one-on-one sessions to skill-based learning tracks, our platform is built to match the right tutor with the right learner at the right time.
            </p>
            <p class="text-[15px] text-[#6b8393] leading-relaxed mb-10 max-w-3xl">
                Our goal is simple: remove every barrier between a learner and the help they need. We verify every tutor, provide transparent reviews, and offer flexible scheduling so learning fits into real life.
            </p>
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-5">
                <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"/>
                        </svg>
                    </div>
                    <div>
                        <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">Verified Tutors</h3>
                        <p class="text-[13px] text-[#6b8393] leading-relaxed">Every tutor is screened, reviewed, and rated by real learners before joining our platform.</p>
                    </div>
                </div>
                <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                    </div>
                    <div>
                        <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">Flexible Scheduling</h3>
                        <p class="text-[13px] text-[#6b8393] leading-relaxed">Book sessions that fit your timetable — mornings, evenings, or weekends, across any time zone.</p>
                    </div>
                </div>
                <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M3.055 11H5a2 2 0 012 2v1a2 2 0 002 2 2 2 0 012 2v2.945M8 3.935V5.5A2.5 2.5 0 0010.5 8h.5a2 2 0 012 2 2 2 0 104 0 2 2 0 012-2h1.064M15 20.488V18a2 2 0 012-2h3.064"/>
                        </svg>
                    </div>
                    <div>
                        <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">500+ Subjects</h3>
                        <p class="text-[13px] text-[#6b8393] leading-relaxed">Math, science, languages, coding, test prep, business skills — we cover it all.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ══════════════════════════ WHO IS IT FOR ══════════════════════════ -->
    <section class="bg-[#E3E3E3] px-5 md:px-10 py-14">
        <div class="max-w-5xl mx-auto">
            <div class="flex items-center gap-2 mb-3">
                <span class="inline-block bg-white text-primary text-xs font-semibold px-4 py-[5px] rounded-full tracking-wide border border-[#d0dce4]">WHO IT'S FOR</span>
            </div>
            <h2 class="font-sora text-2xl md:text-[30px] font-bold text-primary tracking-tight mb-10">TutorConnect is Built for Everyone</h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-5">

                <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"/>
                        </svg>
                    </div>
                    <div>
                        <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">K–12 Students</h3>
                        <p class="text-[13px] text-[#6b8393] leading-relaxed">Build a strong academic foundation with tutors who specialize in school subjects. Get help with homework, exam prep, and understanding concepts step by step.</p>
                    </div>
                </div>

                <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24">
                            <path d="M12 14l9-5-9-5-9 5 9 5z"/><path d="M12 14l6.16-3.422a12.083 12.083 0 01.665 6.479A11.952 11.952 0 0112 20.055a11.952 11.952 0 00-6.824-2.998 12.078 12.078 0 01.665-6.479L12 14z" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                    </div>
                    <div>
                        <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">College Students</h3>
                        <p class="text-[13px] text-[#6b8393] leading-relaxed">Tackle university-level coursework with confidence. Find specialized tutors for advanced mathematics, sciences, engineering, humanities, and more.</p>
                    </div>
                </div>

                <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                        </svg>
                    </div>
                    <div>
                        <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">Working Professionals</h3>
                        <p class="text-[13px] text-[#6b8393] leading-relaxed">Upgrade your skills or learn something new — from coding and data analysis to business writing and foreign languages — without disrupting your work schedule.</p>
                    </div>
                </div>

                <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                    <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0">
                        <svg class="w-5 h-5" fill="none" stroke="#1B3C53" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/>
                        </svg>
                    </div>
                    <div>
                        <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">Parents</h3>
                        <p class="text-[13px] text-[#6b8393] leading-relaxed">Give your child the extra academic support they deserve. Browse verified tutors, track progress, and stay involved in your child's learning journey with ease.</p>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- ══════════════════════════ HOW IT WORKS ══════════════════════════ -->
    <section class="bg-white px-5 md:px-10 py-14">
        <div class="max-w-5xl mx-auto">
            <div class="text-center mb-10">
                <span class="inline-block bg-[#e3eef5] text-primary text-xs font-semibold px-4 py-[5px] rounded-full mb-3 tracking-wide">HOW IT WORKS</span>
                <h2 class="font-sora text-2xl md:text-[30px] font-bold text-primary tracking-tight">Simple Steps to Start Learning</h2>
                <p class="text-[#6b8393] text-[15px] mt-2">Get matched with the perfect tutor in minutes</p>
            </div>

            <div class="bg-white border border-[#d0dce4] rounded-2xl shadow-sm overflow-hidden">
                <div class="grid grid-cols-1 lg:grid-cols-5">

                    <!-- Left dark panel -->
                    <div class="lg:col-span-2 hero-gradient p-8 md:p-10 flex flex-col justify-center">
                        <span class="inline-block bg-white/10 border border-white/20 text-white text-xs font-semibold px-3 py-[4px] rounded-full mb-5 tracking-wide">QUICK OVERVIEW</span>
                        <h3 class="font-sora text-xl md:text-2xl font-bold text-white mb-3 leading-snug">Start Learning in Under 5 Minutes</h3>
                        <p class="text-white/65 text-[13px] leading-relaxed mb-8">
                            No lengthy onboarding. Just sign up, find your match, and start your first session — it's that simple.
                        </p>
                        <ul class="list-none p-0 m-0 space-y-4">
                            <li class="flex items-center gap-3 text-white/75 text-[13px]">
                                <div class="w-8 h-8 rounded-lg bg-white/10 flex items-center justify-center flex-shrink-0 font-sora font-bold text-white text-sm">1</div>
                                Create a free account
                            </li>
                            <li class="flex items-center gap-3 text-white/75 text-[13px]">
                                <div class="w-8 h-8 rounded-lg bg-white/10 flex items-center justify-center flex-shrink-0 font-sora font-bold text-white text-sm">2</div>
                                Browse & match with a tutor
                            </li>
                            <li class="flex items-center gap-3 text-white/75 text-[13px]">
                                <div class="w-8 h-8 rounded-lg bg-white/10 flex items-center justify-center flex-shrink-0 font-sora font-bold text-white text-sm">3</div>
                                Book your first session
                            </li>
                            <li class="flex items-center gap-3 text-white/75 text-[13px]">
                                <div class="w-8 h-8 rounded-lg bg-white/10 flex items-center justify-center flex-shrink-0 font-sora font-bold text-white text-sm">4</div>
                                Learn, grow & achieve
                            </li>
                        </ul>
                    </div>

                    <!-- Right steps panel -->
                    <div class="lg:col-span-3 p-8 md:p-10">
                        <div class="space-y-7">

                            <div class="flex gap-5 items-start">
                                <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center flex-shrink-0 font-sora font-bold text-white text-sm">1</div>
                                <div class="pt-1">
                                    <h4 class="font-sora text-[14px] font-semibold text-primary mb-1">Create Your Free Account</h4>
                                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Sign up in minutes as a student or tutor. Tell us what subjects you need help with or what skills you can teach.</p>
                                </div>
                            </div>
                            <div class="border-t border-[#f0f4f8]"></div>

                            <div class="flex gap-5 items-start">
                                <div class="w-10 h-10 rounded-full bg-secondary flex items-center justify-center flex-shrink-0 font-sora font-bold text-white text-sm">2</div>
                                <div class="pt-1">
                                    <h4 class="font-sora text-[14px] font-semibold text-primary mb-1">Find the Right Match</h4>
                                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Browse tutor profiles by subject, rating, availability, and price. Read verified reviews from real learners to make the best choice.</p>
                                </div>
                            </div>
                            <div class="border-t border-[#f0f4f8]"></div>

                            <div class="flex gap-5 items-start">
                                <div class="w-10 h-10 rounded-full bg-accent flex items-center justify-center flex-shrink-0 font-sora font-bold text-white text-sm">3</div>
                                <div class="pt-1">
                                    <h4 class="font-sora text-[14px] font-semibold text-primary mb-1">Book a Session</h4>
                                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Schedule a one-on-one session at a time that works for you. All sessions are conducted live via our built-in video and whiteboard tools.</p>
                                </div>
                            </div>
                            <div class="border-t border-[#f0f4f8]"></div>

                            <div class="flex gap-5 items-start">
                                <div class="w-10 h-10 rounded-full bg-primary flex items-center justify-center flex-shrink-0 font-sora font-bold text-white text-sm">4</div>
                                <div class="pt-1">
                                    <h4 class="font-sora text-[14px] font-semibold text-primary mb-1">Learn, Grow, Achieve</h4>
                                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Track your progress, revisit session notes, and continue learning with your tutor as you reach your goals.</p>
                                </div>
                            </div>

                        </div>
                    </div>

                </div>
            </div>
        </div>
    </section>

    <!-- ══════════════════════════ BENEFITS ══════════════════════════ -->
    <section class="bg-[#E3E3E3] px-5 md:px-10 py-14">
        <div class="max-w-5xl mx-auto">
            <div class="text-center mb-10">
                <span class="inline-block bg-white text-primary text-xs font-semibold px-4 py-[5px] rounded-full mb-3 tracking-wide border border-[#d0dce4]">BENEFITS</span>
                <h2 class="font-sora text-2xl md:text-[30px] font-bold text-primary tracking-tight">Built for Both Sides</h2>
                <p class="text-[#6b8393] text-[15px] mt-2">Whether you're here to learn or here to teach, TutorConnect gives you the tools to succeed.</p>
            </div>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-5">

                <!-- Students -->
                <div class="bg-white border border-[#d0dce4] rounded-2xl shadow-sm overflow-hidden">
                    <div class="hero-gradient p-6">
                        <div class="flex items-center gap-3">
                            <div class="w-10 h-10 bg-white/15 rounded-xl flex items-center justify-center flex-shrink-0">
                                <svg class="w-5 h-5" fill="none" stroke="white" stroke-width="2" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                                </svg>
                            </div>
                            <h3 class="font-sora text-[15px] font-semibold text-white">For Students</h3>
                        </div>
                    </div>
                    <div class="p-6 space-y-3">
                        <% string[] studentBenefits = {
                            "Access verified tutors across hundreds of subjects",
                            "Personalized, one-on-one learning tailored to your pace",
                            "Flexible booking — any time, any device",
                            "Session recordings and notes to review anytime",
                            "Transparent pricing — no hidden fees"
                        }; %>
                        <% foreach (var b in studentBenefits) { %>
                        <div class="flex items-start gap-3">
                            <div class="w-5 h-5 bg-[#e3eef5] rounded-full flex items-center justify-center flex-shrink-0 mt-0.5">
                                <svg class="w-3 h-3" fill="none" stroke="#1B3C53" stroke-width="2.5" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7"/>
                                </svg>
                            </div>
                            <p class="text-[13px] text-[#6b8393] leading-relaxed"><%=b%></p>
                        </div>
                        <% } %>
                    </div>
                </div>

                <!-- Tutors -->
                <div class="bg-white border border-[#d0dce4] rounded-2xl shadow-sm overflow-hidden">
                    <div class="hero-gradient p-6">
                        <div class="flex items-center gap-3">
                            <div class="w-10 h-10 bg-white/15 rounded-xl flex items-center justify-center flex-shrink-0">
                                <svg class="w-5 h-5" fill="none" stroke="white" stroke-width="2" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M9.663 17h4.673M12 3v1m6.364 1.636l-.707.707M21 12h-1M4 12H3m3.343-5.657l-.707-.707m2.828 9.9a5 5 0 117.072 0l-.548.547A3.374 3.374 0 0014 18.469V19a2 2 0 11-4 0v-.531c0-.895-.356-1.754-.988-2.386l-.548-.547z"/>
                                </svg>
                            </div>
                            <h3 class="font-sora text-[15px] font-semibold text-white">For Tutors</h3>
                        </div>
                    </div>
                    <div class="p-6 space-y-3">
                        <% string[] tutorBenefits = {
                            "Reach students locally and globally",
                            "Set your own schedule, rates, and availability",
                            "Build a professional profile and grow your reputation",
                            "Get paid securely and on time, every session",
                            "Access tools to track student progress and performance"
                        }; %>
                        <% foreach (var b in tutorBenefits) { %>
                        <div class="flex items-start gap-3">
                            <div class="w-5 h-5 bg-[#e3eef5] rounded-full flex items-center justify-center flex-shrink-0 mt-0.5">
                                <svg class="w-3 h-3" fill="none" stroke="#1B3C53" stroke-width="2.5" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7"/>
                                </svg>
                            </div>
                            <p class="text-[13px] text-[#6b8393] leading-relaxed"><%=b%></p>
                        </div>
                        <% } %>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- ══════════════════════════ TUTOR SKILLS ══════════════════════════ -->
    <section class="bg-white px-5 md:px-10 py-14">
        <div class="max-w-5xl mx-auto">
            <div class="text-center mb-10">
                <span class="inline-block bg-[#e3eef5] text-primary text-xs font-semibold px-4 py-[5px] rounded-full mb-3 tracking-wide">SKILLS & EXPERTISE</span>
                <h2 class="font-sora text-2xl md:text-[30px] font-bold text-primary tracking-tight">What Our Tutors Bring</h2>
                <p class="text-[#6b8393] text-[15px] mt-2 max-w-xl mx-auto">Our tutors don't just know their subjects — they know how to teach them.</p>
            </div>
            <div class="grid grid-cols-2 sm:grid-cols-4 gap-4">
                <asp:Repeater ID="rptSkills" runat="server">
                    <ItemTemplate>
                        <div class="bg-white border border-[#d0dce4] rounded-2xl p-5 text-center hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                            <div class="w-12 h-12 rounded-xl mx-auto mb-3 flex items-center justify-center" style='background:<%# Eval("Color") %>'>
                                <asp:Literal ID="litIcon" runat="server" Text='<%# Eval("Icon") %>'></asp:Literal>
                            </div>
                            <p class="font-sora text-[13px] font-semibold text-primary"><%# Eval("Title") %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <!-- ══════════════════════════ CTA ══════════════════════════ -->
    <section class="cta-gradient py-20 px-5 md:px-10 text-center">
        <h2 class="font-sora text-2xl sm:text-3xl md:text-[32px] font-bold text-white mb-3 tracking-tight">Ready to Get Started?</h2>
        <p class="text-white/70 text-[15px] mb-8">Join thousands of learners and tutors already using TutorConnect to reach their goals.</p>
        <div class="flex gap-4 justify-center flex-wrap">
            <asp:Button ID="btnFindTutor" runat="server" Text="Find a Tutor"
                CssClass="bg-white text-primary hover:bg-blue-50 hover:-translate-y-0.5 px-7 py-3 rounded-xl text-sm font-semibold border-0 transition-all"
                OnClick="btnFindTutor_Click" />
            <asp:Button ID="btnBecomeTutor" runat="server" Text="Become a Tutor"
                CssClass="bg-transparent border border-white/50 text-white hover:border-white hover:bg-white/10 px-7 py-3 rounded-xl text-sm font-medium transition-all"
                OnClick="btnBecomeTutor_Click" />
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
                    <li><a href="Default"    class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Home</a></li>
                    <li><a href="FindTutors" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Find Tutors</a></li>
                    <li><a href="#"          class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Become a Tutor</a></li>
                    <li><a href="About"      class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">About Us</a></li>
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