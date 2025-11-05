using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AL_Online_Hotel_Booking_Systems
{
    public partial class WebForm4 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("SELECT * FROM member_master_tbl WHERE member_id = @member_id AND password = @password", con);
                    cmd.Parameters.AddWithValue("@member_id", TextBox3.Text.Trim());
                    cmd.Parameters.AddWithValue("@password", TextBox4.Text.Trim());
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.HasRows)
                    {
                        while (dr.Read())
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Login successful');", true);
                            Session["username"] = dr["member_id"].ToString();
                            Session["fullname"] = dr["full_name"].ToString();
                            Session["role"] = "user";
                            Session["status"] = dr["account_states"].ToString();
                        }
                        Response.Redirect("Homepage.aspx");
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Invalid credentials. Please try to sign up and get an account.');", true);
                    }
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
            }
        }
    }
}