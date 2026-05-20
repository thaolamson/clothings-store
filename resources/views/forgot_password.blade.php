@extends('layouts.master_home')


@section('title')
Quên mật khẩu - MClothing
@endsection

@section('home')
<div class="row">
    <div class="em-col-main col-sm-24" style="margin-top : 50px; margin-bottom : 50px;">
        <div class="account-login">
            <form method="post" id="forgot-password-form">
                @csrf
                <div class="col2-set">
                    <div class="col-1 new-users">
                        <div class="content">
                            <h1>Quên mật khẩu?</h1>
                            <br>
                            <p>Vui lòng nhập số điện thoại hoặc email đã đăng ký. Chúng tôi sẽ gửi hướng dẫn khôi phục mật khẩu cho bạn.</p>
                        </div>
                    </div>
                    <div class="col-2 registered-users">
                        <div class="content">
                            <ul class="form-list">
                                <li>
                                    <div class="alert alert-warning forgot-fail-msg" style="display:none">
                                        <ul></ul>
                                    </div>
                                    <div class="alert alert-success forgot-success-msg" style="display:none">
                                        <ul></ul>
                                    </div>
                                </li>
                            </ul>
                            
                            <ul class="form-list">
                                <li>
                                    <label for="phone" class="required"><em>*</em>Số điện thoại</label>
                                    <div class="input-box">
                                        <input type="text" name="identity" id="identity" class="input-text" />
                                    </div>
                                </li>
                            </ul>
                        </div>
                        <div class="buttons-set">
                            <button type="button" id="btn_forgot" class="button btn-forgot"><span><span>Gửi yêu cầu</span></span>
                            </button>
                            <span>Hoặc quay lại </span><a href="{{ url('/login') }}" style="color: #03A9F4;">Đăng nhập</a>
                        </div>
                    </div>
                </div>
            </form>
        </div><!-- /.account-login -->
    </div>
</div>

<script type="text/javascript">
    $('.btn-forgot').click(function(){
        // logic xử lý gửi yêu cầu quên mật khẩu có thể được thêm ở đây
        alert('Chức năng này đang được phát triển. Vui lòng liên hệ quản trị viên.');
    });
</script>
@endsection
