// File: Instructor/CourseCreate.aspx.cs
using System;
using System.Web;
using System.Web.UI.WebControls;
using EduOnline.BLL;
using EduOnline.Helpers;
using EduOnline.Models;

namespace EduOnline.Instructor
{
    /// <summary>Tạo khóa học mới (không có ?id) hoặc sửa khóa học của mình (?id=...).</summary>
    public partial class CourseCreate : InstructorPage
    {
        private readonly CourseBLL _bll = new CourseBLL();

        /// <summary>ID khóa học đang sửa (0 = đang tạo mới). Quyền sở hữu được BLL kiểm tra.</summary>
        private int EditingId
        {
            get
            {
                int id;
                return int.TryParse(Request.QueryString["id"], out id) && id > 0 ? id : 0;
            }
        }

        private bool ImageOnly { get { return Request.QueryString["image"] == "1"; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            Course editing = null;
            if (EditingId > 0)
            {
                string error;
                editing = ImageOnly ? _bll.GetForView(EditingId) : _bll.GetForEdit(EditingId, out error);
                if (ImageOnly && editing != null && editing.InstructorID != AuthHelper.CurrentUserId) editing = null;
                if (editing == null)
                {
                    // Không phải khóa học của mình, hoặc đang chờ duyệt/đã xuất bản
                    Response.Redirect("~/Instructor/MyCourses.aspx");
                    return;
                }
            }

            FillDropdowns(editing);

            if (editing != null)
            {
                lblTitle.Text = ImageOnly ? "Đổi ảnh khóa học" : "Chỉnh sửa khóa học";
                if (ImageOnly)
                {
                    pnlCourseDetails.Visible = false;
                    btnSaveDraft.Visible = false;
                    btnSubmit.Visible = false;
                    btnSaveThumbnail.Visible = true;
                }
                txtName.Text = editing.CourseName;
                txtDescription.Text = editing.Description;
                ddlCategory.SelectedValue = editing.CategoryID.ToString();
                ddlLevel.SelectedValue = editing.Level;
                if (!string.IsNullOrEmpty(editing.Thumbnail))
                {
                    imgThumb.Visible = true;
                    imgThumb.ImageUrl = FormatHelper.Thumb(editing.Thumbnail);
                }
            }
        }

        /// <summary>Danh mục: chỉ các danh mục đang hiển thị (cộng danh mục hiện tại của khóa học khi sửa).</summary>
        private void FillDropdowns(Course editing)
        {
            foreach (Category c in new CategoryBLL().GetAll())
            {
                bool isCurrent = editing != null && c.CategoryID == editing.CategoryID;
                if (c.Status || isCurrent)
                    ddlCategory.Items.Add(new ListItem(c.CategoryName + (c.Status ? "" : " (đã ẩn)"), c.CategoryID.ToString()));
            }
            foreach (string level in CourseBLL.Levels)
                ddlLevel.Items.Add(new ListItem(level, level));
        }

        protected void btnSaveDraft_Click(object sender, EventArgs e)
        {
            Save(false);
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            Save(true);
        }

        protected void btnSaveThumbnail_Click(object sender, EventArgs e)
        {
            if (!fuThumbnail.HasFile)
            {
                ShowError("Vui lòng chọn ảnh mới.");
                return;
            }
            string error;
            if (!_bll.UpdateThumbnail(EditingId, fuThumbnail.PostedFile, out error))
            {
                ShowError(error);
                return;
            }
            Response.Redirect("~/Instructor/MyCourses.aspx?msg=thumbsaved");
        }

        private void Save(bool submitAfterSave)
        {
            if (!Page.IsValid) return;

            int categoryId;
            if (!int.TryParse(ddlCategory.SelectedValue, out categoryId))
            {
                ShowError("Vui lòng chọn danh mục.");
                return;
            }

            // Chỉ truyền file nếu người dùng thật sự chọn file mới
            HttpPostedFile file = fuThumbnail.HasFile ? fuThumbnail.PostedFile : null;

            string error;
            int courseId = EditingId;

            if (courseId > 0)
            {
                if (!_bll.Update(courseId, txtName.Text, txtDescription.Text, categoryId,
                                 ddlLevel.SelectedValue, file, out error))
                {
                    ShowError(error);
                    return;
                }
            }
            else
            {
                if (!_bll.Create(txtName.Text, txtDescription.Text, categoryId,
                                 ddlLevel.SelectedValue, file, out courseId, out error))
                {
                    ShowError(error);
                    return;
                }
            }

            if (submitAfterSave)
            {
                if (!_bll.Submit(courseId, out error))
                {
                    // Dữ liệu đã được lưu (Bản nháp) nhưng chưa gửi duyệt được, ví dụ chưa có bài giảng
                    Response.Redirect("~/Instructor/MyCourses.aspx?msg=submitfail");
                    return;
                }
                Response.Redirect("~/Instructor/MyCourses.aspx?msg=submitted");
            }
            else
            {
                Response.Redirect("~/Instructor/MyCourses.aspx?msg=saved");
            }
        }

        private void ShowError(string text)
        {
            pnlMessage.Visible = true;
            lblMessage.Text = Server.HtmlEncode(text);
        }
    }
}
