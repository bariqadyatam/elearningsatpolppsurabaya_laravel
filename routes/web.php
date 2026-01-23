<?php

use App\Http\Controllers\AdminController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\HasilevaluasiController;
use App\Http\Controllers\InstrukturController;
use App\Http\Controllers\KategoriKelasController;
use App\Http\Controllers\KategoriMateriController;
use App\Http\Controllers\KategoriReguController;
use App\Http\Controllers\LinkController;
use App\Http\Controllers\MateriController;
use App\Http\Controllers\PembelajaranController;
use App\Http\Controllers\PersonelController;
use App\Http\Controllers\QuizController;
use App\Http\Controllers\TestController;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Redirect & Auth
|--------------------------------------------------------------------------
*/

Route::get('/', fn () => redirect()->route('login'));

Route::get('/login', [AuthController::class, 'login'])->name('login');
Route::post('/loginproses', [AuthController::class, 'loginproses'])->name('loginproses');
Route::get('/otpform', [AuthController::class, 'otpform'])->name('otpform');
Route::post('/otpverify', [AuthController::class, 'otpverify'])->name('otpverify');

Route::get('/register', [AuthController::class, 'register'])->name('register');
Route::post('/register', [AuthController::class, 'registerproses'])->name('registerproses');

Route::get('/logout', [AuthController::class, 'logout'])->name('logout');

/*
|--------------------------------------------------------------------------
| Password Reset
|--------------------------------------------------------------------------
*/

Route::get('lupapassword', [AuthController::class, 'lupaPasswordForm'])->name('password.request');
Route::post('lupapassword', [AuthController::class, 'sendResetLink'])->name('password.email');
Route::get('reset-password/{token}', [AuthController::class, 'resetPasswordForm'])->name('password.reset');
Route::post('reset-password', [AuthController::class, 'resetPassword'])->name('password.update');

/*
|--------------------------------------------------------------------------
| Authenticated Routes
|--------------------------------------------------------------------------
*/

Route::middleware('auth')->group(function () {

    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');
    Route::post('/update-profile', [DashboardController::class, 'update'])->name('profile.update');

    /*
    | Personel
    */
    Route::get('/personel', [PersonelController::class, 'index'])->name('personel.index');
    Route::post('/personel', [PersonelController::class, 'store'])->name('personel.store');
    Route::put('/personel/{id}', [PersonelController::class, 'update'])->name('personel.update');
    Route::delete('/personel/{id}', [PersonelController::class, 'destroy'])->name('personel.destroy');
    Route::post('/personel/{id}/activate', [PersonelController::class, 'activate'])->name('personel.activate');

    /*
    | Admin
    */
    Route::get('/admin', [AdminController::class, 'index'])->name('admin.index');
    Route::post('/admin', [AdminController::class, 'store'])->name('admin.store');
    Route::put('/admin/{id}', [AdminController::class, 'update'])->name('admin.update');
    Route::delete('/admin/{id}', [AdminController::class, 'destroy'])->name('admin.destroy');

    /*
    | Instruktur
    */
    Route::get('/instruktur', [InstrukturController::class, 'index'])->name('instruktur.index');
    Route::post('/instruktur', [InstrukturController::class, 'store'])->name('instruktur.store');
    Route::put('/instruktur/{id}', [InstrukturController::class, 'update'])->name('instruktur.update');
    Route::delete('/instruktur/{id}', [InstrukturController::class, 'destroy'])->name('instruktur.destroy');

    /*
    | Kategori Materi
    */
    Route::get('/kategori_materi', [KategoriMateriController::class, 'index'])->name('kategori_materi.index');
    Route::post('/kategori_materi', [KategoriMateriController::class, 'store'])->name('kategori_materi.store');
    Route::put('/kategori_materi/{id}', [KategoriMateriController::class, 'update'])->name('kategori_materi.update');
    Route::get('/kategori_materi_list/{id}', [KategoriMateriController::class, 'list'])->name('kategori_materi.list');
    Route::delete('/kategori_materi/{id}', [KategoriMateriController::class, 'destroy'])->name('kategori_materi.destroy');

    /*
    | Kategori Kelas
    */
    Route::get('/kategori_kelas', [KategoriKelasController::class, 'index'])->name('kategori_kelas.index');
    Route::post('/kategori_kelas', [KategoriKelasController::class, 'store'])->name('kategori_kelas.store');
    Route::put('/kategori_kelas/{id}', [KategoriKelasController::class, 'update'])->name('kategori_kelas.update');
    Route::delete('/kategori_kelas/{id}', [KategoriKelasController::class, 'destroy'])->name('kategori_kelas.destroy');

    /*
    | Pembelajaran
    */
    Route::get('/pembelajaran', [PembelajaranController::class, 'index'])->name('pembelajaran.index');
    Route::post('/pembelajaran', [PembelajaranController::class, 'store'])->name('pembelajaran.store');
    Route::put('/pembelajaran/{id}', [PembelajaranController::class, 'update'])->name('pembelajaran.update');
    Route::delete('/pembelajaran/{id}', [PembelajaranController::class, 'destroy'])->name('pembelajaran.destroy');

    /*
    | Hasil Evaluasi
    */
    Route::get('/hasilevaluasi', [HasilevaluasiController::class, 'index'])->name('hasilevaluasi.index');
    Route::get('/hasilevaluasi/{id}', [HasilevaluasiController::class, 'show'])->name('hasilevaluasi.show');
    Route::get('/evaluasi/{id}', [HasilevaluasiController::class, 'evaluasishow'])->name('evaluasi.show');
    Route::get('/evaluasicetak/{id}', [HasilevaluasiController::class, 'evaluasicetak'])->name('evaluasi.cetak');

    /*
    | Kategori Regu
    */
    Route::get('/kategori_regu', [KategoriReguController::class, 'index'])->name('kategori_regu.index');
    Route::post('/kategori_regu', [KategoriReguController::class, 'store'])->name('kategori_regu.store');
    Route::put('/kategori_regu/{id}', [KategoriReguController::class, 'update'])->name('kategori_regu.update');
    Route::delete('/kategori_regu/{id}', [KategoriReguController::class, 'destroy'])->name('kategori_regu.destroy');

    /*
    | Materi
    */
    Route::get('/materi', [MateriController::class, 'index'])->name('materi.index');
    Route::post('/materi', [MateriController::class, 'store'])->name('materi.store');
    Route::get('/materi/{id}', [MateriController::class, 'show'])->name('materi.show');
    Route::put('/materi/{id}', [MateriController::class, 'update'])->name('materi.update');
    Route::delete('/materi/{id}', [MateriController::class, 'destroy'])->name('materi.destroy');

    /*
    | Sertifikat
    */
    Route::get('/sertifikat/generate', [MateriController::class, 'generate'])->name('sertifikat.generate');
    Route::post('/sertifikat/store-batch', [MateriController::class, 'storeBatch'])->name('sertifikat.storeBatch');

    /*
    |--------------------------------------------------------------------------
    | QUIZ - ADMIN (CRUD)
    |--------------------------------------------------------------------------
    */
    Route::post('/quiz', [QuizController::class, 'store'])->name('quiz.store');
    Route::put('/quiz/{id}', [QuizController::class, 'update'])->name('quiz.update');
    Route::delete('/quiz/{id}', [QuizController::class, 'destroy'])->name('quiz.destroy');

    /*
    |--------------------------------------------------------------------------
    | QUIZ - PERSONEL
    |--------------------------------------------------------------------------
    */
    Route::get('/quiz/kerjakan/{test_id}', [QuizController::class, 'kerjakan'])->name('quiz.kerjakan');
    Route::get('/quiz/{test_id}/per-soal', [QuizController::class, 'perSoal'])->name('quiz.perSoal');
    Route::post('/quiz/{test_id}/{quiz_id}/jawab', [QuizController::class, 'jawabPerSoal'])->name('quiz.jawabPerSoal');
    Route::post('/quiz/submit/{test_id}', [QuizController::class, 'submit'])->name('quiz.submit');

    /*
    |--------------------------------------------------------------------------
    | LINK
    |--------------------------------------------------------------------------
    */
    Route::post('/link', [LinkController::class, 'store'])->name('link.store');
    Route::put('/link/{id}', [LinkController::class, 'update'])->name('link.update');
    Route::delete('/link/{id}', [LinkController::class, 'destroy'])->name('link.destroy');
    Route::get('/link/kerjakan/{materi}', [LinkController::class, 'kerjakan'])->name('link.kerjakan');
    Route::post('/link/submit/{materi}', [LinkController::class, 'submit'])->name('link.submit');

    /*
    |--------------------------------------------------------------------------
    | TEST
    |--------------------------------------------------------------------------
    */
    Route::get('/test', [TestController::class, 'index'])->name('test.index');
    Route::post('/test', [TestController::class, 'store'])->name('test.store');
    Route::get('/test/{id}', [TestController::class, 'show'])->name('test.show');
    Route::put('/test/{id}', [TestController::class, 'update'])->name('test.update');
    Route::delete('/test/{id}', [TestController::class, 'destroy'])->name('test.destroy');
});
