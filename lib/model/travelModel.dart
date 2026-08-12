class Travelmodel {

String name;
String location;
String image;
String distance;
String temp;
String rating;
String discription;
String price;

Travelmodel(
  {
    required this.name,
    required this.location,
    required this.image,
    required this.distance,
    required this.temp,
    required this.rating,
    required this.discription,
    required this.price,
  }
);






}


List  <Travelmodel> travelList = [
  Travelmodel(name: "New York",
   location: "USA",
    image: "assets/images/NY.jpg",
     distance: "784",
      temp: "13", 
      rating: "4.6",
       discription: "New York City, the bustling metropolis that never sleeps, is packed with endless energy and attractions. Visit the iconic Statue of Liberty, catch a Broadway show in Times Square, explore Central Park, and shop on Fifth Avenue. From the stunning views at the Empire State Building to the artistic vibes of Brooklyn, NYC offers something for everyone. Enjoy diverse cuisine, world-famous museums like the Met, and a vibrant nightlife that keeps the city alive 24/7.",
        price: "\$2100"),


          Travelmodel(name: "London",
   location: "England",
    image: "assets/images/London.jpg",
     distance: "1572",
      temp: "22.9", 
      rating: "4.3",
       discription: "London is the UK's capital, built along the River Thames with over 2,000 years of history. It's a city of diverse neighbourhoods, world-famous attractions (Tower of London, Buckingham Palace, London Eye, British Museum), and excellent public transport (the Tube). It's incredibly multicultural, with people from over 270 nationalities. While it's a safe and exciting city, it's also one of Europe's most expensive destinations.",
        price: "\$2750"),


          Travelmodel(name: "Bali",
   location: "Indonesia",
    image: "assets/images/Bali.jpg",
     distance: "5780",
      temp: "28", 
      rating: "4.8",
       discription: "Bali, the tropical paradise in Indonesia, is famous for its stunning beaches, lush green rice terraces, and ancient Hindu temples. Relax on the golden sands of Kuta, catch waves in Uluwatu, or find peace in the spiritual town of Ubud. Explore the majestic Tanah Lot Temple, witness breathtaking sunsets, and immerse yourself in Balinese culture through traditional dances and ceremonies. With its warm hospitality, delicious local cuisine, and affordable luxury, Bali is a dream destination for adventurers and relaxation seekers alike.",
        price: "\$1200"),



          
];