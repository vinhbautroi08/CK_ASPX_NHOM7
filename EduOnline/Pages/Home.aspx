<%@ Page Title="EduOnline - Học tập không giới hạn" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="EduOnline.Pages.Home" %>
<%@ Register Src="~/Controls/CourseGrid.ascx" TagPrefix="edu" TagName="CourseGrid" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Night Aurora Hero (CodeLab style) -->
    <section class="cl-hero">
        <div class="cl-aurora" aria-hidden="true">
            <div class="cl-blob b1"></div>
            <div class="cl-blob b2"></div>
            <div class="cl-blob b3"></div>
        </div>
        <div class="cl-hero-grid" aria-hidden="true"></div>

        <div class="container position-relative">
            <div class="cl-pill">
                <span class="cl-pill-dot"></span>
                <span>Nền tảng học trực tuyến miễn phí cho sinh viên</span>
            </div>

            <h1>
                Học tập rõ ràng,<br />
                <span class="cl-grad-text">kiến thức trong tầm tay</span>
            </h1>

            <p class="cl-hero-lead">
                Bài giảng video theo lộ trình, kiểm tra trắc nghiệm chấm điểm tức thì
                và theo dõi tiến độ học tập ngay trong một nơi.
            </p>

            <asp:Panel ID="pnlSearch" runat="server" DefaultButton="btnSearch" CssClass="cl-hero-search">
                <div class="input-group">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" MaxLength="100"
                        placeholder="Bạn muốn học gì? (VD: Web, SQL, C#...)" />
                    <asp:Button ID="btnSearch" runat="server" Text="Tìm khóa học" CssClass="btn" OnClick="btnSearch_Click" />
                </div>
            </asp:Panel>

            <div class="cl-hero-actions">
                <a href="~/Pages/Courses.aspx" runat="server" class="cl-btn-glass">
                    <i class="bi bi-collection-play"></i> Khám phá khóa học
                </a>
                <a href="~/Pages/Register.aspx" runat="server" class="cl-btn-glass">
                    Tạo tài khoản miễn phí <i class="bi bi-arrow-right"></i>
                </a>
            </div>

            <!-- Browser Preview Mockup -->
            <div class="cl-stage-wrap" aria-hidden="true">
                <div class="cl-float-badge f1">
                    <span class="cl-bf-ico"><i class="bi bi-cloud-check-fill"></i></span>
                    <span>
                        <b>Tự động lưu tiến độ</b>
                        <small>Xem tiếp đúng giây đang dừng</small>
                    </span>
                </div>
                <div class="cl-float-badge f2">
                    <span class="cl-bf-ico ok"><i class="bi bi-patch-check-fill"></i></span>
                    <span>
                        <b>100% miễn phí</b>
                        <small>Không phí ẩn cho sinh viên</small>
                    </span>
                </div>

                <div class="cl-shot">
                    <div class="cl-shot-bar">
                        <span class="cl-shot-dot r"></span>
                        <span class="cl-shot-dot y"></span>
                        <span class="cl-shot-dot g"></span>
                        <span class="cl-shot-url">eduonline · Phòng học trực tuyến</span>
                    </div>
                    <div class="cl-shot-body">
                        <div class="cl-shot-video">
                            <span class="cl-shot-play"><i class="bi bi-play-fill"></i></span>
                            <span class="cl-shot-vlabel">Bài 03 · Xây dựng giao diện hiện đại</span>
                            <div class="cl-shot-vprog"><span></span></div>
                        </div>
                        <div class="cl-shot-list">
                            <div class="cl-shot-item">
                                <i class="bi bi-check-circle-fill"></i>
                                <span class="text-truncate">01. Giới thiệu khóa học</span>
                            </div>
                            <div class="cl-shot-item">
                                <i class="bi bi-check-circle-fill"></i>
                                <span class="text-truncate">02. Cài đặt môi trường</span>
                            </div>
                            <div class="cl-shot-item is-active">
                                <i class="bi bi-play-circle-fill"></i>
                                <span class="text-truncate">03. Xây dựng giao diện</span>
                            </div>
                            <div class="cl-shot-item">
                                <i class="bi bi-circle"></i>
                                <span class="text-truncate">04. Bài tập &amp; trắc nghiệm</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Integrated minimal stats row -->
            <div class="cl-stats">
                <div class="cl-stat-item">
                    <div class="cl-stat-num"><asp:Label ID="lblCourses" runat="server" /></div>
                    <div class="cl-stat-label">Khóa học</div>
                </div>
                <div class="cl-stat-item">
                    <div class="cl-stat-num"><asp:Label ID="lblLessons" runat="server" /></div>
                    <div class="cl-stat-label">Bài giảng video</div>
                </div>
                <div class="cl-stat-item">
                    <div class="cl-stat-num"><asp:Label ID="lblInstructors" runat="server" /></div>
                    <div class="cl-stat-label">Giảng viên</div>
                </div>
                <div class="cl-stat-item">
                    <div class="cl-stat-num"><asp:Label ID="lblStudents" runat="server" /></div>
                    <div class="cl-stat-label">Học viên</div>
                </div>
            </div>
        </div>
    </section>

    <!-- Marquee Ticker -->
    <div class="cl-marquee" aria-hidden="true">
        <div class="cl-marquee-track">
            <div class="cl-marquee-group">
                <span class="cl-tick"><i></i>Video bài giảng theo lộ trình</span>
                <span class="cl-tick"><i></i>Tự động lưu vị trí đang xem</span>
                <span class="cl-tick"><i></i>Trắc nghiệm chấm điểm tức thì</span>
                <span class="cl-tick"><i></i>Nộp bài tập tự luận trực tuyến</span>
                <span class="cl-tick"><i></i>Theo dõi tiến độ học tập</span>
                <span class="cl-tick"><i></i>Miễn phí 100% cho sinh viên</span>
            </div>
            <div class="cl-marquee-group">
                <span class="cl-tick"><i></i>Video bài giảng theo lộ trình</span>
                <span class="cl-tick"><i></i>Tự động lưu vị trí đang xem</span>
                <span class="cl-tick"><i></i>Trắc nghiệm chấm điểm tức thì</span>
                <span class="cl-tick"><i></i>Nộp bài tập tự luận trực tuyến</span>
                <span class="cl-tick"><i></i>Theo dõi tiến độ học tập</span>
                <span class="cl-tick"><i></i>Miễn phí 100% cho sinh viên</span>
            </div>
        </div>
    </div>

    <!-- Danh mục dạng pill gọn gàng -->
    <section class="cl-section pb-4">
        <div class="container">
            <div class="cl-sec-head">
                <div>
                    <p class="cl-kicker">Chủ đề</p>
                    <h2 class="cl-sec-title">Danh mục khóa học</h2>
                </div>
                <a href="~/Pages/Courses.aspx" runat="server" class="cl-sec-link">
                    Tất cả khóa học <i class="bi bi-arrow-right"></i>
                </a>
            </div>
            <div class="cl-chips">
                <asp:Repeater ID="rptCategories" runat="server">
                    <ItemTemplate>
                        <a class="cl-chip" href='<%# ResolveUrl("~/Pages/Courses.aspx?cat=" + Eval("CategoryID")) %>'>
                            <span><%#: Eval("CategoryName") %></span>
                            <span class="cl-chip-count"><%# Eval("PublishedCount") %></span>
                        </a>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

    <!-- Khóa học nổi bật -->
    <section class="cl-section pt-4">
        <div class="container">
            <div class="cl-sec-head">
                <div>
                    <p class="cl-kicker">Nổi bật</p>
                    <h2 class="cl-sec-title">Khóa học được yêu thích</h2>
                </div>
                <a href="~/Pages/Courses.aspx?sort=popular" runat="server" class="cl-sec-link">
                    Xem tất cả <i class="bi bi-arrow-right"></i>
                </a>
            </div>
            <edu:CourseGrid ID="cgPopular" runat="server" />
        </div>
    </section>

    <!-- Khóa học mới nhất -->
    <section class="cl-section-soft">
        <div class="container">
            <div class="cl-sec-head">
                <div>
                    <p class="cl-kicker">Mới nhất</p>
                    <h2 class="cl-sec-title">Khóa học vừa ra mắt</h2>
                </div>
                <a href="~/Pages/Courses.aspx" runat="server" class="cl-sec-link">
                    Xem tất cả <i class="bi bi-arrow-right"></i>
                </a>
            </div>
            <edu:CourseGrid ID="cgNewest" runat="server" />
        </div>
    </section>

    <!-- 3 điểm nổi bật tối giản -->
    <section class="cl-section pb-4">
        <div class="container">
            <div class="cl-sec-head">
                <div>
                    <p class="cl-kicker">Trải nghiệm học</p>
                    <h2 class="cl-sec-title">Vì sao chọn EduOnline?</h2>
                </div>
            </div>
            <div class="row g-5">
                <div class="col-md-4">
                    <div class="cl-feature-ico"><i class="bi bi-play-circle-fill"></i></div>
                    <div class="cl-feature-num">01</div>
                    <h3 class="h5 fw-bold mb-2">Học qua video</h3>
                    <p class="text-muted mb-0">Xem bài giảng mọi lúc, hệ thống tự động ghi nhớ vị trí đang học dở và cập nhật tiến độ.</p>
                </div>
                <div class="col-md-4">
                    <div class="cl-feature-ico"><i class="bi bi-ui-checks-grid"></i></div>
                    <div class="cl-feature-num">02</div>
                    <h3 class="h5 fw-bold mb-2">Kiểm tra &amp; bài tập</h3>
                    <p class="text-muted mb-0">Làm trắc nghiệm có điểm ngay, nộp bài tự luận trực tuyến và nhận phản hồi từ giảng viên.</p>
                </div>
                <div class="col-md-4">
                    <div class="cl-feature-ico"><i class="bi bi-patch-check-fill"></i></div>
                    <div class="cl-feature-num">03</div>
                    <h3 class="h5 fw-bold mb-2">100% miễn phí</h3>
                    <p class="text-muted mb-0">Không thanh toán, không phí ẩn. Chỉ cần đăng ký tài khoản học viên để bắt đầu ngay.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Bottom CTA band -->
    <section class="cl-section pt-4">
        <div class="container">
            <div class="cl-cta-band">
                <div class="cl-aurora" aria-hidden="true">
                    <div class="cl-blob b1"></div>
                    <div class="cl-blob b2"></div>
                </div>
                <div class="cl-hero-grid" aria-hidden="true"></div>
                <div class="position-relative">
                    <p class="cl-kicker text-white-50 mb-2">Bắt đầu ngay</p>
                    <h2 class="h2 fw-bold mb-2">Sẵn sàng nâng cấp kỹ năng?</h2>
                    <p class="mb-4 mx-auto" style="color:var(--night-mute); max-width:520px;">
                        Tạo tài khoản học viên miễn phí để lưu tiến độ học tập, làm bài kiểm tra và theo dõi kết quả.
                    </p>
                    <div class="d-flex flex-wrap justify-content-center gap-2">
                        <a href="~/Pages/Register.aspx" runat="server" class="btn btn-primary px-4 py-2">Đăng ký miễn phí</a>
                        <a href="~/Pages/Courses.aspx" runat="server" class="cl-btn-glass py-2 px-4">Xem khóa học</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
