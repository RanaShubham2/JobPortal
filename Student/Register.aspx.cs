using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web;
using System.Web.Security;
using System.Web.UI.WebControls;

namespace JobPortal.Student
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //if (!IsPostBack)
            //{
            //    // Initialize graduation years dropdown
            //    for (int year = DateTime.Now.Year; year <= DateTime.Now.Year + 5; year++)
            //    {
            //        ddlGraduationYear.Items.Add(year.ToString());
            //    }
            //}
            LoadGraduationYears();
        }
        private void LoadGraduationYears()
        {
            ddlGraduationYear.Items.Clear();
            ddlGraduationYear.Items.Add(new ListItem("Select Year", ""));

            int currentYear = DateTime.Now.Year;
            for (int year = currentYear; year <= currentYear + 5; year++)
            {
                ddlGraduationYear.Items.Add(new ListItem(year.ToString(), year.ToString()));
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                // Check if email already exists
                if (IsEmailExists(txtEmail.Text))
                {
                    lblMessage.Text = "Email already registered!";
                    lblMessage.CssClass = "alert alert-danger";
                    return;
                }

                // Hash password
                string hashedPassword = FormsAuthentication.HashPasswordForStoringInConfigFile(txtPassword.Text, "MD5");

                // Save resume if uploaded
                string resumePath = "";
                if (fileResume.HasFile)
                {
                    string fileName = Path.GetFileName(fileResume.FileName);
                    string fileExtension = Path.GetExtension(fileName).ToLower();

                    // Validate file type
                    if (fileExtension == ".pdf" || fileExtension == ".doc" || fileExtension == ".docx")
                    {
                        // Ensure Resumes folder exists
                        string resumesFolder = Server.MapPath("~/Resumes/");
                        if (!Directory.Exists(resumesFolder))
                        {
                            Directory.CreateDirectory(resumesFolder);
                        }

                        // Save file with unique name
                        string uniqueFileName = Guid.NewGuid().ToString() + fileExtension;
                        string filePath = Path.Combine(resumesFolder, uniqueFileName);
                        fileResume.SaveAs(filePath);

                        resumePath = "~/Resumes/" + uniqueFileName;
                    }
                    else
                    {
                        lblMessage.Text = "Please upload PDF or Word documents only!";
                        lblMessage.CssClass = "alert alert-danger";
                        return;
                    }
                }

                // Insert into database
                string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"INSERT INTO Student (Name, Email, Password, Mobile, Skills, Education, 
                               University, GraduationYear, ResumePath, IsActive, IsApproved, CreatedDate) 
                               VALUES (@Name, @Email, @Password, @Mobile, @Skills, @Education, 
                               @University, @GraduationYear, @ResumePath, 1, 0, GETDATE())";


                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());
                    cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text.Trim());
                    cmd.Parameters.AddWithValue("@Skills", txtSkills.Text.Trim());
                    cmd.Parameters.AddWithValue("@Education", ddlEducation.SelectedValue);
                    cmd.Parameters.AddWithValue("@University", txtUniversity.Text.Trim());
                    cmd.Parameters.AddWithValue("@GraduationYear", ddlGraduationYear.SelectedValue);
                    cmd.Parameters.AddWithValue("@ResumePath", resumePath);

                    conn.Open();
                    int result = cmd.ExecuteNonQuery();

                    if (result > 0)
                    {
                        lblMessage.Text = "Registration successful! Please wait for admin approval.";
                        lblMessage.CssClass = "alert alert-success";
                        ClearForm();
                        Response.Redirect("login.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "Registration failed!";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.CssClass = "alert alert-danger";
            }
        }

        private bool IsEmailExists(string email)
        {
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["JobPortalDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT COUNT(*) FROM Student WHERE Email = @Email";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Email", email);

                conn.Open();
                int count = (int)cmd.ExecuteScalar();
                return count > 0;
            }
        }

        private void ClearForm()
        {
            txtName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            txtMobile.Text = "";
            txtSkills.Text = "";
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ClearForm();
        }


    }
}