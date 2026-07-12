using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
namespace online_auction_system
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\online auction system\App_Data\Database1.mdf;Integrated Security=True;User Instance=True");

        protected void Page_Load(object sender, EventArgs e)
        {

        }

       
        protected void btnRegister_Click(object sender, EventArgs e)
        {
                        try
            {
                String query = "INSERT INTO register (Username,Firstname,Lastname,Password,RePassword,Email) VALUES (@Username,@Firstname,@Lastname,@Password,@RePassword,@Email)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Username", user.Text);
                cmd.Parameters.AddWithValue("@Firstname", ftxt.Text);
                cmd.Parameters.AddWithValue("@Lastname", ltxt.Text);
                cmd.Parameters.AddWithValue("@Password", pass.Text);
                cmd.Parameters.AddWithValue("@RePassword", repass.Text);
                cmd.Parameters.AddWithValue("@Email", email.Text);
                con.Open();
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Registration successfully');</script>");
            }
            catch (Exception ex)
            {

                Response.Write("gh " + ex.Message);

            }
            finally
            {
                con.Close();

            }
        }
        }
    }
