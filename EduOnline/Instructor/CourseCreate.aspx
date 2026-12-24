<%@ Page Title="Tạo / sửa khóa học - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="CourseCreate.aspx.cs" Inherits="EduOnline.Instructor.CourseCreate" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title"><asp:Label ID="lblTitle" runat="server" Text="Tạo khóa học mới" /></h1>
            <p class="dash-page-subtitle">Điền thông tin cơ bản và tải ảnh đại diện trước khi thêm chương, bài giảng và gửi duyệt.</p>
        </div>
        <div class="dash-page-actions">
            <a href="~/Instructor/MyCourses.aspx" runat="server" class="btn btn-outline-secondary d-inline-flex align-items-center gap-2">
                <i class="bi bi-arrow-left"></i>
                <span>Quay lại</span>
            </a>
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-danger mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <div class="row g-4">
        <!-- Cột chính: Thông tin khóa học -->
        <asp:Panel ID="pnlCourseDetails" runat="server" CssClass="col-lg-8">
            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-pencil-square"></i><span>Thông tin cơ bản</span></h2>
                </div>
                <div class="dash-card-body">
                    <div class="mb-3">
                        <label class="form-label" for="<%= txtName.ClientID %>">Tên khóa học</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="200" placeholder="Ví dụ: Lập trình ASP.NET Web Forms từ cơ bản đến nâng cao" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" Display="Dynamic"
                            CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập tên khóa học." />
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label" for="<%= ddlCategory.ClientID %>">Danh mục</label>
                            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="<%= ddlLevel.ClientID %>">Trình độ</label>
                            <asp:DropDownList ID="ddlLevel" runat="server" CssClass="form-select" />
                        </div>
                    </div>

                    <div class="mb-0">
                        <label class="form-label" for="<%= txtDescription.ClientID %>">Mô tả khóa học</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="9" MaxLength="5000" placeholder="Mô tả mục tiêu học tập, đối tượng học viên và những kiến thức đạt được sau khóa học..." />
                        <div class="form-text mt-1"><i class="bi bi-info-circle me-1"></i>Từ 20 đến 5000 ký tự.</div>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDescription" Display="Dynamic"
                            CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập mô tả khóa học." />
                    </div>
                </div>
            </div>
        </asp:Panel>

        <!-- Cột phụ: Ảnh đại diện & Xuất bản -->
        <div class="col-lg-4">
            <div class="dash-card mb-4">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-image"></i><span>Ảnh đại diện</span></h2>
                </div>
                <div class="dash-card-body">
                    <div class="mb-3">
                        <label class="form-label" for="<%= fuThumbnail.ClientID %>">Chọn ảnh thumbnail</label>
                        <div class="mb-2">
                            <asp:Image ID="imgThumb" runat="server" CssClass="w-100 rounded-3 border" Style="aspect-ratio:16/9; object-fit:cover;" Visible="false" AlternateText="" />
                        </div>
                        <asp:FileUpload ID="fuThumbnail" runat="server" CssClass="form-control" accept=".jpg,.jpeg,.png,.webp" />
                        <div class="form-text mt-2">Hỗ trợ JPG, PNG hoặc WEBP, tối đa 2 MB. Bỏ trống nếu không muốn thay đổi.</div>
                    </div>
                </div>
            </div>

            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-send-check"></i><span>Lưu &amp; gửi duyệt</span></h2>
                </div>
                <div class="dash-card-body">
                    <p class="small text-muted mb-3">Bạn có thể lưu bản nháp để tiếp tục thêm chương học, bài giảng hoặc gửi ngay để quản trị viên phê duyệt.</p>
                    <div class="d-grid gap-2">
                        <asp:Button ID="btnSaveDraft" runat="server" Text="Lưu bản nháp" CssClass="btn btn-primary" OnClick="btnSaveDraft_Click" />
                        <asp:Button ID="btnSubmit" runat="server" Text="Lưu và gửi duyệt" CssClass="btn btn-success" OnClick="btnSubmit_Click" />
                        <asp:Button ID="btnSaveThumbnail" runat="server" Text="Lưu ảnh mới" CssClass="btn btn-primary" Visible="false" CausesValidation="false" OnClick="btnSaveThumbnail_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
