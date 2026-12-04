<?php

namespace App\Models;

use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class Usuario extends Authenticatable implements MustVerifyEmail
{
    use Notifiable;

    public $timestamps = false;

    protected $table = 'usuarios';

    protected $fillable = [
        'nombre',
        'correo',
        'password',
        'avatar',
        'banner'
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
        ];
    }

    // Laravel usa este método para generar el hash del enlace de verificación
    public function getEmailForVerification(): string
    {
        return $this->correo;
    }

    // Laravel usa este método para saber a qué dirección enviar el correo
    public function routeNotificationForMail($notification = null): string
    {
        return $this->correo;
    }
}
