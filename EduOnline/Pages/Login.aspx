<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="EduOnline.Pages.Login" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Đăng nhập - EduOnline</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link href="~/Content/css/site.css" rel="stylesheet" />
    <link href="~/Content/css/auth.css" rel="stylesheet" />
</head>
<body class="auth-page">
    <form id="form1" runat="server">
        <div class="auth-shell">
            <a class="auth-brand" href="~/Pages/Home.aspx" runat="server">
                <span class="auth-brand-mark"><i class="bi bi-mortarboard-fill"></i></span>
                <span>EduOnline</span>
            </a>

            <div class="auth-card">
                <h1>Đăng nhập</h1>
                <p class="auth-card-sub">Tiếp tục hành trình học tập của bạn trên EduOnline.</p>

                <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-danger">
                    <asp:Label ID="lblMessage" runat="server" />
                </asp:Panel>

                <div class="auth-field">
                    <label class="auth-label" for="txtEmail">Email</label>
                    <div class="auth-input-wrap">
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="auth-input" TextMode="Email" MaxLength="150"
                            placeholder="name@example.com" autocomplete="username" aria-label="Email" />
                    </div>
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" Display="Dynamic"
                        CssClass="auth-error" ErrorMessage="Vui lòng nhập email." />
                </div>

                <div class="auth-field">
                    <label class="auth-label" for="txtPassword">Mật khẩu</label>
                    <div class="auth-input-wrap">
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="auth-input" TextMode="Password" MaxLength="100"
                            placeholder="Nhập mật khẩu" autocomplete="current-password" aria-label="Mật khẩu" Style="padding-right:46px;" />
                        <button type="button" class="toggle-eye" id="btnEye" aria-label="Hiện hoặc ẩn mật khẩu" title="Hiện / ẩn mật khẩu">
                            <i class="bi bi-eye" id="eyeIcon"></i>
                        </button>
                    </div>
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword" Display="Dynamic"
                        CssClass="auth-error" ErrorMessage="Vui lòng nhập mật khẩu." />
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Đăng nhập" CssClass="auth-btn" OnClick="btnLogin_Click" />

                <p class="auth-foot">
                    Chưa có tài khoản?
                    <a href="~/Pages/Register.aspx" runat="server">Đăng ký ngay</a>
                </p>
            </div>
        </div>
    </form>

    <script>
        (function () {
            var input = document.getElementById('<%= txtPassword.ClientID %>');
            var btn = document.getElementById('btnEye');
            var icon = document.getElementById('eyeIcon');
            if (!input || !btn) return;
            btn.addEventListener('click', function () {
                var show = input.type === 'password';
                input.type = show ? 'text' : 'password';
                if (icon) icon.className = show ? 'bi bi-eye-slash' : 'bi bi-eye';
                input.focus();
            });
        })();
    </script>
</body>
</html>
