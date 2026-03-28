<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Loginredirect.aspx.cs" Inherits="Student_Registration.Loginredirect"  MasterPageFile="~/MasterPage.Master"%>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div>
            <table align="center"  class="auto-style3" >
                <tr>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>Welcome!, <asp:Label ID="lblname" runat="server" Font-Size="Medium"></asp:Label></td>
                </tr>
                <tr>
                    <td>Register Number: <asp:Label ID="lblRegisterID" runat="server" Font-Size="Medium"></asp:Label></td>
                </tr>
                <tr>
                    <td>
            <asp:HyperLink ID="HyperLinkcourseregistration" runat="server" ForeColor="#6600FF" NavigateUrl="~/CourseRegistration.aspx" align="center">Course Registration</asp:HyperLink>
                    </td>
                </tr>
                <tr>
                    <td>
            <asp:HyperLink ID="HyperLinkviewcourseregistered" runat="server" ForeColor="#6600FF" NavigateUrl="~/Gridviewcourseregistered.aspx" align="center">View Course Registered</asp:HyperLink>
                    </td>
                </tr>
                <tr>
                    <td>
            <asp:HyperLink ID="HyperLinklogout" runat="server" ForeColor="#6600FF" NavigateUrl="~/Loginform1.aspx" align="center">Logout</asp:HyperLink>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
</asp:Content>
<asp:Content ID="Content3" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style3 {
            width: 17%;
        }
    </style>
</asp:Content>
