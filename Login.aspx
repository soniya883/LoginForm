<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LoginForm.Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
</head>
<body>
    <form id="form1" runat="server">
        <div style="width:360px;margin:100px auto;border:1px solid #ddd;padding:20px;border-radius:8px;">
            <h3>Login</h3>
            <asp:ValidationSummary ID="valSummary" runat="server" ForeColor="Red" />
            <asp:Label runat="server" AssociatedControlID="txtUsername" Text="Username"></asp:Label><br />
            <asp:TextBox ID="txtUsername" runat="server" MaxLength="50"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required" Display="Dynamic" ForeColor="Red" /><br /><br />
            <asp:Label runat="server" AssociatedControlID="txtPassword" Text="Password"></asp:Label><br />
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" MaxLength="50"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" Display="Dynamic" ForeColor="Red" /><br /><br />
            <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" />
            <br /><br />
            <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
        </div>
    </form>
</body>
</html>