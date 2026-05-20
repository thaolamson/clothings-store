@extends('layouts.master_admin')

@section('controll')
  Chi tiết giao dịch
@endsection

@section('content')

  <!-- Chi tiết giao dịch phía khách hàng -->

  <section class="content">
    @if(isset($transaction) && isset($order))
      <div class="row">
        <div class="col-xs-12">
          <div class="box">
            <div class="box-header">
              <h3 class="box-title">Thông tin đơn hàng</h3>
              <div class="box-tools pull-right">
                <a href="/admin/transaction/print/{{$transaction->order_id}}" target="_blank"
                  class="btn btn-default btn-sm">
                  <i class="fa fa-print"></i> In hóa đơn
                </a>
              </div>
            </div>
            <!-- /.box-header -->
            <div class="box-body">
              <!-- title row -->
              <div class="row">
                <div class="col-xs-12">
                  <h2 class="page-header">
                    <i class="fa fa-globe"></i> MClothing
                    <small class="pull-right">
                      Ngày đặt hàng:
                      @if(isset($transaction))
                        {{$transaction->created_at}}<br>
                      @endif
                    </small>
                  </h2>
                </div>
                <!-- /.col -->
              </div>
              <!-- info row -->
              <div class="row invoice-info">
                <div class="col-sm-4 invoice-col">
                  Từ
                  <address>
                    <strong>MClothing</strong><br>
                    18 P. Viên, Đông Ngạc, Bắc Từ Liêm, Hà Nội<br>
                    Điện thoại: 0123456789<br>
                    Email: MClothingFashionStore@gmail.com.
                  </address>
                </div>
                <!-- /.col -->
                <div class="col-sm-4 invoice-col">
                  Đến
                  <address>
                    @if(isset($transaction))
                      <strong>{{$transaction->name}}</strong><br>
                      {{$transaction->address}}<br>
                      Điện thoại: {{$transaction->phone_number}}<br>
                    @endif
                  </address>
                </div>
                <!-- /.col -->
                <div class="col-sm-4 invoice-col">
                  <br>
                  <b>Mã đơn hàng:</b> @if(isset($transaction)) {{$transaction->order_id}} @endif<br>
                </div>
                <!-- /.col -->
              </div>
              <!-- /.row -->

              @if($transaction->status == 3 && $transaction->notes != null)
                <div class="row">
                  <div class="col-xs-12">
                    <div class="alert {{ $transaction->is_pay == 2 ? 'alert-success' : 'alert-danger' }}"
                      style="{{ $transaction->is_pay == 2 ? 'background-color: #dff0d8 !important; border-color: #d6e9c6 !important; color: #3c763d !important;' : 'background-color: #f2dede !important; border-color: #ebccd1 !important; color: #a94442 !important;' }}">
                      <h4><i class="icon fa {{ $transaction->is_pay == 2 ? 'fa-check' : 'fa-ban' }}"></i> {{ $transaction->is_pay == 2 ? 'Đơn hàng đã hoàn tiền!' : 'Đơn hàng đã bị hủy!' }}</h4>
                      <b>Lý do hủy:</b> {{ $transaction->notes }}
                    </div>
                  </div>
                </div>
              @endif

              <!-- Table row -->
              <div class="row">
                <div class="col-xs-12 table-responsive">
                  <table class="table table-striped">
                    <thead>
                      <tr>
                        <th>Sản phẩm</th>
                        <th>Mã sản phẩm</th>
                        <th>Màu</th>
                        <th>Size</th>
                        <th>Số lượng</th>
                        <th>Giá gốc (VNĐ)</th>
                        <th>Giá bán (VNĐ)</th>
                        <th>Giảm (%)</th>
                        <th>Tạm tính (VNĐ)</th>
                      </tr>
                    </thead>
                    <tbody>
                      @if(isset($order))
                        @foreach($order as $item)
                          <tr>
                            <td>{{$item->name}}</td>
                            <td>{{$item->code}}</td>
                            <td>{{$item->colorName}}</td>
                            <td>{{$item->sizeName}}</td>
                            <td>{{$item->quantity}}</td>
                            <td>{{number_format($item->price * 1000, 0, '.', '.')}}</td>
                            <td>{{number_format($item->price_sale * 1000, 0, '.', '.')}}</td>
                            <td>{{floor(($item->price - $item->price_sale) / ($item->price) * 100)}}%</td>
                            <td>{{number_format($item->price_sale * $item->quantity * 1000, 0, '.', '.')}}</td>
                          </tr>
                        @endforeach
                      @endif
                    </tbody>
                  </table>
                </div>
                <!-- /.col -->
              </div>
              <!-- /.row -->

              @if(isset($transaction) && $transaction->image != null)
                <div class="row" style="margin-bottom:20px;">
                  <div class="col-xs-4" style="box-sizing : btransaction-box">
                    <p class="lead">Đơn thuốc đính kèm :</p>
                    <div class="col-xs-12">
                      <a target="_blank" href="{{ url('images/prescriptions/' . $transaction->image) }}"
                        title="Xem đơn thuốc">
                        <img style="width: 100%;" src="{{url('images/prescriptions/' . $transaction->image)}}" alt="">
                      </a>
                    </div>
                  </div>
                  <!-- accepted payments column -->
                  <div class="col-xs-4" style="box-sizing : btransaction-box">
                    @if($transaction->payment_method == 'vnpay')
                      <p class="text-muted well well-sm no-shadow" style="margin-top: 10px;">
                        Thanh toán qua VNPAY
                        @if($transaction->status == 3 && $transaction->is_pay == 1)
                          <span class="label label-warning" style="margin-left: 10px;">Chờ hoàn tiền</span>
                          <button class="btn btn-xs btn-primary btn-refund" data-id="{{$transaction->id}}" style="margin-left: 10px;">Xác nhận đã hoàn tiền</button>
                        @elseif($transaction->is_pay == 2)
                          <span class="label label-info" style="margin-left: 10px;">Đã hoàn tiền</span>
                        @elseif($transaction->is_pay == 1)
                          <span class="label label-success" style="margin-left: 10px;">Đã thanh toán</span>
                        @else
                          <span class="label label-danger" style="margin-left: 10px;">Chưa thanh toán</span>
                        @endif
                      </p>
                    @else
                      <p class="text-muted well well-sm no-shadow" style="margin-top: 10px;">
                        Thanh toán COD
                        @if($transaction->status == 3 && $transaction->is_pay == 1)
                          <span class="label label-warning" style="margin-left: 10px;">Chờ hoàn tiền</span>
                          <button class="btn btn-xs btn-primary btn-refund" data-id="{{$transaction->id}}" style="margin-left: 10px;">Xác nhận đã hoàn tiền</button>
                        @elseif($transaction->is_pay == 2)
                          <span class="label label-info" style="margin-left: 10px;">Đã hoàn tiền</span>
                        @elseif($transaction->is_pay == 1)
                          <span class="label label-success" style="margin-left: 10px;">Đã thanh toán</span>
                        @else
                          <span class="label label-danger" style="margin-left: 10px;">Chưa thanh toán</span>
                        @endif
                      </p>
                    @endif

                    <p class="lead">Hỗ trợ thanh toán qua</p>
                    <img src="../../dist/img/credit/visa.png" alt="Visa">
                    <img src="../../dist/img/credit/mastercard.png" alt="Mastercard">
                    <img src="../../dist/img/credit/american-express.png" alt="American Express">
                    <img src="../../dist/img/credit/paypal2.png" alt="Paypal">
                  </div>
                  <!-- /.col -->
                  <div class="col-xs-4">

                    <div class="table-responsive">
                      <table class="table">
                        @if($transaction->promotion > 0)
                          <tr>
                            <th style="width:50%">Khuyến mại đơn hàng:</th>
                            <td>{{$transaction->promotion}} %</td>
                          </tr>
                        @endif
                        <tr>
                          <th>Thành tiền (Đã bao gồm VAT):</th>
                          <td>
                            {{number_format(($transaction->amount + $transaction->score_awards) * 1000, 0, '.', '.')}} <span
                              style="font-weight : 600;">VND</span>
                          </td>
                        </tr>
                        @if($transaction->score_awards > 0)
                          <tr>
                            <th style="width:50%">Thanh toán bằng điểm:</th>
                            <td>{{number_format($transaction->score_awards * 1000, 0, '.', '.')}} <span
                                style="font-weight : 600;">VND</td>
                          </tr>
                        @endif
                        <tr>
                          <th>Số tiền phải thu:</th>
                          <td>
                            {{number_format(($transaction->amount) * 1000, 0, '.', '.')}} <span
                              style="font-weight : 600;">VND</span>
                          </td>
                        </tr>
                      </table>
                    </div>
                  </div>
                  <!-- /.col -->
                </div>
                <!-- /.row -->
              @else
                <div class="row">
                  <!-- accepted payments column -->
                  <div class="col-xs-6">
                    @if($transaction->payment_method == 'vnpay')
                      <p class="text-muted well well-sm no-shadow" style="margin-top: 10px;">
                        Thanh toán qua VNPAY
                        @if($transaction->status == 3 && $transaction->is_pay == 1)
                          <span class="label label-warning" style="margin-left: 10px;">Chờ hoàn tiền</span>
                          <button class="btn btn-xs btn-primary btn-refund" data-id="{{$transaction->id}}" style="margin-left: 10px;">Xác nhận đã hoàn tiền</button>
                        @elseif($transaction->is_pay == 2)
                          <span class="label label-info" style="margin-left: 10px;">Đã hoàn tiền</span>
                        @elseif($transaction->is_pay == 1)
                          <span class="label label-success" style="margin-left: 10px;">Đã thanh toán</span>
                        @else
                          <span class="label label-danger" style="margin-left: 10px;">Chưa thanh toán</span>
                        @endif
                      </p>
                    @else
                      <p class="text-muted well well-sm no-shadow" style="margin-top: 10px;">
                        Thanh toán COD
                        @if($transaction->status == 3 && $transaction->is_pay == 1)
                          <span class="label label-warning" style="margin-left: 10px;">Chờ hoàn tiền</span>
                          <button class="btn btn-xs btn-primary btn-refund" data-id="{{$transaction->id}}" style="margin-left: 10px;">Xác nhận đã hoàn tiền</button>
                        @elseif($transaction->is_pay == 2)
                          <span class="label label-info" style="margin-left: 10px;">Đã hoàn tiền</span>
                        @elseif($transaction->is_pay == 1)
                          <span class="label label-success" style="margin-left: 10px;">Đã thanh toán</span>
                        @else
                          <span class="label label-danger" style="margin-left: 10px;">Chưa thanh toán</span>
                        @endif
                      </p>
                    @endif

                    <p class="lead">Hỗ trợ thanh toán qua</p>
                    <img src="../../dist/img/credit/visa.png" alt="Visa">
                    <img src="../../dist/img/credit/mastercard.png" alt="Mastercard">
                    <img src="../../dist/img/credit/american-express.png" alt="American Express">
                    <img src="../../dist/img/credit/paypal2.png" alt="Paypal">
                  </div>
                  <!-- /.col -->
                  <div class="col-xs-6">

                    <div class="table-responsive">
                      <table class="table">
                        @if($transaction->promotion > 0)
                          <tr>
                            <th style="width:50%">Khuyến mại đơn hàng:</th>
                            <td>{{$transaction->promotion}} %</td>
                          </tr>
                        @endif
                        <tr>
                          <th>Thành tiền (Đã bao gồm VAT):</th>
                          <td>
                            {{number_format(($transaction->amount + $transaction->score_awards) * 1000, 0, '.', '.')}} <span
                              style="font-weight : 600;">VND</span>
                          </td>
                        </tr>
                        @if($transaction->score_awards > 0)
                          <tr>
                            <th style="width:50%">Thanh toán bằng điểm:</th>
                            <td>{{number_format($transaction->score_awards * 1000, 0, '.', '.')}} <span
                                style="font-weight : 600;">VND</td>
                          </tr>
                        @endif
                        <tr>
                          <th>Số tiền phải thu:</th>
                          <td>
                            {{number_format(($transaction->amount) * 1000, 0, '.', '.')}} <span
                              style="font-weight : 600;">VND</span>
                          </td>
                        </tr>
                      </table>
                    </div>
                  </div>
                  <!-- /.col -->
                </div>
                <!-- /.row -->
              @endif
            </div>
            <!-- /.box-body -->
          </div>
          <!-- /.box -->
        </div>
        <!-- /.col -->
      </div>
    @endif
    <!-- /.row -->
    <script>
      $(document).ready(function () {
        $('#list-users').DataTable({
          "lengthMenu": [
            [25, 50, 100, 500, -1],
            [25, 50, 100, 500, "All"]
          ],
          "transaction": [
            [1, "asc"]
          ],
        });

        // Xử lý xác nhận hoàn tiền
        $('.btn-refund').click(function(e) {
          e.preventDefault();
          var id = $(this).data('id');
          swal({
            title: "Xác nhận?",
            text: "Bạn chắc chắn đã hoàn trả tiền thủ công cho khách hàng?",
            icon: "warning",
            buttons: true,
            dangerMode: true,
          })
          .then((willDelete) => {
            if (willDelete) {
              $.ajax({
                url: '/admin/transaction/refund/' + id,
                type: 'PUT',
                data: {
                  _token: '{{ csrf_token() }}'
                },
                success: function(response) {
                  if (response.is === 'success') {
                    swal(response.complete, {
                      icon: "success",
                    }).then(() => {
                      location.reload();
                    });
                  } else {
                    swal(response.uncomplete, {
                      icon: "error",
                    });
                  }
                }
              });
            }
          });
        });
      });
    </script>
    <script type="text/javascript" src="{{asset('home/js/sweetalert.min.js')}}"></script>
  </section>

@endsection