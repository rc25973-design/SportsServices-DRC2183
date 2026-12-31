<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="SportsServiceApp.Register" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Register - Seri Harmoni Sports Services</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=Playfair+Display:wght@600;700&amp;display=swap" rel="stylesheet" />
    <link href="StyleSheetLogin.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="page">

            <div class="left">
                <%-- Photo by Irish83 on Unsplash (Unsplash License): https://unsplash.com/photos/sxwRpLJTuXc --%>
                <img class="photo" src="Images/sports-login.jpg" alt="" onerror="this.parentNode.className += ' no-img'" />
                <div class="cap">
                    <h2>Seri Harmoni</h2>
                    <p>Courts, sessions, bookings and coaches, managed in one place.</p>
                </div>
                <div class="brand">
                    <img src="Content/auth-court.svg" alt="" />
                    <h2>Seri Harmoni</h2>
                    <p>Sports Services</p>
                </div>
            </div>

            <div class="right">
                <asp:Panel ID="pnlRegister" runat="server" CssClass="box" DefaultButton="btnRegister">

                    <svg class="logo" width="48" height="48" viewBox="0 0 48 48" aria-hidden="true">
                        <circle cx="24" cy="24" r="24" fill="#8B1E24" />
                        <g transform="rotate(35 24 24)">
                            <path d="M15 11 H33 L28 29 H20 Z" fill="#FFFFFF" />
                            <path d="M20 31 H28 V33 A4 4 0 0 1 20 33 Z" fill="#C5A059" />
                        </g>
                    </svg>

                    <h1>Create account</h1>
                    <p class="sub">Please enter your details</p>

                    <asp:Label ID="lblMessage" runat="server" Visible="false" role="alert"></asp:Label>

                    <div class="field">
                        <label for="txtFullName">Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="line" MaxLength="100" autocomplete="name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full name is required." CssClass="err" Display="Dynamic" />
                    </div>

                    <div class="field">
                        <label for="txtUsername">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="line" MaxLength="50" autocomplete="username"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required." CssClass="err" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revUsername" runat="server" ControlToValidate="txtUsername" ValidationExpression="^[A-Za-z0-9._-]{3,50}$"
                            ErrorMessage="Use 3 to 50 letters, numbers, dots, dashes or underscores." CssClass="err" Display="Dynamic" />
                    </div>

                    <div class="field">
                        <label for="txtEmail">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="line" TextMode="Email" MaxLength="100" autocomplete="email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="err" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                            ErrorMessage="Enter a valid email, e.g. name@seriharmoni.my" CssClass="err" Display="Dynamic" />
                    </div>

                    <div class="field">
                        <label for="txtPassword">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="line" ValidateRequestMode="Disabled" TextMode="Password" autocomplete="new-password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="err" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revPassword" runat="server" ControlToValidate="txtPassword" ValidationExpression="^[\s\S]{8,100}$"
                            ErrorMessage="Password must be at least 8 characters." CssClass="err" Display="Dynamic" />
                    </div>

                    <div class="field">
                        <label for="txtConfirm">Confirm Password</label>
                        <asp:TextBox ID="txtConfirm" runat="server" CssClass="line" ValidateRequestMode="Disabled" TextMode="Password" autocomplete="new-password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirm" ErrorMessage="Please type the password again." CssClass="err" Display="Dynamic" />
                        <asp:CompareValidator ID="cvConfirm" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword"
                            ErrorMessage="Passwords do not match." CssClass="err" Display="Dynamic" />
                    </div>

                    <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn" OnClick="btnRegister_Click" />

                    <p class="reg">Already registered? <a href="Login">Log in here</a></p>
                    <p class="foot">Seri Harmoni Sports Services &bull; Staff Portal</p>
                </asp:Panel>
            </div>

        </div>
    </form>
</body>
</html>
