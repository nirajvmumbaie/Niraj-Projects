<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentSessionHistory.aspx.cs" Inherits="TutorConnect.StudentSessionHistory" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Session History</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f3f4f6;
        }
        /* Page Animation */
        .page-fade {
            animation: fadeIn 0.4s ease-in-out;
        }
        @keyframes fadeIn {
            from { opacity:0; transform:translateY(10px); }
            to { opacity:1; transform:translateY(0); }
        }
        /* Cards */
        .card {
            transition: 0.3s ease;
        }
        .card:hover {
            transform: translateY(-4px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.05);
        }
        /* Back Button */
        .btn-back {
            background: linear-gradient(135deg,#1B3C53,#234C6A);
            color:white;
            padding:10px 18px;
            border-radius:12px;
            font-size:14px;
            font-weight:500;
            transition:0.3s;
        }
        .btn-back:hover {
            transform:translateY(-2px);
            box-shadow:0 8px 20px rgba(0,0,0,0.15);
        }
        /* Table */
        .gv th, .gv td {
            padding: 16px 24px;
            text-align: left;
        }
        .gv thead {
            background:#f9fafb;
            text-transform:uppercase;
            font-size:12px;
            color:#6b7280;
        }

        .gv tr {
            border-top:1px solid #e5e7eb;
            transition:0.2s;
        }

        .gv tr:hover {
            background:#f9fafb;
        }

        /* Status Badge */
        .badge {
            padding:6px 14px;
            border-radius:999px;
            font-size:13px;
            font-weight:500;
        }

        .completed { background:#DCFCE7; color:#166534; }
        .pending { background:#FEF3C7; color:#92400E; }
        .ongoing { background:#DBEAFE; color:#1E40AF; }
        .cancelled { background:#FEE2E2; color:#991B1B; }

        /* Loader */
        .loader-overlay {
            position:fixed;
            inset:0;
            background:rgba(255,255,255,0.7);
            backdrop-filter:blur(5px);
            display:none;
            justify-content:center;
            align-items:center;
            z-index:9999;
        }

        .loader {
            width:45px;
            height:45px;
            border:4px solid #e5e7eb;
            border-top:4px solid #1B3C53;
            border-radius:50%;
            animation:spin 0.8s linear infinite;
        }

        @keyframes spin {
            to { transform:rotate(360deg); }
        }
    </style>
</head>

<body>
<form runat="server">

<div class="max-w-7xl mx-auto px-8 py-10 page-fade">

    <!-- HEADER -->
    <div class="flex justify-between items-center mb-10">

        <div>
            <h1 class="text-3xl font-semibold text-gray-800">
                Session History
            </h1>
            <p class="text-gray-500 mt-1">
                Track your completed and upcoming learning sessions
            </p>
        </div>

        <div class="flex items-center gap-4">
            <button type="button"
                onclick="goBackDashboard()"
                class="btn-back">
                ← Back Dashboard
            </button>

            <img src="https://i.pravatar.cc/60"
                 class="w-12 h-12 rounded-full shadow-md" />
        </div>

    </div>

    <!-- SUMMARY -->
    <div class="grid grid-cols-4 gap-6 mb-10">

        <div class="bg-white p-6 rounded-2xl card">
            <asp:Label ID="lblCompleted" runat="server"
                CssClass="text-xl font-semibold text-green-600"></asp:Label>
            <p class="text-gray-500 text-sm mt-2">Completed</p>
        </div>

        <div class="bg-white p-6 rounded-2xl card">
            <asp:Label ID="lblPending" runat="server"
                CssClass="text-xl font-semibold text-yellow-600"></asp:Label>
            <p class="text-gray-500 text-sm mt-2">Pending</p>
        </div>

        <div class="bg-white p-6 rounded-2xl card">
            <asp:Label ID="lblOngoing" runat="server"
                CssClass="text-xl font-semibold text-blue-600"></asp:Label>
            <p class="text-gray-500 text-sm mt-2">Ongoing</p>
        </div>

        <div class="bg-white p-6 rounded-2xl card">
            <asp:Label ID="lblCancelled" runat="server"
                CssClass="text-xl font-semibold text-red-600"></asp:Label>
            <p class="text-gray-500 text-sm mt-2">Cancelled</p>
        </div>

    </div>

    <!-- TABLE -->
    <div class="bg-white rounded-2xl shadow-sm overflow-hidden">

        <asp:GridView ID="gvSessions" runat="server"
            CssClass="gv w-full"
            AutoGenerateColumns="False"
            AllowPaging="True"
            PageSize="6"
            OnPageIndexChanging="gvSessions_PageIndexChanging"
            GridLines="None">

            <Columns>

                <asp:BoundField DataField="Subject" HeaderText="Subject" />
                <asp:BoundField DataField="SessionDate"
                    HeaderText="Date"
                    DataFormatString="{0:dd MMM yyyy}" />
                <asp:BoundField DataField="SessionStartTime" HeaderText="Time" />
                <asp:BoundField DataField="SessionDurationMinutes" HeaderText="Duration" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span class='badge <%# Eval("Status").ToString().ToLower() %>'>
                            <%# Eval("Status") %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</div>

<!-- LOADER -->
<div id="loader" class="loader-overlay">
    <div class="loader"></div>
</div>

</form>

<script>
    function goBackDashboard() {
        document.getElementById("loader").style.display = "flex";
        setTimeout(function () {
            window.location.href = "StudentDashboard.aspx";
        }, 600);
    }
</script>

</body>
</html>
