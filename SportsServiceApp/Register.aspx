<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="SportsServiceApp.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register - Seri Harmoni Sports Services</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="StyleSheetFacilitySession.css" rel="stylesheet" />
    <link href="Content/Site.css?v=3" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server" defaultbutton="btnRegister">

        <nav class="navbar navbar-light navbar-custom mb-5">
            <div class="container">
                <span class="navbar-brand fw-semibold fs-4">SERI HARMONI <span class="fs-6 fw-normal text-muted">| Sports Services</span></span>
            </div>
        </nav>

        <div class="container mb-5">

            <div class="auth-split">
                <div class="auth-art">
                    <img src="Images/sports-login.jpg" alt="" />
                    <div class="auth-art-caption">
                        <p class="auth-art-title">Seri Harmoni Sports Services</p>
                        <p class="mb-0">Courts, sessions, bookings and coaches, managed in one place.</p>
                    </div>
                </div>

                <div class="auth-panel">
                    <h1 class="fw-semibold mb-2">Create Staff Account</h1>
                    <p class="text-muted small mb-4">Register once, then log in with your username and password.</p>

                    <asp:Label ID="lblMessage" runat="server" CssClass="alert d-block rounded-0" Visible="false" role="alert"></asp:Label>

                    <div class="mb-3">
                        <label class="form-label small text-uppercase text-muted" for="<%= txtFullName.ClientID %>">Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" MaxLength="100" autocomplete="name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ErrorMessage="Full name is required." CssClass="text-danger small" Display="Dynamic" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label small text-uppercase text-muted" for="<%= txtUsername.ClientID %>">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" MaxLength="50" autocomplete="username"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" ErrorMessage="Username is required." CssClass="text-danger small" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revUsername" runat="server" ControlToValidate="txtUsername" ValidationExpression="^[A-Za-z0-9._-]{3,50}$"
                            ErrorMessage="Use 3 to 50 letters, numbers, dots, dashes or underscores." CssClass="text-danger small" Display="Dynamic" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label small text-uppercase text-muted" for="<%= txtEmail.ClientID %>">Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" MaxLength="100" autocomplete="email"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="text-danger small" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                            ErrorMessage="Enter a valid email, e.g. name@seriharmoni.my" CssClass="text-danger small" Display="Dynamic" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label small text-uppercase text-muted" for="<%= txtPassword.ClientID %>">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" ValidateRequestMode="Disabled" TextMode="Password" autocomplete="new-password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="text-danger small" Display="Dynamic" />
                        <asp:RegularExpressionValidator ID="revPassword" runat="server" ControlToValidate="txtPassword" ValidationExpression="^[\s\S]{8,100}$"
                            ErrorMessage="Password must be at least 8 characters." CssClass="text-danger small" Display="Dynamic" />
                    </div>

                    <div class="mb-4">
                        <label class="form-label small text-uppercase text-muted" for="<%= txtConfirm.ClientID %>">Confirm Password</label>
                        <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" ValidateRequestMode="Disabled" TextMode="Password" autocomplete="new-password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirm" ErrorMessage="Please type the password again." CssClass="text-danger small" Display="Dynamic" />
                        <asp:CompareValidator ID="cvConfirm" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword"
                            ErrorMessage="Passwords do not match." CssClass="text-danger small" Display="Dynamic" />
                    </div>

                    <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn btn-primary w-100" OnClick="btnRegister_Click" />

                    <p class="small text-muted mt-4 mb-0">
                        Already registered? <a runat="server" href="~/Login">Log in here</a>
                    </p>
                </div>
            </div>
        </div>

        <footer class="text-center py-4 text-muted small border-top">
            &copy; 2026 Seri Harmoni Convention and Leisure Centre Sdn. Bhd. &bull; Sports Services Department
        </footer>
    </form>
</body>
</html>
