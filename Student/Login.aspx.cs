
//using System;
//using System.Data;
//using System.Data.SqlClient;
//using System.Web;
//using System.Web.Security;
//using System.Web.UI;

//namespace JobPortal.Student
//{
//    public partial class Login : System.Web.UI.Page
//    {
//        protected void Page_Load(object sender, EventArgs e)
//        {
//            // Check if already logged in
//            if (IsStudentLoggedIn())
//            {
//                Response.Redirect("Dashboard.aspx");
//            }

//            if (!IsPostBack)
//            {
//                // Load remember me cookie
//                if (Request.Cookies["StudentEmail"] != null)
//                {
//                    txtEmail.Text = Request.Cookies["StudentEmail"].Value;
//                    chkRemember.Checked = true;
//                }

//                // Check for return URL
//                if (Request.QueryString["returnUrl"] != null)
//                {
//                    ViewState["ReturnUrl"] = Request.QueryString["returnUrl"];
//                }
//            }
//        }

//        protected void btnLogin_Click(object sender, EventArgs e)
//        {
//            // Validate page
//            if (!Page.IsValid)
//                return;

//            string email = txtEmail.Text.Trim();
//            string password = txtPassword.Text;

//            try
//            {
//                // Authenticate student
//                bool isAuthenticated = AuthenticateStudent(email, password);

//                if (isAuthenticated)
//                {
//                    // Get student details
//                    DataTable studentData = GetStudentByEmail(email);

//                    if (studentData.Rows.Count > 0)
//                    {
//                        DataRow row = studentData.Rows[0];

//                        // Set session variables
//                        Session["StudentID"] = row["StudentID"];
//                        Session["StudentName"] = row["Name"];
//                        Session["StudentEmail"] = row["Email"];
//                        Session["UserType"] = "Student";

//                        // Set profile image if exists
//                        if (row["ProfileImage"] != DBNull.Value && !string.IsNullOrEmpty(row["ProfileImage"].ToString()))
//                        {
//                            Session["ProfileImage"] = row["ProfileImage"].ToString();
//                        }

//                        // Set resume path if exists
//                        if (row["ResumePath"] != DBNull.Value)
//                        {
//                            Session["ResumePath"] = row["ResumePath"].ToString();
//                        }

//                        // Handle remember me cookie
//                        if (chkRemember.Checked)
//                        {
//                            HttpCookie emailCookie = new HttpCookie("StudentEmail", email);
//                            emailCookie.Expires = DateTime.Now.AddDays(30);
//                            Response.Cookies.Add(emailCookie);
//                        }
//                        else
//                        {
//                            // Clear cookie if exists
//                            if (Request.Cookies["StudentEmail"] != null)
//                            {
//                                Response.Cookies["StudentEmail"].Expires = DateTime.Now.AddDays(-1);
//                            }
//                        }

//                        // Update last login
//                        UpdateLastLogin(Convert.ToInt32(row["StudentID"]));

//                        // Clear password field
//                        txtPassword.Text = "";

//                        // Redirect
//                        string returnUrl = ViewState["ReturnUrl"] != null ?
//                                         ViewState["ReturnUrl"].ToString() :
//                                         "Default.aspx";
//                        Response.Redirect(returnUrl);
//                    }
//                }
//                else
//                {
//                    ShowMessage("Invalid email or password. Please try again.", "danger");
//                }
//            }
//            catch (Exception ex)
//            {
//                ShowMessage("An error occurred: " + ex.Message, "danger");
//                LogError("Login Error", ex.Message, email);
//            }
//        }

//        private bool AuthenticateStudent(string email, string password)
//        {
//            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

//            using (SqlConnection conn = new SqlConnection(connectionString))
//            {
//                string query = @"SELECT StudentID, Password, IsApproved, IsActive 
//                               FROM Student 
//                               WHERE Email = @Email";

//                SqlCommand cmd = new SqlCommand(query, conn);
//                cmd.Parameters.AddWithValue("@Email", email);

//                try
//                {
//                    conn.Open();
//                    SqlDataReader reader = cmd.ExecuteReader();

//                    if (reader.Read())
//                    {
//                        // Check if account is active
//                        bool isActive = Convert.ToBoolean(reader["IsActive"]);
//                        if (!isActive)
//                        {
//                            ShowMessage("Your account has been deactivated.", "danger");
//                            reader.Close();
//                            return false;
//                        }

//                        // Check if account is approved
//                        bool isApproved = Convert.ToBoolean(reader["IsApproved"]);
//                        if (!isApproved)
//                        {
//                            ShowMessage("Your account is pending admin approval.", "warning");
//                            reader.Close();
//                            return false;
//                        }

//                        // Verify password
//                        string storedPassword = reader["Password"].ToString();
//                        string inputPasswordHash = FormsAuthentication.HashPasswordForStoringInConfigFile(password, "MD5");

//                        reader.Close();

//                        if (storedPassword == inputPasswordHash)
//                        {
//                            return true;
//                        }
//                        else
//                        {
//                            // Log failed attempt
//                            LogFailedAttempt(email);
//                            return false;
//                        }
//                    }
//                    else
//                    {
//                        reader.Close();
//                        ShowMessage("No account found with this email.", "danger");
//                        return false;
//                    }
//                }
//                catch (Exception ex)
//                {
//                    throw new Exception("Authentication failed: " + ex.Message);
//                }
//            }
//        }

//        private DataTable GetStudentByEmail(string email)
//        {
//            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

//            using (SqlConnection conn = new SqlConnection(connectionString))
//            {
//                string query = @"SELECT StudentID, Name, Email, Mobile, Skills, 
//                               ResumePath, ProfileImage, CreatedDate 
//                               FROM Student 
//                               WHERE Email = @Email";

//                SqlCommand cmd = new SqlCommand(query, conn);
//                cmd.Parameters.AddWithValue("@Email", email);

//                SqlDataAdapter da = new SqlDataAdapter(cmd);
//                DataTable dt = new DataTable();
//                da.Fill(dt);

//                return dt;
//            }
//        }

//        private void UpdateLastLogin(int studentId)
//        {
//            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

//            using (SqlConnection conn = new SqlConnection(connectionString))
//            {
//                string query = "UPDATE Students SET LastLogin = GETDATE() WHERE StudentID = @StudentID";

//                SqlCommand cmd = new SqlCommand(query, conn);
//                cmd.Parameters.AddWithValue("@StudentID", studentId);

//                conn.Open();
//                cmd.ExecuteNonQuery();
//            }
//        }

//        private void LogFailedAttempt(string email)
//        {
//            // Optional: Implement failed attempt logging
//            // You can add a FailedLoginAttempts column to Students table
//        }

//        private void LogError(string action, string error, string userEmail)
//        {
//            // Optional: Implement error logging
//        }

//        private bool IsStudentLoggedIn()
//        {
//            return Session["StudentID"] != null &&
//                   Session["UserType"] != null &&
//                   Session["UserType"].ToString() == "Student";
//        }

//        private void ShowMessage(string message, string messageType)
//        {
//            pnlMessage.Visible = true;
//            lblMessage.Text = message;

//            switch (messageType.ToLower())
//            {
//                case "success":
//                    alertMessage.Attributes["class"] = "alert alert-success alert-dismissible fade show";
//                    break;
//                case "warning":
//                    alertMessage.Attributes["class"] = "alert alert-warning alert-dismissible fade show";
//                    break;
//                case "danger":
//                    alertMessage.Attributes["class"] = "alert alert-danger alert-dismissible fade show";
//                    break;
//                case "info":
//                    alertMessage.Attributes["class"] = "alert alert-info alert-dismissible fade show";
//                    break;
//                default:
//                    alertMessage.Attributes["class"] = "alert alert-info alert-dismissible fade show";
//                    break;
//            }
//        }
//    }
//}

using System;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace JobPortal.Student
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if already logged in
            if (IsStudentLoggedIn())
            {
                //Response.Redirect("Dashboard.aspx");
            }

            if (!IsPostBack)
            {
                // Load remember me cookie
                if (Request.Cookies["StudentEmail"] != null)
                {
                    txtEmail.Text = Request.Cookies["StudentEmail"].Value;
                    chkRemember.Checked = true;
                }

                // Clear any existing messages
                ClearMessage();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Clear previous messages
            ClearMessage();

            // Validate inputs
            if (string.IsNullOrEmpty(txtEmail.Text.Trim()))
            {
                ShowErrorMessage("Please enter your email address.");
                return;
            }

            if (string.IsNullOrEmpty(txtPassword.Text.Trim()))
            {
                ShowErrorMessage("Please enter your password.");
                return;
            }

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            try
            {
                // Check if email exists
                if (!IsEmailExists(email))
                {
                    ShowErrorMessage("No account found with this email address.");
                    return;
                }

                // Get student data
                DataTable studentData = GetStudentData(email);

                if (studentData.Rows.Count > 0)
                {
                    DataRow row = studentData.Rows[0];

                 
                    // Check account status
                    bool isActive = Convert.ToBoolean(row["IsActive"]);
                    if (!isActive)
                    {
                        ShowErrorMessage("Your account has been deactivated. Please contact administrator.");
                        return;
                    }
                    // Redirect to dashboard
                    Response.Redirect("Dashboard.aspx");
                    bool isApproved = Convert.ToBoolean(row["IsApproved"]);
                    if (!isApproved)
                    {
                        ShowInfoMessage("Your account is pending admin approval. You will receive an email when approved.");
                        return;

                    }
                    
                    // Verify password
                    string storedPassword = row["Password"].ToString();
                    string inputPasswordHash = FormsAuthentication.HashPasswordForStoringInConfigFile(password, "MD5");

                    if (storedPassword == inputPasswordHash)
                    {
                        // SUCCESSFUL LOGIN
                        Session["StudentID"] = row["StudentID"];
                        Session["StudentName"] = row["Name"];
                        Session["StudentEmail"] = row["Email"];
                        Session["UserType"] = "Student";

                       
                        // Set profile image if exists
                        //if (row["ProfileImage"] != DBNull.Value && !string.IsNullOrEmpty(row["ProfileImage"].ToString()))
                        //{
                        //    Session["ProfileImage"] = row["ProfileImage"].ToString();
                        //}

                        // Handle remember me
                        if (chkRemember.Checked)
                        {
                            HttpCookie emailCookie = new HttpCookie("StudentEmail", email);
                            emailCookie.Expires = DateTime.Now.AddDays(30);
                            Response.Cookies.Add(emailCookie);
                        }
                        else
                        {
                            // Clear cookie
                            if (Request.Cookies["StudentEmail"] != null)
                            {
                                Response.Cookies["StudentEmail"].Expires = DateTime.Now.AddDays(-1);
                            }
                        }

                        // Update last login
                        UpdateLastLogin(Convert.ToInt32(row["StudentID"]));

                        // Clear password field
                        txtPassword.Text = "";

                       
                    }
                    else
                    {
                        // INVALID PASSWORD
                        ShowErrorMessage("Invalid password. Please try again.");

                        // Increment failed attempts (optional)
                        IncrementFailedAttempts(email);
                    }
                }
                else
                {
                    ShowErrorMessage("Invalid email or password.");
                }
            }
            catch (SqlException sqlEx)
            {
                ShowErrorMessage("Database error. Please try again later.");
                LogError("SQL Error", sqlEx.Message, email);
            }
            catch (Exception ex)
            {
                ShowErrorMessage("An error occurred. Please try again.");
                LogError("Login Error", ex.Message, email);
            }
        }

        private bool IsEmailExists(string email)
        {
            try
            {
                string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT COUNT(*) FROM Student WHERE Email = @Email";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Email", email);

                    conn.Open();
                    int count = Convert.ToInt32(cmd.ExecuteScalar());

                    return count > 0;
                }
            }
            catch
            {
                return false;
            }
        }

        private DataTable GetStudentData(string email)
        {
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT StudentID, Name, Email, Password, IsActive, IsApproved, 
                               ProfileImage, Mobile, Skills, ResumePath, CreatedDate 
                               FROM Student
                               WHERE Email = @Email";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                return dt;
            }
        }

        private void UpdateLastLogin(int studentId)
        {
            try
            {
                string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "UPDATE Student SET LastLogin = GETDATE() WHERE StudentID = @StudentID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@StudentID", studentId);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch
            {
                // Silently fail - not critical
            }
        }

        private void IncrementFailedAttempts(string email)
        {
            // Optional: Implement failed login attempt tracking
        }

        private bool IsStudentLoggedIn()
        {
            return Session["StudentID"] != null &&
                   Session["UserType"] != null &&
                   Session["UserType"].ToString() == "Student";
        }

        // ERROR DISPLAY METHODS
        private void ShowErrorMessage(string message)
        {
            pnlMessage.Visible = true;
            lblMessage.Text = message;
            alertMessage.Attributes["class"] = "alert alert-danger alert-dismissible fade show";
        }

        private void ShowSuccessMessage(string message)
        {
            pnlMessage.Visible = true;
            lblMessage.Text = message;
            alertMessage.Attributes["class"] = "alert alert-success alert-dismissible fade show";
        }

        private void ShowInfoMessage(string message)
        {
            pnlMessage.Visible = true;
            lblMessage.Text = message;
            alertMessage.Attributes["class"] = "alert alert-info alert-dismissible fade show";
        }

        private void ShowWarningMessage(string message)
        {
            pnlMessage.Visible = true;
            lblMessage.Text = message;
            alertMessage.Attributes["class"] = "alert alert-warning alert-dismissible fade show";
        }

        private void ClearMessage()
        {
            pnlMessage.Visible = false;
            lblMessage.Text = "";
        }

        private void LogError(string errorType, string errorMessage, string email)
        {
            // Optional: Log errors to database or file
            try
            {
                string logMessage = $"{DateTime.Now}: {errorType} - {errorMessage} - User: {email}";
                System.IO.File.AppendAllText(Server.MapPath("~/App_Data/errorlog.txt"), logMessage + Environment.NewLine);
            }
            catch
            {
                // Ignore logging errors
            }
        }
    }
}