<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\PerfilController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ContenidoController;
use App\Http\Controllers\BibliotecaController;

use Illuminate\Foundation\Auth\EmailVerificationRequest;
use Illuminate\Http\Request;

// CONTENIDOS
Route::get('/', [ContenidoController::class, 'index'])->name('contenidos.index');
Route::get('/contenidos/{contenido}', [ContenidoController::class, 'show'])->name('contenidos.show');

// REGISTRO
Route::post('/logout', [AuthController::class, 'logout'])->middleware('auth')->name('logout');
Route::middleware('guest')->group(function () {
    Route::get('/registro', [AuthController::class, 'mostrarRegistro'])->name('registro');
    Route::post('/registro', [AuthController::class, 'registrar'])->name('registro.guardar');
    Route::get('/login', [AuthController::class, 'mostrarLogin'])->name('login');
    Route::post('/login', [AuthController::class, 'login'])->name('login.autenticar');
});

// VERIFICACIÓN DE CORREO
Route::middleware('auth')->group(function () {
    Route::get('/email/verify', fn () => view('auth.verify-email'))
        ->name('verification.notice');

    Route::get('/email/verify/{id}/{hash}', function (EmailVerificationRequest $request) {
        $request->fulfill();
        return redirect()->route('perfil.index');
    })->middleware('signed')->name('verification.verify');

    Route::post('/email/verification-notification', function (Request $request) {
        $request->user()->sendEmailVerificationNotification();
        return back()->with('mensaje', 'Te hemos reenviado el enlace de verificación.');
    })->middleware('throttle:6,1')->name('verification.send');
});

// PERFIL Y BIBLIOTECA
Route::get('/biblioteca', [BibliotecaController::class, 'index'])->name('biblioteca.index');
Route::post('/biblioteca', [BibliotecaController::class, 'guardar'])
    ->middleware(['auth', 'verified'])
    ->name('biblioteca.guardar');

Route::middleware(['auth', 'verified'])->group(function () {
    Route::get('/perfil', [PerfilController::class, 'index'])->name('perfil.index');
    Route::put('/perfil', [PerfilController::class, 'actualizar'])->name('perfil.actualizar');
});
