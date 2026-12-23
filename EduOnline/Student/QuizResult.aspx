<%@ Page Title="Kết quả bài kiểm tra - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="QuizResult.aspx.cs" Inherits="EduOnline.Student.QuizResult" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="~/Content/css/student.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5" style="max-width:860px;">

        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="edu-card p-5 text-center mx-auto" style="max-width:480px;">
            <h1 class="h5 fw-bold mb-3"><asp:Label ID="lblError" runat="server" /></h1>
            <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-primary px-4">Về danh sách bài kiểm tra</a>
        </asp:Panel>

        <asp:Panel ID="pnlResult" runat="server">
            <div class="edu-card p-4 p-md-5 text-center mb-4">
                <div class="small text-muted mb-1"><asp:Label ID="lblQuizName" runat="server" /></div>
                <div class="display-4 fw-bold my-2" style="letter-spacing:-0.03em;"><asp:Label ID="lblScore" runat="server" /></div>
                <div class="h5 fw-semibold text-muted"><asp:Label ID="lblPercent" runat="server" /></div>
                <div class="my-3"><asp:Label ID="lblStatus" runat="server" CssClass="badge fs-6 px-3 py-2 rounded-pill" /></div>
                <div class="small text-muted"><asp:Label ID="lblDetail" runat="server" /></div>
                <div class="mt-4 d-flex justify-content-center flex-wrap gap-2">
                    <asp:HyperLink ID="hlRetry" runat="server" CssClass="btn btn-primary px-4" Text="Làm lại" Visible="false" />
                    <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-outline-secondary px-4">Danh sách bài kiểm tra</a>
                </div>
            </div>

            <asp:Panel ID="pnlNote" runat="server" Visible="false" CssClass="alert alert-info rounded-3">
                Đáp án đúng sẽ được hiển thị khi bạn đạt điểm yêu cầu hoặc đã dùng hết số lượt làm bài.
            </asp:Panel>

            <h2 class="h6 fw-bold text-muted text-uppercase mb-3" style="letter-spacing:0.06em;">Chi tiết bài làm</h2>
            <asp:Repeater ID="rptReview" runat="server">
                <ItemTemplate>
                    <div class="edu-card p-4 mb-3">
                        <div class="d-flex justify-content-between align-items-start gap-3">
                            <div class="fw-semibold">
                                <span class="text-primary me-1">Câu <%# Container.ItemIndex + 1 %>.</span>
                                <span class="pre-line"><%#: Eval("QuestionContent") %></span>
                            </div>
                            <span class='stu-badge <%# (bool)Eval("IsCorrect") ? "stu-badge-done" : "stu-badge-overdue" %>'>
                                <%# (bool)Eval("IsCorrect") ? "Đúng" : "Sai" %> · <%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("EarnedPoints")) %>/<%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("Points")) %>
                            </span>
                        </div>
                        <div class="mt-2 small">
                            <span class="text-muted">Bạn chọn: </span>
                            <span class='fw-semibold <%# (bool)Eval("IsCorrect") ? "text-success" : "text-danger" %>'>
                                <%#: Eval("ChosenText") == null ? "(Không trả lời)" : Eval("ChosenText") %>
                            </span>
                        </div>
                        <div class='small mt-1 <%# Eval("CorrectText") == null || (bool)Eval("IsCorrect") ? "d-none" : "" %>'>
                            <span class="text-muted">Đáp án đúng: </span>
                            <span class="text-success fw-semibold"><%#: Eval("CorrectText") %></span>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </asp:Panel>
    </div>
</asp:Content>
