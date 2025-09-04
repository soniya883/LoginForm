<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="LoginForm.Home" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server"><title>Home</title></head>
<body>
<form id="form1" runat="server">
    <h2>Welcome, <asp:Label ID="lblUser" runat="server"></asp:Label></h2>
    <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" />
</form>
</body>
</html>