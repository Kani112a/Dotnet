<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="New Registration form.aspx.cs" Inherits="Student_Registration.New_Registration_form"  MasterPageFile="~/MasterPage.Master"%>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

        <div>
            <table class="auto-style3" align ="center">
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lblname" runat="server" Text="Name"></asp:Label>
                    </td>
                    <td class="auto-style5">
                        <asp:TextBox ID="txtname" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidatorname" runat="server"  ControlToValidate="txtname" ErrorMessage="* Enter your name" ForeColor="Red">
                        </asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lbldob" runat="server" Text="DOB"></asp:Label>
                    </td>
                    <td class="auto-style2">
                        <asp:TextBox ID="txtdob" runat="server"></asp:TextBox>
                        &nbsp;&nbsp;&nbsp;
                        <asp:ImageButton ID="ImageButton1" runat="server" Height="20px" ImageUrl="~/Images/Calender.jpg" OnClick="ImageButton1_Click" Width="36px" />
                        <br />
                        <asp:Calendar ID="Calendardob" runat="server" OnSelectionChanged="Calendardob_SelectionChanged"></asp:Calendar>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lblgender" CssClass="form-control" runat="server" Text="Gender"></asp:Label>
                    </td>
                    <td class="auto-style2">
                        <asp:RadioButton ID="RadioMale" runat="server" Text="Male" GroupName="Gender" />
                        <asp:RadioButton ID="RadioFemale" runat="server" Text="Female" GroupName="Gender"/>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lblmobile" runat="server" Text="Mobile"></asp:Label>
                    </td>
                    <td class="auto-style5">
                        <asp:TextBox ID="txtmobile" runat="server" TextMode="Phone" MaxLength="10" ></asp:TextBox>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidatormobile" runat="server" ErrorMessage="Enter 10 digits" ForeColor="Red" Display="Dynamic" ToolTip="phone" ValidationExpression="^\d{10}$" ControlToValidate="txtmobile"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lblregdate" runat="server" Text="RegistrationDate"></asp:Label>
                    </td>
                    <td class="auto-style5">
                        <asp:TextBox ID="txtregdate" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lbladdress" runat="server" Text="Address"></asp:Label>
                    </td>
                    <td class="auto-style7">
                        <asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lblemail" runat="server" Text="Email"></asp:Label>
                    </td>
                    <td class="auto-style9">
                        <asp:TextBox ID="txtemail" runat="server" TextMode="Email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidatoremail" runat="server" ControlToValidate="txtemail" ErrorMessage="* Email is required"  ForeColor="Red">
                        </asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lbldistrictname" runat="server" Text="DistrictName"></asp:Label>
                    </td>
                    <td class="auto-style7">
                        <asp:DropDownList ID="ddldistrictname" runat="server" DataTextField="DistrictName" DataValueField="Districtcode" AutoPostBack="True" OnSelectedIndexChanged="ddldistrictname_SelectedIndexChanged">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lbltalukname" runat="server" Text="TalukName"></asp:Label>
                    </td>
                    <td class="auto-style2">
                        <asp:DropDownList ID="ddltalukname" runat="server" DataTextField="TalukName" DataValueField="Talukcode" AutoPostBack="True">
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lblusername" runat="server" Text="Username"></asp:Label>
                    </td>
                    <td class="auto-style2">
                        <asp:TextBox ID="txtusername" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:Label ID="lblpassword" runat="server" Text="Password"></asp:Label>
                    </td>
                    <td class="auto-style2">
                        <asp:TextBox ID="txtpassword" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        &nbsp;</td>
                    <td class="auto-style2">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        &nbsp;</td>
                    <td class="auto-style2">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4"></td>
                    <td class="auto-style2"></td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        </td>
                    <td class="auto-style5">
                        <asp:Button ID="btnsubmit" runat="server" Text="Submit" OnClick="btnsubmit_Click" />
                        &nbsp;
                        <asp:Button ID="btnback" runat="server" Text="Back" OnClick="btnback_Click" CausesValidation="false" /> <%--OnClientClick="window.history.back(); return false;"--%> 
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style5">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style5">&nbsp;</td>
                </tr>
            </table>
        </div>
   </asp:Content>
<asp:Content ID="Content4" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style3 {
            width: 53%;
        }
        .auto-style4 {
            width: 28%;
        }
    </style>
</asp:Content>
