<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hóa đơn - {{ $transaction->order_id }}</title>
    <style>
        body { font-family: 'DejaVu Sans', sans-serif; font-size: 14px; color: #333; margin: 0; padding: 20px; }
        .invoice-box { max-width: 800px; margin: auto; border: 1px solid #eee; padding: 30px; box-shadow: 0 0 10px rgba(0, 0, 0, 0.15); }
        .header { display: flex; justify-content: space-between; border-bottom: 2px solid #333; padding-bottom: 20px; margin-bottom: 20px; }
        .header img { height: 50px; }
        .header .info { text-align: right; }
        .title { text-align: center; font-size: 24px; font-weight: bold; text-transform: uppercase; margin-bottom: 30px; }
        .section { margin-bottom: 20px; display: flex; justify-content: space-between; }
        .section .col { width: 48%; }
        .section h3 { border-bottom: 1px solid #ddd; padding-bottom: 5px; margin-top: 0; }
        table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f5f5f5; }
        .text-right { text-align: right; }
        .totals { margin-left: auto; width: 300px; }
        .totals table tr td:first-child { font-weight: bold; }
        .footer { text-align: center; margin-top: 50px; font-style: italic; font-size: 12px; }
        @media print {
            .no-print { display: none; }
            body { padding: 0; }
            .invoice-box { box-shadow: none; border: none; max-width: 100%; }
        }
    </style>
</head>
<body>
    <div class="no-print" style="text-align: center; margin-bottom: 20px;">
        <button onclick="window.print()" style="padding: 10px 20px; background: #28a745; color: white; border: none; cursor: pointer; border-radius: 5px;">In hóa đơn</button>
        <button onclick="window.close()" style="padding: 10px 20px; background: #6c757d; color: white; border: none; cursor: pointer; border-radius: 5px; margin-left: 10px;">Đóng</button>
    </div>

    <div class="invoice-box">
        <div class="header">
            <div>
                <h2 style="margin:0; color: #d9534f;">MClothing</h2>
                <p style="margin:5px 0;">Thời trang phong cách và trẻ trung</p>
            </div>
            <div class="info">
                <p style="margin:0;"><strong>Mã đơn hàng: #{{ $transaction->order_id }}</strong></p>
                <p style="margin:5px 0;">Ngày đặt: {{ date('d/m/Y H:i', strtotime($transaction->created_at)) }}</p>
            </div>
        </div>

        <div class="title">Hóa đơn bán hàng</div>

        <div class="section">
            <div class="col">
                <h3>Người gửi</h3>
                <p><strong>MClothing Store</strong></p>
                <p>Địa chỉ: 18 P. Viên, Đông Ngạc, Bắc Từ Liêm, Hà Nội</p>
                <p>Điện thoại: 0123.456.789</p>
                <p>Email: MClothingFashionStore@gmail.com.</p>
            </div>
            <div class="col">
                <h3>Người nhận</h3>
                <p><strong>{{ $transaction->name }}</strong></p>
                <p>Địa chỉ: {{ $transaction->address }}</p>
                <p>Điện thoại: {{ $transaction->phone_number }}</p>
                <p>Hình thức: {{ $transaction->payment_method == 'vnpay' ? 'Thanh toán trực tuyến (VNPAY)' : 'Thanh toán khi nhận hàng (COD)' }}</p>
            </div>
        </div>

        <table>
            <thead>
                <tr>
                    <th>Sản phẩm</th>
                    <th>Size/Màu</th>
                    <th class="text-right">Đơn giá</th>
                    <th class="text-right">Số lượng</th>
                    <th class="text-right">Thành tiền</th>
                </tr>
            </thead>
            <tbody>
                @foreach($order as $item)
                <tr>
                    <td>{{ $item->name }}</td>
                    <td>{{ $item->sizeName }} / {{ $item->colorName }}</td>
                    <td class="text-right">{{ number_format($item->price_sale * 1000, 0, ',', '.') }} đ</td>
                    <td class="text-right">{{ $item->quantity }}</td>
                    <td class="text-right">{{ number_format($item->price_sale * $item->quantity * 1000, 0, ',', '.') }} đ</td>
                </tr>
                @endforeach
            </tbody>
        </table>

        <div class="totals">
            <table>
                <tr>
                    <td>Tạm tính:</td>
                    <td class="text-right">{{ number_format(($transaction->amount + $transaction->score_awards) * 1000, 0, ',', '.') }} đ</td>
                </tr>
                @if($transaction->promotion > 0)
                <tr>
                    <td>Giảm giá ({{ $transaction->promotion }}%):</td>
                    <td class="text-right">-{{ number_format((($transaction->amount + $transaction->score_awards) * $transaction->promotion / 100) * 1000, 0, ',', '.') }} đ</td>
                </tr>
                @endif
                @if($transaction->score_awards > 0)
                <tr>
                    <td>Thanh toán bằng điểm:</td>
                    <td class="text-right">-{{ number_format($transaction->score_awards * 1000, 0, ',', '.') }} đ</td>
                </tr>
                @endif
                <tr style="font-size: 18px; color: #d9534f;">
                    <td>Tổng thanh toán:</td>
                    <td class="text-right"><strong>{{ number_format($transaction->amount * 1000, 0, ',', '.') }} đ</strong></td>
                </tr>
            </table>
        </div>

        <div class="footer">
            <p>Cảm ơn quý khách đã mua sắm tại MClothing!</p>
            <p>Mọi thắc mắc xin vui lòng liên hệ hotline: 0123.456.789</p>
        </div>
    </div>

    <script>
        window.onload = function() {
            // Tự động mở hộp thoại in sau khi tải trang 1 giây để đảm bảo mọi thứ đã hiển thị
            setTimeout(function() {
                window.print();
            }, 1000);
        };
    </script>
</body>
</html>
