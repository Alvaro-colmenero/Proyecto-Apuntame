
@session('content')
    <h1>Revisa tu correo</h1>
    <p>Te hemos enviado un enlace de verificación. Pulsa el botón del correo para continuar.</p>

    @if (session('mensaje'))
        <p>{{ session('mensaje') }}</p>
    @endif

    <form method="POST" action="{{ route('verification.send') }}">
        @csrf
        <button type="submit">Reenviar correo</button>
    </form>

    <form method="POST" action="{{ route('logout') }}">
        @csrf
        <button type="submit">Cerrar sesión</button>
    </form>
@endsession
