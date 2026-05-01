<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentLogin.aspx.cs" Inherits="TutorConnect.Student.StudentLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Login - TutorConnect</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Sora Font -->
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&display=swap" rel="stylesheet" />

    <style>
        body {
            font-family: 'Sora', sans-serif;
        }
    </style>
</head>

<body class="bg-gradient-to-br from-[#1B3C53] via-[#234C6A] to-[#456882] min-h-screen flex items-center justify-center">

    <form id="form1" runat="server">
        <div class="bg-white shadow-2xl rounded-2xl w-96 p-8 space-y-6">

            <!-- Header -->
            <div class="text-center">
                <h2 class="text-3xl font-bold text-[#1B3C53]">TutorConnect</h2>
                <p class="text-gray-500 text-sm mt-1">Student Login</p>
            </div>

            <!-- Error Message -->
            <asp:Label ID="lblMessage" runat="server" CssClass="text-red-500 text-sm text-center block"></asp:Label>

            <!-- Email -->
            <div>
                <label class="block text-sm font-medium text-gray-700">Email</label>
                <div class="relative mt-1">
                    
                    <!-- Heroicon Mail -->
                    <span class="absolute inset-y-0 left-0 flex items-center pl-3 text-gray-400">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" 
                             viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                  d="M16 12H8m8 0l-4 4m4-4l-4-4M4 6h16v12H4z"/>
                        </svg>
                    </span>

                    <asp:TextBox ID="txtEmail" runat="server"
                        CssClass="w-full pl-10 pr-4 py-2 border rounded-lg focus:ring-2 focus:ring-[#234C6A] focus:outline-none"
                        placeholder="Enter your email">
                    </asp:TextBox>
                </div>
            </div>

            <!-- Password -->
            <div>
                <label class="block text-sm font-medium text-gray-700">Password</label>
                <div class="relative mt-1">

                    <!-- Heroicon Lock -->
                    <span class="absolute inset-y-0 left-0 flex items-center pl-3 text-gray-400">
                        <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" 
                             viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                                  d="M12 11c1.656 0 3-1.344 3-3V7a3 3 0 10-6 0v1c0 1.656 1.344 3 3 3zm-6 2h12v7H6v-7z"/>
                        </svg>
                    </span>

                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
                        CssClass="w-full pl-10 pr-10 py-2 border rounded-lg focus:ring-2 focus:ring-[#234C6A] focus:outline-none"
                        placeholder="Enter your password">
                    </asp:TextBox>

                    <!-- Eye Icon -->
                    <span class="absolute inset-y-0 right-0 flex items-center pr-3 text-gray-400 cursor-pointer"
                          onclick="togglePassword()">
                        <svg id="eyeIcon" xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none"
                             viewBox="0 0 24 24" stroke="currentColor">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                  d="M15 12a3 3 0 11-6 0 3 3 0 016 0zm7.5 0S18 5.25 12 5.25 4.5 12 4.5 12 6 18.75 12 18.75 19.5 12 19.5 12z"/>
                        </svg>
                    </span>

                </div>
            </div>

            <!-- Login Button -->
            <div>
                <asp:Button ID="btnLogin" runat="server" Text="Login"
                    CssClass="w-full bg-[#1B3C53] text-white py-2 rounded-lg hover:bg-[#234C6A] transition duration-300"
                    OnClick="btnLogin_Click" />
            </div>

            <!-- Register Link -->
            <div class="text-center text-sm text-gray-600">
                Don't have an account?
                <a href="StudentRegister.aspx" class="text-[#1B3C53] font-semibold hover:underline">
                    Register
                </a>
            </div>

        </div>
    </form>

    <!-- Password Toggle Script -->
    <script>
        function togglePassword() {
            const password = document.getElementById('<%= txtPassword.ClientID %>');
            password.type = password.type === "password" ? "text" : "password";
        }
    </script>

</body>
</html>