@extends('layouts.master_admin')

@section('controll')
	Admins List
@endsection

@section('content')
	<!-- Main content -->
	<section class="content">
		<div class="row">
			<div class="col-xs-12">
				<div class="box">
					<div class="box-header">
						<h3 class="box-title">Danh sách nhân viên</h3>
					</div>
					<!-- /.box-header -->
					<div class="box-body">
						@csrf
						<div style="margin-bottom: 30px;">
							<a href="/admin/new/collaborator" data-toggle="modal" class="btn btn-info btn-add">Thêm nhân
								viên</a>
						</div>
						<table id="list-collaborators" class="table table-bordered table-striped"
							style="margin-top : 10px;">
							<thead>
								<tr>
									<th class="col-sm-2" style="text-align: center;">Tên nhân viên</th>
									<th class="col-sm-1" style="text-align: center;">Ảnh</th>
									<th class="col-sm-2" style="text-align: center;">Email</th>
									<th class="col-sm-2" style="text-align: center;">Số điện thoại</th>
									<th class="col-sm-2" style="text-align: center;">Tham gia</th>
									<th class="col-sm-2" style="text-align: center;"> Hành động</th>
								</tr>
							</thead>
							<tbody>
								@php Carbon\Carbon::setLocale('vi'); @endphp
								@foreach ($admins as $value)
									<tr>
										<td class="col-sm-2">{{$value->name}}</td>
										<td class="col-sm-1" style="text-align: center;">
											<div style="text-align: center;">
												<img style="width: 100%; height: 100px;"
													src="{{url('images/admins/' . $value->avatar)}}" alt="">
											</div>
										</td>
										<td class="col-sm-2">{{$value->email}}</td>
										<td class="col-sm-2" style="text-align: right;">{{$value->phone_number}}</td>
										<td class="col-sm-2" style="text-align: right;">
											{{Carbon\Carbon::parse($value->created_at)->diffForHumans()}}
										</td>
										<td class="col-sm-2" style="text-align: center;">
											<a href="/admin/user/collaborator/{{$value->id}}" type="button"
												class="btn btn-warning btn-edit" title="Sửa">
												<i class="glyphicon glyphicon-edit"></i>
											</a>

											<button data-id="{{$value->id}}" type="button" title="Xem chi tiết"
												class="btn btn-info btn-show">
												<i class="fa fa-eye"></i>
											</button>

											@if($value->status == 0)
												<button data-id="{{$value->id}}" type="button" title="Kích hoạt sử dụng"
													class="btn btn-warning btn-status">
													<i class="fa fa-unlock"></i>
												</button>
											@else
												<button data-id="{{$value->id}}" type="button" title="Tạm dừng hoạt động"
													class="btn btn-success btn-status">
													<i class="fa fa-stop-circle"></i>
												</button>
											@endif

											<button data-id="{{$value->id}}" type="button" title="Xóa"
												class="btn btn-danger btn-delete">
												<i class="fa fa-user-times"></i>
											</button>
										</td>
									</tr>
								@endforeach
							</tbody>
						</table>
					</div>
					<!-- /.box-body -->
				</div>
				<!-- /.box -->
			</div>
			<!-- /.col -->
		</div>
		<!-- /.row -->

		<!-- Modal Xem chi tiết nhân viên -->
		<div class="modal fade" id="modal-collaborator-detail" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
			<div class="modal-dialog" role="document">
				<div class="modal-content">
					<div class="modal-header">
						<button type="button" class="close" data-dismiss="modal" aria-label="Close"><span
								aria-hidden="true">&times;</span></button>
						<h4 class="modal-title" id="myModalLabel">Chi tiết nhân viên</h4>
					</div>
					<div class="modal-body">
						<div style="text-align: center; margin-bottom: 20px;">
							<img id="view-avatar" style="width: 150px; height: 150px; border-radius: 50%;" src="" alt="">
						</div>
						<table class="table table-bordered">
							<tr>
								<th style="width: 150px;">Tên nhân viên:</th>
								<td id="view-name"></td>
							</tr>
							<tr>
								<th>Email:</th>
								<td id="view-email"></td>
							</tr>
							<tr>
								<th>Số điện thoại:</th>
								<td id="view-phone"></td>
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
								<th>Quyền hạn:</th>
								<td id="view-level"></td>
							</tr>
							<tr>
								<th>Tham gia:</th>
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
				console.log('Viewing collaborator detail for ID:', id);

				// Clear previous data
				$('#modal-collaborator-detail td[id^="view-"]').text('Đang tải...');
				$('#view-avatar').attr('src', '');

				$.ajax({
					type: 'get',
					url: '/admin/user/collaborator-json/' + id,
					success: function (response) {
						console.log('Collaborator data received:', response);
						if (response) {
							$('#view-name').text(response.name || 'N/A');
							$('#view-avatar').attr('src', '/images/admins/' + response.avatar);
							$('#view-email').text(response.email || 'N/A');
							$('#view-phone').text(response.phone_number || 'N/A');
							$('#view-address').text(response.address || 'N/A');
							$('#view-birthday').text(response.birthday ? new Date(response.birthday).toLocaleDateString('vi-VN') : 'N/A');
							$('#view-gender').text(response.gender || 'N/A');
							$('#view-level').text(response.level == 1 ? 'Quản trị viên' : 'Nhân viên');
							$('#view-created').text(response.created_at ? new Date(response.created_at).toLocaleDateString('vi-VN') : 'N/A');

							$('#modal-collaborator-detail').modal('show');
						}
					},
					error: function (xhr, status, error) {
						console.error('AJAX Error:', error);
						alert('Không thể lấy thông tin nhân viên. Vui lòng thử lại.');
					}
				});
			});

			$(document).ready(function () {
				// Initialize DataTable with try-catch
				try {
					$('#list-collaborators').DataTable({
						"lengthMenu": [[25, 50, 100, 500, -1], [25, 50, 100, 500, "All"]],
						"order": [[4, "desc"]], // Fixed index from 7 to 4 (Join date column)
					});
					console.log('DataTable initialized successfully.');
				} catch (e) {
					console.warn('DataTable initialization failed:', e);
				}

				// block or unblock (use event delegation)
				$(document).on('click', '.btn-status', function () {
					var id = $(this).attr('data-id');
					$.ajax({
						type: 'put',
						url: '/admin/user/collaborator/' + id,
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
							url: '/admin/user/collaborator/' + id,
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
	<!-- /.content -->
@endsection