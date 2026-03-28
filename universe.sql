--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    description text NOT NULL,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric,
    distance_from_earth integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: galaxy_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_types (
    galaxy_types_id integer NOT NULL,
    name character varying,
    is_dangerous boolean NOT NULL
);


ALTER TABLE public.galaxy_types OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_types_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_types_galaxy_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_types_galaxy_types_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_types_galaxy_types_id_seq OWNED BY public.galaxy_types.galaxy_types_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric,
    distance_from_earth integer,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric,
    distance_from_earth integer,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric,
    distance_from_earth integer,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_types galaxy_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types ALTER COLUMN galaxy_types_id SET DEFAULT nextval('public.galaxy_types_galaxy_types_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milchstraße', 'Unsere Heimatgalaxie, eine Balkenspiralgalaxie', true, false, 13600, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Größte Galaxie der lokalen Gruppe, Kollisionskurs mit Milchstraße', false, false, 10100, 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Drittgrößte Galaxie der lokalen Gruppe', false, false, 11000, 3000000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Spiralgalaxie mit auffälligem Staubring und hellem Kern', false, false, 13250, 29350000);
INSERT INTO public.galaxy VALUES (5, 'Magellansche Wolke', 'Irreguläre Zwerggalaxie, Begleiter der Milchstraße', false, false, 3000, 163000);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'Klassische Spiralgalaxie, stark mit NGC 5195 interagierend', false, false, 12000, 23160000);


--
-- Data for Name: galaxy_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_types VALUES (1, 'Groß', false);
INSERT INTO public.galaxy_types VALUES (2, 'Mittel', false);
INSERT INTO public.galaxy_types VALUES (3, 'Klein', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Mond', 'Einziger natürlicher Satellit der Erde, beeinflusst Gezeiten', false, true, 4500, 1, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Größerer der zwei Marsmonde, sehr niedrige Umlaufbahn', false, false, 4500, 225001, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Kleinerer Marsmond, unregelmäßige Form', false, false, 4500, 225002, 2);
INSERT INTO public.moon VALUES (4, 'Io', 'Vulkanisch aktivster Körper im Sonnensystem', false, false, 4500, 628001, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Eismond mit unterirdischem Ozean, mögliches Leben', false, true, 4500, 628002, 5);
INSERT INTO public.moon VALUES (6, 'Ganymed', 'Größter Mond im Sonnensystem, größer als Merkur', false, true, 4500, 628003, 5);
INSERT INTO public.moon VALUES (7, 'Kallisto', 'Stark kraterierter Mond, älteste Oberfläche im Sonnensystem', false, true, 4500, 628004, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Einziger Mond mit dichter Atmosphäre und Seen aus Methan', false, true, 4500, 1275001, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Eismond mit aktiven Wassergeysiren am Südpol', false, true, 4500, 1275002, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Saturnmond mit riesigem Einschlagkrater, erinnert an Todesstern', false, false, 4500, 1275003, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'Zweitgrößter Saturnmond, besteht hauptsächlich aus Wassereis', false, true, 4500, 1275004, 6);
INSERT INTO public.moon VALUES (12, 'Dione', 'Saturnmond mit hellen Eisklippen und Schluchten', false, true, 4500, 1275005, 6);
INSERT INTO public.moon VALUES (13, 'Tethys', 'Saturnmond mit riesigem Graben Ithaca Chasma', false, true, 4500, 1275006, 6);
INSERT INTO public.moon VALUES (14, 'Triton', 'Größter Neptunmond, retrograde Umlaufbahn, geysirartiger Stickstoff', false, true, 4500, 2100001, 8);
INSERT INTO public.moon VALUES (15, 'Nereide', 'Unregelmäßiger Neptunmond mit stark elliptischer Bahn', false, false, 4500, 2100002, 8);
INSERT INTO public.moon VALUES (16, 'Titania', 'Größter Uranusmond, Oberfläche aus Eis und Gestein', false, true, 4500, 2000001, 7);
INSERT INTO public.moon VALUES (17, 'Oberon', 'Zweitgrößter Uranusmond, viele Einschlagkrater', false, true, 4500, 2000002, 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 'Uranusmond mit jüngster und hellster Oberfläche', false, true, 4500, 2000003, 7);
INSERT INTO public.moon VALUES (19, 'Umbriel', 'Dunkler Uranusmond mit mysteriösem hellem Ring', false, false, 4500, 2000004, 7);
INSERT INTO public.moon VALUES (20, 'Miranda', 'Kleinster Uranusmond mit extremen Schluchten bis 20 km Tiefe', false, false, 4500, 2000005, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Erde', 'Einziger bekannter Planet mit intelligentem Leben', true, true, 4500, 0, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Roter Planet mit den höchsten Vulkanen des Sonnensystems', false, true, 4500, 225000, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 'Heißester Planet, dichte Schwefelsäureatmosphäre', false, true, 4500, 41000, 1);
INSERT INTO public.planet VALUES (4, 'Merkur', 'Kleinster Planet, extremste Temperaturschwankungen', false, true, 4500, 91700, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Größter Planet des Sonnensystems, Gasriese', false, true, 4500, 628000, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Bekannt für sein ausgeprägtes Ringsystem', false, true, 4500, 1275000, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Eisriese mit axialer Neigung von 98 Grad', false, true, 4500, 2000000, 1);
INSERT INTO public.planet VALUES (8, 'Neptun', 'Eisriese mit stärksten Winden im Sonnensystem', false, true, 4500, 2100000, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Erdähnlicher Exoplanet in der habitablen Zone', false, true, 4850, 2140000, 4);
INSERT INTO public.planet VALUES (10, 'Proxima c', 'Zweiter Exoplanet um Proxima Centauri, Supererde', false, true, 4850, 2140001, 4);
INSERT INTO public.planet VALUES (11, 'Alpha Cb', 'Exoplanet im Alpha-Centauri-System, erdähnlich', false, true, 6000, 2140002, 5);
INSERT INTO public.planet VALUES (12, 'Sirius Ab', 'Heißer Gesteinsplanet nahe dem Weißen Zwerg Sirius B', false, true, 2400, 2140003, 2);
INSERT INTO public.planet VALUES (13, 'Kepler-438b', 'Einer der erdähnlichsten bekannten Exoplaneten', false, true, 8900, 2140004, 3);
INSERT INTO public.planet VALUES (14, 'Kepler-442b', 'Supererde in der habitablen Zone ihres Sterns', false, true, 2900, 2140005, 3);
INSERT INTO public.planet VALUES (15, 'Rigel Pb', 'Riesiger Gasplanet um den blauen Überriesen Rigel', false, true, 800, 2140006, 6);
INSERT INTO public.planet VALUES (16, 'Betelgeuse Pb', 'Gasriese in weitem Orbit um Betelgeuse', false, true, 600, 2140007, 3);
INSERT INTO public.planet VALUES (17, 'Wüstenplanet X', 'Extremer Wüstenplanet mit gelegentlichen Sandstürmen', false, true, 3200, 2140008, 2);
INSERT INTO public.planet VALUES (18, 'Eisplanet Kryos', 'Vollständig von Eis bedeckter Planet mit unterirdischem Ozean', false, true, 5100, 2140009, 5);
INSERT INTO public.planet VALUES (19, 'Lavawelt Ignis', 'Junger Planet mit permanenter vulkanischer Aktivität', false, true, 200, 2140010, 6);
INSERT INTO public.planet VALUES (20, 'Ozeanplanet Aqua', 'Vollständig von tiefem Ozean bedeckter Wasserplanet', false, true, 4100, 2140011, 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sonne', 'Zentralstern unseres Sonnensystems, Typ G-Zwerg', true, true, 4600, 0, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Hellster Stern am Nachthimmel, Doppelsternsystem', false, true, 2400, 9, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Roter Überriese im Sternbild Orion, kurz vor Supernova', false, true, 800, 700, 1);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 'Nächster Stern zur Sonne, Roter Zwerg', false, true, 4850, 4, 1);
INSERT INTO public.star VALUES (5, 'Alpha Centauri', 'Doppelsternsystem, dritthellster Stern am Himmel', false, true, 6000, 4, 1);
INSERT INTO public.star VALUES (6, 'Rigel', 'Blau-weißer Überriese im Sternbild Orion', false, true, 800, 860000, 2);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_types_galaxy_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_types_galaxy_types_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 20, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy description; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT description UNIQUE (description);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy_types galaxy_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types
    ADD CONSTRAINT galaxy_types_pkey PRIMARY KEY (galaxy_types_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: galaxy_types name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types
    ADD CONSTRAINT name UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon uq_moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT uq_moon_name UNIQUE (name);


--
-- Name: planet uq_planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT uq_planet_name UNIQUE (name);


--
-- Name: star uq_star_description; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT uq_star_description UNIQUE (description);


--
-- Name: star fk_galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star_id; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

