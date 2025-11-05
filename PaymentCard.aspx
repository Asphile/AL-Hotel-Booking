<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="PaymentCard.aspx.cs" Inherits="AL_Online_Hotel_Booking_Systems.WebForm10" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="container ">
    <div class="row">
        <div class="col-md-6 mx-auto">

          <div class="card">
              <div class="card-body">

                  <div class="row">
                      <div class="col-md-6">
                          <div class="input-group">
                           <h3>Credit Card Payment</h3>
                              <img src="imgs/onlinePay.jpg" width="200"/>
                          </div>
                      </div>
                  </div>

                  <div class="row">
                     <div class="col">
                         <hr>
                     </div>
                 </div>

                  <div class="row">
                     <div class="col">

                         <label>CARD NUMBER</label>
                         <div class="form-group">
                             <asp:TextBox CssClass="form-control" ID="TextBox1" runat="server" placeholder="xxxx xxxx xxxx xxxx" ></asp:TextBox>
                         </div>

                     </div>
                 </div><br />
                  <div class="row">
                      <div class="col-md-6">
                          <label>CARD EXPIRY</label>
                           <div class="form-group">
                              <asp:TextBox CssClass="form-control" ID="TextBox2" runat="server" placeholder="MM/YY" ></asp:TextBox>
                               </div>
                      </div>
                       <div class="col-md-6">
                           <label>CARD CCV</label>
                              <div class="form-group">
                                <asp:TextBox CssClass="form-control" ID="TextBox13" runat="server" placeholder="CARD CCV" ></asp:TextBox>
                             </div><br />
                    </div>
                  </div>

                  <div class="row">
                     <div class="col">

                         <label>CARD Holder Name</label>
                         <div class="form-group">
                             <asp:TextBox CssClass="form-control" ID="TextBox14" runat="server" placeholder="Card holder name" ></asp:TextBox>
                         </div>

                     </div>
                 </div><br />
                      <div class="form-group">
                        <asp:Button class="btn btn-primary btn-block form-control btn-lg btn-success" ID="Button3" runat="server" Text="Make Payment" OnClick="Button3_Click" />
                         </div>
              </div>
          </div>

            <a href="Homepage.aspx"> << Exit to home</a><br /><br />
        </div>
       
    </div> 

</div>
</asp:Content>
