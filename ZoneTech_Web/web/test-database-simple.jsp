<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test Database Simple</title>
</head>
<body>
    <h1>Test Database Connection</h1>
    
    <%
    try {
        // Test database connection
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        String url = "jdbc:sqlserver://localhost:1433;databaseName=TestDB2;encrypt=true;trustServerCertificate=true";
        String username = "sa";
        String password = "123456";
        
        Connection conn = DriverManager.getConnection(url, username, password);
        out.println("<h2>✅ Database Connection: SUCCESS</h2>");
        
        // Test 1: Check if DeliveryOrder table exists
        out.println("<h2>Test 1: Check DeliveryOrder table</h2>");
        DatabaseMetaData metaData = conn.getMetaData();
        ResultSet tables = metaData.getTables(null, null, "DeliveryOrder", null);
        if (tables.next()) {
            out.println("<p>✅ DeliveryOrder table exists</p>");
        } else {
            out.println("<p>❌ DeliveryOrder table does not exist</p>");
        }
        
        // Test 2: Check current columns
        out.println("<h2>Test 2: Current columns in DeliveryOrder</h2>");
        ResultSet columns = metaData.getColumns(null, null, "DeliveryOrder", null);
        out.println("<table border='1'>");
        out.println("<tr><th>Column Name</th><th>Data Type</th><th>Nullable</th></tr>");
        while (columns.next()) {
            String columnName = columns.getString("COLUMN_NAME");
            String dataType = columns.getString("TYPE_NAME");
            String nullable = columns.getString("IS_NULLABLE");
            out.println("<tr><td>" + columnName + "</td><td>" + dataType + "</td><td>" + nullable + "</td></tr>");
        }
        out.println("</table>");
        
        // Test 3: Try to add deliveryTitle column
        out.println("<h2>Test 3: Try to add deliveryTitle column</h2>");
        try {
            Statement stmt = conn.createStatement();
            String alterQuery = "ALTER TABLE DeliveryOrder ADD deliveryTitle NVARCHAR(500)";
            stmt.executeUpdate(alterQuery);
            out.println("<p>✅ Successfully added deliveryTitle column</p>");
        } catch (SQLException e) {
            out.println("<p>❌ Error adding deliveryTitle column: " + e.getMessage() + "</p>");
        }
        
        // Test 4: Try to add deliveryImage column
        out.println("<h2>Test 4: Try to add deliveryImage column</h2>");
        try {
            Statement stmt = conn.createStatement();
            String alterQuery = "ALTER TABLE DeliveryOrder ADD deliveryImage NVARCHAR(500)";
            stmt.executeUpdate(alterQuery);
            out.println("<p>✅ Successfully added deliveryImage column</p>");
        } catch (SQLException e) {
            out.println("<p>❌ Error adding deliveryImage column: " + e.getMessage() + "</p>");
        }
        
        // Test 5: Check columns again
        out.println("<h2>Test 5: Check columns after adding</h2>");
        ResultSet columnsAfter = metaData.getColumns(null, null, "DeliveryOrder", null);
        out.println("<table border='1'>");
        out.println("<tr><th>Column Name</th><th>Data Type</th><th>Nullable</th></tr>");
        while (columnsAfter.next()) {
            String columnName = columnsAfter.getString("COLUMN_NAME");
            String dataType = columnsAfter.getString("TYPE_NAME");
            String nullable = columnsAfter.getString("IS_NULLABLE");
            out.println("<tr><td>" + columnName + "</td><td>" + dataType + "</td><td>" + nullable + "</td></tr>");
        }
        out.println("</table>");
        
        // Test 6: Try to update a delivery order
        out.println("<h2>Test 6: Try to update delivery order</h2>");
        try {
            Statement stmt = conn.createStatement();
            String updateQuery = "UPDATE DeliveryOrder SET shippingStatus = 'Cancelled', deliveryTitle = 'Test cancel reason' WHERE deliveryOrder_id = 1";
            int rowsAffected = stmt.executeUpdate(updateQuery);
            out.println("<p>✅ Updated " + rowsAffected + " row(s)</p>");
        } catch (SQLException e) {
            out.println("<p>❌ Error updating delivery order: " + e.getMessage() + "</p>");
        }
        
        conn.close();
        
    } catch (Exception e) {
        out.println("<h2>❌ Database Error:</h2>");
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