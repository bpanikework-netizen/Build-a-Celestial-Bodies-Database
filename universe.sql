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
-- Name: coolness; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.coolness (
    name character varying(10),
    coolness_id integer NOT NULL,
    coolness_level integer NOT NULL
);


ALTER TABLE public.coolness OWNER TO freecodecamp;

--
-- Name: coolness_coolness_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.coolness_coolness_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.coolness_coolness_id_seq OWNER TO freecodecamp;

--
-- Name: coolness_coolness_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.coolness_coolness_id_seq OWNED BY public.coolness.coolness_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30),
    shape character varying(30),
    distance_ly double precision NOT NULL,
    size double precision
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
    lunar_mass_eq double precision,
    diameter_km double precision,
    planet_id integer,
    fun_fact text,
    name character varying(30) NOT NULL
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
    name character varying(30) NOT NULL,
    dwarf boolean,
    moon_count integer,
    star_id integer,
    mass_mj double precision,
    possible_life boolean,
    sun_distance_au numeric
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
    mass double precision NOT NULL,
    radius double precision NOT NULL,
    spectral_type character varying(10),
    planet_count integer,
    name character varying(30),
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
-- Name: coolness coolness_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.coolness ALTER COLUMN coolness_id SET DEFAULT nextval('public.coolness_coolness_id_seq'::regclass);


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
-- Data for Name: coolness; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.coolness VALUES ('boring', 1, 1);
INSERT INTO public.coolness VALUES ('kinda cool', 2, 2);
INSERT INTO public.coolness VALUES ('cool', 3, 3);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Alcyoneus', 'elliptical', 3500000000, 242700);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'barred spiral', 2500000, 152000);
INSERT INTO public.galaxy VALUES (3, 'Backwards Galaxy', 'spiral', 111000000, NULL);
INSERT INTO public.galaxy VALUES (4, 'Ambartsumians Knot', 'interacting pair', 412000000, NULL);
INSERT INTO public.galaxy VALUES (5, 'Barnards Galaxy', 'irregular barred', 35500000, 92000);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel Galaxy', 'lenticular ring', 500000000, 188200);
INSERT INTO public.galaxy VALUES (7, 'Dusty Hand', 'barred spiral', 63760000, 119760);
INSERT INTO public.galaxy VALUES (8, 'Eye of God', 'intermediate spiral', 50330000, 145300);
INSERT INTO public.galaxy VALUES (9, 'Eye of Sauron', 'intermediate spiral', 51500000, 54300);
INSERT INTO public.galaxy VALUES (10, 'Milky Way', 'barred spiral', 0, 87400);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1.3e-06, 43, 7, 'Metis is named for the first wife of Zeus', 'Metis');
INSERT INTO public.moon VALUES (2, 2.7e-08, 16.4, 7, 'Adrastea is likely made of water ice', 'Adrastea');
INSERT INTO public.moon VALUES (3, 2.83e-05, 167, 7, 'Originally known as Jupter V the name Amalthea was not adopted until 1975', 'Amalthea');
INSERT INTO public.moon VALUES (4, 1.06e-05, 100, 7, 'Thebe has an unusually eccentric orbit due to interactions with Io', 'Thebe');
INSERT INTO public.moon VALUES (5, 1.21, 3642, 7, 'Io is the most volcanically active object in the solar system', 'Io');
INSERT INTO public.moon VALUES (6, 0.654, 4120, 7, 'Europa is thought to have a liquid water ocean beneath a crust of ice', 'Europa');
INSERT INTO public.moon VALUES (7, 2.02, 5262, 7, 'Ganymede is the subject of a popular song in the fictional Star Trek universe', 'Ganymede');
INSERT INTO public.moon VALUES (8, 1.47, 4820, 7, 'Callisto is very old', 'Callisto');
INSERT INTO public.moon VALUES (9, 0.0005, 396, 8, 'Mimas contains little rock being most composed of water ice', 'Mimas');
INSERT INTO public.moon VALUES (10, 0.0002, 504, 8, 'Enceladus is covered in a kilometers deep layer of snow making it the most reflective natural satellite in the solar system', 'Enceladus');
INSERT INTO public.moon VALUES (11, 0.008, 1062, 8, 'Tethys is the least dense moon in the entire solar system', 'Tethys');
INSERT INTO public.moon VALUES (12, 0.0015, 1132, 8, 'Dione is composed of roughly equal portions of rock and ice', 'Dione');
INSERT INTO public.moon VALUES (14, 0.21, 5149, 8, 'Titan was famously invaded in 2016 which is the subject of the popular documentary Attack on Titan', 'Titan');
INSERT INTO public.moon VALUES (13, 0.03, 1527, 8, 'Rhea is covered in ice cliffs that have such a high albedo that they are visible from space', 'Rhea');
INSERT INTO public.moon VALUES (15, 0.025, 1470, 8, 'Iapetus has a massive ridge that runs along three quarters of its equator', 'Iapetus');
INSERT INTO public.moon VALUES (16, 1, 3474, 5, 'The gravitation pull fom Luna is why there are changing tides on Terra', 'Luna');
INSERT INTO public.moon VALUES (17, 1.45e-07, 22, 6, 'Phobos and its sister moon Deimos were discovered within the same week', 'Phobos');
INSERT INTO public.moon VALUES (18, 2.04e-08, 12.5, 6, 'Deimos and its sister moon Phobos were discovered within the same week', 'Deimos');
INSERT INTO public.moon VALUES (19, 0.002, 615, 13, 'Dysnomia like formed when a large object impacted Eris', 'Dysnomoia');
INSERT INTO public.moon VALUES (20, 1.5e-20, 0.019, 11, 'Dawn is an abandonded space probe and not a natural sattalite but it is Ceres only moon', 'Dawn');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Spe', false, NULL, 5, 1.16, false, NULL);
INSERT INTO public.planet VALUES (2, 'Arion', false, NULL, 6, 9.2, false, NULL);
INSERT INTO public.planet VALUES (4, 'Venus', false, 0, 1, 0.00256, true, 0.728);
INSERT INTO public.planet VALUES (3, 'Mercury', false, 0, 1, 0.000173, false, 0.307);
INSERT INTO public.planet VALUES (5, 'Terra', false, 1, 1, 0.00314, true, 1);
INSERT INTO public.planet VALUES (6, 'Mars', false, 2, 1, 0.000338, true, 1.6661);
INSERT INTO public.planet VALUES (7, 'Jupiter', false, 97, 1, 1, false, 5.45);
INSERT INTO public.planet VALUES (8, 'Saturn', false, 274, 1, 0.299, false, 10.123);
INSERT INTO public.planet VALUES (9, 'Uranus', false, 29, 1, 0.0457, false, 20.09);
INSERT INTO public.planet VALUES (10, 'Neptune', false, 16, 1, 0.053, false, 30.33);
INSERT INTO public.planet VALUES (11, 'Ceres', true, 1, 1, 4.947e-07, false, 2.98);
INSERT INTO public.planet VALUES (12, 'Pluto', true, 5, 1, 6.896e-06, false, 49.305);
INSERT INTO public.planet VALUES (13, 'Eris', true, 1, 1, 8.79e-06, false, 97.49);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 1, 'G2V', 8, 'Sol', 10);
INSERT INTO public.star VALUES (2, 50, 55, 'LBV', NULL, 'AE Andromedae', 2);
INSERT INTO public.star VALUES (3, 50, 63, 'LBV', NULL, 'AF Andromedae', 2);
INSERT INTO public.star VALUES (4, 2000, 2000, 'LRV', NULL, 'M31-RV', 2);
INSERT INTO public.star VALUES (5, 1.4, 12.67, 'KO III', 1, '14 Andromedae', 10);
INSERT INTO public.star VALUES (6, 2.35, 7.19, 'G6III', 1, '18 Delphini', 10);


--
-- Name: coolness_coolness_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.coolness_coolness_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: coolness coolness_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.coolness
    ADD CONSTRAINT coolness_pkey PRIMARY KEY (coolness_id);


--
-- Name: coolness coolness_unique_level; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.coolness
    ADD CONSTRAINT coolness_unique_level UNIQUE (coolness_level);


--
-- Name: coolness coolness_unique_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.coolness
    ADD CONSTRAINT coolness_unique_name UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: galaxy name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT name_unique UNIQUE (name);


--
-- Name: moon name_unique_moon; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT name_unique_moon UNIQUE (name);


--
-- Name: planet name_unique_planet; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT name_unique_planet UNIQUE (name);


--
-- Name: star name_unique_star; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT name_unique_star UNIQUE (name);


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
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

