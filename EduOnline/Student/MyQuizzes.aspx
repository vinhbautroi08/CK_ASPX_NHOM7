<%@ Page Title="Bài kiểm tra - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyQuizzes.aspx.cs" Inherits="EduOnline.Student.MyQuizzes" %>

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
                    <h1 class="stu-page-title">Bài kiểm tra</h1>
                    <p class="stu-page-subtitle">Làm bài trắc nghiệm và xem lại lịch sử điểm số của bạn.</p>
                </div>
                <div class="stu-header-actions">
                    <a href="~/Student/MyAssignments.aspx" runat="server" class="btn btn-outline-primary">
                        <i class="bi bi-journal-text me-1"></i> Bài tập tự luận
                    </a>
                    <a href="~/Student/MyCourses.aspx" runat="server" class="btn btn-outline-secondary">
                        <i class="bi bi-collection-play me-1"></i> Khóa học của tôi
                    </a>
                </div>
            </div>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="stu-banner is-warning">
                <i class="bi bi-exclamation-triangle-fill fs-5"></i>
                <asp:Label ID="lblMessage" runat="server" />
            </asp:Panel>

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="stu-empty">
                <div class="stu-empty-icon"><i class="bi bi-ui-checks-grid"></i></div>
                <h2 class="h5 fw-bold mb-2">Chưa có bài kiểm tra nào</h2>
                <p class="text-muted mb-0">Hiện chưa có bài kiểm tra nào trong các khóa học bạn đã đăng ký.</p>
            </asp:Panel>

            <div class="row g-4">
                <asp:Repeater ID="rptQuizzes" runat="server">
                    <ItemTemplate>
                        <div class="col-12 col-lg-6">
                            <div class="stu-quiz-card">
                                <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                                    <span class="stu-badge stu-badge-indigo">
                                        <i class="bi bi-book"></i> <%#: Eval("CourseName") %>
                                    </span>
                                    <span class='stu-badge stu-badge-amber <%# (int)Eval("InProgressAttemptId") > 0 ? "" : "d-none" %>'>
                                        <i class="bi bi-hourglass-split"></i> Đang làm dở
                                    </span>
                                    <span class='stu-badge stu-badge-mint <%# (int)Eval("InProgressAttemptId") == 0 && Eval("BestPercent") != null && (decimal)Eval("BestPercent") >= (decimal)Eval("PassingScore") ? "" : "d-none" %>'>
                                        <i class="bi bi-check-circle-fill"></i> Đã đạt
                                    </span>
                                </div>

                                <h2 class="h5 fw-bold text-dark mb-1"><%#: Eval("QuizName") %></h2>
                                <p class="text-muted small mb-0"><%#: Eval("Description") %></p>

                                <div class="stu-quiz-specs">
                                    <span class="stu-badge stu-badge-slate">
                                        <i class="bi bi-list-ol"></i> <%# Eval("QuestionCount") %> câu
                                    </span>
                                    <span class="stu-badge stu-badge-slate">
                                        <i class="bi bi-star"></i> <%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("TotalPoints")) %> điểm
                                    </span>
                                    <span class="stu-badge stu-badge-sky">
                                        <i class="bi bi-stopwatch"></i> <%# Eval("DurationMinutes") %> phút
                                    </span>
                                    <span class="stu-badge stu-badge-mint">
                                        <i class="bi bi-flag"></i> Đạt từ <%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("PassingScore")) %>%
                                    </span>
                                </div>

                                <div class="stu-quiz-stats-box">
                                    <span class="text-muted">
                                        <i class="bi bi-arrow-repeat me-1"></i>Đã làm:
                                        <strong class="text-dark"><%# Eval("AttemptCount") %>/<%# Eval("MaxAttempts") %></strong> lượt
                                    </span>
                                    <span class='<%# Eval("BestPercent") == null ? "d-none" : "" %>'>
                                        <span class="text-muted">Cao nhất:</span>
                                        <strong class='<%# Eval("BestPercent") != null && (decimal)Eval("BestPercent") >= (decimal)Eval("PassingScore") ? "text-success" : "text-dark" %>'>
                                            <%# Eval("BestPercent") == null ? "" : ((decimal)Eval("BestPercent")).ToString("0.#") + "%" %>
                                        </strong>
                                    </span>
                                </div>

                                <div class="stu-quiz-actions">
                                    <asp:HyperLink runat="server" CssClass="btn btn-warning" Text="Tiếp tục làm bài →"
                                        Visible='<%# (int)Eval("InProgressAttemptId") > 0 %>'
                                        NavigateUrl='<%# "~/Student/TakeQuiz.aspx?quizId=" + Eval("QuizID") %>' />
                                    <asp:HyperLink runat="server" CssClass="btn btn-primary" Text="Làm bài"
                                        Visible='<%# (int)Eval("InProgressAttemptId") == 0 && (int)Eval("AttemptCount") < (int)Eval("MaxAttempts") %>'
                                        NavigateUrl='<%# "~/Student/TakeQuiz.aspx?quizId=" + Eval("QuizID") %>' />
                                    <asp:HyperLink runat="server" CssClass="btn btn-outline-secondary" Text="Xem kết quả gần nhất"
                                        Visible='<%# (int)Eval("LastAttemptId") > 0 %>'
                                        NavigateUrl='<%# "~/Student/QuizResult.aspx?attemptId=" + Eval("LastAttemptId") %>' />
                                    <asp:Label runat="server" CssClass="stu-badge stu-badge-rose ms-auto" Text="Đã hết lượt làm bài"
                                        Visible='<%# (int)Eval("InProgressAttemptId") == 0 && (int)Eval("AttemptCount") >= (int)Eval("MaxAttempts") %>' />
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>
