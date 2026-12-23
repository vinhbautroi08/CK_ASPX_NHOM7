<%@ Page Title="Nộp bài tập - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="AssignmentSubmit.aspx.cs" Inherits="EduOnline.Student.AssignmentSubmit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link href='<%= ResolveUrl("~/Content/css/student.css") %>' rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="stu-page">
        <div class="container py-4 py-lg-5" style="max-width:860px;">

            <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="stu-empty">
                <div class="stu-empty-icon"><i class="bi bi-exclamation-circle"></i></div>
                <h1 class="h4 fw-bold mb-2"><asp:Label ID="lblError" runat="server" /></h1>
                <a href="~/Student/MyAssignments.aspx" runat="server" class="btn btn-primary mt-3 px-4">
                    <i class="bi bi-arrow-left me-1"></i> Về danh sách bài tập
                </a>
            </asp:Panel>

            <asp:Panel ID="pnlMain" runat="server">
                <a href="~/Student/MyAssignments.aspx" runat="server" class="stu-back-link">
                    <i class="bi bi-arrow-left"></i> Danh sách bài tập
                </a>

                <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mt-3 rounded-3">
                    <asp:Label ID="lblMessage" runat="server" />
                </asp:Panel>

                <!-- Assignment Info Card -->
                <div class="stu-card p-4 mt-3 mb-4">
                    <span class="stu-badge stu-badge-indigo mb-2">
                        <i class="bi bi-book"></i> <asp:Label ID="lblCourse" runat="server" />
                    </span>
                    <h1 class="stu-page-title"><asp:Label ID="lblTitle" runat="server" /></h1>
                    <div class="stu-meta-row">
                        <span class="stu-meta-chip">
                            <i class="bi bi-calendar-event"></i>
                            Hạn nộp: <strong><asp:Label ID="lblDue" runat="server" /></strong>
                        </span>
                        <span class="stu-meta-chip">
                            <i class="bi bi-award"></i>
                            Điểm tối đa: <strong><asp:Label ID="lblMax" runat="server" /></strong>
                        </span>
                    </div>
                    <div class="pre-line text-secondary pt-3 border-top" style="line-height:1.7;">
                        <asp:Label ID="lblDescription" runat="server" />
                    </div>
                </div>

                <!-- Điểm và nhận xét của giảng viên -->
                <asp:Panel ID="pnlGraded" runat="server" Visible="false" CssClass="stu-grade-card mb-4">
                    <div class="d-flex flex-wrap justify-content-between align-items-start gap-3 mb-3">
                        <div>
                            <span class="stu-badge stu-badge-mint mb-2">
                                <i class="bi bi-patch-check-fill"></i> Kết quả chấm bài
                            </span>
                            <div class="small text-muted">Chấm lúc <asp:Label ID="lblGradedAt" runat="server" /></div>
                        </div>
                        <div class="stu-grade-score"><asp:Label ID="lblScore" runat="server" /></div>
                    </div>
                    <div class="small fw-semibold text-success-emphasis">
                        <i class="bi bi-chat-left-text me-1"></i> Nhận xét của giảng viên
                    </div>
                    <div class="stu-feedback-box pre-line"><asp:Label ID="lblFeedback" runat="server" /></div>
                </asp:Panel>

                <!-- Bài đã nộp -->
                <asp:Panel ID="pnlSubmitted" runat="server" Visible="false" CssClass="stu-banner is-info">
                    <i class="bi bi-check-circle-fill fs-5"></i>
                    <div class="flex-grow-1">
                        Bạn đã nộp bài lúc <strong><asp:Label ID="lblSubmittedAt" runat="server" /></strong>.
                    </div>
                    <asp:HyperLink ID="hlFile" runat="server" CssClass="btn btn-sm btn-outline-primary" Text="Tải tệp đã nộp" Visible="false" />
                </asp:Panel>

                <asp:Panel ID="pnlClosed" runat="server" Visible="false" CssClass="stu-banner is-danger">
                    <i class="bi bi-lock-fill fs-5"></i>
                    <span><asp:Label ID="lblClosed" runat="server" /></span>
                </asp:Panel>

                <!-- Form nộp bài -->
                <asp:Panel ID="pnlForm" runat="server" CssClass="stu-card p-4">
                    <div class="stu-section-heading mb-3">
                        <h2 class="stu-section-title">
                            <i class="bi bi-pencil-square"></i> Bài làm của bạn
                        </h2>
                        <span class="stu-badge stu-badge-slate">Có thể nộp lại trước hạn</span>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold" for="<%= txtContent.ClientID %>">Nội dung (văn bản)</label>
                        <asp:TextBox ID="txtContent" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="8" MaxLength="10000"
                                     placeholder="Nhập câu trả lời hoặc ghi chú nộp bài của bạn tại đây..." />
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold" for="<%= fuFile.ClientID %>">Tệp đính kèm (không bắt buộc)</label>
                        <div class="stu-upload-zone" id="uploadZone">
                            <asp:FileUpload ID="fuFile" runat="server" CssClass="stu-upload-input" accept=".pdf,.docx,.zip,.txt,.png,.jpg,.jpeg" />
                            <div class="stu-upload-icon">
                                <i class="bi bi-cloud-arrow-up" id="uploadIcon"></i>
                            </div>
                            <div class="fw-semibold text-dark mb-1" id="uploadTitle">Kéo thả tệp vào đây hoặc bấm để chọn tệp</div>
                            <div class="small text-muted" id="uploadHint">Định dạng hỗ trợ: <%= EduOnline.Helpers.SubmissionFileHelper.AllowedText %></div>
                        </div>
                        <div class="form-text mt-2">
                            <i class="bi bi-info-circle me-1"></i> Bạn có thể nộp lại cho đến hết hạn, miễn là bài chưa được giảng viên chấm.
                        </div>
                    </div>

                    <div class="d-flex justify-content-end">
                        <asp:Button ID="btnSubmit" runat="server" Text="Nộp bài" CssClass="btn btn-primary px-4 py-2" OnClick="btnSubmit_Click" />
                    </div>
                </asp:Panel>
            </asp:Panel>
        </div>
    </div>

    <script>
        (function () {
            var input = document.getElementById('<%= fuFile.ClientID %>');
            var zone = document.getElementById('uploadZone');
            var title = document.getElementById('uploadTitle');
            var hint = document.getElementById('uploadHint');
            var icon = document.getElementById('uploadIcon');
            if (!input || !zone) return;

            var defaultTitle = title ? title.textContent : '';
            var defaultHint = hint ? hint.textContent : '';

            function formatBytes(bytes) {
                if (bytes < 1024) return bytes + ' B';
                if (bytes < 1048576) return (bytes / 1024).toFixed(1) + ' KB';
                return (bytes / 1048576).toFixed(2) + ' MB';
            }

            function updatePreview() {
                if (input.files && input.files.length > 0) {
                    var f = input.files[0];
                    zone.classList.add('has-file');
                    if (title) title.textContent = f.name;
                    if (hint) hint.textContent = 'Dung lượng: ' + formatBytes(f.size) + ' · Bấm để chọn tệp khác';
                    if (icon) icon.className = 'bi bi-file-earmark-check-fill';
                } else {
                    zone.classList.remove('has-file');
                    if (title) title.textContent = defaultTitle;
                    if (hint) hint.textContent = defaultHint;
                    if (icon) icon.className = 'bi bi-cloud-arrow-up';
                }
            }

            input.addEventListener('change', updatePreview);

            ['dragenter', 'dragover'].forEach(function (ev) {
                zone.addEventListener(ev, function () { zone.classList.add('is-dragover'); });
            });
            ['dragleave', 'drop'].forEach(function (ev) {
                zone.addEventListener(ev, function () { zone.classList.remove('is-dragover'); });
            });
        })();
    </script>
</asp:Content>
