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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age integer NOT NULL,
    diameter_km integer,
    galaxy_id integer
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comets_comet_is_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comets_comet_is_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comets_comet_is_seq OWNER TO freecodecamp;

--
-- Name: comets_comet_is_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comets_comet_is_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age integer NOT NULL,
    diameter integer,
    type character varying(40) NOT NULL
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
    name character varying(40) NOT NULL,
    diameter integer NOT NULL,
    description text,
    spherical boolean,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moons_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moons_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moons_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moons_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moons_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    diameter integer NOT NULL,
    age integer NOT NULL,
    has_moon boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planets_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planets_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planets_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    temperature integer NOT NULL,
    mass numeric(3,1) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: stars_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.stars_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.stars_star_id_seq OWNER TO freecodecamp;

--
-- Name: stars_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.stars_star_id_seq OWNED BY public.star.star_id;


--
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comets_comet_is_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moons_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planets_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.stars_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 4600, 11, 1);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 4200, 60, 1);
INSERT INTO public.comet VALUES (3, 'Encke', 4500, 5, 1);
INSERT INTO public.comet VALUES (4, 'Hyakutake', 4300, 4, 1);
INSERT INTO public.comet VALUES (5, 'Borrelly', 4400, 8, 1);
INSERT INTO public.comet VALUES (6, 'Wild 2', 4500, 5, 1);
INSERT INTO public.comet VALUES (7, 'Tempel 1', 4500, 7, 1);
INSERT INTO public.comet VALUES (8, 'Lovejoy', 4200, 2, 1);
INSERT INTO public.comet VALUES (9, 'McNaught', 4000, 25, 1);
INSERT INTO public.comet VALUES (10, 'NEOWISE', 4500, 5, 1);
INSERT INTO public.comet VALUES (11, 'PanSTARRS', 4300, 6, 1);
INSERT INTO public.comet VALUES (12, 'Intergalactic-X1', 5000, 15, 2);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 100000, 'Spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 220000, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 60000, 'Spiral');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 8000, 76000, 'Spiral');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 9000, 49000, 'Elliptical');
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 13000, 120000, 'Elliptical');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3474, 'Natural satellite of Earth, rocky and heavily cratered', true, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 22, 'Small irregular moon of Mars, very close orbit', false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 12, 'Small outer moon of Mars with smoother surface', false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 3643, 'Volcanically active moon of Jupiter', true, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 3122, 'Icy moon of Jupiter with subsurface ocean', true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5268, 'Largest moon in the solar system', true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4820, 'Heavily cratered moon of Jupiter', true, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 5150, 'Largest moon of Saturn with dense atmosphere', true, 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 1528, 'Icy moon of Saturn with many craters', true, 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', 1469, 'Two-toned moon of Saturn with dark and light sides', true, 6);
INSERT INTO public.moon VALUES (11, 'Dione', 1123, 'Small icy moon with bright cliffs', true, 6);
INSERT INTO public.moon VALUES (12, 'Tethys', 1062, 'Moon with a massive canyon system', true, 6);
INSERT INTO public.moon VALUES (13, 'Enceladus', 504, 'Geologically active moon with water geysers', true, 6);
INSERT INTO public.moon VALUES (14, 'Miranda', 471, 'Small moon of Uranus with varied terrain', true, 7);
INSERT INTO public.moon VALUES (15, 'Ariel', 1158, 'Bright icy moon of Uranus', true, 7);
INSERT INTO public.moon VALUES (16, 'Umbriel', 1169, 'Dark and heavily cratered moon of Uranus', true, 7);
INSERT INTO public.moon VALUES (17, 'Titania', 1578, 'Largest moon of Uranus', true, 7);
INSERT INTO public.moon VALUES (18, 'Oberon', 1522, 'Outer moon of Uranus with many craters', true, 7);
INSERT INTO public.moon VALUES (19, 'Triton', 2706, 'Largest moon of Neptune with retrograde orbit', true, 8);
INSERT INTO public.moon VALUES (20, 'Nereid', 340, 'Irregular moon of Neptune with eccentric orbit', false, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4879, 4500, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 12104, 4500, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 12742, 4500, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 6779, 4500, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 139820, 4500, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 116460, 4500, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 50724, 4500, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 49244, 4500, true, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 14000, 4800, false, 2);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 30000, 4000, false, 3);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 143000, 5000, false, 4);
INSERT INTO public.planet VALUES (12, 'Gliese 581g', 18000, 7000, false, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 5778, 1.0, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 9949, 2.1, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri', 5790, 1.1, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 3500, 20.0, 2);
INSERT INTO public.star VALUES (5, 'Rigel', 12100, 21.0, 2);
INSERT INTO public.star VALUES (6, 'Vega', 9600, 2.1, 3);


--
-- Name: comets_comet_is_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comets_comet_is_seq', 12, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moons_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moons_moon_id_seq', 20, true);


--
-- Name: planets_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planets_planet_id_seq', 12, true);


--
-- Name: stars_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.stars_star_id_seq', 6, true);


--
-- Name: comet comets_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comets_name_key UNIQUE (name);


--
-- Name: comet comets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comets_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planets_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_name_key UNIQUE (name);


--
-- Name: planet planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: comet comets_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comets_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon moons_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planets_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star stars_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT stars_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

