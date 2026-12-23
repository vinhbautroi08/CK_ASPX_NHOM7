<%@ Page Title="Học - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Learning.aspx.cs" Inherits="EduOnline.Student.Learning" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="~/Content/css/student.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="container py-5 text-center">
        <div class="edu-card p-5 mx-auto" style="max-width:480px;">
            <h1 class="h5 fw-bold mb-3"><asp:Label ID="lblError" runat="server" /></h1>
            <a href="~/Student/MyCourses.aspx" runat="server" class="btn btn-primary px-4">Về khóa học của tôi</a>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlLearn" runat="server" CssClass="stu-learn-shell">
        <!-- Thanh tiêu đề khóa học + tiến độ -->
        <div class="stu-head-dark">
            <div class="container-fluid px-lg-4">
                <div class="row align-items-center g-3">
                    <div class="col-lg-8">
                        <a href="~/Student/MyCourses.aspx" runat="server" class="stu-learn-back mb-1">
                            <i class="bi bi-arrow-left"></i> Khóa học của tôi
                        </a>
                        <div class="h5 fw-bold mb-2 text-white"><asp:Label ID="lblCourseName" runat="server" /></div>
                        <div class="d-flex flex-wrap gap-2">
                            <a class="btn btn-sm btn-outline-light" href='<%= ResolveUrl("~/Student/MyQuizzes.aspx?courseId=" + CourseIdValue) %>'>Bài kiểm tra</a>
                            <a class="btn btn-sm btn-outline-light" href='<%= ResolveUrl("~/Student/MyAssignments.aspx?courseId=" + CourseIdValue) %>'>Bài tập</a>
                        </div>
                    </div>
                    <div class="col-lg-4">
                        <div class="small mb-1" style="color:var(--night-mute);">Tiến độ khóa học</div>
                        <asp:Literal ID="litProgress" runat="server" />
                    </div>
                </div>
            </div>
        </div>

        <asp:Panel ID="pnlNoLessons" runat="server" Visible="false" CssClass="container py-5 text-center text-muted">
            Giảng viên đang cập nhật bài giảng cho khóa học này. Bạn hãy quay lại sau nhé.
        </asp:Panel>

        <asp:Panel ID="pnlPlayer" runat="server">
            <div class="container-fluid px-lg-4 py-4">
                <div class="row g-4">
                    <!-- Khu vực video & nội dung bài học bên trái -->
                    <div class="col-lg-8">
                        <div class="stu-player-wrap mb-3">
                            <asp:Literal ID="litPlayer" runat="server" />
                        </div>

                        <div class="d-flex flex-wrap gap-2 align-items-center mb-2">
                            <asp:HyperLink ID="hlPrev" runat="server" CssClass="btn btn-outline-secondary btn-sm px-3 py-2" Text="← Bài trước" />
                            <asp:Button ID="btnMarkDone" runat="server" CssClass="btn btn-success btn-sm px-3 py-2" Text="Đánh dấu đã hoàn thành" OnClick="btnMarkDone_Click" />
                            <asp:Button ID="btnMarkUndone" runat="server" CssClass="btn btn-outline-success btn-sm px-3 py-2" Text="✔ Đã hoàn thành (bấm để bỏ)" OnClick="btnMarkUndone_Click" />
                            <asp:HyperLink ID="hlNext" runat="server" CssClass="btn btn-primary btn-sm px-3 py-2 ms-auto" Text="Bài tiếp theo →" />
                        </div>
                        <div class="small text-muted mb-3"><span id="saveStatus"></span></div>

                        <div class="edu-card p-4">
                            <h1 class="h4 fw-bold mb-1"><asp:Label ID="lblLessonTitle" runat="server" /></h1>
                            <div class="text-muted small mb-3">Thời lượng: <asp:Label ID="lblDuration" runat="server" /></div>
                            <div class="pre-line text-secondary" style="line-height:1.7;"><asp:Label ID="lblLessonDesc" runat="server" /></div>
                        </div>
                    </div>

                    <!-- Danh sách chương và bài học dạng accordion bên phải -->
                    <div class="col-lg-4">
                        <div class="edu-card p-3 stu-syllabus">
                            <h2 class="h6 fw-bold mb-3 px-1">Nội dung khóa học</h2>
                            <div class="accordion" id="learnSyllabusAccordion">
                                <asp:Repeater ID="rptSections" runat="server" OnItemDataBound="rptSections_ItemDataBound">
                                    <ItemTemplate>
                                        <div class="accordion-item">
                                            <h3 class="accordion-header" id='learnHead_<%# Container.ItemIndex %>'>
                                                <button class="accordion-button" type="button"
                                                        data-bs-toggle="collapse"
                                                        data-bs-target='#learnSec_<%# Container.ItemIndex %>'
                                                        aria-expanded="true"
                                                        aria-controls='learnSec_<%# Container.ItemIndex %>'>
                                                    <span><%#: Eval("SectionName") %></span>
                                                </button>
                                            </h3>
                                            <div id='learnSec_<%# Container.ItemIndex %>'
                                                 class="accordion-collapse collapse show"
                                                 aria-labelledby='learnHead_<%# Container.ItemIndex %>'>
                                                <div class="accordion-body p-0">
                                                    <asp:Repeater ID="rptLessons" runat="server">
                                                        <ItemTemplate>
                                                            <a class='stu-lesson-item <%# (int)Eval("LessonID") == CurrentLessonId ? "active" : "" %>'
                                                               href='<%# ResolveUrl("~/Student/Learning.aspx?courseId=" + CourseIdValue + "&lessonId=" + Eval("LessonID")) %>'>
                                                                <span class="stu-lesson-check" id='lesson-check-<%# Eval("LessonID") %>'><%# (bool)Eval("IsCompleted") ? "✔" : "○" %></span>
                                                                <span class="flex-grow-1"><%#: Eval("LessonTitle") %></span>
                                                                <span class="small text-muted text-nowrap"><%#: EduOnline.Helpers.FormatHelper.ClockTime(Eval("DurationSeconds")) %></span>
                                                            </a>
                                                        </ItemTemplate>
                                                    </asp:Repeater>
                                                </div>
                                            </div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </asp:Panel>
    </asp:Panel>

    <%-- Cấu hình cho trình phát (do server tạo) phải nằm TRƯỚC file learning.js --%>
    <asp:Literal ID="litConfig" runat="server" />
    <script src='<%= ResolveUrl("~/Content/js/learning.js") %>'></script>
</asp:Content>
