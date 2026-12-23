<%@ Page Title="Bài tập - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyAssignments.aspx.cs" Inherits="EduOnline.Student.MyAssignments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link href='<%= ResolveUrl("~/Content/css/student.css") %>' rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="stu-page">
        <div class="container py-4 py-lg-5">
            <!-- Header -->
            <div class="stu-page-header">
                <div>
                    <a href="~/Student/Dashboard.aspx" runat="server" class="stu-back-link mb-2">
                        <i class="bi bi-arrow-left"></i> Bảng điều khiển
                    </a>
                    <h1 class="stu-page-title">Bài tập tự luận</h1>
                    <p class="stu-page-subtitle">Theo dõi hạn nộp, trạng thái chấm điểm và gửi bài làm của bạn.</p>
                </div>
                <div class="stu-header-actions">
                    <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-outline-primary">
                        <i class="bi bi-ui-checks-grid me-1"></i> Bài kiểm tra
                    </a>
                    <a href="~/Student/MyCourses.aspx" runat="server" class="btn btn-outline-secondary">
                        <i class="bi bi-collection-play me-1"></i> Khóa học của tôi
                    </a>
                </div>
            </div>

            <!-- Empty State -->
            <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="stu-empty mb-4">
                <div class="stu-empty-icon"><i class="bi bi-journal-check"></i></div>
                <h2 class="h5 fw-bold mb-2">Chưa có bài tập nào</h2>
                <p class="text-muted mb-0">Hiện chưa có bài tập nào trong các khóa học bạn đã đăng ký.</p>
            </asp:Panel>

            <!-- Assignments Table Card -->
            <div class="stu-table-card">
                <div class="table-responsive">
                    <table class="table table-hover stu-table align-middle mb-0">
                        <thead>
                            <tr>
                                <th><i class="bi bi-journal-text me-1"></i>Bài tập</th>
                                <th><i class="bi bi-book me-1"></i>Khóa học</th>
                                <th><i class="bi bi-calendar-event me-1"></i>Hạn nộp</th>
                                <th><i class="bi bi-patch-check me-1"></i>Trạng thái</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptAssignments" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td style="min-width:200px;">
                                            <div class="fw-semibold text-dark"><%#: Eval("Title") %></div>
                                        </td>
                                        <td>
                                            <span class="stu-badge stu-badge-indigo"><%#: Eval("CourseName") %></span>
                                        </td>
                                        <td class="small text-muted text-nowrap">
                                            <i class="bi bi-clock me-1"></i><%# Eval("DueDate") == null ? "Không giới hạn" : EduOnline.Helpers.InputHelper.DateTimeText(Eval("DueDate")) %>
                                        </td>
                                        <td class="stu-badge-wrap">
                                            <span class='badge <%# Eval("MyGradedAt") != null ? "bg-success" : ((int)Eval("MySubmissionId") > 0 ? "bg-primary" : ((bool)Eval("IsOverdue") ? "bg-danger" : "bg-secondary")) %>'>
                                                <%# Eval("MyGradedAt") != null
                                                    ? "Đã chấm: " + EduOnline.Helpers.InputHelper.ScoreText(Eval("MyScore")) + "/" + EduOnline.Helpers.InputHelper.ScoreText(Eval("MaxScore"))
                                                    : ((int)Eval("MySubmissionId") > 0 ? "Đã nộp (chờ chấm)" : ((bool)Eval("IsOverdue") ? "Quá hạn" : "Chưa nộp")) %>
                                            </span>
                                        </td>
                                        <td class="text-end text-nowrap">
                                            <asp:HyperLink runat="server"
                                                CssClass='<%# Eval("MyGradedAt") != null || ((int)Eval("MySubmissionId") == 0 && (bool)Eval("IsOverdue")) ? "btn btn-sm btn-outline-secondary" : "btn btn-sm btn-primary" %>'
                                                Text='<%# Eval("MyGradedAt") != null || ((int)Eval("MySubmissionId") == 0 && (bool)Eval("IsOverdue")) ? "Xem chi tiết" : ((int)Eval("MySubmissionId") > 0 ? "Xem / nộp lại" : "Nộp bài") %>'
                                                NavigateUrl='<%# "~/Student/AssignmentSubmit.aspx?assignmentId=" + Eval("AssignmentID") %>' />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
