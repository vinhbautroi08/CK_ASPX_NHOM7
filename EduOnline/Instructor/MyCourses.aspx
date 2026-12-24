<%@ Page Title="Khóa học của tôi - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="EduOnline.Instructor.MyCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Khóa học của tôi</h1>
            <p class="dash-page-subtitle">Quản lý nội dung, gửi duyệt và theo dõi trạng thái các khóa học bạn giảng dạy.</p>
        </div>
        <div class="dash-page-actions">
            <a href="~/Instructor/CourseCreate.aspx" runat="server" class="btn btn-primary d-inline-flex align-items-center gap-2">
                <i class="bi bi-plus-circle"></i>
                <span>Tạo khóa học</span>
            </a>
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <div class="dash-card">
        <div class="dash-card-header">
            <h2 class="dash-card-title"><i class="bi bi-collection-play"></i><span>Danh sách khóa học</span></h2>
            <div style="min-width:220px;">
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true"
                    OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged" />
            </div>
        </div>

        <div class="table-responsive card-table">
            <table class="table table-hover align-middle modern-table mb-0">
                <thead>
                    <tr>
                        <th style="width:96px;">Ảnh</th>
                        <th>Khóa học</th>
                        <th>Trạng thái</th>
                        <th>Học viên</th>
                        <th>Cập nhật</th>
                        <th class="text-end">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptCourses" runat="server" OnItemCommand="rptCourses_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td><img class="thumb-sm" alt="" src="<%# EduOnline.Helpers.FormatHelper.Thumb(Eval("Thumbnail")) %>" /></td>
                                <td style="min-width:240px;">
                                    <div class="fw-semibold text-dark mb-1"><%#: Eval("CourseName") %></div>
                                    <div class="small text-muted d-flex align-items-center gap-2">
                                        <span><%#: Eval("CategoryName") %></span>
                                        <span>·</span>
                                        <span><%#: Eval("Level") %></span>
                                    </div>
                                </td>
                                <td><span class='badge <%# EduOnline.Helpers.FormatHelper.StatusClass(Eval("Status")) %>'><%#: EduOnline.Helpers.FormatHelper.StatusText(Eval("Status")) %></span></td>
                                <td>
                                    <span class="badge badge-pastel-indigo"><i class="bi bi-people me-1"></i><%# Eval("StudentCount") %></span>
                                </td>
                                <td class="small text-muted text-nowrap"><%# EduOnline.Helpers.FormatHelper.Date(Eval("UpdatedAt") ?? Eval("CreatedAt")) %></td>
                                <td class="text-end text-nowrap">
                                    <div class="table-actions">
                                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary" Text="Nội dung"
                                            NavigateUrl='<%# "~/Instructor/ManageSections.aspx?courseId=" + Eval("CourseID") %>' />
                                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-secondary" Text="Xem"
                                            NavigateUrl='<%# "~/Pages/CourseDetail.aspx?id=" + Eval("CourseID") %>' Target="_blank" />
                                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-primary" Text="Sửa"
                                            Visible='<%# Eval("Status").ToString() == "Draft" || Eval("Status").ToString() == "Rejected" %>'
                                            NavigateUrl='<%# "~/Instructor/CourseCreate.aspx?id=" + Eval("CourseID") %>' />
                                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-primary" Text="Đổi ảnh"
                                            NavigateUrl='<%# "~/Instructor/CourseCreate.aspx?id=" + Eval("CourseID") + "&image=1" %>' />
                                        <asp:LinkButton runat="server" CommandName="submit" CommandArgument='<%# Eval("CourseID") %>'
                                            Visible='<%# Eval("Status").ToString() == "Draft" || Eval("Status").ToString() == "Rejected" %>'
                                            OnClientClick="return confirm('Gửi khóa học này cho Admin duyệt?');"
                                            CssClass="btn btn-sm btn-success">Gửi duyệt</asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="withdraw" CommandArgument='<%# Eval("CourseID") %>'
                                            Visible='<%# Eval("Status").ToString() == "Pending" %>'
                                            CssClass="btn btn-sm btn-outline-warning">Thu hồi</asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("CourseID") %>'
                                            Visible='<%# Eval("Status").ToString() == "Draft" || Eval("Status").ToString() == "Rejected" %>'
                                            OnClientClick="return confirm('Xóa khóa học này? Hành động không thể hoàn tác.');"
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
            <div class="dash-empty-icon"><i class="bi bi-journal-plus"></i></div>
            <div class="fw-semibold text-dark">Chưa có khóa học nào</div>
            <div class="small mt-1">Bạn chưa có khóa học nào ở trạng thái này. Hãy bắt đầu tạo khóa học đầu tiên.</div>
        </asp:Panel>
    </div>
</asp:Content>
