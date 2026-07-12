using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.IO;
namespace Online_Auction_System
{

    public partial class buyerInformation : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                string q = @"insert into Buyers(FullName,Phone,Email,Address,City,pincode,MaxBudget,CategoryType) values (@FullName,@Phone,@Email,@Address,@City,@pincode,@MaxBudget,@CategoryType)";
                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@FullName", fullname.Text.Trim());
                cmd.Parameters.AddWithValue("@Phone", number.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", email.Text.Trim());
                cmd.Parameters.AddWithValue("@Address", address.Text.Trim());
                cmd.Parameters.AddWithValue("@City", city.Text.Trim());
                cmd.Parameters.AddWithValue("@pincode", Pincode.Text.Trim());
                cmd.Parameters.AddWithValue("@MaxBudget", string.IsNullOrEmpty(budget.Text) ? DBNull.Value : (object)Convert.ToDecimal(budget.Text));
                cmd.Parameters.AddWithValue("@CategoryType", DropDownList1.SelectedItem.Text);
                con.Open();
                int rowAffected = cmd.ExecuteNonQuery();
                if (rowAffected > 0)
                {
                    Response.Redirect("home.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Registration failed.Please try again');</script>");

                }
            }
            catch (Exception ex)
            {

                Response.Write("<script>alert('Error: " + ex.Message + " ');</script>");


            }
        }

        protected void budget_TextChanged(object sender, EventArgs e)
        {

        }
    }
}