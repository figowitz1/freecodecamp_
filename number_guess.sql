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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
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
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1784562518209', 0, NULL);
INSERT INTO public.users VALUES (3, 'user_1784562518208', 0, NULL);
INSERT INTO public.users VALUES (22, 'sdf', 1, 9);
INSERT INTO public.users VALUES (5, 'user_1784562668326', 2, 290);
INSERT INTO public.users VALUES (4, 'user_1784562668327', 5, 183);
INSERT INTO public.users VALUES (24, 'user_1784563363142', 2, 148);
INSERT INTO public.users VALUES (7, 'user_1784562709383', 2, 949);
INSERT INTO public.users VALUES (23, 'user_1784563363143', 5, 6);
INSERT INTO public.users VALUES (6, 'user_1784562709384', 5, 197);
INSERT INTO public.users VALUES (9, 'user_1784562924397', 2, 144);
INSERT INTO public.users VALUES (26, 'user_1784563434996', 2, 138);
INSERT INTO public.users VALUES (8, 'user_1784562924398', 5, 160);
INSERT INTO public.users VALUES (25, 'user_1784563434997', 5, 211);
INSERT INTO public.users VALUES (11, 'user_1784562997828', 2, 301);
INSERT INTO public.users VALUES (10, 'user_1784562997829', 5, 133);
INSERT INTO public.users VALUES (13, 'user_1784563075408', 2, 135);
INSERT INTO public.users VALUES (28, 'user_1784563441817', 2, 429);
INSERT INTO public.users VALUES (12, 'user_1784563075409', 5, 158);
INSERT INTO public.users VALUES (27, 'user_1784563441818', 5, 378);
INSERT INTO public.users VALUES (15, 'user_1784563148268', 2, 277);
INSERT INTO public.users VALUES (14, 'user_1784563148269', 5, 445);
INSERT INTO public.users VALUES (30, 'user_1784563455353', 2, 354);
INSERT INTO public.users VALUES (17, 'user_1784563161950', 2, 279);
INSERT INTO public.users VALUES (16, 'user_1784563161951', 5, 145);
INSERT INTO public.users VALUES (29, 'user_1784563455354', 5, 33);
INSERT INTO public.users VALUES (19, 'user_1784563231402', 2, 507);
INSERT INTO public.users VALUES (18, 'user_1784563231403', 5, 114);
INSERT INTO public.users VALUES (32, 'user_1784563466226', 2, 289);
INSERT INTO public.users VALUES (21, 'user_1784563240286', 2, 303);
INSERT INTO public.users VALUES (31, 'user_1784563466227', 5, 189);
INSERT INTO public.users VALUES (20, 'user_1784563240287', 5, 53);
INSERT INTO public.users VALUES (34, 'user_1784563481992', 2, 239);
INSERT INTO public.users VALUES (33, 'user_1784563481993', 5, 222);
INSERT INTO public.users VALUES (36, 'user_1784563491373', 2, 17);
INSERT INTO public.users VALUES (35, 'user_1784563491374', 5, 250);
INSERT INTO public.users VALUES (1, 'roger', 3, 6);
INSERT INTO public.users VALUES (38, 'user_1784563628508', 2, 181);
INSERT INTO public.users VALUES (37, 'user_1784563628509', 5, 101);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 38, true);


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
-- PostgreSQL database dump complete
--

