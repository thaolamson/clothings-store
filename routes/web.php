<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

use App\Http\Controllers\Auth_Admin\LoginController;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\TransactionController;
use App\Http\Controllers\ManufactureController;
use App\Http\Controllers\ProductCategoryController;
use App\Http\Controllers\PostCategoryController;
use App\Http\Controllers\TagController;
use App\Http\Controllers\PostController;
use App\Http\Controllers\ContactController;
use App\Http\Controllers\InvoiceController;

use App\Http\Controllers\Customer\LoginController as CustomerLoginController;
use App\Http\Controllers\Customer\LogoutController as CustomerLogoutController;
use App\Http\Controllers\Customer\RegisterController as CustomerRegisterController;
use App\Http\Controllers\Customer\SearchController as CustomerSearchController;
use App\Http\Controllers\Customer\CustomerProductController;
use App\Http\Controllers\Customer\HomeController as CustomerHomeController;
use App\Http\Controllers\Customer\CartController as CustomerCartController;
use App\Http\Controllers\Customer\CheckoutController as CustomerCheckoutController;
use App\Http\Controllers\Customer\AccountController as CustomerAccountController;
use App\Http\Controllers\Customer\ChangePasswordController as CustomerChangePasswordController;
use App\Http\Controllers\Customer\WishlistController as CustomerWishlistController;
use App\Http\Controllers\Customer\TransactionHistoryController as CustomerTransactionHistoryController;
use App\Http\Controllers\Customer\ContactController as CustomerContactController;

// trang chủ
Route::get('/', function () {
	return view('home');
});
// quên mật khẩu phía khách hàng
Route::get('/forgot/password', function () {
	return view('forgot_password');
});
// đăng nhập
Route::get('/login', function () {
	return view('login');
});
// đăng nhập
Route::post('/login', [CustomerLoginController::class, 'postLogin']);

// Đăng xuất 
Route::get('/logout', [CustomerLogoutController::class, 'logout']);

// chính sách bảo mật
Route::get('/chinh-sach-bao-mat', function () {
	return view('policy');
});

// phương thức vận chuyển
Route::get('/phuong-thuc-van-chuyen', function () {
	return view('shipment');
});

//------------------------------
// Đăng ký
Route::get('/register', function () {
	return view('register');
});
Route::post('/register', [CustomerRegisterController::class, 'register']);
// cập nhập thông tin cá nhân
Route::get('/fulfill/information', [CustomerRegisterController::class, 'fulfill']);
// tao tai khoan
Route::post('/create/account', [CustomerRegisterController::class, 'createAccount']);

// Tìm kiếm sản phẩm
Route::get('/search', [CustomerSearchController::class, 'search']);

// Danh mục sản phẩm
Route::get('/cua-hang/{slug}', [CustomerProductController::class, 'fetchProduct']);

// Chi tiết sản phẩm
Route::get('/san-pham/{slug}', [CustomerHomeController::class, 'productDetail']);

// Tất cả bài viết
Route::get('/tin-tuc-su-kien', [CustomerHomeController::class, 'index']);

// Bài viết theo tag 
Route::get('/tag/{slug}', [CustomerHomeController::class, 'postTag']);

// Bài viết theo chuyên mục 
Route::get('/chuyen-muc/{slug}', [CustomerHomeController::class, 'postTopic']);

// Chi tiết + nội dung bài viết  
Route::get('/tin-tuc-su-kien/{slug}', [CustomerHomeController::class, 'postDetail']);

// -------------------------------------------
// Giỏ hàng 
Route::get('/checkout/cart', [CustomerCartController::class, 'index']);   // danh sách sản phẩm trong giỏ hàng
Route::post('/add/item', [CustomerCartController::class, 'addSpecialItem']);  // ( không sử dụng vì quần áo phải chọn size rồi mới thêm )
Route::post('/checkout/cart', [CustomerCartController::class, 'addItem']);  // thêm sản phẩm
Route::delete('/remove-cart/{id}', [CustomerCartController::class, 'remove']); // xóa 1 sp
Route::get('/clear/cart', [CustomerCartController::class, 'clearCart']);   // xóa toàn bộ giỏ hàng
Route::post('/increment/cart', [CustomerCartController::class, 'increment']);  // Tăng số lượng sp của giỏ hàng
Route::post('/decrement/cart', [CustomerCartController::class, 'decrement']); // giảm số lượng sp của giỏ hàng 
Route::get('/checkout/cart/item/number', [CustomerCartController::class, 'getItemNumber']); // tổng số lượng sản phẩm trong giỏ hàng

// thanh toán 
Route::get('/checkout/payment', [CustomerCheckoutController::class, 'index']);
Route::post('/checkout/payment', [CustomerCheckoutController::class, 'order']);
Route::get('/vnpay/payment', [CustomerCheckoutController::class, 'webhookBack']);
Route::get('/checkout/order-received/{order_id}', [CustomerCheckoutController::class, 'orderReceived']);  // đặt hàng thành công

// hủy đơn hàng
Route::post('/transaction/cancel', [CustomerTransactionHistoryController::class, 'cancelOrder']);

// middleware tài khoản khách hàng
Route::group(['prefix' => '/', 'middleware' => 'CheckUserLogin'], function () {

	// thông tin cá nhân  
	Route::get('/my_account/{customer_id}', [CustomerAccountController::class, 'myAccount']);

	// cập nhập thông tin cá nhân
	Route::post('/my_account', [CustomerAccountController::class, 'updateMyAccount']);

	// đổi mật khẩu ( khách hàng ) 
	Route::get('/change/password', [CustomerChangePasswordController::class, 'getFormChangePassword']);
	Route::post('/change/password', [CustomerChangePasswordController::class, 'changePassword']);

	// yêu thích 
	Route::get('/wishlist', [CustomerWishlistController::class, 'index']);
	Route::delete('/remove-wishlist/{product_id}', [CustomerWishlistController::class, 'delete']);

	// lịch sử đặt hàng
	Route::get('/transaction/history/{customer_id}', [CustomerTransactionHistoryController::class, 'myTransaction']);

	// Chi tiết đơn hàng 
	Route::get('/transaction/detail/{order_id}', [CustomerTransactionHistoryController::class, 'myOrder']);
});

// thêm sp yêu thích 
Route::post('/wishlist', [CustomerWishlistController::class, 'addWishlist']);

// Giới thiệu
Route::get('/gioi-thieu', function () {
	return view('introduction');
});

// Liên hệ
Route::get('/lien-he', [CustomerContactController::class, 'getFormContact']); // hiển thị form
Route::post('/lien-he', [CustomerContactController::class, 'postFormContact']); // xử lý dữ liệu gửi liên hệ


//-----------------------------------------------------------------
// admin cấp cao
Route::group(['prefix' => 'admin', 'middleware' => 'CheckAdminLogin'], function () {
	// quản lý khách hàng 
	Route::get('/user/customer', [UserController::class, 'customer']);
	Route::put('/user/customer/{id}', [UserController::class, 'updateCustomer']);
	Route::delete('/user/customer/{id}', [UserController::class, 'destroyCustomer']);
	Route::get('/user/customer/{id}', [UserController::class, 'show']);

	// quản lý Nhân viên
	Route::get('/user/collaborator', [UserController::class, 'collaborator']);
	Route::post('/user/collaborator', [UserController::class, 'store']);
	Route::put('/user/collaborator/{id}', [UserController::class, 'updateCollaborator']);
	Route::get('/user/collaborator/{id}', [UserController::class, 'showCollaborator']);
	Route::post('/user/collaborator/update', [UserController::class, 'updateInformationCollaborator']);
	Route::delete('/user/collaborator/{id}', [UserController::class, 'destroyCollaborator']);
	Route::get('/new/collaborator', function () {
		return view('user.new_collaborator');
	});

	// quản lý thanh toán
	Route::delete('/transaction/{id}', [TransactionController::class, 'destroy']);

	// Báo cáo sản phẩm
	Route::get('/chart', [AdminController::class, 'index']);
	Route::get('/report_product', function () {
		return view('admin.report_product');
	});

	// báo cáo giao dịch
	Route::get('/report_transaction', function () {
		return view('admin.report_transaction');
	});
	Route::post('/report_product/{id}', [ProductController::class, 'reportProduct']);
	Route::get('/report_product/{id}', [ProductController::class, 'reportProduct']);
	Route::post('/report_transaction/from_date={from_date}&to_date={to_date}&status={status}', [TransactionController::class, 'reportTransaction']);
	Route::get('/report_transaction/from_date={from_date}&to_date={to_date}&status={status}', [TransactionController::class, 'reportTransaction']);

	// thống kê doanh thu
	Route::get('/export', function () {
		return view('admin.export');
	});
	Route::get('/export-invoices', [InvoiceController::class, 'export'])->name('invoice.export');
});


//-------------------------------------------------------------
// middleware tài khoản nhân viên
Route::group(['prefix' => 'admin', 'middleware' => 'CheckAdmin'], function () {

	// trang chủ nhân viên 
	Route::get('/', [AdminController::class, 'homePage']);
	Route::get('/home', [AdminController::class, 'homePage']);

	// đổi mật khẩu nhân viên 
	Route::get('/change/password', [LoginController::class, 'getChangePassword']);
	Route::post('/change/password', [LoginController::class, 'changePassword']);

	// quản lý danh mục bài viết 
	Route::resource('post-category', PostCategoryController::class);
	Route::post('/update-post-category', [PostCategoryController::class, 'edit']);
	Route::get('/new/post-category', function () {
		return view('post_category.new_post_category');
	});

	// quản lý Bài viết 
	// Route::resource() trong Laravel là cú pháp dùng để tự động tạo các route CRUD theo chuẩn RESTful cho một controller. 
	// Thay vì phải khai báo thủ công từng route thêm, sửa, xóa, xem dữ liệu, Laravel sẽ tự động sinh ra toàn bộ route cần thiết chỉ với một dòng lệnh
	Route::resource('post', PostController::class);
	Route::get('post/detail/{id}', [PostController::class, 'showPost']);
	Route::post('post/update', [PostController::class, 'updatePost']);
	Route::get('/new/post', function () {
		return view('post.new_post');
	});

	// quản lý tags 
	Route::resource('tag', TagController::class);
	Route::get('/new/tag', function () {
		return view('tag.new_tag');
	});

	// quản lý thương hiệu
	Route::get('/manufacturer', [ManufactureController::class, 'index']);
	Route::get('/manufacturer/{id}', [ManufactureController::class, 'show']);
	Route::put('/manufacturer/{id}', [ManufactureController::class, 'update']);
	Route::post('/manufacturer', [ManufactureController::class, 'store']);
	Route::get('/new/manufacturer', function () {
		return view('manufacturer.new_manufacturer');
	});
	Route::delete('/manufacturer/{id}', [ManufactureController::class, 'destroy']);

	// quản lý Danh mục 
	Route::get('/category', [ProductCategoryController::class, 'index']);
	Route::get('/category/{id}', [ProductCategoryController::class, 'show']);
	Route::put('/category/{id}', [ProductCategoryController::class, 'update']);
	Route::post('/category', [ProductCategoryController::class, 'store']);
	Route::get('/new/category', function () {
		return view('category.new_category');
	});
	Route::delete('/category/{id}', [ProductCategoryController::class, 'destroy']);

	// quản lý Sản phẩm 
	Route::get('/product', [ProductController::class, 'index']);
	Route::get('/product/detail/{id}', [ProductController::class, 'show']);
	Route::post('/product/update', [ProductController::class, 'update']);
	Route::post('/product', [ProductController::class, 'store']);
	Route::get('/new/product', [ProductController::class, 'create']);
	Route::delete('/product/{id}', [ProductController::class, 'destroy']);
	Route::put('/update-status-product/{id}', [ProductController::class, 'updateStatus']);

	// Quản lý giao dịch ( admin/ nhân viên )
	Route::get('/transaction', [TransactionController::class, 'index']);
	Route::get('/transaction_pending', [TransactionController::class, 'pending']);
	Route::get('/transaction_shipped', [TransactionController::class, 'shipped']);
	Route::get('/transaction_delivered', [TransactionController::class, 'delivered']);
	Route::get('/transaction_cancel', [TransactionController::class, 'cancel']);
	Route::get('/transaction/{order_id}', [TransactionController::class, 'show']);
	Route::get('/transaction_note/{id}', [TransactionController::class, 'note']);
	Route::put('/transaction/{id}', [TransactionController::class, 'update']);
	Route::put('/transaction/cancel/{id}', [TransactionController::class, 'cancelTransaction']);
	Route::put('/transaction/refund/{id}', [TransactionController::class, 'refundOrder']);
	Route::delete('/transaction/{id}', [TransactionController::class, 'destroy']);
	Route::get('/transaction/print/{order_id}', [TransactionController::class, 'generateInvoice']);

	// liên hệ
	Route::get('/contact', [ContactController::class, 'index']);
	Route::delete('/contact/{id}', [ContactController::class, 'destroy']);

	// lấy thông báo mới
	Route::get('/get-notifications', [TransactionController::class, 'getNotifications']);
});

// admin
Route::group(['prefix' => 'admin'], function () {
	Route::get('/login', [LoginController::class, 'showLoginForm']);
	Route::post('/login', [LoginController::class, 'postLoginAdmin']);
	Route::get('/logout', [LoginController::class, 'logoutAdmin']);
});