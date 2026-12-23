<%@ Page Title="Bài kiểm tra - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyQuizzes.aspx.cs" Inherits="EduOnline.Student.MyQuizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="~/Content/css/student.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="stu-head">
        <div class="container">
            <div class="d-flex justify-content-between align-items-end flex-wrap gap-3">
                <div>
                    <p class="stu-kicker">Đánh giá</p>
                    <h1 class="stu-title mb-1">Bài kiểm tra</h1>
                    <p class="text-muted small mb-0">Làm trắc nghiệm chấm điểm tức thì và xem lại kết quả.</p>
                </div>
                <div class="d-flex gap-2">
                    <a href="~/Student/MyAssignments.aspx" runat="server" class="btn btn-outline-secondary btn-sm px-3 py-2">Bài tập tự luận</a>
                    <a href="~/Student/MyCourses.aspx" runat="server" class="btn btn-outline-secondary btn-sm px-3 py-2">Khóa học của tôi</a>
                </div>
            </div>
        </div>
    </section>

    <div class="container py-4 py-lg-5">
        <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-warning rounded-3">
            <asp:Label ID="lblMessage" runat="server" />
        </asp:Panel>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="edu-card p-5 text-center text-muted">
            Hiện chưa có bài kiểm tra nào trong các khóa học bạn đã đăng ký.
        </asp:Panel>

        <div class="row g-4">
            <asp:Repeater ID="rptQuizzes" runat="server">
                <ItemTemplate>
                    <div class="col-12 col-lg-6">
                        <div class="edu-card p-4 h-100 d-flex flex-column">
                            <div class="small fw-semibold text-primary mb-1"><%#: Eval("CourseName") %></div>
                            <h2 class="h5 fw-bold mb-2"><%#: Eval("QuizName") %></h2>
                            <p class="text-muted small mb-3"><%#: Eval("Description") %></p>

                            <div class="d-flex flex-wrap gap-3 small text-muted pb-3 mb-3 border-bottom">
                                <span><i class="bi bi-list-ol me-1"></i><%# Eval("QuestionCount") %> câu</span>
                                <span><i class="bi bi-award me-1"></i><%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("TotalPoints")) %> điểm</span>
                                <span><i class="bi bi-clock me-1"></i><%# Eval("DurationMinutes") %> phút</span>
                                <span>Đạt từ <%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("PassingScore")) %>%</span>
                            </div>

                            <div class="small mb-3">
                                Đã làm: <strong><%# Eval("AttemptCount") %>/<%# Eval("MaxAttempts") %></strong> lượt
                                <span class='<%# Eval("BestPercent") == null ? "d-none" : "" %>'> · Điểm cao nhất: <strong class="text-success"><%# Eval("BestPercent") == null ? "" : ((decimal)Eval("BestPercent")).ToString("0.#") + "%" %></strong></span>
                            </div>

                            <div class="mt-auto d-flex flex-wrap align-items-center gap-2">
                                <asp:HyperLink runat="server" CssClass="btn btn-warning btn-sm px-3 py-2" Text="Tiếp tục làm bài"
                                    Visible='<%# (int)Eval("InProgressAttemptId") > 0 %>'
                                    NavigateUrl='<%# "~/Student/TakeQuiz.aspx?quizId=" + Eval("QuizID") %>' />
                                <asp:HyperLink runat="server" CssClass="btn btn-primary btn-sm px-3 py-2" Text="Làm bài"
                                    Visible='<%# (int)Eval("InProgressAttemptId") == 0 && (int)Eval("AttemptCount") < (int)Eval("MaxAttempts") %>'
                                    NavigateUrl='<%# "~/Student/TakeQuiz.aspx?quizId=" + Eval("QuizID") %>' />
                                <asp:HyperLink runat="server" CssClass="btn btn-outline-secondary btn-sm px-3 py-2" Text="Xem kết quả gần nhất"
                                    Visible='<%# (int)Eval("LastAttemptId") > 0 %>'
                                    NavigateUrl='<%# "~/Student/QuizResult.aspx?attemptId=" + Eval("LastAttemptId") %>' />
                                <asp:Label runat="server" CssClass="text-muted small" Text="Đã hết lượt làm bài"
                                    Visible='<%# (int)Eval("InProgressAttemptId") == 0 && (int)Eval("AttemptCount") >= (int)Eval("MaxAttempts") %>' />
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
