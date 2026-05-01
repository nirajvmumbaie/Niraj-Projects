<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentReviews.aspx.cs" Inherits="TutorConnect.StudentReviews" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Reviews – TutorConnect</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        primary: '#1B3C53',
                        secondary: '#234C6A',
                        accent: '#456882',
                    },
                    fontFamily: { poppins: ['Poppins', 'sans-serif'] }
                }
            }
        }
    </script>
    <style>
        * { font-family: 'Poppins', sans-serif; }
        body { background: #F5F7FA; }
        ::-webkit-scrollbar { width: 4px; }
        ::-webkit-scrollbar-thumb { background: #456882; border-radius: 4px; }
        .star-btn { cursor: pointer; transition: transform .15s; }
        .star-btn:hover { transform: scale(1.2); }
        .review-card { transition: transform .2s, box-shadow .2s; }
        .review-card:hover { transform: translateY(-2px); box-shadow: 0 12px 28px rgba(27,60,83,.10); }
    </style>
</head>
<body class="bg-gray-50 min-h-screen pb-24">
<form id="form1" runat="server">

<%-- TOP HEADER --%>
<div class="bg-primary sticky top-0 z-40 shadow-lg">
    <div class="max-w-2xl mx-auto px-4 py-4">
        <div class="flex items-center justify-between">
            <div class="flex items-center gap-3">
                <div class="w-9 h-9 bg-white/15 rounded-xl flex items-center justify-center">
                    <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                              d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915
                                 c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674
                                 c.3.922-.755 1.688-1.538 1.118l-3.976-2.888a1 1 0 00-1.176 0l-3.976 2.888
                                 c-.783.57-1.838-.197-1.538-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888
                                 c-.784-.57-.38-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"/>
                    </svg>
                </div>
                <div>
                    <h1 class="text-white font-bold text-lg leading-tight">My Reviews</h1>
                    <p class="text-white/60 text-xs">Rate your tutors</p>
                </div>
            </div>
            <div class="w-9 h-9 rounded-full bg-accent ring-2 ring-white/30 flex items-center justify-center text-white font-bold text-sm">
                <asp:Literal ID="ltlInitial" runat="server">S</asp:Literal>
            </div>
        </div>
    </div>
</div>

<div class="max-w-2xl mx-auto px-4 pt-5">

    <%-- Flash message --%>
    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="mb-4">
        <asp:Literal ID="ltlMessage" runat="server"></asp:Literal>
    </asp:Panel>

    <%-- WRITE A REVIEW CARD --%>
    <div class="bg-white rounded-2xl shadow-sm border border-gray-100 p-5 mb-5">
        <h2 class="text-sm font-bold text-gray-700 uppercase tracking-wider mb-4">Write a Review</h2>

        <%-- Tutor Name Display — auto-loaded from DB every request --%>
        <div class="mb-4">
            <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wider mb-1.5">Tutor</label>
            <div class="flex items-center gap-3 bg-gray-50 border border-gray-200 rounded-xl px-4 py-3">
                <div class="w-8 h-8 rounded-full bg-secondary flex items-center justify-center text-white font-bold text-sm shrink-0">
                    <asp:Literal ID="ltlTutorInitial" runat="server">T</asp:Literal>
                </div>
                <div>
                    <p class="text-sm font-semibold text-gray-800">
                        <asp:Literal ID="ltlTutorName" runat="server">—</asp:Literal>
                    </p>
                    <p class="text-xs text-gray-400">
                        <asp:Literal ID="ltlTutorSubject" runat="server"></asp:Literal>
                    </p>
                </div>
            </div>
        </div>

        <%-- Star Rating --%>
        <div class="mb-4">
            <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wider mb-2">
                Rating <span class="text-red-400">*</span>
            </label>
            <div class="flex items-center gap-2" id="starContainer">
                <span class="star-btn text-3xl text-gray-300" data-value="1" onclick="setRating(1)">&#9733;</span>
                <span class="star-btn text-3xl text-gray-300" data-value="2" onclick="setRating(2)">&#9733;</span>
                <span class="star-btn text-3xl text-gray-300" data-value="3" onclick="setRating(3)">&#9733;</span>
                <span class="star-btn text-3xl text-gray-300" data-value="4" onclick="setRating(4)">&#9733;</span>
                <span class="star-btn text-3xl text-gray-300" data-value="5" onclick="setRating(5)">&#9733;</span>
                <span id="ratingLabel" class="text-xs text-gray-400 ml-2"></span>
            </div>
            <asp:HiddenField ID="hfRating" runat="server" Value="0" />
            <asp:CustomValidator ID="cvRating" runat="server"
                ValidationGroup="ReviewForm"
                ErrorMessage="Please select a rating."
                ClientValidationFunction="validateRating"
                OnServerValidate="cvRating_ServerValidate"
                Display="Dynamic"
                CssClass="text-xs text-red-500 mt-1 block" />
        </div>

        <%-- Review Text --%>
        <div class="mb-5">
            <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wider mb-1.5">
                Your Review <span class="text-red-400">*</span>
            </label>
            <asp:TextBox ID="txtReview" runat="server" TextMode="MultiLine" Rows="4" MaxLength="1000"
                placeholder="Share your experience with this tutor..."
                CssClass="w-full border border-gray-200 rounded-xl px-4 py-3 text-sm text-gray-800
                          placeholder-gray-400 resize-none focus:outline-none focus:border-secondary
                          focus:ring-2 focus:ring-secondary/20 transition-all" />
            <asp:RequiredFieldValidator ID="rfvReview" runat="server"
                ControlToValidate="txtReview"
                ValidationGroup="ReviewForm"
                ErrorMessage="Please write your review."
                Display="Dynamic"
                CssClass="text-xs text-red-500 mt-1 block" />
        </div>

        <asp:ValidationSummary ID="valSummary" runat="server"
            ValidationGroup="ReviewForm"
            CssClass="text-xs text-red-600 bg-red-50 border border-red-100 rounded-xl px-4 py-3 mb-4" />

        <asp:Button ID="btnSubmitReview" runat="server"
            Text="Submit Review"
            ValidationGroup="ReviewForm"
            OnClick="btnSubmitReview_Click"
            CssClass="w-full bg-primary hover:bg-secondary text-white font-bold
                      py-3.5 rounded-xl shadow-md transition-all duration-200 text-sm cursor-pointer" />
    </div>

    <%-- MY PAST REVIEWS --%>
    <div class="flex items-center justify-between mb-3">
        <span class="text-sm font-semibold text-gray-700">My Past Reviews</span>
        <span class="text-xs text-gray-400">
            <asp:Literal ID="ltlReviewCount" runat="server">0</asp:Literal> review(s)
        </span>
    </div>

    <%-- Empty state --%>
    <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
        <div class="flex flex-col items-center justify-center py-16 text-center">
            <div class="w-16 h-16 bg-gray-100 rounded-full flex items-center justify-center mb-3">
                <svg class="w-8 h-8 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5"
                          d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0
                             00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0
                             00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.538 1.118l-3.976-2.888a1
                             1 0 00-1.176 0l-3.976 2.888c-.783.57-1.838-.197-1.538-1.118l1.518-4.674a1
                             1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.38-1.81.588-1.81h4.914a1 1 0
                             00.951-.69l1.519-4.674z"/>
                </svg>
            </div>
            <h3 class="text-sm font-semibold text-gray-500 mb-1">No reviews yet</h3>
            <p class="text-xs text-gray-400">Be the first to review your tutor!</p>
        </div>
    </asp:Panel>

    <%-- Review Cards --%>
    <asp:Repeater ID="rptReviews" runat="server" OnItemCommand="rptReviews_ItemCommand">
        <ItemTemplate>
            <div class="review-card bg-white rounded-2xl shadow-sm border border-gray-100 mb-4 p-4">
                <div class="flex items-center justify-between mb-3">
                    <div class="flex items-center gap-3">
                        <div class="w-10 h-10 rounded-full bg-secondary flex items-center justify-center text-white font-bold text-sm shrink-0">
                            <%# Eval("TutorName").ToString().Length > 0
                                    ? Eval("TutorName").ToString()[0].ToString().ToUpper()
                                    : "T" %>
                        </div>
                        <div>
                            <p class="text-sm font-bold text-gray-800"><%# Eval("TutorName") %></p>
                            <p class="text-xs text-gray-400"><%# Eval("Subject") %></p>
                        </div>
                    </div>
                    <span class="text-xs text-gray-400">
                        <%# Eval("CreatedAt") != DBNull.Value
                                ? Convert.ToDateTime(Eval("CreatedAt")).ToString("MMM dd, yyyy")
                                : "" %>
                    </span>
                </div>
                <div class="flex items-center gap-1 mb-3">
                    <%# BuildStars(Convert.ToInt32(Eval("Rating"))) %>
                    <span class="text-xs font-semibold text-gray-600 ml-1"><%# Eval("Rating") %>/5</span>
                </div>
                <p class="text-sm text-gray-700 leading-relaxed mb-3"><%# Eval("ReviewText") %></p>
                <div class="flex justify-end pt-2 border-t border-gray-50">
                    <asp:LinkButton runat="server"
                        CommandName="Delete"
                        CommandArgument='<%# Eval("ReviewId") %>'
                        OnClientClick="return confirm('Delete this review?');"
                        CssClass="text-xs text-red-400 hover:text-red-600 font-medium transition-colors">
                        Delete Review
                    </asp:LinkButton>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

</div>

<%-- BOTTOM NAVIGATION --%>
<div class="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-100 shadow-lg z-30">
    <div class="max-w-2xl mx-auto px-2">
        <div class="flex items-center justify-around py-2">
            <a href="StudentDashboard.aspx" class="flex flex-col items-center gap-1 px-4 py-2 rounded-xl hover:bg-gray-50 transition-colors">
                <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                          d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/>
                </svg>
                <span class="text-xs text-gray-400 font-medium">Home</span>
            </a>
            <a href="Assignments.aspx" class="flex flex-col items-center gap-1 px-4 py-2 rounded-xl hover:bg-gray-50 transition-colors">
                <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                          d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/>
                </svg>
                <span class="text-xs text-gray-400 font-medium">Tasks</span>
            </a>
            <a href="StudentReviews.aspx" class="flex flex-col items-center gap-1 px-4 py-2 rounded-xl bg-blue-50 transition-colors">
                <svg class="w-5 h-5 text-primary" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                          d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0
                             1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755
                             1.688-1.538 1.118l-3.976-2.888a1 1 0 00-1.176 0l-3.976 2.888c-.783.57-1.838-.197
                             -1.538-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.38-1.81
                             .588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"/>
                </svg>
                <span class="text-xs text-primary font-semibold">Reviews</span>
            </a>
            <a href="FindTutors.aspx" class="flex flex-col items-center gap-1 px-4 py-2 rounded-xl hover:bg-gray-50 transition-colors">
                <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                          d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7
                             20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002
                             0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z"/>
                </svg>
                <span class="text-xs text-gray-400 font-medium">Tutors</span>
            </a>
        </div>
    </div>
</div>

<script>
    var currentRating = 0;
    var labels = ['', 'Poor', 'Fair', 'Good', 'Very Good', 'Excellent'];

    function setRating(val) {
        currentRating = val;
        document.getElementById('<%= hfRating.ClientID %>').value = val;
        document.querySelectorAll('.star-btn').forEach(function (s) {
            s.style.color = parseInt(s.getAttribute('data-value')) <= val ? '#F59E0B' : '#D1D5DB';
        });
        document.getElementById('ratingLabel').textContent = labels[val];
    }

    function validateRating(sender, args) {
        var val = parseInt(document.getElementById('<%= hfRating.ClientID %>').value);
        args.IsValid = (val >= 1 && val <= 5);
    }

    document.querySelectorAll('.star-btn').forEach(function (s) {
        s.addEventListener('mouseover', function () {
            var v = parseInt(this.getAttribute('data-value'));
            document.querySelectorAll('.star-btn').forEach(function (x) {
                x.style.color = parseInt(x.getAttribute('data-value')) <= v ? '#F59E0B' : '#D1D5DB';
            });
        });
        s.addEventListener('mouseout', function () { setRating(currentRating); });
    });
</script>

</form>
</body>
</html>