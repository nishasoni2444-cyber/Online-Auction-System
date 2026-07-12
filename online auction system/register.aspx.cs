using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace Online_Auction_System
{
    public partial class register : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
              try
            {
                string userType = DropDownList1.SelectedValue;
               
                if (userType == "UserType")
                {
                    Response.Write("<script>('Please a valid User Type or Gender')</script>");
                    return;
                }
                  String query = " Insert into register (UserType,Username,Firstname,Lastname,Password,Repassword,Email) values (@UserType,@Username,@Firstname,@Lastname,@Password,@Repassword,@Email) ";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserType", userType);
                cmd.Parameters.AddWithValue("@Username", user.Text);
              
                cmd.Parameters.AddWithValue("@Firstname", fname.Text);
                cmd.Parameters.AddWithValue("@Lastname", lname.Text);
                cmd.Parameters.AddWithValue("@Password", pass.Text);
                cmd.Parameters.AddWithValue("@Repassword", repass.Text);
                cmd.Parameters.AddWithValue("@Email", email.Text);
                con.Open();
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Registration Successfully');</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Registration Successfully');</script> " + ex.Message);
            }
            finally
            {

                con.Close();

            }
        }
        

        protected void Button2_Click(object sender, EventArgs e)
        {
            fname.Text = "";
            lname.Text = "";
            user.Text = "";
            pass.Text = "";
            repass.Text = "";
            email.Text = "";
   
        }
         }
}