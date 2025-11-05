<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminRoomIssued.aspx.cs" Inherits="AL_Online_Hotel_Booking_Systems.WebForm9" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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
                       <h3>Rooms Issued</h3>
                      </center>
                  </div>
              </div>

           <div class="row">
                  <div class="col">
                      <center>
                       <img src="imgs/Hotel.jpeg" width="100" />
                      </center>
                  </div>
              </div>

              <div class="row">
                 <div class="col">
                     <hr>
                 </div>
             </div>

               <div class="row">
               <div class="col-md-6">
                     <label>Member ID</label>
                     <div class="form-group">
                         <div class="input-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox3" runat="server" placeholder="Member ID" TextMode="SingleLine"></asp:TextBox>
                             
                       </div>
                   </div>
               </div>

                    <div class="col-md-6">
                      
                     <label>Room ID</label>
                     <div class="form-group">
                         <div class="input-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox4" runat="server" placeholder="Room ID" TextMode="SingleLine"></asp:TextBox>
                         <asp:Button class="btn btn-primary" ID="Button4" runat="server" Text="Go" />
                         </div>
                   </div>
                 </div>
                   </div>
               <div class="row">
               <div class="col-md-6">
                     <label>Member Name</label>
                     <div class="form-group">
                         <div class="input-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="Member Name" TextMode="SingleLine"  CausesValidation="False" ReadOnly="True"></asp:TextBox>
                             
                       </div>
                   </div>
               </div>

                    <div class="col-md-6">
                      
                     <label>Room Type</label>
                     <div class="form-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" placeholder="Room Type"  CausesValidation="False" ReadOnly="True"></asp:TextBox>
                   </div>
                 </div>
                   </div>
         
                          <div class="row">
               <div class="col-md-6">
                     <label>Start Date</label>
                     <div class="form-group">
                         <div class="input-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox5" runat="server" placeholder="Start Date"  CausesValidation="False" ReadOnly="True"></asp:TextBox>
                             
                       </div>
                   </div>
               </div>

                    <div class="col-md-6">
                      
                     <label>End Date</label>
                     <div class="form-group">
                         <asp:TextBox CssClass="form-control" ID="TextBox6" runat="server" placeholder="Room ID" TextMode="Date"  CausesValidation="False" ReadOnly="True"></asp:TextBox>
                   </div>
                 </div>
                   </div><br />

                  <div class="row">
                     <div class="col-md-6">
                            <div class="form-group">
                              <asp:Button class="btn btn-primary btn-block form-control btn-lg" ID="Button1" runat="server" Text="Issued" OnClick="Button1_Click" />
                           </div>
                      </div>
                      <div class="col-md-6">
                           <div class="form-group">
                              <asp:Button class="btn btn-success btn-block form-control btn-lg" ID="Button2" runat="server" Text="Return" />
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
                        <h3> Issued Rooms List</h3>
                         </center>
                      </div>
                   </div>
                </div>
              </div>
          </div>

               <div class="row">
                    <div class="col">
                       <hr />
                    </div>
                      <div class="row">
                         <div class="col">
                           <asp:GridView Class="table table-striped table-bordered" ID="GridView1" runat="server"></asp:GridView>
                         </div>
                      </div> 
                   </div>
         </div>
   </div>
</asp:Content>
