<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="entity.account" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Login Status</title>
</head>
<body>
    <h1>Test Login Status</h1>
    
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
    
    <h2>Test Cancel Order</h2>
    <form id="cancelForm">
        <div>
            <label for="deliveryOrderId">Delivery Order ID:</label>
            <input type="number" id="deliveryOrderId" name="id" value="1" required>
        </div>
        <div>
            <label for="cancelReason">Cancel Reason:</label>
            <textarea id="cancelReason" name="cancelReason" rows="4" required>Test cancellation reason</textarea>
        </div>
        <button type="button" onclick="testCancel()">Test Cancel</button>
    </form>
    
    <div id="result"></div>
    
    <script>
        function testCancel() {
            const formData = new FormData();
            const id = document.getElementById('deliveryOrderId').value;
            const cancelReason = document.getElementById('cancelReason').value;
            
            console.log('Sending parameters:', { id, cancelReason });
            
            formData.append('service', 'update-status');
            formData.append('id', id);
            formData.append('status', 'Cancelled');
            formData.append('cancelReason', cancelReason);
            
            // Log FormData contents
            for (let [key, value] of formData.entries()) {
                console.log(key + ': ' + value);
            }
            
            fetch('delivery-order', {
                method: 'POST',
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                },
                body: formData
            })
            .then(response => {
                console.log('Response status:', response.status);
                console.log('Response headers:', response.headers);
                return response.text(); // Use text() instead of json() to see raw response
            })
            .then(data => {
                console.log('Response data:', data);
                try {
                    const jsonData = JSON.parse(data);
                    document.getElementById('result').innerHTML = 
                        '<h3>Result:</h3><pre>' + JSON.stringify(jsonData, null, 2) + '</pre>';
                } catch (e) {
                    document.getElementById('result').innerHTML = 
                        '<h3>Raw Response (not JSON):</h3><pre>' + data + '</pre>';
                }
            })
            .catch(error => {
                console.error('Fetch error:', error);
                document.getElementById('result').innerHTML = 
                    '<h3>Error:</h3><pre>' + error.message + '</pre>';
            });
        }
    </script>
</body>
</html> 