<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs"
    Inherits="WebApplication2.WebForm1" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Online Event Registration</title>
</head>
<body>
<form id="form1" runat="server">
<div class="box">
      <h2>Online Event Registration</h2>
<table>
<tr>
<td>Name</td>
<td>
<asp:TextBox ID="txtName" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator
ID="rfvName"
runat="server"
ControlToValidate="txtName"
ErrorMessage="Name is required."
ForeColor="Red"
ValidationGroup="Registration" />

</td>
</tr>

<tr>
<td>Email</td>
<td>
<asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
<asp:RequiredFieldValidator
ID="rfvEmail"
runat="server"
ControlToValidate="txtEmail"
ErrorMessage="Email is required."
ForeColor="Red"
ValidationGroup="Registration" />

<asp:RegularExpressionValidator
ID="revEmail"
runat="server"
ControlToValidate="txtEmail"
ValidationExpression="^\S+@\S+\.\S+$"
ErrorMessage="Enter valid Email."
ForeColor="Red"
ValidationGroup="Registration" />

</td>
</tr>

<tr>
<td>Phone</td>
<td>

<asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>

<asp:RequiredFieldValidator
ID="rfvPhone"
runat="server"
ControlToValidate="txtPhone"
ErrorMessage="Phone required."
ForeColor="Red"
ValidationGroup="Registration" />

<asp:RegularExpressionValidator
ID="revPhone"
runat="server"
ControlToValidate="txtPhone"
ValidationExpression="^[0-9]{10}$"
ErrorMessage="Enter 10 digit number."
ForeColor="Red"
ValidationGroup="Registration" />

</td>
</tr>

<tr>
<td>Age</td>
<td>

<asp:TextBox ID="txtAge" runat="server"></asp:TextBox>

<asp:RangeValidator
ID="rvAge"
runat="server"
ControlToValidate="txtAge"
MinimumValue="18"
MaximumValue="60"
Type="Integer"
ErrorMessage="Age must be 18-60."
ForeColor="Red"
ValidationGroup="Registration" />

</td>
</tr>

<tr>
<td>Gender</td>
<td>

<asp:RadioButtonList
ID="rblGender"
runat="server">

<asp:ListItem>Male</asp:ListItem>
<asp:ListItem>Female</asp:ListItem>

</asp:RadioButtonList>

</td>
</tr>

<tr>
<td>Event</td>
<td>

<asp:DropDownList
ID="ddlEvent"
runat="server">

<asp:ListItem>Select Event</asp:ListItem>
<asp:ListItem>Technical Fest</asp:ListItem>
<asp:ListItem>Coding Contest</asp:ListItem>
<asp:ListItem>Workshop</asp:ListItem>
<asp:ListItem>Seminar</asp:ListItem>

</asp:DropDownList>

</td>
</tr>

<tr>
<td>Food Required</td>
<td>

<asp:CheckBox
ID="chkFood"
runat="server"
Text="Yes" />

</td>
</tr>

<tr>
<td></td>
<td>

<asp:Button
ID="btnRegister"
runat="server"
Text="Register"
ValidationGroup="Registration"
OnClick="btnRegister_Click" />
&nbsp;
<asp:Button
ID="btnReset"
runat="server"
Text="Reset"
CausesValidation="False" />

</td>
</tr>

<tr>
<td colspan="2">

<asp:ValidationSummary
ID="ValidationSummary1"
runat="server"
ForeColor="Red"
ValidationGroup="Registration" />

</td>
</tr>

<tr>
<td colspan="2">

<asp:Label
ID="lblMessage"
runat="server"
Font-Bold="True"
ForeColor="Green"></asp:Label>

</td>
</tr>

</table>

</div>

</form>

</body>
</html>
