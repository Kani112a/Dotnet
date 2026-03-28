<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Course Registration.aspx.cs" Inherits="Student_Registration.Course_Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 35%;
            height: 130px;
        }
        .auto-style2 {
            width: 212px;
        }
        .auto-style3 {
            width: 212px;
            height: 26px;
        }
        .auto-style4 {
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1" align="center">
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="lblregid" runat="server" Text="RegistrationID"></asp:Label>
                    </td>
                    <td class="auto-style4">
                        <asp:TextBox ID="txtregid" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <asp:Label ID="lblcoursename" runat="server" Text="Course Name"></asp:Label>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlcoursename" runat="server">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <asp:Label ID="lblcourseduration" runat="server" Text="Course Duration"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="txtcourseduration" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3"></td>
                    <td class="auto-style4"></td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <asp:Button ID="btnsubmit" runat="server" Text="Submit" />
                    </td>
                    <td>
                        <asp:Button ID="btnback" runat="server" Text="Back" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
