<?php

namespace App\Exports;

use Illuminate\Support\Facades\DB;
use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;

// xuất hóa đơn theo tháng

class InvoiceByMonthExport implements FromCollection, WithHeadings
{
    protected $from, $to;

    public function __construct($from, $to)
    {
        $this->from = $from;
        $this->to = $to;
    }

    public function collection()
    {
        return DB::table('transactions')
            ->select(
                DB::raw('DATE_FORMAT(created_at, "%Y-%m") as month'),
                DB::raw('COUNT(*) as total_invoices'),
                DB::raw('SUM(amount) as total_amount')
            )
            ->whereDate('created_at', '>=', $this->from)
            ->whereDate('created_at', '<=', $this->to)
            ->where('status', 2)
            ->groupBy(DB::raw('DATE_FORMAT(created_at, "%Y-%m")'))
            ->orderBy('month')
            ->get()
            ->map(function ($item) {
                return [
                    'Tháng' => $item->month,
                    'Tổng số hóa đơn' => $item->total_invoices,
                    'Tổng doanh thu' => number_format($item->total_amount * 1000, 0, ',', '.') . ' đ',
                ];
            });
    }

    public function headings(): array
    {
        return ['Tháng', 'Tổng số hóa đơn', 'Tổng doanh thu'];
    }
}
