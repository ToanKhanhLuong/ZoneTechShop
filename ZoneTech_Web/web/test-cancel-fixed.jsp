<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.account" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Cancel Fixed</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
        button { background: #dc3545; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; margin: 5px; }
        button:hover { background: #c82333; }
        .result { margin-top: 20px; padding: 10px; border-radius: 4px; }
        .success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .debug { background: #d1ecf1; color: #0c5460; border: 1px solid #bee5eb; }
    </style>
</head>
<body>
    <h1>Test Cancel Delivery Order - Fixed</h1>
    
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
    
    <h2>Test Cancel Function - Multiple Methods</h2>
    
    <h3>Method 1: FormData</h3>
    <form id="cancelForm1">
        <div class="form-group">
            <label for="deliveryOrderId1">Delivery Order ID:</label>
            <input type="number" id="deliveryOrderId1" name="deliveryOrderId" value="1" required>
        </div>
        <div class="form-group">
            <label for="cancelReason1">Cancel Reason:</label>
            <textarea id="cancelReason1" name="cancelReason" rows="4" required placeholder="Nhập lý do hủy đơn hàng...">Test hủy đơn hàng</textarea>
        </div>
        <button type="button" onclick="testCancelFormData()">Test Cancel (FormData)</button>
    </form>
    
    <h3>Method 2: URLSearchParams</h3>
    <form id="cancelForm2">
        <div class="form-group">
            <label for="deliveryOrderId2">Delivery Order ID:</label>
            <input type="number" id="deliveryOrderId2" name="deliveryOrderId" value="1" required>
        </div>
        <div class="form-group">
            <label for="cancelReason2">Cancel Reason:</label>
            <textarea id="cancelReason2" name="cancelReason" rows="4" required placeholder="Nhập lý do hủy đơn hàng...">Test hủy đơn hàng</textarea>
        </div>
        <button type="button" onclick="testCancelURLParams()">Test Cancel (URLSearchParams)</button>
    </form>
    
    <h3>Method 3: JSON</h3>
    <form id="cancelForm3">
        <div class="form-group">
            <label for="deliveryOrderId3">Delivery Order ID:</label>
            <input type="number" id="deliveryOrderId3" name="deliveryOrderId" value="1" required>
        </div>
        <div class="form-group">
            <label for="cancelReason3">Cancel Reason:</label>
            <textarea id="cancelReason3" name="cancelReason" rows="4" required placeholder="Nhập lý do hủy đơn hàng...">Test hủy đơn hàng</textarea>
        </div>
        <button type="button" onclick="testCancelJSON()">Test Cancel (JSON)</button>
    </form>
    
    <div id="result"></div>
    
    <script>
        function testCancelFormData() {
            const formData = new FormData();
            const deliveryOrderId = document.getElementById('deliveryOrderId1').value;
            const cancelReason = document.getElementById('cancelReason1').value;
            
            console.log('=== FormData Method ===');
            console.log('deliveryOrderId:', deliveryOrderId);
            console.log('cancelReason:', cancelReason);
            
            formData.append('deliveryOrderId', deliveryOrderId);
            formData.append('cancelReason', cancelReason);
            
            // Log FormData contents
            console.log('=== FormData Contents ===');
            for (let [key, value] of formData.entries()) {
                console.log(key + ': ' + value);
            }
            
            document.getElementById('result').innerHTML = 
                '<div class="result debug"><h3>🔄 Sending FormData Request...</h3><p>deliveryOrderId: ' + deliveryOrderId + '</p><p>cancelReason: ' + cancelReason + '</p></div>';
            
            fetch('cancel-delivery', {
                method: 'POST',
                body: formData
            })
            .then(response => response.text())
            .then(data => {
                console.log('FormData Response:', data);
                document.getElementById('result').innerHTML = 
                    '<div class="result debug"><h3>FormData Response:</h3><pre>' + data + '</pre></div>';
            })
            .catch(error => {
                console.error('FormData Error:', error);
                document.getElementById('result').innerHTML = 
                    '<div class="result error"><h3>❌ FormData Error:</h3><pre>' + error.message + '</pre></div>';
            });
        }
        
        function testCancelURLParams() {
            const deliveryOrderId = document.getElementById('deliveryOrderId2').value;
            const cancelReason = document.getElementById('cancelReason2').value;
            
            console.log('=== URLSearchParams Method ===');
            console.log('deliveryOrderId:', deliveryOrderId);
            console.log('cancelReason:', cancelReason);
            
            const params = new URLSearchParams();
            params.append('deliveryOrderId', deliveryOrderId);
            params.append('cancelReason', cancelReason);
            
            document.getElementById('result').innerHTML = 
                '<div class="result debug"><h3>🔄 Sending URLSearchParams Request...</h3><p>deliveryOrderId: ' + deliveryOrderId + '</p><p>cancelReason: ' + cancelReason + '</p></div>';
            
            fetch('cancel-delivery', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: params
            })
            .then(response => response.text())
            .then(data => {
                console.log('URLSearchParams Response:', data);
                document.getElementById('result').innerHTML = 
                    '<div class="result debug"><h3>URLSearchParams Response:</h3><pre>' + data + '</pre></div>';
            })
            .catch(error => {
                console.error('URLSearchParams Error:', error);
                document.getElementById('result').innerHTML = 
                    '<div class="result error"><h3>❌ URLSearchParams Error:</h3><pre>' + error.message + '</pre></div>';
            });
        }
        
        function testCancelJSON() {
            const deliveryOrderId = document.getElementById('deliveryOrderId3').value;
            const cancelReason = document.getElementById('cancelReason3').value;
            
            console.log('=== JSON Method ===');
            console.log('deliveryOrderId:', deliveryOrderId);
            console.log('cancelReason:', cancelReason);
            
            const jsonData = {
                deliveryOrderId: deliveryOrderId,
                cancelReason: cancelReason
            };
            
            document.getElementById('result').innerHTML = 
                '<div class="result debug"><h3>🔄 Sending JSON Request...</h3><p>deliveryOrderId: ' + deliveryOrderId + '</p><p>cancelReason: ' + cancelReason + '</p></div>';
            
            fetch('cancel-delivery', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(jsonData)
            })
            .then(response => response.text())
            .then(data => {
                console.log('JSON Response:', data);
                document.getElementById('result').innerHTML = 
                    '<div class="result debug"><h3>JSON Response:</h3><pre>' + data + '</pre></div>';
            })
            .catch(error => {
                console.error('JSON Error:', error);
                document.getElementById('result').innerHTML = 
                    '<div class="result error"><h3>❌ JSON Error:</h3><pre>' + error.message + '</pre></div>';
            });
        }
    </script>
</body>
</html> 