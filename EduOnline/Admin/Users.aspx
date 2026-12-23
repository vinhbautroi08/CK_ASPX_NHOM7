<%@ Page Title="Người dùng - Quản trị" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="EduOnline.Admin.Users" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Quản lý người dùng</h1>
            <p class="dash-page-subtitle">Phân quyền giảng viên, theo dõi hoạt động và kiểm soát trạng thái tài khoản.</p>
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <asp:Panel ID="pnlFilter" runat="server" DefaultButton="btnFilter" CssClass="dash-filter-card">
        <div class="row g-3 align-items-end">
            <div class="col-sm-6 col-md-3">
                <label class="form-label" for="<%= ddlRole.ClientID %>"><i class="bi bi-person-badge me-1 text-muted"></i>Vai trò</label>
                <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select" />
            </div>
            <div class="col-sm-6 col-md-3">
                <label class="form-label" for="<%= ddlStatus.ClientID %>"><i class="bi bi-funnel me-1 text-muted"></i>Trạng thái</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select" />
            </div>
            <div class="col-md-4">
                <label class="form-label" for="<%= txtSearch.ClientID %>"><i class="bi bi-search me-1 text-muted"></i>Họ tên hoặc email</label>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" MaxLength="100" placeholder="Tìm theo tên hoặc địa chỉ email..." />
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnFilter" runat="server" Text="Lọc kết quả" CssClass="btn btn-primary w-100" OnClick="btnFilter_Click" />
            </div>
        </div>
    </asp:Panel>

    <div class="dash-card">
        <div class="dash-card-header">
            <h2 class="dash-card-title"><i class="bi bi-people"></i><span>Danh sách tài khoản</span></h2>
            <span class="badge badge-pastel-indigo"><asp:Label ID="lblResult" runat="server" /></span>
        </div>

        <div class="table-responsive card-table">
            <table class="table table-hover align-middle modern-table mb-0">
                <thead>
                    <tr>
                        <th>Người dùng</th>
                        <th>Vai trò</th>
                        <th>Hoạt động</th>
                        <th>Ngày tạo</th>
                        <th>Trạng thái</th>
                        <th class="text-end">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td style="min-width:220px;">
                                    <div class="fw-semibold text-dark"><%#: Eval("FullName") %></div>
                                    <div class="small text-muted"><i class="bi bi-envelope me-1"></i><%#: Eval("Email") %></div>
                                </td>
                                <td>
                                    <span class='badge <%# Eval("RoleName").ToString() == "Admin" ? "bg-dark" : (Eval("RoleName").ToString() == "Instructor" ? "bg-primary" : "bg-secondary") %>'>
                                        <%#: EduOnline.Helpers.AuthHelper.GetRoleDisplayName(Eval("RoleName").ToString()) %>
                                    </span>
                                </td>
                                <td class="small">
                                    <%# Eval("RoleName").ToString() == "Instructor" ? Eval("CourseCount") + " khóa học" : (Eval("RoleName").ToString() == "Student" ? Eval("EnrollCount") + " khóa đã đăng ký" : "—") %>
                                </td>
                                <td class="small text-muted text-nowrap"><%#: EduOnline.Helpers.FormatHelper.Date(Eval("CreatedAt")) %></td>
                                <td>
                                    <span class='badge <%# (bool)Eval("Status") ? "bg-success" : "bg-danger" %>'>
                                        <%# (bool)Eval("Status") ? "Hoạt động" : "Đã khóa" %>
                                    </span>
                                </td>
                                <td class="text-end text-nowrap">
                                    <div class="table-actions">
                                        <asp:LinkButton runat="server" CommandName="promote" CommandArgument='<%# Eval("UserID") %>'
                                            Visible='<%# Eval("RoleName").ToString() == "Student" %>'
                                            OnClientClick="return confirm('Cấp quyền Giảng viên cho tài khoản này?');"
                                            CssClass="btn btn-sm btn-outline-primary">Cấp quyền GV</asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="demote" CommandArgument='<%# Eval("UserID") %>'
                                            Visible='<%# Eval("RoleName").ToString() == "Instructor" %>'
                                            OnClientClick="return confirm('Đưa tài khoản này về vai trò Học viên?');"
                                            CssClass="btn btn-sm btn-outline-secondary">Thu hồi quyền GV</asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="lock" CommandArgument='<%# Eval("UserID") %>'
                                            Visible='<%# Eval("RoleName").ToString() != "Admin" && (bool)Eval("Status") %>'
                                            OnClientClick="return confirm('Khóa tài khoản này? Người dùng sẽ bị đăng xuất ở lần thao tác tiếp theo.');"
                                            CssClass="btn btn-sm btn-outline-danger">Khóa</asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="unlock" CommandArgument='<%# Eval("UserID") %>'
                                            Visible='<%# Eval("RoleName").ToString() != "Admin" && !(bool)Eval("Status") %>'
                                            CssClass="btn btn-sm btn-success">Mở khóa</asp:LinkButton>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="dash-empty">
            <div class="dash-empty-icon"><i class="bi bi-person-x"></i></div>
            <div class="fw-semibold text-dark">Không có người dùng phù hợp</div>
            <div class="small mt-1">Thử thay đổi bộ lọc vai trò, trạng thái hoặc từ khóa tìm kiếm.</div>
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
