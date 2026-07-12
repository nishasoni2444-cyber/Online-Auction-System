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
    public partial class payment : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\tybca54\Documents\Visual Studio 2010\Projects\Online Auction System\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True ");

   
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                loadpayment();
            }
                }
        private void loadpayment()
        {
            string winnerID = Request.QueryString["WinnerID"];
            string Product = Request.QueryString["ProductName"];
            if (!string.IsNullOrEmpty(winnerID) && !string.IsNullOrEmpty(Product))
            {
                winnnerid.Text = winnerID;
                pname.Text = Product;
                string q = "select Amount from Winners where WinnerID = @WinnerID and ProductName = @ProductName";
                SqlCommand cmd = new SqlCommand(q, con);

                cmd.Parameters.AddWithValue("@WinnerID", winnerID);
                cmd.Parameters.AddWithValue("@ProductName", Product);
                con.Open();
                object amoun = cmd.ExecuteScalar();
                amount.Text = amount != null ? amount.ToString() : "0";
                con.Close();
            }
        }
    

        protected void Button1_Click(object sender, EventArgs e)
        {

        }
    }
}