<%@ Page Title="Bài tập - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyAssignments.aspx.cs" Inherits="EduOnline.Student.MyAssignments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="~/Content/css/student.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="stu-head">
        <div class="container">
            <div class="d-flex justify-content-between align-items-end flex-wrap gap-3">
                <div>
                    <p class="stu-kicker">Đánh giá</p>
                    <h1 class="stu-title mb-1">Bài tập tự luận</h1>
                    <p class="text-muted small mb-0">Theo dõi hạn nộp và trạng thái chấm bài của bạn.</p>
                </div>
                <div class="d-flex gap-2">
                    <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-outline-secondary btn-sm px-3 py-2">Bài kiểm tra</a>
                    <a href="~/Student/MyCourses.aspx" runat="server" class="btn btn-outline-secondary btn-sm px-3 py-2">Khóa học của tôi</a>
                </div>
            </div>
        </div>
    </section>

    <div class="container py-4 py-lg-5">
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="edu-card p-5 text-center text-muted">
            Hiện chưa có bài tập nào trong các khóa học bạn đã đăng ký.
        </asp:Panel>

        <div class="edu-card overflow-hidden">
            <div class="table-responsive">
                <table class="table table-hover stu-table align-middle mb-0">
                    <thead>
                        <tr><th>Bài tập</th><th>Khóa học</th><th>Hạn nộp</th><th>Trạng thái</th><th class="text-end">Thao tác</th></tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptAssignments" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td style="min-width:180px;" class="fw-semibold"><%#: Eval("Title") %></td>
                                    <td class="small text-muted"><%#: Eval("CourseName") %></td>
                                    <td class="small text-muted"><%# Eval("DueDate") == null ? "Không giới hạn" : EduOnline.Helpers.InputHelper.DateTimeText(Eval("DueDate")) %></td>
                                    <td>
                                        <span class='stu-badge <%# Eval("MyGradedAt") != null ? "stu-badge-done" : ((int)Eval("MySubmissionId") > 0 ? "stu-badge-submit" : ((bool)Eval("IsOverdue") ? "stu-badge-overdue" : "stu-badge-pending")) %>'>
                                            <%# Eval("MyGradedAt") != null
                                                ? "Đã chấm: " + EduOnline.Helpers.InputHelper.ScoreText(Eval("MyScore")) + "/" + EduOnline.Helpers.InputHelper.ScoreText(Eval("MaxScore"))
                                                : ((int)Eval("MySubmissionId") > 0 ? "Đã nộp (chờ chấm)" : ((bool)Eval("IsOverdue") ? "Quá hạn" : "Chưa nộp")) %>
                                        </span>
                                    </td>
                                    <td class="text-end">
                                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary px-3"
                                            Text='<%# Eval("MyGradedAt") != null || ((int)Eval("MySubmissionId") == 0 && (bool)Eval("IsOverdue")) ? "Xem" : ((int)Eval("MySubmissionId") > 0 ? "Xem / nộp lại" : "Nộp bài") %>'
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
</asp:Content>
