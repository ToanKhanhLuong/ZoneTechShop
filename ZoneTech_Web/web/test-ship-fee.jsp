<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Test GHN Shipping Fee</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f2f2f2;
            padding: 40px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        form {
            max-width: 500px;
            margin: 0 auto;
            background-color: #fff;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #555;
        }

        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 8px 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            margin-top: 25px;
            width: 100%;
            padding: 10px;
            background-color: #4CAF50;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background-color: #45a049;
        }

        #result {
            max-width: 500px;
            margin: 20px auto;
            background-color: #fff;
            padding: 20px;
            border-left: 6px solid #4CAF50;
            font-family: monospace;
            white-space: pre-wrap;
        }

        .error {
            border-left-color: red;
            color: red;
        }
    </style>
</head>
<body>

    <h2>Tính phí v?n chuy?n (GHN)</h2>
    <form id="feeForm">
        <label>From District ID:</label>
        <input type="number" name="from_district" value="1542">

        <label>To District ID:</label>
        <input type="number" name="to_district" value="1444">

        <label>To Ward Code:</label>
        <input type="text" name="to_ward_code" value="20314">

        <label>Service ID:</label>
        <input type="number" name="service_id" value="53321">

        <label>Insurance Value (VND):</label>
        <input type="number" name="insurance_value" value="500000">

        <label>Weight (grams):</label>
        <input type="number" name="weight" value="1000">

        <label>Length (cm):</label>
        <input type="number" name="length" value="15">

        <label>Width (cm):</label>
        <input type="number" name="width" value="15">

        <label>Height (cm):</label>
        <input type="number" name="height" value="15">

        <button type="submit">Tính phí</button>
    </form>

    <div id="result"></div>

    <script>
        document.getElementById("feeForm").addEventListener("submit", function(e) {
            e.preventDefault();
            const form = e.target;
            const formData = new FormData(form);
            const params = new URLSearchParams();

            for (const [key, value] of formData.entries()) {
                params.append(key, value);
            }

            fetch("/ZoneTech_Web/ghn/fee", {
                method: "POST",
                headers: {
                    "Content-Type": "application/x-www-form-urlencoded"
                },
                body: params
            })
            .then(res => res.json())
            .then(data => {
                const resultBox = document.getElementById("result");
                resultBox.className = "";
                if (data.code === 200 && data.data) {
                    resultBox.innerHTML = "? T?ng phí: " + data.data.total + " VN?";
                } else {
                    resultBox.classList.add("error");
                    resultBox.innerHTML = "? L?i: " + (data.message || JSON.stringify(data));
                }
            })
            .catch(err => {
                const resultBox = document.getElementById("result");
                resultBox.className = "error";
                resultBox.innerHTML = "? L?i h? th?ng: " + err.message;
            });
        });
    </script>

</body>
</html>
