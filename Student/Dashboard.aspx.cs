using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace JobPortal.Student
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if student is logged in
                if (!IsStudentLoggedIn())
                {
                    //Response.Redirect("Login.aspx");
                    return;
                }

                LoadDashboardData();
                LoadRecentApplications();
                LoadRecommendedJobs();
                LoadUpcomingDeadlines();
                CalculateProfileStrength();
            }
        }

        private bool IsStudentLoggedIn()
        {
            return Session["StudentID"] != null &&
                   Session["UserType"] != null &&
                   Session["UserType"].ToString() == "Student";
        }

        private void LoadDashboardData()
        {
            int studentId = GetStudentId();

            // Set welcome message
            lblWelcome.Text = "Hello, " + Session["StudentName"] + "!";
            lblEmail.Text = Session["StudentEmail"]?.ToString() ?? "No email";

            // Get student details for member since
            DataTable studentData = GetStudentDetails(studentId);
            if (studentData.Rows.Count > 0)
            {
                DateTime createdDate = Convert.ToDateTime(studentData.Rows[0]["CreatedDate"]);
                lblMemberSince.Text = createdDate.ToString("MMMM yyyy");

                // Set profile image
                if (studentData.Rows[0]["ProfileImage"] != DBNull.Value &&
                    !string.IsNullOrEmpty(studentData.Rows[0]["ProfileImage"].ToString()))
                {
                    imgProfile.ImageUrl = studentData.Rows[0]["ProfileImage"].ToString();
                }
            }

            // Load statistics
            LoadStatistics(studentId);
        }

        private void LoadStatistics(int studentId)
        {
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                // Total Applications
                string query1 = @"SELECT COUNT(*) FROM Applications WHERE StudentID = @StudentID";
                SqlCommand cmd1 = new SqlCommand(query1, conn);
                cmd1.Parameters.AddWithValue("@StudentID", studentId);
                lblTotalApplications.Text = cmd1.ExecuteScalar().ToString();

                // Shortlisted Applications
                string query2 = @"SELECT COUNT(*) FROM Applications 
                                WHERE StudentID = @StudentID AND Status = 'Shortlisted'";
                SqlCommand cmd2 = new SqlCommand(query2, conn);
                cmd2.Parameters.AddWithValue("@StudentID", studentId);
                lblShortlisted.Text = cmd2.ExecuteScalar().ToString();

                // Pending Applications (Applied status)
                string query3 = @"SELECT COUNT(*) FROM Applications 
                                WHERE StudentID = @StudentID AND Status = 'Applied'";
                SqlCommand cmd3 = new SqlCommand(query3, conn);
                cmd3.Parameters.AddWithValue("@StudentID", studentId);
                lblPending.Text = cmd3.ExecuteScalar().ToString();

                // Available Jobs (not applied to, active, and not expired)
                string query4 = @"SELECT COUNT(*) FROM Jobs j
                                WHERE j.IsActive = 1 
                                AND j.LastDate >= GETDATE()
                                AND j.JobID NOT IN (
                                    SELECT JobID FROM Applications 
                                    WHERE StudentID = @StudentID
                                )";
                SqlCommand cmd4 = new SqlCommand(query4, conn);
                cmd4.Parameters.AddWithValue("@StudentID", studentId);
                lblAvailableJobs.Text = cmd4.ExecuteScalar().ToString();
            }
        }

        private void LoadRecentApplications()
        {
            int studentId = GetStudentId();

            string query = @"SELECT TOP 5 a.ApplicationID, a.JobID, a.AppliedDate, a.Status, 
                           j.Title, c.CompanyName
                           FROM Applications a
                           INNER JOIN Jobs j ON a.JobID = j.JobID
                           INNER JOIN Companies c ON j.CompanyID = c.CompanyID
                           WHERE a.StudentID = @StudentID
                           ORDER BY a.AppliedDate DESC";

            SqlParameter[] parameters = { new SqlParameter("@StudentID", studentId) };
            DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

            gvRecentApplications.DataSource = dt;
            gvRecentApplications.DataBind();
        }

        protected void gvRecentApplications_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Find status badge
                Label lblStatus = e.Row.FindControl("lblStatus") as Label;
                if (lblStatus != null)
                {
                    string status = lblStatus.Text;
                    HtmlGenericControl badge = e.Row.FindControl("statusBadge") as HtmlGenericControl;

                    if (badge != null)
                    {
                        switch (status.ToLower())
                        {
                            case "applied":
                                badge.Attributes["class"] = "badge bg-secondary";
                                break;
                            case "shortlisted":
                                badge.Attributes["class"] = "badge bg-success";
                                break;
                            case "rejected":
                                badge.Attributes["class"] = "badge bg-danger";
                                break;
                            case "selected":
                                badge.Attributes["class"] = "badge bg-primary";
                                break;
                            default:
                                badge.Attributes["class"] = "badge bg-secondary";
                                break;
                        }
                    }
                }
            }
        }

        private void LoadRecommendedJobs()
        {
            int studentId = GetStudentId();

            // Get student skills
            string skillsQuery = "SELECT Skills FROM Student WHERE StudentID = @StudentID";
            SqlParameter[] skillParams = { new SqlParameter("@StudentID", studentId) };
            DataTable skillsDt = DatabaseHelper.ExecuteQuery(skillsQuery, skillParams);

            string studentSkills = "";
            if (skillsDt.Rows.Count > 0 && skillsDt.Rows[0]["Skills"] != DBNull.Value)
            {
                studentSkills = skillsDt.Rows[0]["Skills"].ToString();
            }

            // Get recommended jobs based on skills and not applied yet
            string query = @"SELECT TOP 3 j.JobID, j.Title, j.JobType, j.Location, j.Salary, 
                           j.LastDate, c.CompanyName
                           FROM Jobs j
                           INNER JOIN Companies c ON j.CompanyID = c.CompanyID
                           WHERE j.IsActive = 1 
                           AND j.LastDate >= GETDATE()
                           AND j.JobID NOT IN (
                               SELECT JobID FROM Applications 
                               WHERE StudentID = @StudentID
                           )
                           ORDER BY NEWID()"; // Random order for variety

            SqlParameter[] parameters = { new SqlParameter("@StudentID", studentId) };
            DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

            rptRecommendedJobs.DataSource = dt;
            rptRecommendedJobs.DataBind();
        }

        private void LoadUpcomingDeadlines()
        {
            int studentId = GetStudentId();

            string query = @"SELECT TOP 3 j.JobID, j.Title, j.LastDate, c.CompanyName
                           FROM Jobs j
                           INNER JOIN Companies c ON j.CompanyID = c.CompanyID
                           WHERE j.IsActive = 1 
                           AND j.LastDate >= GETDATE()
                           AND j.JobID NOT IN (
                               SELECT JobID FROM Applications 
                               WHERE StudentID = @StudentID
                           )
                           AND DATEDIFF(day, GETDATE(), j.LastDate) <= 7
                           ORDER BY j.LastDate ASC";

            SqlParameter[] parameters = { new SqlParameter("@StudentID", studentId) };
            DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

            rptDeadlines.DataSource = dt;
            rptDeadlines.DataBind();
        }

        private void CalculateProfileStrength()
        {
            int studentId = GetStudentId();
            int percentage = 0;

            string query = @"SELECT Skills, ResumePath, University, GraduationYear, ProfileImage 
                           FROM Student WHERE StudentID = @StudentID";

            SqlParameter[] parameters = { new SqlParameter("@StudentID", studentId) };
            DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];

                // Basic info (always true if logged in)
                percentage += 25;

                // Education (25%)
                if (row["University"] != DBNull.Value && !string.IsNullOrEmpty(row["University"].ToString()))
                    percentage += 25;

                // Skills (25%)
                if (row["Skills"] != DBNull.Value && !string.IsNullOrEmpty(row["Skills"].ToString()))
                    percentage += 25;

                // Resume (25%)
                if (row["ResumePath"] != DBNull.Value && !string.IsNullOrEmpty(row["ResumePath"].ToString()))
                    percentage += 25;
            }

            lblProfilePercentage.Text = percentage.ToString() + "%";
        }

        public int GetProfilePercentage()
        {
            int studentId = GetStudentId();
            int percentage = 0;

            string query = @"SELECT Skills, ResumePath, University, GraduationYear 
                           FROM Student WHERE StudentID = @StudentID";

            SqlParameter[] parameters = { new SqlParameter("@StudentID", studentId) };
            DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];

                // Basic info (always true if logged in)
                percentage += 25;

                // Education (25%)
                if (row["University"] != DBNull.Value && !string.IsNullOrEmpty(row["University"].ToString()))
                    percentage += 25;

                // Skills (25%)
                if (row["Skills"] != DBNull.Value && !string.IsNullOrEmpty(row["Skills"].ToString()))
                    percentage += 25;

                // Resume (25%)
                if (row["ResumePath"] != DBNull.Value && !string.IsNullOrEmpty(row["ResumePath"].ToString()))
                    percentage += 25;
            }

            return percentage;
        }

        private DataTable GetStudentDetails(int studentId)
        {
            string query = @"SELECT Name, Email, CreatedDate, ProfileImage, ResumePath 
                           FROM Student WHERE StudentID = @StudentID";

            SqlParameter[] parameters = { new SqlParameter("@StudentID", studentId) };
            return DatabaseHelper.ExecuteQuery(query, parameters);
        }

        private int GetStudentId()
        {
            return Session["StudentID"] != null ? Convert.ToInt32(Session["StudentID"]) : 0;
        }

        // Formatting methods for display
        public string FormatDate(object date)
        {
            if (date == DBNull.Value || date == null)
                return "N/A";

            return Convert.ToDateTime(date).ToString("dd MMM yyyy");
        }

        public string FormatTimeAgo(object date)
        {
            if (date == DBNull.Value || date == null)
                return "";

            DateTime appliedDate = Convert.ToDateTime(date);
            TimeSpan timeDiff = DateTime.Now - appliedDate;

            if (timeDiff.TotalDays >= 7)
                return appliedDate.ToString("dd MMM");
            else if (timeDiff.TotalDays >= 1)
                return $"{(int)timeDiff.TotalDays} days ago";
            else if (timeDiff.TotalHours >= 1)
                return $"{(int)timeDiff.TotalHours} hours ago";
            else if (timeDiff.TotalMinutes >= 1)
                return $"{(int)timeDiff.TotalMinutes} minutes ago";
            else
                return "Just now";
        }

        public string FormatDaysLeft(object lastDate)
        {
            if (lastDate == DBNull.Value || lastDate == null)
                return "N/A";

            DateTime deadline = Convert.ToDateTime(lastDate);
            int daysLeft = (deadline - DateTime.Now).Days;

            if (daysLeft < 0)
                return "Expired";
            else if (daysLeft == 0)
                return "Today";
            else if (daysLeft == 1)
                return "1 day";
            else
                return $"{daysLeft} days";
        }

        // Event Handlers
        protected void rptRecommendedJobs_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Apply")
            {
                int jobId = Convert.ToInt32(e.CommandArgument);
                Response.Redirect($"Apply.aspx?JobID={jobId}");
            }
        }

        protected void btnWithdraw_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string[] args = btn.CommandArgument.ToString().Split('|');

            if (args.Length == 2)
            {
                int applicationId = Convert.ToInt32(args[0]);
                int jobId = Convert.ToInt32(args[1]);

                // Delete the application
                string query = "DELETE FROM Applications WHERE ApplicationID = @ApplicationID AND StudentID = @StudentID";
                SqlParameter[] parameters = {
                    new SqlParameter("@ApplicationID", applicationId),
                    new SqlParameter("@StudentID", GetStudentId())
                };

                int result = DatabaseHelper.ExecuteNonQuery(query, parameters);

                if (result > 0)
                {
                    // Refresh the page
                    Response.Redirect("Dashboard.aspx");
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear all sessions
            Session.Clear();
            Session.Abandon();

            // Clear cookies
            if (Request.Cookies["StudentEmail"] != null)
            {
                Response.Cookies["StudentEmail"].Expires = DateTime.Now.AddDays(-1);
            }

            // Redirect to login
            Response.Redirect("Login.aspx");
        }
    }
}