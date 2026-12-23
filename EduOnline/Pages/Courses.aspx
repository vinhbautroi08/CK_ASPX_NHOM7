<%@ Page Title="Khóa học - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="EduOnline.Pages.Courses" %>
<%@ Register Src="~/Controls/CourseGrid.ascx" TagPrefix="edu" TagName="CourseGrid" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="cl-page-head">
        <div class="container">
            <p class="cl-kicker">Thư viện</p>
            <h1 class="cl-sec-title mb-2">Tất cả khóa học</h1>
            <p class="text-muted mb-0">Tìm kiếm và lọc khóa học theo danh mục, trình độ phù hợp với bạn.</p>
        </div>
    </section>

    <div class="container py-5">
        <div class="row g-4">
            <div class="col-lg-3">
                <asp:Panel ID="pnlFilter" runat="server" DefaultButton="btnFilter" CssClass="edu-card p-4 cl-filter-card">
                    <div class="fw-bold mb-3">Bộ lọc</div>

                    <div class="mb-3">
                        <label class="form-label small fw-semibold text-muted" for="<%= txtSearch.ClientID %>">Từ khóa</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" MaxLength="100"
                            placeholder="Tên khóa học, giảng viên..." />
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold text-muted" for="<%= ddlCategory.ClientID %>">Danh mục</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label small fw-semibold text-muted" for="<%= ddlLevel.ClientID %>">Trình độ</label>
                        <asp:DropDownList ID="ddlLevel" runat="server" CssClass="form-select" />
                    </div>
                    <div class="mb-4">
                        <label class="form-label small fw-semibold text-muted" for="<%= ddlSort.ClientID %>">Sắp xếp</label>
                        <asp:DropDownList ID="ddlSort" runat="server" CssClass="form-select" />
                    </div>

                    <asp:Button ID="btnFilter" runat="server" Text="Áp dụng bộ lọc" CssClass="btn btn-primary w-100 mb-2" OnClick="btnFilter_Click" />
                    <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-outline-secondary w-100">Xóa bộ lọc</a>
                </asp:Panel>
            </div>

            <div class="col-lg-9">
                <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4 pb-2 border-bottom">
                    <div class="small text-muted fw-medium">
                        <asp:Label ID="lblResult" runat="server" />
                    </div>
                    <span class="small fw-semibold text-success">Tất cả khóa học đều miễn phí</span>
                </div>

                <edu:CourseGrid ID="cgCourses" runat="server" />

                <nav class="mt-5" aria-label="Phân trang">
                    <ul class="pagination cl-pagination justify-content-center mb-0">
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
    </div>
</asp:Content>
