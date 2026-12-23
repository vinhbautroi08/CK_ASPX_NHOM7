<%@ Page Title="Chấm bài tập - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="GradeSubmissions.aspx.cs" Inherits="EduOnline.Instructor.GradeSubmissions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Chấm bài tập</h1>
            <p class="dash-page-subtitle">
                <asp:Label ID="lblTitle" runat="server" CssClass="fw-semibold text-dark" /> ·
                Điểm tối đa: <span class="badge badge-pastel-indigo"><asp:Label ID="lblMax" runat="server" /> điểm</span>
            </p>
        </div>
        <div class="dash-page-actions">
            <asp:HyperLink ID="hlBack" runat="server" CssClass="btn btn-outline-secondary" Text="← Danh sách bài tập" />
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <!-- Khung chấm điểm -->
    <asp:Panel ID="pnlGrade" runat="server" Visible="false" CssClass="dash-card mb-4">
        <div class="dash-card-header">
            <h2 class="dash-card-title"><i class="bi bi-pencil-square"></i><span>Bài nộp của <asp:Label ID="lblStudent" runat="server" /></span></h2>
            <div class="small text-muted d-flex align-items-center gap-2">
                <span><i class="bi bi-clock me-1"></i>Nộp lúc <asp:Label ID="lblSubmittedAt" runat="server" /></span>
                <asp:Label ID="lblLate" runat="server" />
            </div>
        </div>
        <div class="dash-card-body">
            <asp:HiddenField ID="hfSubId" runat="server" Value="0" />
            <div class="submission-preview mb-3"><asp:Label ID="lblContent" runat="server" /></div>
            <div class="mb-4">
                <asp:HyperLink ID="hlFile" runat="server" CssClass="btn btn-sm btn-outline-primary" Text="Tải tệp đính kèm" Visible="false" />
            </div>
            <div class="row g-3">
                <div class="col-md-3">
                    <label class="form-label" for="<%= txtScore.ClientID %>">Điểm</label>
                    <asp:TextBox ID="txtScore" runat="server" CssClass="form-control" MaxLength="6" placeholder="0 - 10" />
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtScore" Display="Dynamic"
                        ValidationGroup="Grade" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập điểm." />
                </div>
                <div class="col-md-9">
                    <label class="form-label" for="<%= txtFeedback.ClientID %>">Nhận xét cho học viên</label>
                    <asp:TextBox ID="txtFeedback" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="5000" placeholder="Ghi nhận điểm mạnh và gợi ý cải thiện cho bài làm..." />
                </div>
            </div>
            <div class="d-flex gap-2 mt-4">
                <asp:Button ID="btnGrade" runat="server" Text="Lưu điểm" CssClass="btn btn-primary" ValidationGroup="Grade" OnClick="btnGrade_Click" />
                <asp:Button ID="btnClose" runat="server" Text="Đóng" CssClass="btn btn-outline-secondary" CausesValidation="false" OnClick="btnClose_Click" />
            </div>
        </div>
    </asp:Panel>

    <div class="dash-card">
        <div class="dash-card-header">
            <h2 class="dash-card-title"><i class="bi bi-inbox"></i><span>Danh sách bài nộp</span></h2>
            <div style="min-width:220px;">
                <asp:DropDownList ID="ddlFilter" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true"
                    OnSelectedIndexChanged="ddlFilter_SelectedIndexChanged" />
            </div>
        </div>

        <div class="table-responsive card-table">
            <table class="table table-hover align-middle modern-table mb-0">
                <thead>
                    <tr>
                        <th>Học viên</th>
                        <th>Nộp lúc</th>
                        <th>Tệp</th>
                        <th>Điểm</th>
                        <th class="text-end">Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptSubmissions" runat="server" OnItemCommand="rptSubmissions_ItemCommand">
                        <ItemTemplate>
                            <tr>
                                <td style="min-width:210px;">
                                    <div class="fw-semibold text-dark"><%#: Eval("StudentName") %></div>
                                    <div class="small text-muted"><i class="bi bi-envelope me-1"></i><%#: Eval("StudentEmail") %></div>
                                </td>
                                <td class="small text-muted text-nowrap">
                                    <%#: EduOnline.Helpers.InputHelper.DateTimeText(Eval("SubmittedAt")) %>
                                    <span class='badge bg-danger ms-1 <%# (bool)Eval("IsLate") ? "" : "d-none" %>'>Trễ hạn</span>
                                </td>
                                <td>
                                    <span class='badge <%# string.IsNullOrEmpty(Convert.ToString(Eval("FileURL"))) ? "bg-secondary" : "badge-pastel-info" %>'>
                                        <%# string.IsNullOrEmpty(Convert.ToString(Eval("FileURL"))) ? "Không có" : "Có tệp" %>
                                    </span>
                                </td>
                                <td>
                                    <span class='badge <%# (bool)Eval("IsGraded") ? "bg-success" : "bg-warning text-dark" %>'>
                                        <%# (bool)Eval("IsGraded") ? EduOnline.Helpers.InputHelper.ScoreText(Eval("Score")) + " / " + EduOnline.Helpers.InputHelper.ScoreText(Eval("MaxScore")) : "Chưa chấm" %>
                                    </span>
                                </td>
                                <td class="text-end">
                                    <asp:LinkButton runat="server" CommandName="grade" CommandArgument='<%# Eval("SubmissionID") %>'
                                        CssClass="btn btn-sm btn-primary" CausesValidation="false"><%# (bool)Eval("IsGraded") ? "Xem / chấm lại" : "Chấm điểm" %></asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="dash-empty">
            <div class="dash-empty-icon"><i class="bi bi-inbox"></i></div>
            <div class="fw-semibold text-dark">Chưa có bài nộp nào</div>
            <div class="small mt-1">Các bài nộp của học viên sẽ xuất hiện tại đây.</div>
        </asp:Panel>
    </div>
</asp:Content>
