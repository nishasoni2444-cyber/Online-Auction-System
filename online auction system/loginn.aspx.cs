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
    public partial class loginn : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
     
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {

            string userType = DropDownList1.SelectedValue;
            string username = user.Text;
            string password = pass.Text;

            if (userType == "0")
            {
                Response.Write("Please select a User Type");
            }
            if (username == "admin" && password == "admin24")
            {
                Session["UserId"] = "1";
                Session["UserType"] = "Admin";

                Response.Redirect("~/Dashboard.aspx");
                return;
            }



            String query = " Select UserId from register where Username=@Username and Password=@Password And UserType = @UserType";
            try
            {
                con.Open();

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Username", user.Text);
                cmd.Parameters.AddWithValue("@Password", pass.Text);
                cmd.Parameters.AddWithValue("@UserType", userType);
                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    int userid = Convert.ToInt32(result);
                    Session["UserId"] = userid;
                    Session["UserType"] = userType;

                    if (userType == "Seller")
                    {
                        Response.Redirect("~/sellerInformation.aspx");
                    }

                    else if (userType == "Buyer")
                    {
                        Response.Redirect("~/buyerInformation.aspx");
                    }
                    else if (userType == "Admin")
                    {
                        Response.Redirect("~/DashBoard.aspx");
                    }
                     Response.Write("<script>alert('Login Successfully');</script>");

                }
                else
                {

                    Response.Write("<script>alert('Invalid Username or Password or Usertype');</script>");

                }
            }

            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + " ');</script>");

            }
            finally
            {

                con.Close();
            }
        }

             protected void Button2_Click(object sender, EventArgs e)
        {

        }
    }
}