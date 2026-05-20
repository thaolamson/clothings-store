@extends('layouts.master_home')

@section('title')
    Sản phẩm yêu thích - MClothing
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
                        <!-- Main Content -->
                        <div class="col-sm-18 col-sm-push-6 em-col-main clearfix">
                            <div class="my-account">
                                <div class="page-title">
                                    <h1>Sản phẩm yêu thích</h1>
                                </div>

                                <div class="my-wishlist">
                                    @if($wishlists->count() > 0)
                                        <div class="table-responsive">
                                            <table class="table table-bordered">
                                                <thead>
                                                    <tr>
                                                        <th>Sản phẩm</th>
                                                        <th>Giá</th>
                                                        <th>Hành động</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    @foreach($wishlists as $item)
                                                        <tr id="wishlist-item-{{$item->id}}">
                                                            <td class="product-info">
                                                                <a href="{{url('/san-pham/' . $item->product->slug)}}">
                                                                    <img src="{{asset('images/' . $item->product->image)}}"
                                                                        width="80" alt="">
                                                                    <span>{{$item->product->name}}</span>
                                                                </a>
                                                            </td>
                                                            <td>
                                                                <span class="price" style="color: #FF6600; font-weight: bold;">
                                                                    {{number_format($item->product->price_sale * 1000, 0, '.', '.')}}
                                                                    VND
                                                                </span>
                                                            </td>
                                                            <td>
                                                                <button class="btn btn-danger btn-sm btn-remove-wishlist"
                                                                    data-id="{{$item->id}}">
                                                                    <i class="fa fa-trash"></i> Xóa
                                                                </button>
                                                            </td>
                                                        </tr>
                                                    @endforeach
                                                </tbody>
                                            </table>
                                        </div>
                                        <div style="text-align: center;">
                                            {!! urldecode($wishlists->appends(request()->query())->links('vendor.pagination.default')) !!}
                                        </div>
                                    @else
                                        <p>Bạn chưa có sản phẩm nào trong danh sách yêu thích.</p>
                                    @endif
                                </div>
                            </div>
                            <div class="buttons-set right" style="margin-top : 20px; margin-bottom : 20px;">
                                <p class="back-link"><a href="{{ url('/') }}"><small>&laquo; </small>Quay lại cửa hàng</a>
                                </p>
                            </div>
                        </div><!-- /.em-col-main -->

                        <!-- Sidebar -->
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
                                                    <a class="em-menu-link"
                                                        href="{{ url('/my_account/' . Auth::user()->id) }}"
                                                        id="link-my-account"> <span> Thông tin tài khoản </span> </a>
                                                </li><!-- /.menu-item-link -->

                                                <li class="menu-item-link menu-item-depth-0 fa fa-shopping-cart">
                                                    <a class="em-menu-link"
                                                        href="{{ url('/transaction/history/' . Auth::user()->id) }}"
                                                        id="link-transaction-history">
                                                        <span>
                                                            Lịch sử đặt hàng </span> </a>
                                                </li><!-- /.menu-item-link -->

                                                <li class="menu-item-link menu-item-depth-0 fa fa-heart">
                                                    <a class="em-menu-link" href="{{ url('/wishlist') }}"
                                                        id="link-wishlist"> 
                                                        <span style="color : #ffffff; btransaction-color: #fdbd8d; background-color: #000000;"> 
                                                            Sản phẩm yêu thích 
                                                        </span> </a>
                                                </li><!-- /.menu-item-link -->

                                                <li class="menu-item-link menu-item-depth-0 fa fa-recycle">
                                                    <a class="em-menu-link" href="{{ url('/change/password') }}"
                                                        id="link-change-password"> <span> Đổi mật khẩu </span> </a>
                                                </li><!-- /.menu-item-link -->
                                            </ul><!-- /.vnav -->
                                        </div>
                                    </div><!-- /.megamenu-wrapper -->
                                </div>
                            </div><!-- /.menuleft -->
                        </div><!-- /.em-sidebar -->
                    </div>
                </div><!-- /.em-main-container -->
            </div>
        </div>
    </div><!-- /.em-wrapper-main -->

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="{{ asset('home/js/sweetalert.min.js') }}"></script>
    <script>
        $(document).ready(function () {
            $('.btn-remove-wishlist').click(function () {
                var id = $(this).data('id');
                var row = $('#wishlist-item-' + id);

                swal({
                    title: "Xác nhận?",
                    text: "Bạn muốn xóa sản phẩm này khỏi danh sách yêu thích?",
                    icon: "warning",
                    buttons: true,
                    dangerMode: true,
                }).then((willDelete) => {
                    if (willDelete) {
                        $.ajax({
                            url: '/remove-wishlist/' + id,
                            type: 'DELETE',
                            data: {
                                _token: '{{ csrf_token() }}'
                            },
                            success: function (response) {
                                if (response.is === 'success') {
                                    row.fadeOut(500, function () {
                                        row.remove();
                                        if ($('tbody tr').length === 0) {
                                            $('.my-wishlist').html('<p>Bạn chưa có sản phẩm nào trong danh sách yêu thích.</p>');
                                        }
                                    });
                                    swal("Đã xóa!", "Sản phẩm đã được xóa khỏi danh sách.", "success");
                                }
                            }
                        });
                    }
                });
            });
        });
    </script>
@endsection