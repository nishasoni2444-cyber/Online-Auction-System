using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_auction_system
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCreateAuction_Click(object sender, EventArgs e)
        {
           // string filePath = Server.MapPath("~/Uploads/product_img/" + fileName);
           // file_input.PostedFile.SaveAs(filePath);


            DateTime auctionStartTimeValue = DateTime.Parse(auctionStartTime.Text);
            DateTime auctionEndTimeValue = DateTime.Parse(auctionEndTime.Text);

        }
    }
}