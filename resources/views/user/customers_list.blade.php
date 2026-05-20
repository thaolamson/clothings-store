@extends('layouts.master_admin')

@section('controll')
	Customers List
@endsection

@section('content')
	<!-- Main content -->
	<section class="content">
		<div class="row">
			<div class="col-xs-12">
				<div class="box">
					<div class="box-header">
						<h3 class="box-title">Danh sách khách hàng </h3>
					</div>
					<!-- /.box-header -->
					<div class="box-body">
						@csrf
						<table id="list-customers" class="table table-bordered table-striped" style="margin-top : 10px;">
							<thead>
								<tr>
									<th class="col-sm-1" style="text-align: center;">Tên tài khoản</th>
									<th class="col-sm-1" style="text-align: center;">Số điện thoại</th>
									<th class="col-sm-1" style="text-align: center;">Tổng tiền giao dịch</th>
									<th class="col-sm-1" style="text-align: center;">Điểm tích lũy</th>
									<th class="col-sm-1" style="text-align: center;">Tham gia</th>
									<th class="col-sm-1" style="text-align: center;"> Hành động</th>
								</tr>
							</thead>
							<tbody>
								@php Carbon\Carbon::setLocale('vi'); @endphp
								@foreach ($customers as $value)
									<tr>
										<td class="col-sm-1">{{$value->name}}</td>
										<td class="col-sm-1" style="text-align: right;">{{$value->phone_number}}</td>
										<td class="col-sm-1" style="text-align: right;">
											{{number_format(($value->money_payment_transactions * 1000), 0, '.', '.')}} VND
										</td>
										<td class="col-sm-1" style="text-align: right;">{{$value->score_awards}}</td>
										<td class="col-sm-1" style="text-align: right;">
											{{Carbon\Carbon::parse($value->created_at)->diffForHumans()}}
										</td>
										<td class="col-sm-1" style="text-align: center;">
											@if($value->status == 0)
												<button data-id="{{$value->id}}" type="button" title="Kích hoạt sử dụng"
													class="btn btn-warning btn-edit">
													<i class="fa fa-unlock"></i>
												</button>
											@else
												<button data-id="{{$value->id}}" type="button" title="Tạm dừng hoạt động"
													class="btn btn-success btn-edit">
													<i class="fa fa-stop-circle"></i>
												</button>
											@endif
											<button data-id="{{$value->id}}" type="button" title="Xem chi tiết"
												class="btn btn-info btn-show">
												<i class="fa fa-eye"></i>
											</button>
											<button data-id="{{$value->id}}" type="button" title="Xóa"
												class="btn btn-danger btn-delete">
												<i class="fa fa-user-times"></i>
											</button>
										</td>
									</tr>
								@endforeach
							</tbody>
						</table>

						{{-- {{$customers->links()}} --}}
					</div>
					<!-- /.box-body -->
				</div>
				<!-- /.box -->
			</div>
			<!-- /.col -->
		</div>
		<!-- /.row -->

		<!-- Modal Xem chi tiết khách hàng -->
		<div class="modal fade" id="modal-customer-detail" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
			<div class="modal-dialog" role="document">
				<div class="modal-content">
					<div class="modal-header">
						<button type="button" class="close" data-dismiss="modal" aria-label="Close"><span
								aria-hidden="true">&times;</span></button>
						<h4 class="modal-title" id="myModalLabel">Chi tiết khách hàng</h4>
					</div>
					<div class="modal-body">
						<table class="table table-bordered">
							<tr>
								<th style="width: 150px;">Tên khách hàng:</th>
								<td id="view-name"></td>
							</tr>
							<tr>
								<th>Số điện thoại:</th>
								<td id="view-phone"></td>
							</tr>
							<tr>
								<th>Email:</th>
								<td id="view-email"></td>
							</tr>
							<tr>
								<th>Địa chỉ:</th>
								<td id="view-address"></td>
							</tr>
							<tr>
								<th>Ngày sinh:</th>
								<td id="view-birthday"></td>
							</tr>
							<tr>
								<th>Giới tính:</th>
								<td id="view-gender"></td>
							</tr>
							<tr>
								<th>Tiền giao dịch:</th>
								<td id="view-money"></td>
							</tr>
							<tr>
								<th>Điểm tích lũy:</th>
								<td id="view-score"></td>
							</tr>
							<tr>
								<th>Ngày tham gia:</th>
								<td id="view-created"></td>
							</tr>
						</table>
					</div>
					<div class="modal-footer">
						<button type="button" class="btn btn-default" data-dismiss="modal">Đóng</button>
					</div>
				</div>
			</div>
		</div>

		<script>
			// Use event delegation for maximum robustness
			$(document).on('click', '.btn-show', function () {
				var id = $(this).attr('data-id');
				console.log('Viewing customer detail for ID:', id);

				// Clear previous data
				$('#modal-customer-detail td[id^="view-"]').text('Đang tải...');

				$.ajax({
					type: 'get',
					url: '/admin/user/customer/' + id,
					success: function (response) {
						console.log('Customer data received:', response);
						if (response) {
							$('#view-name').text(response.name || 'N/A');
							$('#view-phone').text(response.phone_number || 'N/A');
							$('#view-email').text(response.email || 'N/A');
							$('#view-address').text(response.address || 'N/A');
							$('#view-birthday').text(response.birthday || 'N/A');
							$('#view-gender').text(response.gender || 'N/A');

							var money = response.money_payment_transactions ? (response.money_payment_transactions * 1000) : 0;
							$('#view-money').text(new Intl.NumberFormat('vi-VN').format(money) + ' VND');

							$('#view-score').text(response.score_awards || 0);
							$('#view-created').text(response.created_at ? new Date(response.created_at).toLocaleDateString('vi-VN') : 'N/A');

							$('#modal-customer-detail').modal('show');
						}
					},
					error: function (xhr, status, error) {
						console.error('AJAX Error:', error);
						alert('Không thể lấy thông tin khách hàng. Vui lòng thử lại.');
					}
				});
			});

			$(document).ready(function () {
				// Initialize DataTable with try-catch
				try {
					$('#list-customers').DataTable({
						"lengthMenu": [[25, 50, 100, 500, 1000, 5000, -1], [25, 50, 100, 500, 1000, 5000, "All"]],
						"order": [[4, "desc"]], // Fixed index from 6 to 4 (Join date column)
					});
					console.log('DataTable initialized successfully.');
				} catch (e) {
					console.warn('DataTable initialization failed:', e);
				}

				// block or unblock (use event delegation)
				$(document).on('click', '.btn-edit', function () {
					var id = $(this).attr('data-id');
					$.ajax({
						type: 'put',
						url: '/admin/user/customer/' + id,
						data: {
							_token: $('[name="_token"]').val(),
							id: id,
						},
						success: function (response) {
							if (response.is === 'success') {
								swal({
									title: "Hoàn thành!",
									text: response.complete,
									icon: "success",
									timer: 1000
								});
								setTimeout(function () {
									window.location.reload();
								}, 1000);
							} else {
								swal({
									title: "Thất bại!",
									text: response.uncomplete,
									icon: "error"
								});
							}
						}
					});
				});

				// delete (use event delegation)
				$(document).on('click', '.btn-delete', function () {
					if (confirm('Bạn có muốn xóa không?')) {
						var _this = $(this);
						var id = $(this).attr('data-id');
						$.ajax({
							type: 'delete',
							url: '/admin/user/customer/' + id,
							data: {
								_token: $('[name="_token"]').val(),
							},
							success: function (response) {
								if (response.is === 'success') {
									_this.closest('tr').remove();
									swal({
										title: "Hoàn thành!",
										text: response.complete,
										icon: "success",
										timer: 1000
									});
								} else {
									swal({
										title: "Thất bại!",
										text: response.uncomplete,
										icon: "error"
									});
								}
							}
						});
					}
				});
			});
		</script>
		<script type="text/javascript" src="{{asset('home/js/sweetalert.min.js')}}"></script>
	</section>

@endsection