<%@ Page Title="Đánh giá - Quản trị" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeBehind="Reviews.aspx.cs" Inherits="EduOnline.Admin.Reviews" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Quản lý đánh giá khóa học</h1>
            <p class="dash-page-subtitle">Theo dõi phản hồi, xếp hạng sao và kiểm duyệt nhận xét của học viên.</p>
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <asp:Panel ID="pnlFilter" runat="server" DefaultButton="btnFilter" CssClass="dash-filter-card">
        <div class="row g-3 align-items-end">
            <div class="col-sm-4 col-md-3">
                <label class="form-label" for="<%= ddlRating.ClientID %>"><i class="bi bi-star me-1 text-muted"></i>Số sao</label>
                <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-select" />
            </div>
            <div class="col-sm-8 col-md-7">
                <label class="form-label" for="<%= txtSearch.ClientID %>"><i class="bi bi-search me-1 text-muted"></i>Tên khóa học, học viên hoặc nội dung nhận xét</label>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" MaxLength="100" placeholder="Nhập từ khóa tìm kiếm..." />
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnFilter" runat="server" Text="Lọc kết quả" CssClass="btn btn-primary w-100" OnClick="btnFilter_Click" />
            </div>
        </div>
    </asp:Panel>

    <div class="dash-card">
        <div class="dash-card-header">
            <h2 class="dash-card-title"><i class="bi bi-chat-square-quote"></i><span>Danh sách đánh giá</span></h2>
            <span class="badge badge-pastel-indigo"><asp:Label ID="lblResult" runat="server" /></span>
        </div>

        <div class="table-responsive card-table">
            <table class="table table-hover align-middle modern-table mb-0">
                <thead>
                    <tr>
                        <th>Khóa học</th>
                        <th>Học viên</th>
                        <th>Đánh giá</th>
                        <th>Ngày</th>
                        <th class="text-end">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptReviews" runat="server" OnItemCommand="rptReviews_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td style="min-width:190px;" class="fw-semibold text-dark"><%#: Eval("CourseName") %></td>
                                <td class="text-nowrap"><%#: Eval("StudentName") %></td>
                                <td style="min-width:250px;">
                                    <div class="mb-1">
                                        <span class="rating"><%# new string('★', (int)Eval("Rating")) + new string('☆', 5 - (int)Eval("Rating")) %></span>
                                        <span class="small fw-semibold text-muted ms-1"><%# Eval("Rating") %>/5</span>
                                    </div>
                                    <div class="small pre-line text-secondary"><%#: Eval("Comment") %></div>
                                </td>
                                <td class="small text-muted text-nowrap"><%#: EduOnline.Helpers.FormatHelper.Date(Eval("CreatedAt")) %></td>
                                <td class="text-end">
                                    <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("ReviewID") %>'
                                        OnClientClick="return confirm('Xóa đánh giá này?');"
                                        CssClass="btn btn-sm btn-outline-danger">Xóa</asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="dash-empty">
            <div class="dash-empty-icon"><i class="bi bi-chat-square-dots"></i></div>
            <div class="fw-semibold text-dark">Không có đánh giá nào</div>
            <div class="small mt-1">Không tìm thấy đánh giá nào phù hợp với bộ lọc hiện tại.</div>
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
