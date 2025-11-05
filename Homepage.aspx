<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Homepage.aspx.cs" Inherits="AL_Online_Hotel_Booking_Systems.Homepage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div id="carouselExampleCaptions" class="carousel slide" data-bs-ride="carousel">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="1" aria-label="Slide 2"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="2" aria-label="Slide 3"></button>
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="imgs/hotel-1831072_1280.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption">
        <h5>Your Dream Hotel</h5>
        <p>Some representative placeholder content for the first slide.</p>
          <p><a href="#" class="btn btn-warning mt-3">Learn More</a></p>
      </div>
    </div>
    <div class="carousel-item">
       <img src="imgs/hotel-595121_1280.jpg" class="d-block w-100" alt="...">
           <div class="carousel-caption">
            <h5>Your Dream Rooms</h5>
             <p>Some representative placeholder content for the second slide.</p>
             <p><a href="#" class="btn btn-warning mt-3">Learn More</a></p>
         </div>
    </div>
         <div class="carousel-item">
            <img src="imgs/hotel-420260_1280.jpg" class="d-block w-100" alt="...">
              <div class="carousel-caption">
               <h5>Your Dream place</h5>
                 <p>Some representative placeholder content for the third slide.</p>
                 <p><a href="#" class="btn btn-warning mt-3">Learn More</a></p>
            </div>
       </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>

    <section id="about" class="about section-padding">
        <div class="container">
            <div class="row">
                <div class="col-lg-4 col-md-12 col-12">
                   <div class="about-img">
                       <img src="imgs/receptionists-5975962_640.jpg" alt="" class="img-fluid" />
                   </div> 
                </div>
                <div class="col-lg-8 col-md-12 ps-lg-5 mt-md-5">
                    <div class="about-text">
                        <h2>We provide Quality<br> Service Ever</h2>
                        <p>
                            The AL Hotel is a premier hospitality destination located in the heart of the city.
                            This stylish and modern hotel offers a unique blend of comfort, luxury, and convenience,
                            making it the perfect choice for business and leisure travelers alike.
                            With its sleek architecture and elegant décor, the AL Hotel exudes a sense of sophistication and refinement,
                            while its friendly and attentive staff ensure that every guest feels welcome and at home.
                        </p>
                        <a href="#" class="btn btn-warning">Learn More</a>
                    </div>
                </div>
            </div>

        </div>
        </section>

        <section id="service" class="service section-padding">
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="section-header text-center pb-5">
                    <h2>Qur Service</h2>
                    <p>
                      At AL Hotel, we pride ourselves on providing exceptional services to ensure a comfortable and memorable stay for our guests.
                        Our rooms are meticulously designed to provide a relaxing atmosphere, equipped with modern amenities such as air conditioning,
                        flat-screen TVs, and complimentary Wi-Fi. Our dedicated housekeeping team ensures that every room is spotlessly clean and well-maintained.
                        Whether you're traveling for business or leisure, our friendly and attentive staff are always available to cater to your needs.
                    </p>
                </div>
            </div>
        </div>
            <div class="row">
                 <div class="col-12 col-md-12 col-lg-4">
                    <div class="card text-white bg-warning text-center pb-2">
                     <div class="card-body">
                      <h3 class="card-title">Best Quality</h3>
                       <p>At the AL Hotel, we pride ourselves on offering the highest level of quality in every aspect of our hospitality. From the moment you step into our lobby, you'll experience the warmth and elegance of our luxurious accommodations, meticulously designed to provide a tranquil retreat from the world outside.</p>
                        <button href="#" class="btn btn-light">Learn More</button>
                    </div>
                 </div>
             </div>
                <div class="col-12 col-md-12 col-lg-4">
                    <div class="card text-white bg-warning text-center pb-2">
                     <div class="card-body">
                      <h3 class="card-title">Subtainability</h3>
                       <p>At the AL Hotel, we prioritize sustainability in every aspect of our operations.
                           We reduce our carbon footprint through energy-efficient systems and renewable energy sources.
                           Our water conservation efforts and recycling programs minimize waste and promote eco-friendliness.
                           By choosing the AL Hotel, you're supporting a greener future for our planet.</p>
                        <button href="#" class="btn btn-light">Learn More</button>
                    </div>
                 </div>
             </div>
                  <div class="col-12 col-md-12 col-lg-4">
                    <div class="card text-white bg-warning text-center pb-2">
                     <div class="card-body">
                      <h3 class="card-title">Integrity</h3>
                       <p>At the AL Hotel, we operate with transparency and honesty in every interaction.
                           Our commitment to integrity ensures that every guest receives fair and respectful treatment.
                           We maintain the highest ethical standards in our business practices, providing a trustworthy experience for all.
                           By choosing the AL Hotel, you can trust that you're in good hands.</p>
                        <a href="#" class="btn btn-light">Learn More</a>
                    </div>
                 </div>
             </div>
         </div>
      </div>
    
        </section>
    <section id="portfolio" class="portfolio section-padding">
       <div class="container">
    <div class="row">
        <div class="col-md-12">
            <div class="section-header text-center pb-5">
                <h2>Most expensive Rooms we have</h2>
                <p>
                 Our elegantly designed rooms at the AL Hotel offer a serene retreat from the world outside,
                 complete with plush furnishings, premium amenities, and breathtaking views.
                </p>
            </div>
        </div>
    </div>
    <div class="row">
    <div class="col-12 col-md-12 col-lg-4">
        <div class="card text-center bg-white pb-2">
            <div class="card-body text-dark">
                <div class="img-area mb-4">
                    <img src="pics/shambala.jpeg" alt="" class="img-fluid" />
                </div>
                <h3 class="card-title">Shambalala Private Game Reserve</h3>
                <p class="card-title">
                    Shambalala is a small, exclusive big five lodge with sundowner cruises and fine historic connections.
                    The hotel offers parking, a restaurant, a steam room, a swimming pool, and free WiFi.
                </p>
                <button class="btn bg-warning text-dark">R 5,000</button>
            </div>
          </div>
       </div>
            <div class="col-12 col-md-12 col-lg-4">
              <div class="card text-center bg-white pb-2">
                <div class="card-body text-dark">
                  <div class="img-area mb-4">
                     <img src="pics/Oyster-Box-Hotel-2-810x456.jpg" alt="" class="img-fluid" />
                  </div>
                      <h3 class="card-title">Oyster Box Hotel, Umhlanga, KwaZulu-Natal</h3>
                      <p class="card-title">
                       The Oyster Box is a 5-star luxury boutique hotel and spa in Durban, South Africa.
                       It has won multiple awards for its excellence.
                       The hotel located in the center of one of the most popular beachfront tourist locations in South Africa,
                       takes great pride in combining luxury with environmentally-sound practices.
                    </p>
                      <button class="btn bg-warning text-dark">R 4,350 </button>
                </div>
            </div>
        </div>
            <div class="col-12 col-md-12 col-lg-4">
                <div class="card text-center bg-white pb-2">
                  <div class="card-body text-dark">
                    <div class="img-area mb-4">
                      <img src="pics/street--v11541723.jpg" alt="" class="img-fluid" />
                  </div>
                    <h3 class="card-title">The Michelangelo Hote</h3>
                     <p class="card-title">
                     The Michelangelo Hotel is a 5-star luxury hotel located in Sandton, Johannesburg,
                     offering elegant accommodations and exceptional service. Guests can enjoy world-class amenities, including a fitness center, spa, and outdoor pool. 
                     The hotel's sophisticated rooms feature lavish decor, marble bathrooms, and stunning views of the surrounding cityscape.
                   </p>
                   <button class="btn bg-warning text-dark">R 3,500 </button>
                </div>
            </div>
       </div>
    </div>

            

 
 </div>
    </section>

         
    
</asp:Content>
