<%@ Page Title="Khóa học của tôi - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="EduOnline.Student.MyCourses" %>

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
                    <h1 class="stu-page-title">Khóa học của tôi</h1>
                    <p class="stu-page-subtitle">Quản lý và tiếp tục các khóa học bạn đã ghi danh.</p>
                </div>
                <div class="stu-header-actions">
                    <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-outline-secondary">
                        <i class="bi bi-ui-checks-grid me-1"></i> Bài kiểm tra
                    </a>
                    <a href="~/Student/MyAssignments.aspx" runat="server" class="btn btn-outline-secondary">
                        <i class="bi bi-journal-text me-1"></i> Bài tập
                    </a>
                    <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-primary">
                        <i class="bi bi-plus-circle me-1"></i> Khám phá thêm
                    </a>
                </div>
            </div>

            <!-- Empty State -->
            <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="stu-empty">
                <div class="stu-empty-icon"><i class="bi bi-collection-play"></i></div>
                <h2 class="h5 fw-bold mb-2">Bạn chưa đăng ký khóa học nào</h2>
                <p class="text-muted mb-4">Chọn một khóa học miễn phí để bắt đầu học ngay hôm nay.</p>
                <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-primary px-4">
                    <i class="bi bi-search me-1"></i> Xem danh sách khóa học
                </a>
            </asp:Panel>

            <!-- Course Grid -->
            <div class="row g-4">
                <asp:Repeater ID="rptCourses" runat="server">
                    <ItemTemplate>
                        <div class="col-12 col-md-6 col-lg-4">
                            <div class="stu-course-card">
                                <div class="stu-course-thumb-wrap">
                                    <img class="stu-course-thumb" alt='<%#: Eval("CourseName") %>' src="<%# EduOnline.Helpers.FormatHelper.Thumb(Eval("Thumbnail")) %>" />
                                    <span class='stu-course-done-ribbon <%# Eval("EnrollStatus").ToString() == "Completed" ? "" : "d-none" %>'>
                                        <i class="bi bi-check-circle-fill"></i> Đã hoàn thành
                                    </span>
                                </div>
                                <div class="stu-course-body">
                                    <div class="d-flex flex-wrap gap-1 mb-2 stu-badge-wrap">
                                        <span class="stu-badge stu-badge-indigo"><%#: Eval("CategoryName") %></span>
                                        <span class="badge <%# EduOnline.Helpers.FormatHelper.LevelClass(Eval("Level")) %>"><%#: Eval("Level") %></span>
                                    </div>
                                    <div class="stu-course-title mb-2"><%#: Eval("CourseName") %></div>
                                    <div class="stu-course-instructor mb-3">
                                        <i class="bi bi-person-circle"></i>
                                        <span><%#: Eval("InstructorName") %></span>
                                    </div>

                                    <div class="stu-course-footer">
                                        <div class="d-flex justify-content-between align-items-center small mb-2">
                                            <span class="text-muted">
                                                <i class="bi bi-play-btn me-1"></i><%# Eval("CompletedLessons") %>/<%# Eval("TotalLessons") %> bài học
                                            </span>
                                            <span class='fw-bold <%# (int)Eval("ProgressPercent") >= 100 ? "text-success" : "text-primary" %>'>
                                                <%# Eval("ProgressPercent") %>%
                                            </span>
                                        </div>
                                        <div class="stu-progress mb-3">
                                            <div class='stu-progress-bar <%# (int)Eval("ProgressPercent") >= 100 ? "is-complete" : "" %>' role="progressbar"
                                                 style='width:<%# Eval("ProgressPercent") %>%'
                                                 aria-valuenow='<%# Eval("ProgressPercent") %>' aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>

                                        <asp:HyperLink runat="server" CssClass="btn btn-primary w-100"
                                            Visible='<%# Eval("CourseStatus").ToString() == "Published" && (int)Eval("TotalLessons") > 0 %>'
                                            Text='<%# (int)Eval("CompletedLessons") == 0 ? "Bắt đầu học →" : ((int)Eval("ProgressPercent") == 100 ? "Xem lại khóa học" : "Tiếp tục học →") %>'
                                            NavigateUrl='<%# "~/Student/Learning.aspx?courseId=" + Eval("CourseID") + "&lessonId=" + Eval("NextLessonId") %>' />

                                        <div class='stu-course-quicklinks <%# Eval("CourseStatus").ToString() == "Published" ? "" : "d-none" %>'>
                                            <a href='<%# ResolveUrl("~/Student/MyQuizzes.aspx?courseId=" + Eval("CourseID")) %>'>
                                                <i class="bi bi-ui-checks-grid"></i> Bài kiểm tra
                                            </a>
                                            <a href='<%# ResolveUrl("~/Student/MyAssignments.aspx?courseId=" + Eval("CourseID")) %>'>
                                                <i class="bi bi-journal-text"></i> Bài tập
                                            </a>
                                        </div>

                                        <asp:Label runat="server" CssClass="d-block text-center stu-badge stu-badge-slate w-100 justify-content-center py-2"
                                            Visible='<%# Eval("CourseStatus").ToString() != "Published" %>'
                                            Text="Khóa học tạm ngừng hiển thị" />
                                        <asp:Label runat="server" CssClass="d-block text-center stu-badge stu-badge-amber w-100 justify-content-center py-2"
                                            Visible='<%# Eval("CourseStatus").ToString() == "Published" && (int)Eval("TotalLessons") == 0 %>'
                                            Text="Giảng viên đang cập nhật bài giảng" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </div>
</asp:Content>
