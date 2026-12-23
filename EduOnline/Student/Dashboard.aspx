<%@ Page Title="Bảng điều khiển - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EduOnline.Student.Dashboard" %>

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
                    <div class="stu-greeting-chip">
                        <i class="bi bi-mortarboard-fill"></i> Không gian học tập
                    </div>
                    <h1 class="stu-page-title">Xin chào, <asp:Label ID="lblName" runat="server" />!</h1>
                    <p class="stu-page-subtitle">Theo dõi tiến độ học tập, bài kiểm tra và bài tập sắp tới của bạn.</p>
                </div>
                <div class="stu-header-actions">
                    <a href="~/Student/MyCourses.aspx" runat="server" class="btn btn-primary">
                        <i class="bi bi-collection-play me-1"></i> Khóa học của tôi
                    </a>
                    <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-outline-primary">
                        <i class="bi bi-ui-checks-grid me-1"></i> Bài kiểm tra
                    </a>
                    <a href="~/Student/MyAssignments.aspx" runat="server" class="btn btn-outline-primary">
                        <i class="bi bi-journal-text me-1"></i> Bài tập
                    </a>
                    <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-outline-secondary">
                        <i class="bi bi-compass me-1"></i> Khám phá
                    </a>
                </div>
            </div>

            <!-- KPI Stat Cards -->
            <div class="row g-3 mb-4">
                <div class="col-6 col-lg-3">
                    <div class="stu-kpi-card">
                        <div class="stu-kpi-icon is-indigo">
                            <i class="bi bi-book-half"></i>
                        </div>
                        <div class="stu-kpi-body">
                            <div class="stu-kpi-label">Khóa học đã đăng ký</div>
                            <div class="stu-kpi-value"><asp:Label ID="lblEnrolled" runat="server" /></div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="stu-kpi-card">
                        <div class="stu-kpi-icon is-mint">
                            <i class="bi bi-check2-circle"></i>
                        </div>
                        <div class="stu-kpi-body">
                            <div class="stu-kpi-label">Bài học đã hoàn thành</div>
                            <div class="stu-kpi-value"><asp:Label ID="lblLessonsDone" runat="server" /></div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="stu-kpi-card">
                        <div class="stu-kpi-icon is-amber">
                            <i class="bi bi-clock-history"></i>
                        </div>
                        <div class="stu-kpi-body">
                            <div class="stu-kpi-label">Bài kiểm tra cần làm</div>
                            <div class="stu-kpi-value"><asp:Label ID="lblQuizTodo" runat="server" /></div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-lg-3">
                    <div class="stu-kpi-card">
                        <div class="stu-kpi-icon is-rose">
                            <i class="bi bi-file-earmark-arrow-up"></i>
                        </div>
                        <div class="stu-kpi-body">
                            <div class="stu-kpi-label">Bài tập chưa nộp</div>
                            <div class="stu-kpi-value"><asp:Label ID="lblAssignTodo" runat="server" /></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Empty State -->
            <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="stu-empty mb-4">
                <div class="stu-empty-icon"><i class="bi bi-journal-plus"></i></div>
                <h2 class="h5 fw-bold mb-2">Bạn chưa đăng ký khóa học nào</h2>
                <p class="text-muted mb-4">Chọn một khóa học miễn phí để bắt đầu hành trình học tập ngay hôm nay.</p>
                <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-primary px-4">
                    <i class="bi bi-search me-1"></i> Xem danh sách khóa học
                </a>
            </asp:Panel>

            <!-- Main Content -->
            <asp:Panel ID="pnlData" runat="server">
                <div class="row g-4">
                    <div class="col-lg-7">
                        <!-- Progress Chart -->
                        <div class="stu-card p-4 mb-4">
                            <div class="stu-section-heading">
                                <h2 class="stu-section-title">
                                    <i class="bi bi-bar-chart-line-fill"></i> Tiến độ từng khóa học (%)
                                </h2>
                                <span class="stu-badge stu-badge-indigo">Tổng quan</span>
                            </div>
                            <div class="stu-chart-wrap"><canvas id="chartProgress"></canvas></div>
                        </div>

                        <!-- Continue Learning -->
                        <div class="stu-card p-4">
                            <div class="stu-section-heading">
                                <h2 class="stu-section-title">
                                    <i class="bi bi-play-circle-fill"></i> Tiếp tục học
                                </h2>
                                <a href="~/Student/MyCourses.aspx" runat="server" class="small text-decoration-none fw-medium">Xem tất cả <i class="bi bi-arrow-right"></i></a>
                            </div>

                            <asp:Panel ID="pnlNoContinue" runat="server" Visible="false" CssClass="stu-empty-inline">
                                <i class="bi bi-trophy-fill text-success me-1"></i> Bạn đã hoàn thành tất cả khóa học. Chúc mừng!
                            </asp:Panel>

                            <asp:Repeater ID="rptContinue" runat="server">
                                <ItemTemplate>
                                    <div class="stu-continue-item">
                                        <div class="stu-continue-badge-icon">
                                            <i class="bi bi-play-fill"></i>
                                        </div>
                                        <div class="flex-grow-1 min-w-0">
                                            <div class="fw-semibold text-truncate mb-1" title='<%#: Eval("CourseName") %>'><%#: Eval("CourseName") %></div>
                                            <div class="stu-progress mb-1">
                                                <div class='stu-progress-bar <%# (int)Eval("ProgressPercent") >= 100 ? "is-complete" : "" %>'
                                                     style='width:<%# Eval("ProgressPercent") %>%'></div>
                                            </div>
                                            <div class="d-flex justify-content-between align-items-center small text-muted">
                                                <span><i class="bi bi-layers me-1"></i><%# Eval("CompletedLessons") %>/<%# Eval("TotalLessons") %> bài học</span>
                                                <span class="fw-semibold text-dark"><%# Eval("ProgressPercent") %>%</span>
                                            </div>
                                        </div>
                                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary text-nowrap flex-shrink-0" Text="Học tiếp →"
                                            NavigateUrl='<%# "~/Student/Learning.aspx?courseId=" + Eval("CourseID") + "&lessonId=" + Eval("NextLessonId") %>' />
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <div class="col-lg-5">
                        <!-- Upcoming Quizzes -->
                        <div class="stu-card p-4 mb-4">
                            <div class="stu-section-heading">
                                <h2 class="stu-section-title">
                                    <i class="bi bi-ui-checks"></i> Bài kiểm tra sắp tới
                                </h2>
                                <a href="~/Student/MyQuizzes.aspx" runat="server" class="small text-decoration-none fw-medium">Tất cả</a>
                            </div>

                            <asp:Panel ID="pnlNoQuiz" runat="server" Visible="false" CssClass="stu-empty-inline">
                                <i class="bi bi-check-circle me-1 text-success"></i> Hiện không có bài kiểm tra nào cần làm.
                            </asp:Panel>

                            <asp:Repeater ID="rptQuizzes" runat="server">
                                <ItemTemplate>
                                    <div class="stu-task-item">
                                        <div class="min-w-0">
                                            <div class="stu-task-title"><%#: Eval("QuizName") %></div>
                                            <div class="stu-task-meta">
                                                <span><%#: Eval("CourseName") %></span>
                                                <span class="stu-badge stu-badge-amber">
                                                    <i class="bi bi-stopwatch"></i> <%# Eval("DurationMinutes") %> phút
                                                </span>
                                            </div>
                                        </div>
                                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-primary text-nowrap flex-shrink-0" Text="Làm bài"
                                            NavigateUrl='<%# "~/Student/TakeQuiz.aspx?quizId=" + Eval("QuizID") %>' />
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>

                        <!-- Pending Assignments -->
                        <div class="stu-card p-4">
                            <div class="stu-section-heading">
                                <h2 class="stu-section-title">
                                    <i class="bi bi-journal-bookmark-fill"></i> Bài tập chưa hoàn thành
                                </h2>
                                <a href="~/Student/MyAssignments.aspx" runat="server" class="small text-decoration-none fw-medium">Tất cả</a>
                            </div>

                            <asp:Panel ID="pnlNoAssign" runat="server" Visible="false" CssClass="stu-empty-inline">
                                <i class="bi bi-check-circle me-1 text-success"></i> Bạn không có bài tập nào cần nộp.
                            </asp:Panel>

                            <asp:Repeater ID="rptAssignments" runat="server">
                                <ItemTemplate>
                                    <div class="stu-task-item">
                                        <div class="min-w-0">
                                            <div class="stu-task-title"><%#: Eval("Title") %></div>
                                            <div class="stu-task-meta">
                                                <span><%#: Eval("CourseName") %></span>
                                                <span class="stu-badge stu-badge-rose">
                                                    <i class="bi bi-calendar-event"></i>
                                                    <%# Eval("DueDate") == null ? "Không giới hạn" : EduOnline.Helpers.InputHelper.DateTimeText(Eval("DueDate")) %>
                                                </span>
                                            </div>
                                        </div>
                                        <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-primary text-nowrap flex-shrink-0" Text="Nộp bài"
                                            NavigateUrl='<%# "~/Student/AssignmentSubmit.aspx?assignmentId=" + Eval("AssignmentID") %>' />
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </asp:Panel>
        </div>
    </div>

    <asp:Literal ID="litCharts" runat="server" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
    <script src='<%= ResolveUrl("~/Content/js/dashboard.js") %>'></script>
</asp:Content>
