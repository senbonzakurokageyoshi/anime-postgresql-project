--
-- PostgreSQL database dump
--

\restrict zWpB8t2zjkNRsclyh33tg88d8Cbzt10AtyHOtIcjzEKxa7JzeuViHDZpdyXNWP6

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-09 15:08:59

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 2 (class 3079 OID 33327)
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA public;


--
-- TOC entry 5148 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 33371)
-- Name: anime; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.anime (
    anime_id integer NOT NULL,
    studio_id integer,
    title character varying(100) NOT NULL,
    description text,
    release_date date,
    type character varying(50),
    age_rating character varying(10),
    rating numeric(3,1),
    episodes integer,
    seasons integer
);


ALTER TABLE public.anime OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 33378)
-- Name: anime_anime_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.anime_anime_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.anime_anime_id_seq OWNER TO postgres;

--
-- TOC entry 5150 (class 0 OID 0)
-- Dependencies: 223
-- Name: anime_anime_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.anime_anime_id_seq OWNED BY public.anime.anime_id;


--
-- TOC entry 224 (class 1259 OID 33379)
-- Name: anime_genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.anime_genres (
    anime_id integer NOT NULL,
    genre_id integer NOT NULL
);


ALTER TABLE public.anime_genres OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 33384)
-- Name: characters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.characters (
    character_id integer NOT NULL,
    name character varying(100) NOT NULL,
    anime_id integer
);


ALTER TABLE public.characters OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 33389)
-- Name: characters_character_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.characters_character_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.characters_character_id_seq OWNER TO postgres;

--
-- TOC entry 5154 (class 0 OID 0)
-- Dependencies: 226
-- Name: characters_character_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.characters_character_id_seq OWNED BY public.characters.character_id;


--
-- TOC entry 227 (class 1259 OID 33390)
-- Name: favorites; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.favorites (
    anime_id integer NOT NULL,
    user_id integer NOT NULL,
    added_date date NOT NULL
);


ALTER TABLE public.favorites OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 33396)
-- Name: genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genres (
    genre_id integer NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.genres OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 33401)
-- Name: genres_genre_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.genres_genre_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genres_genre_id_seq OWNER TO postgres;

--
-- TOC entry 5158 (class 0 OID 0)
-- Dependencies: 229
-- Name: genres_genre_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.genres_genre_id_seq OWNED BY public.genres.genre_id;


--
-- TOC entry 230 (class 1259 OID 33402)
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    review_id integer NOT NULL,
    user_id integer NOT NULL,
    anime_id integer NOT NULL,
    rating numeric(3,1),
    comment text,
    review_date date NOT NULL,
    CONSTRAINT reviews_rating_check CHECK (((rating >= (0)::numeric) AND (rating <= (10)::numeric)))
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 33412)
-- Name: reviews_review_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reviews_review_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reviews_review_id_seq OWNER TO postgres;

--
-- TOC entry 5161 (class 0 OID 0)
-- Dependencies: 231
-- Name: reviews_review_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reviews_review_id_seq OWNED BY public.reviews.review_id;


--
-- TOC entry 232 (class 1259 OID 33413)
-- Name: seiyu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.seiyu (
    seiyu_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    age integer,
    nationality character varying(50)
);


ALTER TABLE public.seiyu OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 33419)
-- Name: seiyu_character; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.seiyu_character (
    seiyu_id integer NOT NULL,
    character_id integer NOT NULL
);


ALTER TABLE public.seiyu_character OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 33424)
-- Name: seiyu_seiyu_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.seiyu_seiyu_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.seiyu_seiyu_id_seq OWNER TO postgres;

--
-- TOC entry 5165 (class 0 OID 0)
-- Dependencies: 234
-- Name: seiyu_seiyu_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.seiyu_seiyu_id_seq OWNED BY public.seiyu.seiyu_id;


--
-- TOC entry 235 (class 1259 OID 33425)
-- Name: studios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.studios (
    studio_id integer NOT NULL,
    name character varying(100) NOT NULL,
    founded_year integer,
    country character varying(50),
    CONSTRAINT studios_founded_year_check CHECK ((founded_year >= 1800))
);


ALTER TABLE public.studios OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 33431)
-- Name: studios_studio_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.studios_studio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.studios_studio_id_seq OWNER TO postgres;

--
-- TOC entry 5168 (class 0 OID 0)
-- Dependencies: 236
-- Name: studios_studio_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.studios_studio_id_seq OWNED BY public.studios.studio_id;


--
-- TOC entry 237 (class 1259 OID 33432)
-- Name: user_list_anime; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_list_anime (
    list_id integer NOT NULL,
    anime_id integer NOT NULL,
    status character varying(50)
);


ALTER TABLE public.user_list_anime OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 33437)
-- Name: user_lists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_lists (
    list_id integer NOT NULL,
    user_id integer NOT NULL,
    name character varying(100) NOT NULL,
    created_at date NOT NULL
);


ALTER TABLE public.user_lists OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 33444)
-- Name: user_lists_list_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_lists_list_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_lists_list_id_seq OWNER TO postgres;

--
-- TOC entry 5172 (class 0 OID 0)
-- Dependencies: 239
-- Name: user_lists_list_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_lists_list_id_seq OWNED BY public.user_lists.list_id;


--
-- TOC entry 240 (class 1259 OID 33445)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50) NOT NULL,
    email character varying(100) NOT NULL,
    password character varying(100) NOT NULL,
    age integer,
    registration_date date NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 33453)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- TOC entry 5175 (class 0 OID 0)
-- Dependencies: 241
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 4918 (class 2604 OID 33454)
-- Name: anime anime_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime ALTER COLUMN anime_id SET DEFAULT nextval('public.anime_anime_id_seq'::regclass);


--
-- TOC entry 4919 (class 2604 OID 33455)
-- Name: characters character_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.characters ALTER COLUMN character_id SET DEFAULT nextval('public.characters_character_id_seq'::regclass);


--
-- TOC entry 4920 (class 2604 OID 33456)
-- Name: genres genre_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres ALTER COLUMN genre_id SET DEFAULT nextval('public.genres_genre_id_seq'::regclass);


--
-- TOC entry 4921 (class 2604 OID 33457)
-- Name: reviews review_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews ALTER COLUMN review_id SET DEFAULT nextval('public.reviews_review_id_seq'::regclass);


--
-- TOC entry 4922 (class 2604 OID 33458)
-- Name: seiyu seiyu_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seiyu ALTER COLUMN seiyu_id SET DEFAULT nextval('public.seiyu_seiyu_id_seq'::regclass);


--
-- TOC entry 4923 (class 2604 OID 33459)
-- Name: studios studio_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.studios ALTER COLUMN studio_id SET DEFAULT nextval('public.studios_studio_id_seq'::regclass);


--
-- TOC entry 4924 (class 2604 OID 33460)
-- Name: user_lists list_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_lists ALTER COLUMN list_id SET DEFAULT nextval('public.user_lists_list_id_seq'::regclass);


--
-- TOC entry 4925 (class 2604 OID 33461)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 5123 (class 0 OID 33371)
-- Dependencies: 222
-- Data for Name: anime; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.anime (anime_id, studio_id, title, description, release_date, type, age_rating, rating, episodes, seasons) FROM stdin;
1	1	Spirited Away	A girl enters a magical spirit world	2001-07-20	Movie	PG	8.9	1	1
2	2	Attack on Titan	Humanity fights giant creatures called Titans	2013-04-07	TV Series	R	9.1	75	4
3	3	Fullmetal Alchemist	Brothers search for the Philosopher's Stone	2003-10-04	TV Series	PG-13	8.5	51	1
4	2	Test Anime 1	Generated anime description 1	2000-05-30	TV Series	PG-13	5.4	13	2
5	3	Test Anime 2	Generated anime description 2	2000-10-27	Movie	PG-13	7.8	1	1
6	4	Test Anime 3	Generated anime description 3	2001-03-26	TV Series	PG-13	6.3	15	4
7	1	Test Anime 4	Generated anime description 4	2001-08-23	Movie	PG-13	7.2	1	1
8	2	Test Anime 5	Generated anime description 5	2002-01-20	TV Series	PG-13	7.1	17	2
9	3	Test Anime 6	Generated anime description 6	2002-06-19	Movie	PG-13	8.8	1	1
10	4	Test Anime 7	Generated anime description 7	2002-11-16	TV Series	PG-13	5.7	19	4
11	1	Test Anime 8	Generated anime description 8	2003-04-15	Movie	PG-13	9.0	1	1
12	2	Test Anime 9	Generated anime description 9	2003-09-12	TV Series	PG-13	8.7	21	2
13	3	Test Anime 10	Generated anime description 10	2004-02-09	Movie	PG-13	8.7	1	1
14	4	Test Anime 11	Generated anime description 11	2004-07-08	TV Series	PG-13	8.6	23	4
15	1	Test Anime 12	Generated anime description 12	2004-12-05	Movie	PG-13	9.0	1	1
16	2	Test Anime 13	Generated anime description 13	2005-05-04	TV Series	PG-13	5.4	25	2
17	3	Test Anime 14	Generated anime description 14	2005-10-01	Movie	PG-13	8.0	1	1
18	4	Test Anime 15	Generated anime description 15	2006-02-28	TV Series	PG-13	5.2	27	4
19	1	Test Anime 16	Generated anime description 16	2006-07-28	Movie	PG-13	9.6	1	1
20	2	Test Anime 17	Generated anime description 17	2006-12-25	TV Series	PG-13	6.2	29	2
21	3	Test Anime 18	Generated anime description 18	2007-05-24	Movie	PG-13	9.7	1	1
22	4	Test Anime 19	Generated anime description 19	2007-10-21	TV Series	PG-13	6.1	31	4
23	1	Test Anime 20	Generated anime description 20	2008-03-19	Movie	PG-13	6.5	1	1
24	2	Test Anime 21	Generated anime description 21	2008-08-16	TV Series	PG-13	9.6	33	2
25	3	Test Anime 22	Generated anime description 22	2009-01-13	Movie	PG-13	9.9	1	1
26	4	Test Anime 23	Generated anime description 23	2009-06-12	TV Series	PG-13	9.5	35	4
27	1	Test Anime 24	Generated anime description 24	2009-11-09	Movie	PG-13	9.3	1	1
28	2	Test Anime 25	Generated anime description 25	2010-04-08	TV Series	PG-13	9.0	13	2
29	3	Test Anime 26	Generated anime description 26	2010-09-05	Movie	PG-13	5.4	1	1
30	4	Test Anime 27	Generated anime description 27	2011-02-02	TV Series	PG-13	9.1	15	4
31	1	Test Anime 28	Generated anime description 28	2011-07-02	Movie	PG-13	9.5	1	1
32	2	Test Anime 29	Generated anime description 29	2011-11-29	TV Series	PG-13	8.0	17	2
33	3	Test Anime 30	Generated anime description 30	2012-04-27	Movie	PG-13	5.1	1	1
34	4	Test Anime 31	Generated anime description 31	2012-09-24	TV Series	PG-13	8.7	19	4
35	1	Test Anime 32	Generated anime description 32	2013-02-21	Movie	PG-13	7.0	1	1
36	2	Test Anime 33	Generated anime description 33	2013-07-21	TV Series	PG-13	9.4	21	2
37	3	Test Anime 34	Generated anime description 34	2013-12-18	Movie	PG-13	6.9	1	1
38	4	Test Anime 35	Generated anime description 35	2014-05-17	TV Series	PG-13	5.6	23	4
39	1	Test Anime 36	Generated anime description 36	2014-10-14	Movie	PG-13	5.8	1	1
40	2	Test Anime 37	Generated anime description 37	2015-03-13	TV Series	PG-13	9.9	25	2
41	3	Test Anime 38	Generated anime description 38	2015-08-10	Movie	PG-13	8.6	1	1
42	4	Test Anime 39	Generated anime description 39	2016-01-07	TV Series	PG-13	6.2	27	4
43	1	Test Anime 40	Generated anime description 40	2016-06-05	Movie	PG-13	9.2	1	1
44	2	Test Anime 41	Generated anime description 41	2016-11-02	TV Series	PG-13	9.2	29	2
45	3	Test Anime 42	Generated anime description 42	2017-04-01	Movie	PG-13	7.2	1	1
46	4	Test Anime 43	Generated anime description 43	2017-08-29	TV Series	PG-13	7.3	31	4
47	1	Test Anime 44	Generated anime description 44	2018-01-26	Movie	PG-13	5.1	1	1
48	2	Test Anime 45	Generated anime description 45	2018-06-25	TV Series	PG-13	6.7	33	2
49	3	Test Anime 46	Generated anime description 46	2018-11-22	Movie	PG-13	9.3	1	1
50	4	Test Anime 47	Generated anime description 47	2019-04-21	TV Series	PG-13	8.0	35	4
\.


--
-- TOC entry 5125 (class 0 OID 33379)
-- Dependencies: 224
-- Data for Name: anime_genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.anime_genres (anime_id, genre_id) FROM stdin;
1	1
2	2
3	3
\.


--
-- TOC entry 5126 (class 0 OID 33384)
-- Dependencies: 225
-- Data for Name: characters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.characters (character_id, name, anime_id) FROM stdin;
1	Chihiro Ogino	1
2	Eren Yeager	2
3	Edward Elric	3
\.


--
-- TOC entry 5128 (class 0 OID 33390)
-- Dependencies: 227
-- Data for Name: favorites; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.favorites (anime_id, user_id, added_date) FROM stdin;
1	1	2021-02-01
2	1	2021-07-15
2	2	2022-01-05
\.


--
-- TOC entry 5129 (class 0 OID 33396)
-- Dependencies: 228
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.genres (genre_id, name) FROM stdin;
1	Fantasy
2	Action
3	Adventure
\.


--
-- TOC entry 5131 (class 0 OID 33402)
-- Dependencies: 230
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (review_id, user_id, anime_id, rating, comment, review_date) FROM stdin;
1	1	1	9.0	Beautiful visuals and touching story.	2021-02-10
2	2	2	8.5	Action-packed. Must watch.	2022-01-07
3	3	3	9.2	Amazing world-building and character arcs.	2022-04-05
4	1	1	9.5	Отличное аниме!	2026-10-21
5	2	2	8.7	Generated review 1	2023-01-08
6	3	3	8.9	Generated review 2	2023-01-15
7	1	4	5.2	Generated review 3	2023-01-22
8	2	5	8.2	Generated review 4	2023-01-29
9	3	6	6.1	Generated review 5	2023-02-05
10	1	7	9.0	Generated review 6	2023-02-12
11	2	8	7.1	Generated review 7	2023-02-19
12	3	9	9.3	Generated review 8	2023-02-26
13	1	10	9.2	Generated review 9	2023-03-05
14	2	11	9.9	Generated review 10	2023-03-12
15	3	12	6.1	Generated review 11	2023-03-19
16	1	13	5.4	Generated review 12	2023-03-26
17	2	14	7.0	Generated review 13	2023-04-02
18	3	15	7.4	Generated review 14	2023-04-09
19	1	16	8.8	Generated review 15	2023-04-16
20	2	17	7.7	Generated review 16	2023-04-23
21	3	18	7.3	Generated review 17	2023-04-30
22	1	19	6.4	Generated review 18	2023-05-07
23	2	20	9.1	Generated review 19	2023-05-14
24	3	21	6.0	Generated review 20	2023-05-21
25	1	22	6.2	Generated review 21	2023-05-28
26	2	23	6.0	Generated review 22	2023-06-04
27	3	24	8.3	Generated review 23	2023-06-11
28	1	25	8.8	Generated review 24	2023-06-18
29	2	26	6.2	Generated review 25	2023-06-25
30	3	27	7.2	Generated review 26	2023-07-02
31	1	28	8.3	Generated review 27	2023-07-09
32	2	29	10.0	Generated review 28	2023-07-16
33	3	30	9.1	Generated review 29	2023-07-23
34	1	31	5.1	Generated review 30	2023-07-30
35	2	32	9.5	Generated review 31	2023-08-06
36	3	33	7.3	Generated review 32	2023-08-13
37	1	34	6.4	Generated review 33	2023-08-20
38	2	35	7.0	Generated review 34	2023-08-27
39	3	36	6.7	Generated review 35	2023-09-03
40	1	37	9.7	Generated review 36	2023-09-10
41	2	38	9.0	Generated review 37	2023-09-17
42	3	39	8.8	Generated review 38	2023-09-24
43	1	40	6.8	Generated review 39	2023-10-01
44	2	41	9.2	Generated review 40	2023-10-08
45	3	42	9.5	Generated review 41	2023-10-15
46	1	43	7.7	Generated review 42	2023-10-22
47	2	44	9.6	Generated review 43	2023-10-29
48	3	45	8.5	Generated review 44	2023-11-05
49	1	46	8.4	Generated review 45	2023-11-12
50	2	47	6.7	Generated review 46	2023-11-19
\.


--
-- TOC entry 5133 (class 0 OID 33413)
-- Dependencies: 232
-- Data for Name: seiyu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.seiyu (seiyu_id, first_name, last_name, age, nationality) FROM stdin;
1	Rumi	Hiiragi	34	Japan
2	Yuki	Kaji	37	Japan
3	Romi	Park	50	Japan
\.


--
-- TOC entry 5134 (class 0 OID 33419)
-- Dependencies: 233
-- Data for Name: seiyu_character; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.seiyu_character (seiyu_id, character_id) FROM stdin;
1	1
2	2
3	3
\.


--
-- TOC entry 5136 (class 0 OID 33425)
-- Dependencies: 235
-- Data for Name: studios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.studios (studio_id, name, founded_year, country) FROM stdin;
1	Studio Ghibli	1985	Japan
2	Wit Studio	2012	Japan
3	Bones	1998	Japan
4	MAPPA	2011	Japan
\.


--
-- TOC entry 5138 (class 0 OID 33432)
-- Dependencies: 237
-- Data for Name: user_list_anime; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_list_anime (list_id, anime_id, status) FROM stdin;
1	1	Completed
2	2	Watching
3	2	Watching
4	3	Planning
5	3	Planning
\.


--
-- TOC entry 5139 (class 0 OID 33437)
-- Dependencies: 238
-- Data for Name: user_lists; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_lists (list_id, user_id, name, created_at) FROM stdin;
1	1	Favorite Movies	2021-01-05
2	1	Must-Watch Series	2021-08-20
3	2	Ongoing Anime	2022-02-11
4	1	Weekend Anime	2026-12-02
5	1	Weekend Anime	2026-12-02
6	2	Anime Watchlist 1	2023-01-11
7	3	Anime Watchlist 2	2023-01-21
8	1	Anime Watchlist 3	2023-01-31
9	2	Anime Watchlist 4	2023-02-10
10	3	Anime Watchlist 5	2023-02-20
11	1	Anime Watchlist 6	2023-03-02
12	2	Anime Watchlist 7	2023-03-12
13	3	Anime Watchlist 8	2023-03-22
14	1	Anime Watchlist 9	2023-04-01
15	2	Anime Watchlist 10	2023-04-11
16	3	Anime Watchlist 11	2023-04-21
17	1	Anime Watchlist 12	2023-05-01
18	2	Anime Watchlist 13	2023-05-11
19	3	Anime Watchlist 14	2023-05-21
20	1	Anime Watchlist 15	2023-05-31
21	2	Anime Watchlist 16	2023-06-10
22	3	Anime Watchlist 17	2023-06-20
23	1	Anime Watchlist 18	2023-06-30
24	2	Anime Watchlist 19	2023-07-10
25	3	Anime Watchlist 20	2023-07-20
26	1	Anime Watchlist 21	2023-07-30
27	2	Anime Watchlist 22	2023-08-09
28	3	Anime Watchlist 23	2023-08-19
29	1	Anime Watchlist 24	2023-08-29
30	2	Anime Watchlist 25	2023-09-08
31	3	Anime Watchlist 26	2023-09-18
32	1	Anime Watchlist 27	2023-09-28
33	2	Anime Watchlist 28	2023-10-08
34	3	Anime Watchlist 29	2023-10-18
35	1	Anime Watchlist 30	2023-10-28
36	2	Anime Watchlist 31	2023-11-07
37	3	Anime Watchlist 32	2023-11-17
38	1	Anime Watchlist 33	2023-11-27
39	2	Anime Watchlist 34	2023-12-07
40	3	Anime Watchlist 35	2023-12-17
41	1	Anime Watchlist 36	2023-12-27
42	2	Anime Watchlist 37	2024-01-06
43	3	Anime Watchlist 38	2024-01-16
44	1	Anime Watchlist 39	2024-01-26
45	2	Anime Watchlist 40	2024-02-05
46	3	Anime Watchlist 41	2024-02-15
47	1	Anime Watchlist 42	2024-02-25
48	2	Anime Watchlist 43	2024-03-06
49	3	Anime Watchlist 44	2024-03-16
50	1	Anime Watchlist 45	2024-03-26
\.


--
-- TOC entry 5141 (class 0 OID 33445)
-- Dependencies: 240
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, email, password, age, registration_date) FROM stdin;
1	animefan	fan@example.com	securepass	25	2020-01-10
2	otaku123	otaku@example.com	mypassword	19	2021-06-15
3	chihiro	chihiro@example.com	chihiro123	30	2022-03-20
\.


--
-- TOC entry 5177 (class 0 OID 0)
-- Dependencies: 223
-- Name: anime_anime_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.anime_anime_id_seq', 50, true);


--
-- TOC entry 5178 (class 0 OID 0)
-- Dependencies: 226
-- Name: characters_character_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.characters_character_id_seq', 3, true);


--
-- TOC entry 5179 (class 0 OID 0)
-- Dependencies: 229
-- Name: genres_genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.genres_genre_id_seq', 3, true);


--
-- TOC entry 5180 (class 0 OID 0)
-- Dependencies: 231
-- Name: reviews_review_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reviews_review_id_seq', 50, true);


--
-- TOC entry 5181 (class 0 OID 0)
-- Dependencies: 234
-- Name: seiyu_seiyu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.seiyu_seiyu_id_seq', 3, true);


--
-- TOC entry 5182 (class 0 OID 0)
-- Dependencies: 236
-- Name: studios_studio_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.studios_studio_id_seq', 4, true);


--
-- TOC entry 5183 (class 0 OID 0)
-- Dependencies: 239
-- Name: user_lists_list_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_lists_list_id_seq', 50, true);


--
-- TOC entry 5184 (class 0 OID 0)
-- Dependencies: 241
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 3, true);


--
-- TOC entry 4933 (class 2606 OID 33463)
-- Name: anime_genres anime_genres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime_genres
    ADD CONSTRAINT anime_genres_pkey PRIMARY KEY (anime_id, genre_id);


--
-- TOC entry 4929 (class 2606 OID 33465)
-- Name: anime anime_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT anime_pkey PRIMARY KEY (anime_id);


--
-- TOC entry 4935 (class 2606 OID 33467)
-- Name: characters characters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.characters
    ADD CONSTRAINT characters_pkey PRIMARY KEY (character_id);


--
-- TOC entry 4937 (class 2606 OID 33469)
-- Name: favorites favorites_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT favorites_pkey PRIMARY KEY (anime_id, user_id);


--
-- TOC entry 4939 (class 2606 OID 33471)
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (genre_id);


--
-- TOC entry 4943 (class 2606 OID 33473)
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (review_id);


--
-- TOC entry 4947 (class 2606 OID 33475)
-- Name: seiyu_character seiyu_character_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seiyu_character
    ADD CONSTRAINT seiyu_character_pkey PRIMARY KEY (seiyu_id, character_id);


--
-- TOC entry 4945 (class 2606 OID 33477)
-- Name: seiyu seiyu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seiyu
    ADD CONSTRAINT seiyu_pkey PRIMARY KEY (seiyu_id);


--
-- TOC entry 4949 (class 2606 OID 33479)
-- Name: studios studios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.studios
    ADD CONSTRAINT studios_pkey PRIMARY KEY (studio_id);


--
-- TOC entry 4951 (class 2606 OID 33481)
-- Name: user_list_anime user_list_anime_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_list_anime
    ADD CONSTRAINT user_list_anime_pkey PRIMARY KEY (list_id, anime_id);


--
-- TOC entry 4954 (class 2606 OID 33483)
-- Name: user_lists user_lists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_lists
    ADD CONSTRAINT user_lists_pkey PRIMARY KEY (list_id);


--
-- TOC entry 4956 (class 2606 OID 33485)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4958 (class 2606 OID 33487)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4960 (class 2606 OID 33489)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 4930 (class 1259 OID 33490)
-- Name: idx_anime_studio_rating; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_anime_studio_rating ON public.anime USING btree (studio_id, rating DESC);


--
-- TOC entry 4931 (class 1259 OID 33491)
-- Name: idx_anime_type_rating; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_anime_type_rating ON public.anime USING btree (type, rating DESC);


--
-- TOC entry 4940 (class 1259 OID 33492)
-- Name: idx_reviews_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reviews_date ON public.reviews USING btree (review_date);


--
-- TOC entry 4941 (class 1259 OID 33493)
-- Name: idx_reviews_user_rating; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reviews_user_rating ON public.reviews USING btree (user_id, rating DESC);


--
-- TOC entry 4952 (class 1259 OID 33494)
-- Name: idx_user_lists_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_user_lists_date ON public.user_lists USING btree (user_id, created_at);


--
-- TOC entry 4964 (class 2606 OID 33495)
-- Name: characters characters_anime_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.characters
    ADD CONSTRAINT characters_anime_id_fkey FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id);


--
-- TOC entry 4961 (class 2606 OID 33500)
-- Name: anime fk_anime_studio; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT fk_anime_studio FOREIGN KEY (studio_id) REFERENCES public.studios(studio_id);


--
-- TOC entry 4962 (class 2606 OID 33505)
-- Name: anime_genres fk_animegenres_anime; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime_genres
    ADD CONSTRAINT fk_animegenres_anime FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id);


--
-- TOC entry 4963 (class 2606 OID 33510)
-- Name: anime_genres fk_animegenres_genre; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anime_genres
    ADD CONSTRAINT fk_animegenres_genre FOREIGN KEY (genre_id) REFERENCES public.genres(genre_id);


--
-- TOC entry 4965 (class 2606 OID 33515)
-- Name: favorites fk_favorites_anime; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT fk_favorites_anime FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id);


--
-- TOC entry 4966 (class 2606 OID 33520)
-- Name: favorites fk_favorites_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT fk_favorites_user FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- TOC entry 4967 (class 2606 OID 33525)
-- Name: reviews fk_reviews_anime; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_reviews_anime FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id);


--
-- TOC entry 4968 (class 2606 OID 33530)
-- Name: reviews fk_reviews_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_reviews_user FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- TOC entry 4969 (class 2606 OID 33535)
-- Name: seiyu_character fk_seiyuchar_char; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seiyu_character
    ADD CONSTRAINT fk_seiyuchar_char FOREIGN KEY (character_id) REFERENCES public.characters(character_id);


--
-- TOC entry 4970 (class 2606 OID 33540)
-- Name: seiyu_character fk_seiyuchar_seiyu; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seiyu_character
    ADD CONSTRAINT fk_seiyuchar_seiyu FOREIGN KEY (seiyu_id) REFERENCES public.seiyu(seiyu_id);


--
-- TOC entry 4971 (class 2606 OID 33545)
-- Name: user_list_anime fk_userlistanime_anime; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_list_anime
    ADD CONSTRAINT fk_userlistanime_anime FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id);


--
-- TOC entry 4972 (class 2606 OID 33550)
-- Name: user_list_anime fk_userlistanime_list; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_list_anime
    ADD CONSTRAINT fk_userlistanime_list FOREIGN KEY (list_id) REFERENCES public.user_lists(list_id);


--
-- TOC entry 4973 (class 2606 OID 33555)
-- Name: user_lists fk_userlists_user; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_lists
    ADD CONSTRAINT fk_userlists_user FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- TOC entry 5149 (class 0 OID 0)
-- Dependencies: 222
-- Name: TABLE anime; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.anime TO group_users;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.anime TO group_managers;


--
-- TOC entry 5151 (class 0 OID 0)
-- Dependencies: 223
-- Name: SEQUENCE anime_anime_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.anime_anime_id_seq TO group_users;
GRANT ALL ON SEQUENCE public.anime_anime_id_seq TO group_managers;


--
-- TOC entry 5152 (class 0 OID 0)
-- Dependencies: 224
-- Name: TABLE anime_genres; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.anime_genres TO group_users;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.anime_genres TO group_managers;


--
-- TOC entry 5153 (class 0 OID 0)
-- Dependencies: 225
-- Name: TABLE characters; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.characters TO group_users;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.characters TO group_managers;


--
-- TOC entry 5155 (class 0 OID 0)
-- Dependencies: 226
-- Name: SEQUENCE characters_character_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.characters_character_id_seq TO group_users;
GRANT ALL ON SEQUENCE public.characters_character_id_seq TO group_managers;


--
-- TOC entry 5156 (class 0 OID 0)
-- Dependencies: 227
-- Name: TABLE favorites; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.favorites TO group_users;
GRANT SELECT ON TABLE public.favorites TO group_managers;


--
-- TOC entry 5157 (class 0 OID 0)
-- Dependencies: 228
-- Name: TABLE genres; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.genres TO group_users;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.genres TO group_managers;


--
-- TOC entry 5159 (class 0 OID 0)
-- Dependencies: 229
-- Name: SEQUENCE genres_genre_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.genres_genre_id_seq TO group_users;
GRANT ALL ON SEQUENCE public.genres_genre_id_seq TO group_managers;


--
-- TOC entry 5160 (class 0 OID 0)
-- Dependencies: 230
-- Name: TABLE reviews; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.reviews TO group_users;
GRANT SELECT ON TABLE public.reviews TO group_managers;


--
-- TOC entry 5162 (class 0 OID 0)
-- Dependencies: 231
-- Name: SEQUENCE reviews_review_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.reviews_review_id_seq TO group_users;
GRANT ALL ON SEQUENCE public.reviews_review_id_seq TO group_managers;


--
-- TOC entry 5163 (class 0 OID 0)
-- Dependencies: 232
-- Name: TABLE seiyu; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.seiyu TO group_users;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.seiyu TO group_managers;


--
-- TOC entry 5164 (class 0 OID 0)
-- Dependencies: 233
-- Name: TABLE seiyu_character; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.seiyu_character TO group_users;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.seiyu_character TO group_managers;


--
-- TOC entry 5166 (class 0 OID 0)
-- Dependencies: 234
-- Name: SEQUENCE seiyu_seiyu_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.seiyu_seiyu_id_seq TO group_users;
GRANT ALL ON SEQUENCE public.seiyu_seiyu_id_seq TO group_managers;


--
-- TOC entry 5167 (class 0 OID 0)
-- Dependencies: 235
-- Name: TABLE studios; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT ON TABLE public.studios TO group_users;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.studios TO group_managers;


--
-- TOC entry 5169 (class 0 OID 0)
-- Dependencies: 236
-- Name: SEQUENCE studios_studio_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.studios_studio_id_seq TO group_users;
GRANT ALL ON SEQUENCE public.studios_studio_id_seq TO group_managers;


--
-- TOC entry 5170 (class 0 OID 0)
-- Dependencies: 237
-- Name: TABLE user_list_anime; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.user_list_anime TO group_users;
GRANT SELECT ON TABLE public.user_list_anime TO group_managers;


--
-- TOC entry 5171 (class 0 OID 0)
-- Dependencies: 238
-- Name: TABLE user_lists; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.user_lists TO group_users;
GRANT SELECT ON TABLE public.user_lists TO group_managers;


--
-- TOC entry 5173 (class 0 OID 0)
-- Dependencies: 239
-- Name: SEQUENCE user_lists_list_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.user_lists_list_id_seq TO group_users;
GRANT ALL ON SEQUENCE public.user_lists_list_id_seq TO group_managers;


--
-- TOC entry 5174 (class 0 OID 0)
-- Dependencies: 240
-- Name: TABLE users; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.users TO group_users;
GRANT SELECT ON TABLE public.users TO group_managers;


--
-- TOC entry 5176 (class 0 OID 0)
-- Dependencies: 241
-- Name: SEQUENCE users_user_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.users_user_id_seq TO group_users;
GRANT ALL ON SEQUENCE public.users_user_id_seq TO group_managers;


--
-- TOC entry 2113 (class 826 OID 33560)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: manager_zhalgas
--

ALTER DEFAULT PRIVILEGES FOR ROLE manager_zhalgas IN SCHEMA public GRANT SELECT,USAGE ON SEQUENCES TO group_users;
ALTER DEFAULT PRIVILEGES FOR ROLE manager_zhalgas IN SCHEMA public GRANT SELECT,USAGE ON SEQUENCES TO group_managers;


-- Completed on 2026-12-09 15:09:00

--
-- PostgreSQL database dump complete
--

\unrestrict zWpB8t2zjkNRsclyh33tg88d8Cbzt10AtyHOtIcjzEKxa7JzeuViHDZpdyXNWP6

