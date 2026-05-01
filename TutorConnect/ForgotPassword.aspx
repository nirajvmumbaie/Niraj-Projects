<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>

<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Forgot Password</h2>
            <asp:PasswordRecovery ID="PasswordRecovery1" runat="server" 
                OnSendingMail="PasswordRecovery1_SendingMail">
                <MailDefinition From="nirajv2005@gmail.com" 
                    Subject="Your Password Reset" 
                    BodyFileName="~/PasswordResetEmail.txt">
                </MailDefinition>
            </asp:PasswordRecovery>
        </div>
    </form>
</body>
</html>