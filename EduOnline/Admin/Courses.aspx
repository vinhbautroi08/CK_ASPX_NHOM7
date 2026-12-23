<%@ Page Title="Quản lý khóa học - Quản trị" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="EduOnline.Admin.Courses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Duyệt &amp; quản lý khóa học</h1>
            <p class="dash-page-subtitle">Kiểm duyệt nội dung trước khi xuất bản và quản lý toàn bộ khóa học trên hệ thống.</p>
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <!-- Bộ lọc -->
    <asp:Panel ID="pnlFilter" runat="server" DefaultButton="btnFilter" CssClass="dash-filter-card">
        <div class="row g-3 align-items-end">
            <div class="col-sm-6 col-md-3">
                <label class="form-label" for="<%= ddlStatus.ClientID %>"><i class="bi bi-funnel me-1 text-muted"></i>Trạng thái</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select" />
            </div>
            <div class="col-sm-6 col-md-3">
                <label class="form-label" for="<%= ddlCategory.ClientID %>"><i class="bi bi-tag me-1 text-muted"></i>Danh mục</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" />
            </div>
            <div class="col-md-4">
                <label class="form-label" for="<%= txtSearch.ClientID %>"><i class="bi bi-search me-1 text-muted"></i>Tên khóa học / giảng viên</label>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" MaxLength="100" placeholder="Nhập từ khóa tìm kiếm..." />
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnFilter" runat="server" Text="Lọc kết quả" CssClass="btn btn-primary w-100" OnClick="btnFilter_Click" />
            </div>
        </div>
    </asp:Panel>

    <div class="dash-card">
        <div class="dash-card-header">
            <h2 class="dash-card-title"><i class="bi bi-journal-check"></i><span>Danh sách khóa học</span></h2>
            <span class="badge badge-pastel-indigo"><asp:Label ID="lblResult" runat="server" /></span>
        </div>

        <div class="table-responsive card-table">
            <table class="table table-hover align-middle modern-table mb-0">
                <thead>
                    <tr>
                        <th style="width:96px;">Ảnh</th>
                        <th>Khóa học</th>
                        <th>Giảng viên</th>
                        <th>Danh mục</th>
                        <th>Trạng thái</th>
                        <th>Ngày tạo</th>
                        <th class="text-end">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptCourses" runat="server" OnItemCommand="rptCourses_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td><img class="thumb-sm" alt="" src="<%# EduOnline.Helpers.FormatHelper.Thumb(Eval("Thumbnail")) %>" /></td>
                                <td style="min-width:240px;">
                                    <a href='<%# ResolveUrl("~/Pages/CourseDetail.aspx?id=" + Eval("CourseID")) %>' target="_blank"
                                       class="fw-semibold text-decoration-none text-dark d-block mb-1"><%#: Eval("CourseName") %></a>
                                    <div class="small text-muted d-flex align-items-center gap-2">
                                        <span><i class="bi bi-bar-chart me-1"></i><%#: Eval("Level") %></span>
                                        <span>·</span>
                                        <span><i class="bi bi-play-circle me-1"></i><%# Eval("LessonCount") %> bài học</span>
                                    </div>
                                </td>
                                <td class="fw-medium"><%#: Eval("InstructorName") %></td>
                                <td><span class="badge bg-secondary"><%#: Eval("CategoryName") %></span></td>
                                <td><span class='badge <%# EduOnline.Helpers.FormatHelper.StatusClass(Eval("Status")) %>'><%#: EduOnline.Helpers.FormatHelper.StatusText(Eval("Status")) %></span></td>
                                <td class="small text-muted text-nowrap"><%# EduOnline.Helpers.FormatHelper.Date(Eval("CreatedAt")) %></td>
                                <td class="text-end text-nowrap">
                                    <div class="table-actions">
                                        <asp:LinkButton runat="server" CommandName="approve" CommandArgument='<%# Eval("CourseID") %>'
                                            Visible='<%# Eval("Status").ToString() == "Pending" || Eval("Status").ToString() == "Rejected" %>'
                                            CssClass="btn btn-sm btn-success">Duyệt</asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="reject" CommandArgument='<%# Eval("CourseID") %>'
                                            Visible='<%# Eval("Status").ToString() == "Pending" || Eval("Status").ToString() == "Published" %>'
                                            OnClientClick="return confirm('Từ chối / gỡ khóa học này khỏi trang công khai?');"
                                            CssClass="btn btn-sm btn-outline-warning">Từ chối / Gỡ</asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("CourseID") %>'
                                            OnClientClick="return confirm('Xóa vĩnh viễn khóa học này?');"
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
            <div class="dash-empty-icon"><i class="bi bi-journal-x"></i></div>
            <div class="fw-semibold text-dark">Không tìm thấy khóa học</div>
            <div class="small mt-1">Không có khóa học nào phù hợp với bộ lọc hiện tại.</div>
        </asp:Panel>

        <div class="dash-card-footer">
            <nav aria-label="Phân trang">
                <ul class="pagination justify-content-center mb-0">
                    <asp:Repeater ID="rptPager" runat="server">
                        <ItemTemplate>
                            <li class='page-item <%# (bool)Eval("Active") ? "active" : "" %> <%# Eval("Url") == null ? "disabled" : "" %>'>
                                <a class="page-link" href='<%# Eval("Url") ?? "#" %>'><%#: Eval("Text") %></a>
                            </li>
                        </ItemTemplate>
                    </asp:Repeater>
                </ul>
            </nav>
        </div>
    </div>
</asp:Content>
