<%@ Page Title="Câu hỏi - Giảng viên" Language="C#" MasterPageFile="~/InstructorMaster.master" AutoEventWireup="true" CodeBehind="QuizQuestions.aspx.cs" Inherits="EduOnline.Instructor.QuizQuestions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dash-page-header">
        <div>
            <h1 class="dash-page-title">Câu hỏi trắc nghiệm</h1>
            <p class="dash-page-subtitle">
                Bài kiểm tra: <asp:Label ID="lblQuizName" runat="server" CssClass="fw-semibold text-dark" />
                <asp:Label ID="lblSummary" runat="server" CssClass="badge badge-pastel-indigo ms-2" />
            </p>
        </div>
        <div class="dash-page-actions">
            <asp:HyperLink ID="hlBack" runat="server" CssClass="btn btn-outline-secondary" Text="← Danh sách bài kiểm tra" />
        </div>
    </div>

    <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert alert-success mb-4">
        <asp:Label ID="lblMessage" runat="server" />
    </asp:Panel>

    <asp:Panel ID="pnlLocked" runat="server" Visible="false" CssClass="alert alert-warning mb-4">
        <i class="bi bi-lock-fill me-2"></i>Bài kiểm tra đã có học viên làm nên <strong>không thể thêm, sửa hoặc xóa câu hỏi</strong> để không làm sai lệch điểm đã chấm.
        Nếu cần thay đổi, hãy tạo một bài kiểm tra mới.
    </asp:Panel>

    <div class="row g-4">
        <!-- Form thêm / sửa câu hỏi -->
        <asp:Panel ID="pnlForm" runat="server" CssClass="col-lg-5">
            <div class="dash-card dash-form-sticky">
                <div class="dash-card-header">
                    <h2 class="dash-card-title"><i class="bi bi-patch-question"></i><span><asp:Label ID="lblFormTitle" runat="server" Text="Thêm câu hỏi" /></span></h2>
                </div>
                <div class="dash-card-body">
                    <asp:HiddenField ID="hfId" runat="server" Value="0" />
                    <div class="mb-3">
                        <label class="form-label" for="<%= txtContent.ClientID %>">Nội dung câu hỏi</label>
                        <asp:TextBox ID="txtContent" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="2000" placeholder="Nhập câu hỏi trắc nghiệm..." />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtContent" Display="Dynamic"
                            ValidationGroup="Q" CssClass="text-danger small mt-1 d-block" ErrorMessage="Vui lòng nhập nội dung câu hỏi." />
                    </div>
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label" for="<%= txtPoints.ClientID %>">Điểm của câu hỏi</label>
                            <asp:TextBox ID="txtPoints" runat="server" CssClass="form-control" MaxLength="6" Text="1" />
                        </div>
                        <div class="col-6">
                            <label class="form-label" for="<%= ddlCorrect.ClientID %>">Đáp án đúng</label>
                            <asp:DropDownList ID="ddlCorrect" runat="server" CssClass="form-select" />
                        </div>
                    </div>

                    <label class="form-label">Các đáp án (để trống ô không dùng, cần ít nhất 2 đáp án)</label>
                    <div class="input-group mb-2"><span class="input-group-text">A</span><asp:TextBox ID="txtA1" runat="server" CssClass="form-control" MaxLength="1000" placeholder="Đáp án A" /></div>
                    <div class="input-group mb-2"><span class="input-group-text">B</span><asp:TextBox ID="txtA2" runat="server" CssClass="form-control" MaxLength="1000" placeholder="Đáp án B" /></div>
                    <div class="input-group mb-2"><span class="input-group-text">C</span><asp:TextBox ID="txtA3" runat="server" CssClass="form-control" MaxLength="1000" placeholder="Đáp án C (tùy chọn)" /></div>
                    <div class="input-group mb-4"><span class="input-group-text">D</span><asp:TextBox ID="txtA4" runat="server" CssClass="form-control" MaxLength="1000" placeholder="Đáp án D (tùy chọn)" /></div>

                    <div class="d-flex gap-2">
                        <asp:Button ID="btnSave" runat="server" Text="Lưu câu hỏi" CssClass="btn btn-primary" ValidationGroup="Q" OnClick="btnSave_Click" />
                        <asp:Button ID="btnCancel" runat="server" Text="Hủy" CssClass="btn btn-outline-secondary" Visible="false"
                            CausesValidation="false" OnClick="btnCancel_Click" />
                    </div>
                </div>
            </div>
        </asp:Panel>

        <!-- Danh sách câu hỏi -->
        <asp:Panel ID="pnlList" runat="server" CssClass="col-lg-7">
            <asp:Repeater ID="rptQuestions" runat="server" OnItemCommand="rptQuestions_ItemCommand" OnItemDataBound="rptQuestions_ItemDataBound">
                <ItemTemplate>
                    <div class="question-card">
                        <div class="d-flex justify-content-between align-items-start gap-3 mb-3">
                            <div class="fw-semibold text-dark d-flex align-items-start gap-2">
                                <span class="table-index-pill flex-shrink-0"><%# Container.ItemIndex + 1 %></span>
                                <span class="pre-line pt-1"><%#: Eval("QuestionContent") %></span>
                            </div>
                            <span class="badge badge-pastel-indigo align-self-start text-nowrap"><%#: EduOnline.Helpers.InputHelper.ScoreText(Eval("Points")) %> điểm</span>
                        </div>

                        <ul class="list-unstyled mb-3">
                            <asp:Repeater ID="rptAnswers" runat="server">
                                <ItemTemplate>
                                    <li class='answer-item <%# (bool)Eval("IsCorrect") ? "is-correct" : "" %>'>
                                        <span class="flex-shrink-0"><%# (bool)Eval("IsCorrect") ? "✔" : "○" %></span>
                                        <span><%#: Eval("AnswerContent") %></span>
                                    </li>
                                </ItemTemplate>
                            </asp:Repeater>
                        </ul>

                        <div class="d-flex justify-content-end">
                            <div class="table-actions">
                                <asp:LinkButton runat="server" CommandName="up" CommandArgument='<%# Eval("QuestionID") %>'
                                    Visible='<%# !QuizLocked %>' CssClass="btn btn-sm btn-outline-secondary" ToolTip="Lên">↑</asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="down" CommandArgument='<%# Eval("QuestionID") %>'
                                    Visible='<%# !QuizLocked %>' CssClass="btn btn-sm btn-outline-secondary" ToolTip="Xuống">↓</asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="edit" CommandArgument='<%# Eval("QuestionID") %>'
                                    Visible='<%# !QuizLocked %>' CssClass="btn btn-sm btn-outline-primary">Sửa</asp:LinkButton>
                                <asp:LinkButton runat="server" CommandName="delete" CommandArgument='<%# Eval("QuestionID") %>'
                                    Visible='<%# !QuizLocked %>' OnClientClick="return confirm('Xóa câu hỏi này?');"
                                    CssClass="btn btn-sm btn-outline-danger">Xóa</asp:LinkButton>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="dash-card dash-empty">
                <div class="dash-empty-icon"><i class="bi bi-question-circle"></i></div>
                <div class="fw-semibold text-dark">Bài kiểm tra chưa có câu hỏi nào</div>
                <div class="small mt-1">Thêm câu hỏi trắc nghiệm đầu tiên ở khung bên trái.</div>
            </asp:Panel>
        </asp:Panel>
    </div>
</asp:Content>
