<%@ Page Title="Khóa học của tôi - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="EduOnline.Student.MyCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="~/Content/css/student.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="stu-head">
        <div class="container">
            <div class="d-flex justify-content-between align-items-end flex-wrap gap-3">
                <div>
                    <p class="stu-kicker">Học tập</p>
                    <h1 class="stu-title mb-1">Khóa học của tôi</h1>
                    <p class="text-muted small mb-0">Tiếp tục các khóa học bạn đã ghi danh.</p>
                </div>
                <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-outline-secondary btn-sm px-3 py-2">Khám phá thêm</a>
            </div>
        </div>
    </section>

    <div class="container py-4 py-lg-5">
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="edu-card p-5 text-center">
            <h2 class="h5 fw-bold mb-2">Bạn chưa đăng ký khóa học nào</h2>
            <p class="text-muted small mb-4">Chọn một khóa học miễn phí để bắt đầu học ngay hôm nay.</p>
            <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-primary px-4">Xem danh sách khóa học</a>
        </asp:Panel>

        <div class="row g-4">
            <asp:Repeater ID="rptCourses" runat="server">
                <ItemTemplate>
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="course-card">
                            <div class="course-thumb-wrap">
                                <img class="course-thumb" alt="" src="<%# EduOnline.Helpers.FormatHelper.Thumb(Eval("Thumbnail")) %>" />
                            </div>
                            <div class="course-card-body">
                                <div class="course-eyebrow">
                                    <span class="course-eyebrow-cat"><%#: Eval("CategoryName") %></span>
                                    <span class="course-eyebrow-sep">·</span>
                                    <span><%#: Eval("Level") %></span>
                                    <span class='stu-badge stu-badge-done ms-auto <%# Eval("EnrollStatus").ToString() == "Completed" ? "" : "d-none" %>'>Hoàn thành</span>
                                </div>
                                <div class="course-title"><%#: Eval("CourseName") %></div>
                                <div class="course-meta mb-3"><%#: Eval("InstructorName") %></div>

                                <div class="mt-auto">
                                    <div class="d-flex justify-content-between small mb-1">
                                        <span class="text-muted"><%# Eval("CompletedLessons") %>/<%# Eval("TotalLessons") %> bài học</span>
                                        <span class="fw-semibold"><%# Eval("ProgressPercent") %>%</span>
                                    </div>
                                    <div class="progress stu-progress mb-3">
                                        <div class="progress-bar" role="progressbar"
                                             style='width:<%# Eval("ProgressPercent") %>%'></div>
                                    </div>

                                    <asp:HyperLink runat="server" CssClass="btn btn-primary w-100"
                                        Visible='<%# Eval("CourseStatus").ToString() == "Published" && (int)Eval("TotalLessons") > 0 %>'
                                        Text='<%# (int)Eval("CompletedLessons") == 0 ? "Bắt đầu học" : ((int)Eval("ProgressPercent") == 100 ? "Xem lại khóa học" : "Tiếp tục học") %>'
                                        NavigateUrl='<%# "~/Student/Learning.aspx?courseId=" + Eval("CourseID") + "&lessonId=" + Eval("NextLessonId") %>' />
                                    <div class='text-center small mt-2 <%# Eval("CourseStatus").ToString() == "Published" ? "" : "d-none" %>'>
                                        <a class="text-muted text-decoration-none" href='<%# ResolveUrl("~/Student/MyQuizzes.aspx?courseId=" + Eval("CourseID")) %>'>Bài kiểm tra</a>
                                        <span class="mx-2 text-muted">·</span>
                                        <a class="text-muted text-decoration-none" href='<%# ResolveUrl("~/Student/MyAssignments.aspx?courseId=" + Eval("CourseID")) %>'>Bài tập</a>
                                    </div>
                                    <asp:Label runat="server" CssClass="d-block text-center text-muted small"
                                        Visible='<%# Eval("CourseStatus").ToString() != "Published" %>'
                                        Text="Khóa học tạm ngừng hiển thị" />
                                    <asp:Label runat="server" CssClass="d-block text-center text-muted small"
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
</asp:Content>
