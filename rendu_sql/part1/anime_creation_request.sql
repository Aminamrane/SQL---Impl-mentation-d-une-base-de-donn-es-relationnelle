--
-- PostgreSQL database dump
--

\restrict ogaNnIsvzaUncPzigDpll4FN6pp1XR03SopzfwoaFkr3hhVoWXKQh4o8CSHk8OL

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: anime; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime (
    anime_id integer NOT NULL,
    english_name character varying(100) NOT NULL,
    score numeric(4,2) NOT NULL,
    episodes integer,
    aired_start date,
    aired_end date,
    premiered character varying(100),
    ranked integer,
    popularity integer,
    type_id integer,
    source_id integer,
    rating_id integer,
    duration_text character varying(100)
);


ALTER TABLE public.anime OWNER TO daniel;

--
-- Name: anime_anime_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.anime_anime_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.anime_anime_id_seq OWNER TO daniel;

--
-- Name: anime_anime_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.anime_anime_id_seq OWNED BY public.anime.anime_id;


--
-- Name: anime_genre; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime_genre (
    anime_id integer NOT NULL,
    genre_id integer NOT NULL
);


ALTER TABLE public.anime_genre OWNER TO daniel;

--
-- Name: anime_producer; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime_producer (
    anime_id integer NOT NULL,
    producer_id integer NOT NULL
);


ALTER TABLE public.anime_producer OWNER TO daniel;

--
-- Name: anime_studio; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime_studio (
    anime_id integer NOT NULL,
    studio_id integer NOT NULL
);


ALTER TABLE public.anime_studio OWNER TO daniel;

--
-- Name: anime_type; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.anime_type (
    type_id integer NOT NULL,
    name character varying(45) NOT NULL
);


ALTER TABLE public.anime_type OWNER TO daniel;

--
-- Name: anime_type_type_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.anime_type_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.anime_type_type_id_seq OWNER TO daniel;

--
-- Name: anime_type_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.anime_type_type_id_seq OWNED BY public.anime_type.type_id;


--
-- Name: genre; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.genre (
    genre_id integer NOT NULL,
    name character varying(45) NOT NULL
);


ALTER TABLE public.genre OWNER TO daniel;

--
-- Name: genre_genre_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.genre_genre_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genre_genre_id_seq OWNER TO daniel;

--
-- Name: genre_genre_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.genre_genre_id_seq OWNED BY public.genre.genre_id;


--
-- Name: producer; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.producer (
    producer_id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.producer OWNER TO daniel;

--
-- Name: producer_producer_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.producer_producer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.producer_producer_id_seq OWNER TO daniel;

--
-- Name: producer_producer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.producer_producer_id_seq OWNED BY public.producer.producer_id;


--
-- Name: rating; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.rating (
    rating_id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.rating OWNER TO daniel;

--
-- Name: rating_rating_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.rating_rating_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rating_rating_id_seq OWNER TO daniel;

--
-- Name: rating_rating_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.rating_rating_id_seq OWNED BY public.rating.rating_id;


--
-- Name: source; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.source (
    source_id integer NOT NULL,
    name character varying(45) NOT NULL
);


ALTER TABLE public.source OWNER TO daniel;

--
-- Name: source_source_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.source_source_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.source_source_id_seq OWNER TO daniel;

--
-- Name: source_source_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.source_source_id_seq OWNED BY public.source.source_id;


--
-- Name: studio; Type: TABLE; Schema: public; Owner: daniel
--

CREATE TABLE public.studio (
    studio_id integer NOT NULL,
    name character varying(100) NOT NULL
);


ALTER TABLE public.studio OWNER TO daniel;

--
-- Name: studio_studio_id_seq; Type: SEQUENCE; Schema: public; Owner: daniel
--

CREATE SEQUENCE public.studio_studio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.studio_studio_id_seq OWNER TO daniel;

--
-- Name: studio_studio_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: daniel
--

ALTER SEQUENCE public.studio_studio_id_seq OWNED BY public.studio.studio_id;


--
-- Name: anime anime_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime ALTER COLUMN anime_id SET DEFAULT nextval('public.anime_anime_id_seq'::regclass);


--
-- Name: anime_type type_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_type ALTER COLUMN type_id SET DEFAULT nextval('public.anime_type_type_id_seq'::regclass);


--
-- Name: genre genre_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.genre ALTER COLUMN genre_id SET DEFAULT nextval('public.genre_genre_id_seq'::regclass);


--
-- Name: producer producer_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.producer ALTER COLUMN producer_id SET DEFAULT nextval('public.producer_producer_id_seq'::regclass);


--
-- Name: rating rating_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.rating ALTER COLUMN rating_id SET DEFAULT nextval('public.rating_rating_id_seq'::regclass);


--
-- Name: source source_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.source ALTER COLUMN source_id SET DEFAULT nextval('public.source_source_id_seq'::regclass);


--
-- Name: studio studio_id; Type: DEFAULT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.studio ALTER COLUMN studio_id SET DEFAULT nextval('public.studio_studio_id_seq'::regclass);


--
-- Name: anime_genre anime_genre_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_genre
    ADD CONSTRAINT anime_genre_pkey PRIMARY KEY (anime_id, genre_id);


--
-- Name: anime anime_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT anime_pkey PRIMARY KEY (anime_id);


--
-- Name: anime_producer anime_producer_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_producer
    ADD CONSTRAINT anime_producer_pkey PRIMARY KEY (anime_id, producer_id);


--
-- Name: anime_studio anime_studio_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_studio
    ADD CONSTRAINT anime_studio_pkey PRIMARY KEY (anime_id, studio_id);


--
-- Name: anime_type anime_type_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_type
    ADD CONSTRAINT anime_type_name_key UNIQUE (name);


--
-- Name: anime_type anime_type_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_type
    ADD CONSTRAINT anime_type_pkey PRIMARY KEY (type_id);


--
-- Name: genre genre_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_name_key UNIQUE (name);


--
-- Name: genre genre_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_pkey PRIMARY KEY (genre_id);


--
-- Name: producer producer_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.producer
    ADD CONSTRAINT producer_name_key UNIQUE (name);


--
-- Name: producer producer_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.producer
    ADD CONSTRAINT producer_pkey PRIMARY KEY (producer_id);


--
-- Name: rating rating_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.rating
    ADD CONSTRAINT rating_name_key UNIQUE (name);


--
-- Name: rating rating_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.rating
    ADD CONSTRAINT rating_pkey PRIMARY KEY (rating_id);


--
-- Name: source source_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.source
    ADD CONSTRAINT source_name_key UNIQUE (name);


--
-- Name: source source_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.source
    ADD CONSTRAINT source_pkey PRIMARY KEY (source_id);


--
-- Name: studio studio_name_key; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.studio
    ADD CONSTRAINT studio_name_key UNIQUE (name);


--
-- Name: studio studio_pkey; Type: CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.studio
    ADD CONSTRAINT studio_pkey PRIMARY KEY (studio_id);


--
-- Name: anime_genre anime_genre_anime_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_genre
    ADD CONSTRAINT anime_genre_anime_id_fkey FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id);


--
-- Name: anime_genre anime_genre_genre_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_genre
    ADD CONSTRAINT anime_genre_genre_id_fkey FOREIGN KEY (genre_id) REFERENCES public.genre(genre_id);


--
-- Name: anime_producer anime_producer_anime_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_producer
    ADD CONSTRAINT anime_producer_anime_id_fkey FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id);


--
-- Name: anime_producer anime_producer_producer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_producer
    ADD CONSTRAINT anime_producer_producer_id_fkey FOREIGN KEY (producer_id) REFERENCES public.producer(producer_id);


--
-- Name: anime anime_rating_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT anime_rating_id_fkey FOREIGN KEY (rating_id) REFERENCES public.rating(rating_id);


--
-- Name: anime anime_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT anime_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.source(source_id);


--
-- Name: anime_studio anime_studio_anime_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_studio
    ADD CONSTRAINT anime_studio_anime_id_fkey FOREIGN KEY (anime_id) REFERENCES public.anime(anime_id);


--
-- Name: anime_studio anime_studio_studio_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime_studio
    ADD CONSTRAINT anime_studio_studio_id_fkey FOREIGN KEY (studio_id) REFERENCES public.studio(studio_id);


--
-- Name: anime anime_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: daniel
--

ALTER TABLE ONLY public.anime
    ADD CONSTRAINT anime_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.anime_type(type_id);


--
-- PostgreSQL database dump complete
--

\unrestrict ogaNnIsvzaUncPzigDpll4FN6pp1XR03SopzfwoaFkr3hhVoWXKQh4o8CSHk8OL

