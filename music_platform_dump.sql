--
-- PostgreSQL database dump
--

\restrict DpLysOhoUCEoRrLVzmiblCDh0eNYfmciBgghxjBMmMcMqLiWG0562sewf95kPaZ

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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
-- Name: enum_composition_suggestions_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_composition_suggestions_status AS ENUM (
    'pending',
    'approved',
    'rejected'
);


ALTER TYPE public.enum_composition_suggestions_status OWNER TO postgres;

--
-- Name: enum_recordings_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_recordings_status AS ENUM (
    'processing',
    'completed',
    'failed'
);


ALTER TYPE public.enum_recordings_status OWNER TO postgres;

--
-- Name: enum_users_role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.enum_users_role AS ENUM (
    'musician',
    'admin'
);


ALTER TYPE public.enum_users_role OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: achievements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.achievements (
    id integer NOT NULL,
    code character varying(50) NOT NULL,
    title character varying(150) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.achievements OWNER TO postgres;

--
-- Name: achievements_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.achievements_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.achievements_id_seq OWNER TO postgres;

--
-- Name: achievements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.achievements_id_seq OWNED BY public.achievements.id;


--
-- Name: composition_suggestions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.composition_suggestions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    title character varying(200) NOT NULL,
    composer character varying(150) NOT NULL,
    instrument character varying(100),
    difficulty character varying(30) DEFAULT 'Легкий'::character varying NOT NULL,
    midi_path character varying(500),
    reference_audio_path character varying(500),
    sheet_file_path character varying(500),
    status public.enum_composition_suggestions_status DEFAULT 'pending'::public.enum_composition_suggestions_status,
    created_at timestamp with time zone
);


ALTER TABLE public.composition_suggestions OWNER TO postgres;

--
-- Name: composition_suggestions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.composition_suggestions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.composition_suggestions_id_seq OWNER TO postgres;

--
-- Name: composition_suggestions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.composition_suggestions_id_seq OWNED BY public.composition_suggestions.id;


--
-- Name: compositions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.compositions (
    id integer NOT NULL,
    title character varying(200) NOT NULL,
    composer character varying(150) NOT NULL,
    instrument character varying(100) NOT NULL,
    difficulty character varying(30) DEFAULT 'Легкий'::character varying,
    material_type character varying(30) DEFAULT 'composition'::character varying NOT NULL,
    midi_path character varying(500),
    reference_audio_path character varying(500),
    sheet_file_path character varying(500),
    sheet_notes text,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.compositions OWNER TO postgres;

--
-- Name: compositions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.compositions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.compositions_id_seq OWNER TO postgres;

--
-- Name: compositions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.compositions_id_seq OWNED BY public.compositions.id;


--
-- Name: errors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.errors (
    id integer NOT NULL,
    report_id integer NOT NULL,
    type character varying(50) NOT NULL,
    description text NOT NULL,
    expected_value character varying(100),
    actual_value character varying(100),
    time_sec double precision
);


ALTER TABLE public.errors OWNER TO postgres;

--
-- Name: errors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.errors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.errors_id_seq OWNER TO postgres;

--
-- Name: errors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.errors_id_seq OWNED BY public.errors.id;


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    id integer NOT NULL,
    user_id integer NOT NULL,
    type character varying(50) NOT NULL,
    title character varying(200) NOT NULL,
    is_read boolean DEFAULT false,
    link character varying(300),
    created_at timestamp with time zone
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.notifications_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.notifications_id_seq OWNER TO postgres;

--
-- Name: notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.notifications_id_seq OWNED BY public.notifications.id;


--
-- Name: recommendations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recommendations (
    id integer NOT NULL,
    user_id integer NOT NULL,
    report_id integer,
    text text NOT NULL,
    created_at timestamp with time zone
);


ALTER TABLE public.recommendations OWNER TO postgres;

--
-- Name: recommendations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.recommendations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.recommendations_id_seq OWNER TO postgres;

--
-- Name: recommendations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.recommendations_id_seq OWNED BY public.recommendations.id;


--
-- Name: recordings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recordings (
    id integer NOT NULL,
    user_id integer NOT NULL,
    composition_id integer NOT NULL,
    audio_path character varying(500) NOT NULL,
    status public.enum_recordings_status DEFAULT 'processing'::public.enum_recordings_status,
    uploaded_at timestamp with time zone
);


ALTER TABLE public.recordings OWNER TO postgres;

--
-- Name: recordings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.recordings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.recordings_id_seq OWNER TO postgres;

--
-- Name: recordings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.recordings_id_seq OWNED BY public.recordings.id;


--
-- Name: reports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reports (
    id integer NOT NULL,
    recording_id integer NOT NULL,
    total_score integer NOT NULL,
    intonation integer NOT NULL,
    rhythm integer NOT NULL,
    articulation integer NOT NULL,
    created_at timestamp with time zone
);


ALTER TABLE public.reports OWNER TO postgres;

--
-- Name: reports_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reports_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reports_id_seq OWNER TO postgres;

--
-- Name: reports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reports_id_seq OWNED BY public.reports.id;


--
-- Name: user_achievements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_achievements (
    id integer NOT NULL,
    user_id integer NOT NULL,
    achievement_id integer NOT NULL,
    earned_at timestamp with time zone
);


ALTER TABLE public.user_achievements OWNER TO postgres;

--
-- Name: user_achievements_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_achievements_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_achievements_id_seq OWNER TO postgres;

--
-- Name: user_achievements_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_achievements_id_seq OWNED BY public.user_achievements.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    login character varying(50) NOT NULL,
    email character varying(100) NOT NULL,
    password character varying(255) NOT NULL,
    role public.enum_users_role DEFAULT 'musician'::public.enum_users_role,
    instrument character varying(100),
    registration_date timestamp with time zone
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: achievements id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.achievements ALTER COLUMN id SET DEFAULT nextval('public.achievements_id_seq'::regclass);


--
-- Name: composition_suggestions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.composition_suggestions ALTER COLUMN id SET DEFAULT nextval('public.composition_suggestions_id_seq'::regclass);


--
-- Name: compositions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.compositions ALTER COLUMN id SET DEFAULT nextval('public.compositions_id_seq'::regclass);


--
-- Name: errors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.errors ALTER COLUMN id SET DEFAULT nextval('public.errors_id_seq'::regclass);


--
-- Name: notifications id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications ALTER COLUMN id SET DEFAULT nextval('public.notifications_id_seq'::regclass);


--
-- Name: recommendations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommendations ALTER COLUMN id SET DEFAULT nextval('public.recommendations_id_seq'::regclass);


--
-- Name: recordings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recordings ALTER COLUMN id SET DEFAULT nextval('public.recordings_id_seq'::regclass);


--
-- Name: reports id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reports ALTER COLUMN id SET DEFAULT nextval('public.reports_id_seq'::regclass);


--
-- Name: user_achievements id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_achievements ALTER COLUMN id SET DEFAULT nextval('public.user_achievements_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: achievements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.achievements (id, code, title, description) FROM stdin;
1	first_upload	Первый шаг	Загрузите первую аудиозапись исполнения
2	five_reports	На верном пути	Получите 5 отчётов об исполнении
3	score_80	Отличный результат	Получите оценку 80 и выше хотя бы один раз
4	library_explorer	Исследователь библиотеки	Исполните 10 разных произведений
5	week_streak	Неделя практики	Практикуйтесь 7 дней подряд
\.


--
-- Data for Name: composition_suggestions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.composition_suggestions (id, user_id, title, composer, instrument, difficulty, midi_path, reference_audio_path, sheet_file_path, status, created_at) FROM stdin;
\.


--
-- Data for Name: compositions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.compositions (id, title, composer, instrument, difficulty, material_type, midi_path, reference_audio_path, sheet_file_path, sheet_notes, created_at, updated_at) FROM stdin;
1	Prelude in C Major	J. S. Bach	Фортепиано	Легкий	composition	uploads/midi/1780294690898-548421564.mid	uploads/reference-audio/1780281376099-190079297.mp3	uploads/sheets/1780281376099-151275568.pdf	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
2	Minuet in G	J. S. Bach	Фортепиано	Легкий	composition	uploads/midi/1780295228874-354079523.mid	uploads/reference-audio/1780294732598-39821835.mp3	uploads/sheets/1780294797358-824683263.pdf	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
3	Fur Elise (fragment)	L. van Beethoven	Фортепиано	Средний	composition	uploads/midi/1780295325161-783996688.mid	uploads/reference-audio/1780295228875-197837644.mp3	uploads/sheets/1780295228875-98709043.png	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
4	Etude Op. 599 No. 1	C. Czerny	Фортепиано	Легкий	exercise	uploads/midi/1780295369274-380640487.mid	uploads/reference-audio/1780295325161-225421845.mp3	uploads/sheets/1780295325161-548744614.png	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
5	Twinkle, Twinkle, Little Star	Traditional	Скрипка	Легкий	composition	uploads/midi/1780295419462-604798537.mid	uploads/reference-audio/1780295369275-669658920.mp3	uploads/sheets/1780295369275-899384826.png	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
6	Gavotte	F. Gossec	Скрипка	Средний	composition	uploads/midi/1780295453580-23975128.mid	uploads/reference-audio/1780295419462-405387930.mp3	uploads/sheets/1780295419462-575986819.png	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
7	Romanza	Anonymous	Гитара	Легкий	composition	uploads/midi/1780295485197-774400202.mid	uploads/reference-audio/1780295453580-490493593.mp3	uploads/sheets/1780295453580-6489322.png	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
8	Andantino	M. Carcassi	Гитара	Средний	composition	uploads/midi/1780295517880-622015210.mid	uploads/reference-audio/1780295485197-760819866.mp3	uploads/sheets/1780295485197-600274817.png	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
9	Long tones practice	Methodical	Флейта	Легкий	exercise	uploads/midi/1780295568783-268470875.mid	uploads/reference-audio/1780295517880-610466505.mp3	uploads/sheets/1780295517880-214362790.png	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
10	Scale in C major	Methodical	Флейта	Легкий	exercise	uploads/midi/1780295604994-254275989.mid	uploads/reference-audio/1780295568783-50093242.mp3	uploads/sheets/1780295568783-854108812.png	\N	2026-12-04 04:28:06.798+00	2026-12-04 04:28:06.798+00
\.


--
-- Data for Name: errors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.errors (id, report_id, type, description, expected_value, actual_value, time_sec) FROM stdin;
1	1	intonation	Нестабильная высота звука на отдельных нотах	Точное попадание в высоту	Колебание тона	12.5
2	1	rhythm	Опережение доли в конце фразы	Ровный пульс	Небольшое ускорение	28.1
3	2	intonation	Нестабильная высота звука на отдельных нотах	Точное попадание в высоту	Колебание тона	12.5
4	2	rhythm	Опережение доли в конце фразы	Ровный пульс	Небольшое ускорение	28.1
5	3	intonation	Нестабильная высота звука на отдельных нотах	Точное попадание в высоту	Колебание тона	12.5
6	3	rhythm	Опережение доли в конце фразы	Ровный пульс	Небольшое ускорение	28.1
7	4	intonation	Нестабильная высота звука на отдельных нотах	Точное попадание в высоту	Колебание тона	12.5
8	4	rhythm	Опережение доли в конце фразы	Ровный пульс	Небольшое ускорение	28.1
9	5	intonation	Нестабильная высота звука на отдельных нотах	Точное попадание в высоту	Колебание тона	12.5
10	5	rhythm	Опережение доли в конце фразы	Ровный пульс	Небольшое ускорение	28.1
11	6	intonation	Нестабильная высота звука на отдельных нотах	Точное попадание в высоту	Колебание тона	12.5
12	6	rhythm	Опережение доли в конце фразы	Ровный пульс	Небольшое ускорение	28.1
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (id, user_id, type, title, is_read, link, created_at) FROM stdin;
1	3	report_ready	Отчёт готов: Prelude in C Major	f	/reports/1	2026-12-04 04:28:06.994+00
2	3	achievement	Получено достижение: Первый шаг	f	/profile	2026-12-04 04:28:06.994+00
\.


--
-- Data for Name: recommendations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recommendations (id, user_id, report_id, text, created_at) FROM stdin;
1	3	1	Работайте с метрономом и уделите внимание ровности ритма в концах фраз.	2026-11-28 04:28:06.81+00
2	3	2	Работайте с метрономом и уделите внимание ровности ритма в концах фраз.	2026-11-29 04:28:06.81+00
3	3	3	Работайте с метрономом и уделите внимание ровности ритма в концах фраз.	2026-11-30 04:28:06.81+00
4	3	4	Работайте с метрономом и уделите внимание ровности ритма в концах фраз.	2026-12-01 04:28:06.81+00
5	3	5	Работайте с метрономом и уделите внимание ровности ритма в концах фраз.	2026-12-02 04:28:06.81+00
6	3	6	Работайте с метрономом и уделите внимание ровности ритма в концах фраз.	2026-12-03 04:28:06.81+00
\.


--
-- Data for Name: recordings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recordings (id, user_id, composition_id, audio_path, status, uploaded_at) FROM stdin;
1	3	1	uploads/audio/1780279007904-77964387.mp3	completed	2026-11-28 04:28:06.81+00
2	3	2	uploads/audio/1780280935875-626614012.mp3	completed	2026-11-29 04:28:06.81+00
3	3	3	uploads/audio/1780294807607-982440845.mp3	completed	2026-11-30 04:28:06.81+00
4	3	4	uploads/audio/1780295701103-646906544.mp3	completed	2026-12-01 04:28:06.81+00
5	3	5	uploads/audio/1780297120852-962628791.wav	completed	2026-12-02 04:28:06.81+00
6	3	6	uploads/audio/1780297934731-375632617.wav	completed	2026-12-03 04:28:06.81+00
\.


--
-- Data for Name: reports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reports (id, recording_id, total_score, intonation, rhythm, articulation, created_at) FROM stdin;
1	1	62	54	56	52	2026-11-28 04:28:06.81+00
2	2	71	63	65	61	2026-11-29 04:28:06.81+00
3	3	78	70	72	68	2026-11-30 04:28:06.81+00
4	4	82	74	76	72	2026-12-01 04:28:06.81+00
5	5	86	78	80	76	2026-12-02 04:28:06.81+00
6	6	90	82	84	80	2026-12-03 04:28:06.81+00
\.


--
-- Data for Name: user_achievements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_achievements (id, user_id, achievement_id, earned_at) FROM stdin;
1	3	1	2026-12-04 04:28:06.988+00
2	3	2	2026-12-04 04:28:06.988+00
3	3	3	2026-12-04 04:28:06.988+00
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, login, email, password, role, instrument, registration_date) FROM stdin;
1	admin	admin@music.local	$2a$10$V9kxHB4nxyQLhp2TbY/ZK.f5CG4Q.VNOKqhqRYaD1qYJRXQhE9AVK	admin	\N	2026-12-04 04:28:06.1+00
2	admin2	admin2@music.local	$2a$10$8pvnd1g8n7zTgtMnBztmX.26dw/cVk8WgBcK1lV2Zy7paYH316Yt.	admin	\N	2026-12-04 04:28:06.1+00
3	musician1	musician1@music.local	$2a$10$a1lnz.vDmHCwDCWyeMEwguiedK5LfWTQ5PG9mQPh24pvqPeaS3yda	musician	Фортепиано	2026-12-04 04:28:06.1+00
4	musician2	musician2@music.local	$2a$10$3PMEQbI8B0Kw1C9Eb66JCOCOPC5CEl3Whdl09gs1gPlAwQ.22VI7C	musician	Скрипка	2026-12-04 04:28:06.1+00
5	musician3	musician3@music.local	$2a$10$z4cyMzp2en/UdIZOv4nWTutZse0d7vZz7YYCRBCHTzd0VtfcUjsoC	musician	Гитара	2026-12-04 04:28:06.1+00
6	musician4	musician4@music.local	$2a$10$0HEAtV1YTFO7KzbYYMjG/OMhPCjHQ.e38818tSusnA3YnUOZ9utee	musician	Флейта	2026-12-04 04:28:06.1+00
7	musician5	musician5@music.local	$2a$10$W/JtBkcKX0d594rJOLVAEON5dwmWEWki.4giLmoR2WY3euCp8brMq	musician	\N	2026-12-04 04:28:06.1+00
8	musician6	musician6@music.local	$2a$10$vp9lwcUSfOqLChdl7GioqO0LY5epuxg3WG2kPBliYbdbQhOJj8b7S	musician	\N	2026-12-04 04:28:06.101+00
9	musician7	musician7@music.local	$2a$10$HzE4hPG6iOslndY9LyHyNedzskJazYkOC6mxpw7W61BdxrXYvcG4S	musician	\N	2026-12-04 04:28:06.101+00
10	musician8	musician8@music.local	$2a$10$VqB4ATr81YTsb1ywJ1CU0uWXQkGMq9C9ov4mxw.Drtz08O7C6xY9S	musician	\N	2026-12-04 04:28:06.101+00
\.


--
-- Name: achievements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.achievements_id_seq', 5, true);


--
-- Name: composition_suggestions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.composition_suggestions_id_seq', 1, false);


--
-- Name: compositions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.compositions_id_seq', 10, true);


--
-- Name: errors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.errors_id_seq', 12, true);


--
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notifications_id_seq', 2, true);


--
-- Name: recommendations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.recommendations_id_seq', 6, true);


--
-- Name: recordings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.recordings_id_seq', 6, true);


--
-- Name: reports_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reports_id_seq', 6, true);


--
-- Name: user_achievements_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_achievements_id_seq', 3, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 10, true);


--
-- Name: achievements achievements_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.achievements
    ADD CONSTRAINT achievements_code_key UNIQUE (code);


--
-- Name: achievements achievements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.achievements
    ADD CONSTRAINT achievements_pkey PRIMARY KEY (id);


--
-- Name: composition_suggestions composition_suggestions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.composition_suggestions
    ADD CONSTRAINT composition_suggestions_pkey PRIMARY KEY (id);


--
-- Name: compositions compositions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.compositions
    ADD CONSTRAINT compositions_pkey PRIMARY KEY (id);


--
-- Name: errors errors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.errors
    ADD CONSTRAINT errors_pkey PRIMARY KEY (id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: recommendations recommendations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_pkey PRIMARY KEY (id);


--
-- Name: recordings recordings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recordings
    ADD CONSTRAINT recordings_pkey PRIMARY KEY (id);


--
-- Name: reports reports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_pkey PRIMARY KEY (id);


--
-- Name: reports reports_recording_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_recording_id_key UNIQUE (recording_id);


--
-- Name: user_achievements user_achievements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_achievements
    ADD CONSTRAINT user_achievements_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: composition_suggestions composition_suggestions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.composition_suggestions
    ADD CONSTRAINT composition_suggestions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: errors errors_report_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.errors
    ADD CONSTRAINT errors_report_id_fkey FOREIGN KEY (report_id) REFERENCES public.reports(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: notifications notifications_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: recommendations recommendations_report_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_report_id_fkey FOREIGN KEY (report_id) REFERENCES public.reports(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: recommendations recommendations_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: recordings recordings_composition_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recordings
    ADD CONSTRAINT recordings_composition_id_fkey FOREIGN KEY (composition_id) REFERENCES public.compositions(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: recordings recordings_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recordings
    ADD CONSTRAINT recordings_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reports reports_recording_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_recording_id_fkey FOREIGN KEY (recording_id) REFERENCES public.recordings(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: user_achievements user_achievements_achievement_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_achievements
    ADD CONSTRAINT user_achievements_achievement_id_fkey FOREIGN KEY (achievement_id) REFERENCES public.achievements(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: user_achievements user_achievements_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_achievements
    ADD CONSTRAINT user_achievements_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict DpLysOhoUCEoRrLVzmiblCDh0eNYfmciBgghxjBMmMcMqLiWG0562sewf95kPaZ

