<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="EduOnline.Pages.Profile" %>

<!DOCTYPE html>
<html lang="vi">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Hồ sơ cá nhân - EduOnline</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link href="~/Content/css/site.css" rel="stylesheet" />
</head>
<body style="background:var(--bg-soft);">
    <form id="form1" runat="server">
        <header class="cl-nav mb-4">
            <div class="container d-flex justify-content-between align-items-center" style="max-width:780px;">
                <a class="cl-brand" href="~/Pages/Home.aspx" runat="server">
                    <span class="cl-brand-mark"><i class="bi bi-mortarboard-fill"></i></span>
                    <span>EduOnline</span>
                </a>
                <asp:HyperLink ID="hlHome" runat="server" CssClass="btn btn-outline-secondary btn-sm px-3" Text="← Về trang của tôi" />
            </div>
        </header>

        <div class="container pb-5" style="max-width:780px;">
            <div class="edu-card p-4 mb-4 d-flex align-items-center gap-3 flex-wrap">
                <div class="cl-profile-avatar">
                    <i class="bi bi-person-fill"></i>
                </div>
                <div class="flex-grow-1 min-w-0">
                    <h1 class="h4 fw-bold mb-1">Hồ sơ cá nhân</h1>
                    <div class="small text-muted">
                        <asp:Label ID="lblEmail" runat="server" />
                        <span class="mx-2">·</span>
                        <span class="fw-semibold text-primary"><asp:Label ID="lblRole" runat="server" /></span>
                    </div>
                </div>
            </div>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success rounded-3">
                <asp:Label ID="lblMessage" runat="server" />
            </asp:Panel>

            <div class="edu-card p-4 mb-4">
                <h2 class="h6 fw-bold mb-3 pb-2 border-bottom">Thông tin tài khoản</h2>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label small fw-semibold" for="txtFullName">Họ và tên</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" MaxLength="100" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtFullName" Display="Dynamic"
                            ValidationGroup="Info" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập họ tên." />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label small fw-semibold" for="txtPhone">Số điện thoại</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" MaxLength="15" placeholder="Không bắt buộc" />
                    </div>
                </div>
                <div class="mt-4 d-flex justify-content-end">
                    <asp:Button ID="btnSaveInfo" runat="server" Text="Lưu thay đổi" CssClass="btn btn-primary px-4"
                        ValidationGroup="Info" OnClick="btnSaveInfo_Click" />
                </div>
            </div>

            <div class="edu-card p-4">
                <h2 class="h6 fw-bold mb-3 pb-2 border-bottom">Đổi mật khẩu</h2>
                <div class="mb-3">
                    <label class="form-label small fw-semibold" for="txtOldPassword">Mật khẩu hiện tại</label>
                    <asp:TextBox ID="txtOldPassword" runat="server" CssClass="form-control" TextMode="Password" MaxLength="100" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtOldPassword" Display="Dynamic"
                        ValidationGroup="Pwd" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập mật khẩu hiện tại." />
                </div>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label small fw-semibold" for="txtNewPassword">Mật khẩu mới</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" MaxLength="100" />
                        <div class="form-text">Ít nhất 8 ký tự, gồm chữ cái và chữ số.</div>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNewPassword" Display="Dynamic"
                            ValidationGroup="Pwd" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập mật khẩu mới." />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label small fw-semibold" for="txtConfirmPassword">Nhập lại mật khẩu mới</label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" MaxLength="100" />
                        <asp:CompareValidator runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword"
                            Display="Dynamic" ValidationGroup="Pwd" CssClass="text-danger small mt-1 d-block"
                            ErrorMessage="Mật khẩu xác nhận không khớp." />
                    </div>
                </div>
                <div class="mt-4 d-flex justify-content-end">
                    <asp:Button ID="btnChangePassword" runat="server" Text="Đổi mật khẩu" CssClass="btn btn-primary px-4"
                        ValidationGroup="Pwd" OnClick="btnChangePassword_Click" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
