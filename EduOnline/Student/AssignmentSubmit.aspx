<%@ Page Title="Nộp bài tập - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="AssignmentSubmit.aspx.cs" Inherits="EduOnline.Student.AssignmentSubmit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="~/Content/css/student.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5" style="max-width:860px;">

        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="edu-card p-5 text-center mx-auto" style="max-width:480px;">
            <h1 class="h5 fw-bold mb-3"><asp:Label ID="lblError" runat="server" /></h1>
            <a href="~/Student/MyAssignments.aspx" runat="server" class="btn btn-primary px-4">Về danh sách bài tập</a>
        </asp:Panel>

        <asp:Panel ID="pnlMain" runat="server">
            <a href="~/Student/MyAssignments.aspx" runat="server" class="text-muted text-decoration-none small d-inline-flex align-items-center gap-1">
                <i class="bi bi-arrow-left"></i> Danh sách bài tập
            </a>

            <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success rounded-3 mt-3">
                <asp:Label ID="lblMessage" runat="server" />
            </asp:Panel>

            <div class="edu-card p-4 mt-3 mb-4">
                <div class="small fw-semibold text-primary mb-1"><asp:Label ID="lblCourse" runat="server" /></div>
                <h1 class="h3 fw-bold mb-2"><asp:Label ID="lblTitle" runat="server" /></h1>
                <div class="d-flex flex-wrap gap-3 small text-muted pb-3 mb-3 border-bottom">
                    <span>Hạn nộp: <strong class="text-dark"><asp:Label ID="lblDue" runat="server" /></strong></span>
                    <span>Điểm tối đa: <strong class="text-dark"><asp:Label ID="lblMax" runat="server" /></strong></span>
                </div>
                <div class="pre-line text-secondary" style="line-height:1.7;"><asp:Label ID="lblDescription" runat="server" /></div>
            </div>

            <!-- Điểm và nhận xét của giảng viên -->
            <asp:Panel ID="pnlGraded" runat="server" Visible="false" CssClass="edu-card p-4 mb-4" style="border-color:#A7F3D0; background:#ECFDF5;">
                <div class="stu-badge stu-badge-done mb-2">Kết quả chấm bài</div>
                <div class="display-6 fw-bold text-success"><asp:Label ID="lblScore" runat="server" /></div>
                <div class="small text-muted mb-3">Chấm lúc <asp:Label ID="lblGradedAt" runat="server" /></div>
                <div class="fw-semibold small mb-1">Nhận xét của giảng viên</div>
                <div class="pre-line text-dark"><asp:Label ID="lblFeedback" runat="server" /></div>
            </asp:Panel>

            <!-- Bài đã nộp -->
            <asp:Panel ID="pnlSubmitted" runat="server" Visible="false" CssClass="alert alert-primary rounded-3">
                Bạn đã nộp bài lúc <strong><asp:Label ID="lblSubmittedAt" runat="server" /></strong>.
                <asp:HyperLink ID="hlFile" runat="server" CssClass="ms-2 fw-semibold" Text="Tải tệp đã nộp" Visible="false" />
            </asp:Panel>

            <asp:Panel ID="pnlClosed" runat="server" Visible="false" CssClass="alert alert-danger rounded-3">
                <asp:Label ID="lblClosed" runat="server" />
            </asp:Panel>

            <!-- Form nộp bài -->
            <asp:Panel ID="pnlForm" runat="server" CssClass="edu-card p-4">
                <h2 class="h5 fw-bold mb-3">Bài làm của bạn</h2>
                <div class="mb-3">
                    <label class="form-label small fw-semibold" for="<%= txtContent.ClientID %>">Nội dung (văn bản)</label>
                    <asp:TextBox ID="txtContent" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="8" MaxLength="10000"
                        placeholder="Nhập câu trả lời hoặc ghi chú cho bài nộp..." />
                </div>
                <div class="mb-4">
                    <label class="form-label small fw-semibold" for="<%= fuFile.ClientID %>">Tệp đính kèm (không bắt buộc)</label>
                    <div class="stu-upload-box">
                        <asp:FileUpload ID="fuFile" runat="server" CssClass="form-control" accept=".pdf,.docx,.zip,.txt,.png,.jpg,.jpeg" />
                        <div class="form-text mt-2 mb-0">
                            Định dạng: <%= EduOnline.Helpers.SubmissionFileHelper.AllowedText %>. Bạn có thể nộp lại trước khi hết hạn nếu bài chưa được chấm.
                        </div>
                    </div>
                </div>
                <asp:Button ID="btnSubmit" runat="server" Text="Nộp bài" CssClass="btn btn-primary px-4 py-2" OnClick="btnSubmit_Click" />
            </asp:Panel>
        </asp:Panel>
    </div>
</asp:Content>
