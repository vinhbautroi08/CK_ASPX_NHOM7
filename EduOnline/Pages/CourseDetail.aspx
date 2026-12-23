<%@ Page Title="Chi tiết khóa học - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="CourseDetail.aspx.cs" Inherits="EduOnline.Pages.CourseDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <asp:Panel ID="pnlNotFound" runat="server" Visible="false" CssClass="container py-5">
        <div class="edu-card p-5 text-center mx-auto" style="max-width:520px;">
            <h1 class="h3 fw-bold mb-2">Không tìm thấy khóa học</h1>
            <p class="text-muted mb-4">Khóa học không tồn tại hoặc chưa được xuất bản.</p>
            <a href="~/Pages/Courses.aspx" runat="server" class="btn btn-primary px-4">Xem danh sách khóa học</a>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlContent" runat="server">

        <asp:Panel ID="pnlPreview" runat="server" Visible="false" CssClass="alert alert-warning rounded-0 mb-0 text-center border-0 border-bottom">
            Bạn đang xem trước. Trạng thái khóa học: <strong><asp:Label ID="lblStatus" runat="server" /></strong>.
            Học viên chỉ nhìn thấy khóa học sau khi được duyệt (Đã xuất bản).
        </asp:Panel>

        <section class="detail-hero">
            <div class="cl-aurora" aria-hidden="true">
                <div class="cl-blob b1"></div>
                <div class="cl-blob b2"></div>
            </div>
            <div class="cl-hero-grid" aria-hidden="true"></div>

            <div class="container position-relative">
                <div class="row">
                    <div class="col-lg-8">
                        <a href="~/Pages/Courses.aspx" runat="server" class="detail-back">
                            <i class="bi bi-arrow-left"></i> Tất cả khóa học
                        </a>
                        <div class="d-flex flex-wrap align-items-center gap-2 mb-3 cl-level-wrap">
                            <span class="cl-pill py-1 px-3"><asp:Label ID="lblCategory" runat="server" /></span>
                            <asp:Label ID="lblLevel" runat="server" CssClass="badge" />
                        </div>
                        <h1 class="h2 fw-bold mb-3"><asp:Label ID="lblName" runat="server" /></h1>
                        <div class="d-flex flex-wrap align-items-center gap-4 text-muted-light small">
                            <span>Giảng viên: <strong class="text-white"><asp:Label ID="lblInstructor" runat="server" /></strong></span>
                            <span><asp:Label ID="lblRating" runat="server" CssClass="text-warning fw-semibold" /></span>
                            <span><asp:Label ID="lblStudents" runat="server" /> học viên</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <div class="container py-5">
            <div class="row g-4">
                <div class="col-lg-8">
                    <div class="edu-card p-4 mb-4">
                        <h2 class="h5 fw-bold mb-3">Giới thiệu khóa học</h2>
                        <div class="pre-line text-secondary" style="line-height:1.75;"><asp:Label ID="lblDescription" runat="server" /></div>
                    </div>

                    <div class="edu-card p-4 mb-4">
                        <h2 class="h5 fw-bold mb-3">Nội dung khóa học</h2>

                        <asp:Panel ID="pnlNoOutline" runat="server" Visible="false" CssClass="text-muted small py-3">
                            Giảng viên đang cập nhật nội dung bài giảng.
                        </asp:Panel>

                        <div class="accordion cl-accordion" id="courseOutlineAccordion">
                            <asp:Repeater ID="rptSections" runat="server" OnItemDataBound="rptSections_ItemDataBound">
                                <ItemTemplate>
                                    <div class="accordion-item">
                                        <h3 class="accordion-header" id='headingSec_<%# Container.ItemIndex %>'>
                                            <button class='accordion-button <%# Container.ItemIndex == 0 ? "" : "collapsed" %>'
                                                    type="button" data-bs-toggle="collapse"
                                                    data-bs-target='#outlineSec_<%# Container.ItemIndex %>'
                                                    aria-expanded='<%# Container.ItemIndex == 0 ? "true" : "false" %>'
                                                    aria-controls='outlineSec_<%# Container.ItemIndex %>'>
                                                <span class="text-muted me-2">Chương <%# Container.ItemIndex + 1 %>.</span>
                                                <span><%#: Eval("SectionName") %></span>
                                            </button>
                                        </h3>
                                        <div id='outlineSec_<%# Container.ItemIndex %>'
                                             class='accordion-collapse collapse <%# Container.ItemIndex == 0 ? "show" : "" %>'
                                             aria-labelledby='headingSec_<%# Container.ItemIndex %>'>
                                            <div class="accordion-body p-0">
                                                <asp:Repeater ID="rptLessons" runat="server">
                                                    <ItemTemplate>
                                                        <div class="cl-lesson-row">
                                                            <span class="d-flex align-items-center gap-2">
                                                                <i class="bi bi-play-circle text-primary"></i>
                                                                <span><%#: Eval("LessonTitle") %></span>
                                                            </span>
                                                            <span class="text-muted small text-nowrap"><%#: EduOnline.Helpers.FormatHelper.ClockTime(Eval("DurationSeconds")) %></span>
                                                        </div>
                                                    </ItemTemplate>
                                                </asp:Repeater>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <div class="edu-card p-4" id="reviews">
                        <h2 class="h5 fw-bold mb-3">Đánh giá của học viên</h2>

                        <asp:Panel ID="pnlReviewForm" runat="server" Visible="false" CssClass="p-3 mb-4 rounded-3"
                                   style="background:var(--bg-soft); border:1px solid var(--line);">
                            <asp:Panel ID="pnlReviewMsg" runat="server" Visible="false" CssClass="alert alert-success py-2 small rounded-3">
                                <asp:Label ID="lblReviewMsg" runat="server" />
                            </asp:Panel>
                            <div class="fw-semibold mb-2">Đánh giá của bạn</div>
                            <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-select mb-2" Style="max-width:240px;" />
                            <asp:TextBox ID="txtComment" runat="server" CssClass="form-control mb-3" TextMode="MultiLine" Rows="3"
                                MaxLength="1000" placeholder="Chia sẻ cảm nhận của bạn (không bắt buộc)" />
                            <asp:Button ID="btnReview" runat="server" Text="Gửi đánh giá" CssClass="btn btn-primary btn-sm px-4" OnClick="btnReview_Click" />
                        </asp:Panel>

                        <asp:Panel ID="pnlNoReviews" runat="server" Visible="false" CssClass="text-muted small py-2">
                            Khóa học chưa có đánh giá nào.
                        </asp:Panel>

                        <asp:Repeater ID="rptReviews" runat="server">
                            <ItemTemplate>
                                <div class="cl-review-row">
                                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-1">
                                        <span class="fw-semibold"><%#: Eval("StudentName") %></span>
                                        <span class="small text-muted"><%#: EduOnline.Helpers.FormatHelper.Date(Eval("CreatedAt")) %></span>
                                    </div>
                                    <div class="rating my-1"><%# new string('★', (int)Eval("Rating")) + new string('☆', 5 - (int)Eval("Rating")) %></div>
                                    <div class="pre-line text-secondary small"><%#: Eval("Comment") %></div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="edu-card overflow-hidden sticky-card">
                        <div class="course-thumb-wrap">
                            <asp:Image ID="imgThumb" runat="server" CssClass="course-thumb" AlternateText="" />
                        </div>
                        <div class="p-4">
                            <div class="d-flex align-items-center justify-content-between mb-3">
                                <span class="h3 price-free mb-0">Miễn phí</span>
                                <span class="small text-muted">Truy cập trọn đời</span>
                            </div>

                            <ul class="list-unstyled mb-4" style="font-size:0.9rem;">
                                <li class="d-flex justify-content-between py-2 border-bottom">
                                    <span class="text-muted">Số bài học</span>
                                    <strong><asp:Label ID="lblLessons" runat="server" /></strong>
                                </li>
                                <li class="d-flex justify-content-between py-2 border-bottom">
                                    <span class="text-muted">Thời lượng</span>
                                    <strong><asp:Label ID="lblDuration" runat="server" /></strong>
                                </li>
                                <li class="d-flex justify-content-between py-2">
                                    <span class="text-muted">Cập nhật</span>
                                    <strong><asp:Label ID="lblUpdated" runat="server" /></strong>
                                </li>
                            </ul>

                            <asp:Panel ID="pnlGuest" runat="server" Visible="false">
                                <asp:HyperLink ID="hlLogin" runat="server" CssClass="btn btn-primary w-100 py-2" Text="Đăng nhập để đăng ký học" />
                            </asp:Panel>
                            <asp:Panel ID="pnlStudent" runat="server" Visible="false">
                                <asp:Panel ID="pnlEnrollMsg" runat="server" Visible="false" CssClass="alert alert-success py-2 small rounded-3">
                                    <asp:Label ID="lblEnrollMsg" runat="server" />
                                </asp:Panel>
                                <asp:Button ID="btnEnroll" runat="server" Text="Đăng ký học miễn phí"
                                    CssClass="btn btn-primary w-100 py-2" OnClick="btnEnroll_Click" />
                                <asp:HyperLink ID="hlLearn" runat="server" CssClass="btn btn-success w-100 py-2"
                                    Text="Vào học ngay →" Visible="false" />
                            </asp:Panel>
                            <asp:Panel ID="pnlOther" runat="server" Visible="false" CssClass="text-muted small text-center p-2 rounded-3"
                                       style="background:var(--bg-soft); border:1px solid var(--line);">
                                Chỉ tài khoản học viên mới đăng ký học được.
                            </asp:Panel>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>
</asp:Content>
