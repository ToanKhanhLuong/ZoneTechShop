<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chọn địa chỉ</title>
    <style>
        body { font-family: Arial, sans-serif; }
        label { font-weight: bold; }
        select { width: 300px; padding: 6px; margin-bottom: 10px; }
    </style>
</head>
<body>
    <h3>Địa chỉ giao hàng</h3>

    <label>Tỉnh/Thành phố:</label><br>
    <select id="province"></select><br>

    <label>Quận/Huyện:</label><br>
    <select id="district"></select><br>

    <label>Phường/Xã:</label><br>
    <select id="ward"></select>

    <script>
        function decodeUtf8(str) {
            try {
                return decodeURIComponent(escape(str));
            } catch {
                return str;
            }
        }

        let isPopulatingProvince = false;

        async function loadProvinces() {
            isPopulatingProvince = true;
            const res = await fetch('/ZoneTech_Web/api/address?type=province');
            const data = await res.json();
            const select = document.getElementById('province');
            select.innerHTML = '<option value="">-- Chọn Tỉnh/Thành phố --</option>';

            data.data.forEach(p => {
                const opt = document.createElement('option');
                opt.value = p.ProvinceID;
                opt.text = decodeUtf8(p.ProvinceName);
                console.log('[DEBUG] create option:', opt.value, opt.text); // log giá trị option
                select.appendChild(opt);
            });
            isPopulatingProvince = false;
        }

        async function loadDistricts(provinceIdParam) {
            console.log('[DEBUG] loadDistricts called with provinceId:', provinceIdParam);
            if (!provinceIdParam) {
                console.warn('[DEBUG] loadDistricts: provinceId is empty, aborting!');
                return;
            }
            console.log('Selected provinceId:', provinceIdParam); // Thêm log debug
            console.log('[DEBUG] typeof provinceIdParam:', typeof provinceIdParam, provinceIdParam);
            console.log('[DEBUG] provinceIdParam toString:', provinceIdParam.toString());
            console.log('[DEBUG] String.prototype.toString === Object.prototype.toString:', String.prototype.toString === Object.prototype.toString);
            console.log('[DEBUG] before fetchUrl:', provinceIdParam);
            console.log('[DEBUG] provinceIdParam Symbol.toPrimitive:', provinceIdParam[Symbol.toPrimitive]);
            console.log('[DEBUG] String.prototype[Symbol.toPrimitive]:', String.prototype[Symbol.toPrimitive]);
            console.log('[DEBUG] concat provinceIdParam:', '' + provinceIdParam);
            const fetchUrl = '/ZoneTech_Web/api/address?type=district&province_id=' + provinceIdParam;
            console.log('[DEBUG] after fetchUrl:', fetchUrl);
            const res = await fetch(fetchUrl);
            if (!res.ok) {
                const text = await res.text();
                console.error('API error:', res.status, text);
                alert('Không lấy được danh sách quận/huyện!');
                return;
            }
            const data = await res.json();
            const select = document.getElementById('district');
            select.innerHTML = '<option value="">-- Chọn Quận/Huyện --</option>';

            data.data?.forEach(d => {
                const opt = document.createElement('option');
                opt.value = d.DistrictID;
                opt.text = decodeUtf8(d.DistrictName);
                select.appendChild(opt);
            });
        }

        async function loadWards(districtIdParam) {
            console.log('[DEBUG] loadWards called with districtId:', districtIdParam);
            if (!districtIdParam) {
                console.warn('[DEBUG] loadWards: districtId is empty, aborting!');
                return;
            }
            const fetchUrl = '/ZoneTech_Web/api/address?type=ward&district_id=' + districtIdParam;
            console.log('[DEBUG] after fetchUrl (ward):', fetchUrl);
            const res = await fetch(fetchUrl);
            if (!res.ok) {
                const text = await res.text();
                console.error('API error (ward):', res.status, text);
                alert('Không lấy được danh sách phường/xã!');
                return;
            }
            const data = await res.json();
            const select = document.getElementById('ward');
            select.innerHTML = '<option value="">-- Chọn Phường/Xã --</option>';

            data.data?.forEach(w => {
                const opt = document.createElement('option');
                opt.value = w.WardCode;
                opt.text = decodeUtf8(w.WardName);
                select.appendChild(opt);
            });
        }

        // Gọi ban đầu
        loadProvinces();

        // Sự kiện chọn tỉnh
        document.getElementById('province').addEventListener('change', (e) => {
            if (isPopulatingProvince) return; // bỏ qua nếu đang load options
            console.log('[DEBUG] event handler, value:', e.target.value, typeof e.target.value);
            document.getElementById('ward').innerHTML = '';
            document.getElementById('district').innerHTML = '<option value="">-- Chọn Quận/Huyện --</option>';
            const provinceId = e.target.value;
            if (provinceId) { // chỉ gọi khi có giá trị
                loadDistricts(provinceId);
            }
        });

        // Sự kiện chọn quận
        document.getElementById('district').addEventListener('change', (e) => {
            document.getElementById('ward').innerHTML = '<option value="">-- Chọn Phường/Xã --</option>';
            loadWards(e.target.value);
        });
    </script>
</body>
</html>
