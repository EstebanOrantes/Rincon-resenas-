-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 24-11-2025 a las 07:55:39
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `rincon_resenasdb`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `administrador`
--

CREATE TABLE `administrador` (
  `idAdmin` int(11) NOT NULL,
  `nombreAdmin` varchar(50) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `fechaRegistro` datetime DEFAULT current_timestamp(),
  `idRolAdmin` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `administrador`
--

INSERT INTO `administrador` (`idAdmin`, `nombreAdmin`, `correo`, `contrasena`, `fechaRegistro`, `idRolAdmin`) VALUES
(2, 'testadmin', 'testadmin@test.com', '123456', '2025-09-20 19:29:03', 1),
(4, 'testeoadmin', 'testeodmin@test.com', '$2y$10$icz5LNRNmt.W.jnn9xKQOuokj8uU1z4716qwOVURS86CbK43JUkoC', '2025-09-20 19:55:36', 1);

--
-- Disparadores `administrador`
--
DELIMITER $$
CREATE TRIGGER `insert_en_cuenta2` AFTER INSERT ON `administrador` FOR EACH ROW BEGIN
    INSERT INTO cuenta (idAdmin, tipoCuenta)
    VALUES (NEW.idAdmin, 'Administrador');
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `autor`
--

CREATE TABLE `autor` (
  `idAutor` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `autor`
--

INSERT INTO `autor` (`idAutor`, `nombre`, `apellido`, `pais`) VALUES
(1, 'Gabriel', 'García Márquez', 'Colombia'),
(2, 'George', 'Orwell', 'Reino Unido'),
(3, 'Miguel', 'de Cervantes', 'España'),
(4, 'J.K.', 'Rowling', 'Reino Unido'),
(5, 'J.R.R.', 'Tolkien', 'Reino Unido'),
(6, 'Jane', 'Austen', 'Reino Unido'),
(7, 'Stephen', 'King', 'Estados Unidos'),
(8, 'Suzanne', 'Collins', 'Estados Unidos'),
(9, 'Fiódor', 'Dostoyevski', 'Rusia'),
(10, 'Dan', 'Brown', 'Estados Unidos'),
(11, 'Patrick', 'Rothfuss', 'Estados Unidos'),
(12, 'Antoine', 'de Saint-Exupéry', 'Francia'),
(13, 'Ray', 'Bradbury', 'Estados Unidos'),
(14, 'Bram', 'Stoker', 'Irlanda'),
(15, 'Ken', 'Follett', 'Reino Unido'),
(16, 'Oscar', 'Wilde', 'Irlanda'),
(17, 'Yuval', 'Noah Harari', 'Israel'),
(18, 'William', 'Peter Blatty', 'Estados Unidos'),
(19, 'Isabel', 'Allende', 'Chile'),
(20, 'Julio', 'Cortázar', 'Argentina'),
(21, 'Stib', NULL, NULL),
(22, 'Fiódor Dostoyevski', NULL, NULL),
(23, 'sasda', NULL, NULL),
(24, 'Stephen king', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuenta`
--

CREATE TABLE `cuenta` (
  `idCuenta` int(11) NOT NULL,
  `tipoCuenta` enum('Usuario','Administrador') NOT NULL,
  `idUsuario` int(11) DEFAULT NULL,
  `idAdmin` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cuenta`
--

INSERT INTO `cuenta` (`idCuenta`, `tipoCuenta`, `idUsuario`, `idAdmin`) VALUES
(1, 'Usuario', 2, NULL),
(2, 'Usuario', 3, NULL),
(3, 'Administrador', NULL, 2),
(4, 'Administrador', NULL, 4),
(5, 'Usuario', 4, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `fechapublicacion`
--

CREATE TABLE `fechapublicacion` (
  `idFechaPublicacion` int(11) NOT NULL,
  `Fecha` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `fechapublicacion`
--

INSERT INTO `fechapublicacion` (`idFechaPublicacion`, `Fecha`) VALUES
(1300, 1300),
(1320, 1320),
(1600, 1600),
(1605, 1605),
(1726, 1726),
(1762, 1762),
(1813, 1813),
(1815, 1815),
(1818, 1818),
(1838, 1838),
(1844, 1844),
(1851, 1851),
(1856, 1856),
(1857, 1857),
(1862, 1862),
(1865, 1865),
(1871, 1871),
(1876, 1876),
(1883, 1883),
(1884, 1884),
(1886, 1886),
(1890, 1890),
(1897, 1897),
(1898, 1898),
(1900, 1900),
(1934, 1934),
(1936, 1936),
(1937, 1937),
(1939, 1939),
(1943, 1943),
(1945, 1945),
(1949, 1949),
(1950, 1950),
(1951, 1951),
(1952, 1952),
(1953, 1953),
(1955, 1955),
(1957, 1957),
(1959, 1959),
(1960, 1960),
(1961, 1961),
(1963, 1963),
(1964, 1964),
(1965, 1965),
(1967, 1967),
(1971, 1971),
(1974, 1974),
(1977, 1977),
(1982, 1982),
(1984, 1984),
(1985, 1985),
(1986, 1986),
(1987, 1987),
(1988, 1988),
(1989, 1989),
(1991, 1991),
(1994, 1994),
(1995, 1995),
(1997, 1997),
(1998, 1998),
(2000, 2000),
(2001, 2001),
(2003, 2003),
(2004, 2004),
(2005, 2005),
(2007, 2007),
(2008, 2008),
(2009, 2009),
(2010, 2010),
(2011, 2011),
(2012, 2012),
(2015, 2015),
(2016, 2016),
(2018, 2018),
(2020, 2020),
(2025, 2025);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `generolibro`
--

CREATE TABLE `generolibro` (
  `idGeneroLibro` int(11) NOT NULL,
  `nombreGenero` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `generolibro`
--

INSERT INTO `generolibro` (`idGeneroLibro`, `nombreGenero`) VALUES
(13, 'Autoayuda'),
(14, 'Aventura'),
(12, 'Biografía'),
(2, 'Ciencia ficción'),
(3, 'Clásico'),
(19, 'Contemporáneo'),
(20, 'Crónica'),
(7, 'Drama'),
(11, 'Ensayo'),
(4, 'Fantasía'),
(18, 'Filosofía'),
(10, 'Histórico'),
(16, 'Humor'),
(9, 'Infantil'),
(17, 'Juvenil'),
(8, 'Misterio'),
(15, 'Poesía'),
(1, 'Realismo mágico'),
(5, 'Romance'),
(6, 'Terror');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `libro`
--

CREATE TABLE `libro` (
  `idLibro` int(11) NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `idAutor` int(11) NOT NULL,
  `idGenero` int(11) NOT NULL,
  `idAnio` int(11) NOT NULL,
  `imagen_portada` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `libro`
--

INSERT INTO `libro` (`idLibro`, `titulo`, `descripcion`, `idAutor`, `idGenero`, `idAnio`, `imagen_portada`) VALUES
(281, 'Cien años de soledad', 'Saga familiar que narra la historia de los Buendía en Macondo.', 1, 1, 1967, 'portadas/cien_anos.jpg'),
(282, '1984', 'Distopía sobre vigilancia y control político.', 2, 2, 1949, 'portadas/1984.jpg'),
(283, 'Don Quijote de la Mancha', 'El clásico que relata las aventuras de un hidalgo idealista.', 3, 3, 1605, 'portadas/don_quijote.jpg'),
(284, 'Harry Potter y la piedra filosofal', 'El joven mago comienza su vida en Hogwarts.', 4, 4, 1997, 'portadas/harry1.jpg'),
(285, 'El señor de los anillos: La comunidad del anillo', 'Inicio de la travesía para destruir el Anillo Único.', 5, 4, 1950, 'portadas/lotr1.jpg'),
(286, 'Orgullo y prejuicio', 'Historia de amor y crítica social en la Inglaterra del siglo XIX.', 6, 3, 1813, 'portadas/orgullo_prejuicio.jpg'),
(287, 'It (Eso)', 'Un grupo de amigos enfrenta a una criatura aterradora que cambia de forma.', 7, 6, 1986, 'portadas/it.jpg'),
(288, 'Los juegos del hambre', 'Historia de supervivencia en un futuro distópico.', 8, 2, 2008, 'portadas/juegos_hambre.jpg'),
(289, 'Crimen y castigo', 'La lucha moral de un hombre tras cometer un asesinato.', 9, 3, 1865, 'portadas/crimen_castigo.jpg'),
(290, 'El código Da Vinci', 'Thriller que combina arte, religión y misterio.', 10, 8, 2003, 'portadas/da_vinci.jpg'),
(291, 'El nombre del viento', 'Las memorias del héroe Kvothe, narradas en su propia voz.', 11, 4, 2007, 'portadas/nombre_viento.jpg'),
(292, 'El principito', 'Obra poética sobre la amistad, el amor y la pérdida.', 12, 9, 1943, 'portadas/principito.jpg'),
(293, 'Crónicas marcianas', 'Historias que retratan la colonización de Marte por los humanos.', 13, 2, 1950, 'portadas/cronicas_marcianas.jpg'),
(294, 'Drácula', 'El icónico relato del vampiro conde Drácula.', 14, 6, 1897, 'portadas/dracula.jpg'),
(295, 'Los pilares de la Tierra', 'Epopeya sobre la construcción de una catedral en la Edad Media.', 15, 10, 1989, 'portadas/pilares_tierra.jpg'),
(296, 'El retrato de Dorian Gray', 'Un joven vende su alma por conservar su belleza eterna.', 16, 3, 1890, 'portadas/dorian_gray.jpg'),
(297, 'Sapiens: De animales a dioses', 'Un recorrido por la historia de la humanidad.', 17, 13, 2011, 'portadas/sapiens.jpg'),
(298, 'El exorcista', 'Una niña poseída y un sacerdote enfrentan el mal absoluto.', 18, 6, 1971, 'portadas/exorcista.jpg'),
(299, 'La casa de los espíritus', 'Saga familiar marcada por el amor, el poder y lo sobrenatural.', 19, 1, 1982, 'portadas/casa_espiritus.jpg'),
(300, 'Rayuela', 'Novela innovadora sobre el amor y el absurdo existencial.', 20, 3, 1963, 'portadas/rayuela.jpg'),
(321, 'El resplandor', 'Una familia aislada en un hotel donde la locura y lo sobrenatural se mezclan.', 7, 6, 1977, 'portadas/resplandor.jpg'),
(322, 'Los juegos del destino', 'Una historia sobre segundas oportunidades y salud mental.', 8, 19, 1995, 'portadas/juegos_destino.jpg'),
(323, 'Inferno', 'Un misterio de símbolos, arte y biotecnología que amenaza al mundo.', 10, 8, 2003, 'portadas/inferno.jpg'),
(324, 'La ladrona de libros', 'Una niña roba libros para escapar de los horrores de la Segunda Guerra Mundial.', 9, 3, 1945, 'portadas/ladrona_libros.jpg'),
(325, 'Cazadores de sombras: Ciudad de hueso', 'Una joven descubre un mundo oculto lleno de demonios y cazadores.', 11, 4, 2007, 'portadas/cazadores_hueso.jpg'),
(326, 'Bajo la misma estrella', 'Una historia de amor entre dos adolescentes que enfrentan su destino.', 8, 1, 1997, 'portadas/bajo_misma_estrella.jpg'),
(327, 'Los hombres que no amaban a las mujeres', 'Misterio y crítica social en una novela de investigación sueca.', 13, 8, 2008, 'portadas/mujeres.jpg'),
(328, 'Crepúsculo', 'Historia de amor entre una humana y un vampiro.', 14, 5, 2000, 'portadas/crepusculo.jpg'),
(329, 'La sombra del viento', 'Un joven encuentra un libro que cambia su destino en la Barcelona de posguerra.', 19, 10, 2001, 'portadas/sombra_viento.jpg'),
(330, 'El niño con el pijama de rayas', 'Una amistad inocente en medio del Holocausto.', 9, 19, 1939, 'portadas/pijama_rayas.jpg'),
(331, 'Cometas en el cielo', 'Una historia de amistad y redención ambientada en Afganistán.', 17, 3, 2004, 'portadas/cometas_cielo.jpg'),
(332, 'El alquimista', 'Una fábula sobre seguir los sueños y escuchar al corazón.', 16, 1, 1988, 'portadas/alquimista.jpg'),
(333, 'Asesinato en el Orient Express', 'Un crimen en un tren y un detective en busca de la verdad.', 10, 8, 1934, 'portadas/orient_express.jpg'),
(334, 'La naranja mecánica', 'Una novela impactante sobre la violencia y el libre albedrío.', 2, 2, 1965, 'portadas/naranja_mecanica.jpg'),
(335, 'Carrie', 'Una joven con poderes telequinéticos que busca venganza.', 7, 6, 1974, 'portadas/carrie.jpg'),
(336, 'Fahrenheit 451', 'Una sociedad donde los libros están prohibidos.', 13, 2, 1953, 'portadas/fahrenheit451.jpg'),
(337, 'Cumbres borrascosas', 'Una historia de amor y odio entre dos almas atormentadas.', 6, 3, 1844, 'portadas/cumbres_borrascosas.jpg'),
(338, 'El perfume', 'Un asesino obsesionado con crear la fragancia perfecta.', 10, 8, 1985, 'portadas/perfume.jpg'),
(339, 'El diario de Ana Frank', 'El relato real de una niña durante la ocupación nazi.', 12, 12, 1943, 'portadas/ana_frank.jpg'),
(340, 'Tokio Blues (Norwegian Wood)', 'Una historia melancólica sobre el amor y la pérdida.', 19, 19, 1987, 'portadas/tokio_blues.jpg'),
(381, 'El viejo y el mar', 'Un pescador cubano enfrenta su lucha contra un enorme pez espada.', 1, 3, 1952, 'portadas/viejo_mar.jpg'),
(382, 'La metamorfosis', 'Un hombre despierta convertido en insecto, enfrentando el rechazo de su familia.', 2, 2, 1934, 'portadas/metamorfosis.jpg'),
(383, 'Matar a un ruiseñor', 'Una historia sobre la justicia y la inocencia en el sur de Estados Unidos.', 3, 3, 1960, 'portadas/ruisenor.jpg'),
(384, 'Los miserables', 'Historia de redención y justicia en la Francia del siglo XIX.', 4, 3, 1862, 'portadas/miserables.jpg'),
(385, 'La Odisea', 'El regreso de Ulises a Ítaca tras la guerra de Troya.', 5, 11, 1600, 'portadas/odisea.jpg'),
(386, 'El Hobbit', 'Bilbo Bolsón emprende una aventura inesperada junto a un grupo de enanos.', 6, 4, 1937, 'portadas/hobbit.jpg'),
(387, 'La ilíada', 'Relato épico de la guerra de Troya y la furia de Aquiles.', 7, 11, 1600, 'portadas/iliada.jpg'),
(388, 'El guardián entre el centeno', 'Un adolescente rebelde explora su identidad en Nueva York.', 8, 3, 1951, 'portadas/guardian_centeno.jpg'),
(389, 'Las aventuras de Sherlock Holmes', 'Casos de ingenio y misterio resueltos por el famoso detective.', 9, 8, 1897, 'portadas/sherlock.jpg'),
(390, 'Poemas de amor de Neruda', 'Colección poética de amor y melancolía.', 10, 15, 1939, 'portadas/neruda_amor.jpg'),
(391, 'Los cuentos de Canterbury', 'Relatos medievales contados por peregrinos en su camino a Canterbury.', 11, 11, 1605, 'portadas/canterbury.jpg'),
(392, 'El extraño caso del Dr. Jekyll y Mr. Hyde', 'Un médico experimenta con su moralidad y libera su lado oscuro.', 12, 6, 1886, 'portadas/jekyll_hyde.jpg'),
(393, 'Ana Karenina', 'La tragedia de una mujer que desafía las normas sociales por amor.', 13, 3, 1876, 'portadas/ana_karenina.jpg'),
(394, 'En llamas', 'Katniss Everdeen se convierte en símbolo de rebelión contra el Capitolio.', 14, 2, 2008, 'portadas/en_llamas.jpg'),
(395, 'Los tres mosqueteros', 'D’Artagnan y sus compañeros luchan por la justicia en la Francia del siglo XVII.', 15, 10, 1844, 'portadas/tres_mosqueteros.jpg'),
(396, 'El retrato oval', 'Una historia de Edgar Allan Poe sobre la obsesión artística y la muerte.', 16, 6, 1851, 'portadas/retrato_oval.jpg'),
(397, 'La historia interminable', 'Un niño se adentra en un libro que lo transporta a un mundo mágico.', 17, 4, 1984, 'portadas/historia_interminable.jpg'),
(398, 'El corazón delator', 'Relato psicológico de un asesino atormentado por su culpa.', 18, 6, 1844, 'portadas/corazon_delator.jpg'),
(399, 'Frankenstein', 'Una obra pionera de la ciencia ficción sobre la creación de la vida.', 19, 6, 1818, 'portadas/frankenstein.jpg'),
(400, 'Hamlet', 'La tragedia del príncipe danés que busca venganza por la muerte de su padre.', 20, 11, 1605, 'portadas/hamlet.jpg'),
(443, 'El código Da Vinci', 'Un profesor descubre un secreto oculto entre el arte y la religión.', 3, 8, 2008, 'portadas/codigo_davinci.jpg'),
(445, 'El perfume', 'Un hombre con un olfato prodigioso crea el aroma perfecto a cualquier costo.', 5, 6, 1986, 'portadas/perfume.jpg'),
(446, 'Crimen y castigo', 'Un joven estudiante comete un crimen y enfrenta las consecuencias morales.', 6, 3, 1862, 'portadas/crimen_castigo.jpg'),
(447, 'Orgullo y prejuicio', 'Una historia sobre amor y diferencias sociales en la Inglaterra del siglo XIX.', 7, 3, 1818, 'portadas/orgullo_prejuicio.jpg'),
(450, 'Harry Potter y la piedra filosofal', 'El inicio de una saga mágica en un colegio de hechicería.', 10, 4, 2008, 'portadas/harry_potter.jpg'),
(451, 'Los pilares de la tierra', 'Una catedral medieval y los destinos de quienes la construyen.', 11, 10, 1984, 'portadas/pilares_tierra.jpg'),
(452, 'El Hobbit: un viaje inesperado', 'Bilbo Bolsón emprende una aventura épica con un grupo de enanos.', 12, 4, 1937, 'portadas/hobbit2.jpg'),
(453, 'La Odisea', 'El regreso de Ulises a Ítaca tras la guerra de Troya.', 13, 11, 1600, 'portadas/odisea2.jpg'),
(454, 'Don Quijote de la Mancha', 'Las aventuras del caballero más famoso de la literatura española.', 14, 11, 1605, 'portadas/quijote2.jpg'),
(455, 'Los miserables', 'Jean Valjean busca redención en un mundo injusto.', 15, 3, 1862, 'portadas/miserables2.jpg'),
(456, 'Frankenstein', 'La historia de un científico que da vida a una criatura trágica.', 16, 6, 1818, 'portadas/frankenstein2.jpg'),
(457, 'El viejo y el mar', 'Un pescador cubano enfrenta su batalla con un gran pez.', 17, 3, 1952, 'portadas/viejo_mar2.jpg'),
(458, 'Ana Karenina', 'Una mujer desafía las normas sociales por amor.', 18, 3, 1876, 'portadas/ana_karenina2.jpg'),
(459, 'En llamas', 'Katniss Everdeen se convierte en símbolo de rebelión.', 19, 2, 2008, 'portadas/en_llamas2.jpg'),
(460, 'Hamlet', 'El príncipe danés busca vengar la muerte de su padre.', 20, 11, 1600, 'portadas/hamlet2.jpg'),
(462, 'Prueba', 'Sin descripción', 1, 1, 1900, 'sin_imagen.jpg'),
(463, 'stib', 'Sin descripción', 1, 1, 1900, 'sin_imagen.jpg'),
(464, 'prueba 500', 'Sin descripción', 1, 1, 1900, 'sin_imagen.jpg'),
(465, 'preuab stib', 'Sin descripción', 1, 1, 1900, 'sin_imagen.jpg'),
(466, 'Prueba ciencia ficcion', 'Sin descripción', 21, 2, 1900, 'sin_imagen.jpg'),
(467, 'El nombre del viento', 'Sin descripción', 21, 10, 1900, 'sin_imagen.jpg'),
(468, 'El resplandor', 'Sin descripción', 24, 6, 1900, 'sin_imagen.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lista`
--

CREATE TABLE `lista` (
  `idLista` int(11) NOT NULL,
  `idCuenta` int(11) NOT NULL,
  `nombreLista` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `fechaCreacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `listalibro`
--

CREATE TABLE `listalibro` (
  `idLista` int(11) NOT NULL,
  `idLibro` int(11) NOT NULL,
  `fechaAgregado` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `puntuacion`
--

CREATE TABLE `puntuacion` (
  `idPuntuacion` int(11) NOT NULL,
  `idCuenta` int(11) NOT NULL,
  `idLibro` int(11) NOT NULL,
  `puntuacion` int(11) DEFAULT NULL,
  `fechaPuntuacion` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `puntuacion`
--

INSERT INTO `puntuacion` (`idPuntuacion`, `idCuenta`, `idLibro`, `puntuacion`, `fechaPuntuacion`) VALUES
(2, 1, 465, 5, '2025-11-22 17:18:09'),
(3, 1, 466, 5, '2025-11-22 17:42:51'),
(4, 1, 467, 4, '2025-11-22 21:26:45'),
(5, 1, 468, 3, '2025-11-22 21:28:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `resena`
--

CREATE TABLE `resena` (
  `idResena` int(11) NOT NULL,
  `idCuenta` int(11) NOT NULL,
  `idLibro` int(11) NOT NULL,
  `comentario` text DEFAULT NULL,
  `fechaResena` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `resena`
--

INSERT INTO `resena` (`idResena`, `idCuenta`, `idLibro`, `comentario`, `fechaResena`) VALUES
(4, 1, 465, 'preua', '2025-11-21 17:46:32'),
(5, 1, 466, 'prueba ciencia ficcion', '2025-11-22 17:42:51'),
(6, 1, 467, 'prueba de libro', '2025-11-22 21:26:45'),
(7, 1, 468, 'Prueba de resena de terror', '2025-11-22 21:28:19');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roladmin`
--

CREATE TABLE `roladmin` (
  `idRolAdmin` int(11) NOT NULL,
  `nombreRol` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `roladmin`
--

INSERT INTO `roladmin` (`idRolAdmin`, `nombreRol`) VALUES
(1, 'SuperAdmin'),
(2, 'Moderador');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `idUsuario` int(11) NOT NULL,
  `nombreUsuario` varchar(50) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `fechaRegistro` datetime DEFAULT current_timestamp(),
  `idRolAdmin` int(11) NOT NULL DEFAULT 2 COMMENT 'Rol de usuario (1=Admin, 2=Usuario normal)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`idUsuario`, `nombreUsuario`, `correo`, `contrasena`, `fechaRegistro`, `idRolAdmin`) VALUES
(1, 'testeo', 'testeo@testeo.com', '123456', '2025-09-19 23:34:17', 2),
(2, 'test2', 'test2@test.com', '$2y$10$SrpvVrFXCiJ/v6EsKH343.5MNNbUx34yVH.b128j1W9EDkt.jHQhS', '2025-09-20 18:05:49', 2),
(3, 'asdf', 'test3@test.com', '$2y$10$Wzn0uKFPpUtmito08NZXxeLtb4EuCXqlfFPAk8NLXzG0IDzRFOWSG', '2025-09-20 18:51:47', 2),
(4, 'pruebastib@hotmail.com', 'pruebastib@hotmail.com', '$2y$10$oxZCqfDt74l7c/IsvdjEWOc1xkoy6i8QDnxy.8XnmKIz8pERVlcoi', '2025-10-27 00:01:52', 1);

--
-- Disparadores `usuario`
--
DELIMITER $$
CREATE TRIGGER `insert_en_cuenta` AFTER INSERT ON `usuario` FOR EACH ROW BEGIN
    INSERT INTO cuenta (idUsuario, tipoCuenta)
    VALUES (NEW.idUsuario, 'usuario');
END
$$
DELIMITER ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `administrador`
--
ALTER TABLE `administrador`
  ADD PRIMARY KEY (`idAdmin`),
  ADD UNIQUE KEY `nombreAdmin` (`nombreAdmin`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `fk_admin_rol` (`idRolAdmin`);

--
-- Indices de la tabla `autor`
--
ALTER TABLE `autor`
  ADD PRIMARY KEY (`idAutor`);

--
-- Indices de la tabla `cuenta`
--
ALTER TABLE `cuenta`
  ADD PRIMARY KEY (`idCuenta`),
  ADD KEY `fk_cuenta_usuario` (`idUsuario`),
  ADD KEY `fk_cuenta_admin` (`idAdmin`);

--
-- Indices de la tabla `fechapublicacion`
--
ALTER TABLE `fechapublicacion`
  ADD PRIMARY KEY (`idFechaPublicacion`),
  ADD UNIQUE KEY `Fecha` (`Fecha`);

--
-- Indices de la tabla `generolibro`
--
ALTER TABLE `generolibro`
  ADD PRIMARY KEY (`idGeneroLibro`),
  ADD UNIQUE KEY `nombreGenero` (`nombreGenero`);

--
-- Indices de la tabla `libro`
--
ALTER TABLE `libro`
  ADD PRIMARY KEY (`idLibro`),
  ADD KEY `fk_libro_autor` (`idAutor`),
  ADD KEY `fk_libro_genero` (`idGenero`),
  ADD KEY `fk_libro_anio` (`idAnio`);

--
-- Indices de la tabla `lista`
--
ALTER TABLE `lista`
  ADD PRIMARY KEY (`idLista`),
  ADD KEY `fk_lista_cuenta` (`idCuenta`);

--
-- Indices de la tabla `listalibro`
--
ALTER TABLE `listalibro`
  ADD PRIMARY KEY (`idLista`,`idLibro`),
  ADD KEY `fk_listalibro_libro` (`idLibro`);

--
-- Indices de la tabla `puntuacion`
--
ALTER TABLE `puntuacion`
  ADD PRIMARY KEY (`idPuntuacion`),
  ADD UNIQUE KEY `unCuentaUnLibro` (`idCuenta`,`idLibro`),
  ADD KEY `fk_puntuacion_libro` (`idLibro`);

--
-- Indices de la tabla `resena`
--
ALTER TABLE `resena`
  ADD PRIMARY KEY (`idResena`),
  ADD KEY `fk_resena_cuenta` (`idCuenta`),
  ADD KEY `fk_resena_libro` (`idLibro`);

--
-- Indices de la tabla `roladmin`
--
ALTER TABLE `roladmin`
  ADD PRIMARY KEY (`idRolAdmin`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`idUsuario`),
  ADD UNIQUE KEY `nombreUsuario` (`nombreUsuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `administrador`
--
ALTER TABLE `administrador`
  MODIFY `idAdmin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `autor`
--
ALTER TABLE `autor`
  MODIFY `idAutor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `cuenta`
--
ALTER TABLE `cuenta`
  MODIFY `idCuenta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `fechapublicacion`
--
ALTER TABLE `fechapublicacion`
  MODIFY `idFechaPublicacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2026;

--
-- AUTO_INCREMENT de la tabla `generolibro`
--
ALTER TABLE `generolibro`
  MODIFY `idGeneroLibro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `libro`
--
ALTER TABLE `libro`
  MODIFY `idLibro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=470;

--
-- AUTO_INCREMENT de la tabla `lista`
--
ALTER TABLE `lista`
  MODIFY `idLista` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `puntuacion`
--
ALTER TABLE `puntuacion`
  MODIFY `idPuntuacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `resena`
--
ALTER TABLE `resena`
  MODIFY `idResena` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `roladmin`
--
ALTER TABLE `roladmin`
  MODIFY `idRolAdmin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `idUsuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `administrador`
--
ALTER TABLE `administrador`
  ADD CONSTRAINT `fk_admin_rol` FOREIGN KEY (`idRolAdmin`) REFERENCES `roladmin` (`idRolAdmin`);

--
-- Filtros para la tabla `cuenta`
--
ALTER TABLE `cuenta`
  ADD CONSTRAINT `fk_cuenta_admin` FOREIGN KEY (`idAdmin`) REFERENCES `administrador` (`idAdmin`),
  ADD CONSTRAINT `fk_cuenta_usuario` FOREIGN KEY (`idUsuario`) REFERENCES `usuario` (`idUsuario`);

--
-- Filtros para la tabla `libro`
--
ALTER TABLE `libro`
  ADD CONSTRAINT `fk_libro_anio` FOREIGN KEY (`idAnio`) REFERENCES `fechapublicacion` (`idFechaPublicacion`),
  ADD CONSTRAINT `fk_libro_autor` FOREIGN KEY (`idAutor`) REFERENCES `autor` (`idAutor`),
  ADD CONSTRAINT `fk_libro_genero` FOREIGN KEY (`idGenero`) REFERENCES `generolibro` (`idGeneroLibro`);

--
-- Filtros para la tabla `lista`
--
ALTER TABLE `lista`
  ADD CONSTRAINT `fk_lista_cuenta` FOREIGN KEY (`idCuenta`) REFERENCES `cuenta` (`idCuenta`);

--
-- Filtros para la tabla `listalibro`
--
ALTER TABLE `listalibro`
  ADD CONSTRAINT `fk_listalibro_libro` FOREIGN KEY (`idLibro`) REFERENCES `libro` (`idLibro`),
  ADD CONSTRAINT `fk_listalibro_lista` FOREIGN KEY (`idLista`) REFERENCES `lista` (`idLista`);

--
-- Filtros para la tabla `puntuacion`
--
ALTER TABLE `puntuacion`
  ADD CONSTRAINT `fk_puntuacion_cuenta` FOREIGN KEY (`idCuenta`) REFERENCES `cuenta` (`idCuenta`),
  ADD CONSTRAINT `fk_puntuacion_libro` FOREIGN KEY (`idLibro`) REFERENCES `libro` (`idLibro`);

--
-- Filtros para la tabla `resena`
--
ALTER TABLE `resena`
  ADD CONSTRAINT `fk_resena_cuenta` FOREIGN KEY (`idCuenta`) REFERENCES `cuenta` (`idCuenta`),
  ADD CONSTRAINT `fk_resena_libro` FOREIGN KEY (`idLibro`) REFERENCES `libro` (`idLibro`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
