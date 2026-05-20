<?php

namespace App\Exports;

use Maatwebsite\Excel\Concerns\FromCollection;
use Maatwebsite\Excel\Concerns\WithHeadings;
use App\Models\Transaction;

class InvoiceByDateExport implements FromCollection, WithHeadings
{
    protected $from, $to;

    public function __construct($from, $to)
    {
        $this->from = $from;
        $this->to = $to;
    }

    public function collection()
    {
        return Transaction::whereDate('created_at', '>=', $this->from)
            ->whereDate('created_at', '<=', $this->to)
            ->where('status', 2)
            ->select('id', 'name', 'amount', 'created_at')
            ->orderBy('created_at')
            ->get()
            ->map(function ($item) {
                return [
                    'ID' => $item->id,
                    'Khách hàng' => $item->name,
                    'Tổng tiền' => number_format($item->amount * 1000, 0, ',', '.') . ' đ',
                    'Ngày tạo' => $item->created_at->format('d/m/Y H:i'),
                ];
            });
    }

    public function headings(): array
    {
        return ['ID', 'Khách hàng', 'Tổng tiền', 'Ngày tạo'];
    }
}

