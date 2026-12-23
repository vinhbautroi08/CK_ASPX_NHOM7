<%@ Page Title="Tổng quan - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EduOnline.Instructor.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Xin chào, <asp:Label ID="lblName" runat="server" />!</h1>
            <p class="dash-page-subtitle">Tổng quan các khóa học, bài nộp chờ chấm và tiến độ học viên của bạn.</p>
        </div>
        <div class="dash-page-actions">
            <a href="~/Instructor/CourseCreate.aspx" runat="server" class="btn btn-primary d-inline-flex align-items-center gap-2">
                <i class="bi bi-plus-circle"></i>
                <span>Tạo khóa học</span>
            </a>
            <a href="~/Instructor/Students.aspx" runat="server" class="btn btn-outline-primary d-inline-flex align-items-center gap-2">
                <i class="bi bi-people"></i>
                <span>Học viên của tôi</span>
            </a>
        </div>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-6 col-xl">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Tổng khóa học</div>
                        <div class="stat-value"><asp:Label ID="lblCourses" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-indigo"><i class="bi bi-collection-play-fill"></i></span>
                </div>
                <div class="stat-meta">Khóa học bạn tạo</div>
            </div>
        </div>
        <div class="col-6 col-xl">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Đã xuất bản</div>
                        <div class="stat-value"><asp:Label ID="lblPublished" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-mint"><i class="bi bi-patch-check-fill"></i></span>
                </div>
                <div class="stat-meta">Đang mở công khai</div>
            </div>
        </div>
        <div class="col-6 col-xl">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Tổng học viên</div>
                        <div class="stat-value"><asp:Label ID="lblStudents" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-sky"><i class="bi bi-people-fill"></i></span>
                </div>
                <div class="stat-meta">Đã đăng ký học</div>
            </div>
        </div>
        <div class="col-6 col-xl">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Bài tập chờ chấm</div>
                        <div class="stat-value"><asp:Label ID="lblUngraded" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-amber"><i class="bi bi-clipboard2-check-fill"></i></span>
                </div>
                <div class="stat-meta">Cần phản hồi học viên</div>
            </div>
        </div>
        <div class="col-12 col-sm-6 col-xl">
            <div class="stat-card">
                <div class="stat-card-top">
                    <div>
                        <div class="stat-label">Điểm trắc nghiệm TB</div>
                        <div class="stat-value"><asp:Label ID="lblAvgQuiz" runat="server" /></div>
                    </div>
                    <span class="stat-icon stat-icon-violet"><i class="bi bi-award-fill"></i></span>
                </div>
                <div class="stat-meta">Trung bình tất cả bài</div>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-lg-6">
            <div class="dash-card h-100">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-bar-chart-line"></i><span>Số học viên theo khóa học</span></h2>
                </div>
                <div class="dash-card-body">
                    <div style="height:280px;"><canvas id="chartStudents"></canvas></div>
                </div>
            </div>
        </div>
        <div class="col-lg-6">
            <div class="dash-card h-100">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-graph-up"></i><span>Điểm trung bình từng bài kiểm tra (%)</span></h2>
                </div>
                <div class="dash-card-body">
                    <div style="height:280px;"><canvas id="chartQuiz"></canvas></div>
                    <asp:Panel ID="pnlNoQuiz" runat="server" Visible="false" CssClass="dash-empty py-3">
                        <div class="small text-muted">Chưa có học viên nào làm bài kiểm tra.</div>
                    </asp:Panel>
                </div>
            </div>
        </div>

        <div class="col-12">
            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-inbox"></i><span>Bài tập đang chờ chấm</span></h2>
                    <a href="~/Instructor/MyCourses.aspx" runat="server" class="btn btn-sm btn-outline-secondary">Quản lý khóa học</a>
                </div>
                <div class="table-responsive card-table">
                    <table class="table table-hover align-middle modern-table mb-0">
                        <thead>
                            <tr>
                                <th>Học viên</th>
                                <th>Bài tập</th>
                                <th>Thời gian nộp</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptRecent" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td class="fw-semibold text-dark"><%#: Eval("StudentName") %></td>
                                        <td><%#: Eval("AssignmentTitle") %></td>
                                        <td class="small text-muted text-nowrap"><i class="bi bi-clock me-1"></i><%#: EduOnline.Helpers.InputHelper.DateTimeText(Eval("SubmittedAt")) %></td>
                                        <td class="text-end">
                                            <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary" Text="Chấm bài"
                                                NavigateUrl='<%# "~/Instructor/GradeSubmissions.aspx?assignmentId=" + Eval("AssignmentID") %>' />
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
                <asp:Panel ID="pnlNoRecent" runat="server" Visible="false" CssClass="dash-empty">
                    <div class="dash-empty-icon"><i class="bi bi-check2-all"></i></div>
                    <div class="fw-semibold text-dark">Tuyệt vời! Bạn đã chấm xong tất cả</div>
                    <div class="small mt-1">Không có bài nộp nào đang chờ chấm.</div>
                </asp:Panel>
            </div>
        </div>
    </div>

    <asp:Literal ID="litCharts" runat="server" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
    <script src='<%= ResolveUrl("~/Content/js/dashboard.js") %>'></script>
</asp:Content>
