using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AL_Online_Hotel_Booking_Systems
{
    public partial class WebForm8 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            GridView1.DataBind();
        }

        bool CheckRoomExists()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM room_master WHERE room_id = @RoomID", con);
                    cmd.Parameters.AddWithValue("@RoomID", TextBox3.Text.Trim());
                    int count = (int)cmd.ExecuteScalar();
                    return count >= 1;
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
                return false;
            }
        }


        void RoomAdd()
        {
            try
            {
                string Room_Amenities = "";
                string room_img_link = "";
                foreach (ListItem item in ListBox1.Items)
                {
                    if (item.Selected)
                    {
                        Room_Amenities += item.Text + ",";
                    }
                }
                if (Room_Amenities.Length > 0)
                {
                    Room_Amenities = Room_Amenities.Remove(Room_Amenities.Length - 1);
                }
                if (FileUpload1.HasFile)
                {
                    string fileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
                    string fileExtension = Path.GetExtension(fileName);
                    int fileSize = FileUpload1.PostedFile.ContentLength;

                    if (fileSize > 1024 * 1024 * 5) // 5MB limit
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('File size exceeds the limit.');", true);
                        return;
                    }

                    if (string.Equals(fileExtension, ".jpg", StringComparison.OrdinalIgnoreCase) ||
                        string.Equals(fileExtension, ".jpeg", StringComparison.OrdinalIgnoreCase) ||
                        string.Equals(fileExtension, ".bmp", StringComparison.OrdinalIgnoreCase) ||
                        string.Equals(fileExtension, ".gif", StringComparison.OrdinalIgnoreCase) ||
                        string.Equals(fileExtension, ".png", StringComparison.OrdinalIgnoreCase))
                    {
                        string filepath = Server.MapPath("~/roomInvetory/" + fileName);
                        FileUpload1.SaveAs(filepath);
                        room_img_link = "~/roomInvetory/" + fileName;
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Invalid file type.');", true);
                        return;
                    }
                }

                using (SqlConnection con = new SqlConnection(strcon))
                {
                    con.Open();
                    SqlCommand cmd = new SqlCommand("INSERT INTO room_master (hotel_name, room_type, bed_type, number_of_guests, room_amenities, room_rate, hotel_location, room_description, full_address, room_img_link) VALUES (@HotelName, @RoomType, @BedType, @NumberOfGuests, @room_amenities, @RoomRate, @HotelLocation, @RoomDescription, @full_address, @room_img_link)", con);
                    cmd.Parameters.AddWithValue("@HotelName", TextBox4.Text.Trim());
                    cmd.Parameters.AddWithValue("@RoomType", DropDownList1.SelectedValue);
                    cmd.Parameters.AddWithValue("@BedType", DropDownList4.SelectedValue);
                    cmd.Parameters.AddWithValue("@NumberOfGuests", DropDownList2.SelectedValue);
                    cmd.Parameters.AddWithValue("@room_amenities", Room_Amenities);
                    cmd.Parameters.AddWithValue("@RoomRate", TextBox1.Text.Trim());
                    cmd.Parameters.AddWithValue("@HotelLocation", TextBox2.Text.Trim());
                    cmd.Parameters.AddWithValue("@full_address", TextBox12.Text.Trim());
                    cmd.Parameters.AddWithValue("@RoomDescription", TextBox5.Text.Trim());
                    cmd.Parameters.AddWithValue("@room_img_link", room_img_link);
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Room added successfully');", true);
                    clearForm();
                    GridView1.DataBind();
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('An error occurred: " + ex.Message + "');", true);
            }
        }





        void RoomDelete()
        {
            try
            {
                if (CheckRoomExists())
                {
                    using (SqlConnection con = new SqlConnection(strcon))
                    {
                        con.Open();
                        SqlCommand cmd = new SqlCommand("DELETE FROM room_master WHERE room_id = @RoomID", con);
                        cmd.Parameters.AddWithValue("@RoomID", TextBox3.Text.Trim());
                        cmd.ExecuteNonQuery();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Room deleted successfully');", true);
                        clearForm();
                        GridView1.DataBind();
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Room ID does not exist.');", true);
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
            }
        }

        void RoomUpdate()
        {
            try
            {
                if (CheckRoomExists())
                {
                    string Room_Amenities = "";
                    foreach (ListItem item in ListBox1.Items)
                    {
                        if (item.Selected)
                        {
                            Room_Amenities += item.Text + ",";
                        }
                    }
                    if (Room_Amenities.Length > 0)
                    {
                        Room_Amenities = Room_Amenities.Remove(Room_Amenities.Length - 1);
                    }


                    if (FileUpload1.HasFile)
                    {
                        string filename = Path.GetFileName(FileUpload1.PostedFile.FileName);
                        string filepath = Server.MapPath("~/roomInvetory/" + filename);
                        FileUpload1.SaveAs(filepath);
                        string room_img_link = "~/roomInvetory/" + filename;
                    }



                    using (SqlConnection con = new SqlConnection(strcon))
                    {
                        con.Open();
                        SqlCommand cmd = new SqlCommand("UPDATE room_master SET hotel_name = @HotelName, room_type = @RoomType, bed_type = @BedType, number_of_guests = @NumberOfGuests, room_amenities = @room_amenities, room_rate = @RoomRate, hotel_location = @HotelLocation, room_description = @RoomDescription, full_address = @full_address WHERE room_id = @RoomID", con);
                        cmd.Parameters.AddWithValue("@RoomID", TextBox3.Text.Trim());
                        cmd.Parameters.AddWithValue("@HotelName", TextBox4.Text.Trim());
                        cmd.Parameters.AddWithValue("@RoomType", DropDownList1.SelectedValue);
                        cmd.Parameters.AddWithValue("@BedType", DropDownList4.SelectedValue);
                        cmd.Parameters.AddWithValue("@NumberOfGuests", DropDownList2.SelectedValue);
                        cmd.Parameters.AddWithValue("@room_amenities", Room_Amenities);
                        cmd.Parameters.AddWithValue("@RoomRate", TextBox1.Text.Trim());
                        cmd.Parameters.AddWithValue("@HotelLocation", TextBox2.Text.Trim());
                        cmd.Parameters.AddWithValue("@full_address", TextBox12.Text.Trim());
                        cmd.Parameters.AddWithValue("@RoomDescription", TextBox5.Text.Trim());
                        cmd.ExecuteNonQuery();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Room updated successfully');", true);
                        clearForm();
                        GridView1.DataBind();
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Room ID does not exist.');", true);
                }
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('" + ex.Message + "');", true);
            }
        }



        protected void Button1_Click(object sender, EventArgs e)
        {
            if (!CheckRoomExists())
            {
                RoomAdd();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('This Room ID already exists. Try another ID.');", true);
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            if (CheckRoomExists())
            {
                RoomUpdate();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('This Room ID does not exist. Try another ID.');", true);
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            if (CheckRoomExists())
            {
                RoomDelete();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('This Room ID does not exist.');", true);
            }
        }

        void clearForm()
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";
            TextBox12.Text = "";
            DropDownList1.SelectedIndex = 0;
            DropDownList2.SelectedIndex = 0;
            DropDownList4.SelectedIndex = 0;
            ListBox1.SelectedIndex = -1;
            FileUpload1.Dispose(); // Added to clear FileUpload1
        }


    }
}