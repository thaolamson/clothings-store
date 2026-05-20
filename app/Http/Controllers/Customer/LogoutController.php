<?php

namespace App\Http\Controllers\Customer;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Auth;
use App\Models\Customer;

class LogoutController extends Controller
{
    public function logout()
    { 
        Auth::logout();   // Đăng xuất người dùng
        return redirect()->intended('/');   // chuyển hướng
    }
}
