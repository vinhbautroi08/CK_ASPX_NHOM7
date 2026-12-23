\# EduOnline — ASP.NET Web Forms (.NET Framework 4.8) UI Guidelines

\## Project Structure

\- Solution: `EduOnline.slnx` | Web Project: `EduOnline/EduOnline.csproj`

\- Master Pages: `MasterPage.master` (Public/Student), `AdminMaster.master`, `InstructorMaster.master`

\- Styles & Scripts: `Content/css/site.css`, `Content/css/auth.css`, `Content/js/dashboard.js`, `Content/js/learning.js`

\- Reusable Controls: `Controls/CourseGrid.ascx`

\- Backend layers (DO NOT TOUCH): `BLL/`, `DAL/`, `Models/`, `Helpers/`, `*.aspx.cs`, `*.aspx.designer.cs`

\## Design System (Unified Across All Worktrees)

\- Framework: Bootstrap 5.3 + Bootstrap Icons (loaded via CDN in MasterPages) + Google Fonts (`Plus Jakarta Sans` or `Be Vietnam Pro` for clean Vietnamese typography).

\- Aesthetic: Modern EdTech platform — clean card layouts, soft pastel accents, subtle shadows (`0 4px 20px rgba(0,0,0,0.05)`), rounded corners (`12px` cards, `8px` inputs/buttons).

\- Palette (CSS Variables in `site.css`):

  \- Primary: `#4F46E5` (Indigo) / Hover: `#4338CA`

  \- Secondary / Soft Accent: `#EEF2FF` (Pastel Indigo), `#ECFDF5` (Pastel Mint for completed/success)

  \- Background: `#F8FAFC` | Surface/Card: `#FFFFFF` | Text: `#0F172A` / Muted: `#64748B`

\## Strict ASP.NET Web Forms Rules (CRITICAL)

1\. **NEVER** rename, remove, or change `ID`, `runat="server"`, `DataKeyNames`, `OnClick`, `OnCommand`, `OnRowCommand`, `OnPageIndexChanging`, or `<%# Eval(...) %>` expressions on any `<asp:...>` or `<uc:...>` control.

2\. **NEVER** modify `*.aspx.cs`, `*.aspx.designer.cs`, `*.master.cs`, or C# business logic.

3\. **NEVER** remove or rename `<asp:ContentPlaceHolder>` IDs in `.master` files.

4\. Style `<asp:GridView>` by adding `CssClass="table table-hover align-middle modern-table" GridLines="None"` and wrapping in `<div class="table-responsive card-table">`, without breaking `<Columns>` bindings.

5\. Style `<asp:Button>` and `<asp:LinkButton>` using `CssClass` only.

6\. Ensure full Vietnamese diacritics display cleanly (`Be Vietnam Pro` font) and keep responsive layout on desktop & mobile.

