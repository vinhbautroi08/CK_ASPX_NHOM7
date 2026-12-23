<%@ Page Title="Danh mục khóa học - Quản trị" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="EduOnline.Admin.Categories" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Danh mục khóa học</h1>
            <p class="dash-page-subtitle">Tổ chức chủ đề khóa học giúp học viên dễ dàng tìm kiếm và khám phá nội dung.</p>
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <div class="row g-4">
        <!-- Form thêm / sửa -->
        <div class="col-lg-4">
            <div class="dash-card dash-form-sticky">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-folder-plus"></i><span><asp:Label ID="lblFormTitle" runat="server" Text="Thêm danh mục" /></span></h2>
                </div>
                <div class="dash-card-body">
                    <asp:HiddenField ID="hfId" runat="server" Value="0" />
                    <div class="mb-3">
                        <label class="form-label" for="<%= txtName.ClientID %>">Tên danh mục</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" placeholder="Ví dụ: Lập trình Web" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" Display="Dynamic"
                            ValidationGroup="Cat" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập tên danh mục." />
                    </div>
                    <div class="mb-4">
                        <label class="form-label" for="<%= txtDesc.ClientID %>">Mô tả</label>
                        <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" MaxLength="500" placeholder="Mô tả ngắn gọn về nhóm khóa học này..." />
                    </div>
                    <div class="d-flex gap-2">
                        <asp:Button ID="btnSave" runat="server" Text="Lưu" CssClass="btn btn-primary" ValidationGroup="Cat" OnClick="btnSave_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Hủy" CssClass="btn btn-outline-secondary" Visible="false"
                            CausesValidation="false" OnClick="btnCancel_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Danh sách -->
        <div class="col-lg-8">
            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-tags"></i><span>Tất cả danh mục</span></h2>
                    <span class="small text-muted">Hiển thị: đã xuất bản / tổng số khóa học</span>
                </div>
                <div class="table-responsive card-table">
                    <table class="table table-hover align-middle modern-table mb-0">
                        <thead>
                            <tr>
                                <th>Tên danh mục</th>
                                <th>Khóa học</th>
                                <th>Trạng thái</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptCategories" runat="server" OnItemCommand="rptCategories_ItemCommand">
                                <ItemTemplate>
                                    <tr>
                                        <td>
                                            <div class="fw-semibold text-dark"><%#: Eval("CategoryName") %></div>
                                            <div class="small text-muted"><%#: Eval("Description") %></div>
                                        </td>
                                        <td>
                                            <span class="badge badge-pastel-indigo"><%# Eval("PublishedCount") %> / <%# Eval("CourseCount") %></span>
                                        </td>
                                        <td>
                                            <span class='badge <%# (bool)Eval("Status") ? "bg-success" : "bg-secondary" %>'>
                                                <%# (bool)Eval("Status") ? "Đang hiển thị" : "Đã ẩn" %>
                                            </span>
                                        </td>
                                        <td class="text-end text-nowrap">
                                            <div class="table-actions">
                                                <asp:LinkButton runat="server" CommandName="edit" CommandArgument='<%# Eval("CategoryID") %>'
                                                    CssClass="btn btn-sm btn-outline-primary" CausesValidation="false">Sửa</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="hide" CommandArgument='<%# Eval("CategoryID") %>'
                                                    Visible='<%# (bool)Eval("Status") %>'
                                                    CssClass="btn btn-sm btn-outline-secondary" CausesValidation="false">Ẩn</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="show" CommandArgument='<%# Eval("CategoryID") %>'
                                                    Visible='<%# !(bool)Eval("Status") %>'
                                                    CssClass="btn btn-sm btn-outline-success" CausesValidation="false">Hiện</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("CategoryID") %>'
                                                    CssClass="btn btn-sm btn-outline-danger" CausesValidation="false"
                                                    OnClientClick="return confirm('Xóa danh mục này?');">Xóa</asp:LinkButton>
                                            </div>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
                <div class="dash-card-footer">
                    <i class="bi bi-info-circle me-1"></i>Cột "Khóa học": số khóa học đã xuất bản / tổng số khóa học thuộc danh mục.
                </div>
            </div>
        </div>
    </div>
</asp:Content>
