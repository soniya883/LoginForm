using System;
using System.Configuration;
using System.Data.SqlClient;

namespace LoginForm
{
    public partial class Login : System.Web.UI.Page
    {
        private string ConnStr = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Session["UserId"] != null)
                Response.Redirect("Home.aspx");
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();
            string hashedPassword = HashHelper.ComputeSha256Hash(password);

            using (SqlConnection con = new SqlConnection(ConnStr))
            {
                con.Open();
                string query = "SELECT UserId, Username, PasswordHash, IsActive, IsLocked, FailedAttempts FROM Users WHERE Username = @Username";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Username", username);

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        int userId = Convert.ToInt32(reader["UserId"]);
                        string dbPasswordHash = reader["PasswordHash"].ToString();
                        bool isActive = Convert.ToBoolean(reader["IsActive"]);
                        bool isLocked = Convert.ToBoolean(reader["IsLocked"]);
                        int failedAttempts = Convert.ToInt32(reader["FailedAttempts"]);

                        reader.Close();

                        if (isLocked) { lblError.Text = "Your account is locked. Contact admin."; return; }
                        if (!isActive) { lblError.Text = "Your account is inactive."; return; }

                        if (dbPasswordHash == hashedPassword)
                        {
                            string resetAttempts = "UPDATE Users SET FailedAttempts = 0 WHERE UserId = @UserId";
                            SqlCommand resetCmd = new SqlCommand(resetAttempts, con);
                            resetCmd.Parameters.AddWithValue("@UserId", userId);
                            resetCmd.ExecuteNonQuery();

                            Session["UserId"] = userId;
                            Session["Username"] = username;
                            Response.Redirect("Home.aspx");
                        }
                        else
                        {
                            failedAttempts++;
                            string updateAttempts = "UPDATE Users SET FailedAttempts = @Attempts WHERE UserId = @UserId";
                            if (failedAttempts >= 5)
                                updateAttempts = "UPDATE Users SET FailedAttempts = @Attempts, IsLocked = 1 WHERE UserId = @UserId";

                            SqlCommand updateCmd = new SqlCommand(updateAttempts, con);
                            updateCmd.Parameters.AddWithValue("@Attempts", failedAttempts);
                            updateCmd.Parameters.AddWithValue("@UserId", userId);
                            updateCmd.ExecuteNonQuery();

                            lblError.Text = "Invalid Username or Password";
                        }
                    }
                    else
                    {
                        lblError.Text = "Invalid Username or Password";
                    }
                }
            }
        }
    }
}