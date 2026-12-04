<?php

namespace App\Http\Controllers;

use App\Models\Usuario;
use Illuminate\Auth\Events\Registered;   // <- NUEVO
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rules\Password;

class AuthController extends Controller
{
    public function mostrarRegistro()
    {
        return view('auth.registro');
    }

    public function registrar(Request $request)
    {
        $datos = $request->validate([
            'nombre' => ['required', 'string', 'max:100'],
            'correo' => ['required', 'email', 'max:255', 'unique:usuarios,email'],
            'password' => ['required', 'confirmed', Password::min(8)],
        ]);

        $usuario = Usuario::create([
            'nombre' => $datos['nombre'],
            'correo' => mb_strtolower($datos['correo']),
            'password' => Hash::make($datos['password']),
        ]);

        event(new Registered($usuario));   // <- NUEVO: envía el correo con el botón

        Auth::login($usuario);
        $request->session()->regenerate();

        return redirect()->route('verification.notice');   // <- CAMBIADO (antes: perfil.index)
    }

    public function mostrarLogin()
    {
        return view('auth.login');
    }

    public function login(Request $request)
    {
        $datos = $request->validate([
            'correo' => ['required', 'email'],
            'password' => ['required', 'string'],
        ]);

        $credenciales = [
            'correo' => mb_strtolower($datos['correo']),
            'password' => $datos['password'],
        ];

        if (Auth::attempt($credenciales)) {
            $request->session()->regenerate();

            return redirect()->intended(route('perfil.index'));
        }

        return back()
            ->withErrors(['correo' => 'El correo o la contraseña no son correctos.'])
            ->onlyInput('correo');
    }

    public function logout(Request $request)
    {
        Auth::logout();

        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('contenidos.index');
    }
}
