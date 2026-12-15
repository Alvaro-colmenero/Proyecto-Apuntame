-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 15-12-2026 a las 10:35:12
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `cine_series`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `actividad`
--

CREATE TABLE `actividad` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `contenido_id` int(11) NOT NULL,
  `tipo` enum('anadido','estado','episodios','puntuacion','favorito') NOT NULL,
  `valor_anterior` varchar(30) DEFAULT NULL,
  `valor_nuevo` varchar(30) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `actividad`
--

INSERT INTO `actividad` (`id`, `usuario_id`, `contenido_id`, `tipo`, `valor_anterior`, `valor_nuevo`, `created_at`) VALUES
(1, 5, 4, 'puntuacion', NULL, '5', '2026-12-15 08:02:41'),
(2, 5, 37, 'puntuacion', NULL, '6', '2026-12-15 08:48:06'),
(3, 5, 52, 'favorito', '0', '1', '2026-12-15 09:19:00'),
(4, 5, 52, 'estado', 'pendiente', 'vista', '2026-12-15 09:19:20'),
(5, 5, 47, 'puntuacion', NULL, '7', '2026-12-15 09:21:26'),
(6, 5, 47, 'favorito', '0', '1', '2026-12-15 09:21:26'),
(7, 5, 36, 'estado', 'pendiente', 'vista', '2026-12-15 09:21:39'),
(8, 5, 36, 'puntuacion', NULL, '5', '2026-12-15 09:21:39'),
(9, 5, 36, 'favorito', '0', '1', '2026-12-15 09:21:39'),
(10, 5, 21, 'estado', 'abandonada', 'vista', '2026-12-15 09:21:56'),
(11, 5, 21, 'puntuacion', NULL, '4', '2026-12-15 09:21:56'),
(12, 5, 21, 'favorito', '0', '1', '2026-12-15 09:21:56'),
(13, 5, 75, 'anadido', NULL, 'viendo', '2026-12-15 09:22:29'),
(14, 5, 75, 'puntuacion', NULL, '6', '2026-12-15 09:22:29'),
(15, 5, 8, 'anadido', NULL, 'pausada', '2026-12-15 09:22:46'),
(16, 5, 8, 'puntuacion', NULL, '1', '2026-12-15 09:22:46'),
(17, 5, 71, 'anadido', NULL, 'viendo', '2026-12-15 09:22:55'),
(18, 5, 71, 'puntuacion', NULL, '4', '2026-12-15 09:22:55'),
(19, 5, 71, 'favorito', '0', '1', '2026-12-15 09:22:55'),
(20, 5, 7, 'anadido', NULL, 'vista', '2026-12-15 09:23:06'),
(21, 5, 7, 'puntuacion', NULL, '8', '2026-12-15 09:23:06'),
(22, 5, 74, 'anadido', NULL, 'pendiente', '2026-12-15 09:27:13'),
(23, 5, 74, 'puntuacion', NULL, '5', '2026-12-15 09:27:13'),
(24, 5, 74, 'favorito', '0', '1', '2026-12-15 09:27:13'),
(25, 5, 32, 'anadido', NULL, 'pendiente', '2026-12-15 09:27:20'),
(26, 5, 32, 'puntuacion', NULL, '5', '2026-12-15 09:27:20'),
(27, 5, 32, 'favorito', '0', '1', '2026-12-15 09:27:20'),
(28, 5, 31, 'anadido', NULL, 'viendo', '2026-12-15 09:27:26'),
(29, 5, 31, 'puntuacion', NULL, '5', '2026-12-15 09:27:26'),
(30, 5, 31, 'estado', 'viendo', 'pendiente', '2026-12-15 09:27:31'),
(31, 5, 31, 'favorito', '0', '1', '2026-12-15 09:27:31');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `amistades`
--

CREATE TABLE `amistades` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `amigo_id` int(11) NOT NULL,
  `estado` enum('pendiente','aceptada','rechazada') NOT NULL DEFAULT 'pendiente',
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_respuesta` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `biblioteca`
--

CREATE TABLE `biblioteca` (
  `usuario_id` int(11) NOT NULL,
  `contenido_id` int(11) NOT NULL,
  `estado` enum('pendiente','viendo','vista','pausada','abandonada') NOT NULL DEFAULT 'pendiente',
  `puntuacion` decimal(3,1) DEFAULT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `notas` text DEFAULT NULL,
  `favorito` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `biblioteca`
--

INSERT INTO `biblioteca` (`usuario_id`, `contenido_id`, `estado`, `puntuacion`, `fecha_inicio`, `fecha_fin`, `notas`, `favorito`) VALUES
(5, 1, 'pendiente', NULL, NULL, NULL, NULL, 1),
(5, 2, 'pendiente', NULL, NULL, NULL, NULL, 0),
(5, 3, 'vista', NULL, NULL, NULL, NULL, 0),
(5, 4, 'pausada', 5.0, NULL, NULL, NULL, 0),
(5, 5, 'pendiente', NULL, NULL, NULL, NULL, 1),
(5, 6, 'pausada', NULL, NULL, NULL, NULL, 0),
(5, 7, 'vista', 8.0, NULL, NULL, NULL, 0),
(5, 8, 'pausada', 1.0, NULL, NULL, NULL, 0),
(5, 10, 'pendiente', NULL, NULL, NULL, NULL, 1),
(5, 13, 'pendiente', NULL, NULL, NULL, NULL, 0),
(5, 18, 'abandonada', NULL, NULL, NULL, NULL, 0),
(5, 19, 'pendiente', NULL, NULL, NULL, NULL, 0),
(5, 20, 'pendiente', NULL, NULL, NULL, NULL, 0),
(5, 21, 'vista', 4.0, NULL, NULL, NULL, 1),
(5, 26, 'vista', NULL, NULL, NULL, NULL, 0),
(5, 30, 'viendo', NULL, NULL, NULL, NULL, 0),
(5, 31, 'pendiente', 5.0, NULL, NULL, NULL, 1),
(5, 32, 'pendiente', 5.0, NULL, NULL, NULL, 1),
(5, 34, 'abandonada', NULL, NULL, NULL, NULL, 1),
(5, 35, 'pendiente', NULL, NULL, NULL, NULL, 0),
(5, 36, 'vista', 5.0, NULL, NULL, NULL, 1),
(5, 37, 'pendiente', 6.0, NULL, NULL, NULL, 0),
(5, 41, 'vista', NULL, NULL, NULL, NULL, 0),
(5, 42, 'vista', NULL, NULL, NULL, NULL, 0),
(5, 43, 'vista', NULL, NULL, NULL, NULL, 0),
(5, 47, 'pendiente', 7.0, NULL, NULL, NULL, 1),
(5, 48, 'pendiente', NULL, NULL, NULL, NULL, 0),
(5, 52, 'vista', NULL, NULL, NULL, NULL, 1),
(5, 54, 'pendiente', NULL, NULL, NULL, NULL, 0),
(5, 55, 'pendiente', NULL, NULL, NULL, NULL, 1),
(5, 57, 'pendiente', NULL, NULL, NULL, NULL, 0),
(5, 65, 'vista', NULL, NULL, NULL, NULL, 0),
(5, 69, 'pausada', NULL, NULL, NULL, NULL, 0),
(5, 71, 'viendo', 4.0, NULL, NULL, NULL, 1),
(5, 73, 'viendo', NULL, NULL, NULL, NULL, 0),
(5, 74, 'pendiente', 5.0, NULL, NULL, NULL, 1),
(5, 75, 'viendo', 6.0, NULL, NULL, NULL, 0),
(6, 18, 'pausada', NULL, NULL, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contenidos`
--

CREATE TABLE `contenidos` (
  `id` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `tipo` enum('pelicula','serie') NOT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha_estreno` date DEFAULT NULL,
  `duracion` int(11) DEFAULT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `banner` varchar(150) DEFAULT NULL,
  `trailer_url` varchar(500) DEFAULT NULL COMMENT 'URL del tráiler (YouTube o Vimeo)',
  `estado_serie` enum('en_emision','finalizada','cancelada','desconocido') NOT NULL DEFAULT 'desconocido',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `contenidos`
--

INSERT INTO `contenidos` (`id`, `titulo`, `tipo`, `descripcion`, `fecha_estreno`, `duracion`, `poster`, `banner`, `trailer_url`, `estado_serie`, `fecha_creacion`) VALUES
(1, 'Interstellar', 'pelicula', 'En un futuro donde la Tierra se enfrenta a una crisis ambiental que amenaza la supervivencia de la humanidad, un antiguo piloto de la NASA recibe la misión de viajar más allá de nuestra galaxia. Junto a un equipo de exploradores, deberá atravesar fenómenos espaciales desconocidos para encontrar un nuevo hogar para las generaciones futuras. Una historia sobre el amor, el tiempo, los sacrificios y los límites de la exploración humana.', '2014-11-07', 169, 'images/posters/interstellar.jpg', 'images/banners/interstellar.jpg', 'https://www.youtube.com/watch?v=2LqzF5WauAw', 'desconocido', '2026-10-09 10:00:24'),
(2, 'Origen', 'pelicula', 'Dom Cobb es un experto en infiltrarse en los sueños de otras personas para robar secretos escondidos en su subconsciente. Su habilidad lo convierte en un fugitivo, hasta que recibe una misión aparentemente imposible: implantar una idea en la mente de un poderoso empresario. Para conseguirlo, reunirá un equipo especializado y se adentrará en diferentes niveles de sueños donde la realidad y la imaginación comienzan a confundirse.', '2010-07-16', 148, 'images/posters/origen.jpg', 'images/banners/origen.jpg', 'https://www.youtube.com/watch?v=YoHD9XEInc0', 'desconocido', '2026-10-09 10:00:24'),
(3, 'Matrix', 'pelicula', 'Thomas Anderson lleva una doble vida: durante el día trabaja como programador y por la noche actúa como un hacker conocido como Neo. Su mundo cambia cuando descubre que la realidad que conoce es una simulación creada por máquinas para controlar a la humanidad. Junto a un grupo de rebeldes, tendrá que descubrir la verdad y decidir si está preparado para luchar por la libertad de todos.', '1999-03-31', 136, 'images/posters/matrix.jpg', 'images/banners/matrix.jpg', 'https://www.youtube.com/watch?v=vKQi3bBA1y8', 'desconocido', '2026-10-09 10:00:24'),
(4, 'Toy Story', 'pelicula', 'Woody, un vaquero de juguete, disfruta de ser el favorito de Andy hasta que aparece Buzz Lightyear, un moderno juguete espacial que acapara toda la atención. La rivalidad entre ambos termina convirtiéndose en una inesperada amistad cuando se pierden lejos de casa. Juntos tendrán que superar numerosos obstáculos para regresar con su dueño y descubrir que la amistad es mucho más importante que ser el juguete favorito.', '1995-11-22', 81, 'images/posters/toy_story.jpg', 'images/banners/toy_story.jpg', 'https://www.youtube.com/watch?v=KYz2wyBy3kc', 'desconocido', '2026-10-09 10:00:24'),
(5, 'El viaje de Chihiro', 'pelicula', 'Chihiro es una niña que, durante una mudanza, acaba entrando en un misterioso mundo habitado por espíritus y criaturas sobrenaturales. Cuando sus padres son transformados en animales, deberá trabajar en unos baños mágicos para encontrar la manera de salvarlos. Con la ayuda de nuevos amigos, aprenderá a ser valiente, independiente y a enfrentarse a un universo lleno de secretos.', '2001-07-20', 125, 'images/posters/el_viaje_de_chihiro.jpg', 'images/banners/el_viaje_de_chihiro.jpg', 'https://www.youtube.com/watch?v=ByXuk9QqQkk', 'desconocido', '2026-10-09 10:00:24'),
(6, 'El Señor de los Anillos: La Comunidad del Anillo', 'pelicula', 'En la Tierra Media, un antiguo anillo de poder vuelve a amenazar a todos los pueblos libres. Frodo Bolsón recibe la peligrosa misión de llevarlo hasta Mordor para destruirlo, acompañado por un grupo de compañeros de distintas razas y culturas. Mientras la oscuridad comienza a extenderse, la Comunidad tendrá que superar sus diferencias, enfrentarse a enemigos y proteger una esperanza que parece cada vez más pequeña.', '2001-12-19', 178, 'images/posters/la_comunidad_del_anillo.jpg', 'images/banners/la_comunidad_del_anillo.jpg', 'https://www.youtube.com/watch?v=UFNK8qznrPc', 'desconocido', '2026-10-09 10:00:24'),
(7, 'Breaking Bad', 'serie', 'Walter White es un profesor de química de Nuevo México cuya vida cambia radicalmente tras recibir un diagnóstico médico devastador. Preocupado por el futuro económico de su familia, decide utilizar sus conocimientos científicos para fabricar metanfetamina junto a un antiguo alumno, Jesse Pinkman. Lo que comienza como una solución desesperada se convierte en un peligroso descenso al mundo criminal, donde la ambición y el poder transforman su personalidad.', '2008-01-20', NULL, 'images/posters/breaking-bad.jpg', 'images/banners/breaking-bad.jpg', 'https://www.youtube.com/watch?v=VaOt6tXyf2Y', 'finalizada', '2026-10-09 10:00:24'),
(8, 'Stranger Things', 'serie', 'En el pequeño pueblo de Hawkins, la desaparición de un niño desencadena una serie de acontecimientos inexplicables. Sus amigos conocen a una misteriosa niña con habilidades extraordinarias y descubren la existencia de una dimensión oscura que amenaza su mundo. Mientras las familias y las autoridades investigan los sucesos, un grupo de jóvenes deberá enfrentarse a criaturas sobrenaturales y secretos ocultos por el gobierno.', '2016-07-15', NULL, 'images/posters/stranger_things.jpg', 'images/banners/stranger_things.jpg', 'https://www.youtube.com/watch?v=PssKpzB0Ah0', 'finalizada', '2026-10-09 10:00:24'),
(9, 'The Office', 'serie', 'La sucursal de una empresa papelera en Scranton se convierte en el escenario de situaciones tan absurdas como cotidianas. Michael Scott, un jefe convencido de ser un gran líder, dirige a un grupo de empleados con personalidades muy diferentes. A través de entrevistas a cámara, bromas, rivalidades y relaciones personales, la serie retrata con humor las pequeñas tragedias y los momentos inesperados de la vida en una oficina.', '2005-03-24', NULL, 'images/posters/the_office.jpg', 'images/banners/the_office.jpg', 'https://www.youtube.com/watch?v=tNcDHWpselE', 'finalizada', '2026-10-09 10:00:24'),
(10, 'Arcane', 'serie', 'En las ciudades enfrentadas de Piltover y Zaun, el progreso tecnológico y las desigualdades sociales alimentan un conflicto cada vez más peligroso. Las hermanas Vi y Jinx terminan en lados opuestos de una lucha que amenaza con destruir todo lo que conocen. Mientras científicos, políticos y criminales buscan controlar una nueva fuente de poder, sus decisiones cambiarán el destino de ambas ciudades.', '2021-11-06', NULL, 'images/posters/arcane.jpg', 'images/banners/arcane.jpg', 'https://www.youtube.com/watch?v=4Ps6nV4wiCE', 'finalizada', '2026-10-09 10:00:24'),
(11, 'The Last of Us', 'serie', 'Veinte años después de una pandemia que ha destruido gran parte de la civilización, Joel sobrevive en un mundo dominado por la violencia, el miedo y las zonas de cuarentena. Su vida cambia cuando acepta escoltar a Ellie, una adolescente que podría guardar la clave para encontrar una cura. Durante su viaje por Estados Unidos, ambos desarrollarán una relación profunda mientras se enfrentan a supervivientes y amenazas constantes.', '2023-01-15', NULL, 'images/posters/the_last_of_us.jpg', 'images/banners/the_last_of_us.jpg', 'https://youtu.be/lup1SNU0TNk', 'desconocido', '2026-10-09 10:00:24'),
(12, 'Sherlock', 'serie', 'En el Londres contemporáneo, el detective Sherlock Holmes utiliza su extraordinaria capacidad de observación y deducción para resolver los casos más desconcertantes. Junto al doctor John Watson, un antiguo médico militar que se convierte en su compañero, investigará asesinatos, conspiraciones y misterios que desafían a Scotland Yard. Su inteligencia excepcional también lo llevará a enfrentarse a enemigos capaces de anticipar cada uno de sus movimientos.', '2010-07-25', NULL, 'images/posters/sherlock.jpg', 'images/banners/sherlock.jpg', 'https://www.youtube.com/watch?v=aM5SOaNLvmM', 'finalizada', '2026-10-09 10:00:24'),
(13, 'Dune', 'pelicula', 'Paul Atreides es el heredero de una poderosa familia noble que recibe el control del planeta Arrakis, un desierto inhóspito donde se encuentra la especia más valiosa del universo. La traición política y una conspiración contra su familia lo obligarán a sobrevivir entre los Fremen, habitantes del desierto. Allí comenzará un viaje que pondrá a prueba su identidad y cambiará el equilibrio de poder de toda la galaxia.', '2021-10-22', 155, 'images/posters/dune.jpg', 'images/banners/dune.jpg', 'https://www.youtube.com/watch?v=n9xhJrPXop4', 'desconocido', '2026-10-09 08:00:24'),
(14, 'Pulp Fiction', 'pelicula', 'En Los Ángeles, las vidas de varios personajes vinculados al mundo criminal se entrelazan a través de una serie de historias inesperadas. Dos asesinos a sueldo, un boxeador que huye de sus compromisos y la esposa de un poderoso gánster protagonizan situaciones marcadas por la violencia, el humor negro y las decisiones equivocadas. Una narración fragmentada donde cada acontecimiento revela nuevas conexiones entre sus protagonistas.', '1994-10-14', 154, 'images/posters/pulp_fiction.jpg', 'images/banners/pulp_fiction.jpg', 'https://www.youtube.com/watch?v=s7EdQ4FqbhY', 'desconocido', '2026-10-09 08:00:24'),
(15, 'Gladiator', 'pelicula', 'Máximo Décimo Meridio es un respetado general romano cuya vida queda destruida cuando el hijo del emperador asesina a su familia y le arrebata su posición. Convertido en esclavo y obligado a luchar como gladiador, buscará sobrevivir en la arena mientras prepara su venganza. Su destino lo llevará hasta el Coliseo de Roma, donde tendrá la oportunidad de enfrentarse al hombre que destruyó todo lo que amaba.', '2000-05-05', 155, 'images/posters/gladiator.jpg', 'images/banners/gladiator.jpg', 'https://www.youtube.com/watch?v=owK1qxDselE', 'desconocido', '2026-10-09 08:00:24'),
(16, 'Titanic', 'pelicula', 'En 1912, el transatlántico Titanic emprende su viaje inaugural con pasajeros de diferentes clases sociales. A bordo, Jack Dawson, un joven artista sin recursos, conoce a Rose DeWitt Bukater, una mujer comprometida con un hombre de una familia adinerada. Entre ambos nace una relación que desafía las convenciones de la época, mientras una tragedia marítima amenaza con convertir su viaje en una lucha desesperada por sobrevivir.', '1997-12-19', 195, 'images/posters/titanic.jpg', 'images/banners/titanic.jpg', 'https://www.youtube.com/watch?v=RNna7zMwQc4', 'desconocido', '2026-10-09 08:00:24'),
(17, 'Jurassic Park', 'pelicula', 'Un multimillonario empresario reúne a un equipo de científicos para crear un parque temático habitado por dinosaurios reconstruidos mediante ingeniería genética. Antes de abrir sus puertas al público, varios especialistas son invitados a comprobar la seguridad de las instalaciones. Sin embargo, un fallo en los sistemas de protección libera a las criaturas y transforma una visita científica en una peligrosa lucha por la supervivencia.', '1993-06-11', 127, 'images/posters/jurassic_park.jpg', 'images/banners/jurassic_park.jpg', 'https://www.youtube.com/watch?v=lc0UehYemQA', 'desconocido', '2026-10-09 08:00:24'),
(18, 'Avatar', 'pelicula', 'Jake Sully, un antiguo marine que ha perdido la movilidad de sus piernas, llega a Pandora para participar en un programa que permite controlar cuerpos biológicos conocidos como avatares. Allí conoce a Neytiri y descubre la cultura de los Na’vi, un pueblo profundamente conectado con la naturaleza. Cuando debe elegir entre cumplir las órdenes humanas o proteger Pandora, su decisión cambiará su vida para siempre.', '2009-12-18', 162, 'images/posters/avatar.jpg', 'images/banners/avatar.jpg', 'https://www.youtube.com/watch?v=5PSNL1qE6VY', 'desconocido', '2026-10-09 08:00:24'),
(19, 'Coco', 'pelicula', 'Miguel es un niño mexicano apasionado por la música que sueña con convertirse en un gran músico, pese a la prohibición que existe en su familia. Durante la celebración del Día de Muertos, termina accidentalmente en la Tierra de los Muertos, donde conocerá a sus antepasados y a un misterioso músico llamado Héctor. Juntos intentarán descubrir la verdad sobre su familia y recuperar una historia olvidada.', '2017-11-22', 105, 'images/posters/coco.jpg', 'images/banners/coco.jpg', 'https://www.youtube.com/watch?v=Ga6RYejo6Hk', 'desconocido', '2026-10-09 08:00:24'),
(20, 'Whiplash', 'pelicula', 'Andrew Neiman es un joven batería decidido a convertirse en uno de los mejores músicos de jazz de su generación. Su talento llama la atención de Terence Fletcher, un profesor brillante pero extremadamente exigente que utiliza métodos psicológicos y emocionales para presionar a sus alumnos. La obsesión de Andrew por alcanzar la perfección lo llevará a sacrificar sus relaciones personales y a cuestionar hasta dónde está dispuesto a llegar por su sueño.', '2014-10-10', 106, 'images/posters/whiplash.jpg', 'images/banners/whiplash.jpg', 'https://www.youtube.com/watch?v=7d_jQycdQGo', 'desconocido', '2026-10-09 08:00:24'),
(21, 'El caballero oscuro', 'pelicula', 'Batman continúa protegiendo Gotham City mientras intenta acabar con el crimen organizado que domina sus calles. La aparición del Joker, un criminal impredecible que busca sumir la ciudad en el caos, pondrá a prueba los principios morales del héroe y de quienes lo rodean. Con la ayuda del comisario Gordon y Harvey Dent, Bruce Wayne tendrá que enfrentarse a una amenaza que no puede derrotarse únicamente con fuerza.', '2008-07-18', 152, 'images/posters/el_caballero_oscuro.jpg', 'images/banners/el_caballero_oscuro.jpg', 'https://www.youtube.com/watch?v=EXeTwQWrcwY', 'desconocido', '2026-10-09 08:00:24'),
(22, 'Regreso al futuro', 'pelicula', 'Marty McFly es un adolescente que, gracias a una máquina del tiempo construida por el excéntrico doctor Emmett Brown, viaja accidentalmente hasta 1955. Allí conoce a sus futuros padres cuando todavía eran jóvenes y descubre que sus propias acciones pueden alterar el futuro. Para regresar a su época, deberá conseguir que sus padres se enamoren mientras busca la ayuda del joven Doc Brown.', '1985-07-03', 116, 'images/posters/regreso_al_futuro.jpg', 'images/banners/regreso_al_futuro.jpg', 'https://www.youtube.com/watch?v=qvsgGtivCgs', 'desconocido', '2026-10-09 08:00:24'),
(23, 'Better Call Saul', 'serie', 'Antes de convertirse en el abogado criminalista conocido como Saul Goodman, Jimmy McGill intenta construir una carrera legal mientras busca reconocimiento y estabilidad. Su relación con su hermano Chuck, sus dificultades económicas y su contacto con personajes del mundo criminal condicionan sus decisiones. A medida que avanza su trayectoria, Jimmy se enfrenta a una transformación personal y profesional que lo acerca cada vez más a una identidad de la que será difícil escapar.', '2015-02-08', NULL, 'images/posters/better_call_saul.jpg', 'images/banners/better_call_saul.jpg', 'https://www.youtube.com/watch?v=PVeTDxCwGLE', 'finalizada', '2026-10-09 08:00:24'),
(24, 'Dark', 'serie', 'La desaparición de dos niños en el pueblo alemán de Winden revela una compleja red de secretos que conecta a cuatro familias a lo largo de varias generaciones. A medida que los habitantes investigan lo ocurrido, descubren fenómenos relacionados con los viajes en el tiempo y acontecimientos que parecen repetirse. Cada respuesta abre nuevas preguntas en una historia donde pasado, presente y futuro están unidos de forma inquietante.', '2017-12-01', NULL, 'images/posters/dark.jpg', 'images/banners/dark.jpg', 'https://www.youtube.com/watch?v=ESEUoa-mz2c', 'finalizada', '2026-10-09 08:00:24'),
(25, 'The Mandalorian', 'serie', 'En los confines de la galaxia, después de la caída del Imperio, un misterioso cazarrecompensas acepta encargos para sobrevivir en una época de inestabilidad. Su vida cambia cuando descubre que uno de sus objetivos es un pequeño ser con poderes extraordinarios. Decidido a protegerlo, emprenderá un viaje por distintos planetas mientras se enfrenta a antiguos enemigos, organizaciones peligrosas y los restos de un imperio que todavía no ha desaparecido.', '2019-11-12', NULL, 'images/posters/the_mandalorian.jpg', 'images/banners/the_mandalorian.jpg', 'https://www.youtube.com/watch?v=aOC8E8z_ifw', 'desconocido', '2026-10-09 08:00:24'),
(26, 'Peaky Blinders', 'serie', 'En la Birmingham de principios del siglo XX, la familia Shelby controla una organización criminal conocida por sus negocios ilegales y su influencia en las calles. Tommy Shelby, su ambicioso líder, intenta expandir el poder familiar mientras negocia con políticos, empresarios y bandas rivales. Entre conflictos internos, conspiraciones y cambios históricos, los Shelby tendrán que decidir cuánto están dispuestos a sacrificar para mantener su posición.', '2013-09-12', NULL, 'images/posters/peaky_blinders.jpg', 'images/banners/peaky_blinders.jpg', 'https://www.youtube.com/watch?v=oVzVdvGIC7U', 'finalizada', '2026-10-09 08:00:24'),
(27, 'The Crown', 'serie', 'La serie recorre el reinado de Isabel II desde sus primeros años en el trono hasta las transformaciones políticas y sociales de las últimas décadas del siglo XX. A través de la familia real británica, muestra los conflictos entre las obligaciones institucionales y los deseos personales. Las tensiones familiares, las crisis políticas y los cambios culturales revelan el precio de mantener una monarquía bajo la mirada constante del público.', '2016-11-04', NULL, 'images/posters/the_crown.jpg', 'images/banners/the_crown.jpg', 'https://www.youtube.com/watch?v=JWtnJjn6ng0', 'finalizada', '2026-10-09 08:00:24'),
(28, 'The Boys', 'serie', 'En un mundo donde los superhéroes son celebridades admiradas y controladas por una poderosa corporación, la imagen pública esconde abusos y corrupción. Un grupo de personas conocidas como The Boys decide investigar sus actividades y revelar sus secretos. Su enfrentamiento con los héroes más famosos del planeta los llevará a una peligrosa guerra donde la manipulación, la violencia y el poder tienen consecuencias imprevisibles.', '2019-07-26', NULL, 'images/posters/the_boys.jpg', 'images/banners/the_boys.jpg', 'https://www.youtube.com/watch?v=tcrNsIaQkb4', 'desconocido', '2026-10-09 08:00:24'),
(29, 'Lost', 'serie', 'Tras un accidente aéreo, un grupo de supervivientes queda atrapado en una isla aparentemente deshabitada. Mientras intentan organizarse y encontrar una forma de escapar, descubren señales de que el lugar esconde numerosos secretos. Las tensiones entre los pasajeros, sus historias personales y los misterios de la isla convierten su supervivencia en una experiencia que desafía todo lo que creían conocer.', '2004-09-22', NULL, 'images/posters/lost.jpg', 'images/banners/lost.jpg', 'https://www.youtube.com/watch?v=KTu8i', 'finalizada', '2026-10-09 08:00:24'),
(30, 'Black Mirror', 'serie', 'Esta antología presenta historias independientes ambientadas en futuros cercanos o realidades alternativas donde la tecnología transforma profundamente la sociedad. Cada episodio explora las consecuencias inesperadas de los avances digitales, las redes sociales, la inteligencia artificial y la vigilancia. Sus personajes se enfrentan a dilemas morales y situaciones inquietantes que muestran cómo las herramientas creadas para mejorar nuestras vidas también pueden convertirse en una amenaza.', '2011-12-04', NULL, 'images/posters/black_mirror.jpg', 'images/banners/black_mirror.jpg', 'https://www.youtube.com/watch?v=jDiYGjp5iFg', 'desconocido', '2026-10-09 08:00:24'),
(31, 'The Witcher', 'serie', 'Geralt de Rivia es un brujo mutante que recorre un continente lleno de monstruos, magia y conflictos entre reinos. Su trabajo como cazador de criaturas lo lleva a encontrarse con personas cuyas decisiones esconden consecuencias mucho mayores de lo que parecen. Mientras su destino se cruza con el de la princesa Ciri y la hechicera Yennefer, deberá descubrir qué significa realmente proteger a alguien en un mundo donde pocas cosas son lo que aparentan.', '2019-12-20', NULL, 'images/posters/the_witcher.jpg', 'images/banners/the_witcher.jpg', 'https://www.youtube.com/watch?v=ndl1W4ltcmg', 'desconocido', '2026-10-09 08:00:24'),
(32, 'Vikingos', 'serie', 'Ragnar Lothbrok es un guerrero nórdico que sueña con explorar territorios desconocidos y descubrir nuevas riquezas más allá de su tierra. Sus ambiciones lo enfrentan a las autoridades tradicionales y lo convierten en una figura influyente entre los vikingos. A través de expediciones, batallas y conflictos familiares, la serie muestra la expansión de su pueblo y las transformaciones de una sociedad marcada por la guerra y las creencias religiosas.', '2013-03-03', NULL, 'images/posters/vikingos.jpg', 'images/banners/vikingos.jpg', 'https://www.youtube.com/watch?v=9GgxinPwAGc', 'finalizada', '2026-10-09 08:00:24'),
(33, 'El Señor de los Anillos: Las dos torres', 'pelicula', 'Tras la disolución de la Comunidad del Anillo, los distintos miembros continúan su lucha contra las fuerzas de Sauron por caminos separados. Frodo y Sam avanzan hacia Mordor acompañados por Gollum, mientras Aragorn, Legolas y Gimli intentan ayudar a los pueblos amenazados por Saruman. La batalla por la Tierra Media se intensifica y cada decisión acerca a los protagonistas a un destino que puede cambiar el futuro de todos.', '2002-12-18', 179, 'images/posters/las_dos_torres.jpg', 'images/banners/las_dos_torres.jpg', 'https://www.youtube.com/watch?v=LbfMDwc4azU', 'desconocido', '2026-10-15 08:42:17'),
(34, 'Arcane Temporada 2', 'serie', 'La segunda temporada continúa el conflicto entre Piltover y Zaun después de acontecimientos que han llevado a ambas ciudades al borde de una guerra abierta. Vi y Jinx deben afrontar las consecuencias de sus decisiones mientras distintas facciones intentan aprovechar el caos para alcanzar sus propios objetivos. Las tensiones políticas, las nuevas tecnologías y las relaciones familiares convierten el enfrentamiento en una lucha cada vez más personal.', '2021-11-06', NULL, 'images/posters/arcane_t2.jpg', 'images/banners/arcane_t2.jpg', 'https://www.youtube.com/watch?v=ysqiEC6bLUI', 'finalizada', '2026-10-15 08:42:17'),
(35, 'El Señor de los Anillos: El retorno del rey', 'pelicula', 'La guerra contra Sauron alcanza su momento decisivo mientras los pueblos libres de la Tierra Media preparan una última resistencia. Aragorn deberá aceptar su destino y reunir a quienes todavía pueden luchar, mientras Frodo y Sam continúan su peligroso camino hacia el Monte del Destino. Con la esperanza de destruir el Anillo Único, los protagonistas afrontan sacrificios que determinarán el futuro de todo su mundo.', '2003-12-17', 201, 'images/posters/el_retorno_del_rey.jpg', 'images/banners/el_retorno_del_rey.jpg', 'https://www.youtube.com/watch?v=r5X-hFf6Bwo', 'desconocido', '2026-10-15 08:42:17'),
(36, 'Dune: Parte dos', 'pelicula', 'Paul Atreides se une a los Fremen y aprende a sobrevivir en los desiertos de Arrakis mientras busca vengar la destrucción de su familia. A medida que desarrolla sus habilidades y aumenta su influencia entre los habitantes del planeta, deberá enfrentarse a decisiones que pueden convertirlo en una figura mesiánica. Las rivalidades políticas y la lucha por controlar la especia amenazan con desencadenar una guerra que afectará a todo el universo.', '2024-03-01', 166, 'images/posters/dune_parte_dos.jpg', 'images/banners/dune_parte_dos.jpg', 'https://www.youtube.com/watch?v=Way9Dexny3w', 'desconocido', '2026-10-15 08:42:17'),
(37, 'Akira', 'pelicula', 'En un Tokio reconstruido tras una gran catástrofe, las bandas de motoristas recorren las calles de una ciudad marcada por la violencia y la corrupción. Kaneda intenta proteger a su amigo Tetsuo cuando este queda involucrado en un experimento gubernamental que despierta poderes psíquicos extraordinarios. A medida que sus habilidades crecen, las autoridades pierden el control de una situación que amenaza con provocar una nueva destrucción.', '1988-07-16', 124, 'images/posters/akira.jpg', 'images/banners/akira.jpg', 'https://www.youtube.com/watch?v=vICkP45EqnM', 'desconocido', '2026-10-15 08:42:17'),
(38, 'Matrix Reloaded', 'pelicula', 'Neo continúa su lucha contra las máquinas mientras descubre que la supervivencia de la humanidad depende de encontrar la ciudad de Sion. Junto a Trinity y Morfeo, buscará respuestas sobre el funcionamiento de Matrix y el verdadero significado de su papel como Elegido. Sin embargo, nuevos programas y enemigos intentarán impedir que avance, mientras el tiempo para salvar a los últimos humanos se agota rápidamente.', '2003-05-15', 138, 'images/posters/matrix_reloaded.jpg', 'images/banners/matrix_reloaded.jpg', 'https://www.youtube.com/watch?v=hjOo0d8pR-M', 'desconocido', '2026-10-15 08:42:17'),
(39, 'Matrix Revolutions', 'pelicula', 'La guerra entre humanos y máquinas llega a su fase final y amenaza con acabar definitivamente con la resistencia de Sion. Mientras las fuerzas mecánicas avanzan sobre la ciudad, Neo busca una solución que permita detener el conflicto y descubrir la verdad que se esconde detrás de Matrix. Sus decisiones determinarán el destino de la humanidad y el equilibrio entre dos mundos enfrentados.', '2003-11-05', 129, 'images/posters/matrix_revolutions.jpg', 'images/banners/matrix_revolutions.jpg', 'https://www.youtube.com/watch?v=H3cNUJK-u64', 'desconocido', '2026-10-15 08:42:17'),
(40, 'Blue Eye Samurai', 'serie', 'Durante el Japón del periodo Edo, una joven guerrera mestiza oculta su identidad mientras recorre el país en busca de los hombres responsables de su sufrimiento. Su habilidad con la espada y su determinación la convierten en una adversaria temible, aunque su camino está marcado por la soledad y la desconfianza. Entre conspiraciones, enfrentamientos y códigos de honor, deberá decidir qué está dispuesta a sacrificar para alcanzar su venganza.', '2023-11-03', NULL, 'images/posters/blue_eye_samurai.jpg', 'images/banners/blue_eye_samurai.jpg', 'https://www.youtube.com/results?search_query=Blue+Eye+Samurai+official+trailer', 'desconocido', '2026-10-15 08:42:17'),
(41, 'El Hobbit: Un viaje inesperado', 'pelicula', 'Bilbo Bolsón lleva una vida tranquila en la Comarca hasta que el mago Gandalf aparece acompañado por un grupo de enanos liderados por Thorin Escudo de Roble. Su objetivo es recuperar el reino perdido de Erebor, conquistado por el dragón Smaug. Aunque al principio duda de sus capacidades, Bilbo acepta participar en una aventura que lo llevará a recorrer tierras peligrosas y descubrir una valentía que desconocía.', '2012-12-14', 169, 'images/posters/el_hobbit_un_viaje_inesperado.jpg', 'images/banners/el_hobbit_un_viaje_inesperado.jpg', 'https://www.youtube.com/watch?v=T90Holdcrps', 'desconocido', '2026-10-15 08:42:17'),
(42, 'El Hobbit: La desolación de Smaug', 'pelicula', 'Después de escapar de las Montañas Nubladas, Bilbo y los enanos continúan su viaje hacia la Montaña Solitaria con la intención de recuperar el reino de Erebor. El grupo deberá atravesar territorios peligrosos, enfrentarse a criaturas hostiles y buscar ayuda en elfos y humanos. Mientras tanto, el dragón Smaug permanece como una amenaza formidable cuyo despertar podría cambiar el destino de todos los habitantes de la región.', '2013-12-13', 161, 'images/posters/el_hobbit_la_desolacion_de_smaug.jpg', 'images/banners/el_hobbit_la_desolacion_de_smaug.jpg', 'https://www.youtube.com/watch?v=Os1G8RtqY2c', 'desconocido', '2026-10-15 08:42:17'),
(43, 'El Hobbit: La batalla de los cinco ejércitos', 'pelicula', 'Tras la llegada de Smaug a la Ciudad del Lago, los pueblos de la Tierra Media deben afrontar las consecuencias de la destrucción y decidir quién tiene derecho al tesoro de Erebor. Enanos, elfos y hombres se enfrentan por sus intereses mientras una amenaza mucho mayor se acerca desde las sombras. La batalla que se avecina pondrá a prueba alianzas, lealtades y el valor de quienes luchan por proteger su hogar.', '2014-12-17', 144, 'images/posters/el_hobbit_la_batalla_de_los_cinco_ejercitos.jpg', 'images/banners/el_hobbit_la_batalla_de_los_cinco_ejercitos.jpg', 'https://www.youtube.com/watch?v=iVAgTiBrrDA', 'desconocido', '2026-10-15 08:42:17'),
(44, 'Toy Story 2', 'pelicula', 'Woody y Buzz Lightyear disfrutan de su vida junto a Andy hasta que un accidente lleva al vaquero a ser secuestrado por un coleccionista de juguetes. Durante su ausencia, Buzz y los demás juguetes organizan una misión para rescatarlo. Mientras Woody descubre los secretos de su origen y conoce a otros juguetes de colección, tendrá que decidir si desea regresar a su antigua vida o aceptar un futuro diferente.', '1999-11-24', 92, 'images/posters/toy_story_2.jpg', 'images/banners/toy_story_2.jpg', 'https://www.youtube.com/results?search_query=Toy+Story+2+official+trailer', 'desconocido', '2026-10-15 08:42:17'),
(45, 'Toy Story 3', 'pelicula', 'Andy está a punto de marcharse a la universidad y sus juguetes comienzan a preguntarse cuál será su futuro. Tras una confusión, Woody, Buzz y sus amigos terminan en una guardería donde parecen encontrar un nuevo hogar. Sin embargo, pronto descubren que el lugar esconde una realidad muy distinta a la que imaginaban. Unidos una vez más, tendrán que trabajar en equipo para recuperar su libertad.', '2010-06-18', 103, 'images/posters/toy_story_3.jpg', 'images/banners/toy_story_3.jpg', 'https://www.youtube.com/results?search_query=Toy+Story+3+official+trailer', 'desconocido', '2026-10-15 08:42:17'),
(46, 'Toy Story 4', 'pelicula', 'Woody, Buzz y el resto de los juguetes acompañan a Bonnie en una nueva etapa de su infancia. Durante un viaje, conocen a Forky, un juguete improvisado que no se considera parte del mundo de los juguetes. Su aparición llevará a Woody a cuestionarse su lugar en la vida de Bonnie y a reencontrarse con antiguos conocidos. Una aventura sobre la identidad, la amistad y la importancia de encontrar un propósito.', '2019-06-21', 100, 'images/posters/toy_story_4.jpg', 'images/banners/toy_story_4.jpg', 'https://www.youtube.com/results?search_query=Toy+Story+4+official+trailer', 'desconocido', '2026-10-15 08:42:17'),
(47, 'Avatar: El sentido del agua', 'pelicula', 'Jake Sully y Neytiri han formado una familia en Pandora y tratan de vivir en paz con su pueblo. Sin embargo, el regreso de los humanos y sus planes de explotación amenazan nuevamente el equilibrio del planeta. Para proteger a sus hijos, deberán abandonar su hogar y buscar refugio entre los clanes que habitan las regiones oceánicas. Allí descubrirán nuevas culturas y aprenderán a adaptarse a un entorno desconocido.', '2022-12-16', 192, 'images/posters/avatar_el_sentido_del_agua.jpg', 'images/banners/avatar_el_sentido_del_agua.jpg', 'https://www.youtube.com/results?search_query=Avatar+The+Way+of+Water+official+trailer', 'desconocido', '2026-10-15 08:42:17'),
(48, 'Avatar: Fuego y ceniza', 'pelicula', 'La familia de Jake Sully y Neytiri continúa intentando proteger su hogar en Pandora mientras se enfrenta a nuevas amenazas humanas y a conflictos entre los propios pueblos Na’vi. La aparición de una comunidad con una cultura y unas costumbres diferentes pondrá a prueba las alianzas existentes. En medio de tensiones crecientes, los protagonistas deberán afrontar las consecuencias de la guerra y decidir qué significa realmente defender su mundo.', '2025-12-19', 197, 'images/posters/avatar_fuego_y_ceniza.jpg', 'images/banners/avatar_fuego_y_ceniza.jpg', 'https://www.youtube.com/results?search_query=Avatar+Fire+and+Ash+official+trailer', 'desconocido', '2026-10-15 08:42:17'),
(49, 'Perfect Blue', 'pelicula', 'Mima Kirigoe abandona su carrera como cantante de un grupo musical para convertirse en actriz, con la esperanza de construir una nueva identidad profesional. Sin embargo, los cambios en su vida y la presión de sus seguidores comienzan a afectar su estabilidad emocional. Cuando aparecen sucesos inquietantes y una misteriosa página web parece conocer todos sus movimientos, Mima empieza a perder la capacidad de distinguir la realidad de sus propias percepciones.', '1997-07-25', 81, 'images/posters/perfect_blue.jpg', 'images/banners/perfect_blue.jpg', 'https://www.youtube.com/results?search_query=Perfect+Blue+trailer', 'desconocido', '2026-10-15 08:42:17'),
(50, 'Ghost in the Shell', 'pelicula', 'En un futuro donde la tecnología permite conectar directamente el cerebro humano a redes informáticas, la mayor Motoko Kusanagi dirige operaciones especiales para la Sección 9. Su equipo investiga a un misterioso hacker conocido como el Titiritero, capaz de manipular recuerdos y controlar identidades digitales. La investigación llevará a Motoko a cuestionar su propia naturaleza, la relación entre cuerpo y conciencia y los límites que separan a un ser humano de una máquina.', '1995-11-18', 83, 'images/posters/ghost_in_the_shell.jpg', 'images/banners/ghost_in_the_shell.jpg', 'https://www.youtube.com/watch?v=LDsk1GVCvDo', 'desconocido', '2026-10-15 08:42:17'),
(51, 'Paprika', 'pelicula', 'La doctora Atsuko Chiba trabaja en un proyecto experimental que permite a los terapeutas entrar en los sueños de sus pacientes. Bajo la identidad de Paprika, utiliza esta tecnología para ayudar a personas con problemas psicológicos. Cuando el dispositivo es robado y los sueños comienzan a invadir la realidad, deberá enfrentarse a un mundo cada vez más surrealista donde las fronteras entre imaginación y conciencia desaparecen.', '2006-11-25', 90, 'images/posters/paprika.jpg', 'images/banners/paprika.jpg', 'https://www.youtube.com/watch?v=yn7U1KIGeuQ', 'desconocido', '2026-10-15 08:42:17'),
(52, 'La tumba de las luciérnagas', 'pelicula', 'Durante los últimos meses de la Segunda Guerra Mundial, dos hermanos pequeños intentan sobrevivir en Japón después de perder su hogar y quedarse sin el apoyo de sus padres. Seita asume la responsabilidad de cuidar de su hermana Setsuko mientras ambos buscan refugio y alimento en un país devastado por los bombardeos. Su historia muestra la dureza de la guerra desde la perspectiva de la infancia y la importancia de los vínculos familiares.', '1988-04-16', 89, 'images/posters/la_tumba_de_las_luciernagas.jpg', 'images/banners/la_tumba_de_las_luciernagas.jpg', 'https://www.youtube.com/watch?v=4vPeTSRd580', 'desconocido', '2026-10-15 08:42:17'),
(53, 'Primal', 'serie', 'En un mundo prehistórico lleno de peligros, un hombre primitivo pierde a su familia y queda marcado por una profunda tragedia. Durante su viaje conoce a Fang, una dinosaurio que también ha sufrido una pérdida devastadora. Ambos establecen una alianza inesperada y comienzan a recorrer territorios hostiles donde tendrán que enfrentarse a depredadores, tribus violentas y criaturas extraordinarias para seguir con vida.', '2019-10-08', NULL, 'images/posters/primal.jpg', 'images/banners/primal.jpg', 'https://www.youtube.com/watch?v=v7K4vGYL9zI', 'desconocido', '2026-10-15 08:42:17'),
(54, 'Castlevania', 'serie', 'Cuando Drácula declara la guerra a la humanidad tras una tragedia personal, criaturas sobrenaturales comienzan a sembrar el terror por toda Europa. Trevor Belmont, último descendiente de una familia de cazadores de monstruos, se une a la maga Sypha y a Alucard para detener la amenaza. Su misión los llevará a enfrentarse a ejércitos de criaturas nocturnas y a descubrir los secretos que rodean al poderoso señor de los vampiros.', '2017-07-07', NULL, 'images/posters/castlevania.jpg', 'images/banners/castlevania.jpg', 'https://www.youtube.com/watch?v=H1C5V2uahxU', 'finalizada', '2026-10-15 08:42:17'),
(55, 'Cyberpunk: Edgerunners', 'serie', 'En Night City, una metrópolis dominada por las grandes corporaciones y la tecnología, David Martínez intenta encontrar su lugar después de una tragedia familiar. Su camino se cruza con Lucy, una misteriosa netrunner que lo introduce en el mundo de los mercenarios conocidos como edgerunners. Mientras David adquiere modificaciones cibernéticas y gana reputación, deberá enfrentarse al precio físico y psicológico de perseguir sus sueños en una sociedad implacable.', '2022-09-13', NULL, 'images/posters/cyberpunk_edgerunners.jpg', 'images/banners/cyberpunk_edgerunners.jpg', 'https://www.youtube.com/watch?v=JtqIas3bYhg', 'finalizada', '2026-10-15 08:42:17'),
(56, 'Scavengers Reign', 'serie', 'Después de un accidente espacial, varios supervivientes quedan atrapados en un planeta alienígena lleno de ecosistemas extraordinarios. Separados y sin recursos suficientes, deberán explorar un entorno donde las plantas, los animales y los fenómenos naturales funcionan de formas completamente desconocidas. A medida que intentan encontrar a sus compañeros, descubren que sobrevivir en ese planeta exige comprender una naturaleza tan fascinante como peligrosa.', '2023-10-19', NULL, 'images/posters/scavengers_reign.jpg', 'images/banners/scavengers_reign.jpg', 'https://www.youtube.com/watch?v=NWQH8cMpWTU', 'finalizada', '2026-10-15 08:42:17'),
(57, 'Blade Runner 2049', 'pelicula', 'Treinta años después de los acontecimientos de la primera película, el agente K, un replicante que trabaja para la policía de Los Ángeles, descubre una información capaz de alterar el orden social. Su investigación lo conduce hasta Rick Deckard, un antiguo blade runner desaparecido durante décadas. Entre secretos corporativos y preguntas sobre la identidad, K deberá descubrir quién es realmente y qué consecuencias puede tener la verdad que está buscando.', '2017-10-06', 164, 'images/posters/blade_runner_2049.jpg', 'images/banners/blade_runner_2049.jpg', 'https://www.youtube.com/watch?v=gCcx85zbxz4', 'desconocido', '2026-10-15 08:42:17'),
(58, 'Spider-Man: Cruzando el multiverso', 'pelicula', 'Miles Morales intenta equilibrar su vida como adolescente con sus responsabilidades como Spider-Man, hasta que vuelve a encontrarse con Gwen Stacy y otros héroes de diferentes dimensiones. Su viaje lo lleva a conocer una organización encargada de proteger el multiverso, pero pronto descubre que sus reglas pueden poner en peligro a las personas que más quiere. Miles tendrá que decidir si acepta el destino que otros han elegido para él o lucha por escribir su propia historia.', '2023-06-02', 140, 'images/posters/spider_man_cruzando_el_multiverso.jpg', 'images/banners/spider_man_cruzando_el_multiverso.jpg', 'https://www.youtube.com/watch?v=shW9i6k8cB0', 'desconocido', '2026-10-15 08:42:17'),
(59, 'La llegada', 'pelicula', 'Cuando varias naves extraterrestres aparecen en diferentes puntos del planeta, los gobiernos buscan una forma de comunicarse con sus misteriosos visitantes. Louise Banks, una lingüista especializada, es reclutada para interpretar su lenguaje y descubrir sus intenciones. Mientras aumenta la tensión internacional, sus investigaciones revelan una manera extraordinaria de comprender el tiempo, la memoria y la experiencia humana.', '2016-11-11', 116, 'images/posters/la_llegada.jpg', 'images/banners/la_llegada.jpg', 'https://www.youtube.com/watch?v=tFMo3UJ4B4g', 'desconocido', '2026-10-15 08:42:17'),
(60, 'Ex Machina', 'pelicula', 'Caleb, un joven programador, gana la oportunidad de visitar el centro de investigación privado de Nathan, un brillante y excéntrico empresario tecnológico. Allí participa en un experimento destinado a evaluar la inteligencia y la conciencia de Ava, una avanzada inteligencia artificial con apariencia humana. A medida que las conversaciones entre ambos se vuelven más complejas, Caleb comienza a cuestionar las verdaderas intenciones de su anfitrión y los límites de la inteligencia artificial.', '2015-01-21', 108, 'images/posters/ex_machina.jpg', 'images/banners/ex_machina.jpg', 'https://www.youtube.com/watch?v=XYGzRB4Pnq8', 'desconocido', '2026-10-15 08:42:17'),
(61, 'Mad Max: Furia en la carretera', 'pelicula', 'En un futuro postapocalíptico donde los recursos naturales escasean, Max Rockatansky intenta sobrevivir en un desierto dominado por bandas violentas. Su camino se cruza con Imperator Furiosa, una guerrera que desafía al tirano Immortan Joe para liberar a un grupo de mujeres cautivas. Obligados a colaborar, ambos emprenden una persecución desesperada a través del desierto donde la supervivencia depende de la confianza y la resistencia.', '2015-05-15', 120, 'images/posters/mad_max_furia_en_la_carretera.jpg', 'images/banners/mad_max_furia_en_la_carretera.jpg', 'https://www.youtube.com/watch?v=hEJnMQG9ev8', 'desconocido', '2026-10-15 08:42:17'),
(62, 'John Wick', 'pelicula', 'John Wick es un antiguo asesino profesional que intenta dejar atrás su violento pasado después de la muerte de su esposa. Cuando un grupo de delincuentes destruye lo poco que le queda de su antigua vida, decide regresar al mundo criminal para ajustar cuentas. Su regreso provoca una reacción en cadena dentro de una peligrosa red de asesinos donde su reputación lo convierte en uno de los hombres más temidos.', '2014-10-24', 101, 'images/posters/john_wick.jpg', 'images/banners/john_wick.jpg', 'https://www.youtube.com/watch?v=2AUmvWm5ZDQ', 'desconocido', '2026-10-15 08:42:17'),
(63, 'John Wick: Pacto de sangre', 'pelicula', 'John Wick intenta mantenerse alejado del mundo de los asesinos, pero una antigua deuda lo obliga a aceptar una misión que no puede rechazar. Su viaje lo conduce a Roma, donde deberá enfrentarse a algunos de los miembros más peligrosos de una organización criminal internacional. Tras completar el encargo, descubrirá que su libertad tiene un precio y que su propia comunidad se ha vuelto contra él.', '2017-02-10', 122, 'images/posters/john_wick_pacto_de_sangre.jpg', 'images/banners/john_wick_pacto_de_sangre.jpg', 'https://www.youtube.com/watch?v=ChpLV9AMqm4', 'desconocido', '2026-10-15 08:42:17'),
(64, 'John Wick: Capítulo 3 - Parabellum', 'pelicula', 'Después de ser declarado excomulgado por la organización de asesinos, John Wick se convierte en el objetivo de profesionales de todo el mundo. Con pocos aliados y una recompensa cada vez mayor sobre su cabeza, deberá buscar ayuda en antiguos contactos para encontrar una forma de recuperar su posición. Su recorrido lo llevará por diferentes ciudades mientras intenta sobrevivir a una persecución que parece no tener fin.', '2019-05-17', 130, 'images/posters/john_wick_3.jpg', 'images/banners/john_wick_3.jpg', 'https://www.youtube.com/watch?v=M7XM597XO94', 'desconocido', '2026-10-15 08:42:17'),
(65, 'John Wick: Capítulo 4', 'pelicula', 'John Wick descubre una oportunidad para derrotar definitivamente a la Alta Mesa, la poderosa organización que controla el mundo internacional de los asesinos. Para conseguirlo tendrá que enfrentarse a adversarios cada vez más peligrosos y superar pruebas que pondrán a prueba sus habilidades. Su viaje lo llevará a diferentes lugares del mundo mientras antiguos aliados y nuevos enemigos se cruzan en su camino.', '2023-03-24', 169, 'images/posters/john_wick_4.jpg', 'images/banners/john_wick_4.jpg', 'https://www.youtube.com/watch?v=qEVUtrak8_B4', 'desconocido', '2026-10-15 08:42:17'),
(66, 'Severance', 'serie', 'Mark Scout trabaja en Lumon Industries, una empresa donde los empleados se someten a un procedimiento quirúrgico que separa sus recuerdos laborales de sus recuerdos personales. Dentro de la oficina, los trabajadores desconocen quiénes son fuera de ella, mientras que en el exterior no recuerdan nada de su jornada. Cuando empiezan a surgir preguntas sobre la verdadera finalidad del procedimiento, Mark y sus compañeros descubren secretos inquietantes sobre la empresa.', '2022-02-18', NULL, 'images/posters/severance.jpg', 'images/banners/severance.jpg', 'https://www.youtube.com/watch?v=xEQP4ZIJc7A', 'en_emision', '2026-10-15 08:42:17'),
(67, 'The Bear', 'serie', 'Carmy Berzatto, un chef formado en algunos de los mejores restaurantes del mundo, regresa a Chicago para hacerse cargo del pequeño negocio familiar tras una pérdida personal. Allí encuentra una cocina desorganizada, deudas y un equipo acostumbrado a trabajar de una manera muy diferente. Mientras intenta transformar el restaurante, deberá aprender a convivir con sus compañeros, afrontar su pasado y descubrir qué significa construir algo propio.', '2022-06-23', NULL, 'images/posters/the_bear.jpg', 'images/banners/the_bear.jpg', 'https://www.youtube.com/watch?v=NGsawkAOpv4', 'en_emision', '2026-10-15 08:42:17'),
(68, 'Succession', 'serie', 'La familia Roy controla uno de los mayores conglomerados de medios de comunicación y entretenimiento del mundo. Cuando la salud del patriarca Logan Roy comienza a generar incertidumbre sobre el futuro de la empresa, sus hijos empiezan a competir por ocupar su lugar. Las rivalidades familiares, las alianzas empresariales y las luchas por el poder convierten cada decisión en una batalla donde la confianza resulta prácticamente imposible.', '2018-06-03', NULL, 'images/posters/succession.jpg', 'images/banners/succession.jpg', 'https://www.youtube.com/watch?v=OzYxJV_rmE8', 'finalizada', '2026-10-15 08:42:17'),
(69, 'Chernobyl', 'serie', 'En 1986, una explosión en la central nuclear de Chernóbil provoca uno de los accidentes tecnológicos más graves de la historia. Mientras las autoridades intentan controlar la información y minimizar sus consecuencias, científicos, trabajadores y responsables políticos se enfrentan a una emergencia que amenaza a millones de personas. La miniserie reconstruye los acontecimientos y muestra el coste humano de las decisiones, los errores y los sacrificios realizados durante la catástrofe.', '2019-05-06', NULL, 'images/posters/chernobyl.jpg', 'images/banners/chernobyl.jpg', 'https://www.youtube.com/watch?v=s9_aR4y0g5I', 'finalizada', '2026-10-15 08:42:17'),
(70, 'Invincible', 'serie', 'Mark Grayson es un adolescente aparentemente normal cuyo padre, Omni-Man, es uno de los superhéroes más poderosos del planeta. Cuando Mark desarrolla sus propias habilidades, comienza un entrenamiento para convertirse en héroe y proteger a la humanidad. Sin embargo, pronto descubrirá que el mundo de los superhéroes es mucho más complejo y oscuro de lo que imaginaba, y que su propia familia guarda secretos capaces de cambiarlo todo.', '2021-03-26', NULL, 'images/posters/invincible.jpg', 'images/banners/invincible.jpg', 'https://www.youtube.com/watch?v=-bfAVpuko5o', 'en_emision', '2026-10-15 08:42:17'),
(71, 'Love, Death & Robots', 'serie', 'Esta antología de animación reúne historias independientes de ciencia ficción, fantasía, terror y humor negro creadas por distintos equipos artísticos. Cada episodio presenta personajes, universos y estilos visuales diferentes, desde futuros dominados por máquinas hasta criaturas sobrenaturales y sociedades al borde del colapso. Sus relatos exploran temas como la tecnología, la guerra, la humanidad y las consecuencias inesperadas de nuestras decisiones.', '2019-03-15', NULL, 'images/posters/love_death_robots.jpg', 'images/banners/love_death_robots.jpg', 'https://www.youtube.com/watch?v=wUFwunMKa4E', 'en_emision', '2026-10-15 08:42:17'),
(72, 'The Legend of Vox Machina', 'serie', 'Un grupo de aventureros formado por personajes tan poderosos como problemáticos intenta ganarse la vida aceptando misiones peligrosas en un mundo de fantasía. Conocidos como Vox Machina, sus integrantes deberán superar rivalidades, errores personales y amenazas mágicas que ponen en peligro distintos reinos. Entre criaturas legendarias, enemigos poderosos y situaciones imprevisibles, el grupo descubrirá que trabajar en equipo puede ser su mayor fortaleza.', '2022-01-28', NULL, 'images/posters/vox_machina.jpg', 'images/banners/vox_machina.jpg', 'https://www.youtube.com/watch?v=AZCnbRPJGZI', 'en_emision', '2026-10-15 08:42:17'),
(73, 'Monster', 'serie', 'El doctor Kenzo Tenma es un brillante neurocirujano japonés que trabaja en Alemania y decide salvar la vida de un niño en lugar de atender a un importante político. Años después, una serie de asesinatos lo lleva a descubrir que aquel niño, Johan Liebert, podría haberse convertido en un peligroso asesino. Tenma emprende una investigación por Europa para detenerlo y descubrir los oscuros secretos que rodean su pasado.', '2004-04-07', NULL, 'images/posters/monster.jpg', 'images/banners/monster.jpg', 'https://www.youtube.com/results?search_query=Monster+anime+official+trailer', 'finalizada', '2026-10-15 08:42:17'),
(74, 'Vinland Saga', 'serie', 'Thorfinn es un joven vikingo cuya vida queda marcada por la muerte de su padre a manos de un mercenario llamado Askeladd. Consumido por el deseo de venganza, se une al grupo de su enemigo con la esperanza de enfrentarlo algún día en combate. Mientras participa en guerras y expediciones por el norte de Europa, descubrirá la brutalidad del mundo vikingo y comenzará a cuestionar el verdadero significado de la fuerza y la libertad.', '2019-07-08', NULL, 'images/posters/vinland_saga.jpg', 'images/banners/vinland_saga.jpg', 'https://www.youtube.com/results?search_query=Vinland+Saga+official+trailer', 'desconocido', '2026-10-15 08:42:17'),
(75, 'Psycho-Pass', 'serie', 'En un futuro donde la sociedad está controlada por el Sistema Sibyl, las autoridades utilizan tecnología avanzada para medir el estado mental de las personas y calcular su probabilidad de cometer delitos. Akane Tsunemori comienza su carrera como inspectora de policía y pronto descubre las contradicciones de un sistema que pretende garantizar la seguridad colectiva. Sus investigaciones la llevarán a enfrentarse a dilemas éticos sobre la justicia, la libertad y el control social.', '2012-10-12', NULL, 'images/posters/psycho_pass.jpg', 'images/banners/psycho_pass.jpg', 'https://www.youtube.com/results?search_query=Psycho+Pass+official+trailer', 'desconocido', '2026-10-15 08:42:17');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contenidos_generos`
--

CREATE TABLE `contenidos_generos` (
  `contenido_id` int(11) NOT NULL,
  `genero_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `contenidos_generos`
--

INSERT INTO `contenidos_generos` (`contenido_id`, `genero_id`) VALUES
(1, 4),
(1, 7),
(2, 1),
(2, 4),
(3, 1),
(3, 4),
(4, 3),
(5, 3),
(5, 8),
(6, 8),
(7, 7),
(7, 14),
(8, 9),
(9, 5),
(10, 3),
(11, 7),
(12, 9),
(12, 14),
(13, 2),
(13, 4),
(14, 7),
(14, 14),
(15, 1),
(15, 7),
(15, 15),
(16, 7),
(16, 10),
(16, 15),
(17, 2),
(17, 4),
(17, 11),
(18, 2),
(18, 4),
(18, 8),
(19, 3),
(19, 13),
(19, 17),
(20, 7),
(20, 13),
(21, 1),
(21, 14),
(21, 20),
(22, 2),
(22, 4),
(22, 5),
(23, 7),
(23, 14),
(24, 4),
(24, 9),
(24, 20),
(25, 2),
(25, 4),
(25, 8),
(26, 7),
(26, 14),
(26, 15),
(27, 7),
(27, 15),
(28, 1),
(28, 4),
(28, 20),
(29, 2),
(29, 7),
(29, 9),
(30, 4),
(30, 9),
(30, 20),
(31, 1),
(31, 2),
(31, 8),
(32, 1),
(32, 7),
(32, 15),
(33, 1),
(33, 2),
(33, 8),
(34, 2),
(34, 3),
(34, 4),
(35, 1),
(35, 2),
(35, 8),
(36, 2),
(36, 4),
(36, 7),
(37, 1),
(37, 4),
(37, 20),
(38, 1),
(38, 4),
(38, 20),
(39, 1),
(39, 4),
(39, 20),
(40, 1),
(40, 7),
(40, 8),
(41, 1),
(41, 2),
(41, 8),
(42, 1),
(42, 2),
(42, 8),
(43, 1),
(43, 2),
(43, 8),
(44, 3),
(44, 5),
(44, 8),
(45, 3),
(45, 5),
(45, 7),
(46, 3),
(46, 5),
(46, 8),
(47, 2),
(47, 4),
(47, 8),
(48, 2),
(48, 4),
(48, 8),
(49, 7),
(49, 9),
(49, 20),
(50, 1),
(50, 4),
(50, 20),
(51, 4),
(51, 8),
(51, 9),
(52, 7),
(52, 10),
(53, 1),
(53, 2),
(53, 3),
(54, 1),
(54, 8),
(54, 12),
(55, 1),
(55, 4),
(55, 20),
(56, 2),
(56, 4),
(56, 9),
(57, 4),
(57, 7),
(57, 20),
(58, 1),
(58, 2),
(58, 3),
(59, 4),
(59, 7),
(59, 9),
(60, 4),
(60, 9),
(60, 20),
(61, 1),
(61, 2),
(61, 4),
(62, 1),
(62, 7),
(62, 20),
(63, 1),
(63, 7),
(63, 20),
(64, 1),
(64, 7),
(64, 20),
(65, 1),
(65, 7),
(65, 20),
(66, 4),
(66, 9),
(66, 20),
(67, 5),
(67, 7),
(68, 7),
(68, 20),
(69, 7),
(69, 10),
(70, 1),
(70, 2),
(70, 3),
(71, 4),
(71, 8),
(71, 12),
(72, 2),
(72, 3),
(72, 8),
(73, 7),
(73, 9),
(73, 20),
(74, 1),
(74, 2),
(74, 7),
(75, 4),
(75, 9),
(75, 20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contenido_relaciones`
--

CREATE TABLE `contenido_relaciones` (
  `id` int(11) NOT NULL,
  `contenido_id` int(11) NOT NULL,
  `relacionado_id` int(11) NOT NULL,
  `tipo_relacion` enum('secuela','precuela','continuacion','temporada_anterior','temporada_siguiente','spin_off','remake','adaptacion','relacionado') NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `contenido_relaciones`
--

INSERT INTO `contenido_relaciones` (`id`, `contenido_id`, `relacionado_id`, `tipo_relacion`, `created_at`, `updated_at`) VALUES
(1, 3, 38, 'secuela', NULL, NULL),
(2, 38, 39, 'secuela', NULL, NULL),
(3, 6, 33, 'secuela', NULL, NULL),
(4, 33, 35, 'secuela', NULL, NULL),
(5, 41, 42, 'secuela', NULL, NULL),
(6, 42, 43, 'secuela', NULL, NULL),
(7, 4, 44, 'secuela', NULL, NULL),
(8, 44, 45, 'secuela', NULL, NULL),
(9, 45, 46, 'secuela', NULL, NULL),
(10, 18, 47, 'secuela', NULL, NULL),
(11, 47, 48, 'secuela', NULL, NULL),
(12, 13, 36, 'secuela', NULL, NULL),
(13, 62, 63, 'secuela', NULL, NULL),
(14, 63, 64, 'secuela', NULL, NULL),
(15, 64, 65, 'secuela', NULL, NULL),
(16, 23, 7, 'precuela', NULL, NULL),
(17, 10, 34, 'secuela', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `episodios`
--

CREATE TABLE `episodios` (
  `id` int(11) NOT NULL,
  `temporada_id` int(11) NOT NULL,
  `numero` int(11) NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `duracion` int(11) DEFAULT NULL,
  `fecha_estreno` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `episodios`
--

INSERT INTO `episodios` (`id`, `temporada_id`, `numero`, `titulo`, `descripcion`, `duracion`, `fecha_estreno`) VALUES
(1, 1, 3, '...Y la bolsa está en el río', NULL, 48, '2008-02-10'),
(2, 1, 2, 'El gato en la bolsa', NULL, 48, '2008-01-27'),
(3, 1, 1, 'Piloto', NULL, 58, '2008-01-20'),
(4, 8, 1, 'Siete treinta y siete', NULL, 47, '2009-03-08'),
(8, 2, 1, 'La desaparición de Will Byers', NULL, 49, '2016-07-15'),
(9, 2, 2, 'La loca de la calle Maple', NULL, 56, '2016-07-15'),
(10, 2, 3, 'Todo está bien', NULL, 52, '2016-07-15'),
(11, 3, 1, 'Bienvenidos a la jungla', NULL, 42, '2005-03-24'),
(12, 3, 2, 'El día de la diversidad', NULL, 22, '2005-03-29'),
(13, 3, 3, 'San Valentín', NULL, 22, '2005-05-03'),
(14, 5, 1, 'Cuando estés perdido en la oscuridad', NULL, 81, '2023-01-15'),
(15, 5, 2, 'Infectados', NULL, 53, '2023-01-22'),
(17, 6, 1, 'Un estudio en rosa', NULL, 89, '2010-07-25'),
(18, 6, 2, 'El banquero ciego', NULL, 89, '2010-08-01'),
(19, 4, 1, 'Episodio 1', NULL, NULL, NULL),
(20, 4, 2, 'Episodio 2', NULL, NULL, NULL),
(21, 4, 3, 'Episodio 3', NULL, NULL, NULL),
(22, 4, 4, 'Episodio 4', NULL, NULL, NULL),
(23, 4, 5, 'Episodio 5', NULL, NULL, NULL),
(24, 4, 6, 'Episodio 6', NULL, NULL, NULL),
(25, 4, 7, 'Episodio 7', NULL, NULL, NULL),
(26, 4, 8, 'Episodio 8', NULL, NULL, NULL),
(27, 4, 9, 'Episodio 9', NULL, NULL, NULL),
(28, 10, 1, 'Episodio 1', NULL, NULL, NULL),
(29, 10, 2, 'Episodio 2', NULL, NULL, NULL),
(30, 10, 3, 'Episodio 3', NULL, NULL, NULL),
(31, 10, 4, 'Episodio 4', NULL, NULL, NULL),
(32, 10, 5, 'Episodio 5', NULL, NULL, NULL),
(33, 10, 6, 'Episodio 6', NULL, NULL, NULL),
(34, 10, 7, 'Episodio 7', NULL, NULL, NULL),
(35, 10, 8, 'Episodio 8', NULL, NULL, NULL),
(36, 10, 9, 'Episodio 9', NULL, NULL, NULL),
(37, 10, 10, 'Episodio 10', NULL, NULL, NULL),
(38, 11, 1, 'Episodio 1', NULL, NULL, NULL),
(39, 11, 2, 'Episodio 2', NULL, NULL, NULL),
(40, 11, 3, 'Episodio 3', NULL, NULL, NULL),
(41, 11, 4, 'Episodio 4', NULL, NULL, NULL),
(42, 11, 5, 'Episodio 5', NULL, NULL, NULL),
(43, 11, 6, 'Episodio 6', NULL, NULL, NULL),
(44, 11, 7, 'Episodio 7', NULL, NULL, NULL),
(45, 11, 8, 'Episodio 8', NULL, NULL, NULL),
(46, 11, 9, 'Episodio 9', NULL, NULL, NULL),
(47, 11, 10, 'Episodio 10', NULL, NULL, NULL),
(48, 12, 1, 'Episodio 1', NULL, NULL, NULL),
(49, 12, 2, 'Episodio 2', NULL, NULL, NULL),
(50, 12, 3, 'Episodio 3', NULL, NULL, NULL),
(51, 12, 4, 'Episodio 4', NULL, NULL, NULL),
(52, 12, 5, 'Episodio 5', NULL, NULL, NULL),
(53, 12, 6, 'Episodio 6', NULL, NULL, NULL),
(54, 12, 7, 'Episodio 7', NULL, NULL, NULL),
(55, 12, 8, 'Episodio 8', NULL, NULL, NULL),
(56, 13, 1, 'Episodio 1', NULL, NULL, NULL),
(57, 13, 2, 'Episodio 2', NULL, NULL, NULL),
(58, 13, 3, 'Episodio 3', NULL, NULL, NULL),
(59, 13, 4, 'Episodio 4', NULL, NULL, NULL),
(60, 13, 5, 'Episodio 5', NULL, NULL, NULL),
(61, 13, 6, 'Episodio 6', NULL, NULL, NULL),
(62, 14, 1, 'Episodio 1', NULL, NULL, NULL),
(63, 14, 2, 'Episodio 2', NULL, NULL, NULL),
(64, 14, 3, 'Episodio 3', NULL, NULL, NULL),
(65, 14, 4, 'Episodio 4', NULL, NULL, NULL),
(66, 14, 5, 'Episodio 5', NULL, NULL, NULL),
(67, 14, 6, 'Episodio 6', NULL, NULL, NULL),
(68, 14, 7, 'Episodio 7', NULL, NULL, NULL),
(69, 14, 8, 'Episodio 8', NULL, NULL, NULL),
(70, 14, 9, 'Episodio 9', NULL, NULL, NULL),
(71, 14, 10, 'Episodio 10', NULL, NULL, NULL),
(72, 15, 1, 'Episodio 1', NULL, NULL, NULL),
(73, 15, 2, 'Episodio 2', NULL, NULL, NULL),
(74, 15, 3, 'Episodio 3', NULL, NULL, NULL),
(75, 15, 4, 'Episodio 4', NULL, NULL, NULL),
(76, 15, 5, 'Episodio 5', NULL, NULL, NULL),
(77, 15, 6, 'Episodio 6', NULL, NULL, NULL),
(78, 15, 7, 'Episodio 7', NULL, NULL, NULL),
(79, 15, 8, 'Episodio 8', NULL, NULL, NULL),
(80, 16, 1, 'Episodio 1', NULL, NULL, NULL),
(81, 16, 2, 'Episodio 2', NULL, NULL, NULL),
(82, 16, 3, 'Episodio 3', NULL, NULL, NULL),
(83, 16, 4, 'Episodio 4', NULL, NULL, NULL),
(84, 16, 5, 'Episodio 5', NULL, NULL, NULL),
(85, 16, 6, 'Episodio 6', NULL, NULL, NULL),
(86, 16, 7, 'Episodio 7', NULL, NULL, NULL),
(87, 16, 8, 'Episodio 8', NULL, NULL, NULL),
(88, 16, 9, 'Episodio 9', NULL, NULL, NULL),
(89, 16, 10, 'Episodio 10', NULL, NULL, NULL),
(90, 16, 11, 'Episodio 11', NULL, NULL, NULL),
(91, 16, 12, 'Episodio 12', NULL, NULL, NULL),
(92, 16, 13, 'Episodio 13', NULL, NULL, NULL),
(93, 16, 14, 'Episodio 14', NULL, NULL, NULL),
(94, 16, 15, 'Episodio 15', NULL, NULL, NULL),
(95, 16, 16, 'Episodio 16', NULL, NULL, NULL),
(96, 16, 17, 'Episodio 17', NULL, NULL, NULL),
(97, 16, 18, 'Episodio 18', NULL, NULL, NULL),
(98, 16, 19, 'Episodio 19', NULL, NULL, NULL),
(99, 16, 20, 'Episodio 20', NULL, NULL, NULL),
(100, 16, 21, 'Episodio 21', NULL, NULL, NULL),
(101, 16, 22, 'Episodio 22', NULL, NULL, NULL),
(102, 16, 23, 'Episodio 23', NULL, NULL, NULL),
(103, 16, 24, 'Episodio 24', NULL, NULL, NULL),
(104, 16, 25, 'Episodio 25', NULL, NULL, NULL),
(105, 17, 1, 'Episodio 1', NULL, NULL, NULL),
(106, 17, 2, 'Episodio 2', NULL, NULL, NULL),
(107, 17, 3, 'Episodio 3', NULL, NULL, NULL),
(108, 18, 1, 'Episodio 1', NULL, NULL, NULL),
(109, 18, 2, 'Episodio 2', NULL, NULL, NULL),
(110, 18, 3, 'Episodio 3', NULL, NULL, NULL),
(111, 18, 4, 'Episodio 4', NULL, NULL, NULL),
(112, 18, 5, 'Episodio 5', NULL, NULL, NULL),
(113, 18, 6, 'Episodio 6', NULL, NULL, NULL),
(114, 18, 7, 'Episodio 7', NULL, NULL, NULL),
(115, 18, 8, 'Episodio 8', NULL, NULL, NULL),
(116, 19, 1, 'Episodio 1', NULL, NULL, NULL),
(117, 19, 2, 'Episodio 2', NULL, NULL, NULL),
(118, 19, 3, 'Episodio 3', NULL, NULL, NULL),
(119, 19, 4, 'Episodio 4', NULL, NULL, NULL),
(120, 19, 5, 'Episodio 5', NULL, NULL, NULL),
(121, 19, 6, 'Episodio 6', NULL, NULL, NULL),
(122, 19, 7, 'Episodio 7', NULL, NULL, NULL),
(123, 19, 8, 'Episodio 8', NULL, NULL, NULL),
(124, 19, 9, 'Episodio 9', NULL, NULL, NULL),
(125, 20, 1, 'Episodio 1', NULL, NULL, NULL),
(126, 20, 2, 'Episodio 2', NULL, NULL, NULL),
(127, 20, 3, 'Episodio 3', NULL, NULL, NULL),
(128, 20, 4, 'Episodio 4', NULL, NULL, NULL),
(129, 20, 5, 'Episodio 5', NULL, NULL, NULL),
(130, 20, 6, 'Episodio 6', NULL, NULL, NULL),
(131, 20, 7, 'Episodio 7', NULL, NULL, NULL),
(132, 20, 8, 'Episodio 8', NULL, NULL, NULL),
(133, 20, 9, 'Episodio 9', NULL, NULL, NULL),
(134, 21, 1, 'Episodio 1', NULL, NULL, NULL),
(135, 21, 2, 'Episodio 2', NULL, NULL, NULL),
(136, 21, 3, 'Episodio 3', NULL, NULL, NULL),
(137, 21, 4, 'Episodio 4', NULL, NULL, NULL),
(138, 21, 5, 'Episodio 5', NULL, NULL, NULL),
(139, 21, 6, 'Episodio 6', NULL, NULL, NULL),
(140, 21, 7, 'Episodio 7', NULL, NULL, NULL),
(141, 21, 8, 'Episodio 8', NULL, NULL, NULL),
(142, 22, 1, 'Episodio 1', NULL, NULL, NULL),
(143, 22, 2, 'Episodio 2', NULL, NULL, NULL),
(144, 22, 3, 'Episodio 3', NULL, NULL, NULL),
(145, 22, 4, 'Episodio 4', NULL, NULL, NULL),
(146, 22, 5, 'Episodio 5', NULL, NULL, NULL),
(147, 22, 6, 'Episodio 6', NULL, NULL, NULL),
(148, 22, 7, 'Episodio 7', NULL, NULL, NULL),
(149, 22, 8, 'Episodio 8', NULL, NULL, NULL),
(150, 22, 9, 'Episodio 9', NULL, NULL, NULL),
(151, 22, 10, 'Episodio 10', NULL, NULL, NULL),
(152, 23, 1, 'Episodio 1', NULL, NULL, NULL),
(153, 23, 2, 'Episodio 2', NULL, NULL, NULL),
(154, 23, 3, 'Episodio 3', NULL, NULL, NULL),
(155, 23, 4, 'Episodio 4', NULL, NULL, NULL),
(156, 24, 1, 'Episodio 1', NULL, NULL, NULL),
(157, 24, 2, 'Episodio 2', NULL, NULL, NULL),
(158, 24, 3, 'Episodio 3', NULL, NULL, NULL),
(159, 24, 4, 'Episodio 4', NULL, NULL, NULL),
(160, 24, 5, 'Episodio 5', NULL, NULL, NULL),
(161, 24, 6, 'Episodio 6', NULL, NULL, NULL),
(162, 24, 7, 'Episodio 7', NULL, NULL, NULL),
(163, 24, 8, 'Episodio 8', NULL, NULL, NULL),
(164, 24, 9, 'Episodio 9', NULL, NULL, NULL),
(165, 24, 10, 'Episodio 10', NULL, NULL, NULL),
(166, 25, 1, 'Episodio 1', NULL, NULL, NULL),
(167, 25, 2, 'Episodio 2', NULL, NULL, NULL),
(168, 25, 3, 'Episodio 3', NULL, NULL, NULL),
(169, 25, 4, 'Episodio 4', NULL, NULL, NULL),
(170, 25, 5, 'Episodio 5', NULL, NULL, NULL),
(171, 25, 6, 'Episodio 6', NULL, NULL, NULL),
(172, 25, 7, 'Episodio 7', NULL, NULL, NULL),
(173, 25, 8, 'Episodio 8', NULL, NULL, NULL),
(174, 25, 9, 'Episodio 9', NULL, NULL, NULL),
(175, 25, 10, 'Episodio 10', NULL, NULL, NULL),
(176, 25, 11, 'Episodio 11', NULL, NULL, NULL),
(177, 25, 12, 'Episodio 12', NULL, NULL, NULL),
(178, 26, 1, 'Episodio 1', NULL, NULL, NULL),
(179, 26, 2, 'Episodio 2', NULL, NULL, NULL),
(180, 26, 3, 'Episodio 3', NULL, NULL, NULL),
(181, 26, 4, 'Episodio 4', NULL, NULL, NULL),
(182, 26, 5, 'Episodio 5', NULL, NULL, NULL),
(183, 26, 6, 'Episodio 6', NULL, NULL, NULL),
(184, 26, 7, 'Episodio 7', NULL, NULL, NULL),
(185, 26, 8, 'Episodio 8', NULL, NULL, NULL),
(186, 26, 9, 'Episodio 9', NULL, NULL, NULL),
(187, 27, 1, 'Episodio 1', NULL, NULL, NULL),
(188, 27, 2, 'Episodio 2', NULL, NULL, NULL),
(189, 27, 3, 'Episodio 3', NULL, NULL, NULL),
(190, 27, 4, 'Episodio 4', NULL, NULL, NULL),
(191, 27, 5, 'Episodio 5', NULL, NULL, NULL),
(192, 27, 6, 'Episodio 6', NULL, NULL, NULL),
(193, 27, 7, 'Episodio 7', NULL, NULL, NULL),
(194, 27, 8, 'Episodio 8', NULL, NULL, NULL),
(195, 28, 1, 'Episodio 1', NULL, NULL, NULL),
(196, 28, 2, 'Episodio 2', NULL, NULL, NULL),
(197, 28, 3, 'Episodio 3', NULL, NULL, NULL),
(198, 28, 4, 'Episodio 4', NULL, NULL, NULL),
(199, 28, 5, 'Episodio 5', NULL, NULL, NULL),
(200, 28, 6, 'Episodio 6', NULL, NULL, NULL),
(201, 28, 7, 'Episodio 7', NULL, NULL, NULL),
(202, 28, 8, 'Episodio 8', NULL, NULL, NULL),
(203, 28, 9, 'Episodio 9', NULL, NULL, NULL),
(204, 28, 10, 'Episodio 10', NULL, NULL, NULL),
(205, 29, 1, 'Episodio 1', NULL, NULL, NULL),
(206, 29, 2, 'Episodio 2', NULL, NULL, NULL),
(207, 29, 3, 'Episodio 3', NULL, NULL, NULL),
(208, 29, 4, 'Episodio 4', NULL, NULL, NULL),
(209, 29, 5, 'Episodio 5', NULL, NULL, NULL),
(210, 29, 6, 'Episodio 6', NULL, NULL, NULL),
(211, 29, 7, 'Episodio 7', NULL, NULL, NULL),
(212, 29, 8, 'Episodio 8', NULL, NULL, NULL),
(213, 30, 1, 'Episodio 1', NULL, NULL, NULL),
(214, 30, 2, 'Episodio 2', NULL, NULL, NULL),
(215, 30, 3, 'Episodio 3', NULL, NULL, NULL),
(216, 30, 4, 'Episodio 4', NULL, NULL, NULL),
(217, 30, 5, 'Episodio 5', NULL, NULL, NULL),
(218, 30, 6, 'Episodio 6', NULL, NULL, NULL),
(219, 30, 7, 'Episodio 7', NULL, NULL, NULL),
(220, 30, 8, 'Episodio 8', NULL, NULL, NULL),
(221, 30, 9, 'Episodio 9', NULL, NULL, NULL),
(222, 30, 10, 'Episodio 10', NULL, NULL, NULL),
(223, 30, 11, 'Episodio 11', NULL, NULL, NULL),
(224, 30, 12, 'Episodio 12', NULL, NULL, NULL),
(225, 30, 13, 'Episodio 13', NULL, NULL, NULL),
(226, 30, 14, 'Episodio 14', NULL, NULL, NULL),
(227, 30, 15, 'Episodio 15', NULL, NULL, NULL),
(228, 30, 16, 'Episodio 16', NULL, NULL, NULL),
(229, 30, 17, 'Episodio 17', NULL, NULL, NULL),
(230, 30, 18, 'Episodio 18', NULL, NULL, NULL),
(231, 31, 1, 'Episodio 1', NULL, NULL, NULL),
(232, 31, 2, 'Episodio 2', NULL, NULL, NULL),
(233, 31, 3, 'Episodio 3', NULL, NULL, NULL),
(234, 31, 4, 'Episodio 4', NULL, NULL, NULL),
(235, 31, 5, 'Episodio 5', NULL, NULL, NULL),
(236, 31, 6, 'Episodio 6', NULL, NULL, NULL),
(237, 31, 7, 'Episodio 7', NULL, NULL, NULL),
(238, 31, 8, 'Episodio 8', NULL, NULL, NULL),
(239, 31, 9, 'Episodio 9', NULL, NULL, NULL),
(240, 31, 10, 'Episodio 10', NULL, NULL, NULL),
(241, 31, 11, 'Episodio 11', NULL, NULL, NULL),
(242, 31, 12, 'Episodio 12', NULL, NULL, NULL),
(243, 32, 1, 'Episodio 1', NULL, NULL, NULL),
(244, 32, 2, 'Episodio 2', NULL, NULL, NULL),
(245, 32, 3, 'Episodio 3', NULL, NULL, NULL),
(246, 32, 4, 'Episodio 4', NULL, NULL, NULL),
(247, 32, 5, 'Episodio 5', NULL, NULL, NULL),
(248, 32, 6, 'Episodio 6', NULL, NULL, NULL),
(249, 32, 7, 'Episodio 7', NULL, NULL, NULL),
(250, 32, 8, 'Episodio 8', NULL, NULL, NULL),
(251, 32, 9, 'Episodio 9', NULL, NULL, NULL),
(252, 32, 10, 'Episodio 10', NULL, NULL, NULL),
(253, 32, 11, 'Episodio 11', NULL, NULL, NULL),
(254, 32, 12, 'Episodio 12', NULL, NULL, NULL),
(255, 32, 13, 'Episodio 13', NULL, NULL, NULL),
(256, 32, 14, 'Episodio 14', NULL, NULL, NULL),
(257, 32, 15, 'Episodio 15', NULL, NULL, NULL),
(258, 32, 16, 'Episodio 16', NULL, NULL, NULL),
(259, 32, 17, 'Episodio 17', NULL, NULL, NULL),
(260, 32, 18, 'Episodio 18', NULL, NULL, NULL),
(261, 32, 19, 'Episodio 19', NULL, NULL, NULL),
(262, 32, 20, 'Episodio 20', NULL, NULL, NULL),
(263, 32, 21, 'Episodio 21', NULL, NULL, NULL),
(264, 32, 22, 'Episodio 22', NULL, NULL, NULL),
(265, 32, 23, 'Episodio 23', NULL, NULL, NULL),
(266, 32, 24, 'Episodio 24', NULL, NULL, NULL),
(267, 32, 25, 'Episodio 25', NULL, NULL, NULL),
(268, 32, 26, 'Episodio 26', NULL, NULL, NULL),
(269, 32, 27, 'Episodio 27', NULL, NULL, NULL),
(270, 32, 28, 'Episodio 28', NULL, NULL, NULL),
(271, 32, 29, 'Episodio 29', NULL, NULL, NULL),
(272, 32, 30, 'Episodio 30', NULL, NULL, NULL),
(273, 32, 31, 'Episodio 31', NULL, NULL, NULL),
(274, 32, 32, 'Episodio 32', NULL, NULL, NULL),
(275, 32, 33, 'Episodio 33', NULL, NULL, NULL),
(276, 32, 34, 'Episodio 34', NULL, NULL, NULL),
(277, 32, 35, 'Episodio 35', NULL, NULL, NULL),
(278, 32, 36, 'Episodio 36', NULL, NULL, NULL),
(279, 32, 37, 'Episodio 37', NULL, NULL, NULL),
(280, 32, 38, 'Episodio 38', NULL, NULL, NULL),
(281, 32, 39, 'Episodio 39', NULL, NULL, NULL),
(282, 32, 40, 'Episodio 40', NULL, NULL, NULL),
(283, 32, 41, 'Episodio 41', NULL, NULL, NULL),
(284, 32, 42, 'Episodio 42', NULL, NULL, NULL),
(285, 32, 43, 'Episodio 43', NULL, NULL, NULL),
(286, 32, 44, 'Episodio 44', NULL, NULL, NULL),
(287, 32, 45, 'Episodio 45', NULL, NULL, NULL),
(288, 32, 46, 'Episodio 46', NULL, NULL, NULL),
(289, 32, 47, 'Episodio 47', NULL, NULL, NULL),
(290, 32, 48, 'Episodio 48', NULL, NULL, NULL),
(291, 32, 49, 'Episodio 49', NULL, NULL, NULL),
(292, 32, 50, 'Episodio 50', NULL, NULL, NULL),
(293, 32, 51, 'Episodio 51', NULL, NULL, NULL),
(294, 32, 52, 'Episodio 52', NULL, NULL, NULL),
(295, 32, 53, 'Episodio 53', NULL, NULL, NULL),
(296, 32, 54, 'Episodio 54', NULL, NULL, NULL),
(297, 32, 55, 'Episodio 55', NULL, NULL, NULL),
(298, 32, 56, 'Episodio 56', NULL, NULL, NULL),
(299, 32, 57, 'Episodio 57', NULL, NULL, NULL),
(300, 32, 58, 'Episodio 58', NULL, NULL, NULL),
(301, 32, 59, 'Episodio 59', NULL, NULL, NULL),
(302, 32, 60, 'Episodio 60', NULL, NULL, NULL),
(303, 32, 61, 'Episodio 61', NULL, NULL, NULL),
(304, 32, 62, 'Episodio 62', NULL, NULL, NULL),
(305, 32, 63, 'Episodio 63', NULL, NULL, NULL),
(306, 32, 64, 'Episodio 64', NULL, NULL, NULL),
(307, 32, 65, 'Episodio 65', NULL, NULL, NULL),
(308, 32, 66, 'Episodio 66', NULL, NULL, NULL),
(309, 32, 67, 'Episodio 67', NULL, NULL, NULL),
(310, 32, 68, 'Episodio 68', NULL, NULL, NULL),
(311, 32, 69, 'Episodio 69', NULL, NULL, NULL),
(312, 32, 70, 'Episodio 70', NULL, NULL, NULL),
(313, 32, 71, 'Episodio 71', NULL, NULL, NULL),
(314, 32, 72, 'Episodio 72', NULL, NULL, NULL),
(315, 32, 73, 'Episodio 73', NULL, NULL, NULL),
(316, 32, 74, 'Episodio 74', NULL, NULL, NULL),
(317, 33, 1, 'Episodio 1', NULL, NULL, NULL),
(318, 33, 2, 'Episodio 2', NULL, NULL, NULL),
(319, 33, 3, 'Episodio 3', NULL, NULL, NULL),
(320, 33, 4, 'Episodio 4', NULL, NULL, NULL),
(321, 33, 5, 'Episodio 5', NULL, NULL, NULL),
(322, 33, 6, 'Episodio 6', NULL, NULL, NULL),
(323, 33, 7, 'Episodio 7', NULL, NULL, NULL),
(324, 33, 8, 'Episodio 8', NULL, NULL, NULL),
(325, 33, 9, 'Episodio 9', NULL, NULL, NULL),
(326, 33, 10, 'Episodio 10', NULL, NULL, NULL),
(327, 33, 11, 'Episodio 11', NULL, NULL, NULL),
(328, 33, 12, 'Episodio 12', NULL, NULL, NULL),
(329, 33, 13, 'Episodio 13', NULL, NULL, NULL),
(330, 33, 14, 'Episodio 14', NULL, NULL, NULL),
(331, 33, 15, 'Episodio 15', NULL, NULL, NULL),
(332, 33, 16, 'Episodio 16', NULL, NULL, NULL),
(333, 33, 17, 'Episodio 17', NULL, NULL, NULL),
(334, 33, 18, 'Episodio 18', NULL, NULL, NULL),
(335, 33, 19, 'Episodio 19', NULL, NULL, NULL),
(336, 33, 20, 'Episodio 20', NULL, NULL, NULL),
(337, 33, 21, 'Episodio 21', NULL, NULL, NULL),
(338, 33, 22, 'Episodio 22', NULL, NULL, NULL),
(339, 33, 23, 'Episodio 23', NULL, NULL, NULL),
(340, 33, 24, 'Episodio 24', NULL, NULL, NULL),
(341, 34, 1, 'Episodio 1', NULL, NULL, NULL),
(342, 34, 2, 'Episodio 2', NULL, NULL, NULL),
(343, 34, 3, 'Episodio 3', NULL, NULL, NULL),
(344, 34, 4, 'Episodio 4', NULL, NULL, NULL),
(345, 34, 5, 'Episodio 5', NULL, NULL, NULL),
(346, 34, 6, 'Episodio 6', NULL, NULL, NULL),
(347, 34, 7, 'Episodio 7', NULL, NULL, NULL),
(348, 34, 8, 'Episodio 8', NULL, NULL, NULL),
(349, 34, 9, 'Episodio 9', NULL, NULL, NULL),
(350, 34, 10, 'Episodio 10', NULL, NULL, NULL),
(351, 34, 11, 'Episodio 11', NULL, NULL, NULL),
(352, 34, 12, 'Episodio 12', NULL, NULL, NULL),
(353, 34, 13, 'Episodio 13', NULL, NULL, NULL),
(354, 34, 14, 'Episodio 14', NULL, NULL, NULL),
(355, 34, 15, 'Episodio 15', NULL, NULL, NULL),
(356, 34, 16, 'Episodio 16', NULL, NULL, NULL),
(357, 34, 17, 'Episodio 17', NULL, NULL, NULL),
(358, 34, 18, 'Episodio 18', NULL, NULL, NULL),
(359, 34, 19, 'Episodio 19', NULL, NULL, NULL),
(360, 34, 20, 'Episodio 20', NULL, NULL, NULL),
(361, 34, 21, 'Episodio 21', NULL, NULL, NULL),
(362, 34, 22, 'Episodio 22', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `episodios_vistos`
--

CREATE TABLE `episodios_vistos` (
  `usuario_id` int(11) NOT NULL,
  `episodio_id` int(11) NOT NULL,
  `fecha_visto` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `episodios_vistos`
--

INSERT INTO `episodios_vistos` (`usuario_id`, `episodio_id`, `fecha_visto`) VALUES
(5, 19, '2026-11-06 10:55:45'),
(5, 20, '2026-11-06 10:55:45'),
(5, 21, '2026-11-06 10:55:45'),
(5, 22, '2026-11-06 10:55:45'),
(5, 125, '2026-11-23 12:11:16'),
(5, 126, '2026-11-23 12:11:16'),
(5, 127, '2026-11-23 12:11:16'),
(5, 152, '2026-11-06 11:33:34'),
(5, 153, '2026-11-06 11:33:34'),
(5, 154, '2026-11-06 11:33:34'),
(5, 155, '2026-11-06 11:33:34'),
(5, 156, '2026-11-06 11:33:28'),
(5, 157, '2026-11-06 11:33:28'),
(5, 158, '2026-11-06 11:33:28'),
(5, 159, '2026-11-06 11:33:28'),
(5, 160, '2026-11-06 11:33:28'),
(5, 161, '2026-11-06 11:33:28'),
(5, 162, '2026-11-06 11:33:28'),
(5, 163, '2026-11-06 11:33:28'),
(5, 164, '2026-11-06 11:33:28'),
(5, 165, '2026-11-06 11:33:28');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `generos`
--

CREATE TABLE `generos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `generos`
--

INSERT INTO `generos` (`id`, `nombre`) VALUES
(1, 'Acción'),
(3, 'Animación'),
(2, 'Aventura'),
(16, 'Bélico'),
(4, 'Ciencia ficción'),
(5, 'Comedia'),
(14, 'Crimen'),
(18, 'Deportes'),
(6, 'Documental'),
(7, 'Drama'),
(17, 'Familia'),
(8, 'Fantasía'),
(15, 'Histórico'),
(9, 'Misterio'),
(13, 'Musical'),
(10, 'Romance'),
(11, 'Suspense'),
(12, 'Terror'),
(20, 'Thriller'),
(19, 'Western');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `temporadas`
--

CREATE TABLE `temporadas` (
  `id` int(11) NOT NULL,
  `contenido_id` int(11) NOT NULL,
  `numero` int(11) NOT NULL,
  `titulo` varchar(150) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `fecha_estreno` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `temporadas`
--

INSERT INTO `temporadas` (`id`, `contenido_id`, `numero`, `titulo`, `descripcion`, `fecha_estreno`) VALUES
(1, 7, 1, 'Temporada 1', NULL, '2008-01-20'),
(2, 8, 1, 'Temporada 1', NULL, '2016-07-15'),
(3, 9, 1, 'Temporada 1', NULL, '2005-03-24'),
(4, 10, 1, 'Temporada 1', NULL, '2021-11-06'),
(5, 11, 1, 'Temporada 1', NULL, '2023-01-15'),
(6, 12, 1, 'Temporada 1', NULL, '2010-07-25'),
(8, 7, 2, 'Temporada 2', NULL, '2009-03-08'),
(9, 8, 2, 'Temporada 2', NULL, '2017-10-27'),
(10, 23, 1, 'Temporada 1', NULL, NULL),
(11, 24, 1, 'Temporada 1', NULL, NULL),
(12, 25, 1, 'Temporada 1', NULL, NULL),
(13, 26, 1, 'Temporada 1', NULL, NULL),
(14, 27, 1, 'Temporada 1', NULL, NULL),
(15, 28, 1, 'Temporada 1', NULL, NULL),
(16, 29, 1, 'Temporada 1', NULL, NULL),
(17, 30, 1, 'Temporada 1', NULL, NULL),
(18, 31, 1, 'Temporada 1', NULL, NULL),
(19, 32, 1, 'Temporada 1', NULL, NULL),
(20, 34, 1, 'Temporada 1', NULL, NULL),
(21, 40, 1, 'Temporada 1', NULL, NULL),
(22, 53, 1, 'Temporada 1', NULL, NULL),
(23, 54, 1, 'Temporada 1', NULL, NULL),
(24, 55, 1, 'Temporada 1', NULL, NULL),
(25, 56, 1, 'Temporada 1', NULL, NULL),
(26, 66, 1, 'Temporada 1', NULL, NULL),
(27, 67, 1, 'Temporada 1', NULL, NULL),
(28, 68, 1, 'Temporada 1', NULL, NULL),
(29, 70, 1, 'Temporada 1', NULL, NULL),
(30, 71, 1, 'Temporada 1', NULL, NULL),
(31, 72, 1, 'Temporada 1', NULL, NULL),
(32, 73, 1, 'Temporada 1', NULL, NULL),
(33, 74, 1, 'Temporada 1', NULL, NULL),
(34, 75, 1, 'Temporada 1', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `perfil_publico` tinyint(1) NOT NULL DEFAULT 1,
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `email`, `password`, `avatar`, `banner`, `descripcion`, `perfil_publico`, `fecha_registro`) VALUES
(5, 'Álvaro Colmenero Rodríguez', 'acolrod814@g.educaand.es', '$2y$12$0FmDo2kSPDGQXziIUFtof.Rul7ifoO6bkeIVh3sSNX39pvb8ky0qG', 'images/usuario/avatar/5.jpg', 'images/usuario/banner/5.jpg', NULL, 1, '2026-10-16 09:50:15'),
(6, 'Javier Martin Garcia', 'jmargar295w@g.educaand.es', '$2y$12$t4NNKQ1wNv/X9cmsVFHlPuvSVgZm0PvsJqVgseVFRMyhBC9M9X3Hm', NULL, NULL, NULL, 1, '2026-10-19 10:47:41');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `actividad`
--
ALTER TABLE `actividad`
  ADD PRIMARY KEY (`id`),
  ADD KEY `actividad_usuario_fecha` (`usuario_id`,`created_at`),
  ADD KEY `actividad_contenido` (`contenido_id`);

--
-- Indices de la tabla `amistades`
--
ALTER TABLE `amistades`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_amistad` (`usuario_id`,`amigo_id`),
  ADD KEY `idx_amistades_recibidas` (`amigo_id`,`estado`);

--
-- Indices de la tabla `biblioteca`
--
ALTER TABLE `biblioteca`
  ADD PRIMARY KEY (`usuario_id`,`contenido_id`),
  ADD KEY `contenido_id` (`contenido_id`),
  ADD KEY `idx_biblioteca_estado` (`usuario_id`,`estado`);

--
-- Indices de la tabla `contenidos`
--
ALTER TABLE `contenidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_contenidos_titulo` (`titulo`),
  ADD KEY `idx_contenidos_tipo` (`tipo`);

--
-- Indices de la tabla `contenidos_generos`
--
ALTER TABLE `contenidos_generos`
  ADD PRIMARY KEY (`contenido_id`,`genero_id`),
  ADD KEY `genero_id` (`genero_id`);

--
-- Indices de la tabla `contenido_relaciones`
--
ALTER TABLE `contenido_relaciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `contenido_relacion_unica` (`contenido_id`,`relacionado_id`),
  ADD KEY `idx_tipo_relacion` (`tipo_relacion`),
  ADD KEY `fk_relacionado_contenido` (`relacionado_id`);

--
-- Indices de la tabla `episodios`
--
ALTER TABLE `episodios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_episodio` (`temporada_id`,`numero`);

--
-- Indices de la tabla `episodios_vistos`
--
ALTER TABLE `episodios_vistos`
  ADD PRIMARY KEY (`usuario_id`,`episodio_id`),
  ADD KEY `episodio_id` (`episodio_id`);

--
-- Indices de la tabla `generos`
--
ALTER TABLE `generos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `temporadas`
--
ALTER TABLE `temporadas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_temporada` (`contenido_id`,`numero`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`),
  ADD UNIQUE KEY `correo` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `actividad`
--
ALTER TABLE `actividad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT de la tabla `amistades`
--
ALTER TABLE `amistades`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `contenidos`
--
ALTER TABLE `contenidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT de la tabla `contenido_relaciones`
--
ALTER TABLE `contenido_relaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `episodios`
--
ALTER TABLE `episodios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=363;

--
-- AUTO_INCREMENT de la tabla `generos`
--
ALTER TABLE `generos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `temporadas`
--
ALTER TABLE `temporadas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `actividad`
--
ALTER TABLE `actividad`
  ADD CONSTRAINT `actividad_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `actividad_ibfk_2` FOREIGN KEY (`contenido_id`) REFERENCES `contenidos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `amistades`
--
ALTER TABLE `amistades`
  ADD CONSTRAINT `amistades_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `amistades_ibfk_2` FOREIGN KEY (`amigo_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `biblioteca`
--
ALTER TABLE `biblioteca`
  ADD CONSTRAINT `biblioteca_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `biblioteca_ibfk_2` FOREIGN KEY (`contenido_id`) REFERENCES `contenidos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `contenidos_generos`
--
ALTER TABLE `contenidos_generos`
  ADD CONSTRAINT `contenidos_generos_ibfk_1` FOREIGN KEY (`contenido_id`) REFERENCES `contenidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `contenidos_generos_ibfk_2` FOREIGN KEY (`genero_id`) REFERENCES `generos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `contenido_relaciones`
--
ALTER TABLE `contenido_relaciones`
  ADD CONSTRAINT `fk_relacion_contenido` FOREIGN KEY (`contenido_id`) REFERENCES `contenidos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_relacionado_contenido` FOREIGN KEY (`relacionado_id`) REFERENCES `contenidos` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `episodios`
--
ALTER TABLE `episodios`
  ADD CONSTRAINT `episodios_ibfk_1` FOREIGN KEY (`temporada_id`) REFERENCES `temporadas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `episodios_vistos`
--
ALTER TABLE `episodios_vistos`
  ADD CONSTRAINT `episodios_vistos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `episodios_vistos_ibfk_2` FOREIGN KEY (`episodio_id`) REFERENCES `episodios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `temporadas`
--
ALTER TABLE `temporadas`
  ADD CONSTRAINT `temporadas_ibfk_1` FOREIGN KEY (`contenido_id`) REFERENCES `contenidos` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
