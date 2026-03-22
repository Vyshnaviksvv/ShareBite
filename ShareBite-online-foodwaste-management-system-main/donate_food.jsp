<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Donate Food | ShareBite</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        
        body { 
            /* Background image with overlay */
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), 
                        url('https://images.unsplash.com/photo-1488521787991-ed7bbaae773c?ixlib=rb-4.0.3&auto=format&fit=crop&w=1470&q=80');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            display: flex; 
            justify-content: center; 
            align-items: center; 
            height: 100vh; 
        }

        .form-card { 
            background: rgba(255, 255, 255, 0.95); 
            width: 500px; 
            padding: 40px; 
            border-radius: 20px; 
            box-shadow: 0 15px 35px rgba(0,0,0,0.3); 
        }

        .form-card h2 { color: #27ae60; text-align: center; margin-bottom: 25px; font-size: 28px; }

        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; color: #2c3e50; font-weight: 600; }
        
        /* Radio Buttons Styling */
        .radio-group { display: flex; gap: 20px; margin-top: 5px; }
        .radio-option { display: flex; align-items: center; gap: 8px; cursor: pointer; }
        .radio-option input { cursor: pointer; width: 18px; height: 18px; accent-color: #27ae60; }

        .form-group input[type="text"], 
        .form-group input[type="number"], 
        .form-group textarea { 
            width: 100%; padding: 12px; border: 1.5px solid #ddd; border-radius: 8px; outline: none; transition: 0.3s;
        }

        .form-group input:focus, .form-group textarea:focus { border-color: #27ae60; box-shadow: 0 0 8px rgba(39,174,96,0.2); }

        .qty-input { display: flex; align-items: center; gap: 10px; }
        .qty-input span { font-weight: bold; color: #2c3e50; }

        .submit-btn { 
            width: 100%; padding: 15px; background: #27ae60; color: white; border: none; 
            border-radius: 8px; cursor: pointer; font-size: 18px; font-weight: bold; transition: 0.3s; 
        }
        .submit-btn:hover { background: #219150; transform: translateY(-2px); }

        .back-link { display: block; text-align: center; margin-top: 20px; color: #7f8c8d; text-decoration: none; font-weight: 500; }
        .back-link:hover { color: #2c3e50; }
    </style>
</head>
<body>

    <div class="form-card">
        <h2><i class="fas fa-box-heart"></i> Food Donation</h2>
        <form action="DonateServlet" method="post">
            
            <div class="form-group">
                <label>Food Category</label>
                <div class="radio-group">
                    <label class="radio-option">
                        <input type="radio" name="foodType" value="Cooked Food" checked> Cooked Food
                    </label>
                    <label class="radio-option">
                        <input type="radio" name="foodType" value="Raw Ingredients"> Raw Ingredients
                    </label>
                </div>
            </div>

            <div class="form-group">
                <label>Item Name</label>
                <input type="text" name="foodItem" placeholder="e.g. Rice & Dal, Vegetables" required>
            </div>

            <div class="form-group">
                <label>Quantity</label>
                <div class="qty-input">
                    <input type="number" name="quantity" min="1" placeholder="Enter number" required>
                    <span>Meals</span>
                </div>
            </div>

            <div class="form-group">
                <label>Pickup Address</label>
                <textarea name="address" placeholder="Enter full address for pickup" required></textarea>
            </div>

            <button type="submit" class="submit-btn">Confirm Donation</button>
            <a href="donor_dashboard.jsp" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </form>
    </div>

</body>
</html>