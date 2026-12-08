<?php

use App\Http\Controllers\CampGearController;
use Illuminate\Support\Facades\Route;

Route::get('/', [CampGearController::class, 'index'])->name('home');
Route::get('/alat/{id}', [CampGearController::class, 'show'])->name('gears.show');
Route::view('/cara-sewa', 'pages.cara-sewa')->name('how');
Route::view('/peraturan', 'pages.peraturan')->name('rules');

Route::get('/tentang', fn () => view('pages.tentang', [
    'profile' => \App\Models\Profile::first(),
    'articles' => \App\Models\Article::latest('id')->get(),
    'galleries' => \App\Models\Gallery::latest('id')->get(),
]))->name('about');

Route::get('/login', [\App\Http\Controllers\AuthController::class, 'form'])->name('login');
Route::post('/login', [\App\Http\Controllers\AuthController::class, 'login'])->middleware('throttle:5,1');

Route::middleware('admin')->prefix('admin')->group(function () {
    $c = \App\Http\Controllers\AdminController::class;
    Route::post('/logout', [\App\Http\Controllers\AuthController::class, 'logout'])->name('logout');
    Route::get('/', [$c, 'dashboard'])->name('dashboard');
    Route::get('/laporan', [$c, 'report'])->name('report');
    Route::get('/{menu}', [$c, 'index'])->name('crud.index');
    Route::get('/{menu}/form/{id?}', [$c, 'form'])->name('crud.form');
    Route::post('/{menu}/save/{id?}', [$c, 'save'])->name('crud.save');
    Route::delete('/{menu}/{id}', [$c, 'destroy'])->name('crud.destroy');
});
