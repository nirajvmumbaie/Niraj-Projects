<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentRegister.aspx.cs" Inherits="TutorConnect.StudentRegister" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Student Register</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet" />

    <style>
        body {
            font-family: 'DM Sans', sans-serif;
            background: linear-gradient(135deg, #1B3C53, #456882);
        }
        .title-font { font-family: 'Sora', sans-serif; }

        .input-wrapper {
            position: relative;
        }

        .input-field {
            width: 100%;
            height: 44px;
            border-radius: 10px;
            border: 1px solid #ddd;
            padding-left: 40px;
            padding-right: 40px;
            outline: none;
        }

        .input-field:focus {
            border-color: #456882;
            box-shadow: 0 0 0 2px rgba(69, 104, 130, 0.2);
        }

        .input-field.input-error {
            border-color: #ef4444 !important;
            box-shadow: 0 0 0 2px rgba(239, 68, 68, 0.2) !important;
        }

        .icon-left {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
        }

        .icon-right {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #9ca3af;
        }

        .field-error {
            color: #ef4444;
            font-size: 0.75rem;
            margin-top: 4px;
            display: none;
        }

        .field-error.visible {
            display: block;
        }
    </style>
</head>

<body class="flex items-center justify-center min-h-screen">

<form id="form1" runat="server" class="w-full max-w-md bg-white p-8 rounded-2xl shadow-xl space-y-4">

    <!-- Home Button -->
    <div class="flex justify-start">
        <asp:Button ID="btnHome" runat="server" Text="🏠 Home"
            CssClass="bg-gray-100 hover:bg-gray-200 px-4 py-1 rounded-lg text-sm"
            OnClick="btnHome_Click" />
    </div>

    <!-- Title -->
    <div class="text-center">
        <h1 class="text-3xl font-bold text-[#1B3C53] title-font">TutorConnect</h1>
        <p class="text-gray-500">Student Register</p>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="text-red-500 text-center block"></asp:Label>

    <!-- Full Name -->
    <div>
        <div class="input-wrapper">
            <span class="icon-left">👤</span>
            <asp:TextBox ID="txtFullName" runat="server" CssClass="input-field" placeholder="Full Name (letters only)" />
        </div>
        <span id="errFullName" class="field-error">⚠ Full name must contain letters only (no numbers or special characters).</span>
    </div>

    <!-- Email -->
    <div>
        <div class="input-wrapper">
            <span class="icon-left">📧</span>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-field" placeholder="Email (@gmail.com only)" />
        </div>
        <span id="errEmail" class="field-error">⚠ Email must be a valid @gmail.com address.</span>
    </div>

    <!-- Phone -->
    <div>
        <div class="input-wrapper">
            <span class="icon-left">📱</span>
            <asp:TextBox ID="txtPhone" runat="server" CssClass="input-field" placeholder="Phone (numbers only)" />
        </div>
        <span id="errPhone" class="field-error">⚠ Phone must contain numbers only (no letters or special characters).</span>
    </div>

    <!-- Education -->
    <div>
        <asp:DropDownList ID="ddlEducation" runat="server" CssClass="input-field">
            <asp:ListItem Text="Select Education" Value="" />
            <asp:ListItem Text="High School" />
            <asp:ListItem Text="Undergraduate" />
            <asp:ListItem Text="Graduate" />
        </asp:DropDownList>
        <span id="errEducation" class="field-error">⚠ Please select your education level.</span>
    </div>

    <!-- Password -->
    <div>
        <div class="input-wrapper">
            <span class="icon-left">🔒</span>
            <span class="icon-right" onclick="togglePassword('<%= txtPassword.ClientID %>')">👁</span>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
                CssClass="input-field"
                placeholder="Password"
                onkeyup="checkStrength(this.value)" />
            <div class="w-full bg-gray-200 mt-2 h-1 rounded">
                <div id="strengthBar" class="h-1 rounded transition-all duration-300"></div>
            </div>
        </div>
        <span id="errPassword" class="field-error">⚠ Password must be at least 6 characters.</span>
    </div>

    <!-- Confirm Password -->
    <div>
        <div class="input-wrapper">
            <span class="icon-left">🔒</span>
            <span class="icon-right" onclick="togglePassword('<%= txtConfirmPassword.ClientID %>')">👁</span>
            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password"
                CssClass="input-field"
                placeholder="Confirm Password" />
        </div>
        <span id="errConfirmPassword" class="field-error">⚠ Passwords do not match.</span>
    </div>

    <!-- Register Button -->
    <asp:Button ID="btnRegister" runat="server" Text="Register"
        CssClass="w-full bg-[#1B3C53] text-white py-2 rounded-lg hover:bg-[#234C6A]"
        OnClientClick="return validateForm();"
        OnClick="btnRegister_Click" />

    <p class="text-center text-gray-500">
        Already have an account?
        <a href="StudentLogin.aspx" class="text-[#1B3C53] font-semibold">Login</a>
    </p>

</form>

<script>
    function setError(inputId, errId, show) {
        var input = document.getElementById(inputId);
        var err = document.getElementById(errId);
        if (!input || !err) return;
        if (show) {
            input.classList.add('input-error');
            err.classList.add('visible');
        } else {
            input.classList.remove('input-error');
            err.classList.remove('visible');
        }
    }

    document.addEventListener('DOMContentLoaded', function () {

        // Full Name – letters and spaces only
        var nameField = document.getElementById('<%= txtFullName.ClientID %>');
        nameField.addEventListener('input', function () {
            var valid = /^[A-Za-z\s]+$/.test(this.value.trim()) && this.value.trim() !== '';
            setError('<%= txtFullName.ClientID %>', 'errFullName', !valid);
        });

        // Email – must end with @gmail.com
        var emailField = document.getElementById('<%= txtEmail.ClientID %>');
        emailField.addEventListener('input', function () {
            var valid = /^[a-zA-Z0-9._%+\-]+@gmail\.com$/.test(this.value.trim());
            setError('<%= txtEmail.ClientID %>', 'errEmail', !valid);
        });

        // Phone – digits only, 7–15 digits
        var phoneField = document.getElementById('<%= txtPhone.ClientID %>');
        phoneField.addEventListener('input', function () {
            var valid = /^\d{7,15}$/.test(this.value.trim());
            setError('<%= txtPhone.ClientID %>', 'errPhone', !valid);
        });

        // Confirm Password – match check
        var confirmField = document.getElementById('<%= txtConfirmPassword.ClientID %>');
        confirmField.addEventListener('input', function () {
            var pass = document.getElementById('<%= txtPassword.ClientID %>').value;
            var valid = this.value === pass && this.value !== '';
            setError('<%= txtConfirmPassword.ClientID %>', 'errConfirmPassword', !valid);
        });
    });

    function togglePassword(id) {
        var input = document.getElementById(id);
        input.type = input.type === 'password' ? 'text' : 'password';
    }

    function checkStrength(password) {
        var bar = document.getElementById('strengthBar');
        var strength = 0;

        if (password.length >= 8) strength += 25;
        if (/[A-Z]/.test(password)) strength += 25;
        if (/[0-9]/.test(password)) strength += 25;
        if (/[\W]/.test(password)) strength += 25;

        bar.style.width = strength + '%';
        if (strength <= 25) bar.style.background = 'red';
        else if (strength <= 50) bar.style.background = 'orange';
        else if (strength <= 75) bar.style.background = 'blue';
        else bar.style.background = 'green';

        var tooShort = password.length > 0 && password.length < 6;
        setError('<%= txtPassword.ClientID %>', 'errPassword', tooShort);
    }

    function validateForm() {
        var isValid = true;

        // Full Name
        var name   = document.getElementById('<%= txtFullName.ClientID %>').value.trim();
        var nameOk = /^[A-Za-z\s]+$/.test(name) && name !== '';
        setError('<%= txtFullName.ClientID %>', 'errFullName', !nameOk);
        if (!nameOk) isValid = false;

        // Email
        var email   = document.getElementById('<%= txtEmail.ClientID %>').value.trim();
        var emailOk = /^[a-zA-Z0-9._%+\-]+@gmail\.com$/.test(email);
        setError('<%= txtEmail.ClientID %>', 'errEmail', !emailOk);
        if (!emailOk) isValid = false;

        // Phone
        var phone   = document.getElementById('<%= txtPhone.ClientID %>').value.trim();
        var phoneOk = /^\d{7,15}$/.test(phone);
        setError('<%= txtPhone.ClientID %>', 'errPhone', !phoneOk);
        if (!phoneOk) isValid = false;

        // Education
        var edu   = document.getElementById('<%= ddlEducation.ClientID %>');
        var eduOk = edu.value !== '';
        setError('<%= ddlEducation.ClientID %>', 'errEducation', !eduOk);
        if (!eduOk) isValid = false;

        // Password
        var pass   = document.getElementById('<%= txtPassword.ClientID %>').value;
        var passOk = pass.length >= 6;
        setError('<%= txtPassword.ClientID %>', 'errPassword', !passOk);
        if (!passOk) isValid = false;

        // Confirm Password
        var confirm   = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;
        var confirmOk = confirm === pass && confirm !== '';
        setError('<%= txtConfirmPassword.ClientID %>', 'errConfirmPassword', !confirmOk);
        if (!confirmOk) isValid = false;

        return isValid;
    }
</script>

</body>
</html>