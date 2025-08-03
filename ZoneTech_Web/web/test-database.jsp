<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.DeliveryOrderDAO" %>
<%@ page import="entity.DeliveryOrder" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Database</title>
</head>
<body>
    <h1>Test Database Connection</h1>
    
    <%
    try {
        DeliveryOrderDAO dao = new DeliveryOrderDAO();
        
        // Test 1: Get all delivery orders
        out.println("<h2>Test 1: Get all delivery orders</h2>");
        List<DeliveryOrder> allOrders = dao.getDeliveryOrdersByShipperId(1);
        out.println("<p>Found " + allOrders.size() + " delivery orders</p>");
        
        if (!allOrders.isEmpty()) {
            out.println("<h3>First 3 orders:</h3>");
            for (int i = 0; i < Math.min(3, allOrders.size()); i++) {
                DeliveryOrder order = allOrders.get(i);
                out.println("<p>ID: " + order.getDeliveryOrderId() + 
                          ", Status: " + order.getShippingStatus() + 
                          ", Shipper ID: " + order.getShipperId() + "</p>");
            }
        }
        
        // Test 2: Get specific delivery order
        out.println("<h2>Test 2: Get delivery order by ID</h2>");
        DeliveryOrder order1 = dao.getDeliveryOrderById(1);
        if (order1 != null) {
            out.println("<p>Order 1: ID=" + order1.getDeliveryOrderId() + 
                      ", Status=" + order1.getShippingStatus() + 
                      ", Shipper ID=" + order1.getShipperId() + "</p>");
        } else {
            out.println("<p>Order 1 not found</p>");
        }
        
        // Test 3: Check if columns exist
        out.println("<h2>Test 3: Check deliveryImage and deliveryTitle columns</h2>");
        if (!allOrders.isEmpty()) {
            DeliveryOrder firstOrder = allOrders.get(0);
            out.println("<p>deliveryImage: " + (firstOrder.getDeliveryImage() != null ? firstOrder.getDeliveryImage() : "NULL") + "</p>");
            out.println("<p>deliveryTitle: " + (firstOrder.getDeliveryTitle() != null ? firstOrder.getDeliveryTitle() : "NULL") + "</p>");
        }
        
    } catch (Exception e) {
        out.println("<h2>Database Error:</h2>");
        out.println("<p>" + e.getMessage() + "</p>");
        e.printStackTrace(new java.io.PrintWriter(out));
    }
    %>
    
    <h2>Test Cancel Function</h2>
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
            
            fetch('delivery-order', {
                method: 'POST',
                headers: {
                    'X-Requested-With': 'XMLHttpRequest'
                },
                body: formData
            })
            .then(response => {
                console.log('Response status:', response.status);
                return response.text();
            })
            .then(data => {
                console.log('Response data:', data);
                document.getElementById('result').innerHTML = 
                    '<h3>Raw Response:</h3><pre>' + data + '</pre>';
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