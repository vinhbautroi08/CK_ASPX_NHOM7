<%@ Page Title="Làm bài kiểm tra - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="EduOnline.Student.TakeQuiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="~/Content/css/student.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="container py-5 text-center">
        <div class="edu-card p-5 mx-auto" style="max-width:480px;">
            <h1 class="h5 fw-bold mb-3"><asp:Label ID="lblError" runat="server" /></h1>
            <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-primary px-4">Về danh sách bài kiểm tra</a>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlQuiz" runat="server" style="background:var(--bg-soft);">
        <!-- Thanh thời gian cố định -->
        <div class="stu-timer-bar">
            <div class="container d-flex justify-content-between align-items-center gap-2" style="max-width:860px;">
                <div class="fw-semibold text-truncate"><asp:Label ID="lblQuizName" runat="server" /></div>
                <div class="text-nowrap small">
                    <span class="me-2" style="color:var(--night-mute);">Còn lại:</span>
                    <span id="timer" class="badge bg-warning text-dark fs-6" data-seconds="<%= RemainingSeconds %>">--:--</span>
                </div>
            </div>
        </div>

        <div class="container py-4 py-lg-5" style="max-width:860px;">
            <p class="text-muted small mb-4"><asp:Label ID="lblInfo" runat="server" /></p>

            <asp:Repeater ID="rptQuestions" runat="server" OnItemDataBound="rptQuestions_ItemDataBound">
                <ItemTemplate>
                    <div class="edu-card p-4 mb-3">
                        <div class="d-flex justify-content-between align-items-start gap-2 mb-3">
                            <div class="fw-bold">
                                <span class="text-primary me-1">Câu <%# Container.ItemIndex + 1 %>.</span>
                                <span class="pre-line"><%#: Eval("QuestionContent") %></span>
                            </div>
                            <span class="stu-badge stu-badge-submit"><%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("Points")) %> điểm</span>
                        </div>
                        <asp:Repeater ID="rptAnswers" runat="server">
                            <ItemTemplate>
                                <label class="stu-answer-row" for='a_<%# Eval("AnswerID") %>'>
                                    <input class="form-check-input" type="radio" name='q_<%# Eval("QuestionID") %>'
                                           id='a_<%# Eval("AnswerID") %>' value='<%# Eval("AnswerID") %>' />
                                    <span class="form-check-label"><%#: Eval("AnswerContent") %></span>
                                </label>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <div class="text-center my-4 pb-3">
                <asp:Button ID="btnSubmit" runat="server" Text="Nộp bài" CssClass="btn btn-primary btn-lg px-5"
                    OnClientClick="return window.autoSubmit || confirm('Bạn chắc chắn muốn nộp bài? Sau khi nộp sẽ không sửa được.');"
                    OnClick="btnSubmit_Click" />
                <div class="form-text mt-2">Câu bỏ trống sẽ không được tính điểm. Bài sẽ tự động nộp khi hết giờ.</div>
            </div>
        </div>

        <script>
            (function () {
                var el = document.getElementById('timer');
                if (!el) return;
                var left = parseInt(el.getAttribute('data-seconds'), 10) || 0;
                var btn = document.getElementById('<%= btnSubmit.ClientID %>');

                function fmt(s) {
                    var m = Math.floor(s / 60), r = s % 60;
                    return (m < 10 ? '0' : '') + m + ':' + (r < 10 ? '0' : '') + r;
                }
                function tick() {
                    el.textContent = fmt(Math.max(left, 0));
                    if (left <= 60) el.className = 'badge bg-danger fs-6';
                    if (left <= 0) {
                        window.autoSubmit = true;
                        if (btn) btn.click();
                        return;
                    }
                    left--;
                    setTimeout(tick, 1000);
                }
                tick();
            })();
        </script>
    </asp:Panel>
</asp:Content>
