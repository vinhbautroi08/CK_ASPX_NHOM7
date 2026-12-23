<%@ Page Title="Học viên của tôi - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="Students.aspx.cs" Inherits="EduOnline.Instructor.Students" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Học viên của tôi</h1>
            <p class="dash-page-subtitle">Danh sách học viên đã đăng ký các khóa học của bạn và tiến độ học tập.</p>
        </div>
    </div>

    <div class="dash-card">
        <div class="dash-card-header">
            <div class="d-flex align-items-center flex-wrap gap-3">
                <h2 class="dash-card-title"><i class="bi bi-people"></i><span>Danh sách học viên</span></h2>
                <span class="badge badge-pastel-indigo"><asp:Label ID="lblSummary" runat="server" /></span>
            </div>
            <div style="min-width:260px;">
                <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true"
                    OnSelectedIndexChanged="ddlCourse_SelectedIndexChanged" />
            </div>
        </div>

        <div class="table-responsive card-table">
            <table class="table table-hover align-middle modern-table mb-0">
                <thead>
                    <tr>
                        <th>Học viên</th>
                        <th>Khóa học</th>
                        <th>Ngày đăng ký</th>
                        <th style="min-width:200px;">Tiến độ</th>
                        <th>Điểm trắc nghiệm TB</th>
                        <th>Trạng thái</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptStudents" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td style="min-width:210px;">
                                    <div class="fw-semibold text-dark"><%#: Eval("StudentName") %></div>
                                    <div class="small text-muted"><i class="bi bi-envelope me-1"></i><%#: Eval("StudentEmail") %></div>
                                </td>
                                <td class="small fw-medium"><%#: Eval("CourseName") %></td>
                                <td class="small text-muted text-nowrap"><%#: EduOnline.Helpers.FormatHelper.Date(Eval("EnrollDate")) %></td>
                                <td>
                                    <div class="progress mb-1" style="height:8px;">
                                        <div class="progress-bar bg-success" style='width:<%# Eval("ProgressPercent") %>%'></div>
                                    </div>
                                    <div class="small text-muted d-flex justify-content-between">
                                        <span><%# Eval("CompletedLessons") %>/<%# Eval("TotalLessons") %> bài</span>
                                        <span class="fw-semibold text-dark"><%# Eval("ProgressPercent") %>%</span>
                                    </div>
                                </td>
                                <td class="fw-semibold text-dark">
                                    <%# Eval("AvgQuizPercent") == null ? "—" : ((decimal)Eval("AvgQuizPercent")).ToString("0.#") + "%" %>
                                </td>
                                <td>
                                    <span class='badge <%# Eval("EnrollStatus").ToString() == "Completed" ? "bg-success" : "bg-primary" %>'>
                                        <%# Eval("EnrollStatus").ToString() == "Completed" ? "Đã hoàn thành" : "Đang học" %>
                                    </span>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="dash-empty">
            <div class="dash-empty-icon"><i class="bi bi-people"></i></div>
            <div class="fw-semibold text-dark">Chưa có học viên nào đăng ký</div>
            <div class="small mt-1">Học viên ghi danh vào khóa học của bạn sẽ hiển thị tại đây.</div>
        </asp:Panel>
    </div>
</asp:Content>
