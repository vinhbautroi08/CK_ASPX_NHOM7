<%@ Page Title="Kết quả bài kiểm tra - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="QuizResult.aspx.cs" Inherits="EduOnline.Student.QuizResult" %>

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
                <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-primary mt-3 px-4">
                    <i class="bi bi-arrow-left me-1"></i> Về danh sách bài kiểm tra
                </a>
            </asp:Panel>

            <asp:Panel ID="pnlResult" runat="server">
                <div class="mb-3">
                    <a href="~/Student/MyQuizzes.aspx" runat="server" class="stu-back-link">
                        <i class="bi bi-arrow-left"></i> Danh sách bài kiểm tra
                    </a>
                </div>

                <!-- Hero Result Card -->
                <div class="stu-result-hero mb-4">
                    <div class="stu-badge stu-badge-indigo mb-3">
                        <i class="bi bi-clipboard-data"></i> Kết quả bài kiểm tra
                    </div>
                    <h1 class="h4 fw-bold text-dark mb-3"><asp:Label ID="lblQuizName" runat="server" /></h1>

                    <div class="stu-result-score my-2"><asp:Label ID="lblScore" runat="server" /></div>
                    <div class="stu-result-percent mb-3"><asp:Label ID="lblPercent" runat="server" /></div>

                    <div class="stu-result-status my-3">
                        <asp:Label ID="lblStatus" runat="server" CssClass="badge fs-6" />
                    </div>

                    <div class="small text-muted">
                        <i class="bi bi-clock-history me-1"></i><asp:Label ID="lblDetail" runat="server" />
                    </div>

                    <div class="d-flex justify-content-center flex-wrap gap-2 mt-4">
                        <asp:HyperLink ID="hlRetry" runat="server" CssClass="btn btn-primary px-4" Text="Làm lại bài kiểm tra" Visible="false" />
                        <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-outline-secondary px-4">
                            <i class="bi bi-list-ul me-1"></i> Danh sách bài kiểm tra
                        </a>
                    </div>
                </div>

                <asp:Panel ID="pnlNote" runat="server" Visible="false" CssClass="stu-banner is-info mb-4">
                    <i class="bi bi-lightbulb-fill fs-5"></i>
                    <span>Đáp án đúng sẽ được hiển thị khi bạn đạt điểm yêu cầu hoặc đã dùng hết số lượt làm bài.</span>
                </asp:Panel>

                <!-- Review Section -->
                <div class="stu-section-heading mb-3">
                    <h2 class="stu-section-title">
                        <i class="bi bi-journal-check"></i> Chi tiết bài làm
                    </h2>
                </div>

                <asp:Repeater ID="rptReview" runat="server">
                    <ItemTemplate>
                        <div class='stu-review-card <%# (bool)Eval("IsCorrect") ? "is-correct" : "is-wrong" %>'>
                            <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                                <div class="fw-semibold text-dark">
                                    <span class="stu-question-num me-2">Câu <%# Container.ItemIndex + 1 %></span>
                                    <span class="pre-line"><%#: Eval("QuestionContent") %></span>
                                </div>
                                <span class='stu-badge text-nowrap flex-shrink-0 <%# (bool)Eval("IsCorrect") ? "stu-badge-mint" : "stu-badge-rose" %>'>
                                    <i class='bi <%# (bool)Eval("IsCorrect") ? "bi-check-circle-fill" : "bi-x-circle-fill" %>'></i>
                                    <%# (bool)Eval("IsCorrect") ? "Đúng" : "Sai" %> · <%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("EarnedPoints")) %>/<%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("Points")) %>
                                </span>
                            </div>

                            <div class='stu-review-answer <%# (bool)Eval("IsCorrect") ? "is-correct" : "is-wrong" %>'>
                                <i class='bi <%# (bool)Eval("IsCorrect") ? "bi-check2" : "bi-x-lg" %>'></i>
                                <span>
                                    Bạn chọn: <strong><%#: Eval("ChosenText") == null ? "(Không trả lời)" : Eval("ChosenText") %></strong>
                                </span>
                            </div>

                            <div class='stu-review-answer is-correct <%# Eval("CorrectText") == null || (bool)Eval("IsCorrect") ? "d-none" : "" %>'>
                                <i class="bi bi-patch-check-fill"></i>
                                <span>
                                    Đáp án đúng: <strong><%#: Eval("CorrectText") %></strong>
                                </span>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </asp:Panel>
        </div>
    </div>
</asp:Content>
