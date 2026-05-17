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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    guesses integer NOT NULL,
    user_id integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 663, 1);
INSERT INTO public.games VALUES (2, 404, 1);
INSERT INTO public.games VALUES (3, 553, 2);
INSERT INTO public.games VALUES (4, 834, 2);
INSERT INTO public.games VALUES (5, 19, 1);
INSERT INTO public.games VALUES (6, 28, 1);
INSERT INTO public.games VALUES (7, 680, 1);
INSERT INTO public.games VALUES (8, 15, 3);
INSERT INTO public.games VALUES (9, 160, 4);
INSERT INTO public.games VALUES (10, 309, 4);
INSERT INTO public.games VALUES (11, 430, 5);
INSERT INTO public.games VALUES (12, 708, 5);
INSERT INTO public.games VALUES (13, 547, 4);
INSERT INTO public.games VALUES (14, 586, 4);
INSERT INTO public.games VALUES (15, 681, 4);
INSERT INTO public.games VALUES (16, 867, 6);
INSERT INTO public.games VALUES (17, 235, 6);
INSERT INTO public.games VALUES (18, 864, 7);
INSERT INTO public.games VALUES (19, 285, 7);
INSERT INTO public.games VALUES (20, 207, 6);
INSERT INTO public.games VALUES (21, 290, 6);
INSERT INTO public.games VALUES (22, 844, 6);
INSERT INTO public.games VALUES (23, 14, 3);
INSERT INTO public.games VALUES (24, 676, 8);
INSERT INTO public.games VALUES (25, 728, 8);
INSERT INTO public.games VALUES (26, 94, 9);
INSERT INTO public.games VALUES (27, 468, 9);
INSERT INTO public.games VALUES (28, 273, 8);
INSERT INTO public.games VALUES (29, 525, 8);
INSERT INTO public.games VALUES (30, 29, 8);
INSERT INTO public.games VALUES (31, 6, 10);
INSERT INTO public.games VALUES (32, 96, 11);
INSERT INTO public.games VALUES (33, 218, 11);
INSERT INTO public.games VALUES (34, 902, 12);
INSERT INTO public.games VALUES (35, 820, 12);
INSERT INTO public.games VALUES (36, 825, 11);
INSERT INTO public.games VALUES (37, 5, 11);
INSERT INTO public.games VALUES (38, 300, 11);
INSERT INTO public.games VALUES (39, 98, 13);
INSERT INTO public.games VALUES (40, 801, 13);
INSERT INTO public.games VALUES (41, 655, 14);
INSERT INTO public.games VALUES (42, 712, 14);
INSERT INTO public.games VALUES (43, 399, 13);
INSERT INTO public.games VALUES (44, 132, 13);
INSERT INTO public.games VALUES (45, 471, 13);
INSERT INTO public.games VALUES (46, 254, 15);
INSERT INTO public.games VALUES (47, 500, 15);
INSERT INTO public.games VALUES (48, 682, 16);
INSERT INTO public.games VALUES (49, 390, 16);
INSERT INTO public.games VALUES (50, 62, 15);
INSERT INTO public.games VALUES (51, 267, 15);
INSERT INTO public.games VALUES (52, 663, 15);
INSERT INTO public.games VALUES (53, 239, 17);
INSERT INTO public.games VALUES (54, 352, 17);
INSERT INTO public.games VALUES (55, 293, 18);
INSERT INTO public.games VALUES (56, 627, 18);
INSERT INTO public.games VALUES (57, 872, 17);
INSERT INTO public.games VALUES (58, 293, 17);
INSERT INTO public.games VALUES (59, 927, 17);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1779040738813');
INSERT INTO public.users VALUES (2, 'user_1779040738812');
INSERT INTO public.users VALUES (3, 'jay');
INSERT INTO public.users VALUES (4, 'user_1779040835555');
INSERT INTO public.users VALUES (5, 'user_1779040835554');
INSERT INTO public.users VALUES (6, 'user_1779040915780');
INSERT INTO public.users VALUES (7, 'user_1779040915779');
INSERT INTO public.users VALUES (8, 'user_1779041004326');
INSERT INTO public.users VALUES (9, 'user_1779041004325');
INSERT INTO public.users VALUES (10, '');
INSERT INTO public.users VALUES (11, 'user_1779041256051');
INSERT INTO public.users VALUES (12, 'user_1779041256050');
INSERT INTO public.users VALUES (13, 'user_1779041505211');
INSERT INTO public.users VALUES (14, 'user_1779041505210');
INSERT INTO public.users VALUES (15, 'user_1779041514598');
INSERT INTO public.users VALUES (16, 'user_1779041514597');
INSERT INTO public.users VALUES (17, 'user_1779041642111');
INSERT INTO public.users VALUES (18, 'user_1779041642110');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 59, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 18, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

