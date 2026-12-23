<%@ Page Title="Bài kiểm tra - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="ManageQuizzes.aspx.cs" Inherits="EduOnline.Instructor.ManageQuizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Bài kiểm tra trắc nghiệm</h1>
            <p class="dash-page-subtitle">Khóa học: <asp:Label ID="lblCourseName" runat="server" CssClass="fw-semibold text-dark" /></p>
        </div>
        <div class="dash-page-actions">
            <a href="~/Instructor/MyCourses.aspx" runat="server" class="btn btn-outline-secondary d-inline-flex align-items-center gap-2">
                <i class="bi bi-arrow-left"></i>
                <span>Khóa học của tôi</span>
            </a>
        </div>
    </div>

    <div class="mb-4">
        <ul class="nav nav-pills dash-tabs">
            <li class="nav-item"><a class="nav-link" href='<%= ResolveUrl("~/Instructor/ManageSections.aspx?courseId=" + CourseId) %>'><i class="bi bi-list-nested"></i><span>Chương &amp; bài giảng</span></a></li>
            <li class="nav-item"><a class="nav-link active" href='<%= ResolveUrl("~/Instructor/ManageQuizzes.aspx?courseId=" + CourseId) %>'><i class="bi bi-ui-checks-grid"></i><span>Bài kiểm tra</span></a></li>
            <li class="nav-item"><a class="nav-link" href='<%= ResolveUrl("~/Instructor/ManageAssignments.aspx?courseId=" + CourseId) %>'><i class="bi bi-file-earmark-text"></i><span>Bài tập</span></a></li>
        </ul>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <div class="row g-4">
        <div class="col-lg-4">
            <div class="dash-card dash-form-sticky">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-plus-square"></i><span><asp:Label ID="lblFormTitle" runat="server" Text="Tạo bài kiểm tra" /></span></h2>
                </div>
                <div class="dash-card-body">
                    <asp:HiddenField ID="hfId" runat="server" Value="0" />
                    <div class="mb-3">
                        <label class="form-label" for="<%= txtName.ClientID %>">Tên bài kiểm tra</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="200" placeholder="Ví dụ: Kiểm tra cuối chương 1" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" Display="Dynamic"
                            ValidationGroup="Quiz" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập tên bài kiểm tra." />
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="<%= txtDesc.ClientID %>">Mô tả</label>
                        <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="1000" placeholder="Hướng dẫn hoặc phạm vi kiến thức..." />
                    </div>
                    <div class="row g-2 mb-4">
                        <div class="col-4">
                            <label class="form-label small" for="<%= txtDuration.ClientID %>">Thời gian (phút)</label>
                            <asp:TextBox ID="txtDuration" runat="server" CssClass="form-control" MaxLength="3" Text="15" />
                        </div>
                        <div class="col-4">
                            <label class="form-label small" for="<%= txtPassing.ClientID %>">Điểm đạt (%)</label>
                            <asp:TextBox ID="txtPassing" runat="server" CssClass="form-control" MaxLength="6" Text="50" />
                        </div>
                        <div class="col-4">
                            <label class="form-label small" for="<%= txtMaxAttempts.ClientID %>">Số lượt làm</label>
                            <asp:TextBox ID="txtMaxAttempts" runat="server" CssClass="form-control" MaxLength="2" Text="3" />
                        </div>
                    </div>
                    <div class="d-flex gap-2">
                        <asp:Button ID="btnSave" runat="server" Text="Lưu" CssClass="btn btn-primary" ValidationGroup="Quiz" OnClick="btnSave_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Hủy" CssClass="btn btn-outline-secondary" Visible="false"
                            CausesValidation="false" OnClick="btnCancel_Click" />
                    </div>
                    <div class="form-text mt-3">
                        <i class="bi bi-info-circle me-1"></i>Bài kiểm tra mới ở trạng thái ẩn. Thêm câu hỏi rồi bấm "Xuất bản" để học viên làm bài.
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-8">
            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-ui-checks"></i><span>Danh sách bài kiểm tra</span></h2>
                </div>
                <div class="table-responsive card-table">
                    <table class="table table-hover align-middle modern-table mb-0">
                        <thead>
                            <tr>
                                <th>Bài kiểm tra</th>
                                <th>Cấu hình</th>
                                <th>Câu hỏi</th>
                                <th>Lượt làm</th>
                                <th>Trạng thái</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptQuizzes" runat="server" OnItemCommand="rptQuizzes_ItemCommand">
                                <ItemTemplate>
                                    <tr>
                                        <td style="min-width:170px;">
                                            <div class="fw-semibold text-dark"><%#: Eval("QuizName") %></div>
                                            <div class="small text-muted"><%#: Eval("Description") %></div>
                                        </td>
                                        <td class="small text-muted text-nowrap">
                                            <div><i class="bi bi-stopwatch me-1"></i><%# Eval("DurationMinutes") %> phút</div>
                                            <div>Đạt ≥ <%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("PassingScore")) %>%</div>
                                            <div>Tối đa <%# Eval("MaxAttempts") %> lượt</div>
                                        </td>
                                        <td class="small text-nowrap">
                                            <div class="fw-semibold text-dark"><%# Eval("QuestionCount") %> câu</div>
                                            <div class="text-muted"><%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("TotalPoints")) %> điểm</div>
                                        </td>
                                        <td><span class="badge badge-pastel-indigo"><%# Eval("AttemptCount") %></span></td>
                                        <td>
                                            <span class='badge <%# (bool)Eval("IsPublished") ? "bg-success" : "bg-secondary" %>'>
                                                <%# (bool)Eval("IsPublished") ? "Đã xuất bản" : "Đang ẩn" %>
                                            </span>
                                        </td>
                                        <td class="text-end text-nowrap">
                                            <div class="table-actions">
                                                <asp:HyperLink runat="server" CssClass="btn btn-sm btn-primary" Text="Câu hỏi"
                                                    NavigateUrl='<%# "~/Instructor/QuizQuestions.aspx?quizId=" + Eval("QuizID") %>' />
                                                <asp:HyperLink runat="server" CssClass="btn btn-sm btn-outline-secondary" Text="Kết quả"
                                                    NavigateUrl='<%# "~/Instructor/QuizResults.aspx?quizId=" + Eval("QuizID") %>' />
                                                <asp:LinkButton runat="server" CommandName="edit" CommandArgument='<%# Eval("QuizID") %>'
                                                    CssClass="btn btn-sm btn-outline-primary">Sửa</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="publish" CommandArgument='<%# Eval("QuizID") %>'
                                                    Visible='<%# !(bool)Eval("IsPublished") %>' CssClass="btn btn-sm btn-success">Xuất bản</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="unpublish" CommandArgument='<%# Eval("QuizID") %>'
                                                    Visible='<%# (bool)Eval("IsPublished") %>' CssClass="btn btn-sm btn-outline-warning">Ẩn</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("QuizID") %>'
                                                    OnClientClick="return confirm('Xóa bài kiểm tra này?');"
                                                    CssClass="btn btn-sm btn-outline-danger">Xóa</asp:LinkButton>
                                            </div>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
                <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="dash-empty">
                    <div class="dash-empty-icon"><i class="bi bi-ui-radios"></i></div>
                    <div class="fw-semibold text-dark">Khóa học chưa có bài kiểm tra nào</div>
                    <div class="small mt-1">Tạo bài kiểm tra trắc nghiệm đầu tiên ở khung bên trái.</div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
