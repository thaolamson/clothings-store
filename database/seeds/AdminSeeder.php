<?php

use Illuminate\Database\Seeder;
use App\Models\Admin;
use Illuminate\Support\Facades\Hash;

class AdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     *
     * @return void
     */
    public function run()
    {
        Admin::create([
            'name' => 'Vũ Minh Thảo_Admin',
            'email' => 'admin_vuminhthao@gmail.com',
            'password' => Hash::make('12345678'),
            'avatar' => '157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpg',
            'birthday' => '2004-09-16',
            'gender' => 1,
            'phone_number' => '0339773458',
            'address' => 'Ha Noi',
            'level' => 1,
            'status' => 1,
        ]);
    }
}
