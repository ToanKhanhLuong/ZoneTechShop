<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.account" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Cancel Debug</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        button { background: #dc3545; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background: #c82333; }
        .result { margin-top: 20px; padding: 10px; border-radius: 4px; }
        .success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .debug { background: #d1ecf1; color: #0c5460; border: 1px solid #bee5eb; }
    </style>
</head>
<body>
    <h1>Test Cancel Delivery Order - Debug</h1>
    
    <%
    account acc = (account) session.getAttribute("acc");
    if (acc != null) {
        out.println("<h2>✅ Logged In</h2>");
        out.println("<p>User ID: " + acc.getUser_id() + "</p>");
        out.println("<p>Role ID: " + acc.getRole_id() + "</p>");
        out.println("<p>Name: " + acc.getName() + "</p>");
        
        if (acc.getRole_id() == 2) {
            out.println("<p style='color: green;'>✅ You are a shipper - can access delivery functions</p>");
        } else {
            out.println("<p style='color: red;'>❌ You are NOT a shipper (Role ID: " + acc.getRole_id() + ") - cannot access delivery functions</p>");
        }
    } else {
        out.println("<h2>❌ Not Logged In</h2>");
        out.println("<p>Please <a href='Login.jsp'>login</a> with a shipper account (Role ID = 2)</p>");
    }
    %>
    
    <h2>Test Cancel Function - Debug Mode</h2>
    <form id="cancelForm">
        <div class="form-group">
            <label for="deliveryOrderId">Delivery Order ID:</label>
            <input type="number" id="deliveryOrderId" name="deliveryOrderId" value="1" required>
        </div>
        <div class="form-group">
            <label for="cancelReason">Cancel Reason:</label>
            <textarea id="cancelReason" name="cancelReason" rows="4" required placeholder="Nhập lý do hủy đơn hàng...">Test hủy đơn hàng</textarea>
        </div>
        <button type="button" onclick="testCancelDebug()">Test Cancel (Debug)</button>
    </form>
    
    <div id="result"></div>
    
    <script>
        function testCancelDebug() {
            const formData = new FormData();
            const deliveryOrderId = document.getElementById('deliveryOrderId').value;
            const cancelReason = document.getElementById('cancelReason').value;
            
            console.log('=== DEBUG INFO ===');
            console.log('deliveryOrderId:', deliveryOrderId);
            console.log('deliveryOrderId type:', typeof deliveryOrderId);
            console.log('cancelReason:', cancelReason);
            console.log('cancelReason type:', typeof cancelReason);
            
            // Validate deliveryOrderId
            if (!deliveryOrderId || deliveryOrderId.trim() === '') {
                document.getElementById('result').innerHTML = 
                    '<div class="result error"><h3>❌ Error:</h3><p>deliveryOrderId is empty or null</p></div>';
                return;
            }
            
            // Check if deliveryOrderId is a valid number
            const orderIdNum = parseInt(deliveryOrderId);
            if (isNaN(orderIdNum)) {
                document.getElementById('result').innerHTML = 
                    '<div class="result error"><h3>❌ Error:</h3><p>deliveryOrderId is not a valid number: ' + deliveryOrderId + '</p></div>';
                return;
            }
            
            formData.append('deliveryOrderId', deliveryOrderId);
            formData.append('cancelReason', cancelReason);
            
            // Log FormData contents
            console.log('=== FormData Contents ===');
            for (let [key, value] of formData.entries()) {
                console.log(key + ': ' + value + ' (type: ' + typeof value + ')');
            }
            
            document.getElementById('result').innerHTML = 
                '<div class="result debug"><h3>🔄 Sending Request...</h3><p>deliveryOrderId: ' + deliveryOrderId + '</p><p>cancelReason: ' + cancelReason + '</p></div>';
            
            fetch('cancel-delivery', {
                method: 'POST',
                body: formData
            })
            .then(response => {
                console.log('Response status:', response.status);
                console.log('Response headers:', response.headers);
                return response.text();
            })
            .then(data => {
                console.log('Raw response data:', data);
                
                try {
                    const jsonData = JSON.parse(data);
                    const resultDiv = document.getElementById('result');
                    if (jsonData.success) {
                        resultDiv.innerHTML = '<div class="result success"><h3>✅ Success:</h3><pre>' + JSON.stringify(jsonData, null, 2) + '</pre></div>';
                    } else {
                        resultDiv.innerHTML = '<div class="result error"><h3>❌ Error:</h3><pre>' + JSON.stringify(jsonData, null, 2) + '</pre></div>';
                    }
                } catch (e) {
                    document.getElementById('result').innerHTML = 
                        '<div class="result error"><h3>❌ Parse Error:</h3><p>Could not parse JSON response:</p><pre>' + data + '</pre></div>';
                }
            })
            .catch(error => {
                console.error('Fetch error:', error);
                document.getElementById('result').innerHTML = 
                    '<div class="result error"><h3>❌ Network Error:</h3><pre>' + error.message + '</pre></div>';
            });
        }
    </script>
</body>
</html> 