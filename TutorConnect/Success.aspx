<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Success.aspx.cs"
    Inherits="TutorConnect.Success" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Success | TutorConnect</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- Tailwind CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 flex items-center justify-center min-h-screen">

    <form id="form1" runat="server">
        <div class="bg-white shadow-xl rounded-2xl p-8 max-w-md text-center">

            <!-- Success Icon -->
            <div class="flex justify-center mb-4">
                <div class="w-16 h-16 rounded-full bg-green-100 flex items-center justify-center">
                    <svg class="w-8 h-8 text-green-600" fill="none" stroke="currentColor"
                        stroke-width="2" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round"
                            d="M5 13l4 4L19 7" />
                    </svg>
                </div>
            </div>

            <h2 class="text-2xl font-semibold text-gray-800 mb-2">
                Payment Successful 🎉
            </h2>

            <p class="text-gray-600 mb-4">
                Your booking has been confirmed successfully.
            </p>

            <div class="bg-gray-50 rounded-lg p-4 text-left text-sm mb-6">
                <p><strong>Transaction ID:</strong>
                    <asp:Label ID="lblTransactionId" runat="server" />
                </p>
                <p><strong>Amount Paid:</strong>
                    ₹<asp:Label ID="lblAmount" runat="server" />
                </p>
                <p><strong>Status:</strong>
                    <span class="text-green-600 font-semibold">Completed</span>
                </p>
            </div>

            <asp:Button ID="btnDashboard" runat="server"
                Text="Go to Dashboard"
                CssClass="w-full bg-blue-600 hover:bg-blue-700 text-white py-2 rounded-lg font-medium"
                OnClick="btnDashboard_Click" />
        </div>
    </form>

</body>
</html>
