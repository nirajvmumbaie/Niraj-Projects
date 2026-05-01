<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentBooking.aspx.cs" Inherits="TutorConnect.StudentBookings" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Booking Requests – TutorConnect</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet" />
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#1B3C53',
                        secondary: '#234C6A',
                        accent: '#456882',
                        light: '#E3E3E3',
                    },
                    fontFamily: { poppins: ['Poppins', 'sans-serif'] }
                }
            }
        }
    </script>
    <style>
        * { font-family: 'Poppins', sans-serif; }

        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-track { background: #f1f1f1; }
        ::-webkit-scrollbar-thumb { background: #456882; border-radius: 4px; }

        .badge-pending   { background: #FEF3C7; color: #92400E; }
        .badge-accepted  { background: #D1FAE5; color: #065F46; }
        .badge-completed { background: #DBEAFE; color: #1E40AF; }
        .badge-rejected  { background: #FEE2E2; color: #991B1B; }
        .badge-cancelled { background: #F3F4F6; color: #6B7280; }

        .status-bar-pending   { height: 6px; background: #F59E0B; }
        .status-bar-accepted  { height: 6px; background: #10B981; }
        .status-bar-completed { height: 6px; background: #3B82F6; }
        .status-bar-rejected  { height: 6px; background: #EF4444; }
        .status-bar-cancelled { height: 6px; background: #9CA3AF; }

        #modalBackdrop {
            backdrop-filter: blur(4px);
            -webkit-backdrop-filter: blur(4px);
        }

        .booking-card { transition: transform .2s, box-shadow .2s; }
        .booking-card:hover { transform: translateY(-2px); box-shadow: 0 8px 24px rgba(27,60,83,.12); }

        .tc-input:focus {
            outline: none;
            border-color: #234C6A;
            box-shadow: 0 0 0 3px rgba(35,76,106,.15);
        }
    </style>
</head>
<body class="bg-gray-50 min-h-screen">
<form id="form1" runat="server">

<%-- NAV BAR --%>
<nav class="bg-primary shadow-lg sticky top-0 z-40">
    <div class="max-w-5xl mx-auto px-4 py-3 flex items-center justify-between">
        <div class="flex items-center gap-3">
            <button type="button" onclick="history.back()"
                    class="text-white/70 hover:text-white transition-colors p-1 rounded-lg">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                          d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
                </svg>
            </button>
            <span class="text-white font-semibold text-lg tracking-wide">TutorConnect</span>
        </div>
        <div class="flex items-center gap-3">
            <button type="button" class="relative text-white/80 hover:text-white transition-colors p-2">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                          d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11
                             a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341
                             C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436
                             L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9"/>
                </svg>
            </button>
            <div class="w-9 h-9 rounded-full bg-accent flex items-center justify-center
                        text-white font-semibold text-sm ring-2 ring-white/30">
                <asp:Literal ID="ltlAvatarInitial" runat="server">S</asp:Literal>
            </div>
        </div>
    </div>
</nav>

<%-- PAGE BODY --%>
<main class="max-w-5xl mx-auto px-4 py-6 pb-24">

    <%-- Header --%>
    <div class="flex items-center justify-between mb-6">
        <div>
            <h1 class="text-2xl font-bold text-primary">My Booking Requests</h1>
            <p class="text-sm text-gray-500 mt-0.5">
                <asp:Literal ID="ltlBookingCount" runat="server">0</asp:Literal> total sessions
            </p>
        </div>
        <asp:Button ID="btnOpenModal" runat="server" Text="+ New Request"
            OnClientClick="openModal(); return false;"
            CssClass="bg-secondary text-white text-sm font-medium
                      px-4 py-2.5 rounded-xl shadow-md transition-all duration-200 cursor-pointer" />
    </div>

    <%-- Flash Message --%>
    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="mb-4">
        <asp:Literal ID="ltlMessage" runat="server"></asp:Literal>
    </asp:Panel>

    <%-- Filter Tabs --%>
    <div class="flex gap-2 mb-5 overflow-x-auto pb-1">
        <asp:LinkButton ID="btnTabAll"       runat="server" CommandArgument="All"
            OnCommand="FilterTab_Command"
            CssClass="shrink-0 px-4 py-2 rounded-full text-sm font-medium bg-primary text-white shadow">All</asp:LinkButton>
        <asp:LinkButton ID="btnTabPending"   runat="server" CommandArgument="Pending"
            OnCommand="FilterTab_Command"
            CssClass="shrink-0 px-4 py-2 rounded-full text-sm font-medium bg-white text-gray-600 border border-gray-200">Pending</asp:LinkButton>
        <asp:LinkButton ID="btnTabAccepted"  runat="server" CommandArgument="Accepted"
            OnCommand="FilterTab_Command"
            CssClass="shrink-0 px-4 py-2 rounded-full text-sm font-medium bg-white text-gray-600 border border-gray-200">Accepted</asp:LinkButton>
        <asp:LinkButton ID="btnTabCompleted" runat="server" CommandArgument="Completed"
            OnCommand="FilterTab_Command"
            CssClass="shrink-0 px-4 py-2 rounded-full text-sm font-medium bg-white text-gray-600 border border-gray-200">Completed</asp:LinkButton>
        <asp:LinkButton ID="btnTabRejected"  runat="server" CommandArgument="Rejected"
            OnCommand="FilterTab_Command"
            CssClass="shrink-0 px-4 py-2 rounded-full text-sm font-medium bg-white text-gray-600 border border-gray-200">Rejected</asp:LinkButton>
    </div>

    <%-- Empty State --%>
    <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
        <div class="flex flex-col items-center justify-center py-20 text-center">
            <div class="w-20 h-20 bg-gray-100 rounded-full flex items-center justify-center mb-4">
                <svg class="w-10 h-10 text-accent" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7
                             a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                </svg>
            </div>
            <h3 class="text-lg font-semibold text-gray-700 mb-1">No bookings yet</h3>
            <p class="text-sm text-gray-400 mb-5">Browse tutors and send your first session request.</p>
            <a href="FindTutors.aspx"
               class="bg-secondary text-white text-sm font-medium px-5 py-2.5
                      rounded-xl hover:bg-primary transition-colors shadow">
               Find a Tutor
            </a>
        </div>
    </asp:Panel>

    <%-- Booking Cards --%>
    <asp:Repeater ID="rptBookings" runat="server" OnItemCommand="rptBookings_ItemCommand">
        <ItemTemplate>
            <div class="booking-card bg-white rounded-2xl shadow-sm border border-gray-100 mb-4 overflow-hidden">

                <div class='<%# "w-full status-bar-" + Eval("Status").ToString().ToLower() %>'></div>

                <div class="p-5">

                    <div class="flex items-start justify-between mb-3">
                        <div>
                            <h3 class="font-semibold text-gray-800 text-base leading-tight">
                                <%# Eval("Subject") %>
                            </h3>
                            <p class="text-xs text-gray-400 mt-0.5">
                                Tutor: <span class="font-medium text-gray-600"><%# Eval("TutorName") %></span>
                            </p>
                        </div>
                        <span class='<%# "text-xs font-semibold px-3 py-1 rounded-full shrink-0 ml-2 " + GetBadgeClass(Eval("Status").ToString()) %>'>
                            <%# Eval("Status") %>
                        </span>
                    </div>

                    <div class="grid grid-cols-2 gap-3 mb-3">
                        <div class="flex items-center gap-2 text-sm text-gray-600">
                            <svg class="w-4 h-4 text-accent shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                      d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7
                                         a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                            </svg>
                            <%# Convert.ToDateTime(Eval("SessionDate")).ToString("MMM dd, yyyy") %>
                        </div>
                        <div class="flex items-center gap-2 text-sm text-gray-600">
                            <svg class="w-4 h-4 text-accent shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                      d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                            </svg>
                            <%# Eval("SessionStartTime") %>
                        </div>
                        <div class="flex items-center gap-2 text-sm text-gray-600">
                            <svg class="w-4 h-4 text-accent shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="9" stroke="currentColor" stroke-width="2" fill="none"/>
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3"/>
                            </svg>
                            <%# Eval("SessionDurationMinutes") %> mins
                        </div>
                        <div class="flex items-center gap-2 text-sm text-gray-600">
                            <svg class="w-4 h-4 text-accent shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                      d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2
                                         -1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7
                                         m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1
                                         M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                            </svg>
                            ₹<%# string.Format("{0:F2}", Eval("TotalAmount")) %>
                        </div>
                    </div>

                    <asp:Panel runat="server"
                        Visible='<%# Eval("Message") != null && Eval("Message").ToString() != "" %>'>
                        <p class="text-xs text-gray-500 bg-gray-50 rounded-lg px-3 py-2 mb-3 italic">
                            "<%# Eval("Message") %>"
                        </p>
                    </asp:Panel>

                    <asp:Panel runat="server"
                        Visible='<%# Eval("Status").ToString() == "Accepted" && Eval("MeetingLink") != null && Eval("MeetingLink").ToString() != "" %>'>
                        <a href='<%# Eval("MeetingLink") %>' target="_blank"
                           class="flex items-center gap-2 bg-green-50 border border-green-200
                                  text-green-700 text-xs font-medium px-3 py-2 rounded-lg mb-3
                                  hover:bg-green-100 transition-colors">
                            <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                      d="M15 10l4.553-2.069A1 1 0 0121 8.82v6.36a1 1 0 01-1.447.894
                                         L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z"/>
                            </svg>
                            Join Session – <%# Eval("MeetingPlatform") %>
                        </a>
                    </asp:Panel>

                    <div class="flex items-center justify-between pt-2 border-t border-gray-100">
                        <span class="text-xs text-gray-400">
                            Booked <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy") %>
                        </span>
                        <div class="flex gap-2">
                            <asp:LinkButton runat="server" CommandName="Details"
                                CommandArgument='<%# Eval("BookingId") %>'
                                CssClass="text-xs text-secondary font-medium hover:underline px-1">
                                Details
                            </asp:LinkButton>
                            <asp:LinkButton runat="server" CommandName="Cancel"
                                CommandArgument='<%# Eval("BookingId") %>'
                                Visible='<%# Eval("Status").ToString() == "Pending" %>'
                                OnClientClick="return confirm('Cancel this booking request?');"
                                CssClass="text-xs text-red-500 font-medium hover:underline px-1">
                                Cancel
                            </asp:LinkButton>
                        </div>
                    </div>

                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

</main>

<%-- NEW BOOKING MODAL --%>
<div id="modalBackdrop"
     class="fixed inset-0 bg-black/50 z-50 flex items-end sm:items-center
            justify-center transition-opacity duration-300 hidden"
     onclick="closeModalOutside(event)">

    <div id="modalPanel"
         class="bg-white w-full max-w-lg rounded-t-3xl sm:rounded-2xl shadow-2xl
                p-6 pb-8 sm:pb-6 transform transition-transform duration-300
                translate-y-full sm:scale-95">

        <div class="w-10 h-1 bg-gray-200 rounded-full mx-auto mb-5 sm:hidden"></div>

        <div class="flex items-start justify-between mb-1">
            <div>
                <h2 class="text-lg font-bold text-primary">New Booking Request</h2>
                <p class="text-xs text-gray-400 mt-0.5">Connect with expert tutors instantly.</p>
            </div>
            <button type="button" onclick="closeModal()"
                    class="text-gray-400 hover:text-gray-600 transition-colors p-1 rounded-lg hover:bg-gray-100">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                </svg>
            </button>
        </div>

        <asp:Panel ID="pnlTutorInfo" runat="server" Visible="false"
            CssClass="flex items-center gap-3 bg-blue-50 border border-blue-100
                      rounded-xl px-4 py-3 mb-4 mt-3">
            <div class="w-9 h-9 rounded-full bg-secondary flex items-center justify-center
                        text-white font-semibold text-sm shrink-0">
                <asp:Literal ID="ltlTutorInitial" runat="server">T</asp:Literal>
            </div>
            <div>
                <p class="text-xs text-gray-500">Booking with</p>
                <p class="text-sm font-semibold text-primary">
                    <asp:Literal ID="ltlTutorName" runat="server"></asp:Literal>
                </p>
            </div>
        </asp:Panel>

        <div class="border-t border-gray-100 mt-3 mb-4"></div>

        <asp:ValidationSummary ID="valSummary" runat="server" ValidationGroup="BookingForm"
            CssClass="text-xs text-red-600 bg-red-50 border border-red-100 rounded-xl px-4 py-3 mb-4" />

        <asp:HiddenField ID="hfTutorId" runat="server" />

        <div class="mb-4">
            <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wider mb-1.5">
                Session Topic
            </label>
            <asp:TextBox ID="txtSubject" runat="server" MaxLength="150"
                placeholder="e.g. Linear Algebra Prep"
                CssClass="tc-input w-full border border-gray-200 rounded-xl px-4 py-3
                          text-sm text-gray-800 placeholder-gray-400 transition-all" />
            <asp:RequiredFieldValidator ID="rfvSubject" runat="server"
                ControlToValidate="txtSubject" ValidationGroup="BookingForm"
                ErrorMessage="Session topic is required."
                Display="Dynamic" CssClass="text-xs text-red-500 mt-1 block" />
        </div>

        <div class="grid grid-cols-2 gap-3 mb-4">
            <div>
                <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wider mb-1.5">
                    Date
                </label>
                <div class="relative">
                    <svg class="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400 pointer-events-none"
                         fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                              d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7
                                 a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                    </svg>
                    <asp:TextBox ID="txtSessionDate" runat="server" TextMode="Date"
                        CssClass="tc-input w-full border border-gray-200 rounded-xl
                                  pl-9 pr-3 py-3 text-sm text-gray-800 transition-all" />
                </div>
                <asp:RequiredFieldValidator ID="rfvDate" runat="server"
                    ControlToValidate="txtSessionDate" ValidationGroup="BookingForm"
                    ErrorMessage="Session date is required."
                    Display="Dynamic" CssClass="text-xs text-red-500 mt-1 block" />
            </div>
            <div>
                <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wider mb-1.5">
                    Duration
                </label>
                <asp:DropDownList ID="ddlDuration" runat="server"
                    CssClass="tc-input w-full border border-gray-200 rounded-xl
                              px-3 py-3 text-sm text-gray-800 transition-all bg-white">
                    <asp:ListItem Value="30">30 mins</asp:ListItem>
                    <asp:ListItem Value="45">45 mins</asp:ListItem>
                    <asp:ListItem Value="60" Selected="True">60 mins</asp:ListItem>
                    <asp:ListItem Value="90">90 mins</asp:ListItem>
                    <asp:ListItem Value="120">120 mins</asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <div class="mb-4">
            <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wider mb-1.5">
                Preferred Start Time
            </label>
            <asp:TextBox ID="txtStartTime" runat="server" TextMode="Time"
                CssClass="tc-input w-full border border-gray-200 rounded-xl
                          px-4 py-3 text-sm text-gray-800 transition-all" />
            <asp:RequiredFieldValidator ID="rfvTime" runat="server"
                ControlToValidate="txtStartTime" ValidationGroup="BookingForm"
                ErrorMessage="Start time is required."
                Display="Dynamic" CssClass="text-xs text-red-500 mt-1 block" />
        </div>

        <div class="mb-5">
            <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wider mb-1.5">
                Message to Tutor
            </label>
            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="3" MaxLength="500"
                placeholder="Briefly describe what you need help with..."
                CssClass="tc-input w-full border border-gray-200 rounded-xl px-4 py-3
                          text-sm text-gray-800 placeholder-gray-400 resize-none transition-all" />
        </div>

        <div id="pricePreview"
             class="flex items-center justify-between bg-gray-50 border border-gray-100
                    rounded-xl px-4 py-3 mb-5 hidden">
            <span class="text-xs text-gray-500 font-medium">Estimated Total</span>
            <span id="estimatedTotal" class="text-sm font-bold text-primary">₹ 0.00</span>
        </div>

        <asp:Button ID="btnSendRequest" runat="server" Text="Send Booking Request"
            ValidationGroup="BookingForm"
            OnClick="btnSendRequest_Click"
            CssClass="w-full bg-primary text-white font-semibold py-3.5 rounded-xl
                      shadow-md transition-all duration-200 text-sm cursor-pointer" />

        <p class="text-center text-xs text-gray-400 mt-3">
            By sending, you agree to our
            <a href="#" class="underline hover:text-gray-600">Session Policies</a>.
        </p>
    </div>
</div>

<%-- DETAIL MODAL --%>
<asp:Panel ID="pnlDetail" runat="server" Visible="false">
    <div class="fixed inset-0 bg-black/50 z-50 flex items-end sm:items-center justify-center">
        <div class="bg-white w-full max-w-md rounded-t-3xl sm:rounded-2xl shadow-2xl p-6 pb-8 sm:pb-6">
            <div class="flex items-center justify-between mb-4">
                <h2 class="text-lg font-bold text-primary">Booking Details</h2>
                <asp:LinkButton ID="btnCloseDetail" runat="server" OnClick="btnCloseDetail_Click"
                    CssClass="text-gray-400 hover:text-gray-600 p-1 rounded-lg hover:bg-gray-100">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                              d="M6 18L18 6M6 6l12 12"/>
                    </svg>
                </asp:LinkButton>
            </div>
            <asp:Literal ID="ltlDetailContent" runat="server"></asp:Literal>
        </div>
    </div>
</asp:Panel>

<script>
    var backdrop = document.getElementById('modalBackdrop');
    var panel    = document.getElementById('modalPanel');

    function openModal() {
        backdrop.classList.remove('hidden');
        requestAnimationFrame(function () {
            panel.classList.remove('translate-y-full', 'sm:scale-95');
            panel.classList.add('translate-y-0', 'sm:scale-100');
        });
        document.body.style.overflow = 'hidden';
    }

    function closeModal() {
        panel.classList.add('translate-y-full', 'sm:scale-95');
        panel.classList.remove('translate-y-0', 'sm:scale-100');
        setTimeout(function () {
            backdrop.classList.add('hidden');
            document.body.style.overflow = '';
        }, 300);
    }

    function closeModalOutside(e) {
        if (e.target === backdrop) closeModal();
    }

    var autoOpen = '<%= AutoOpenModal %>';
    if (autoOpen === 'true') {
        window.addEventListener('DOMContentLoaded', function () {
            setTimeout(openModal, 300);
        });
    }

    var pricePerHour = parseFloat('<%= TutorPricePerHour %>') || 0;

    function updatePrice() {
        if (pricePerHour <= 0) return;
        var dur   = parseInt(document.getElementById('<%= ddlDuration.ClientID %>').value) || 60;
        var total = (pricePerHour / 60 * dur).toFixed(2);
        document.getElementById('estimatedTotal').textContent = '₹' + total;
        document.getElementById('pricePreview').classList.remove('hidden');
    }

    document.addEventListener('DOMContentLoaded', function () {
        var durSel = document.getElementById('<%= ddlDuration.ClientID %>');
        if (durSel) {
            durSel.addEventListener('change', updatePrice);
            if (pricePerHour > 0) updatePrice();
        }
        var dateInput = document.getElementById('<%= txtSessionDate.ClientID %>');
        if (dateInput) {
            dateInput.min = new Date().toISOString().split('T')[0];
        }
    });
</script>

</form>
</body>
</html>