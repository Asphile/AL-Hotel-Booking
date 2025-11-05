<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminRoomInventory.aspx.cs" Inherits="AL_Online_Hotel_Booking_Systems.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<script type="text/javascript">
    function readURL(input) {
        if (input.files && input.files[0]) {
            var reader = new FileReader(); // Added 'new' keyword
            reader.onload = function (e) {
                $('#imgview').attr('src', e.target.result);
            };
            reader.readAsDataURL(input.files[0]);
        }
    }
</script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="container-fuild">
 <div class="row">
     <div class="col-md-5">

       <div class="card">
           <div class="card-body">

               <div class="row">
                   <div class="col">
                       <center>
                        <h3>Room Details</h3>
                       </center>
                   </div>
               </div>
               
            <div class="row">
                   <div class="col">
                       <center>
                        <img id="imgview" Height="150" width="100" src="roomInventory/Hotel.jpeg"/>
                       </center>
                   </div>
               </div>

               <div class="row">
                  <div class="col">
                      <hr>
                  </div>
              </div>
               
               <div class="row">
                  <div class="col">
                      <asp:FileUpload onchange="readURL(this);" Class="form-control" ID="FileUpload1" runat="server" />
                  </div>
              </div>

                <div class="row">
                <div class="col-md-4">
                      <label>Room ID</label>
                      <div class="form-group">
                          <div class="input-group">
                          <asp:TextBox CssClass="form-control" ID="TextBox3" runat="server" placeholder="Room ID" ></asp:TextBox>
                              <asp:Button class="btn btn-secondary" ID="Button4" runat="server" Text="Go"/>
                        </div>
                    </div>
                </div>

                     <div class="col-md-8">
                       
                      <label>Hotel Name</label>
                      <div class="form-group">
                          <asp:TextBox CssClass="form-control" ID="TextBox4" runat="server" placeholder="Hotel Name" TextMode="SingleLine"></asp:TextBox>
                    </div>
                  </div>
                    </div>

                <div class="row">
                <div class="col-md-4">
                      <label>Room Type</label>
                      <div class="form-group">
                          <asp:DropDownList Class="form-control" ID="DropDownList1" runat="server">
                              <asp:ListItem Text="Select Room Type" Value="0" />
                                <asp:ListItem Text="Single Room" Value="1" />
                                <asp:ListItem Text="Double Room" Value="2" />
                                <asp:ListItem Text="Deluxe Room" Value="3" />
                                <asp:ListItem Text="Suite Room" Value="4" />
                                <asp:ListItem Text="Executive Room" Value="5" />
                          </asp:DropDownList>
                    </div>
                
                    
                      <label>Bad Type</label>
                      <div class="form-group">
                          <div class="input-group">
                              <asp:DropDownList Class="form-control" ID="DropDownList4" runat="server">
                                      <asp:ListItem Text="Select Bed Type" Value="0" />
                                         <asp:ListItem Text="Single Bed" Value="1" />
                                         <asp:ListItem Text="Double Bed" Value="2" />
                                         <asp:ListItem Text="King Size Bed" Value="3" />
                                         <asp:ListItem Text="Queen Size Bed" Value="4" />
                                         <asp:ListItem Text="Twin Beds" Value="5" />
                              </asp:DropDownList>
                        </div>
                      </div>
                    </div>
                    
                <div class="col-md-4">
                      <label>Number of Guests</label>
                      <div class="form-group">
                          <asp:DropDownList Class="form-control" ID="DropDownList2" runat="server">
                              <asp:ListItem Text="Select Room Type" Value="0" />
                              <asp:ListItem Text="2" Value="1" />
                              <asp:ListItem Text="4" Value="2" />
                              <asp:ListItem Text="6" Value="3" />
                              <asp:ListItem Text="8" Value="4" />
                              <asp:ListItem Text="10" Value="5" />

                          </asp:DropDownList>
                    </div>
                      <label>Room Rate</label>
                      <div class="form-group">
                          <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="Room Rate:" TextMode="Number"></asp:TextBox>
                    </div>
                  </div>

                     <div class="col-md-4">
                       
                      <label>Room_Amenities</label>
                      <div class="form-group">
                          <asp:ListBox Class="form-control" ID="ListBox1" runat="server" SelectionMode="Multiple">
                               <asp:ListItem Text="Air Conditioning" Value="1" />
                               <asp:ListItem Text="Free Wi-Fi" Value="2" />
                               <asp:ListItem Text="Flat-screen TV" Value="3" />
                               <asp:ListItem Text="Minibar" Value="4" />
                               <asp:ListItem Text="Hairdryer" Value="5" />
                               <asp:ListItem Text="Iron/Ironing Board" Value="6" />
                          </asp:ListBox>
                    </div>
                  </div>
                    </div>

               <div class="row">
                <div class="col-md-6">
                      <label>Hotel Location</label>
                      <div class="form-group">
                          <div class="input-group">
                          <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" placeholder="Full Address" TextMode="MultiLine" Rows="2"></asp:TextBox>
                        </div>
                    </div>
                </div>
                     <div class="col-md-6">
                         <label>Full Potal Address</label>
                            <div class="form-group">
                              <asp:TextBox CssClass="form-control" ID="TextBox12" runat="server" placeholder="Full Address" TextMode="MultiLine" Rows="2"></asp:TextBox>
                           </div>
                        </div>
               </div>
         
                   <div class="row">
                     <div class="col">
                         <label>Hotel and Room Description</label>
                            <div class="form-group">
                              <asp:TextBox CssClass="form-control" ID="TextBox5" runat="server" placeholder="Description" TextMode="MultiLine" Rows="2"></asp:TextBox>
                           </div>
                        </div>
                       </div><br />

                   <div class="row">
                      <div class="col-md-4">
                             <div class="form-group">
                               <asp:Button class="btn btn-success btn-block form-control btn-lg" ID="Button1" runat="server" Text="Add" OnClick="Button1_Click" />
                            </div>
                       </div>
                       <div class="col-md-4">
                            <div class="form-group">
                               <asp:Button class="btn btn-primary btn-block form-control btn-lg" ID="Button2" runat="server" Text="Update" OnClick="Button2_Click" />
                             </div>
                        </div>
                         <div class="col-md-4">
                            <div class="form-group">
                                <asp:Button class="btn btn-danger btn-block form-control btn-lg" ID="Button3" runat="server" Text="Delete" OnClick="Button3_Click" />
                            </div>
                         </div>
                      </div>
                     </div>
                   </div>
               </div>

                  <div class="col-md-6">
                       <div class="card">
                          <div class="card-body">

                     <div class="row">
                       <div class="col">
                        <center>
                         <h3>Room Inventory List</h3>
                          </center>
                       </div>
                    </div>
                 </div>
               </div>
                       <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:OnileHotelDBConnectionString5 %>" ProviderName="<%$ ConnectionStrings:OnileHotelDBConnectionString5.ProviderName %>" SelectCommand="SELECT * FROM [room_master]"></asp:SqlDataSource>
           </div>

                <div class="row">
                     <div class="col">
                        <hr />
                     </div>
                       <div class="row">
                          <div class="col">
                            <asp:GridView Class="table table-striped table-bordered" ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#999999" BorderStyle="None" BorderWidth="1px" CellPadding="3" DataKeyNames="room_id" DataSourceID="SqlDataSource1" GridLines="Vertical">
                                <AlternatingRowStyle BackColor="#DCDCDC" />
                                <Columns>
                                    <asp:BoundField DataField="room_id" HeaderText="room_id" ReadOnly="True" SortExpression="room_id" />
                                    <asp:BoundField DataField="hotel_name" HeaderText="hotel_name" SortExpression="hotel_name" />
                                    <asp:BoundField DataField="room_type" HeaderText="room_type" SortExpression="room_type" />
                                    <asp:BoundField DataField="number_of_guest" HeaderText="number_of_guest" SortExpression="number_of_guest" />
                                    <asp:BoundField DataField="room_amenities" HeaderText="room_amenities" SortExpression="room_amenities" />
                                    <asp:BoundField DataField="bad_type" HeaderText="bad_type" SortExpression="bad_type" />
                                    <asp:BoundField DataField="room_rate" HeaderText="room_rate" SortExpression="room_rate" />
                                    <asp:BoundField DataField="hotel_location" HeaderText="hotel_location" SortExpression="hotel_location" />
                                    <asp:BoundField DataField="full_address" HeaderText="full_address" SortExpression="full_address" />
                                    <asp:BoundField DataField="room_img_link" HeaderText="room_img_link" SortExpression="room_img_link" />
                                    <asp:BoundField DataField="room_description" HeaderText="room_description" SortExpression="room_description" />
                                </Columns>
                                <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
                                <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
                                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                                <RowStyle BackColor="#EEEEEE" ForeColor="Black" />
                                <SelectedRowStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
                                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                                <SortedAscendingHeaderStyle BackColor="#0000A9" />
                                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                                <SortedDescendingHeaderStyle BackColor="#000065" />
                              </asp:GridView>
                          </div>
                       </div> 
                    </div>
          </div>
    </div>
</asp:Content>
