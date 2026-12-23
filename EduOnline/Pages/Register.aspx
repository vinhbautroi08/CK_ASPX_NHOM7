<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="EduOnline.Pages.Register" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Đăng ký - EduOnline</title>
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
                <h1>Tạo tài khoản</h1>
                <p class="auth-card-sub">Tất cả khóa học trên EduOnline đều miễn phí.</p>

                <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-danger">
                    <asp:Label ID="lblMessage" runat="server" />
                </asp:Panel>

                <div class="auth-field">
                    <label class="auth-label" for="txtFullName">Họ và tên</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="auth-input" MaxLength="100"
                        placeholder="Nguyễn Văn A" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtFullName" Display="Dynamic"
                        CssClass="auth-error" ErrorMessage="Vui lòng nhập họ tên." />
                </div>

                <div class="auth-field">
                    <label class="auth-label" for="txtEmail">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="auth-input" TextMode="Email" MaxLength="150"
                        placeholder="name@example.com" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" Display="Dynamic"
                        CssClass="auth-error" ErrorMessage="Vui lòng nhập email." />
                    <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" Display="Dynamic"
                        CssClass="auth-error" ErrorMessage="Email không hợp lệ."
                        ValidationExpression="^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$" />
                </div>

                <div class="auth-field">
                    <label class="auth-label" for="txtPhone">Số điện thoại (không bắt buộc)</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="auth-input" MaxLength="15"
                        placeholder="09xx xxx xxx" />
                </div>

                <div class="auth-field">
                    <label class="auth-label" for="txtPassword">Mật khẩu</label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="auth-input" TextMode="Password" MaxLength="100"
                        placeholder="Tối thiểu 8 ký tự" />
                    <div class="auth-hint">Ít nhất 8 ký tự, gồm chữ cái và chữ số.</div>
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword" Display="Dynamic"
                        CssClass="auth-error" ErrorMessage="Vui lòng nhập mật khẩu." />
                </div>

                <div class="auth-field">
                    <label class="auth-label" for="txtConfirm">Nhập lại mật khẩu</label>
                    <asp:TextBox ID="txtConfirm" runat="server" CssClass="auth-input" TextMode="Password" MaxLength="100"
                        placeholder="Nhập lại mật khẩu" />
                    <asp:CompareValidator runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtPassword"
                        Display="Dynamic" CssClass="auth-error" ErrorMessage="Mật khẩu xác nhận không khớp." />
                </div>

                <asp:Button ID="btnRegister" runat="server" Text="Đăng ký" CssClass="auth-btn"
                    OnClick="btnRegister_Click" />

                <p class="auth-foot">
                    Đã có tài khoản?
                    <a href="~/Pages/Login.aspx" runat="server">Đăng nhập</a>
                </p>
            </div>
        </div>
    </form>
</body>
</html>
