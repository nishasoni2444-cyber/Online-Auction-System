<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="2.aspx.cs" Inherits="online_auction_system._2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
        <link rel="stylesheet" href="Style.css">

</head>
<body>
    <form id="form1" runat="server">
    <div>

  
    <header>
        <h1>Welcome to the Auction System</h1>
        <nav>
            <ul>
                <li><a href="#home">Home</a></li>
                <li><a href="#about">About</a></li>
                <li><a href="#auctions">Auctions</a></li><a href="2.aspx">2.aspx</a>
                <li><a href="#contact">Contact</a></li>
            </ul>
        </nav>
    </header>

    <main>
        <section id="featured-auctions">
            <h2>Featured Auctions</h2>
            <div class="auction-item">
                <img src="item1.jpg" alt="Auction Item 1">
                <h3>Item 1</h3>
                <p>Current Bid: $50</p>
                <button>Place Bid</button>
            </div>
            <div class="auction-item">
                <img src="item2.jpg" alt="Auction Item 2">
                <h3>Item 2</h3>
                <p>Current Bid: $75</p>
                <button>Place Bid</button>
            </div>
            <!-- Add more auction items as needed -->
        </section>
    </main>

    <footer>
        <p>&copy; 2024 Auction System. All rights reserved.</p>
    </footer>

    </div>
    </form>
</body>
</html>
