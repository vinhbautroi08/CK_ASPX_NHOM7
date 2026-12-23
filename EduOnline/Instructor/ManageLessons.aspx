<%@ Page Title="Bài giảng - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="ManageLessons.aspx.cs" Inherits="EduOnline.Instructor.ManageLessons" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Bài giảng video</h1>
            <p class="dash-page-subtitle">
                Khóa học: <asp:Label ID="lblCourseName" runat="server" CssClass="fw-semibold text-dark" /> ·
                Chương: <asp:Label ID="lblSectionName" runat="server" CssClass="fw-semibold text-dark" />
            </p>
        </div>
        <div class="dash-page-actions">
            <asp:HyperLink ID="hlBack" runat="server" CssClass="btn btn-outline-secondary" Text="← Danh sách chương" />
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <div class="row g-4">
        <!-- Form thêm / sửa bài giảng -->
        <div class="col-lg-5">
            <div class="dash-card dash-form-sticky">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-camera-video"></i><span><asp:Label ID="lblFormTitle" runat="server" Text="Thêm bài giảng" /></span></h2>
                </div>
                <div class="dash-card-body">
                    <asp:HiddenField ID="hfId" runat="server" Value="0" />

                    <div class="mb-3">
                        <label class="form-label" for="<%= txtTitle.ClientID %>">Tiêu đề bài giảng</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="200" placeholder="Ví dụ: Cài đặt môi trường phát triển" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTitle" Display="Dynamic"
                            ValidationGroup="Les" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập tiêu đề." />
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="<%= txtVideoUrl.ClientID %>">Đường dẫn video</label>
                        <asp:TextBox ID="txtVideoUrl" runat="server" CssClass="form-control" MaxLength="1000"
                            placeholder="https://www.youtube.com/watch?v=..." />
                        <div class="form-text mt-1"><i class="bi bi-link-45deg me-1"></i>Hỗ trợ liên kết https của YouTube, Vimeo hoặc tệp .mp4 / .webm / .ogg.</div>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtVideoUrl" Display="Dynamic"
                            ValidationGroup="Les" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập đường dẫn video." />
                    </div>
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label" for="<%= txtMinutes.ClientID %>">Thời lượng (phút)</label>
                            <asp:TextBox ID="txtMinutes" runat="server" CssClass="form-control" MaxLength="3" Text="0" />
                        </div>
                        <div class="col-6">
                            <label class="form-label" for="<%= txtSeconds.ClientID %>">Thời lượng (giây)</label>
                            <asp:TextBox ID="txtSeconds" runat="server" CssClass="form-control" MaxLength="2" Text="0" />
                        </div>
                    </div>
                    <div class="mb-4">
                        <label class="form-label" for="<%= txtDescription.ClientID %>">Mô tả (không bắt buộc)</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" MaxLength="5000" placeholder="Ghi chú nội dung hoặc tài liệu tham khảo cho bài giảng..." />
                    </div>
                    <div class="d-flex gap-2">
                        <asp:Button ID="btnSave" runat="server" Text="Lưu bài giảng" CssClass="btn btn-primary" ValidationGroup="Les" OnClick="btnSave_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Hủy" CssClass="btn btn-outline-secondary" Visible="false"
                            CausesValidation="false" OnClick="btnCancel_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Danh sách bài giảng -->
        <div class="col-lg-7">
            <div class="dash-card">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-play-btn"></i><span>Danh sách bài giảng</span></h2>
                </div>
                <div class="table-responsive card-table">
                    <table class="table table-hover align-middle modern-table mb-0">
                        <thead>
                            <tr>
                                <th style="width:52px;">#</th>
                                <th>Bài giảng</th>
                                <th>Video</th>
                                <th>Thời lượng</th>
                                <th class="text-end">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptLessons" runat="server" OnItemCommand="rptLessons_ItemCommand">
                                <ItemTemplate>
                                    <tr>
                                        <td><span class="table-index-pill"><%# Container.ItemIndex + 1 %></span></td>
                                        <td style="min-width:160px;" class="fw-semibold text-dark"><%#: Eval("LessonTitle") %></td>
                                        <td class="text-nowrap">
                                            <span class="badge badge-pastel-info me-1"><%#: EduOnline.Helpers.VideoHelper.KindName(Eval("VideoURL")) %></span>
                                            <a href='<%# EduOnline.Helpers.VideoHelper.SafeLink(Eval("VideoURL")) %>' target="_blank"
                                               rel="noopener noreferrer" class="small fw-semibold text-decoration-none">Mở <i class="bi bi-box-arrow-up-right"></i></a>
                                        </td>
                                        <td class="small text-muted text-nowrap"><i class="bi bi-clock me-1"></i><%#: EduOnline.Helpers.FormatHelper.ClockTime(Eval("DurationSeconds")) %></td>
                                        <td class="text-end text-nowrap">
                                            <div class="table-actions">
                                                <asp:LinkButton runat="server" CommandName="up" CommandArgument='<%# Eval("LessonID") %>'
                                                    CssClass="btn btn-sm btn-outline-secondary" ToolTip="Lên">↑</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="down" CommandArgument='<%# Eval("LessonID") %>'
                                                    CssClass="btn btn-sm btn-outline-secondary" ToolTip="Xuống">↓</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="edit" CommandArgument='<%# Eval("LessonID") %>'
                                                    CssClass="btn btn-sm btn-outline-primary">Sửa</asp:LinkButton>
                                                <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("LessonID") %>'
                                                    OnClientClick="return confirm('Xóa bài giảng này? Tiến độ học của học viên với bài này cũng bị xóa.');"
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
                    <div class="dash-empty-icon"><i class="bi bi-camera-video-off"></i></div>
                    <div class="fw-semibold text-dark">Chương này chưa có bài giảng nào</div>
                    <div class="small mt-1">Thêm bài giảng video đầu tiên ở khung bên trái.</div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
