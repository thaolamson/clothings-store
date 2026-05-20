<?php

namespace App\Http\Controllers\Customer;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Auth;
use App\Models\Product;
use App\Models\Wishlist;
use UserHistory;

use Illuminate\Support\Facades\DB;

class WishlistController extends Controller
{
    public function index()
    {
        $customer_id = Auth::user()->id;
     if ($customer_id) {
            $wishlists = Wishlist::with('product') // Lấy kèm thông tin sản phẩm
                ->where('customer_id', $customer_id)
                ->whereHas('product', function($query) {
                    $query->where('status', 1); // Chỉ lấy sản phẩm còn hoạt động
                })
                ->orderBy('created_at', 'desc')
                ->paginate(5);
                
            return view('wishlist', ['wishlists' => $wishlists]);
        }
    }

    public function addWishlist(Request $request)
    {
        if (Auth::check()) {
            $data['customer_id'] = Auth::user()->id;
            $data['product_id'] = $request->id;
            $check = Wishlist::where('customer_id', $data['customer_id'])->where('product_id', $data['product_id'])->get()->first();
            if ($check) {
                return response()->json(['is' => 'exist']);
            }
            $product = Product::find($data['product_id']);
            if ($product) {
                $wishlist = Wishlist::create($data);
                if ($wishlist) {
                    return response()->json(['is' => 'success']);
                }
            }
            return response()->json(['is' => 'unsuccess']);
        }
        return response()->json(['is' => 'notlogged']);
    }

   public function delete($id)
    {
        $customer_id = Auth::user()->id;
        if ($customer_id && $id) {
            $wishlist = Wishlist::where('id', $id)->where('customer_id', $customer_id)->delete();
            
            // Thêm đoạn phản hồi này:
            if ($wishlist) {
                return response()->json(['is' => 'success']);
            }
        }
        return response()->json(['is' => 'unsuccess']);
    }
}
