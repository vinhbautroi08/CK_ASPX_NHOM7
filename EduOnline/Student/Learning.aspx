<%@ Page Title="Học - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Learning.aspx.cs" Inherits="EduOnline.Student.Learning" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link href='<%= ResolveUrl("~/Content/css/student.css") %>' rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="stu-page">
        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="container py-5">
            <div class="stu-empty mx-auto" style="max-width:560px;">
                <div class="stu-empty-icon"><i class="bi bi-exclamation-circle"></i></div>
                <h1 class="h4 fw-bold mb-2"><asp:Label ID="lblError" runat="server" /></h1>
                <a href="~/Student/MyCourses.aspx" runat="server" class="btn btn-primary mt-3 px-4">
                    <i class="bi bi-arrow-left me-1"></i> Về khóa học của tôi
                </a>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlLearn" runat="server">
            <!-- Thanh tiêu đề khóa học + tiến độ -->
            <div class="stu-learn-bar">
                <div class="container-fluid px-lg-4">
                    <div class="row align-items-center g-3">
                        <div class="col-lg-8">
                            <a href="~/Student/MyCourses.aspx" runat="server" class="stu-learn-back">
                                <i class="bi bi-arrow-left"></i> Khóa học của tôi
                            </a>
                            <h1 class="stu-learn-course-title mb-2"><asp:Label ID="lblCourseName" runat="server" /></h1>
                            <div class="d-flex flex-wrap gap-2">
                                <a class="stu-learn-pill-link" href='<%= ResolveUrl("~/Student/MyQuizzes.aspx?courseId=" + CourseIdValue) %>'>
                                    <i class="bi bi-ui-checks-grid"></i> Bài kiểm tra
                                </a>
                                <a class="stu-learn-pill-link" href='<%= ResolveUrl("~/Student/MyAssignments.aspx?courseId=" + CourseIdValue) %>'>
                                    <i class="bi bi-journal-text"></i> Bài tập
                                </a>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="stu-learn-progress-box">
                                <div class="d-flex justify-content-between align-items-center small mb-2">
                                    <span class="text-white-50 fw-medium">
                                        <i class="bi bi-graph-up-arrow me-1"></i> Tiến độ khóa học
                                    </span>
                                    <span id="progressPercentLabel" class="fw-bold text-white">--%</span>
                                </div>
                                <asp:Literal ID="litProgress" runat="server" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <asp:Panel ID="pnlNoLessons" runat="server" Visible="false" CssClass="container py-5">
                <div class="stu-empty mx-auto" style="max-width:560px;">
                    <div class="stu-empty-icon"><i class="bi bi-camera-video-off"></i></div>
                    <h2 class="h5 fw-bold mb-2">Chưa có bài giảng</h2>
                    <p class="text-muted mb-0">Giảng viên đang cập nhật bài giảng cho khóa học này. Bạn hãy quay lại sau nhé.</p>
                </div>
            </asp:Panel>

            <asp:Panel ID="pnlPlayer" runat="server">
                <div class="container-fluid px-lg-4 py-4">
                    <div class="stu-learn-grid">
                        <!-- Cột trái: Video + điều khiển + thông tin bài học -->
                        <div>
                            <div class="stu-video-shell">
                                <asp:Literal ID="litPlayer" runat="server" />
                            </div>

                            <div class="stu-learn-controls">
                                <asp:HyperLink ID="hlPrev" runat="server" CssClass="btn btn-outline-secondary" Text="← Bài trước" />
                                <asp:Button ID="btnMarkDone" runat="server" CssClass="btn btn-success" Text="✓ Đánh dấu đã hoàn thành" OnClick="btnMarkDone_Click" />
                                <asp:Button ID="btnMarkUndone" runat="server" CssClass="btn btn-outline-success" Text="✔ Đã hoàn thành (bấm để bỏ)" OnClick="btnMarkUndone_Click" />
                                <span id="saveStatus" class="stu-save-status"></span>
                                <asp:HyperLink ID="hlNext" runat="server" CssClass="btn btn-primary ms-auto" Text="Bài tiếp theo →" />
                            </div>

                            <div class="stu-lesson-card">
                                <div class="d-flex flex-wrap align-items-center gap-2 mb-2">
                                    <span class="stu-badge stu-badge-indigo">
                                        <i class="bi bi-play-circle-fill"></i> Đang học
                                    </span>
                                    <span class="stu-badge stu-badge-slate">
                                        <i class="bi bi-clock"></i> Thời lượng: <asp:Label ID="lblDuration" runat="server" />
                                    </span>
                                </div>
                                <h2 class="stu-lesson-card-title"><asp:Label ID="lblLessonTitle" runat="server" /></h2>
                                <div class="stu-lesson-desc pre-line"><asp:Label ID="lblLessonDesc" runat="server" /></div>
                            </div>
                        </div>

                        <!-- Cột phải: Danh sách chương và bài học dạng accordion -->
                        <aside class="stu-curriculum" aria-label="Nội dung khóa học">
                            <div class="stu-curriculum-header">
                                <h2 class="stu-section-title mb-0">
                                    <i class="bi bi-list-task"></i> Nội dung khóa học
                                </h2>
                                <span id="totalLessonsDoneBadge" class="stu-badge stu-badge-mint"></span>
                            </div>

                            <div class="stu-curriculum-scroll" id="curriculumAccordion">
                                <asp:Repeater ID="rptSections" runat="server" OnItemDataBound="rptSections_ItemDataBound">
                                    <ItemTemplate>
                                        <div class="stu-accordion-item" data-section-item="true">
                                            <button type="button" class="stu-accordion-toggle"
                                                    aria-expanded="false"
                                                    data-accordion-trigger="true"
                                                    data-target='sec-body-<%# Container.ItemIndex %>'>
                                                <span class="stu-accordion-title"><%#: Eval("SectionName") %></span>
                                                <span class="stu-accordion-meta">
                                                    <span class="stu-accordion-count" data-section-count="true">0/0</span>
                                                    <i class="bi bi-chevron-down stu-accordion-chevron"></i>
                                                </span>
                                            </button>
                                            <div class="stu-accordion-body" id='sec-body-<%# Container.ItemIndex %>'>
                                                <asp:Repeater ID="rptLessons" runat="server">
                                                    <ItemTemplate>
                                                        <a class='stu-lesson-link <%# (int)Eval("LessonID") == CurrentLessonId ? "active is-active" : "" %> <%# (bool)Eval("IsCompleted") ? "is-completed" : "" %>'
                                                           data-lesson-id='<%# Eval("LessonID") %>'
                                                           href='<%# ResolveUrl("~/Student/Learning.aspx?courseId=" + CourseIdValue + "&lessonId=" + Eval("LessonID")) %>'>
                                                            <span id='lesson-check-<%# Eval("LessonID") %>' class="stu-lesson-check"><%# (bool)Eval("IsCompleted") ? "✔" : "○" %></span>
                                                            <span class="flex-grow-1"><%#: Eval("LessonTitle") %></span>
                                                            <span class="stu-lesson-time"><%#: EduOnline.Helpers.FormatHelper.ClockTime(Eval("DurationSeconds")) %></span>
                                                        </a>
                                                    </ItemTemplate>
                                                </asp:Repeater>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </aside>
                    </div>
                </div>
            </asp:Panel>
        </asp:Panel>
    </div>

    <%-- Cấu hình cho trình phát (do server tạo) phải nằm TRƯỚC file learning.js --%>
    <asp:Literal ID="litConfig" runat="server" />
    <script src='<%= ResolveUrl("~/Content/js/learning.js") %>'></script>
</asp:Content>
