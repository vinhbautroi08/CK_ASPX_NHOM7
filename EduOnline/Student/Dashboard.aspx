<%@ Page Title="Bảng điều khiển - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EduOnline.Student.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="~/Content/css/student.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="stu-head">
        <div class="container">
            <div class="d-flex justify-content-between align-items-end flex-wrap gap-3">
                <div>
                    <p class="stu-kicker">Khu vực học viên</p>
                    <h1 class="stu-title mb-1">Xin chào, <asp:Label ID="lblName" runat="server" />!</h1>
                    <p class="text-muted small mb-0">Theo dõi tiến độ học tập, bài kiểm tra và bài tập của bạn.</p>
                </div>
                <div class="d-flex flex-wrap gap-2">
                    <a href="~/Student/MyCourses.aspx" runat="server" class="btn btn-primary btn-sm px-3 py-2">Khóa học của tôi</a>
                    <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-outline-secondary btn-sm px-3 py-2">Bài kiểm tra</a>
                    <a href="~/Student/MyAssignments.aspx" runat="server" class="btn btn-outline-secondary btn-sm px-3 py-2">Bài tập</a>
                    <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-outline-secondary btn-sm px-3 py-2">Khám phá</a>
                </div>
            </div>
        </div>
    </section>

    <div class="container py-4 py-lg-5">
        <!-- 4 KPI cards -->
        <div class="row g-3 mb-4">
            <div class="col-6 col-lg-3">
                <div class="stu-kpi">
                    <div class="stu-kpi-top">
                        <span class="stu-kpi-label">Khóa học đã đăng ký</span>
                        <span class="stu-kpi-ico"><i class="bi bi-collection-play"></i></span>
                    </div>
                    <div class="stu-kpi-val"><asp:Label ID="lblEnrolled" runat="server" /></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="stu-kpi">
                    <div class="stu-kpi-top">
                        <span class="stu-kpi-label">Bài học hoàn thành</span>
                        <span class="stu-kpi-ico is-mint"><i class="bi bi-check2-circle"></i></span>
                    </div>
                    <div class="stu-kpi-val"><asp:Label ID="lblLessonsDone" runat="server" /></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="stu-kpi">
                    <div class="stu-kpi-top">
                        <span class="stu-kpi-label">Bài kiểm tra cần làm</span>
                        <span class="stu-kpi-ico is-violet"><i class="bi bi-ui-checks-grid"></i></span>
                    </div>
                    <div class="stu-kpi-val"><asp:Label ID="lblQuizTodo" runat="server" /></div>
                </div>
            </div>
            <div class="col-6 col-lg-3">
                <div class="stu-kpi">
                    <div class="stu-kpi-top">
                        <span class="stu-kpi-label">Bài tập chưa nộp</span>
                        <span class="stu-kpi-ico is-amber"><i class="bi bi-journal-text"></i></span>
                    </div>
                    <div class="stu-kpi-val"><asp:Label ID="lblAssignTodo" runat="server" /></div>
                </div>
            </div>
        </div>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="edu-card p-5 text-center mb-4">
            <h2 class="h5 fw-bold mb-2">Bạn chưa đăng ký khóa học nào</h2>
            <p class="text-muted small mb-4">Chọn một khóa học miễn phí để bắt đầu hành trình học tập.</p>
            <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-primary px-4">Xem danh sách khóa học</a>
        </asp:Panel>

        <asp:Panel ID="pnlData" runat="server">
            <div class="row g-4">
                <div class="col-lg-7">
                    <div class="edu-card p-4 mb-4">
                        <h2 class="h6 fw-bold mb-3">Tiến độ từng khóa học (%)</h2>
                        <div style="height:260px;"><canvas id="chartProgress"></canvas></div>
                    </div>

                    <div class="edu-card p-4">
                        <h2 class="h6 fw-bold mb-3">Tiếp tục học</h2>
                        <asp:Panel ID="pnlNoContinue" runat="server" Visible="false" CssClass="text-muted small">
                            Bạn đã hoàn thành tất cả khóa học. Chúc mừng!
                        </asp:Panel>
                        <asp:Repeater ID="rptContinue" runat="server">
                            <ItemTemplate>
                                <div class="stu-list-row">
                                    <div class="flex-grow-1 min-w-0">
                                        <div class="fw-semibold text-truncate mb-1"><%#: Eval("CourseName") %></div>
                                        <div class="progress stu-progress mb-1">
                                            <div class="progress-bar" style='width:<%# Eval("ProgressPercent") %>%'></div>
                                        </div>
                                        <div class="small text-muted"><%# Eval("CompletedLessons") %>/<%# Eval("TotalLessons") %> bài · <%# Eval("ProgressPercent") %>%</div>
                                    </div>
                                    <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary text-nowrap" Text="Học tiếp"
                                        NavigateUrl='<%# "~/Student/Learning.aspx?courseId=" + Eval("CourseID") + "&lessonId=" + Eval("NextLessonId") %>' />
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <div class="col-lg-5">
                    <div class="edu-card p-4 mb-4">
                        <h2 class="h6 fw-bold mb-3">Bài kiểm tra sắp tới</h2>
                        <asp:Panel ID="pnlNoQuiz" runat="server" Visible="false" CssClass="text-muted small">
                            Hiện không có bài kiểm tra nào cần làm.
                        </asp:Panel>
                        <asp:Repeater ID="rptQuizzes" runat="server">
                            <ItemTemplate>
                                <div class="stu-list-row">
                                    <div class="min-w-0">
                                        <div class="fw-semibold text-truncate"><%#: Eval("QuizName") %></div>
                                        <div class="small text-muted text-truncate"><%#: Eval("CourseName") %> · <%# Eval("DurationMinutes") %> phút</div>
                                    </div>
                                    <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-secondary text-nowrap" Text="Làm bài"
                                        NavigateUrl='<%# "~/Student/TakeQuiz.aspx?quizId=" + Eval("QuizID") %>' />
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>

                    <div class="edu-card p-4">
                        <h2 class="h6 fw-bold mb-3">Bài tập chưa hoàn thành</h2>
                        <asp:Panel ID="pnlNoAssign" runat="server" Visible="false" CssClass="text-muted small">
                            Bạn không có bài tập nào cần nộp.
                        </asp:Panel>
                        <asp:Repeater ID="rptAssignments" runat="server">
                            <ItemTemplate>
                                <div class="stu-list-row">
                                    <div class="min-w-0">
                                        <div class="fw-semibold text-truncate"><%#: Eval("Title") %></div>
                                        <div class="small text-muted text-truncate"><%#: Eval("CourseName") %> · Hạn: <%# Eval("DueDate") == null ? "không giới hạn" : EduOnline.Helpers.InputHelper.DateTimeText(Eval("DueDate")) %></div>
                                    </div>
                                    <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-secondary text-nowrap" Text="Nộp bài"
                                        NavigateUrl='<%# "~/Student/AssignmentSubmit.aspx?assignmentId=" + Eval("AssignmentID") %>' />
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </asp:Panel>
    </div>

    <asp:Literal ID="litCharts" runat="server" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
    <script src='<%= ResolveUrl("~/Content/js/dashboard.js") %>'></script>
</asp:Content>
