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
    public partial class viewbids : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\Online Auction System\App_Data\auctionsystem.mdf;Integrated Security=True;User Instance=True");
        

        protected void Page_Load(object sender, EventArgs e)
        {

         if (!IsPostBack)
            {
                generatecatid();
            }

        }
        private void generatecatid()
          {
       string q = @"Select b.BidId,b.ProductName,BidAmount,b.BidTime,b.FullName from Bid b";
            SqlCommand cmd=new SqlCommand(q,con);
            SqlDataAdapter da= new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvBids.DataSource = dt;
            gvBids.DataBind();
        }

        protected void gvBids_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void Menu1_MenuItemClick1(object sender, MenuEventArgs e)
        {

        }

        protected void gvBids_DataBound(object sender, EventArgs e)
        {

        }
    }
}