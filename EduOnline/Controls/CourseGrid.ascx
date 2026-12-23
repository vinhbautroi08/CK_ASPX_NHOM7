<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="CourseGrid.ascx.cs" Inherits="EduOnline.Controls.CourseGrid" %>

<asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="edu-card p-5 text-center">
    <div class="fw-bold mb-1">Chưa có khóa học nào phù hợp</div>
    <div class="text-muted small">Hãy thử đổi từ khóa tìm kiếm hoặc xóa bộ lọc để xem thêm khóa học.</div>
</asp:Panel>

<div class="row g-4">
    <asp:Repeater ID="rptCourses" runat="server">
        <ItemTemplate>
            <div class="col-12 col-md-6 col-lg-4">
                <a class="course-card" href='<%# ResolveUrl("~/Pages/CourseDetail.aspx?id=" + Eval("CourseID")) %>'>
                    <div class="course-thumb-wrap">
                        <img class="course-thumb" alt='<%#: Eval("CourseName") %>'
                             src="<%# EduOnline.Helpers.FormatHelper.Thumb(Eval("Thumbnail")) %>" />
                    </div>
                    <div class="course-card-body">
                        <div class="course-eyebrow">
                            <span class="course-eyebrow-cat"><%#: Eval("CategoryName") %></span>
                            <span class="course-eyebrow-sep">·</span>
                            <span><%#: Eval("Level") %></span>
                        </div>
                        <div class="course-title"><%#: Eval("CourseName") %></div>
                        <div class="course-meta"><%#: Eval("InstructorName") %></div>
                        <div class="course-meta-row">
                            <span><i class="bi bi-play-btn"></i><%# Eval("LessonCount") %> bài</span>
                            <span><i class="bi bi-clock"></i><%#: EduOnline.Helpers.FormatHelper.Duration(Eval("TotalSeconds")) %></span>
                            <span><i class="bi bi-people"></i><%# Eval("StudentCount") %></span>
                        </div>
                        <div class="course-card-footer">
                            <span class="rating"><%#: EduOnline.Helpers.FormatHelper.Rating(Eval("AvgRating"), Eval("ReviewCount")) %></span>
                            <span class="course-cta">Xem chi tiết <i class="bi bi-arrow-right"></i></span>
                        </div>
                    </div>
                </a>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</div>
