<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Test API Get Location</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
        }
        .result {
            background-color: #f5f5f5;
            padding: 15px;
            border-radius: 5px;
            margin: 10px 0;
        }
        .error {
            background-color: #ffebee;
            color: #c62828;
        }
        .success {
            background-color: #e8f5e8;
            color: #2e7d32;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin: 5px;
        }
        button:hover {
            background-color: #45a049;
        }
        input[type="text"] {
            padding: 8px;
            margin: 5px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 200px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Test API Get Location</h1>
        
        <div>
            <h3>Test với địa chỉ cụ thể:</h3>
            <input type="text" id="address" placeholder="Nhập địa chỉ..." value="123 Nguyễn Huệ, Quận 1, TP.HCM">
            <button onclick="testGetLocation()">Test Get Location</button>
        </div>
        
        <div>
            <h3>Test với tọa độ:</h3>
            <input type="text" id="lat" placeholder="Latitude" value="10.762622">
            <input type="text" id="lng" placeholder="Longitude" value="106.660172">
            <button onclick="testGetLocationFromCoords()">Test Get Location from Coordinates</button>
        </div>
        
        <div id="result"></div>
    </div>

    <script>
        function testGetLocation() {
            const address = document.getElementById('address').value;
            const resultDiv = document.getElementById('result');
            
            resultDiv.innerHTML = '<div class="result">Đang test...</div>';
            
            fetch('get-location?address=' + encodeURIComponent(address))
                .then(response => response.json())
                .then(data => {
                    if (data.error) {
                        resultDiv.innerHTML = '<div class="result error">Error: ' + data.error + '</div>';
                    } else {
                        resultDiv.innerHTML = '<div class="result success">' +
                            '<h4>Kết quả:</h4>' +
                            '<p><strong>Địa chỉ:</strong> ' + (data.address || 'N/A') + '</p>' +
                            '<p><strong>Latitude:</strong> ' + (data.lat || 'N/A') + '</p>' +
                            '<p><strong>Longitude:</strong> ' + (data.lng || 'N/A') + '</p>' +
                            '<p><strong>Formatted Address:</strong> ' + (data.formatted_address || 'N/A') + '</p>' +
                            '</div>';
                    }
                })
                .catch(error => {
                    resultDiv.innerHTML = '<div class="result error">Network Error: ' + error.message + '</div>';
                });
        }
        
        function testGetLocationFromCoords() {
            const lat = document.getElementById('lat').value;
            const lng = document.getElementById('lng').value;
            const resultDiv = document.getElementById('result');
            
            resultDiv.innerHTML = '<div class="result">Đang test...</div>';
            
            fetch('get-location?lat=' + lat + '&lng=' + lng)
                .then(response => response.json())
                .then(data => {
                    if (data.error) {
                        resultDiv.innerHTML = '<div class="result error">Error: ' + data.error + '</div>';
                    } else {
                        resultDiv.innerHTML = '<div class="result success">' +
                            '<h4>Kết quả:</h4>' +
                            '<p><strong>Địa chỉ:</strong> ' + (data.address || 'N/A') + '</p>' +
                            '<p><strong>Latitude:</strong> ' + (data.lat || 'N/A') + '</p>' +
                            '<p><strong>Longitude:</strong> ' + (data.lng || 'N/A') + '</p>' +
                            '<p><strong>Formatted Address:</strong> ' + (data.formatted_address || 'N/A') + '</p>' +
                            '</div>';
                    }
                })
                .catch(error => {
                    resultDiv.innerHTML = '<div class="result error">Network Error: ' + error.message + '</div>';
                });
        }
    </script>
</body>
</html>
