
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>@yield('title', 'MiCineSeries')</title>

    <link rel="stylesheet" href="{{ asset('css/app.css') }}">
    <link rel="stylesheet" href="{{ asset('css/navegacion.css') }}">
</head>

<body>

<header>
    <div class="auth-nav">
        @guest
            <a class="nav-auth-link" href="{{ route('login') }}">
                Iniciar sesión
            </a>

            <a class="nav-auth-link nav-auth-primary" href="{{ route('registro') }}">
                Crear cuenta
            </a>
        @else
            <a class="nav-auth-link" href="{{ route('perfil.index') }}">
                Mi perfil
            </a>

            <form class="nav-logout-form" method="POST" action="{{ route('logout') }}">
                @csrf
                <button class="nav-auth-link nav-logout-button" type="submit">
                    Cerrar sesión
                </button>
            </form>
        @endguest
    </div>

    <a class="logo" href="{{ route('contenidos.index') }}">
        <span>Apuntame</span>
    </a>

    <nav class="main-nav">

        <a href="{{ url('/social') }}">
            Social
        </a>

        <a href="{{ route('contenidos.index') }}">
            Inicio
        </a>

        <details class="nav-contenidos">
            <summary>
                Contenidos

                <svg viewBox="0 0 24 24" aria-hidden="true">
                    <path d="m6 9 6 6 6-6"/>
                </svg>
            </summary>

            <div class="nav-contenidos-menu">
                <a href="{{ route('contenidos.index', ['tipo' => 'pelicula']) }}">
                    <svg viewBox="0 0 24 24" aria-hidden="true">
                        <rect x="3" y="5" width="18" height="14" rx="2"/>
                        <path d="M7 5v14M17 5v14M3 9h4m-4 6h4m10-6h4m-4 6h4"/>
                    </svg>
                    Películas
                </a>

                <a href="{{ route('contenidos.index', ['tipo' => 'serie']) }}">
                    <svg viewBox="0 0 24 24" aria-hidden="true">
                        <rect x="3" y="4" width="18" height="16" rx="2"/>
                        <path d="m10 9 5 3-5 3z"/>
                    </svg>
                    Series
                </a>
            </div>
        </details>

    </nav>
</header>

<main>
    @yield('content')
</main>

</body>
</html>
