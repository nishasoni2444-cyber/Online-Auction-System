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
    public partial class report : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
     
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                LoadData();
             
            }
        }
        private void LoadData()
        {
            try
            {
                con.Open();
                string q = @"Select p.ProductName,b.FullName As BidderName, b.BidAmount, b.BidTime, case when b.BidAmount=(select max(w.WinningBid) from Winners w where w.ProductName = p.ProductName) then 'Winner' else 'Not Winner' end as Status from Product p inner join Bid b on p.ProductName = b.ProductName left join Winners w on p.ProductName = w.ProductName order by p.ProductName,b.BidAmount DESC";
                SqlCommand cmd = new SqlCommand(q, con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error:" + ex.Message + " ');</script>");
            }
            finally
            {
                con.Close();
            }
        }
                     


        

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void GridView1_DataBound(object sender, EventArgs e)
        {
           

        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
          
        }
    }
}