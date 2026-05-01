<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="TutorConnect.Contact" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Contact Us - TutorConnect</title>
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
        @keyframes fadeIn { from{ opacity:0; transform:translateY(16px) } to{ opacity:1; transform:translateY(0) } }
        .animate-fadein   { animation: fadeIn 0.8s ease both; }
        .animate-fadein-d { animation: fadeIn 0.9s 0.2s ease both; opacity: 0; }

        /* Custom input focus styles */
        .tc-input:focus { outline: none; border-color: #456882; box-shadow: 0 0 0 3px rgba(69,104,130,0.12); }
        .tc-input { transition: border-color 0.2s, box-shadow 0.2s; }

        /* Validator styling */
        .field-validator { display: block; font-size: 12px; color: #e74c3c; margin-top: 4px; }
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
                <li><a href="FindTutors"  class="text-white/75 hover:text-white text-sm transition-colors no-underline">Find Tutors</a></li>
                <li><a href="About"      class="text-white/75 hover:text-white text-sm transition-colors no-underline">About</a></li>
                <li><a href="Contact"    class="text-white text-sm font-semibold transition-colors no-underline border-b-2 border-skyblue pb-0.5">Contact</a></li>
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
        <a href="Default"   class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">Home</a>
        <a href="FindTutors" class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">Find Tutors</a>
        <a href="About"     class="text-white/85 text-[15px] py-4 border-b border-white/10 no-underline hover:text-white transition-colors">About</a>
        <a href="Contact"   class="text-white    text-[15px] py-4 border-b border-white/10 no-underline font-semibold">Contact</a>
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
    <section class="hero-gradient px-5 md:px-10 py-14 md:py-16">
        <div class="max-w-7xl mx-auto text-center animate-fadein">
            <div class="inline-flex items-center gap-2 bg-white/10 border border-white/20 rounded-full px-4 py-[5px] text-xs text-white/90 mb-4">
                <span class="w-[7px] h-[7px] rounded-full bg-emerald-400 inline-block flex-shrink-0"></span>
                We typically reply within 24 hours
            </div>
            <h1 class="font-sora text-3xl sm:text-4xl md:text-[38px] font-bold text-white leading-tight tracking-tight mb-3">
                Get in Touch with Us
            </h1>
            <p class="text-white/70 text-[15px] max-w-xl mx-auto leading-relaxed">
                Have a question, feedback, or need help? We're here to assist students and tutors alike.
            </p>
        </div>
    </section>

    <!-- ══════════════════════════ CONTACT INFO CARDS ══════════════════════════ -->
    <section class="bg-[#E3E3E3] px-5 md:px-10 py-12">
        <div class="max-w-5xl mx-auto grid grid-cols-1 sm:grid-cols-3 gap-5 mb-12">

            <!-- Email -->
            <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0 text-xl">
                    &#9993;
                </div>
                <div>
                    <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">Email Us</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">hello@tutorconnect.in</p>
                    <p class="text-[12px] text-[#9baab4] mt-1">For general inquiries</p>
                </div>
            </div>

            <!-- Phone -->
            <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0 text-xl">
                    &#128222;
                </div>
                <div>
                    <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">Call Us</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">+91 98765 43210</p>
                    <p class="text-[12px] text-[#9baab4] mt-1">Mon – Sat, 9am – 6pm</p>
                </div>
            </div>

            <!-- Location -->
            <div class="bg-white border border-[#d0dce4] rounded-2xl p-6 flex items-start gap-4 hover:-translate-y-1 hover:shadow-xl hover:border-accent transition-all duration-300">
                <div class="w-12 h-12 bg-[#e3eef5] rounded-xl flex items-center justify-center flex-shrink-0 text-xl">
                    &#128205;
                </div>
                <div>
                    <h3 class="font-sora text-[14px] font-semibold text-primary mb-1">Visit Us</h3>
                    <p class="text-[13px] text-[#6b8393] leading-relaxed">Mumbai, Maharashtra</p>
                    <p class="text-[12px] text-[#9baab4] mt-1">India – 400001</p>
                </div>
            </div>
        </div>

        <!-- ══════ CONTACT FORM ══════ -->
        <div class="max-w-5xl mx-auto">
            <div class="bg-white border border-[#d0dce4] rounded-2xl shadow-sm overflow-hidden">
                <div class="grid grid-cols-1 lg:grid-cols-5">

                    <!-- Left Panel -->
                    <div class="lg:col-span-2 hero-gradient p-8 md:p-10 flex flex-col justify-between">
                        <div>
                            <span class="inline-block bg-white/10 border border-white/20 text-white text-xs font-semibold px-3 py-[4px] rounded-full mb-5 tracking-wide">CONTACT FORM</span>
                            <h2 class="font-sora text-xl md:text-2xl font-bold text-white mb-3 leading-snug">
                                Send Us a Message
                            </h2>
                            <p class="text-white/65 text-[13px] leading-relaxed mb-8">
                                Fill out the form and our team will get back to you as soon as possible. We'd love to hear from you.
                            </p>

                            <!-- Info list -->
                            <ul class="list-none p-0 m-0 space-y-4">
                                <li class="flex items-center gap-3 text-white/75 text-[13px]">
                                    <div class="w-8 h-8 rounded-lg bg-white/10 flex items-center justify-center flex-shrink-0 text-sm">&#9993;</div>
                                    hello@tutorconnect.in
                                </li>
                                <li class="flex items-center gap-3 text-white/75 text-[13px]">
                                    <div class="w-8 h-8 rounded-lg bg-white/10 flex items-center justify-center flex-shrink-0 text-sm">&#128222;</div>
                                    +91 98765 43210
                                </li>
                                <li class="flex items-center gap-3 text-white/75 text-[13px]">
                                    <div class="w-8 h-8 rounded-lg bg-white/10 flex items-center justify-center flex-shrink-0 text-sm">&#128205;</div>
                                    Mumbai, India – 400001
                                </li>
                            </ul>
                        </div>

                        <!-- Social -->
                        <div class="mt-10">
                            <p class="text-white/45 text-[12px] mb-3 font-semibold tracking-wide">FOLLOW US</p>
                            <div class="flex gap-2">
                                <a href="#" class="w-9 h-9 rounded-lg bg-white/10 flex items-center justify-center text-xs text-white/70 hover:bg-white/20 hover:text-white transition-all no-underline">in</a>
                                <a href="#" class="w-9 h-9 rounded-lg bg-white/10 flex items-center justify-center text-xs text-white/70 hover:bg-white/20 hover:text-white transition-all no-underline">ig</a>
                                <a href="#" class="w-9 h-9 rounded-lg bg-white/10 flex items-center justify-center text-xs text-white/70 hover:bg-white/20 hover:text-white transition-all no-underline">tw</a>
                            </div>
                        </div>
                    </div>

                    <!-- Right Form Panel -->
                    <div class="lg:col-span-3 p-8 md:p-10">

                        <!-- Success / Error Message -->
                        <asp:Panel ID="pnlSuccess" runat="server" Visible="false"
                            CssClass="mb-6 flex items-start gap-3 bg-emerald-50 border border-emerald-200 rounded-xl px-5 py-4">
                            <span class="text-emerald-500 text-lg mt-0.5">&#10003;</span>
                            <div>
                                <p class="font-sora text-sm font-semibold text-emerald-700 m-0">Message Sent Successfully!</p>
                                <p class="text-[13px] text-emerald-600 mt-1 mb-0">Thank you for reaching out. We'll get back to you within 24 hours.</p>
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="pnlError" runat="server" Visible="false"
                            CssClass="mb-6 flex items-start gap-3 bg-red-50 border border-red-200 rounded-xl px-5 py-4">
                            <span class="text-red-500 text-lg mt-0.5">&#10007;</span>
                            <div>
                                <p class="font-sora text-sm font-semibold text-red-700 m-0">Something went wrong.</p>
                                <asp:Label ID="lblErrorMsg" runat="server" CssClass="text-[13px] text-red-600 mt-1 block" />
                            </div>
                        </asp:Panel>

                        <!-- Row 1: Name + Email -->
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-5 mb-5">
                            <div>
                                <label class="block font-sora text-[13px] font-semibold text-primary mb-[6px]">
                                    Full Name <span class="text-red-400">*</span>
                                </label>
                                <asp:TextBox ID="txtName" runat="server"
                                    placeholder="e.g. Riya Sharma"
                                    CssClass="tc-input w-full border border-[#d0dce4] rounded-xl px-4 py-3 text-[14px] text-[#1a2a35] bg-[#f8fafc] placeholder-[#b0bec8]" />
                                <asp:RequiredFieldValidator ID="rfvName" runat="server"
                                    ControlToValidate="txtName"
                                    ErrorMessage="Full name is required."
                                    CssClass="field-validator" Display="Dynamic" />
                            </div>
                            <div>
                                <label class="block font-sora text-[13px] font-semibold text-primary mb-[6px]">
                                    Email Address <span class="text-red-400">*</span>
                                </label>
                                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"
                                    placeholder="e.g. riya@email.com"
                                    CssClass="tc-input w-full border border-[#d0dce4] rounded-xl px-4 py-3 text-[14px] text-[#1a2a35] bg-[#f8fafc] placeholder-[#b0bec8]" />
                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                    ControlToValidate="txtEmail"
                                    ErrorMessage="Email address is required."
                                    CssClass="field-validator" Display="Dynamic" />
                                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                    ControlToValidate="txtEmail"
                                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                    ErrorMessage="Please enter a valid email."
                                    CssClass="field-validator" Display="Dynamic" />
                            </div>
                        </div>

                        <!-- Row 2: Phone + Role -->
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-5 mb-5">
                            <div>
                                <label class="block font-sora text-[13px] font-semibold text-primary mb-[6px]">
                                    Phone Number
                                </label>
                                <asp:TextBox ID="txtPhone" runat="server"
                                    placeholder="e.g. 9876543210"
                                    CssClass="tc-input w-full border border-[#d0dce4] rounded-xl px-4 py-3 text-[14px] text-[#1a2a35] bg-[#f8fafc] placeholder-[#b0bec8]" />
                                <asp:RegularExpressionValidator ID="revPhone" runat="server"
                                    ControlToValidate="txtPhone"
                                    ValidationExpression="^[6-9][0-9]{9}$"
                                    ErrorMessage="Enter a valid 10-digit mobile number."
                                    CssClass="field-validator" Display="Dynamic" />
                            </div>
                            <div>
                                <label class="block font-sora text-[13px] font-semibold text-primary mb-[6px]">
                                    I am a <span class="text-red-400">*</span>
                                </label>
                                <asp:DropDownList ID="ddlRole" runat="server"
                                    CssClass="tc-input w-full border border-[#d0dce4] rounded-xl px-4 py-3 text-[14px] text-[#1a2a35] bg-[#f8fafc] appearance-none">
                                    <asp:ListItem Value=""       Text="— Select role —" />
                                    <asp:ListItem Value="Student" Text="Student" />
                                    <asp:ListItem Value="Tutor"   Text="Tutor" />
                                    <asp:ListItem Value="Parent"  Text="Parent" />
                                    <asp:ListItem Value="Other"   Text="Other" />
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvRole" runat="server"
                                    ControlToValidate="ddlRole"
                                    InitialValue=""
                                    ErrorMessage="Please select your role."
                                    CssClass="field-validator" Display="Dynamic" />
                            </div>
                        </div>

                        <!-- Row 3: Subject -->
                        <div class="mb-5">
                            <label class="block font-sora text-[13px] font-semibold text-primary mb-[6px]">
                                Subject <span class="text-red-400">*</span>
                            </label>
                            <asp:TextBox ID="txtSubject" runat="server"
                                placeholder="e.g. Question about booking a session"
                                CssClass="tc-input w-full border border-[#d0dce4] rounded-xl px-4 py-3 text-[14px] text-[#1a2a35] bg-[#f8fafc] placeholder-[#b0bec8]" />
                            <asp:RequiredFieldValidator ID="rfvSubject" runat="server"
                                ControlToValidate="txtSubject"
                                ErrorMessage="Subject is required."
                                CssClass="field-validator" Display="Dynamic" />
                        </div>

                        <!-- Row 4: Message -->
                        <div class="mb-7">
                            <label class="block font-sora text-[13px] font-semibold text-primary mb-[6px]">
                                Message <span class="text-red-400">*</span>
                            </label>
                            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5"
                                placeholder="Write your message here..."
                                CssClass="tc-input w-full border border-[#d0dce4] rounded-xl px-4 py-3 text-[14px] text-[#1a2a35] bg-[#f8fafc] placeholder-[#b0bec8] resize-none" />
                            <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                                ControlToValidate="txtMessage"
                                ErrorMessage="Message cannot be empty."
                                CssClass="field-validator" Display="Dynamic" />
                        </div>

                        <!-- Submit Button -->
                        <asp:Button ID="btnSubmit" runat="server" Text="Send Message &#8594;"
                            CssClass="w-full bg-primary hover:bg-secondary text-white font-sora font-semibold text-sm px-7 py-3 rounded-xl border-0 transition-all hover:-translate-y-0.5 hover:shadow-lg cursor-pointer"
                            OnClick="btnSubmit_Click" />

                        <p class="text-[12px] text-[#9baab4] text-center mt-4 mb-0">
                            We respect your privacy. Your details will never be shared.
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- ══════════════════════════ FAQ ══════════════════════════ -->
    <section class="bg-white py-16 px-5 md:px-10">
        <div class="max-w-3xl mx-auto">
            <div class="text-center mb-10">
                <span class="inline-block bg-[#e3eef5] text-primary text-xs font-semibold px-4 py-[5px] rounded-full mb-3 tracking-wide">FAQ</span>
                <h2 class="font-sora text-2xl md:text-[28px] font-bold text-primary tracking-tight">Frequently Asked Questions</h2>
                <p class="text-[#6b8393] text-[15px] mt-2">Quick answers before you reach out</p>
            </div>
            <div class="space-y-3" id="faqAccordion">

                <div class="border border-[#d0dce4] rounded-2xl overflow-hidden">
                    <button type="button" onclick="toggleFaq(this)"
                        class="w-full flex items-center justify-between px-6 py-4 text-left bg-white hover:bg-[#f8fafc] transition-colors">
                        <span class="font-sora text-[14px] font-semibold text-primary">How do I find a tutor on TutorConnect?</span>
                        <span class="faq-icon text-accent text-lg font-bold transition-transform duration-200">&#43;</span>
                    </button>
                    <div class="faq-body hidden px-6 pb-5">
                        <p class="text-[13px] text-[#6b8393] leading-relaxed m-0">Head to the "Find Tutors" page, use the filters to narrow by subject, location, and mode, then click on any tutor profile to view details and book a session.</p>
                    </div>
                </div>

                <div class="border border-[#d0dce4] rounded-2xl overflow-hidden">
                    <button type="button" onclick="toggleFaq(this)"
                        class="w-full flex items-center justify-between px-6 py-4 text-left bg-white hover:bg-[#f8fafc] transition-colors">
                        <span class="font-sora text-[14px] font-semibold text-primary">Are all tutors verified?</span>
                        <span class="faq-icon text-accent text-lg font-bold transition-transform duration-200">&#43;</span>
                    </button>
                    <div class="faq-body hidden px-6 pb-5">
                        <p class="text-[13px] text-[#6b8393] leading-relaxed m-0">Yes! Every tutor on TutorConnect goes through a background check and credential verification before their profile is made visible to students.</p>
                    </div>
                </div>

                <div class="border border-[#d0dce4] rounded-2xl overflow-hidden">
                    <button type="button" onclick="toggleFaq(this)"
                        class="w-full flex items-center justify-between px-6 py-4 text-left bg-white hover:bg-[#f8fafc] transition-colors">
                        <span class="font-sora text-[14px] font-semibold text-primary">Can I register as a tutor?</span>
                        <span class="faq-icon text-accent text-lg font-bold transition-transform duration-200">&#43;</span>
                    </button>
                    <div class="faq-body hidden px-6 pb-5">
                        <p class="text-[13px] text-[#6b8393] leading-relaxed m-0">Absolutely. Click "Become a Tutor" or "Tutor Login" from the homepage, complete your profile, and our team will review and approve it within 2 business days.</p>
                    </div>
                </div>

                <div class="border border-[#d0dce4] rounded-2xl overflow-hidden">
                    <button type="button" onclick="toggleFaq(this)"
                        class="w-full flex items-center justify-between px-6 py-4 text-left bg-white hover:bg-[#f8fafc] transition-colors">
                        <span class="font-sora text-[14px] font-semibold text-primary">How long does it take to get a reply?</span>
                        <span class="faq-icon text-accent text-lg font-bold transition-transform duration-200">&#43;</span>
                    </button>
                    <div class="faq-body hidden px-6 pb-5">
                        <p class="text-[13px] text-[#6b8393] leading-relaxed m-0">We typically respond within 24 hours on business days. For urgent issues, call us directly at +91 98765 43210 between 9am and 6pm.</p>
                    </div>
                </div>

            </div>
        </div>
    </section>

    <!-- ══════════════════════════ CTA ══════════════════════════ -->
    <section class="cta-gradient py-20 px-5 md:px-10 text-center">
        <h2 class="font-sora text-2xl sm:text-3xl md:text-[32px] font-bold text-white mb-3 tracking-tight">Still Have Questions?</h2>
        <p class="text-white/70 text-[15px] mb-8">Our support team is just a message away. We're happy to help.</p>
        <div class="flex gap-4 justify-center flex-wrap">
            <asp:Button ID="btnFindTutors" runat="server" Text="Browse Tutors"
                CssClass="bg-white text-primary hover:bg-blue-50 hover:-translate-y-0.5 px-7 py-3 rounded-xl text-sm font-semibold border-0 transition-all"
                OnClick="btnFindTutors_Click" />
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
                    <li><a href="Default"   class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Home</a></li>
                    <li><a href="FindTutors" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Find Tutors</a></li>
                    <li><a href="Contact"         class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Become a Tutor</a></li>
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
                    <li><a href="#" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">hello@tutorconnect.in</a></li>
                    <li><a href="#" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">+91 98765 43210</a></li>
                    <li><a href="#" class="text-[13px] text-white/55 hover:text-white transition-colors no-underline">Mumbai, India</a></li>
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

    function toggleFaq(btn) {
        var body = btn.nextElementSibling;
        var icon = btn.querySelector('.faq-icon');
        var isOpen = !body.classList.contains('hidden');

        // Close all
        document.querySelectorAll('.faq-body').forEach(function(b) { b.classList.add('hidden'); });
        document.querySelectorAll('.faq-icon').forEach(function(i) {
            i.innerHTML = '&#43;';
            i.style.transform = 'rotate(0deg)';
        });

        if (!isOpen) {
            body.classList.remove('hidden');
            icon.innerHTML = '&#8722;';
            icon.style.transform = 'rotate(180deg)';
        }
    }
</script>

</body>
</html>