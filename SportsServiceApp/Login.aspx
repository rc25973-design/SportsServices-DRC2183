<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SportsServiceApp.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Login - Seri Harmoni Sports Services</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=Playfair+Display:wght@600;700&amp;display=swap" rel="stylesheet" />
    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            background: #FFFFFF;
            color: #1A1A1A;
            font-family: 'Inter', 'Segoe UI', sans-serif;
            font-size: 15px;
        }

        a { color: #8B1E24; }

        .page { display: flex; min-height: 100vh; }

        /* Left: picture */
        .left {
            position: relative;
            flex: 0 0 55%;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 48px;
            background: #F4F2EE;
        }

        .photo {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: 50% 8%;
        }

        .cap {
            position: absolute;
            left: 0;
            right: 0;
            bottom: 0;
            padding: 140px 48px 44px;
            background: linear-gradient(to top, rgba(40, 8, 11, 0.92), rgba(40, 8, 11, 0));
            color: #FFFFFF;
        }

        .cap h2 {
            margin: 0 0 8px;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 34px;
            line-height: 1.2;
        }

        .cap p { margin: 0; color: #F0E4DC; }

        /* Shown only when Images/sports-login.jpg is missing */
        .brand {
            display: none;
            width: 100%;
            max-width: 400px;
            text-align: center;
        }

        .brand img { width: 100%; max-height: 60vh; object-fit: cover; }

        .brand h2 {
            margin: 28px 0 8px;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 26px;
        }

        .brand p { margin: 0; color: #5F5B55; }

        .no-img .photo, .no-img .cap { display: none; }
        .no-img .brand { display: block; }

        /* Right: form */
        .right {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 24px;
        }

        .box { width: 100%; max-width: 360px; }

        .logo { display: block; margin: 0 auto 24px; }

        h1 {
            margin: 0 0 8px;
            text-align: center;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 34px;
            font-weight: 700;
        }

        .sub { margin: 0 0 32px; text-align: center; color: #6C6C6C; }

        .msg { display: block; margin-bottom: 20px; padding: 10px 14px; font-size: 14px; }
        .bad { background: #FBECEC; color: #8B1E24; }
        .ok { background: #E9F4EC; color: #1E5B34; }

        .field { position: relative; margin-bottom: 24px; }

        .field label { display: block; font-size: 13px; font-weight: 500; }

        .line {
            width: 100%;
            padding: 10px 0;
            border: 0;
            border-bottom: 1px solid #8C8780;
            border-radius: 0;
            background: transparent;
            color: inherit;
            font: inherit;
            font-size: 16px;
        }

        .line:focus { outline: none; border-bottom-color: #8B1E24; box-shadow: 0 1px 0 #8B1E24; }

        .pass { padding-right: 44px; }
        .pass::-ms-reveal { display: none; }

        .eye {
            position: absolute;
            top: 18px;
            right: 0;
            width: 40px;
            height: 40px;
            padding: 10px;
            border: 0;
            background: none;
            color: #6C6C6C;
            cursor: pointer;
        }

        .eye:hover { color: #8B1E24; }
        .eye .slash { display: none; }
        .eye.on .slash { display: inline; }

        .err { color: #8B1E24; font-size: 13px; }

        .row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 28px;
            font-size: 13px;
        }

        .row input { margin: 0 6px 0 0; vertical-align: -2px; accent-color: #8B1E24; }

        .btn {
            width: 100%;
            padding: 14px;
            border: 0;
            border-radius: 50px;
            background: #8B1E24;
            color: #FFFFFF;
            font: inherit;
            font-weight: 600;
            cursor: pointer;
        }

        .btn:hover { background: #6E161B; }

        a:focus-visible, .btn:focus-visible, .eye:focus-visible { outline: 2px solid #8B1E24; outline-offset: 3px; }

        .reg { margin: 24px 0 0; text-align: center; font-size: 14px; color: #6C6C6C; }
        .foot { margin: 40px 0 0; text-align: center; font-size: 12px; color: #6C6C6C; }

        @media (max-width: 820px) {
            .left { display: none; }
        }
    </style>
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
