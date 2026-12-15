<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;

class PerfilController extends Controller
{

    public function index()
    {
        $usuarioPerfil = auth()->user();

        $contenidosPerfil = DB::table('biblioteca')
            ->join('contenidos', 'biblioteca.contenido_id', '=', 'contenidos.id')
            ->where('biblioteca.usuario_id', $usuarioPerfil->id)
            ->select(
                'contenidos.*',
                'biblioteca.estado',
                'biblioteca.notas',
                'biblioteca.puntuacion',
                'biblioteca.fecha_inicio',
                'biblioteca.fecha_fin',
                'biblioteca.favorito as favorito'
            )
            ->selectSub(function ($query) {
                $query->from('episodios')
                    ->join('temporadas', 'episodios.temporada_id', '=', 'temporadas.id')
                    ->whereColumn('temporadas.contenido_id', 'contenidos.id')
                    ->selectRaw('COUNT(*)');
            }, 'max_episodios')
            ->selectSub(function ($query) use ($usuarioPerfil) {
                $query->from('episodios_vistos')
                    ->join('episodios', 'episodios_vistos.episodio_id', '=', 'episodios.id')
                    ->join('temporadas', 'episodios.temporada_id', '=', 'temporadas.id')
                    ->whereColumn('temporadas.contenido_id', 'contenidos.id')
                    ->where('episodios_vistos.usuario_id', $usuarioPerfil->id)
                    ->selectRaw('COUNT(*)');
            }, 'episodios_vistos_usuario')
            ->orderByDesc('biblioteca.fecha_fin')
            ->orderByDesc('biblioteca.fecha_inicio')
            ->limit(12)
            ->get();



        $peliculasPerfil = $this->obtenerBibliotecaPorTipo(
            auth()->id(),
            'pelicula'
        );

        $seriesPerfil = $this->obtenerBibliotecaPorTipo(
            auth()->id(),
            'serie'
        );

        $favoritosPerfil = DB::table('biblioteca')
            ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
            ->where('biblioteca.usuario_id', $usuarioPerfil->id)
            ->where('biblioteca.favorito', 1)
            ->select(
                'contenidos.id',
                'contenidos.titulo',
                'contenidos.tipo',
                'contenidos.poster',
                'contenidos.fecha_estreno'
            )
            ->orderByDesc('contenidos.id')
            ->limit(6)
            ->get();

        $estadosBiblioteca = [
            'pendiente' => 'Pendientes',
            'viendo' => 'Viendo',
            'vista' => 'Vistas',
            'pausada' => 'Pausadas',
            'abandonada' => 'Abandonadas',
        ];


        // =========================================
        // ESTADÍSTICAS DE LA BIBLIOTECA
        // =========================================

        $estadisticas = [];

        // Cantidad de películas y series
        $estadisticas['total_peliculas'] = DB::table('biblioteca')
            ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
            ->where('biblioteca.usuario_id', $usuarioPerfil->id)
            ->where('contenidos.tipo', 'pelicula')
            ->count();

        $estadisticas['total_series'] = DB::table('biblioteca')
            ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
            ->where('biblioteca.usuario_id', $usuarioPerfil->id)
            ->where('contenidos.tipo', 'serie')
            ->count();

        $estadisticas['total_contenidos'] =
            $estadisticas['total_peliculas'] + $estadisticas['total_series'];

        // Episodios vistos
        $estadisticas['episodios_vistos'] = DB::table('episodios_vistos')
            ->where('usuario_id', $usuarioPerfil->id)
            ->count();

        // Películas finalizadas
        $estadisticas['peliculas_vistas'] = DB::table('biblioteca')
            ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
            ->where('biblioteca.usuario_id', $usuarioPerfil->id)
            ->where('contenidos.tipo', 'pelicula')
            ->where('biblioteca.estado', 'vista')
            ->count();

        // Series con algún episodio visto
        $estadisticas['series_empezadas'] = DB::table('episodios_vistos')
            ->join('episodios', 'episodios.id', '=', 'episodios_vistos.episodio_id')
            ->join('temporadas', 'temporadas.id', '=', 'episodios.temporada_id')
            ->join('contenidos', 'contenidos.id', '=', 'temporadas.contenido_id')
            ->where('episodios_vistos.usuario_id', $usuarioPerfil->id)
            ->distinct()
            ->count('contenidos.id');

        // Tiempo de visualización en minutos
        $minutosPeliculas = 0;

        // Comprobar si contenidos tiene una columna de duración.
        // Se presupone que su unidad es minutos.
        if (\Illuminate\Support\Facades\Schema::hasColumn('contenidos', 'duracion')) {
            $minutosPeliculas = (int) DB::table('biblioteca')
                ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
                ->where('biblioteca.usuario_id', $usuarioPerfil->id)
                ->where('contenidos.tipo', 'pelicula')
                ->where('biblioteca.estado', 'vista')
                ->sum('contenidos.duracion');
        }

        // Duración de los episodios vistos.
        // Se presupone que episodios.duracion está expresada en minutos.
        $minutosEpisodios = (int) DB::table('episodios_vistos')
            ->join('episodios', 'episodios.id', '=', 'episodios_vistos.episodio_id')
            ->where('episodios_vistos.usuario_id', $usuarioPerfil->id)
            ->sum('episodios.duracion');

        $estadisticas['minutos_vistos'] =
            $minutosPeliculas + $minutosEpisodios;

        $estadisticas['horas_vistas'] =
            round($estadisticas['minutos_vistos'] / 60, 1);

        $estadisticas['dias_vistos'] =
            round($estadisticas['minutos_vistos'] / 1440, 2);

        // Horas de películas vistas (cabecera del perfil)
        $estadisticas['horas_peliculas'] = round($minutosPeliculas / 60, 1);

        // Días de películas vistas (bloque de estadísticas del Inicio)
        $estadisticas['dias_peliculas'] = round($minutosPeliculas / 1440, 1);

        // Series marcadas como vistas
        $estadisticas['series_vistas'] = DB::table('biblioteca')
            ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
            ->where('biblioteca.usuario_id', $usuarioPerfil->id)
            ->where('contenidos.tipo', 'serie')
            ->where('biblioteca.estado', 'vista')
            ->count();

        // Nota media de lo que el usuario ha puntuado, por tipo.
        // Es null si todavía no ha puntuado nada de ese tipo.
        foreach (['pelicula' => 'peliculas', 'serie' => 'series'] as $tipo => $clave) {
            $media = DB::table('biblioteca')
                ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
                ->where('biblioteca.usuario_id', $usuarioPerfil->id)
                ->where('contenidos.tipo', $tipo)
                ->whereNotNull('biblioteca.puntuacion')
                ->avg('biblioteca.puntuacion');

            $estadisticas['nota_media_' . $clave] = $media !== null ? (float) $media : null;
        }

        // Barras de progreso con hitos (películas vistas y episodios vistos)
        $estadisticas['progreso_peliculas'] = $this->progresoConHitos(
            $estadisticas['peliculas_vistas'],
            [[10, 25, 50], [50, 100, 200], [200, 500, 1000]]
        );

        $estadisticas['progreso_series'] = $this->progresoConHitos(
            $estadisticas['episodios_vistos'],
            [[50, 100, 200], [200, 500, 1000], [1000, 3000, 5000]]
        );

        // Géneros más vistos: contenidos finalizados o series con episodios vistos
        $generosMasVistos = DB::table('biblioteca')
            ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
            ->join('contenidos_generos', 'contenidos_generos.contenido_id', '=', 'contenidos.id')
            ->join('generos', 'generos.id', '=', 'contenidos_generos.genero_id')
            ->where('biblioteca.usuario_id', $usuarioPerfil->id)
            ->where(function ($query) use ($usuarioPerfil) {
                $query->where(function ($q) {
                    $q->where('contenidos.tipo', 'pelicula')
                        ->where('biblioteca.estado', 'vista');
                })
                    ->orWhere(function ($q) use ($usuarioPerfil) {
                        $q->where('contenidos.tipo', 'serie')
                            ->whereExists(function ($subquery) use ($usuarioPerfil) {
                                $subquery->select(DB::raw(1))
                                    ->from('temporadas')
                                    ->join('episodios', 'episodios.temporada_id', '=', 'temporadas.id')
                                    ->join('episodios_vistos', 'episodios_vistos.episodio_id', '=', 'episodios.id')
                                    ->whereColumn('temporadas.contenido_id', 'contenidos.id')
                                    ->where('episodios_vistos.usuario_id', $usuarioPerfil->id);
                            });
                    });
            })
            ->select('generos.nombre', DB::raw('COUNT(DISTINCT contenidos.id) as total'))
            ->groupBy('generos.id', 'generos.nombre')
            ->orderByDesc('total')
            ->limit(8)
            ->get();

        // Estados de la biblioteca
        $estadisticas['estados'] = DB::table('biblioteca')
            ->where('usuario_id', $usuarioPerfil->id)
            ->select('estado', DB::raw('COUNT(*) as total'))
            ->groupBy('estado')
            ->get();

        $estadisticas['generos'] = $generosMasVistos;

        // Máximo para calcular los porcentajes de las barras
        $estadisticas['max_genero'] = max( 1,(int) $generosMasVistos->max('total')
        );

        // Actividad reciente del usuario
        $actividadPerfil = DB::table('actividad')
            ->join('contenidos', 'actividad.contenido_id', '=', 'contenidos.id')
            ->where('actividad.usuario_id', auth()->id())
            ->select(
                'actividad.id',
                'actividad.tipo',
                'actividad.valor_anterior',
                'actividad.valor_nuevo',
                'actividad.created_at',
                'contenidos.id as contenido_id',
                'contenidos.titulo',
                'contenidos.tipo as tipo_contenido',
                'contenidos.poster'
            )
            ->orderByDesc('actividad.created_at')
            ->limit(16)
            ->get();

        // =========================================
        // CALENDARIO DE ACTIVIDAD
        // Cada cambio guardado en `actividad` ilumina el día correspondiente.
        // Se muestran las últimas 26 semanas (columnas de lunes a domingo).
        // =========================================
        $semanasCalendario = 26;
        $hoy = now()->startOfDay();
        $inicioCalendario = $hoy->copy()->startOfWeek()->subWeeks($semanasCalendario - 1);
        $finCalendario = $hoy->copy()->endOfWeek()->startOfDay();

        $actividadPorDia = DB::table('actividad')
            ->where('usuario_id', $usuarioPerfil->id)
            ->where('created_at', '>=', $inicioCalendario)
            ->selectRaw('DATE(created_at) as fecha, COUNT(*) as total')
            ->groupByRaw('DATE(created_at)')
            ->pluck('total', 'fecha');

        $actividadCalendario = [];
        $totalCalendario = 0;

        for ($dia = $inicioCalendario->copy(); $dia->lte($finCalendario); $dia->addDay()) {
            $fecha = $dia->toDateString();
            $futuro = $dia->gt($hoy);
            $total = $futuro ? 0 : (int) ($actividadPorDia[$fecha] ?? 0);

            // Nivel de intensidad: 0 (nada) a 4 (máximo). A partir de 7 no sube más.
            $nivel = match (true) {
                $total === 0 => 0,
                $total === 1 => 1,
                $total <= 3 => 2,
                $total <= 6 => 3,
                default => 4,
            };

            $actividadCalendario[] = [
                'fecha' => $fecha,
                'etiqueta' => $dia->format('d/m/Y'),
                'total' => $total,
                'nivel' => $nivel,
                'futuro' => $futuro,
            ];

            $totalCalendario += $total;
        }

        // Los 5 géneros más vistos (para la barra comparativa del Inicio)
        $generosTop = $generosMasVistos->take(5)->values();

        // Máximo para calcular las barras de la pestaña Estadísticas
        $maxGenero = $estadisticas['max_genero'];

        // Favoritas de películas
        $favoritasPeliculas = DB::table('biblioteca')
            ->join('contenidos', 'biblioteca.contenido_id', '=', 'contenidos.id')
            ->where('biblioteca.usuario_id', auth()->id())
            ->where('biblioteca.favorito', 1)
            ->where('contenidos.tipo', 'pelicula')
            ->select('contenidos.id', 'contenidos.titulo', 'contenidos.poster', 'contenidos.fecha_estreno')
            ->orderByDesc('contenidos.id')
            ->limit(10)
            ->get();

        // Favoritas de series
        $favoritasSeries = DB::table('biblioteca')
            ->join('contenidos', 'biblioteca.contenido_id', '=', 'contenidos.id')
            ->where('biblioteca.usuario_id', auth()->id())
            ->where('biblioteca.favorito', 1)
            ->where('contenidos.tipo', 'serie')
            ->select('contenidos.id', 'contenidos.titulo', 'contenidos.poster', 'contenidos.fecha_estreno')
            ->orderByDesc('contenidos.id')
            ->limit(10)
            ->get();

        return view('perfil.index', [
            'usuarioPerfil' => $usuarioPerfil,
            'contenidosPerfil' => $contenidosPerfil,
            'generosPerfil' => collect(),
            'generosEstadisticas' => collect(),
            'peliculasPerfil' => $peliculasPerfil,
            'seriesPerfil' => $seriesPerfil,
            'favoritosPerfil' => $favoritosPerfil,
            'estadosBiblioteca' => $estadosBiblioteca,
            'estadisticas' => $estadisticas,
            'actividadPerfil' => $actividadPerfil,
            'actividadCalendario' => $actividadCalendario,
            'generosMasVistos' => $generosMasVistos,
            'maxGenero' => $maxGenero,
            'generosTop' => $generosTop,
            'totalCalendario' => $totalCalendario,
            'favoritasPeliculas' => $favoritasPeliculas,
            'favoritasSeries' => $favoritasSeries,
        ]);

    }


    public function actualizar(Request $request)
    {
        $usuario = $request->user();

        $request->validate([
            'avatar' => [
                'nullable',
                'image',
                'mimes:jpg,jpeg,png,webp',
                'max:2048',
            ],
            'banner' => [
                'nullable',
                'image',
                'mimes:jpg,jpeg,png,webp',
                'max:5120',
            ],
        ]);

        foreach (['avatar', 'banner'] as $campo) {
            if (!$request->hasFile($campo)) {
                continue;
            }

            $archivo = $request->file($campo);
            $carpeta = public_path("images/usuario/{$campo}");

            if (!File::isDirectory($carpeta)) {
                File::makeDirectory($carpeta, 0755, true);
            }

            // El ID del usuario será el nombre de la imagen.
            $nombreArchivo = $usuario->id . '.' . $archivo->extension();

            // Elimina la imagen anterior si tenía otra extensión.
            $rutaAnterior = $usuario->{$campo} ? public_path($usuario->{$campo}) : null;
            $rutaNueva = $carpeta . DIRECTORY_SEPARATOR . $nombreArchivo;

            if ($rutaAnterior && is_file($rutaAnterior) && realpath(dirname($rutaAnterior)) === realpath($carpeta) && realpath($rutaAnterior) !== realpath($rutaNueva)) {
                File::delete($rutaAnterior);
            }

            // Sobrescribe la imagen si ya existe.
            $archivo->move($carpeta, $nombreArchivo);

            // Guarda la ruta relativa en el VARCHAR existente.
            $usuario->{$campo} = "images/usuario/{$campo}/{$nombreArchivo}";
        }

        $usuario->save();

    }



    /**
     * Elige el primer nivel de hitos que el usuario todavía no ha superado
     * y calcula cuánto hay que rellenar la barra.
     */
    private function progresoConHitos(int $valor, array $niveles): array
    {
        $marcas = end($niveles);

        foreach ($niveles as $nivel) {
            if ($valor < end($nivel)) {
                $marcas = $nivel;
                break;
            }
        }

        $max = end($marcas);

        return [
            'valor' => $valor,
            'marcas' => $marcas,
            'max' => $max,
            'porcentaje' => min(100, round($valor / $max * 100, 1)),
        ];
    }

    private function obtenerBibliotecaPorTipo(int $usuarioId, string $tipo)
    {
        return DB::table('biblioteca')
            ->join('contenidos', 'contenidos.id', '=', 'biblioteca.contenido_id')
            ->where('biblioteca.usuario_id', $usuarioId)
            ->where('contenidos.tipo', $tipo)
            ->select(
                'contenidos.*',
                'biblioteca.estado as estado_usuario',
                'biblioteca.puntuacion',
                'biblioteca.fecha_inicio',
                'biblioteca.fecha_fin',
                'biblioteca.notas',
                'biblioteca.favorito as favorito'
            )

            // Total de episodios que tiene la serie
            ->selectSub(function ($query) {
                $query->from('temporadas')
                    ->join(
                        'episodios',
                        'episodios.temporada_id',
                        '=',
                        'temporadas.id'
                    )
                    ->whereColumn(
                        'temporadas.contenido_id',
                        'contenidos.id'
                    )
                    ->selectRaw('COUNT(episodios.id)');
            }, 'max_episodios')

            // Episodios que ha visto el usuario
            ->selectSub(function ($query) use ($usuarioId) {
                $query->from('temporadas')
                    ->join(
                        'episodios',
                        'episodios.temporada_id',
                        '=',
                        'temporadas.id'
                    )
                    ->join(
                        'episodios_vistos',
                        'episodios_vistos.episodio_id',
                        '=',
                        'episodios.id'
                    )
                    ->whereColumn(
                        'temporadas.contenido_id',
                        'contenidos.id'
                    )
                    ->where(
                        'episodios_vistos.usuario_id',
                        $usuarioId
                    )
                    ->selectRaw('COUNT(episodios_vistos.episodio_id)');
            }, 'episodios_vistos_usuario')

            // Géneros del contenido
            ->selectSub(function ($query) {
                $query->from('contenidos_generos')
                    ->join(
                        'generos',
                        'generos.id',
                        '=',
                        'contenidos_generos.genero_id'
                    )
                    ->whereColumn(
                        'contenidos_generos.contenido_id',
                        'contenidos.id'
                    )
                    ->selectRaw(
                        "GROUP_CONCAT(generos.nombre SEPARATOR '|')"
                    );
            }, 'generos')

            ->orderBy('contenidos.titulo')
            ->get()
            ->groupBy(function ($contenido) {
                $estadosValidos = [
                    'pendiente',
                    'viendo',
                    'vista',
                    'pausada',
                    'abandonada',
                ];

                return in_array(
                    $contenido->estado_usuario,
                    $estadosValidos,
                    true
                )
                    ? $contenido->estado_usuario
                    : 'pendiente';
            });
    }


}
