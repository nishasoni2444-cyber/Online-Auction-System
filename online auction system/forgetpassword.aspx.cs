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
    public partial class forgetpassword : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(@"Data Source=.\SQLEXPRESS;AttachDbFilename=C:\Users\NISHA SONI\source\OneDrive\Documents\Visual Studio 2010\Projects\online auction system\online auction system\App_Data\Database1.mdf;Integrated Security=True;User Instance=True");
        
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string Username = "";  
        string Password = "";  

            String query = "select Username, Password from register where Email=@Email";
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@Email", TextBox1.Text);
            SqlDataReader sdr = cmd.ExecuteReader() {  
              if (sdr.Read()) {  
                Username = sdr["username"].ToString();  
                Password = sdr["password"].ToString();  

  
            }  
  
        }  
        con.Close();  
 
        }  
    }  




        }
    }
