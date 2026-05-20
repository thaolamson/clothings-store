<a href="tel:0339773458" class="phone-float-btn" title="Gọi điện hỗ trợ">
    <div class="phone-pulse"></div>
    <i class="fa fa-phone"></i>
</a>

<style>
    .phone-float-btn {
        position: fixed;
        bottom: 20px;
        right: 20px;
        width: 60px;
        height: 60px;
        background-color: #2fb42e; /* Green for phone */
        color: #fff;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        z-index: 9999;
        transition: all 0.3s ease;
        text-decoration: none;
    }

    .phone-float-btn:hover {
        transform: scale(1.1);
        color: #fff;
        text-decoration: none;
        background-color: #26a025;
    }

    .phone-float-btn i {
        font-size: 28px;
        position: relative;
        z-index: 2;
    }

    /* Pulse Effect */
    .phone-pulse {
        position: absolute;
        width: 100%;
        height: 100%;
        background-color: #2fb42e;
        border-radius: 50%;
        opacity: 0.6;
        z-index: 1;
        animation: phone-pulse-anim 2s infinite;
    }

    @keyframes phone-pulse-anim {
        0% {
            transform: scale(1);
            opacity: 0.6;
        }
        100% {
            transform: scale(1.8);
            opacity: 0;
        }
    }

    /* Responsive adjustment for mobile */
    @media (max-width: 768px) {
        .phone-float-btn {
            width: 50px;
            height: 50px;
            bottom: 15px;
            right: 15px;
        }
        .phone-float-btn i {
            font-size: 22px;
        }
    }
</style>
