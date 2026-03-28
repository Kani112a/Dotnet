<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Loginform1.aspx.cs" Inherits="Student_Registration.Loginform1" MasterPageFile="~/MasterPage.Master" %>

<script runat="server">

    protected void btnlogin_Click(object sender, EventArgs e)
    {

    }
</script>


<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="auto-style2">
            <table align="center" class="auto-style4">
                <tr>
                    <td class="auto-style6">
                        <asp:TextBox ID="txtsrform" runat="server" BorderColor="Black" ForeColor="Black" Width="223px" BackColor="#FFFFCC" Font-Bold="True">Student Registration Form!!
</asp:TextBox>
                        </td>
                    
                </tr>
                <tr>
                    <td class="auto-style8"></td>
                    <td class="auto-style9"></td>
                </tr>
                <tr>
                    <td class="auto-style6">
                        <asp:Label ID="lblusername" runat="server" Text="Username :"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtusername" runat="server" ToolTip="Enter your username"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidatorusername" runat="server" ErrorMessage="Username is required" ForeColor="Red" ControlToValidate="txtusername"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        <asp:Label ID="lblpassword" runat="server" Text="Password :"></asp:Label>
                    </td>
                    <td class="auto-style5">
                        <asp:TextBox ID="txtpassword" runat="server" TextMode="Password" ToolTip="Enter your password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidatorpassword" runat="server" ErrorMessage="Password is Required" ForeColor="Red" ControlToValidate="txtpassword"></asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style6">&nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style6">&nbsp;</td>
                    <td>
            <asp:Button ID="btnlogin" align="center" runat ="server" BackColor="#000099" BorderColor="Black" ForeColor="White" Text="Login" OnClick="btnlogin_Click" BorderStyle="None" Height="30px" Width="80px" />
                        &nbsp;<asp:Button ID="btnnewreg" runat="server" BackColor="#000099" BorderColor="Black" ForeColor="White" Text="New Registration" OnClick="btnnewreg_Click" BorderStyle="None" Height="30px" Width="144px" CausesValidation="false" />
                        </td>
                </tr>
                <tr>
                    <td class="auto-style6">&nbsp;</td>
                    <td>
                        <asp:Label ID="lblmessage" runat="server" ForeColor="Red"></asp:Label>
                    </td>
                </tr>
            </table>
            <br />
        </div>
   </asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">
    <style type="text/css">
    .auto-style2 {
        width: 87%;
    }
</style>
</asp:Content>

