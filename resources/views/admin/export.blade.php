@extends('layouts.master_admin') 

@section('controll')
Trang chủ _ Thống kê doanh thu
@endsection

@section('content')
<section class="content">
<form action="{{ route('invoice.export') }}" method="GET">
<div class="row">
  <div class="col-xs-12">
    <div class="box">
      <div class="box-header">
        <h3 class="box-title">Thống kê doanh thu</h3>
      </div>
      <!-- /.box-header -->
      <div class="box-body">
        <div style="margin-bottom: 30px;">
          
            <div class="col-xs-3">
              <label for="">Từ ngày</label>
              <div class="input-group date">
                <div class="input-group-addon">
                  <i class="fa fa-calendar"></i>
                </div>
                <input class="form-control pull-right" name="from_date" type="date" data-date="" placeholder = "MM/DD/YYYY">
              </div><br>
            </div>						
          
          
            <div class="col-xs-3">
              <label for="">Đến ngày</label>
              <div class="input-group date">
                <div class="input-group-addon">
                  <i class="fa fa-calendar"></i>
                </div>
                <input class="form-control pull-right" name="to_date" type="date" data-date="" placeholder = "MM/DD/YYYY">
              </div><br>
            </div>
     
         
            <div class="col-xs-3">
              <label for="">Kiểu xuất</label>
              <select name="type" class="form-control" style="width: 100%; margin-top: 0px;">
                <option value="day">Xuất theo ngày</option>
                <option value="month">Xuất theo tháng</option>
              </select>   
              <br>
            </div>
         			
          <div class="col-xs-3">
            <button type="submit" class="btn btn-info btn-search" style="margin-top: 25px;">Xuất Excel</button>
          </div>				

        </div>
      </div>
      <!-- /.box-body -->
    </div>
    <!-- /.box -->
  </div>
  <!-- /.col -->
</div>
<!-- /.row -->

</form>
</section>
@endsection