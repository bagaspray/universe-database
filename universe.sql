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
    description text,
    age_in_billions_of_years numeric(4,2) NOT NULL,
    number_of_stars integer,
    has_life boolean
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
-- Name: geosphere; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.geosphere (
    geosphere_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    thickness_in_km integer,
    solid_state boolean,
    planet_id integer
);


ALTER TABLE public.geosphere OWNER TO freecodecamp;

--
-- Name: geosphere_geosphere_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.geosphere_geosphere_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.geosphere_geosphere_id_seq OWNER TO freecodecamp;

--
-- Name: geosphere_geosphere_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.geosphere_geosphere_id_seq OWNED BY public.geosphere.geosphere_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    diameter_in_km integer,
    has_subsurface_ocean boolean,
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
    name character varying(50) NOT NULL,
    description text,
    diameter_in_km integer,
    temperature_in_celcius integer,
    in_solar_system boolean,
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
    name character varying(50) NOT NULL,
    description text,
    age_in_billions_of_years numeric(4,2),
    temperature_in_kelvin integer,
    has_life boolean,
    has_exoplanets boolean,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: stars_stars_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.stars_stars_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.stars_stars_id_seq OWNER TO freecodecamp;

--
-- Name: stars_stars_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.stars_stars_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: geosphere geosphere_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.geosphere ALTER COLUMN geosphere_id SET DEFAULT nextval('public.geosphere_geosphere_id_seq'::regclass);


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

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.stars_stars_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy; a barred spiral disk containing Earth solar system', 13.60, 400, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The nearest large spiral neighbor to the Milky Way, on a future collision course with us', 10.00, 1000, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A smaller spiral galaxy in the Local Group, known for its high concentration of dark matter', 10.00, 40, true);
INSERT INTO public.galaxy VALUES (4, 'Cigar Galaxy', 'A classic starburst galaxy undergoing intense star formation triggered by gravitational tidal forces', 13.00, 30, true);
INSERT INTO public.galaxy VALUES (5, 'Messier 87', 'A giant, supermassive elliptical galaxy housing one of the most well-known central black holes', 13.20, 100000, false);
INSERT INTO public.galaxy VALUES (6, 'MACS2129-1', 'A massive, fast-spinning disk galaxy that ran out of gas and shut down very early in cosmic history', 10.80, 200, false);


--
-- Data for Name: geosphere; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.geosphere VALUES (1, 'Inner Core', 'A superdense solid metal ball kept solid by intense gravitational pressure', 1220, true, 3);
INSERT INTO public.geosphere VALUES (2, 'Outer Core', 'A swirling liquid iron and nickel layer responsible for Earth magnetic field', 2260, false, 3);
INSERT INTO public.geosphere VALUES (3, 'Lower Mantle', 'A dense hot solid rock zone under immense pressure deep inside Earth', 2200, true, 3);
INSERT INTO public.geosphere VALUES (4, 'Upper Mantle', 'The solid silicate rock layer stretching down beneath the crust structures', 670, true, 3);
INSERT INTO public.geosphere VALUES (5, 'Asthenosphere', 'A semi fluid hot plastic layer that allows tectonic plates to move around', 180, false, 3);
INSERT INTO public.geosphere VALUES (6, 'Lithosphere', 'The rigid outer block combining the crust and the topmost brittle mantle', 100, true, 3);
INSERT INTO public.geosphere VALUES (7, 'Crust ', 'The outermost rocky shell where all continents and oceans reside', 35, true, 3);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Earth only natural satellite responsible for driving ocean tides', 3474, false, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'The larger of the two Martian moons resembling a cratered asteroid', 22, false, 3);
INSERT INTO public.moon VALUES (3, 'Deimos', 'The smallest moon of Mars with a highly smooth and dusty surface', 12, false, 3);
INSERT INTO public.moon VALUES (4, 'Io', 'A moon of Jupiter known as the most volcanically active body in the Solar System', 3643, false, 3);
INSERT INTO public.moon VALUES (5, 'Europa', 'A Jovian moon with a cracked icy crust hiding a massive saltwater ocean underneath', 3122, true, 3);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'The largest moon in the Solar System even bigger than the planet Mercury', 5268, true, 3);
INSERT INTO public.moon VALUES (7, 'Titan', 'The largest moon of Saturn with a thick nitrogen atmosphere and liquid methane lakes', 5150, true, 3);
INSERT INTO public.moon VALUES (8, 'Enceladus', 'A small icy moon of Saturn that shoots spectacular water geysers into space', 504, true, 3);
INSERT INTO public.moon VALUES (9, 'Mimas', 'A Saturnian moon famous for its giant crater Herschel making it look like the Death Star', 396, true, 3);
INSERT INTO public.moon VALUES (10, 'Iapetus', 'A unique dual colored moon of Saturn with a massive mountain ridge along its equator', 1469, false, 3);
INSERT INTO public.moon VALUES (11, 'Rhea', 'The second largest moon of Saturn mostly composed of water ice and rock', 1527, false, 3);
INSERT INTO public.moon VALUES (12, 'Dione', 'A heavily cratered Saturnian moon showing bright wispy ice cliffs on its surface', 1123, false, 3);
INSERT INTO public.moon VALUES (13, 'Tethys', 'A moon of Saturn featuring a giant canyon valley that stretches across its globe', 1062, false, 3);
INSERT INTO public.moon VALUES (14, 'Hyperion', 'A deeply cratered sponge like moon of Saturn that tumbles chaotically in orbit', 270, false, 3);
INSERT INTO public.moon VALUES (15, 'Miranda', 'A moon of Uranus with the most extreme disrupted geological landscape seen in space', 471, false, 3);
INSERT INTO public.moon VALUES (16, 'Titania', 'The largest moon of Uranus featuring massive fault valleys and craters', 1578, false, 3);
INSERT INTO public.moon VALUES (17, 'Oberon', 'The outermost large moon of Uranus heavily cratered with dark icy patches', 1523, false, 3);
INSERT INTO public.moon VALUES (18, 'Ariel', 'The brightest moon of Uranus showing signs of recent geological cracking and valleys', 1158, false, 3);
INSERT INTO public.moon VALUES (19, 'Triton', 'The largest moon of Neptune with nitrogen geysers that orbits backward around its planet', 2707, true, 3);
INSERT INTO public.moon VALUES (20, 'Charon', 'The massive moon of Pluto that is so big they orbit each other like a double planet', 1212, false, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'The smallest planet in our solar system and the closest to the Sun', 4879, 167, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'A planet with a thick toxic atmosphere that traps heat making it the hottest', 12104, 464, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet and the only known world in the universe to harbor life', 12742, 15, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'A dusty cold desert world with a very thin atmosphere known as the Red Planet', 6779, -62, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'A massive gas giant and the largest planet in our solar system', 139820, -108, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'A gas giant adorned with a dazzling and complex system of icy rings', 116460, -139, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'An ice giant unique for its extreme nearly ninety degree tilt on its axis', 50724, -197, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'The most distant planet in our solar system known for its supersonic winds', 49244, -201, true, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 'The closest known exoplanet to Earth orbiting in the habitable zone of its star', 13124, -39, false, 1);
INSERT INTO public.planet VALUES (10, 'Kepler-186f', 'The first validated Earth sized planet orbiting a distant star habitable zone', 14908, -85, false, 1);
INSERT INTO public.planet VALUES (11, 'HD 189733b', 'A deep blue gas giant where it rains molten glass sideways in howling winds', 162700, 927, false, 1);
INSERT INTO public.planet VALUES (12, '55 Cancri e', 'A super Earth so close to its star that its surface is likely covered in lava', 24082, 2400, false, 1);
INSERT INTO public.planet VALUES (13, 'WASP-12b', 'A doomed hot Jupiter that is being stretched and slowly eaten by its parent star', 256000, 2210, false, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our home star and the center of the Solar System', 4.60, 5778, true, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'The closest star to our Solar System, a small red dwarf', 4.80, 3042, false, true, 1);
INSERT INTO public.star VALUES (3, 'Sirius A', 'The brightest star in Earth night sky, also known as the Dog Star', 0.20, 9940, false, false, 1);
INSERT INTO public.star VALUES (4, 'Vega', 'A bright blue-white star used as a baseline for measuring stellar brightness', 0.45, 9602, false, true, 1);
INSERT INTO public.star VALUES (5, 'Vega', 'A bright blue-white star used as a baseline for measuring stellar brightness', 0.45, 9602, false, true, 1);
INSERT INTO public.star VALUES (6, 'Betelgeuse', 'A massive red supergiant in Orion constellation approaching the end of its life', 0.01, 3600, false, false, 1);
INSERT INTO public.star VALUES (7, 'Antares', 'A huge reddish star often called the heart of the Scorpio constellation', 0.01, 3400, false, false, 1);
INSERT INTO public.star VALUES (8, 'Kepler-186', 'A distant red dwarf star confirmed to host an Earth-sized planet in its habitable zone', 4.00, 3788, false, true, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: geosphere_geosphere_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.geosphere_geosphere_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: stars_stars_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.stars_stars_id_seq', 8, true);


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
-- Name: geosphere geosphere_geosphere_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.geosphere
    ADD CONSTRAINT geosphere_geosphere_id_key UNIQUE (geosphere_id);


--
-- Name: geosphere geosphere_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.geosphere
    ADD CONSTRAINT geosphere_pkey PRIMARY KEY (geosphere_id);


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
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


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
-- Name: geosphere geosphere_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.geosphere
    ADD CONSTRAINT geosphere_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

