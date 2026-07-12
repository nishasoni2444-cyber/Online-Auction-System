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
    public partial class Contactus : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Menu1_MenuItemClick(object sender, MenuEventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                con.Open();
                string query = @"insert into Contactus (Name,Email,Subject,Message,SubmittedDate) values (@Name,@Email,@Subject,@Message, GETDATE())";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", email.Text.Trim());
                cmd.Parameters.AddWithValue("@Subject", subject.Text.Trim());
                cmd.Parameters.AddWithValue("@Message", message.Text.Trim());
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Thank You! You message has been sent successfully. ');</script>");
                ClearFields();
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
            private void ClearFields()
            {
                txtName.Text = "";
                email.Text = "";
                subject.Text = "";
                message.Text="";



        }
    }
}