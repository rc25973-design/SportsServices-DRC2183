<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SportsServiceApp.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Login - Seri Harmoni Sports Services</title>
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
                <asp:Panel ID="pnlLogin" runat="server" CssClass="box" DefaultButton="btnLogin">

                    <svg class="logo" width="48" height="48" viewBox="0 0 48 48" aria-hidden="true">
                        <circle cx="24" cy="24" r="24" fill="#8B1E24" />
                        <g transform="rotate(35 24 24)">
                            <path d="M15 11 H33 L28 29 H20 Z" fill="#FFFFFF" />
                            <path d="M20 31 H28 V33 A4 4 0 0 1 20 33 Z" fill="#C5A059" />
                        </g>
                    </svg>

                    <h1>Welcome back!</h1>
                    <p class="sub">Please enter your details</p>

                    <asp:Label ID="lblMsg" runat="server" Visible="false" role="alert"></asp:Label>

                    <div class="field">
                        <label for="txtUser">Username</label>
                        <asp:TextBox ID="txtUser" runat="server" CssClass="line" MaxLength="50" autocomplete="username"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="txtUser" ErrorMessage="Username is required." CssClass="err" Display="Dynamic" />
                    </div>

                    <div class="field">
                        <label for="txtPass">Password</label>
                        <asp:TextBox ID="txtPass" runat="server" CssClass="line pass" TextMode="Password" ValidateRequestMode="Disabled" autocomplete="current-password"></asp:TextBox>
                        <button type="button" class="eye" id="btnEye" aria-label="Show password" onclick="showPass()">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="M2 12 C5 6.5 8.5 4.5 12 4.5 S19 6.5 22 12 C19 17.5 15.5 19.5 12 19.5 S5 17.5 2 12 Z" />
                                <circle cx="12" cy="12" r="3" />
                                <line class="slash" x1="4" y1="20" x2="20" y2="4" />
                            </svg>
                        </button>
                        <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPass" ErrorMessage="Password is required." CssClass="err" Display="Dynamic" />
                    </div>

                    <div class="row">
                        <asp:CheckBox ID="chkRemember" runat="server" CssClass="remember" Text="Remember for 30 days" />
                        <a href="#" onclick="alert('Please contact the admin to reset your password.'); return false;">Forgot password?</a>
                    </div>

                    <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn" OnClick="btnLogin_Click" />

                    <p class="reg">No account yet? <a href="Register">Register here</a></p>
                    <p class="foot">Seri Harmoni Sports Services &bull; Staff Portal</p>
                </asp:Panel>
            </div>

        </div>
    </form>

    <script>
        function showPass() {
            var txt = document.getElementById('txtPass');
            var eye = document.getElementById('btnEye');
            var show = txt.type === 'password';
            txt.type = show ? 'text' : 'password';
            eye.className = show ? 'eye on' : 'eye';
            eye.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
        }
    </script>
</body>
</html>
