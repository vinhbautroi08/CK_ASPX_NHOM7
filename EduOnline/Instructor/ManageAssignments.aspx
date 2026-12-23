<%@ Page Title="Bài tập - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="ManageAssignments.aspx.cs" Inherits="EduOnline.Instructor.ManageAssignments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Bài tập tự luận</h1>
            <p class="dash-page-subtitle">Khóa học: <asp:Label ID="lblCourseName" runat="server" CssClass="fw-semibold text-dark" /></p>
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
            <li class="nav-item"><a class="nav-link" href='<%= ResolveUrl("~/Instructor/ManageSections.aspx?courseId=" + CourseId) %>'><i class="bi bi-list-nested"></i><span>Chương &amp; bài giảng</span></a></li>
            <li class="nav-item"><a class="nav-link" href='<%= ResolveUrl("~/Instructor/ManageQuizzes.aspx?courseId=" + CourseId) %>'><i class="bi bi-ui-checks-grid"></i><span>Bài kiểm tra</span></a></li>
            <li class="nav-item"><a class="nav-link active" href='<%= ResolveUrl("~/Instructor/ManageAssignments.aspx?courseId=" + CourseId) %>'><i class="bi bi-file-earmark-text"></i><span>Bài tập</span></a></li>
        </ul>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <div class="row g-4">
        <div class="col-lg-4">
            <div class="dash-card dash-form-sticky">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-file-earmark-plus"></i><span><asp:Label ID="lblFormTitle" runat="server" Text="Tạo bài tập" /></span></h2>
                </div>
                <div class="dash-card-body">
                    <asp:HiddenField ID="hfId" runat="server" Value="0" />
                    <div class="mb-3">
                        <label class="form-label" for="<%= txtTitle.ClientID %>">Tiêu đề</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200" placeholder="Ví dụ: Bài tập thực hành tuần 1" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTitle" Display="Dynamic"
                            ValidationGroup="Asg" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập tiêu đề." />
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="<%= txtDescription.ClientID %>">Yêu cầu bài tập</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="6" MaxLength="10000" placeholder="Mô tả chi tiết yêu cầu và tiêu chí chấm điểm..." />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDescription" Display="Dynamic"
                            ValidationGroup="Asg" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập yêu cầu bài tập." />
                    </div>
                    <div class="row g-3 mb-4">
                        <div class="col-7">
                            <label class="form-label small" for="<%= txtDue.ClientID %>">Hạn nộp (trống = không giới hạn)</label>
                            <asp:TextBox ID="txtDue" runat="server" CssClass="form-control" TextMode="DateTimeLocal" />
                        </div>
                        <div class="col-5">
                            <label class="form-label small" for="<%= txtMaxScore.ClientID %>">Điểm tối đa</label>
                            <asp:TextBox ID="txtMaxScore" runat="server" CssClass="form-control" MaxLength="6" Text="10" />
                        </div>
                    </div>
                    <div class="d-flex gap-2">
                        <asp:Button ID="btnSave" runat="server" Text="Lưu" CssClass="btn btn-primary" ValidationGroup="Asg" OnClick="btnSave_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Hủy" CssClass="btn btn-outline-secondary" Visible="false"
                            CausesValidation="false" OnClick="btnCancel_Click" />
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-8">
            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-journal-text"></i><span>Danh sách bài tập</span></h2>
                </div>
                <div class="table-responsive card-table">
                    <table class="table table-hover align-middle modern-table mb-0">
                        <thead>
                            <tr>
                                <th>Bài tập</th>
                                <th>Hạn nộp</th>
                                <th>Điểm tối đa</th>
                                <th>Bài nộp</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptAssignments" runat="server" OnItemCommand="rptAssignments_ItemCommand">
                                <ItemTemplate>
                                    <tr>
                                        <td style="min-width:170px;" class="fw-semibold text-dark"><%#: Eval("Title") %></td>
                                        <td class="small text-muted text-nowrap">
                                            <i class="bi bi-calendar-event me-1"></i><%# Eval("DueDate") == null ? "Không giới hạn" : EduOnline.Helpers.InputHelper.DateTimeText(Eval("DueDate")) %>
                                        </td>
                                        <td><span class="badge badge-pastel-indigo"><%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("MaxScore")) %> đ</span></td>
                                        <td>
                                            <span class="fw-semibold text-dark"><%# Eval("SubmissionCount") %></span>
                                            <span class="small text-muted">(<%# Eval("UngradedCount") %> chưa chấm)</span>
                                        </td>
                                        <td class="text-end text-nowrap">
                                            <div class="table-actions">
                                                <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary" Text="Chấm bài"
                                                    NavigateUrl='<%# "~/Instructor/GradeSubmissions.aspx?assignmentId=" + Eval("AssignmentID") %>' />
                                                <asp:LinkButton runat="server" CommandName="edit" CommandArgument='<%# Eval("AssignmentID") %>'
                                                    CssClass="btn btn-sm btn-outline-primary">Sửa</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("AssignmentID") %>'
                                                    OnClientClick="return confirm('Xóa bài tập này?');"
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
                    <div class="dash-empty-icon"><i class="bi bi-file-earmark-x"></i></div>
                    <div class="fw-semibold text-dark">Khóa học chưa có bài tập nào</div>
                    <div class="small mt-1">Tạo bài tập tự luận mới ở khung bên trái.</div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
