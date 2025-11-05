<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminMemberManager.aspx.cs" Inherits="AL_Online_Hotel_Booking_Systems.WebForm12" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">
    $(document).ready(function() {
        $(".table").prepend($("<thead></thead>").append($(this).find("tr:first"))).dataTable();
        //$(".table").DataTable();
    });
 </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                 <div class="container-fuild">
<div class="row justify-content-center">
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
                       <img src="imgs/sign-in-icon-3.jpg" width="100" />
                      </center>
                  </div>
              </div>

              <div class="row">
                 <div class="col">
                     <hr>
                 </div>
             </div>

               <div class="row">
               <div class="col-md-4">
                     <label>Member ID</label>
                     <div class="form-group">
                         <div class="input-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox3" runat="server" placeholder="Member ID" ></asp:TextBox>
                             <asp:Button class="btn btn-primary" ID="Button4" runat="server" Text="Go" OnClick="Button4_Click1"  />
                       </div>
                   </div>
               </div>

                    <div class="col-md-3">
                      
                     <label>Full Name</label>
                     <div class="form-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox4" runat="server" placeholder="Full Name" TextMode="SingleLine" ReadOnly="True"></asp:TextBox>
                   </div>
                 </div>
                   <div class="col-md-5">
                        <label>Account Status</label>
                              <div class="form-group">
                                 <div class="input-group">
                                   <asp:TextBox CssClass="form-control" ID="TextBox9" runat="server" placeholder="Account Status" ReadOnly="True"></asp:TextBox>
                                     <asp:LinkButton class="btn btn-success" ID="LinkButton1" runat="server" Text="S" OnClick="LinkButton1_Click"><i class="fa fa-check-circle" aria-hidden="true"></i></asp:LinkButton><br />
                                     <asp:LinkButton class="btn btn-warning" ID="LinkButton2" runat="server" Text="W" OnClick="LinkButton2_Click"><i class="fa fa-times-circle" aria-hidden="true"></i></asp:LinkButton><br />
                                     <asp:LinkButton class="btn btn-danger"  ID="LinkButton3" runat="server" Text="D" OnClick="LinkButton3_Click"><i class="fa fa-window-close" aria-hidden="true"></i></asp:LinkButton>
                                  
                                </div>
                              </div>
                         </div>
                   </div>

               <div class="row">
                  <div class="col-md-4">
                   <label>dob</label>
                      <div class="form-group">
                          <div class="input-group">
                             <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="dob" TextMode="Date" ReadOnly="True"></asp:TextBox>
                          </div>
                       </div>
                    </div>

                        <div class="col-md-4">
        
                       <label>Contact No</label>
                        <div class="form-group">
                        <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" placeholder="Contact No" TextMode="Number" ReadOnly="True"></asp:TextBox>
                     </div>
                  </div>

                      <div class="col-md-4">
                       <label>Email ID</label>
                        <div class="form-group">
                        <asp:TextBox CssClass="form-control" ID="TextBox5" runat="server" placeholder="Email ID" TextMode="Email" ReadOnly="True"></asp:TextBox>
                     </div>
                  </div>
                </div>

               <div class="row">
                  <div class="col-md-4">
                   <label>State</label>
                      <div class="form-group">
                          <div class="input-group">
                             <asp:TextBox CssClass="form-control" ID="TextBox6" runat="server" placeholder="State" TextMode="SingleLine" ReadOnly="True"></asp:TextBox>
                          </div>
                       </div>
                    </div>

                        <div class="col-md-4">
        
                       <label>City</label>
                        <div class="form-group">
                        <asp:TextBox CssClass="form-control" ID="TextBox7" runat="server" placeholder="City" TextMode="SingleLine" ReadOnly="True"></asp:TextBox>
                     </div>
                  </div>

                      <div class="col-md-4">
                       <label>Pin Code</label>
                        <div class="form-group">
                        <asp:TextBox CssClass="form-control" ID="TextBox8" runat="server" placeholder="Pin Code" TextMode="Number" ReadOnly="True"></asp:TextBox>
                     </div>
                  </div>
                </div>

              <div class="row">
                    <div class="col-md-12">
                        <label>Full Potal Address</label>
                           <div class="form-group">
                             <asp:TextBox CssClass="form-control" ID="TextBox12" runat="server" placeholder="Full Address" TextMode="MultiLine" Rows="2" ReadOnly="True"></asp:TextBox>
                          </div>
                       </div>
              </div><br />

                  <div class="row">
                        <div class="col-md-12">
                           <div class="form-group">
                               <asp:Button class="btn btn-danger btn-block form-control btn-lg" ID="Button3" runat="server" Text="Delete Permanantly" OnClick="Button3_Click2"  />
                           </div>
                        </div>
                     </div>
                    </div>
                  </div>
              </div>

         <div class="col-md-12">
    <div class="card">
        <div class="card-body">
            <div class="row">
                <div class="col">
                    <center>
                        <h3>Room Inventory List</h3>
                    </center>
                </div>
            </div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:OnileHotelDBConnectionString4 %>" 
                SelectCommand="SELECT * FROM [member_master_tbl]"></asp:SqlDataSource>
            <asp:GridView CssClass="table table-striped table-bordered" ID="GridView1" runat="server" 
                AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="member_id" 
                DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:BoundField DataField="member_id" HeaderText="Member ID" SortExpression="member_id" ReadOnly="True" />
                    <asp:BoundField DataField="full_name" HeaderText="Full Name" SortExpression="full_name" />
                    <asp:BoundField DataField="dob" HeaderText="Date of Birth" SortExpression="dob" />
                    <asp:BoundField DataField="contact_no" HeaderText="Contact Number" SortExpression="contact_no" />
                    <asp:BoundField DataField="email" HeaderText="Email" SortExpression="email" />
                    <asp:BoundField DataField="state" HeaderText="State" SortExpression="state" />
                    <asp:BoundField DataField="city" HeaderText="City" SortExpression="city" />
                    <asp:BoundField DataField="full_address" HeaderText="Full Address" SortExpression="full_address" />
                    <asp:BoundField DataField="account_states" HeaderText="Account Status" SortExpression="account_states" />
                </Columns>
                <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
                <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
                <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
                <SortedAscendingCellStyle BackColor="#FDF5AC" />
                <SortedAscendingHeaderStyle BackColor="#4D0000" />
                <SortedDescendingCellStyle BackColor="#FCF6C0" />
                <SortedDescendingHeaderStyle BackColor="#820000" />

                  </asp:GridView>


        </div>
    </div>
</div>

</div>
 </div>
</asp:Content>
