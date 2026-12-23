<%@ Page Title="Chương học - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="ManageSections.aspx.cs" Inherits="EduOnline.Instructor.ManageSections" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Nội dung khóa học</h1>
            <p class="dash-page-subtitle d-flex align-items-center flex-wrap gap-1">
                <asp:Label ID="lblCourseName" runat="server" CssClass="fw-semibold text-dark" />
                <asp:Label ID="lblStatus" runat="server" CssClass="badge ms-2" />
            </p>
        </div>
        <div class="dash-page-actions">
            <a href="~/Instructor/MyCourses.aspx" runat="server" class="btn btn-outline-secondary d-inline-flex align-items-center gap-2">
                <i class="bi bi-arrow-left"></i>
                <span>Khóa học của tôi</span>
            </a>
        </div>
    </div>

    <div class="mb-4">
        <ul class="nav nav-pills dash-tabs">
            <li class="nav-item"><a class="nav-link active" href='<%= ResolveUrl("~/Instructor/ManageSections.aspx?courseId=" + CourseId) %>'><i class="bi bi-list-nested"></i><span>Chương &amp; bài giảng</span></a></li>
            <li class="nav-item"><a class="nav-link" href='<%= ResolveUrl("~/Instructor/ManageQuizzes.aspx?courseId=" + CourseId) %>'><i class="bi bi-ui-checks-grid"></i><span>Bài kiểm tra</span></a></li>
            <li class="nav-item"><a class="nav-link" href='<%= ResolveUrl("~/Instructor/ManageAssignments.aspx?courseId=" + CourseId) %>'><i class="bi bi-file-earmark-text"></i><span>Bài tập</span></a></li>
        </ul>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <div class="row g-4">
        <!-- Form thêm / sửa chương -->
        <div class="col-lg-4">
            <div class="dash-card dash-form-sticky">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-folder-plus"></i><span><asp:Label ID="lblFormTitle" runat="server" Text="Thêm chương" /></span></h2>
                </div>
                <div class="dash-card-body">
                    <asp:HiddenField ID="hfId" runat="server" Value="0" />
                    <div class="mb-4">
                        <label class="form-label" for="<%= txtName.ClientID %>">Tên chương</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="200"
                            placeholder="Ví dụ: Chương 1: Giới thiệu" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" Display="Dynamic"
                            ValidationGroup="Sec" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập tên chương." />
                    </div>
                    <div class="d-flex gap-2">
                        <asp:Button ID="btnSave" runat="server" Text="Lưu" CssClass="btn btn-primary" ValidationGroup="Sec" OnClick="btnSave_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Hủy" CssClass="btn btn-outline-secondary" Visible="false"
                            CausesValidation="false" OnClick="btnCancel_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Danh sách chương -->
        <div class="col-lg-8">
            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-layers"></i><span>Danh sách chương học</span></h2>
                </div>
                <div class="table-responsive card-table">
                    <table class="table table-hover align-middle modern-table mb-0">
                        <thead>
                            <tr>
                                <th style="width:58px;">#</th>
                                <th>Chương</th>
                                <th>Bài giảng</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptSections" runat="server" OnItemCommand="rptSections_ItemCommand">
                                <ItemTemplate>
                                    <tr>
                                        <td><span class="table-index-pill"><%# Container.ItemIndex + 1 %></span></td>
                                        <td class="fw-semibold text-dark"><%#: Eval("SectionName") %></td>
                                        <td>
                                            <a href='<%# ResolveUrl("~/Instructor/ManageLessons.aspx?sectionId=" + Eval("SectionID")) %>'
                                               class="fw-semibold text-decoration-none"><%# Eval("LessonCount") %> bài giảng</a>
                                            <div class="small text-muted"><i class="bi bi-clock me-1"></i><%#: EduOnline.Helpers.FormatHelper.Duration(Eval("TotalSeconds")) %></div>
                                        </td>
                                        <td class="text-end text-nowrap">
                                            <div class="table-actions">
                                                <asp:LinkButton runat="server" CommandName="up" CommandArgument='<%# Eval("SectionID") %>'
                                                    CssClass="btn btn-sm btn-outline-secondary" ToolTip="Lên">↑</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="down" CommandArgument='<%# Eval("SectionID") %>'
                                                    CssClass="btn btn-sm btn-outline-secondary" ToolTip="Xuống">↓</asp:LinkButton>
                                                <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary" Text="Bài giảng"
                                                    NavigateUrl='<%# "~/Instructor/ManageLessons.aspx?sectionId=" + Eval("SectionID") %>' />
                                                <asp:LinkButton runat="server" CommandName="edit" CommandArgument='<%# Eval("SectionID") %>'
                                                    CssClass="btn btn-sm btn-outline-primary">Sửa tên</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("SectionID") %>'
                                                    OnClientClick="return confirm('Xóa chương này cùng toàn bộ bài giảng và tiến độ học của học viên trong chương?');"
                                                    CssClass="btn btn-sm btn-outline-danger">Xóa</asp:LinkButton>
                                            </div>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
                <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="dash-empty">
                    <div class="dash-empty-icon"><i class="bi bi-folder2-open"></i></div>
                    <div class="fw-semibold text-dark">Khóa học chưa có chương nào</div>
                    <div class="small mt-1">Hãy thêm chương đầu tiên ở khung bên trái.</div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
