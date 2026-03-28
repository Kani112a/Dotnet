<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CourseRegistration.aspx.cs" Inherits="Student_Registration.CourseRegistration"  MasterPageFile="~/MasterPage.Master" %>

<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="auto-style3">
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <table align="center" class="auto-style11" >
                <tr>
                    <td class="auto-style9">
                        <asp:Label ID="lblregid" runat="server" Text="RegisterID"></asp:Label>
                    </td>
                    <td aria-disabled="False" class="auto-style12">
                        <br />
                        <asp:TextBox ID="txtregid" runat="server"></asp:TextBox>
                        <br />
                        <asp:Label ID="lblid" runat="server" Text="Your ID is:"></asp:Label>
                        <asp:Label ID="lblRegisterID" runat="server"></asp:Label>
                        <br />
                        <br />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style10">
                        <asp:Label ID="lblcoursename" runat="server" Text="Course Name"></asp:Label>
                    </td>
                    <td class="auto-style13">
                        <asp:DropDownList ID="ddlcoursename" runat="server" Datatextfield="coursename" DataValueField="coursecode" AutoPostBack="True" OnSelectedIndexChanged="ddlcoursename_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style10">
                        <asp:Label ID="lblduration" runat="server" Text="Duration"></asp:Label>
                    </td>
                    <td class="auto-style13">
                        <asp:TextBox ID="txtduration" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style10">
                        <asp:Label ID="lblcourseregistrationdate" runat="server" Text="CourseRegistrationDate"></asp:Label>
                    </td>
                    <td class="auto-style12">
                        <asp:TextBox ID="txtcourseregistrationdate" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style9">
                        &nbsp;</td>
                    <td class="auto-style12">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style10"></td>
                    <td class="auto-style13"></td>
                </tr>
                <tr>
                    <td class="auto-style9">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        </td>
                    <td class="auto-style12">
                        &nbsp;&nbsp;<asp:Button ID="btnsubmit" runat="server" Text="Submit" OnClick="btnsubmit_Click" />
                        &nbsp;<asp:Button ID="btnback" runat="server" Text="Back" OnClick="btnback_Click" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style9">
                        &nbsp;</td>
                    <td class="auto-style12">
                        <asp:Label ID="lblmessage" runat="server" ForeColor="Red" Visible="False"></asp:Label>
                        <asp:Label ID="lblsuccess" runat="server" ForeColor="Red" Visible="False"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
</asp:Content>
<asp:Content ID="Content5" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style3 {
            width: 1227px;
        }
        .auto-style9 {
            width: 143px;
            margin-top: 30px;
        }
        .auto-style10 {
            width: 143px;
        }
        .auto-style11 {
            width: 86%;
        }
        .auto-style12 {
            width: 183px;
        }
        .auto-style13 {
            width: 183px;
            margin-top: 30px;
        }
    </style>
</asp:Content>
