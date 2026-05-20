<div class="zalo-chat-wrapper">
    <!-- Floating Button -->
    <div id="zalo-chat-button" class="zalo-float-btn">
        <img src="https://upload.wikimedia.org/wikipedia/commons/9/91/Icon_of_Zalo.svg" alt="Zalo Chat">
    </div>

    <!-- Contact Popup -->
    <div id="zalo-chat-popup" class="zalo-popup" style="display: none;">
        <div class="zalo-popup-header">
            <span class="zalo-close-btn">&times;</span>
            <div class="zalo-user-info">
                <img src="{{ asset('images/icons/logo-store.png') }}" alt="Avatar" class="zalo-avatar">
                <div class="zalo-user-text">
                    <p class="zalo-user-name">MClothing hỗ trợ khách hàng</p>
                    <p class="zalo-user-intro">Nhân viên tiếp nhận thông tin hỗ trợ khách hàng 24/7</p>
                </div>
            </div>
        </div>
        <div class="zalo-popup-body">
            <!--
            <div class="zalo-qr-section">
                <img src="{{ asset('images/zalo-qr.png') }}" alt="Zalo QR Code" class="zalo-qr-img">
                <p>Mở Zalo, bấm quét mã QR để kết bạn </p>
            </div>
        -->
            <a href="https://zalo.me/0339773458" target="_blank" class="zalo-msg-btn">
                <i class="fa fa-comment"></i> Liên hệ
            </a>
        </div>
    </div>
</div>

<style>
    .zalo-float-btn {
        position: fixed;
        bottom: 90px;
        right: 20px;
        width: 60px;
        height: 60px;
        background-color: #0084ff;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        z-index: 9999;
        transition: transform 0.3s ease;
    }

    .zalo-float-btn:hover {
        transform: scale(1.1);
    }

    .zalo-float-btn img {
        width: 35px;
        height: 35px;
    }

    .zalo-popup {
        position: fixed;
        bottom: 160px;
        right: 20px;
        width: 320px;
        background: #fff;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        z-index: 9998;
        overflow: hidden;
        font-family: 'Roboto', sans-serif;
    }

    .zalo-popup-header {
        background: linear-gradient(135deg, #0084ff 0%, #00c6ff 100%);
        padding: 20px;
        color: #fff;
        position: relative;
    }

    .zalo-close-btn {
        position: absolute;
        top: 10px;
        right: 15px;
        font-size: 24px;
        cursor: pointer;
        opacity: 0.8;
    }

    .zalo-close-btn:hover {
        opacity: 1;
    }

    .zalo-avatar {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        border: 2px solid #fff;
        float: left;
        margin-right: 12px;
    }

    .zalo-user-name {
        margin: 0;
        font-weight: bold;
        font-size: 16px;
    }

    .zalo-user-intro {
        margin: 4px 0 0;
        font-size: 12px;
        opacity: 0.9;
    }

    .zalo-popup-body {
        padding: 20px;
        text-align: center;
    }

    .zalo-qr-img {
        width: 180px;
        height: 180px;
        margin-bottom: 15px;
        border: 1px solid #eee;
        padding: 5px;
    }

    .zalo-qr-section p {
        font-size: 13px;
        color: #666;
        margin-bottom: 20px;
    }

    .zalo-msg-btn {
        display: block;
        background: #0084ff;
        color: #fff;
        text-decoration: none;
        padding: 12px;
        border-radius: 8px;
        font-weight: bold;
        transition: background 0.3s;
    }

    .zalo-msg-btn:hover {
        background: #0066cc;
        color: #fff;
        text-decoration: none;
    }
</style>

<script>
    document.addEventListener('DOMContentLoaded', function () {
        const btn = document.getElementById('zalo-chat-button');
        const popup = document.getElementById('zalo-chat-popup');
        const closeBtn = document.querySelector('.zalo-close-btn');

        btn.addEventListener('click', function () {
            if (popup.style.display === 'none') {
                popup.style.display = 'block';
            } else {
                popup.style.display = 'none';
            }
        });

        closeBtn.addEventListener('click', function () {
            popup.style.display = 'none';
        });
    });
</script>