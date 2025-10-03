--
-- PostgreSQL database dump
--

\restrict 3dqw5cSNUNoe6t58UXf8QbofXTKgCvhGfxcg6atJOS32aAmCzFV67BlhkgZMzB0

-- Dumped from database version 16.10
-- Dumped by pg_dump version 16.10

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

--
-- Data for Name: anime_type; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.anime_type (type_id, name) FROM stdin;
1	TV
2	Movie
\.


--
-- Data for Name: rating; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.rating (rating_id, name) FROM stdin;
1	R - 17+ (violence & profanity)
2	PG-13 - Teens 13 or older
\.


--
-- Data for Name: source; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.source (source_id, name) FROM stdin;
1	Original
2	Manga
\.


--
-- Data for Name: anime; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.anime (anime_id, english_name, score, episodes, aired_start, aired_end, premiered, ranked, popularity, type_id, source_id, rating_id, duration_text) FROM stdin;
1	Cowboy Bebop	8.78	26	1998-04-03	1999-04-24	Spring 1998	28	39	1	1	1	24 min. per ep
2	Cowboy Bebop:The Movie	8.39	1	2001-09-01	\N	\N	159	518	2	1	1	1 hr. 55 min.
3	Naruto	7.91	220	2002-10-03	2007-02-08	Fall 2002	660	8	1	2	2	23 min. per ep.
4	One Piece	8.52	\N	1999-10-20	\N	Fall 1999	95	31	1	2	2	24 min.
5	Mobile Suit Gundam SEED	7.79	50	2002-10-05	2003-09-27	Fall 2002	850	1057	1	1	1	24 min. per ep.
6	Mobile Suit Gundam SEED Destiny	7.22	50	2004-10-09	2005-10-01	Fall 2004	2687	1530	1	1	1	24 min. per ep.
\.


--
-- Data for Name: genre; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.genre (genre_id, name) FROM stdin;
1	Action
2	Adventure
3	Drama
4	Sci-Fi
5	Space
6	Shounen
7	Military
\.


--
-- Data for Name: anime_genre; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.anime_genre (anime_id, genre_id) FROM stdin;
1	1
1	2
1	3
1	4
1	5
2	1
2	3
2	4
2	5
3	1
3	2
3	6
4	1
4	2
4	6
5	1
5	3
5	4
5	5
5	7
6	1
6	3
6	4
6	5
6	7
\.


--
-- Data for Name: producer; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.producer (producer_id, name) FROM stdin;
1	Bandai Visual
2	Sunrise
3	TV Tokyo
4	Shueisha
5	Fuji TV
6	Sotsu
7	Sony Music Entertainment
\.


--
-- Data for Name: anime_producer; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.anime_producer (anime_id, producer_id) FROM stdin;
1	1
2	1
2	2
3	3
3	4
4	4
4	5
5	6
5	7
6	6
6	7
\.


--
-- Data for Name: studio; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.studio (studio_id, name) FROM stdin;
1	Sunrise
2	Bones
3	Studio Pierrot
4	Toei Animation
\.


--
-- Data for Name: anime_studio; Type: TABLE DATA; Schema: public; Owner: daniel
--

COPY public.anime_studio (anime_id, studio_id) FROM stdin;
1	1
2	2
3	3
4	4
5	1
6	1
\.


--
-- Name: anime_anime_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.anime_anime_id_seq', 1, false);


--
-- Name: anime_type_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.anime_type_type_id_seq', 2, true);


--
-- Name: genre_genre_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.genre_genre_id_seq', 7, true);


--
-- Name: producer_producer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.producer_producer_id_seq', 7, true);


--
-- Name: rating_rating_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.rating_rating_id_seq', 2, true);


--
-- Name: source_source_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.source_source_id_seq', 2, true);


--
-- Name: studio_studio_id_seq; Type: SEQUENCE SET; Schema: public; Owner: daniel
--

SELECT pg_catalog.setval('public.studio_studio_id_seq', 4, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 3dqw5cSNUNoe6t58UXf8QbofXTKgCvhGfxcg6atJOS32aAmCzFV67BlhkgZMzB0

