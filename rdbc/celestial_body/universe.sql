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
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    distance_from_earth numeric NOT NULL,
    diameter integer,
    description text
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer,
    diameter numeric NOT NULL,
    orbital_period numeric,
    has_been_reach boolean NOT NULL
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
    name character varying(100) NOT NULL,
    star_id integer,
    form_type text,
    mass numeric NOT NULL,
    radius numeric,
    orbital_period numeric,
    distance_from_star numeric,
    has_life boolean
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
    name character varying(100) NOT NULL,
    galaxy_id integer,
    star_type character varying(50),
    mass integer,
    radius integer,
    distance_from_earth numeric,
    is_a_sun boolean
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
-- Name: union_planetas_lunas; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.union_planetas_lunas (
    union_planetas_lunas_id integer NOT NULL,
    galaxy_id integer,
    star_id integer,
    name character varying(40) NOT NULL
);


ALTER TABLE public.union_planetas_lunas OWNER TO freecodecamp;

--
-- Name: union_planetas_lunas_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.union_planetas_lunas_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.union_planetas_lunas_id_seq OWNER TO freecodecamp;

--
-- Name: union_planetas_lunas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.union_planetas_lunas_id_seq OWNED BY public.union_planetas_lunas.union_planetas_lunas_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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
-- Name: union_planetas_lunas union_planetas_lunas_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.union_planetas_lunas ALTER COLUMN union_planetas_lunas_id SET DEFAULT nextval('public.union_planetas_lunas_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0, 100000, 'La mas linda');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000, 220000, 'La mas cercana');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 2730000, 60000, 'No la vamos a conocer nunca');
INSERT INTO public.galaxy VALUES (4, 'Crab', 'Helicoidal', 15000000, 100000, 'No existe');
INSERT INTO public.galaxy VALUES (5, 'Androme', 'Spiral', 8537000, 220000, NULL);
INSERT INTO public.galaxy VALUES (6, 'Gulum', 'Spiral', 6730000, 60000, NULL);
INSERT INTO public.galaxy VALUES (7, 'Messier 87', 'Elliptical', 53000000, 120000, NULL);
INSERT INTO public.galaxy VALUES (8, 'Sombrero', 'Spiral', 29000000, 50000, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 3474, 273, true);
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 224, 32, true);
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 124, 126, true);
INSERT INTO public.moon VALUES (4, 'Io', 3, 3643, 177, true);
INSERT INTO public.moon VALUES (5, 'Europa', 3, 3121, 355, false);
INSERT INTO public.moon VALUES (6, 'Ganymede', 3, 5268, 715, false);
INSERT INTO public.moon VALUES (7, 'Callisto', 3, 4820, 167, false);
INSERT INTO public.moon VALUES (8, 'Titan', 6, 5150, 159, false);
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 504, 137, false);
INSERT INTO public.moon VALUES (10, 'Mimas', 6, 396, 94, false);
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 1062, 189, false);
INSERT INTO public.moon VALUES (12, 'Dione', 6, 1123, 274, false);
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 1528, 452, false);
INSERT INTO public.moon VALUES (14, 'Proxima b I', 7, 1000, 10, false);
INSERT INTO public.moon VALUES (15, 'Proxima b II', 7, 800, 20, false);
INSERT INTO public.moon VALUES (16, 'Centauri I', 8, 1200, 15, false);
INSERT INTO public.moon VALUES (17, 'Sirius I', 9, 2000, 30, false);
INSERT INTO public.moon VALUES (18, 'Sirius II', 9, 1500, 40, false);
INSERT INTO public.moon VALUES (19, 'Betel I', 10, 2500, 50, false);
INSERT INTO public.moon VALUES (20, 'Rigel I Moon', 11, 3000, 60, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Terrestrial', 10, 10, 365, 10, true);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'Terrestrial', 107, 532, 687, 152, true);
INSERT INTO public.planet VALUES (3, 'Jupiter', 1, 'Gas giant', 317, 112, 4333, 52, false);
INSERT INTO public.planet VALUES (4, 'Mercury', 1, 'Terrestrial', 55, 383, 88, 394, false);
INSERT INTO public.planet VALUES (5, 'Venus', 1, 'Terrestrial', 135, 49, 225, 72, false);
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas giant', 952, 945, 10759, 958, false);
INSERT INTO public.planet VALUES (7, 'Proxima b', 2, 'Terrestrial', 127, 11, 112, 485, false);
INSERT INTO public.planet VALUES (8, 'Alpha Centauri Bb', 6, 'Terrestrial', 131, 100, 32, 4000, false);
INSERT INTO public.planet VALUES (9, 'Sirius Ab', 5, 'Gas giant', 3180, 550, 3650, 55, false);
INSERT INTO public.planet VALUES (10, 'Betelgeuse I', 3, 'Gas giant', 5000, 12, 6000, 60, false);
INSERT INTO public.planet VALUES (11, 'Rigel I', 4, 'Gas giant', 600, 13, 7000, 70, false);
INSERT INTO public.planet VALUES (12, 'Rigel II', 4, 'Gas giant', 7000, 140, 8000, 80, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type main-sequence (G2V)', 90, 100, 0, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 2, 'Red dwarf', 44, 54, 4, false);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 3, 'Red supergiant', 11, 764, 642, false);
INSERT INTO public.star VALUES (4, 'BlackSun', 4, 'G-type main-sequence (G2V)', 75, 100, 10, true);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 5, 'Red dwarf', 12, 14, 4, false);
INSERT INTO public.star VALUES (6, 'Betelgeuse', 7, 'Red supergiant', 110, 764, 642, false);
INSERT INTO public.star VALUES (7, 'Rigel', 7, 'Blue supergiant', 21, 789, 860, true);
INSERT INTO public.star VALUES (8, 'Sirius', 3, 'Main-sequence', 202, 171, 86, false);
INSERT INTO public.star VALUES (9, 'Alpha Centauri A', 2, 'G-type main-sequence', 11, 123, 437, false);


--
-- Data for Name: union_planetas_lunas; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.union_planetas_lunas VALUES (1, 1, 2, 'Hermosa');
INSERT INTO public.union_planetas_lunas VALUES (2, 1, 3, 'Feo');
INSERT INTO public.union_planetas_lunas VALUES (3, 2, 5, 'Bherte');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


--
-- Name: union_planetas_lunas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.union_planetas_lunas_id_seq', 3, true);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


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
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: union_planetas_lunas union_planetas_lunas_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.union_planetas_lunas
    ADD CONSTRAINT union_planetas_lunas_id_key UNIQUE (union_planetas_lunas_id);


--
-- Name: union_planetas_lunas union_planetas_lunas_id_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.union_planetas_lunas
    ADD CONSTRAINT union_planetas_lunas_id_key1 UNIQUE (union_planetas_lunas_id);


--
-- Name: union_planetas_lunas union_planetas_lunas_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.union_planetas_lunas
    ADD CONSTRAINT union_planetas_lunas_pkey PRIMARY KEY (union_planetas_lunas_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

