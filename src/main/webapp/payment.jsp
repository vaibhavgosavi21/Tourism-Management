<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String place = request.getParameter("place");
    String price = request.getParameter("price");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment - Travel Booking</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #74b9ff, #0984e3); min-height: 100vh; }
        
        .header { background: white; padding: 15px 0; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .nav { max-width: 1200px; margin: 0 auto; display: flex; justify-content: space-between; align-items: center; padding: 0 20px; }
        .logo { font-size: 24px; font-weight: bold; color: #0984e3; }
        
        .container { max-width: 600px; margin: 0 auto; padding: 40px 20px; }
        .payment-card { background: white; border-radius: 20px; padding: 40px; box-shadow: 0 20px 40px rgba(0,0,0,0.1); }
        .payment-title { font-size: 28px; font-weight: bold; color: #2d3436; margin-bottom: 30px; text-align: center; }
        
        .booking-summary { background: #f8f9fa; padding: 20px; border-radius: 10px; margin-bottom: 30px; }
        .summary-item { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .total { font-weight: bold; font-size: 18px; color: #00b894; border-top: 1px solid #ddd; padding-top: 10px; }
        
        .payment-methods { margin-bottom: 30px; }
        .method-title { font-size: 18px; font-weight: bold; margin-bottom: 15px; }
        .payment-option { display: flex; align-items: center; padding: 15px; border: 2px solid #e1e8ed; border-radius: 10px; margin-bottom: 10px; cursor: pointer; transition: all 0.3s; }
        .payment-option:hover { border-color: #0984e3; }
        .payment-option.selected { border-color: #0984e3; background: #f0f8ff; }
        .payment-option input { margin-right: 15px; }
        .payment-icon { font-size: 24px; margin-right: 15px; }
        
        .card-details { display: none; margin-top: 20px; padding: 20px; background: #f8f9fa; border-radius: 10px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 500; }
        .form-group input { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px; }
        
        .pay-btn { width: 100%; background: linear-gradient(135deg, #00b894, #00a085); color: white; padding: 15px; border: none; border-radius: 10px; font-size: 18px; font-weight: bold; cursor: pointer; }
        .pay-btn:hover { opacity: 0.9; }
        
        .back-btn { background: #74b9ff; color: white; padding: 10px 20px; border: none; border-radius: 20px; margin-bottom: 20px; cursor: pointer; }
    </style>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <div class="header">
        <div class="nav">
            <div class="logo">Travel & Tourism Management</div>
        </div>
    </div>
    
    <div class="container">
        <button class="back-btn" onclick="history.back()">← Back</button>
        
        <div class="payment-card">
            <h1 class="payment-title">Complete Your Payment</h1>
            
            <div class="booking-summary">
                <h3>Booking Summary</h3>
                <div class="summary-item">
                    <span>Destination:</span>
                    <span><%= place %></span>
                </div>
                <div class="summary-item">
                    <span>Package Price:</span>
                    <span><%= price %></span>
                </div>
                <div class="summary-item">
                    <span>Taxes & Fees:</span>
                    <span>₹2,000</span>
                </div>
                <div class="summary-item total">
                    <span>Total Amount:</span>
                    <span id="totalAmount"><%= price %></span>
                </div>
            </div>
            
            <div class="payment-methods">
                <h3 class="method-title">Select Payment Method</h3>
                
                <div class="payment-option" onclick="selectPayment('card')">
                    <input type="radio" name="payment" value="card" id="card">
                    <i class="fas fa-credit-card payment-icon" style="color: #0984e3;"></i>
                    <div>
                        <strong>Credit/Debit Card</strong>
                        <div style="font-size: 14px; color: #666;">Visa, Mastercard, Rupay</div>
                    </div>
                </div>
                
                <div class="payment-option" onclick="selectPayment('upi')">
                    <input type="radio" name="payment" value="upi" id="upi">
                    <i class="fas fa-mobile-alt payment-icon" style="color: #00b894;"></i>
                    <div>
                        <strong>UPI Payment</strong>
                        <div style="font-size: 14px; color: #666;">PhonePe, Google Pay, Paytm</div>
                    </div>
                </div>
                
                <div class="payment-option" onclick="selectPayment('netbanking')">
                    <input type="radio" name="payment" value="netbanking" id="netbanking">
                    <i class="fas fa-university payment-icon" style="color: #e17055;"></i>
                    <div>
                        <strong>Net Banking</strong>
                        <div style="font-size: 14px; color: #666;">All major banks supported</div>
                    </div>
                </div>
            </div>
            
            <div class="card-details" id="cardDetails">
                <h4>Enter Card Details</h4>
                <div class="form-group">
                    <label>Card Number</label>
                    <input type="text" placeholder="1234 5678 9012 3456" maxlength="19">
                </div>
                <div style="display: flex; gap: 15px;">
                    <div class="form-group" style="flex: 1;">
                        <label>Expiry Date</label>
                        <input type="text" placeholder="MM/YY" maxlength="5">
                    </div>
                    <div class="form-group" style="flex: 1;">
                        <label>CVV</label>
                        <input type="text" placeholder="123" maxlength="3">
                    </div>
                </div>
                <div class="form-group">
                    <label>Cardholder Name</label>
                    <input type="text" placeholder="Enter name on card">
                </div>
            </div>
            
            <div class="payment-amount" style="background: #f8f9fa; padding: 20px; border-radius: 10px; margin-bottom: 20px;">
                <h4 style="margin-bottom: 15px;">Enter Payment Amount</h4>
                <div style="background: #e3f2fd; padding: 15px; border-radius: 8px; margin-bottom: 15px; border-left: 4px solid #2196f3;">
                    <p style="margin: 0; color: #1976d2; font-weight: 500;">
                        <i class="fas fa-info-circle"></i> 
                        Please enter the exact amount: <strong><%= price %></strong>
                    </p>
                    <p style="margin: 5px 0 0 0; font-size: 14px; color: #666;">
                        Enter only the numeric value (e.g., if total is ₹15,000, enter 15000)
                    </p>
                </div>
                <div class="form-group">
                    <label>Amount to Pay</label>
                    <input type="number" id="paymentAmount" placeholder="Enter amount (numbers only)" style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 5px;">
                </div>
                <div id="amountError" style="color: red; font-size: 14px; margin-top: 5px; display: none;"></div>
            </div>
            
            <button class="pay-btn" onclick="processPayment()">Pay Now</button>
        </div>
    </div>
    
    <script>
        function selectPayment(method) {
            document.querySelectorAll('.payment-option').forEach(option => {
                option.classList.remove('selected');
            });
            event.currentTarget.classList.add('selected');
            document.getElementById(method).checked = true;
            
            if (method === 'card') {
                document.getElementById('cardDetails').style.display = 'block';
            } else {
                document.getElementById('cardDetails').style.display = 'none';
            }
        }
        
        function processPayment() {
            const selectedPayment = document.querySelector('input[name="payment"]:checked');
            if (!selectedPayment) {
                alert('Please select a payment method');
                return;
            }
            
            const paymentAmount = document.getElementById('paymentAmount').value;
            const errorDiv = document.getElementById('amountError');
            
            if (!paymentAmount) {
                errorDiv.textContent = 'Please enter payment amount';
                errorDiv.style.display = 'block';
                return;
            }
            
            // Extract numeric value from price string
            const priceStr = '<%= price %>';
            const expectedAmount = parseFloat(priceStr.replace('₹', '').replace(',', ''));
            const enteredAmount = parseFloat(paymentAmount);
            
            if (isNaN(enteredAmount) || enteredAmount <= 0) {
                errorDiv.textContent = 'Please enter a valid amount';
                errorDiv.style.display = 'block';
                return;
            }
            
            if (Math.abs(enteredAmount - expectedAmount) > 0.01) {
                errorDiv.textContent = `Amount must be exactly ${expectedAmount} (you entered ${enteredAmount})`;
                errorDiv.style.display = 'block';
                return;
            }
            
            // Clear any previous errors
            errorDiv.style.display = 'none';
            
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'processPayment';
            
            const totalAmountInput = document.createElement('input');
            totalAmountInput.type = 'hidden';
            totalAmountInput.name = 'totalAmount';
            totalAmountInput.value = '<%= price %>';
            
            const paymentAmountInput = document.createElement('input');
            paymentAmountInput.type = 'hidden';
            paymentAmountInput.name = 'paymentAmount';
            paymentAmountInput.value = paymentAmount;
            
            const placeInput = document.createElement('input');
            placeInput.type = 'hidden';
            placeInput.name = 'place';
            placeInput.value = '<%= place %>';
            
            form.appendChild(totalAmountInput);
            form.appendChild(paymentAmountInput);
            form.appendChild(placeInput);
            
            document.body.appendChild(form);
            form.submit();
        }
    </script>
</body>
</html>