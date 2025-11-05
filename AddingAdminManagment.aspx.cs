using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AL_Online_Hotel_Booking_Systems
{
    public partial class WebForm7 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        void AdminAdd()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand("INSERT INTO admin_login_tbl (username, password, full_name) VALUES (@username, @password, @full_name)", con);
                    cmd.Parameters.AddWithValue("@username", TextBox1.Text.Trim());
                    cmd.Parameters.AddWithValue("@password", TextBox3.Text.Trim());
                    cmd.Parameters.AddWithValue("@full_name", TextBox2.Text.Trim());

                    cmd.ExecuteNonQuery();

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Admin added successfully');", true);
                    clearForm();
                    GV.DataBind();
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
            }
        }

        void AdminDelete()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand("DELETE FROM admin_login_tbl WHERE username = @username", con);
                    cmd.Parameters.AddWithValue("@username", TextBox1.Text.Trim());

                    cmd.ExecuteNonQuery();

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Admin deleted successfully');", true);
                    clearForm();
                    GV.DataBind();
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
            }
        }

        void UpdateAdmin()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand("UPDATE admin_login_tbl SET full_name = @full_name, password = @password WHERE username = @username", con);
                    cmd.Parameters.AddWithValue("@full_name", TextBox2.Text.Trim());
                    cmd.Parameters.AddWithValue("@password", TextBox3.Text.Trim());
                    cmd.Parameters.AddWithValue("@username", TextBox1.Text.Trim());

                    cmd.ExecuteNonQuery();

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Admin updated successfully');", true);
                    clearForm();
                    GV.DataBind();
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (!CheckAdminExists())
            {
                AdminAdd();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('This Admin ID already exists. Try another ID.');", true);
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            if (CheckAdminExists())
            {
                UpdateAdmin();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('This Admin ID does not exist. Try another ID.');", true);
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            if (CheckAdminExists())
            {
                AdminDelete();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('This Admin ID does not exist.');", true);
            }
        }

        bool CheckAdminExists()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand("SELECT * FROM admin_login_tbl WHERE username = @username", con);
                    cmd.Parameters.AddWithValue("@username", TextBox1.Text.Trim());

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    return dt.Rows.Count >= 1;
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
                return false;
            }
        } 
        void clearForm() 
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}