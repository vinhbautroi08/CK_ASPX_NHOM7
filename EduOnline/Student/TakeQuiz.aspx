<%@ Page Title="Làm bài kiểm tra - EduOnline" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="TakeQuiz.aspx.cs" Inherits="EduOnline.Student.TakeQuiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet" />
    <link href='<%= ResolveUrl("~/Content/css/student.css") %>' rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="stu-page">
        <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="container py-5">
            <div class="stu-empty mx-auto" style="max-width:560px;">
                <div class="stu-empty-icon"><i class="bi bi-exclamation-circle"></i></div>
                <h1 class="h4 fw-bold mb-2"><asp:Label ID="lblError" runat="server" /></h1>
                <a href="~/Student/MyQuizzes.aspx" runat="server" class="btn btn-primary mt-3 px-4">
                    <i class="bi bi-arrow-left me-1"></i> Về danh sách bài kiểm tra
                </a>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlQuiz" runat="server">
            <!-- Thanh thời gian cố định -->
            <div class="stu-quiz-bar sticky-top" style="top:62px; z-index:900;">
                <div class="container d-flex justify-content-between align-items-center flex-wrap gap-2">
                    <div class="d-flex align-items-center gap-3 min-w-0">
                        <span class="fw-bold text-truncate"><asp:Label ID="lblQuizName" runat="server" /></span>
                        <span id="answeredCounter" class="badge bg-light text-dark d-none d-sm-inline-flex align-items-center gap-1 rounded-pill px-3 py-2 fw-semibold">
                            <i class="bi bi-check2-square text-primary"></i> <span>0/0 đã chọn</span>
                        </span>
                    </div>
                    <div class="d-flex align-items-center gap-2">
                        <span class="small text-white-50 d-none d-md-inline">Thời gian còn lại:</span>
                        <span id="timer" class="badge stu-timer-pill bg-warning text-dark"
                              data-seconds="<%= RemainingSeconds %>">--:--</span>
                    </div>
                </div>
            </div>

            <div class="container py-4 py-lg-5" style="max-width:860px;">
                <div class="stu-banner is-info mb-4">
                    <i class="bi bi-info-circle-fill fs-5"></i>
                    <span><asp:Label ID="lblInfo" runat="server" /></span>
                </div>

                <asp:Repeater ID="rptQuestions" runat="server" OnItemDataBound="rptQuestions_ItemDataBound">
                    <ItemTemplate>
                        <div class="stu-question-card" data-question-card="true">
                            <div class="stu-question-head">
                                <span class="stu-question-num">
                                    <i class="bi bi-question-circle"></i> Câu <%# Container.ItemIndex + 1 %>
                                </span>
                                <span class="stu-badge stu-badge-slate">
                                    <%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("Points")) %> điểm
                                </span>
                            </div>

                            <div class="stu-question-text pre-line"><%#: Eval("QuestionContent") %></div>

                            <div class="stu-options-list">
                                <asp:Repeater ID="rptAnswers" runat="server">
                                    <ItemTemplate>
                                        <label class="stu-option form-check" for='a_<%# Eval("AnswerID") %>'>
                                            <input class="form-check-input" type="radio" name='q_<%# Eval("QuestionID") %>'
                                                   id='a_<%# Eval("AnswerID") %>' value='<%# Eval("AnswerID") %>' />
                                            <span class="form-check-label"><%#: Eval("AnswerContent") %></span>
                                        </label>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <div class="stu-submit-card">
                    <div class="small text-muted mb-3">
                        <i class="bi bi-shield-check me-1"></i>
                        Câu bỏ trống sẽ không được tính điểm. Hệ thống sẽ tự động nộp bài khi hết giờ.
                    </div>
                    <asp:Button ID="btnSubmit" runat="server" Text="Nộp bài kiểm tra" CssClass="btn btn-primary btn-lg px-5"
                        OnClientClick="return window.autoSubmit || confirm('Bạn chắc chắn muốn nộp bài? Sau khi nộp sẽ không sửa được.');"
                        OnClick="btnSubmit_Click" />
                </div>
            </div>

            <script>
                (function () {
                    // Đếm ngược thời gian làm bài
                    var el = document.getElementById('timer');
                    if (el) {
                        var left = parseInt(el.getAttribute('data-seconds'), 10) || 0;
                        var btn = document.getElementById('<%= btnSubmit.ClientID %>');

                        function fmt(s) {
                            var m = Math.floor(s / 60), r = s % 60;
                            return (m < 10 ? '0' : '') + m + ':' + (r < 10 ? '0' : '') + r;
                        }
                        function tick() {
                            el.textContent = fmt(Math.max(left, 0));
                            if (left <= 60) el.className = 'badge stu-timer-pill bg-danger text-white';
                            if (left <= 0) {
                                window.autoSubmit = true;   // hết giờ: tự nộp, không hỏi xác nhận
                                if (btn) btn.click();
                                return;
                            }
                            left--;
                            setTimeout(tick, 1000);
                        }
                        tick();
                    }

                    // Đánh dấu đáp án đã chọn & đếm số câu đã trả lời
                    var cards = document.querySelectorAll('[data-question-card="true"]');
                    var counterWrap = document.getElementById('answeredCounter');
                    var counterSpan = counterWrap ? counterWrap.querySelector('span') : null;

                    function updateSelectionUI() {
                        var answered = 0;
                        cards.forEach(function (card) {
                            var hasChecked = false;
                            var opts = card.querySelectorAll('.stu-option');
                            opts.forEach(function (opt) {
                                var input = opt.querySelector('input[type="radio"]');
                                var selected = input && input.checked;
                                opt.classList.toggle('is-selected', !!selected);
                                if (selected) hasChecked = true;
                            });
                            card.classList.toggle('is-answered', hasChecked);
                            if (hasChecked) answered++;
                        });
                        if (counterSpan) {
                            counterSpan.textContent = answered + '/' + cards.length + ' đã chọn';
                        }
                    }

                    document.addEventListener('change', function (e) {
                        if (e.target && e.target.matches('.stu-option input[type="radio"]')) {
                            updateSelectionUI();
                        }
                    });
                    updateSelectionUI();
                })();
            </script>
        </asp:Panel>
    </div>
</asp:Content>
