<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Delhi</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f0f0;
        margin: 0;
        padding: 0;
    }
    .main-heading {
        display: flex;
        align-items: center;
        justify-content: center;
        text-align: center;
        padding: 20px;
        background-color: #fff;
        border-bottom: 1px solid #ddd;
        margin: 10px;
    }
 
    .container {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        padding: 20px;
    }
    .place {
        background-color: #fff;
        border: 1px solid #ddd;
        margin: 10px;
        padding: 20px;
        width: calc(33% - 40px); /* 3 items per row */
        box-sizing: border-box;
        text-align: center;
        text-decoration: none;
        color: inherit; /* Inherit color for links */
    }
    .place:hover {
        background-color: #f0f0f0;
    }
    h2 {
        color: #333;
    }
    p {
        color: #666;
    }
</style>
</head>
<body>
<div class="main-heading">
    <h1>Top Places in Delhi</h1>
</div>


<div class="container">
    <a href="https://www.agoda.com/en-in/search?poi=22442&site_id=1914936&tag=86d66ff8-b86d-4bcc-9198-babbebf5cf5d&device=c&network=o&msclkid=c49ec090a56d1b9277d8a63437a069d7&checkIn=2024-07-29&checkOut=2024-07-30&adults=1&rooms=1&pslc=1&ds=t%2BhH2pBoKMECguMH" class="place">
        <h2>Taj Mahal</h2>
        <p>One of the seven wonders of the world, located in Agra, India.</p>
    </a>
    <a href="https://www.tripadvisor.in/HotelsNear-g304551-d311626-zff8-Qutub_Minar-New_Delhi_National_Capital_Territory_of_Delhi.html" class="place">
        <h2>Qutub Minar</h2>
        <p>Tallest minaret in India.</p>
    </a>
    <a href="https://www.agoda.com/en-in/?site_id=1914936&tag=1ffb15bc-c1d4-0d54-377b-03258579d30c&device=c&network=o&msclkid=76f7855709fc1c76d6d2e3f39af489a9&checkIn=2024-07-29&checkOut=2024-07-30&adults=1&rooms=1&pslc=1&ds=IZEJ0i1aYxnvYs0Y" class="place">
        <h2>India Gate</h2>
        <p>War memorial located astride the Rajpath.</p>
    </a>
    <a href="https://www.agoda.com/en-in/?site_id=1914936&tag=1ffb15bc-c1d4-0d54-377b-03258579d30c&device=c&network=o&msclkid=76f7855709fc1c76d6d2e3f39af489a9&checkIn=2024-07-29&checkOut=2024-07-30&adults=1&rooms=1&pslc=1&ds=IZEJ0i1aYxnvYs0Y" class="place">
        <h2>Lotus Temple</h2>
        <p>Bahá'í House of Worship.</p>
    </a>
    <a href="https://www.humayunstomb.com" class="place">
        <h2>Humayun's Tomb</h2>
        <p>Mausoleum of Mughal Emperor Humayun.</p>
    </a>
    <a href="https://www.agoda.com/en-in/?site_id=1914936&tag=1ffb15bc-c1d4-0d54-377b-03258579d30c&device=c&network=o&msclkid=76f7855709fc1c76d6d2e3f39af489a9&checkIn=2024-07-29&checkOut=2024-07-30&adults=1&rooms=1&pslc=1&ds=IZEJ0i1aYxnvYs0Y" class="place">
        <h2>Jama Masjid</h2>
        <p>One of the largest mosques in India.</p>
    </a>
    <a href="https://www.agoda.com/en-in/?site_id=1914936&tag=1ffb15bc-c1d4-0d54-377b-03258579d30c&device=c&network=o&msclkid=76f7855709fc1c76d6d2e3f39af489a9&checkIn=2024-07-29&checkOut=2024-07-30&adults=1&rooms=1&pslc=1&ds=IZEJ0i1aYxnvYs0Y" class="place">
        <h2>Akshardham Temple</h2>
        <p>Hindu temple complex in Delhi.</p>
    </a>
    <a href="https://www.agoda.com/en-in/?site_id=1914936&tag=1ffb15bc-c1d4-0d54-377b-03258579d30c&device=c&network=o&msclkid=76f7855709fc1c76d6d2e3f39af489a9&checkIn=2024-07-29&checkOut=2024-07-30&adults=1&rooms=1&pslc=1&ds=IZEJ0i1aYxnvYs0Y" class="place">
        <h2>Chandni Chowk</h2>
        <p>Historic market in Old Delhi.</p>
    </a>
    <a href="https://www.agoda.com/en-in/?site_id=1914936&tag=1ffb15bc-c1d4-0d54-377b-03258579d30c&device=c&network=o&msclkid=76f7855709fc1c76d6d2e3f39af489a9&checkIn=2024-07-29&checkOut=2024-07-30&adults=1&rooms=1&pslc=1&ds=IZEJ0i1aYxnvYs0Y" class="place">
        <h2>Rashtrapati Bhavan</h2>
        <p>Official residence of the President of India.</p>
    </a>
</div>

</body>
</html>
