<%@ Page Title="Tổng quan - Quản trị" Language="C#" MasterPageFile="~/AdminMaster.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EduOnline.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Xin chào, <asp:Label ID="lblName" runat="server" />!</h1>
            <p class="dash-page-subtitle">Tổng quan hoạt động và chỉ số vận hành của hệ thống EduOnline.</p>
        </div>
        <div class="dash-page-actions">
            <a href="~/Admin/Courses.aspx?status=Pending" runat="server" class="btn btn-primary d-inline-flex align-items-center gap-2">
                <i class="bi bi-check2-circle"></i>
                <span>Duyệt khóa học</span>
            </a>
            <a href="~/Admin/Users.aspx" runat="server" class="btn btn-outline-secondary d-inline-flex align-items-center gap-2">
                <i class="bi bi-people"></i>
                <span>Quản lý người dùng</span>
            </a>
        </div>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Tổng người dùng</div>
                        <div class="stat-value"><asp:Label ID="lblUsers" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-indigo"><i class="bi bi-people-fill"></i></span>
                </div>
                <div class="stat-meta">Tài khoản trên toàn hệ thống</div>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Học viên</div>
                        <div class="stat-value"><asp:Label ID="lblStudents" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-sky"><i class="bi bi-person-video3"></i></span>
                </div>
                <div class="stat-meta">Người học đang hoạt động</div>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Giảng viên</div>
                        <div class="stat-value"><asp:Label ID="lblInstructors" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-violet"><i class="bi bi-easel2-fill"></i></span>
                </div>
                <div class="stat-meta">Đội ngũ giảng dạy</div>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Tổng khóa học</div>
                        <div class="stat-value"><asp:Label ID="lblCourses" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-indigo"><i class="bi bi-journal-bookmark-fill"></i></span>
                </div>
                <div class="stat-meta">Bao gồm bản nháp &amp; đã duyệt</div>
            </div>
        </div>

        <div class="col-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Khóa học chờ duyệt</div>
                        <div class="stat-value"><asp:Label ID="lblPending" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-amber"><i class="bi bi-hourglass-split"></i></span>
                </div>
                <a href="~/Admin/Courses.aspx?status=Pending" runat="server" class="stat-link">
                    <span>Duyệt ngay</span><i class="bi bi-arrow-right"></i>
                </a>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Khóa học đã xuất bản</div>
                        <div class="stat-value"><asp:Label ID="lblPublished" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-mint"><i class="bi bi-patch-check-fill"></i></span>
                </div>
                <div class="stat-meta">Đang mở đăng ký công khai</div>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Lượt đăng ký học</div>
                        <div class="stat-value"><asp:Label ID="lblEnrollments" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-sky"><i class="bi bi-graph-up-arrow"></i></span>
                </div>
                <div class="stat-meta">Tổng lượt ghi danh tích lũy</div>
            </div>
        </div>
        <div class="col-6 col-xl-3">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Đánh giá của học viên</div>
                        <div class="stat-value"><asp:Label ID="lblReviews" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-rose"><i class="bi bi-star-fill"></i></span>
                </div>
                <a href="~/Admin/Reviews.aspx" runat="server" class="stat-link">
                    <span>Xem đánh giá</span><i class="bi bi-arrow-right"></i>
                </a>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-lg-8">
            <div class="dash-card h-100">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-activity"></i><span>Đăng ký học và người dùng mới (6 tháng gần nhất)</span></h2>
                </div>
                <div class="dash-card-body">
                    <div style="height:300px;"><canvas id="chartTrend"></canvas></div>
                </div>
            </div>
        </div>
        <div class="col-lg-4">
            <div class="dash-card h-100">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-pie-chart"></i><span>Khóa học theo trạng thái</span></h2>
                </div>
                <div class="dash-card-body">
                    <div style="height:300px;"><canvas id="chartStatus"></canvas></div>
                </div>
            </div>
        </div>
        <div class="col-12">
            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-bar-chart-line"></i><span>Khóa học có nhiều học viên nhất</span></h2>
                </div>
                <div class="dash-card-body">
                    <div style="height:280px;"><canvas id="chartTop"></canvas></div>
                </div>
            </div>
        </div>
    </div>

    <asp:Literal ID="litCharts" runat="server" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
    <script src='<%= ResolveUrl("~/Content/js/dashboard.js") %>'></script>
</asp:Content>
