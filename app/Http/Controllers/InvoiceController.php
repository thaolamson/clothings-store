<?php

namespace App\Http\Controllers;

use App\Exports\InvoiceByDateExport;
use App\Exports\InvoiceByMonthExport;
use Maatwebsite\Excel\Facades\Excel;
use Illuminate\Http\Request;

class InvoiceController extends Controller
{
    public function export(Request $request)
    {
        $from = $request->input('from_date') ?: date('Y-m-d');
        $to = $request->input('to_date') ?: date('Y-m-d');
        $type = $request->input('type'); // 'day' hoặc 'month'

        if ($type == 'month') {
            return Excel::download(new InvoiceByMonthExport($from, $to), 'hoa_don_theo_thang.xlsx');
        } else {
            return Excel::download(new InvoiceByDateExport($from, $to), 'hoa_don_theo_ngay.xlsx');
        }
    }
}

