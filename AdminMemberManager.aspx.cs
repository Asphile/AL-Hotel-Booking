using System;
using System.Collections.Generic;
using System.ComponentModel.Design;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AL_Online_Hotel_Booking_Systems
{
    public partial class WebForm12 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            GridView1.DataBind();
        }
        // Active button
        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            updateMemberStatusByID("Active");
        }

        // Pending button
        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            updateMemberStatusByID("Pending");
        }

        // Deactive button
        protected void LinkButton3_Click(object sender, EventArgs e)
        {
            updateMemberStatusByID("Deactive");
        }

        // Go button
        protected void Button4_Click1(object sender, EventArgs e)
        {
            getMemberByID();
        }

        // Delete button
        protected void Button3_Click2(object sender, EventArgs e)
        {
            deleteMemberID();
        }

        void clearForm()
        {
            TextBox4.Text = "";
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox5.Text = "";
            TextBox6.Text = "";
            TextBox7.Text = "";
            TextBox8.Text = "";
            TextBox12.Text = "";
            TextBox3.Text = "";
            TextBox9.Text = "";
        }

        void deleteMemberID()
        {
            if (CheckMemberExists())
            {

                try
                {
                    using (SqlConnection con = new SqlConnection(strcon))
                    {
                        con.Open();
                        SqlCommand cmd = new SqlCommand("DELETE FROM member_master_tbl WHERE member_id = @member_id", con);
                        cmd.Parameters.AddWithValue("@member_id", TextBox3.Text.Trim());
                        cmd.ExecuteNonQuery();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Member deleted successfully');", true);
                        clearForm();
                        GridView1.DataBind();

                    }

                }

                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
                }



            }
            else
            {
                Response.Write("<script>alert('Invalid member details');</script>");
            }
        }

        void getMemberByID()
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("SELECT * from member_master_tbl WHERE member_id = @member_id", con);
                cmd.Parameters.AddWithValue("@member_id", TextBox3.Text.Trim());
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.HasRows)
                {
                    while (dr.Read())
                    {
                        TextBox4.Text = dr["full_name"].ToString();
                        TextBox1.Text = Convert.ToDateTime(dr["dob"]).ToString("yyyy-MM-dd");
                        TextBox2.Text = dr["contact_no"].ToString();
                        TextBox5.Text = dr["email"].ToString();
                        TextBox6.Text = dr["state"].ToString();
                        TextBox7.Text = dr["city"].ToString();
                        TextBox8.Text = dr["pincode"].ToString();
                        TextBox12.Text = dr["full_address"].ToString();
                        TextBox3.Text = dr["member_id"].ToString();
                        TextBox9.Text = dr["account_states"].ToString();
                    }
                }
                else
                {
                    Response.Write("<script>alert('Invalid member details');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
        }

        protected void updateMemberStatusByID(string status)
        {
            try
            {
                SqlConnection con = new SqlConnection(strcon);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }
                SqlCommand cmd = new SqlCommand("UPDATE member_master_tbl SET account_states = @status WHERE member_id = @member_id", con);
                cmd.Parameters.AddWithValue("@status", status);
                cmd.Parameters.AddWithValue("@member_id", TextBox3.Text.Trim());
                cmd.ExecuteNonQuery();
                con.Close();
                GridView1.DataBind();
                Response.Write("<script>alert('Member status updated successfully');</script>");
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
        }
        bool CheckMemberExists()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("SELECT * FROM member_master_tbl WHERE member_id = @member_id", con);
                    cmd.Parameters.AddWithValue("@member_id", TextBox3.Text.Trim());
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



        ////Go button
        //       protected void Button4_Click(object sender, EventArgs e)
        //       {

        //       }
        ////delete button
        //       protected void Button3_Click1(object sender, EventArgs e)
        //       {

        //       }

        //       //delect button
        //       protected void Button3_Click(object sender, EventArgs e)
        //       {

        //       } 
        //       protected void Button1_Click(object sender, EventArgs e)
        //       {
        //           updateMemberStatusByID("Active");
        //       }

    }
}