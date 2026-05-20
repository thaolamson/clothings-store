@extends('layouts.master_home')

@section('title')
Chi tiết đơn hàng - MClothing
@endsection

@section('home')
<div class="em-wrapper-main">
    <div class="container container-main">
        <div class="em-inner-main">
            <div class="em-wrapper-area02"></div>
            <div class="em-wrapper-area03"></div>
            <div class="em-wrapper-area04"></div>
            <div class="em-main-container em-col2-left-layout">
                <div class="row">
                    <div class="col-sm-18 col-sm-push-6 em-col-main clearfix">
                        @if(isset($order_detail))
                            @if(isset($order) && $order->status == 3)
                                <div class="alert {{ $order->is_pay == 2 ? 'alert-success' : 'alert-danger' }}" style="margin-bottom: 20px; {{ $order->is_pay == 2 ? 'background-color: #dff0d8; border-color: #d6e9c6; color: #3c763d;' : 'background-color: #fce4e4; border-color: #f4c2c2; color: #cc0000;' }} border-radius: 5px;">
                                    <h4 style="margin-top: 0;"><i class="fa {{ $order->is_pay == 2 ? 'fa-check-circle' : 'fa-info-circle' }}"></i> {{ $order->is_pay == 2 ? 'Đơn hàng đã được hoàn tiền' : 'Đơn hàng đã bị hủy' }}</h4>
                                    <p><strong>Lý do từ cửa hàng:</strong> {{ $order->notes ? $order->notes : 'Không có lý do cụ thể.' }}</p>
                                </div>
                            @endif
                        <div>
                            <form id="wishlist-view-form">
                                @csrf
                                <fieldset>
                                    <table class="data-table" style="font-size : 13.5px;">
                                        <thead>
                                            <tr>
                                                <td class="col-sm-6" style="text-align : center;">
                                                    Sản phẩm
                                                </td>
                                                <td class="col-sm-2" style="text-align : center;">
                                                    Mã sản phẩm
                                                </td>
                                                <td class="col-sm-2" style="text-align : center;">
                                                    Màu
                                                </td>
                                                <td class="col-sm-2" style="text-align : center;">
                                                    Size
                                                </td>
                                                <td class="col-sm-1" style="text-align : center;">
                                                    Số lượng
                                                </td>
                                                <td class="col-sm-4" style="text-align : center;">
                                                    Giá gốc
                                                </td>
                                                <td class="col-sm-4" style="text-align : center;">
                                                    Giá khuyến mại
                                                </td>
                                                <td class="col-sm-3" style="text-align : center;">
                                                    Giảm
                                                </td>
                                                <td class="col-sm-4" style="text-align : center;">
                                                    Tổng
                                                </td>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            @foreach($order_detail as $item)
                                            <tr>
                                                <td class="col-sm-6" style="text-align : center;">
                                                    <a href="{{url('/san-pham/'.$item->slug)}}">
                                                        {{$item->name}}
                                                    </a>
                                                </td>
                                                <td class="col-sm-2" style="text-align : center;">
                                                    {{$item->code}}
                                                </td>
                                                <td class="col-sm-2" style="text-align : center;">
                                                    {{$item->colorName}}
                                                </td>
                                                <td class="col-sm-2" style="text-align : center;">
                                                    {{$item->sizeName}}
                                                </td>
                                                <td class="col-sm-1" style="text-align : center;">
                                                    {{$item->quantity}}
                                                </td>
                                                <td class="col-sm-4" style="text-align : center;">
                                                    {{number_format($item->price*1000 ,0 ,'.' ,'.')}} VND
                                                </td>
                                                <td class="col-sm-4" style="text-align : center; color : #03A9F4;">
                                                    {{number_format($item->price_sale*1000 ,0 ,'.' ,'.')}} VND
                                                </td>

                                                <td class="col-sm-3" style="text-align : center; color : #f40303;">
                                                    {{floor(($item->price - $item->price_sale)/($item->price)*100)}}%
                                                    <i class="fa fa-arrow-down"></i>
                                                </td>

                                                <td class="col-sm-4" style="text-align : center; color : #03A9F4; font-weight : bold;">
                                                    {{number_format($item->price_sale*$item->quantity*1000 ,0 ,'.' ,'.')}} VND
                                                </td>
                                            </tr>
                                            @endforeach
                                        </tbody>
                                    </table>

                                </fieldset>
                            </form>
                        </div>

                        @if(isset($order))
                        <div class="row" style="margin-top: 20px;">
                            <div class="col-sm-12 col-sm-push-12">
                                <table class="table">
                                    <tr>
                                        <th style="text-align: left;">Tạm tính:</th>
                                        <td style="text-align: right;">{{number_format(($order->amount + $order->score_awards)*1000 ,0 ,'.' ,'.')}} VND</td>
                                    </tr>
                                    @if($order->score_awards > 0)
                                    <tr>
                                        <th style="text-align: left; color: #f40303;">Chiết khấu điểm:</th>
                                        <td style="text-align: right; color: #f40303;">- {{number_format($order->score_awards*1000 ,0 ,'.' ,'.')}} VND</td>
                                    </tr>
                                    @endif
                                    <tr>
                                        <th style="text-align: left; font-size: 16px;">Tổng thanh toán:</th>
                                        <td style="text-align: right; font-size: 16px; color: #f40303; font-weight: bold;">{{number_format($order->amount*1000 ,0 ,'.' ,'.')}} VND</td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                        @endif
                        <div style="text-align: center;">
                            {!! urldecode($order_detail->appends(request()->query())->links('vendor.pagination.default')) !!}
                        </div>
                        @endif
                        <div class="buttons-set right" style="margin-top : 20px; margin-bottom : 20px;">
                            <p class="back-link"><a href="{{ url('/') }}"><small>&laquo; </small>Quay lại cửa hàng</a>
                            </p>
                        </div>
                    </div><!-- /.em-col-main -->

                    <div class="col-sm-6 col-sm-pull-18 em-col-left em-sidebar">
                        <div id="menuleftText" class="all_categories">
                            <div class="menuleftText-title">
                                <div class="menuleftPerson"><span class="em-text-upercase">Quản lý tài khoản</span>
                                </div>
                            </div>
                        </div><!-- /.menuleftText -->

                        <div class="menuleft">
                            <div id="menu-default" class="mega-menu em-menu-icon">
                                <div class="megamenu-wrapper wrapper-5_4607">
                                    <div class="em_nav" id="toogle_menu_5_4607">
                                        <ul class="vnav em-menu-icon effect-menu em-menu-long">
                                            <li class="menu-item-link menu-item-depth-0 fa fa-child">
                                                <a class="em-menu-link" href="{{ url('/my_account/'.Auth::user()->id) }}" id="link-my-account"> <span> Thông tin tài khoản </span> </a>
                                            </li><!-- /.menu-item-link -->

                                            <li class="menu-item-link menu-item-depth-0 fa fa-shopping-cart">
                                                <a class="em-menu-link" href="{{ url('/transaction/history/'.Auth::user()->id) }}" id="link-transaction-history">
                                                    <span style="color : #ffffff; border-color: #fdbd8d; background-color: #000000;"> Lịch sử đặt hàng </span> </a>
                                            </li><!-- /.menu-item-link -->

                                            <li class="menu-item-link menu-item-depth-0 fa fa-heart">
                                                <a class="em-menu-link" href="{{ url('/wishlist') }}" id="link-wishlist"> <span> Sản phẩm yêu thích </span> </a>
                                            </li><!-- /.menu-item-link -->

                                            <li class="menu-item-link menu-item-depth-0 fa fa-recycle">
                                                <a class="em-menu-link" href="{{ url('/change/password') }}" id="link-change-password"> <span> Đổi mật khẩu </span> </a>
                                            </li><!-- /.menu-item-link -->
                                        </ul><!-- /.vnav -->
                                    </div>
                                </div><!-- /.megamenu-wrapper -->
                            </div>
                        </div><!-- /.menuleft -->
                    </div><!-- /.block-layered-nav -->

                </div><!-- /.em-sidebar -->
            </div>
        </div><!-- /.em-main-container -->
    </div>
</div>
</div><!-- /.em-wrapper-main -->
@endsection