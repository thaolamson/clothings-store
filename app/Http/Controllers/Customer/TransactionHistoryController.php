<?php

namespace App\Http\Controllers\Customer;

use App\Http\Controllers\Controller;
use Auth;
use App\Models\Transaction;
use App\Models\Order;
use App\Models\Customer;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

// Lịch sử giao dịch

class TransactionHistoryController extends Controller
{
    // lịch sử đặt hàng
    public function myTransaction($customer_id)
    {
        if (Auth::check()) {
            if ($customer_id == Auth::user()->id) {
                $transactions = Transaction::where('customer_id', $customer_id)->orderBy('created_at', 'desc')->paginate(5);
                return view('my_transactions', compact('transactions'));
            }
        }
        return view('404');
    }

    // Chi tiết đơn hàng
    public function myOrder($order_id)
    {
        if (Auth::check()) {
            $customer_id = Auth::user()->id;
            $order = Transaction::where('order_id', $order_id)->where('customer_id', $customer_id)->first();
            if ($order) {
                $order_detail = Order::select('orders.*', 'sizes.name as sizeName', 'colors.name as colorName')
                    ->join('products', 'products.id', '=', 'orders.product_id')
                    ->join('colors', 'colors.id', '=', 'products.color_id')
                    ->join('sizes', 'sizes.id', '=', 'orders.size_id')
                    ->where('orders.order_id', $order_id)->paginate(5);
                return view('my_orders', compact('order_detail', 'order'));
            }
        }
        return view('404');
    }

    public function cancelOrder(Request $request)
    {
        if (Auth::check()) {
            $customer_id = Auth::user()->id;
            $order_id = $request->order_id;

            $transaction = Transaction::where('order_id', $order_id)
                ->where('customer_id', $customer_id)
                ->where('status', 0) // Only allow cancelling pending orders
                ->first();

            if ($transaction) {
                DB::beginTransaction();
                try {
                    // 1. Hoàn tồn kho
                    $products_order = Order::where('order_id', $transaction->order_id)->get();
                    foreach ($products_order as $item) {
                        DB::table('products')->where('id', $item->product_id)->increment('quantity', $item->quantity);
                    }

                    // 2. Hoàn điểm tích lũy
                    if ($transaction->score_awards > 0) {
                        Customer::where('id', $customer_id)->increment('score_awards', $transaction->score_awards);
                    }

                    // 3. Cập nhật trạng thái đơn hàng (Transaction)
                    $transaction->status = 3; // 3 = Cancelled
                    $transaction->notes = 'Khách hàng chủ động hủy đơn hàng.';
                    $transaction->save();

                    // 4. Cập nhật trạng thái chi tiết đơn hàng (Orders) về 0 để đồng bộ
                    DB::table('orders')->where('order_id', $transaction->order_id)->update(['status' => 0]);

                    DB::commit();
                    return response()->json(['is' => 'success']);
                } catch (\Exception $e) {
                    DB::rollback();
                    return response()->json(['is' => 'failed', 'message' => 'Có lỗi xảy ra khi hủy đơn hàng.']);
                }
            }
            return response()->json(['is' => 'failed', 'message' => 'Không tìm thấy đơn hàng hoặc đơn hàng không thể hủy.']);
        }
        return response()->json(['is' => 'notlogged']);
    }
}
