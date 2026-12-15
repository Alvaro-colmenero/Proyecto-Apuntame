<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class BibliotecaController extends Controller
{

    public function index()
    {
        $contenidos = DB::table('biblioteca')
            ->join('contenidos', 'biblioteca.contenido_id', '=', 'contenidos.id')
            ->where('biblioteca.usuario_id', auth()->id())
            ->select(
                'contenidos.*',
                'biblioteca.estado',
                'biblioteca.puntuacion',
                'biblioteca.fecha_inicio',
                'biblioteca.fecha_fin',
                'biblioteca.notas',
                'biblioteca.favorito'
            )
            ->selectSub(function ($query) {
                $query->from('temporadas')
                    ->join('episodios', 'episodios.temporada_id', '=', 'temporadas.id')
                    ->whereColumn('temporadas.contenido_id', 'contenidos.id')
                    ->selectRaw('COUNT(episodios.id)');
            }, 'max_episodios')
            ->selectSub(function ($query) {
                $query->from('temporadas')
                    ->join('episodios', 'episodios.temporada_id', '=', 'temporadas.id')
                    ->join('episodios_vistos', 'episodios_vistos.episodio_id', '=', 'episodios.id')
                    ->whereColumn('temporadas.contenido_id', 'contenidos.id')
                    ->where('episodios_vistos.usuario_id', auth()->id())
                    ->selectRaw('COUNT(episodios_vistos.episodio_id)');
            }, 'episodios_vistos_usuario')
            ->get();

        return view('perfil.index', [
            'contenidos' => $contenidos
        ]);
    }

    public function guardar(Request $request)
    {
        // Validar los datos generales del formulario
        $datos = $request->validate([
            'contenido_id' => ['required', 'integer', 'exists:contenidos,id'],
            'estado' => ['required', 'in:pendiente,viendo,vista,pausada,abandonada'],
            'puntuacion' => ['nullable', 'numeric', 'min:0', 'max:10'],
            'fecha_inicio' => ['nullable', 'date'],
            'fecha_fin' => ['nullable', 'date', 'after_or_equal:fecha_inicio'],
            'notas' => ['nullable', 'string', 'max:5000'],
            'favorito' => ['required', 'boolean'],
        ]);

        // Obtener el contenido
        $contenido = DB::table('contenidos')
            ->where('id', $datos['contenido_id'])
            ->first();

        // Las películas no pueden estar en estado "viendo"
        if ($contenido->tipo === 'pelicula' && $datos['estado'] === 'viendo') {
            return back()
                ->withErrors([
                    'estado' => 'Una película no puede tener el estado Viendo.',
                ])
                ->withInput();
        }

        // Inicializar las variables de episodios
        $episodios = collect();
        $numeroEpisodiosVistos = 0;

        // Si es una serie, obtener y validar sus episodios
        if ($contenido->tipo === 'serie') {

            $episodios = DB::table('episodios')
                ->join(
                    'temporadas',
                    'episodios.temporada_id',
                    '=',
                    'temporadas.id'
                )
                ->where('temporadas.contenido_id', $contenido->id)
                ->orderBy('temporadas.numero')
                ->orderBy('episodios.numero')
                ->select('episodios.id')
                ->pluck('episodios.id');

            $totalEpisodios = $episodios->count();

            // Validar el número de episodios vistos
            $datosEpisodios = $request->validate([
                'episodios_vistos' => [
                    'required',
                    'integer',
                    'min:0',
                    'max:' . $totalEpisodios,
                ],
            ]);

            $numeroEpisodiosVistos = (int) $datosEpisodios['episodios_vistos'];

        } else {

            // Las películas no pueden recibir episodios vistos
            if ($request->exists('episodios_vistos')) {
                return back()
                    ->withErrors([
                        'episodios_vistos' => 'Solo puedes indicar episodios vistos en las series.',
                    ])
                    ->withInput();
            }
        }

        // Guardar todo dentro de una transacción
        DB::transaction(function () use (
            $request,
            $datos,
            $contenido,
            $episodios,
            $numeroEpisodiosVistos
        ) {

            $usuarioId = $request->user()->id;
            $favorito = (int) $request->boolean('favorito');

            // Estado de la biblioteca ANTES de guardar (null si es nuevo).
            // Sirve para saber qué ha cambiado y registrarlo en la actividad.
            $anterior = DB::table('biblioteca')
                ->where('usuario_id', $usuarioId)
                ->where('contenido_id', $contenido->id)
                ->lockForUpdate()
                ->first();

            // Guardar o actualizar el contenido en la biblioteca
            DB::table('biblioteca')->updateOrInsert(
                [
                    'usuario_id' => $usuarioId,
                    'contenido_id' => $contenido->id,
                ],
                [
                    'estado' => $datos['estado'],
                    'puntuacion' => $datos['puntuacion'] ?? null,
                    'fecha_inicio' => $datos['fecha_inicio'] ?? null,
                    'fecha_fin' => $datos['fecha_fin'] ?? null,
                    'notas' => $datos['notas'] ?? null,
                    'favorito' => $favorito,
                ]
            );

            // Actualizar episodios vistos si es una serie
            $episodiosAntes = 0;
            $episodiosDespues = 0;

            if ($contenido->tipo === 'serie') {

                // Episodios que el usuario ya tenía marcados en esta serie
                $vistosActuales = $episodios->isEmpty()
                    ? collect()
                    : DB::table('episodios_vistos')
                        ->where('usuario_id', $usuarioId)
                        ->whereIn('episodio_id', $episodios)
                        ->pluck('episodio_id');

                // Los primeros N episodios de la serie
                $objetivo = $episodios->take($numeroEpisodiosVistos);

                // Solo se borran los que sobran y solo se insertan los que
                // faltan. Así los episodios que ya estaban vistos conservan
                // su fecha_visto original (la necesita el calendario).
                $sobran = $vistosActuales->diff($objetivo);
                $faltan = $objetivo->diff($vistosActuales);

                if ($sobran->isNotEmpty()) {
                    DB::table('episodios_vistos')
                        ->where('usuario_id', $usuarioId)
                        ->whereIn('episodio_id', $sobran->values())
                        ->delete();
                }

                if ($faltan->isNotEmpty()) {
                    $registros = [];

                    foreach ($faltan as $episodioId) {
                        $registros[] = [
                            'usuario_id' => $usuarioId,
                            'episodio_id' => $episodioId,
                            'fecha_visto' => now(),
                        ];
                    }

                    DB::table('episodios_vistos')->insert($registros);
                }

                $episodiosAntes = $vistosActuales->count();
                $episodiosDespues = $objetivo->count();
            }

            // Registrar en la actividad todo lo que ha cambiado
            $this->registrarActividad(
                $usuarioId,
                $contenido->id,
                $anterior,
                [
                    'estado' => $datos['estado'],
                    'puntuacion' => $datos['puntuacion'] ?? null,
                    'favorito' => $favorito,
                ],
                $episodiosAntes,
                $episodiosDespues
            );
        });

        return back()->with(
            'success',
            'Tu biblioteca se ha actualizado.'
        );
    }

    /**
     * Guarda una fila en `actividad` por cada cambio real.
     * Si el usuario pulsa Guardar sin cambiar nada, no se registra nada.
     */
    private function registrarActividad(
        int $usuarioId,
        int $contenidoId,
        ?object $anterior,
        array $nuevo,
        int $episodiosAntes,
        int $episodiosDespues
    ): void {
        $ahora = now();
        $eventos = [];

        $agregar = function (string $tipo, $antes, $despues) use (
            &$eventos,
            $usuarioId,
            $contenidoId,
            $ahora
        ) {
            $eventos[] = [
                'usuario_id' => $usuarioId,
                'contenido_id' => $contenidoId,
                'tipo' => $tipo,
                'valor_anterior' => $antes === null ? null : (string) $antes,
                'valor_nuevo' => $despues === null ? null : (string) $despues,
                'created_at' => $ahora,
            ];
        };

        // Valores de partida (si el contenido es nuevo en la biblioteca)
        $puntuacionAntes = $anterior && $anterior->puntuacion !== null
            ? (float) $anterior->puntuacion
            : null;
        $puntuacionDespues = $nuevo['puntuacion'] !== null
            ? (float) $nuevo['puntuacion']
            : null;
        $favoritoAntes = $anterior ? (int) $anterior->favorito : 0;

        // 1. Alta en la biblioteca o cambio de estado
        if ($anterior === null) {
            $agregar('anadido', null, $nuevo['estado']);
        } elseif ($anterior->estado !== $nuevo['estado']) {
            $agregar('estado', $anterior->estado, $nuevo['estado']);
        }

        // 2. Episodios vistos
        if ($episodiosAntes !== $episodiosDespues) {
            $agregar('episodios', $episodiosAntes, $episodiosDespues);
        }

        // 3. Puntuación
        if ($puntuacionAntes !== $puntuacionDespues) {
            $agregar('puntuacion', $puntuacionAntes, $puntuacionDespues);
        }

        // 4. Favorito
        if ($favoritoAntes !== $nuevo['favorito']) {
            $agregar('favorito', $favoritoAntes, $nuevo['favorito']);
        }

        if (!empty($eventos)) {
            DB::table('actividad')->insert($eventos);
        }
    }
}
