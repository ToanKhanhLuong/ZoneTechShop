<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Test Ship Fee API</title>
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
        input[type="text"], input[type="number"] {
            padding: 8px;
            margin: 5px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 200px;
        }
        .form-group {
            margin: 10px 0;
        }
        label {
            display: inline-block;
            width: 120px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Test Ship Fee API</h1>
        
        <div class="form-group">
            <label>From Province:</label>
            <input type="text" id="fromProvince" value="Hồ Chí Minh">
        </div>
        
        <div class="form-group">
            <label>From District:</label>
            <input type="text" id="fromDistrict" value="Quận 1">
        </div>
        
        <div class="form-group">
            <label>From Ward:</label>
            <input type="text" id="fromWard" value="Phường Bến Nghé">
        </div>
        
        <div class="form-group">
            <label>To Province:</label>
            <input type="text" id="toProvince" value="Hà Nội">
        </div>
        
        <div class="form-group">
            <label>To District:</label>
            <input type="text" id="toDistrict" value="Quận Ba Đình">
        </div>
        
        <div class="form-group">
            <label>To Ward:</label>
            <input type="text" id="toWard" value="Phường Phúc Xá">
        </div>
        
        <div class="form-group">
            <label>Weight (gram):</label>
            <input type="number" id="weight" value="500">
        </div>
        
        <div class="form-group">
            <label>Length (cm):</label>
            <input type="number" id="length" value="20">
        </div>
        
        <div class="form-group">
            <label>Width (cm):</label>
            <input type="number" id="width" value="15">
        </div>
        
        <div class="form-group">
            <label>Height (cm):</label>
            <input type="number" id="height" value="10">
        </div>
        
        <button onclick="testShipFee()">Test Ship Fee</button>
        
        <div id="result"></div>
    </div>

    <script>
        function testShipFee() {
            const fromProvince = document.getElementById('fromProvince').value;
            const fromDistrict = document.getElementById('fromDistrict').value;
            const fromWard = document.getElementById('fromWard').value;
            const toProvince = document.getElementById('toProvince').value;
            const toDistrict = document.getElementById('toDistrict').value;
            const toWard = document.getElementById('toWard').value;
            const weight = document.getElementById('weight').value;
            const length = document.getElementById('length').value;
            const width = document.getElementById('width').value;
            const height = document.getElementById('height').value;
            
            const resultDiv = document.getElementById('result');
            resultDiv.innerHTML = '<div class="result">Đang tính phí ship...</div>';
            
            const params = new URLSearchParams({
                fromProvince: fromProvince,
                fromDistrict: fromDistrict,
                fromWard: fromWard,
                toProvince: toProvince,
                toDistrict: toDistrict,
                toWard: toWard,
                weight: weight,
                length: length,
                width: width,
                height: height
            });
            
            fetch('ship-fee?' + params.toString())
                .then(response => response.json())
                .then(data => {
                    if (data.error) {
                        resultDiv.innerHTML = '<div class="result error">Error: ' + data.error + '</div>';
                    } else {
                        resultDiv.innerHTML = '<div class="result success">' +
                            '<h4>Kết quả tính phí ship:</h4>' +
                            '<p><strong>Phí ship:</strong> ' + (data.shipFee ? data.shipFee.toLocaleString() + ' VNĐ' : 'N/A') + '</p>' +
                            '<p><strong>Thời gian dự kiến:</strong> ' + (data.estimatedTime || 'N/A') + '</p>' +
                            '<p><strong>Dịch vụ:</strong> ' + (data.service || 'N/A') + '</p>' +
                            '<p><strong>Ghi chú:</strong> ' + (data.note || 'N/A') + '</p>' +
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