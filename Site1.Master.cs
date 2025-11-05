using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AL_Online_Hotel_Booking_Systems
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                string role = Session["role"]?.ToString();

                switch (role)
                {
                    case null:
                    case "":
                        // User is not logged in
                        LinkButton2.Visible = true; // user login
                        LinkButton3.Visible = true; // sign up
                        LinkButton4.Visible = false; // log out
                        LinkButton5.Visible = false; // hello user or admin
                        LinkButton6.Visible = true; // admin
                        LinkButton11.Visible = false; // admin added
                        LinkButton8.Visible = false; // room inventory
                        LinkButton9.Visible = false; // room issuing
                        LinkButton7.Visible = false; // member manager
                        break;
                    case "user":
                        // User is logged in
                        LinkButton2.Visible = false; // user login
                        LinkButton3.Visible = false; // sign up
                        LinkButton4.Visible = true; // log out
                        LinkButton5.Visible = true; // hello user or admin
                        LinkButton5.Text = "Hello, " + Session["username"].ToString();
                        LinkButton6.Visible = false; // admin
                        LinkButton11.Visible = false; // admin added
                        LinkButton8.Visible = false; // room inventory
                        LinkButton9.Visible = false; // room issuing
                        LinkButton7.Visible = false; // member manager
                        break;
                    case "Admin":
                        // Admin is logged in
                        LinkButton1.Visible = false; // user login
                        LinkButton2.Visible = false; // sign up
                        LinkButton3.Visible = true; // log out
                        LinkButton5.Visible = true; // hello user or admin
                        LinkButton5.Text = "Hello, Admin";
                        LinkButton6.Visible = false; // admin
                        LinkButton11.Visible = true; // admin added
                        LinkButton8.Visible = true; // room inventory
                        LinkButton9.Visible = true; // room issuing
                        LinkButton7.Visible = true; // member manager
                        break;
                    default:
                        // Handle unknown role
                        break;
                }
            }
            catch (Exception ex)
            {
                // Log the exception or handle it properly
            }
        }

        protected void LinkButton6_Click(object sender, EventArgs e)
        {

        }

        protected void LinkButton6_Click1(object sender, EventArgs e)
        {
            Response.Redirect("Adminlogin.aspx");
        }

        protected void LinkButton11_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddingAdminManagment.aspx");
        }

        protected void LinkButton8_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminRoomInventory.aspx");
        }

        protected void LinkButton9_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminRoomIssued.aspx");
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewRooms.aspx");
        }

        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            Response.Redirect("Userlogin.aspx");
        }

        protected void LinkButton3_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserSignin.aspx");
        }

        protected void LinkButton10_Click(object sender, EventArgs e)
        {
           
        }

        protected void LinkButton10_Click1(object sender, EventArgs e)
        {
           
        }

        protected void LinkButton10_Click2(object sender, EventArgs e)
        {
            
        }

        protected void LinkButton7_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminMemberManager.aspx");
        }

        protected void LinkButton4_Click(object sender, EventArgs e)
        {
            Session["username"] = "";
            Session["fullname"] = "";
            Session["role"] = "";
            Session["status"] = "";

            LinkButton2.Visible = true; // user login
            LinkButton3.Visible = true; // sign up

            LinkButton4.Visible = false; // log out
            LinkButton5.Visible = false; // hello user or admin

            LinkButton6.Visible = true; // admin
            LinkButton11.Visible = false; // admin added
            LinkButton8.Visible = false; // room inventory
            LinkButton9.Visible = false; // room issuing
            LinkButton7.Visible = false; // member manager

            Response.Redirect("Homepage.aspx");
        }
    }
}