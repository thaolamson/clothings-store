<?php

namespace App\Http\Controllers\Customer;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Auth;
use Session;
use App\Models\Product;

class CartController extends Controller
{
    // lấy dữ liệu thông tin giỏ hàng để trả về views 
    public function index()
    {
        $data = [];
        if (Session::has('cart')) {
            $data = Session::get('cart');
        }
        return view('shopping_cart', compact('data'));
    }

    // Thêm sản phẩm vào giỏ
    public function addSpecialItem(Request $request)
    {
        $id = $request->id;
        $qty = $request->qty;
        $sizeId = $request->sizeId;
        $sizeName = $request->sizeName;

        $product = Product::select("products.*", "colors.name as colorName")
        ->join("colors", "colors.id", "=", "products.color_id")
        ->where("products.id", "=", $id)
        ->first();

        if (!$product) {
            abort(404);
        }
        $cart = Session::get('cart');

        // Nếu giỏ hàng trống thì đây là sản phẩm đầu tiên

        $key = $id . "-" . $sizeId;
        if (!$cart) {
            $cart = [
                $key => [
                    "id" => $product->id,
                    "name" => $product->name,
                    "slug" => $product->slug,
                    "code" => $product->code,
                    "image" => $product->image,
                    "price" => $product->price,
                    "price_sale" => $product->price_sale,
                    "size_id" => $sizeId,
                    "size_name" => $sizeName,
                    "color_name" => $product->colorName,
                    "qty" => $qty,
                ]
            ];
            Session::put('cart', $cart);
            return redirect()->back()->with('success', 'Sản phẩm đã được thêm vào giỏ hàng thành công!');
        }

        // Nếu giỏ hàng không trống thì kiểm tra xem sản phẩm này có tồn tại không, sau đó tăng số lượng.
        if (isset($cart[$key])) {
            $cart[$key]['qty'] += $qty;
            Session::put('cart', $cart);
            return redirect()->back()->with('success', 'Sản phẩm đã được thêm vào giỏ hàng thành công!');
        }

        // if item not exist in cart then add to cart with quantity = 1
        $cart[$key] = [
            "id" => $product->id,
            "name" => $product->name,
            "slug" => $product->slug,
            "code" => $product->code,
            "image" => $product->image,
            "price" => $product->price,
            "price_sale" => $product->price_sale,
            "size_id" => $sizeId,
            "size_name" => $sizeName,
            "color_name" => $product->colorName,
            "qty" => $qty,
        ];
        Session::put('cart', $cart);
        return redirect()->back()->with('success', 'Sản phẩm đã được thêm vào giỏ hàng thành công!');
    }

    // thêm vào giỏ hàng
    public function addItem(Request $request)
    {
        $id = $request->id;
        $sizeId = $request->sizeId;
        $sizeName = $request->sizeName;
        
        $product = Product::select("products.*", "colors.name as colorName")
        ->join("colors", "colors.id", "=", "products.color_id")
        ->where("products.id", "=", $id)
        ->first();

        if (!$product) {
            abort(404);
        }

        $key = $id . "-" . $sizeId;
        $cart = Session::get('cart');
        
        // if cart is empty then this the first product
        if (!$cart) {
            $cart = [
                $key => [
                    "id" => $product->id,
                    "name" => $product->name,
                    "slug" => $product->slug,
                    "code" => $product->code,
                    "image" => $product->image,
                    "price" => $product->price,
                    "price_sale" => $product->price_sale,
                    "size_id" => $sizeId,
                    "size_name" => $sizeName,
                    "color_name" => $product->colorName,
                    "qty" => 1
                ]
            ];
            Session::put('cart', $cart);
            return redirect()->back()->with('success', 'Sản phẩm đã được thêm vào giỏ hàng thành công!');
        }

        // Nếu giỏ hàng không trống thì kiểm tra xem sản phẩm này có tồn tại không, sau đó tăng số lượng.
        if (isset($cart[$key])) {
            $cart[$key]['qty']++;
            Session::put('cart', $cart);
        }

        // Nếu sản phẩm không có trong giỏ hàng, hãy thêm vào giỏ hàng với số lượng = 1.
        $cart[$key] = [
            "id" => $product->id,
            "name" => $product->name,
            "slug" => $product->slug,
            "code" => $product->code,
            "image" => $product->image,
            "price" => $product->price,
            "price_sale" => $product->price_sale,
            "size_id" => $sizeId,
            "size_name" => $sizeName,
            "color_name" => $product->colorName,
            "qty" => 1
        ];
        Session::put('cart', $cart);
    }


    // xóa 1 sản phẩm
    public function remove($key)
    {
        if ($key) {
            $cart = Session::get('cart');
            if (isset($cart[$key])) {
                unset($cart[$key]);
                Session::put('cart', $cart);
            }
        }
    }

    // xóa toàn bộ giỏ hàng
    public function clearCart()
    {
        if (Session::has('cart')) {
            Session::forget('cart');
        }
    }

    // tăng số lượng sản phẩm trong giỏ hàng
    public function increment(Request $request)
    {
        $key = $request->id;
        if ($key) {
            $cart = Session::get('cart');
            if ($cart[$key]) {
                $cart[$key]['qty']++;
                Session::put('cart', $cart);
            }
        }
    }

    // giảm số lượng sản phẩm trong giỏ hàng
    public function decrement(Request $request)
    {
        $key = $request->id;
        if ($key) {
            $cart = Session::get('cart');
            if ($cart[$key]) {
                if ($cart[$key]['qty'] == 1) {
                    unset($cart[$key]);
                    Session::put('cart', $cart);
                } else {
                    $cart[$key]['qty'] -= 1;
                    Session::put('cart', $cart);
                }
            }
        }
    }

    // tổng số sản phẩm trong giỏ hàng
    public function getItemNumber()
    {
        $totalQty = 0;
        if (Session::has('cart')) {
            $cart = Session::get('cart');
            foreach ($cart as $item) {
                $totalQty += (int) ($item['qty'] ?? 0);
            }
        }
        return $totalQty;
    }
}
