@extends('layouts.app')
@section('title', 'Mi perfil | Apuntame')
@include('biblioteca.modal')

@section('content')
    @php
        $usuarioPerfil = $usuarioPerfil ?? auth()->user();
        $nombrePerfil = $usuarioPerfil->nombre ?? 'Usuario';
        $contenidosPerfil = collect($contenidosPerfil ?? []);
        $actividadPerfil = collect($actividadPerfil ?? []);

        $totalBiblioteca = max(0, (int) $estadisticas['total_contenidos']);
        $totalPeliculas = (int) $estadisticas['total_peliculas'];
        $totalSeries = (int) $estadisticas['total_series'];
        $peliculasVistas = (int) $estadisticas['peliculas_vistas'];
        $episodiosVistos = (int) $estadisticas['episodios_vistos'];
        $porcentajePeliculas = $totalBiblioteca > 0 ? round(($totalPeliculas / $totalBiblioteca) * 100) : 0;

        $porcentajeSeries = $totalBiblioteca > 0 ? round(($totalSeries / $totalBiblioteca) * 100) : 0;

        $totalEstados = $estadisticas['estados']->sum('total');

        $nombresEstados = [
            'pendiente' => 'Pendientes',
            'viendo' => 'Viendo',
            'vista' => 'Vistas',
            'pausada' => 'Pausadas',
            'abandonada' => 'Abandonadas',
            ];

        $coloresEstados = [
            'pendiente' => '#e9b44c',
            'viendo' => '#6685e8',
            'vista' => '#35c99a',
            'pausada' => '#b17be8',
            'abandonada' => '#e56b75',
        ];

        $datosEstados = [];

        foreach ($nombresEstados as $clave => $nombre) {
                 $cantidad = (int) (
                 $estadisticas['estados']->firstWhere('estado', $clave)?->total ?? 0);

                 $datosEstados[] = [
                    'nombre' => $nombre,
                    'cantidad' => $cantidad,
                    'color' => $coloresEstados[$clave],
                    ];
                 }

        $circunferencia = 2 * pi() * 43;
        $longitudPeliculas = $totalBiblioteca > 0 ? ($totalPeliculas / $totalBiblioteca) * $circunferencia : 0;
        $longitudSeries = $totalBiblioteca > 0 ? ($totalSeries / $totalBiblioteca) * $circunferencia : 0;
        $offsetSeries = -$longitudPeliculas;
        $totalEstadosGrafico = max(1, $totalEstados);$offsetEstado = 0;
    @endphp

    <link rel="stylesheet" href="{{ asset('css/perfil.css') }}">

    <div class="perfil-pagina">

        {{-- PORTADA --}}
        <section class="perfil-portada">

            <div class="perfil-portada-fondo"
                 @if($usuarioPerfil?->banner)
                     style="background-image: url('{{ asset($usuarioPerfil->banner) }}')"
                @endif>
            </div>

            <div class="perfil-portada-degradado"></div>

            <div class="perfil-identidad">

                <div class="perfil-avatar-contenedor">
                    @if($usuarioPerfil?->avatar)
                        <img class="perfil-avatar" src="{{ asset($usuarioPerfil->avatar) }}" alt="Avatar de {{ $nombrePerfil }}">
                    @else
                        <div class="perfil-avatar perfil-avatar-placeholder">
                            {{ mb_strtoupper(mb_substr($nombrePerfil, 0, 1)) }}
                        </div>
                    @endif

                    <span class="perfil-avatar-estado"></span>
                </div>

                <div class="perfil-nombre">
                    <span class="perfil-etiqueta">MI PERFIL</span>
                    <h1>{{ $nombrePerfil }}</h1>
                    <p>Tu rincón personal para disfrutar del cine y las series.</p>
                </div>

                {{-- BOTÓN PARA ABRIR EL MODAL --}}
                <button class="perfil-accion" type="button" id="abrir-modal-perfil" aria-haspopup="dialog" aria-controls="modal-personalizacion">
                    <span>✎</span> Editar perfil
                </button>

                <a class="perfil-accion"
                   href="{{ route('contenidos.index') }}">
                    Explorar catálogo <span>→</span>
                </a>

            </div>
        </section>


        {{-- NAVEGACIÓN DEL PERFIL --}}
        <nav class="perfil-navegacion" aria-label="Secciones del perfil">
            <button type="button" class="perfil-tab activo"
                    data-seccion="inicio" aria-selected="true">
                <span>⌂</span> Inicio
            </button>

            <button type="button" class="perfil-tab"
                    data-seccion="peliculas" aria-selected="false">
                <span>▣</span> Películas
            </button>

            <button type="button" class="perfil-tab"
                    data-seccion="series" aria-selected="false">
                <span>▤</span> Series
            </button>

            <button type="button" class="perfil-tab"
                    data-seccion="estadisticas" aria-selected="false">
                <span>▥</span> Estadísticas
            </button>

            <button type="button" class="perfil-tab"
                    data-seccion="social" aria-selected="false">
                <span>♧</span> Social
            </button>
        </nav>


        {{-- MENSAJES --}}
        @if(session('success'))
            <div class="perfil-mensaje perfil-mensaje-ok">
                ✓ {{ session('success') }}
            </div>
        @endif

        @if($errors->any())
            <div class="perfil-mensaje perfil-mensaje-error">
                <strong>No se han podido guardar los cambios:</strong>
                <ul>
                    @foreach($errors->all() as $error)
                        <li>{{ $error }}</li>
                    @endforeach
                </ul>
            </div>
        @endif

        <div class="perfil-columnas">

            {{-- COLUMNA PRINCIPAL --}}

            {{-- COLUMNA PRINCIPAL: CONTENIDO INTERCAMBIABLE --}}
            <div class="perfil-principal">

                {{-- INICIO --}}
                <section class="perfil-vista" data-vista="inicio">

                    @php
                        // Ruta a la ficha (show) de un contenido. Si tu ruta se llama distinto, cámbiala SOLO aquí.
                        $rutaContenido = fn ($id) => route('contenidos.show', $id);

                        $frasesEstado = [
                            'pendiente' => 'Planea ver',
                            'viendo' => 'Está viendo',
                            'vista' => 'Completó',
                            'pausada' => 'Pausó',
                            'abandonada' => 'Abandonó',
                        ];

                        $coloresGeneros = ['#5fcf3a', '#18a8f0', '#9b59f0', '#f4709e', '#ee5a6b'];
                        $totalTopGeneros = max(1, (int) $generosTop->sum('total'));
                        $diasActivos = collect($actividadCalendario)->where('total', '>', 0)->count();

                        $bloquesEstadisticas = [
                            [
                                'clase' => 'peliculas',
                                'progreso' => $estadisticas['progreso_peliculas'],
                                'datos' => [
                                    ['valor' => number_format($estadisticas['peliculas_vistas'], 0, ',', '.'), 'texto' => 'Total vistas'],
                                    ['valor' => number_format($estadisticas['dias_peliculas'], 1, ',', '.'), 'texto' => 'Días vistos'],
                                    ['valor' => $estadisticas['nota_media_peliculas'] !== null ? number_format($estadisticas['nota_media_peliculas'], 1, ',', '.') : '—', 'texto' => 'Nota media'],
                                ],
                            ],
                            [
                                'clase' => 'series',
                                'progreso' => $estadisticas['progreso_series'],
                                'datos' => [
                                    ['valor' => number_format($estadisticas['series_vistas'], 0, ',', '.'), 'texto' => 'Total vistas'],
                                    ['valor' => number_format($estadisticas['episodios_vistos'], 0, ',', '.'), 'texto' => 'Capítulos vistos'],
                                    ['valor' => $estadisticas['nota_media_series'] !== null ? number_format($estadisticas['nota_media_series'], 1, ',', '.') : '—', 'texto' => 'Nota media'],
                                ],
                            ],
                        ];

                        $bloquesFavoritos = [
                            ['titulo' => 'Películas favoritas', 'lista' => $favoritasPeliculas, 'vacio' => 'Aún no has marcado películas como favoritas.'],
                            ['titulo' => 'Series favoritas', 'lista' => $favoritasSeries, 'vacio' => 'Aún no has marcado series como favoritas.'],
                        ];
                    @endphp

                    <div class="inicio-grid">

                        {{-- ================= COLUMNA IZQUIERDA ================= --}}
                        <div class="inicio-columna">

                            {{-- CALENDARIO DE ACTIVIDAD --}}
                            <section class="perfil-panel inicio-panel">
                                <div class="inicio-cabecera">
                                    <h3 class="inicio-titulo">Historial de actividad</h3>
                                    <span class="inicio-subtitulo">{{ $diasActivos }} {{ $diasActivos === 1 ? 'día activo' : 'días activos' }} · {{ $totalCalendario }} {{ $totalCalendario === 1 ? 'cambio' : 'cambios' }}</span>
                                </div>

                                <div class="inicio-calendario" role="img" aria-label="Calendario de tu actividad de los últimos seis meses">
                                    @foreach($actividadCalendario as $dia)
                                        <span class="inicio-dia nivel-{{ $dia['nivel'] }}{{ $dia['futuro'] ? ' futuro' : '' }}"
                                              @unless($dia['futuro']) title="{{ $dia['etiqueta'] }}: {{ $dia['total'] }} {{ $dia['total'] === 1 ? 'cambio' : 'cambios' }}" @endunless></span>
                                    @endforeach
                                </div>

                                <div class="inicio-leyenda-calendario">
                                    <span>Menos</span>
                                    <i class="inicio-dia nivel-0"></i>
                                    <i class="inicio-dia nivel-1"></i>
                                    <i class="inicio-dia nivel-2"></i>
                                    <i class="inicio-dia nivel-3"></i>
                                    <i class="inicio-dia nivel-4"></i>
                                    <span>Más</span>
                                </div>
                            </section>

                            {{-- RESUMEN DE GÉNEROS --}}
                            <section class="perfil-panel inicio-panel">
                                <h3 class="inicio-titulo">Resumen de géneros</h3>

                                @if($generosTop->isNotEmpty())
                                    <div class="inicio-generos-etiquetas" style="--columnas: {{ $generosTop->count() }}">
                                        @foreach($generosTop as $i => $genero)
                                            <div class="inicio-genero">
                                                <span class="inicio-genero-nombre" style="background: {{ $coloresGeneros[$i] }}" title="{{ $genero->nombre }}">{{ $genero->nombre }}</span>
                                                <span class="inicio-genero-cantidad">
                                                    <strong style="color: {{ $coloresGeneros[$i] }}">{{ $genero->total }}</strong>
                                                    {{ $genero->total === 1 ? 'contenido' : 'contenidos' }}
                                                </span>
                                            </div>
                                        @endforeach
                                    </div>

                                    <div class="inicio-generos-barra">
                                        @foreach($generosTop as $i => $genero)
                                            <span style="width: {{ round($genero->total / $totalTopGeneros * 100, 2) }}%; background: {{ $coloresGeneros[$i] }}" title="{{ $genero->nombre }}: {{ $genero->total }}"></span>
                                        @endforeach
                                    </div>
                                @else
                                    <p class="inicio-vacio">Todavía no hay contenidos vistos para comparar tus géneros.</p>
                                @endif
                            </section>

                            {{-- FAVORITOS (un bloque encima de otro) --}}
                            @foreach($bloquesFavoritos as $bloque)
                                <section class="perfil-panel inicio-panel">
                                    <h3 class="inicio-titulo">{{ $bloque['titulo'] }}</h3>

                                    @if($bloque['lista']->isNotEmpty())
                                        <div class="inicio-favoritos">
                                            @foreach($bloque['lista'] as $contenido)
                                                <a class="inicio-favorito" href="{{ $rutaContenido($contenido->id) }}" title="{{ $contenido->titulo }}">
                                                    @if($contenido->poster)
                                                        <img src="{{ asset($contenido->poster) }}" alt="Póster de {{ $contenido->titulo }}" loading="lazy">
                                                    @else
                                                        <span class="inicio-sin-poster">{{ $contenido->titulo }}</span>
                                                    @endif
                                                </a>
                                            @endforeach
                                        </div>
                                    @else
                                        <p class="inicio-vacio">{{ $bloque['vacio'] }}</p>
                                    @endif
                                </section>
                            @endforeach

                        </div>


                        {{-- ================= COLUMNA DERECHA ================= --}}
                        <div class="inicio-columna">

                            {{-- ESTADÍSTICAS: películas y series, una al lado de la otra --}}
                            <div class="inicio-estadisticas">
                                @foreach($bloquesEstadisticas as $bloque)
                                    @php
                                        $progreso = $bloque['progreso'];
                                        $ultimaMarca = count($progreso['marcas']) - 1;
                                    @endphp

                                    <section class="perfil-panel inicio-panel inicio-bloque {{ $bloque['clase'] }}">
                                        <div class="inicio-cifras">
                                            @foreach($bloque['datos'] as $dato)
                                                <div>
                                                    <strong>{{ $dato['valor'] }}</strong>
                                                    <span>{{ $dato['texto'] }}</span>
                                                </div>
                                            @endforeach
                                        </div>

                                        <div class="inicio-hitos">
                                            @foreach($progreso['marcas'] as $k => $marca)
                                                <span class="inicio-hito{{ $k === $ultimaMarca ? ' final' : '' }}" style="left: {{ round($marca / $progreso['max'] * 100, 2) }}%">{{ number_format($marca, 0, ',', '.') }}</span>
                                            @endforeach
                                        </div>

                                        <div class="inicio-barra" role="progressbar" aria-valuemin="0" aria-valuemax="{{ $progreso['max'] }}" aria-valuenow="{{ $progreso['valor'] }}">
                                            <div class="inicio-barra-relleno" style="width: {{ $progreso['porcentaje'] }}%"></div>
                                            @foreach($progreso['marcas'] as $marca)
                                                <i class="inicio-barra-marca" style="left: {{ round($marca / $progreso['max'] * 100, 2) }}%"></i>
                                            @endforeach
                                        </div>
                                    </section>
                                @endforeach
                            </div>

                            {{-- ACTIVIDAD RECIENTE (dos columnas) --}}
                            <section class="inicio-actividad-bloque">
                                <h3 class="inicio-titulo">Actividad reciente</h3>

                                @if($actividadPerfil->isNotEmpty())
                                    <div class="inicio-actividad-lista">
                                        @foreach($actividadPerfil as $actividad)
                                            @php
                                                $antes = $actividad->valor_anterior;
                                                $nuevo = $actividad->valor_nuevo;

                                                $frase = match ($actividad->tipo) {
                                                    'anadido', 'estado' => $frasesEstado[$nuevo] ?? 'Actualizó el estado de',
                                                    'episodios' => (int) $nuevo > (int) $antes
                                                        ? ((int) $nuevo - (int) $antes === 1
                                                            ? 'Vio el episodio ' . (int) $nuevo . ' de'
                                                            : 'Vio los episodios ' . ((int) $antes + 1) . ' - ' . (int) $nuevo . ' de')
                                                        : 'Ajustó a ' . (int) $nuevo . ' los episodios vistos de',
                                                    'puntuacion' => $nuevo !== null
                                                        ? 'Puntuó con ' . rtrim(rtrim(number_format((float) $nuevo, 1, ',', ''), '0'), ',') . '/10 a'
                                                        : 'Quitó la puntuación de',
                                                    'favorito' => (string) $nuevo === '1' ? 'Marcó como favorito a' : 'Quitó de favoritos a',
                                                    default => 'Actualizó',
                                                };

                                                $momento = \Carbon\Carbon::parse($actividad->created_at);
                                                $urlContenido = $rutaContenido($actividad->contenido_id);
                                            @endphp

                                            <article class="inicio-actividad">
                                                <a class="inicio-actividad-poster" href="{{ $urlContenido }}" tabindex="-1" aria-hidden="true">
                                                    @if($actividad->poster)
                                                        <img src="{{ asset($actividad->poster) }}" alt="" loading="lazy">
                                                    @else
                                                        <span class="inicio-sin-poster"></span>
                                                    @endif
                                                </a>

                                                <div class="inicio-actividad-cuerpo">
                                                    <p>{{ $frase }} <a href="{{ $urlContenido }}">{{ $actividad->titulo }}</a></p>
                                                    <time datetime="{{ $momento->toIso8601String() }}" title="{{ $momento->format('d/m/Y H:i') }}">{{ $momento->locale('es')->diffForHumans() }}</time>
                                                </div>
                                            </article>
                                        @endforeach
                                    </div>
                                @else
                                    <p class="inicio-vacio">Todavía no hay actividad. Actualiza algo de tu biblioteca y aparecerá aquí.</p>
                                @endif
                            </section>

                        </div>
                    </div>

                </section>


                {{-- PELÍCULAS --}}
                <section class="perfil-vista" data-vista="peliculas" hidden>
                    <section class="perfil-panel">

                        <div class="perfil-panel-titulo">
                            <div>
                                <span class="perfil-mini-etiqueta">TU COLECCIÓN</span>
                                <h2>Mis películas</h2>
                                <p>Organiza tu progreso personal.</p>
                            </div>

                        </div>

                        <div class="perfil-biblioteca-layout">
                            @include('biblioteca.filtros', [ 'tipo' => 'pelicula', 'contenidos' => $peliculasPerfil ])
                            <div class="perfil-biblioteca-resultados">
                                @if($peliculasPerfil->isNotEmpty())
                                    @foreach($estadosBiblioteca as $estado => $tituloEstado)
                                        @php
                                            $listaEstado = $peliculasPerfil->get($estado, collect());
                                        @endphp
                                        @if($listaEstado->isNotEmpty())
                                            <section class="perfil-fila-contenidos" data-grupo-estado="{{ $estado }}">
                                                <div class="titulo-seccion">
                                                    <h2>{{ $tituloEstado }}</h2>
                                                    <span>{{ $listaEstado->count() }} películas</span>
                                                </div>
                                                @include('contenidos._tarjetas', [ 'lista' => $listaEstado ])
                                            </section>
                                        @endif
                                    @endforeach
                                @else
                                    <div class="perfil-vacio">
                                        <p>Todavía no tienes películas en tu biblioteca.</p>
                                        <a href="{{ route('contenidos.index') }}" class="boton">
                                            Explorar películas
                                        </a>
                                    </div>
                                @endif
                                <p class="perfil-filtro-sin-resultados" hidden>
                                    No se encontraron películas con esos filtros.
                                </p>

                            </div>
                        </div>
                    </section>
                </section>


                {{-- SERIES --}}
                <section class="perfil-vista" data-vista="series" hidden>
                    <section class="perfil-panel">

                        <div class="perfil-panel-titulo">
                            <div>
                                <span class="perfil-mini-etiqueta">TU COLECCIÓN</span>
                                <h2>Mis series</h2>
                                <p>Sigue tus series.</p>
                            </div>
                        </div>

                        <div class="perfil-biblioteca-layout">
                            @include('biblioteca.filtros', [ 'tipo' => 'serie', 'contenidos' => $seriesPerfil ])
                            <div class="perfil-biblioteca-resultados">
                                @if($seriesPerfil->isNotEmpty())
                                    @foreach($estadosBiblioteca as $estado => $tituloEstado)
                                        @php
                                            $listaEstado = $seriesPerfil->get($estado, collect());
                                        @endphp
                                        @if($listaEstado->isNotEmpty())
                                            <section class="perfil-fila-contenidos" data-grupo-estado="{{ $estado }}">
                                                <div class="titulo-seccion">
                                                    <h2>{{ $tituloEstado }}</h2>
                                                    <span>{{ $listaEstado->count() }} series</span>
                                                </div>
                                                @include('contenidos._tarjetas', [ 'lista' => $listaEstado ])
                                            </section>
                                        @endif
                                    @endforeach
                                @else
                                    <div class="perfil-vacio">
                                        <p>Todavía no tienes series en tu biblioteca.</p>
                                        <a href="{{ route('contenidos.index') }}" class="boton">
                                            Explorar series
                                        </a>
                                    </div>
                                @endif
                                <p class="perfil-filtro-sin-resultados" hidden>
                                    No se encontraron series con esos filtros.
                                </p>
                            </div>
                        </div>
                    </section>
                </section>


                {{-- ESTADÍSTICAS --}}

                <section class="perfil-vista" data-vista="estadisticas" hidden>

                    <section>

                        <div class="perfil-panel-titulo">
                            <div>
                                <span class="perfil-mini-etiqueta">TUS NÚMEROS</span>
                                <h2>Mis estadísticas</h2>
                                <p>Descubre cuánto cine y televisión has disfrutado.</p>
                            </div>

                            <span class="perfil-panel-icono">▥</span>
                        </div>

                        <div class="estadisticas-resumen">

                            <article class="estadistica-tarjeta peliculas">
                                <span class="estadistica-tarjeta-icono">🎬</span>
                                <span>Películas en biblioteca</span>
                                <strong>{{ number_format($totalPeliculas, 0, ',', '.') }}</strong>
                                <small>Películas guardadas</small>
                            </article>

                            <article class="estadistica-tarjeta series">
                                <span class="estadistica-tarjeta-icono">📺</span>
                                <span>Series en biblioteca</span>
                                <strong>{{ number_format($totalSeries, 0, ',', '.') }}</strong>
                                <small>Series guardadas</small>
                            </article>

                            <article class="estadistica-tarjeta vistas">
                                <span class="estadistica-tarjeta-icono">🍿</span>
                                <span>Películas vistas</span>
                                <strong>{{ number_format($peliculasVistas, 0, ',', '.') }}</strong>
                                <small>Películas finalizadas</small>
                            </article>

                            <article class="estadistica-tarjeta episodios">
                                <span class="estadistica-tarjeta-icono">▶</span>
                                <span>Episodios vistos</span>
                                <strong>{{ number_format($episodiosVistos, 0, ',', '.') }}</strong>
                                <small>Registrados en tu biblioteca</small>
                            </article>

                        </div>

                        <section class="estadistica-bloque">

                            <div class="estadistica-titulo">
                                <h3>⏱ Tiempo de visualización</h3>
                                <p>Todo el tiempo que has dedicado al entretenimiento.</p>
                            </div>

                            <div class="estadistica-tiempo">

                                <div>
                                    <strong>
                                        {{ number_format($estadisticas['dias_vistos'], 2, ',', '.') }}
                                    </strong>
                                    <span>Días</span>
                                </div>

                                <div>
                                    <strong>
                                        {{ number_format($estadisticas['horas_vistas'], 1, ',', '.') }}
                                    </strong>
                                    <span>Horas</span>
                                </div>

                                <div>
                                    <strong>
                                        {{ number_format($estadisticas['minutos_vistos'], 0, ',', '.') }}
                                    </strong>
                                    <span>Minutos</span>
                                </div>

                            </div>

                        </section>

                        <section class="estadistica-bloque">

                            <div class="estadistica-titulo">
                                <h3>📊 Tu biblioteca visual</h3>
                                <p>Una visión general de tus contenidos.</p>
                            </div>

                            <div class="estadistica-graficos-grid">

                                <div class="estadistica-grafico-panel">
                                    <h4>Composición de tu biblioteca</h4>
                                    <p>Películas frente a series.</p>

                                    @if($totalBiblioteca > 0)

                                        <div class="estadistica-donut-contenedor">

                                            <div class="estadistica-donut">

                                                <svg viewBox="0 0 100 100" role="img" aria-label="Distribución de películas y series">

                                                    <circle class="estadistica-donut-circulo estadistica-donut-fondo" cx="50" cy="50" r="43"/>
                                                    <circle class="estadistica-donut-segmento" cx="50" cy="50" r="43" stroke="#e63963" stroke-dasharray="{{ $longitudPeliculas }} {{ $circunferencia }}" stroke-dashoffset="0"/>
                                                    <circle class="estadistica-donut-segmento" cx="50" cy="50" r="43" stroke="#6685e8" stroke-dasharray="{{ $longitudSeries }} {{ $circunferencia }}" stroke-dashoffset="{{ $offsetSeries }}"/>

                                                </svg>

                                                <div class="estadistica-donut-centro">
                                                    <strong>{{ $totalBiblioteca }}</strong>
                                                    <span>Contenidos</span>
                                                </div>

                                            </div>

                                            <div class="estadistica-leyenda">

                                                <div class="estadistica-leyenda-item">

                                                    <span class="estadistica-punto-color" style="background:#e63963"></span>
                                                    <div>
                                                        Películas
                                                        <strong>
                                                            {{ $totalPeliculas }}
                                                            ({{ $porcentajePeliculas }}%)
                                                        </strong>
                                                    </div>
                                                </div>
                                                <div class="estadistica-leyenda-item">
                                    <span class="estadistica-punto-color"
                                          style="background:#6685e8"></span>
                                                    <div>
                                                        Series
                                                        <strong>
                                                            {{ $totalSeries }}
                                                            ({{ $porcentajeSeries }}%)
                                                        </strong>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                    @else
                                        <p class="estadistica-vacia">
                                            Todavía no tienes contenidos en tu biblioteca.
                                        </p>
                                    @endif
                                </div>


                                {{-- GRÁFICO DE BARRAS --}}

                                <div class="estadistica-grafico-panel">
                                    <h4>Contenido guardado</h4>
                                    <p>Comparación por cantidad de contenidos.</p>
                                    <div class="estadistica-grafico-barras">
                                        <div class="estadistica-barra-item">
                                            <div class="estadistica-barra-info">
                                                <span>🎬 Películas</span>
                                                <strong>
                                                    {{ $totalPeliculas }}
                                                    ({{ $porcentajePeliculas }}%)
                                                </strong>
                                            </div>
                                            <div class="estadistica-barra-fondo">
                                                <div
                                                    class="estadistica-barra pelicula"
                                                    style="width: {{ $porcentajePeliculas }}%">
                                                </div>
                                            </div>
                                        </div>


                                        <div class="estadistica-barra-item">
                                            <div class="estadistica-barra-info">
                                                <span>📺 Series</span>
                                                <strong>
                                                    {{ $totalSeries }}
                                                    ({{ $porcentajeSeries }}%)
                                                </strong>
                                            </div>
                                            <div class="estadistica-barra-fondo">
                                                <div
                                                    class="estadistica-barra serie"
                                                    style="width: {{ $porcentajeSeries }}%">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </section>

                        <section class="estadistica-bloque">
                            <div class="estadistica-titulo">
                                <h3>💜 Tus géneros favoritos</h3>
                                <p>
                                    Géneros de películas vistas y series con episodios vistos.
                                </p>
                            </div>

                            @if($estadisticas['generos']->isNotEmpty())

                                <div class="estadistica-graficos-grid">

                                    {{-- BARRAS DE GÉNEROS --}}

                                    <div class="estadistica-grafico-panel">
                                        <h4>Distribución por género</h4>
                                        <p>Los géneros que más aparecen en tus contenidos vistos.</p>
                                        <div class="estadistica-generos">

                                            @foreach($estadisticas['generos'] as $genero)
                                                @php
                                                    $porcentajeGenero = $estadisticas['max_genero'] > 0 ? round(($genero->total / $estadisticas['max_genero']) * 100) : 0;
                                                @endphp

                                                <div class="estadistica-barra-item">
                                                    <div class="estadistica-barra-info">
                                                        <span>{{ $genero->nombre }}</span>
                                                        <strong>{{ $genero->total }} contenidos</strong>
                                                    </div>

                                                    <div class="estadistica-barra-fondo">
                                                        <div
                                                            class="estadistica-barra genero"
                                                            style="width: {{ $porcentajeGenero }}%">
                                                        </div>
                                                    </div>
                                                </div>

                                            @endforeach
                                        </div>
                                    </div>

                                    @php
                                        $generoFavorito = $estadisticas['generos']->first();
                                    @endphp

                                    <div class="estadistica-grafico-panel">

                                        <h4>Tu género más popular</h4>
                                        <p>El género que más has disfrutado.</p>
                                        <div class="estadistica-donut-contenedor">
                                            <div class="estadistica-donut">

                                                <svg viewBox="0 0 100 100">
                                                    <circle class="estadistica-donut-circulo estadistica-donut-fondo" cx="50" cy="50" r="43"/>
                                                    <circle class="estadistica-donut-segmento" cx="50" cy="50" r="43" stroke="#b17be8" stroke-dasharray="{{ ($generoFavorito->total / max(1, $estadisticas['generos']->sum('total'))) * $circunferencia }} {{ $circunferencia }}"/>

                                                </svg>

                                                <div class="estadistica-donut-centro">
                                                    <strong>{{ $generoFavorito->total }}</strong>
                                                    <span>Contenidos</span>
                                                </div>

                                            </div>
                                            <div class="estadistica-leyenda"><div class="estadistica-leyenda-item">
                                                    <span class="estadistica-punto-color" style="background:#b17be8"></span>

                                                    <div>
                                                        Tu favorito
                                                        <strong>{{ $generoFavorito->nombre }}</strong>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            @else

                                <p class="estadistica-vacia">
                                    Todavía no hay suficientes contenidos vistos para mostrar tus géneros.
                                </p>

                            @endif

                        </section>

                        <section class="estadistica-bloque">

                            <div class="estadistica-titulo">
                                <h3>📁 Estado de mi biblioteca</h3>
                                <p>Cómo tienes organizados tus contenidos.</p>
                            </div>

                            <div class="estadistica-graficos-grid">

                                {{-- GRÁFICO CIRCULAR DE ESTADOS --}}

                                <div class="estadistica-grafico-panel">
                                    <h4>Distribución de estados</h4>
                                    <p>Porcentaje de contenidos en cada situación.</p>

                                    @if($totalEstados > 0)

                                        <div class="estadistica-donut-contenedor">
                                            <div class="estadistica-donut">
                                                <svg viewBox="0 0 100 100">

                                                    <circle class="estadistica-donut-circulo estadistica-donut-fondo" cx="50" cy="50" r="43"/>

                                                    @foreach($datosEstados as $estado)

                                                        @php
                                                            $longitudEstado = ( $estado['cantidad'] / $totalEstadosGrafico ) * $circunferencia;
                                                        @endphp

                                                        @if($estado['cantidad'] > 0)

                                                            <circle class="estadistica-donut-segmento" cx="50" cy="50" r="43" stroke="{{ $estado['color'] }}" stroke-dasharray="{{ $longitudEstado }} {{ $circunferencia }}" stroke-dashoffset="{{ -$offsetEstado }}"/>

                                                        @endif

                                                        @php
                                                            $offsetEstado += $longitudEstado;
                                                        @endphp

                                                    @endforeach

                                                </svg>

                                                <div class="estadistica-donut-centro">
                                                    <strong>{{ $totalEstados }}</strong>
                                                    <span>Contenidos</span>
                                                </div>

                                            </div>

                                            <div class="estadistica-leyenda">
                                                @foreach($datosEstados as $estado)
                                                    <div class="estadistica-leyenda-item">

                                        <span
                                            class="estadistica-punto-color"
                                            style="background:{{ $estado['color'] }}">
                                        </span>
                                                        <div>
                                                            {{ $estado['nombre'] }}
                                                            <strong>
                                                                {{ $estado['cantidad'] }}
                                                            </strong>
                                                        </div>
                                                    </div>
                                                @endforeach
                                            </div>
                                        </div>

                                    @else
                                        <p class="estadistica-vacia">
                                            Todavía no tienes contenidos clasificados por estado.
                                        </p>
                                    @endif

                                </div>

                                <div class="estadistica-grafico-panel">
                                    <h4>Resumen de estados</h4>
                                    <p>Todos tus contenidos organizados.</p>
                                    <div class="estadistica-estados">
                                        @foreach($datosEstados as $estado)

                                            <div class="estadistica-estado">

                                                <span>{{ $estado['nombre'] }}</span>

                                                <strong>
                                                    {{ $estado['cantidad'] }}
                                                </strong>
                                            </div>
                                        @endforeach
                                    </div>
                                </div>
                            </div>
                        </section>
                    </section>
                </section>


                {{-- SOCIAL --}}
                <section class="perfil-vista" data-vista="social" hidden>

                    <section class="perfil-panel">
                        <div class="perfil-panel-titulo">
                            <div>
                                <span class="perfil-mini-etiqueta">COMUNIDAD</span>
                                <h2>Mi espacio social</h2>
                                <p>Muy pronto podrás conectar con otros amantes del cine y las series.</p>
                            </div>
                            <span class="perfil-panel-icono">♧</span>
                        </div>

                        <div class="perfil-vacio">
                            <p>Tu espacio social estará disponible próximamente.</p>
                        </div>
                    </section>

                </section>

            </div>

        </div>
    </div>

    {{-- MODAL DE PERSONALIZACIÓN DEL PERFIL --}}
    <div class="perfil-modal" id="modal-personalizacion" role="dialog" aria-modal="true" aria-labelledby="titulo-modal-perfil" aria-describedby="descripcion-modal-perfil" @if(!$errors->any()) hidden @endif>
        <div class="perfil-modal-fondo" data-cerrar-modal></div>
        <div class="perfil-modal-contenido" tabindex="-1">

            <div class="perfil-modal-cabecera">
                <div>
                    <span class="perfil-mini-etiqueta">PERSONALIZACIÓN</span>
                    <h2 id="titulo-modal-perfil">Tu perfil, a tu estilo</h2>
                    <p id="descripcion-modal-perfil">
                        Cambia tu foto y el fondo de tu portada.
                    </p>
                </div>

                <button type="button" class="perfil-modal-cerrar" aria-label="Cerrar ventana de edición" data-cerrar-modal>
                    &times;
                </button>
            </div>

            <div class="perfil-modal-cuerpo">

                <form action="{{ route('perfil.actualizar') }}" method="POST" enctype="multipart/form-data" class="perfil-form">
                    @csrf
                    @method('PUT')

                    {{-- AVATAR --}}
                    <div class="perfil-imagen-campo">
                        <div class="perfil-preview-avatar">

                            @if($usuarioPerfil?->avatar)
                                <img id="preview-avatar" src="{{ asset($usuarioPerfil->avatar) }}" alt="Vista previa del avatar">
                            @else
                                <div id="preview-avatar-placeholder">
                                    {{ mb_strtoupper(mb_substr($nombrePerfil, 0, 1)) }}
                                </div>

                                <img id="preview-avatar" src="" alt="Vista previa del avatar" hidden>
                            @endif

                        </div>

                        <div class="perfil-imagen-descripcion">
                            <label for="avatar">Foto de perfil</label>
                            <p>Tu imagen personal en Apuntame.</p>
                            <label class="perfil-boton-archivo" for="avatar">Elegir imagen</label>
                            <input id="avatar" class="perfil-input-archivo" type="file" name="avatar" accept="image/jpeg,image/png,image/webp">
                            <small>JPG, PNG o WEBP. Máximo 2 MB.</small>
                        </div>
                    </div>

                    {{-- BANNER --}}
                    <div class="perfil-banner-campo">

                        <div class="perfil-preview-banner" id="preview-banner" @if($usuarioPerfil?->banner)style="background-image:url('{{ asset($usuarioPerfil->banner) }}')"@endif>
                            <span>Vista previa de tu portada</span>
                        </div>

                        <label for="banner">Imagen de portada</label>
                        <p>Elige una imagen panorámica para personalizar tu perfil.</p>
                        <label class="perfil-boton-archivo" for="banner">Elegir banner</label>
                        <input id="banner" class="perfil-input-archivo" type="file" name="banner" accept="image/jpeg,image/png,image/webp">
                        <small>JPG, PNG o WEBP. Máximo 5 MB.</small>
                    </div>

                    {{-- BOTONES DEL MODAL --}}
                    <div class="perfil-form-acciones">
                        <button class="perfil-cancelar" type="button" data-cerrar-modal>Cancelar</button>
                        <button class="perfil-guardar" type="submit">Guardar cambios →</button>
                    </div>

                </form>

            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function () {

            const modal = document.getElementById('modal-personalizacion');
            const botonAbrir = document.getElementById('abrir-modal-perfil');
            const botonCerrar = modal.querySelector('.perfil-modal-cerrar');
            const contenidoModal = modal.querySelector('.perfil-modal-contenido');
            const controlesCerrar = modal.querySelectorAll('[data-cerrar-modal]');

            const avatarInput = document.getElementById('avatar');
            const avatarPreview = document.getElementById('preview-avatar');
            const avatarPlaceholder = document.getElementById('preview-avatar-placeholder');

            const bannerInput = document.getElementById('banner');
            const bannerPreview = document.getElementById('preview-banner');

            let elementoAnterior = null;

            // Abrir modal
            function abrirModal() {
                if (!modal.hidden) {
                    return;
                }

                elementoAnterior = document.activeElement;
                modal.hidden = false;
                document.body.style.overflow = 'hidden';
                botonCerrar.focus();
            }

            // Cerrar modal
            function cerrarModal() {
                if (modal.hidden) {
                    return;
                }

                modal.hidden = true;
                document.body.style.overflow = '';

                if (elementoAnterior) {
                    elementoAnterior.focus();
                }
            }

            botonAbrir.addEventListener('click', abrirModal);

            controlesCerrar.forEach(function (control) {
                control.addEventListener('click', cerrarModal);
            });

            // Cerrar al pulsar Escape
            document.addEventListener('keydown', function (event) {
                if (event.key === 'Escape' && !modal.hidden) {
                    cerrarModal();
                }
            });

            // Mantener el foco dentro del modal mientras esté abierto
            modal.addEventListener('keydown', function (event) {
                if (event.key !== 'Tab' || modal.hidden) {
                    return;
                }

                const elementos = modal.querySelectorAll(
                    'button:not([disabled]), input:not([disabled]), ' +
                    'a[href], [tabindex]:not([tabindex="-1"])'
                );

                const visibles = Array.from(elementos).filter(function (elemento) {
                    return elemento.getClientRects().length > 0;
                });

                if (visibles.length === 0) {
                    event.preventDefault();
                    contenidoModal.focus();
                    return;
                }

                const primero = visibles[0];
                const ultimo = visibles[visibles.length - 1];

                if (event.shiftKey && document.activeElement === primero) {
                    event.preventDefault();
                    ultimo.focus();
                } else if (
                    !event.shiftKey &&
                    document.activeElement === ultimo
                ) {
                    event.preventDefault();
                    primero.focus();
                }
            });

            // Vista previa de imágenes seleccionadas
            function previewImage(input, callback) {
                input.addEventListener('change', function () {
                    const file = this.files && this.files[0];

                    if (!file || !file.type.startsWith('image/')) {
                        return;
                    }

                    const reader = new FileReader();

                    reader.onload = function (event) {callback(event.target.result);};

                    reader.readAsDataURL(file);
                });
            }

            previewImage(avatarInput, function (src) {
                avatarPreview.src = src;
                avatarPreview.hidden = false;
                if (avatarPlaceholder) {avatarPlaceholder.hidden = true;}
            });

            previewImage(bannerInput, function (src) {bannerPreview.style.backgroundImage = 'url("' + src + '")';});

            // Si Laravel devuelve errores de validación,
            // el modal permanece abierto automáticamente.
            @if($errors->any())
            abrirModal();
            @endif

            // Navegación entre las secciones del perfil
            const pestañasPerfil = document.querySelectorAll('.perfil-tab');
            const vistasPerfil = document.querySelectorAll('.perfil-vista');

            function mostrarSeccionPerfil(seccion) {
                const vistaDestino = Array.from(vistasPerfil).find(function (vista) {
                    return vista.dataset.vista === seccion;
                });

                if (!vistaDestino) {return;}

                // Cambiar contenido visible
                vistasPerfil.forEach(function (vista) {
                    vista.hidden = vista !== vistaDestino;
                });

                // Actualizar pestañas
                pestañasPerfil.forEach(function (pestana) {
                    const activa = pestana.dataset.seccion === seccion;

                    pestana.classList.toggle('activo', activa);
                    pestana.setAttribute('aria-selected', String(activa));
                });
            }

            pestañasPerfil.forEach(function (pestana) {
                pestana.addEventListener('click', function () {
                    mostrarSeccionPerfil(pestana.dataset.seccion);
                });
            });

            // Mostrar Inicio al cargar la página
            mostrarSeccionPerfil('inicio');

        });

        document.querySelectorAll('[data-filtros-biblioteca]').forEach(filtros => {

            const tipo = filtros.dataset.filtrosBiblioteca;
            const vista = document.querySelector(`.perfil-vista[data-vista="${tipo === 'pelicula' ? 'peliculas' : 'series'}"]`);

            if (!vista) return;
            const buscador = filtros.querySelector('[data-filtro-busqueda]');
            const estados = filtros.querySelectorAll('[data-filtro-estado]');
            const generos = filtros.querySelectorAll('[data-filtro-genero]');
            const limpiar = filtros.querySelector('[data-limpiar-filtros]');
            const tarjetas = vista.querySelectorAll('.tarjeta');
            const mensajeVacio = vista.querySelector('.perfil-filtro-sin-resultados');

            function aplicarFiltros() {

                const texto = buscador.value.trim().toLocaleLowerCase('es');
                const estadoSeleccionado = filtros.querySelector('[data-filtro-estado]:checked').value;
                const generosSeleccionados = Array.from(generos).filter(g => g.checked).map(g => g.value.toLocaleLowerCase('es'));

                let resultados = 0;

                tarjetas.forEach(tarjeta => {

                    const titulo = (tarjeta.dataset.contenidoTitulo || '').toLocaleLowerCase('es');
                    const estado = tarjeta.dataset.contenidoEstado;

                    const listaGeneros = (tarjeta.dataset.contenidoGeneros || '')
                        .split('|')
                        .map(g => g.trim().toLocaleLowerCase('es'));

                    const coincideTexto = titulo.includes(texto);
                    const coincideEstado = estadoSeleccionado === 'todos' || estado === estadoSeleccionado;
                    const coincideGenero = generosSeleccionados.length === 0 || generosSeleccionados.every(g => listaGeneros.includes(g));
                    const mostrar = coincideTexto && coincideEstado && coincideGenero;

                    tarjeta.hidden = !mostrar;
                    if (mostrar) resultados++;

                });

                vista.querySelectorAll('.perfil-fila-contenidos').forEach(grupo => {

                    const tarjetasVisibles = grupo.querySelectorAll('.tarjeta:not([hidden])');
                    grupo.hidden = tarjetasVisibles.length === 0;

                });

                mensajeVacio.hidden = resultados > 0;
            }

            buscador.addEventListener('input', aplicarFiltros);
            estados.forEach(input => {input.addEventListener('change', aplicarFiltros);});
            generos.forEach(input => {input.addEventListener('change', aplicarFiltros);});

            limpiar.addEventListener('click', () => {

                buscador.value = '';
                estados.forEach(input => {input.checked = input.value === 'todos';});
                generos.forEach(input => {input.checked = false;});

                aplicarFiltros();
            });

        });


    </script>
@endsection
