--
-- PostgreSQL database dump
--

\restrict maGTmrQtZ921nMIj2TWLDQMawbZ49JbYNv2T3xkghR39BXu0Eod6B4p6n4vEGeb

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.6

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: activity_logs; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.activity_logs (
    id integer NOT NULL,
    user_id integer NOT NULL,
    activity_type text NOT NULL,
    resource_id integer NOT NULL,
    resource_type text NOT NULL,
    "timestamp" timestamp without time zone DEFAULT now() NOT NULL,
    tenant_id integer NOT NULL
);


ALTER TABLE public.activity_logs OWNER TO neondb_owner;

--
-- Name: activity_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.activity_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.activity_logs_id_seq OWNER TO neondb_owner;

--
-- Name: activity_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.activity_logs_id_seq OWNED BY public.activity_logs.id;


--
-- Name: batch_enrollments; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.batch_enrollments (
    id integer NOT NULL,
    batch_id integer NOT NULL,
    user_id integer NOT NULL,
    enrolled_at timestamp without time zone DEFAULT now() NOT NULL,
    enrolled_by integer NOT NULL,
    status text DEFAULT 'active'::text NOT NULL
);


ALTER TABLE public.batch_enrollments OWNER TO neondb_owner;

--
-- Name: batch_enrollments_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.batch_enrollments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.batch_enrollments_id_seq OWNER TO neondb_owner;

--
-- Name: batch_enrollments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.batch_enrollments_id_seq OWNED BY public.batch_enrollments.id;


--
-- Name: batches; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.batches (
    id integer NOT NULL,
    name text NOT NULL,
    batch_code text NOT NULL,
    course_id integer NOT NULL,
    trainer_id integer NOT NULL,
    start_date date NOT NULL,
    batch_time text NOT NULL,
    tenant_id integer NOT NULL,
    created_by integer NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    description text,
    max_students integer,
    is_active boolean DEFAULT true NOT NULL
);


ALTER TABLE public.batches OWNER TO neondb_owner;

--
-- Name: batches_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.batches_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.batches_id_seq OWNER TO neondb_owner;

--
-- Name: batches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.batches_id_seq OWNED BY public.batches.id;


--
-- Name: courses; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.courses (
    id integer NOT NULL,
    title text NOT NULL,
    description text NOT NULL,
    category text NOT NULL,
    difficulty text NOT NULL,
    duration integer NOT NULL,
    module_count integer DEFAULT 0,
    lesson_count integer DEFAULT 0,
    thumbnail text,
    instructor_id integer,
    is_enrollment_required boolean DEFAULT true,
    tenant_id integer NOT NULL,
    created_by integer DEFAULT 1 NOT NULL
);


ALTER TABLE public.courses OWNER TO neondb_owner;

--
-- Name: courses_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.courses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.courses_id_seq OWNER TO neondb_owner;

--
-- Name: courses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.courses_id_seq OWNED BY public.courses.id;


--
-- Name: enrollments; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.enrollments (
    id integer NOT NULL,
    user_id integer NOT NULL,
    course_id integer NOT NULL,
    enrolled_at timestamp without time zone DEFAULT now() NOT NULL,
    completed_at timestamp without time zone,
    progress integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.enrollments OWNER TO neondb_owner;

--
-- Name: enrollments_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.enrollments_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enrollments_id_seq OWNER TO neondb_owner;

--
-- Name: enrollments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.enrollments_id_seq OWNED BY public.enrollments.id;


--
-- Name: exam_attempts; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.exam_attempts (
    id integer NOT NULL,
    user_id integer NOT NULL,
    exam_id integer NOT NULL,
    started_at timestamp without time zone DEFAULT now() NOT NULL,
    completed_at timestamp without time zone,
    answers jsonb,
    feedback text,
    reviewed_at timestamp without time zone
);


ALTER TABLE public.exam_attempts OWNER TO neondb_owner;

--
-- Name: exam_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.exam_attempts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.exam_attempts_id_seq OWNER TO neondb_owner;

--
-- Name: exam_attempts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.exam_attempts_id_seq OWNED BY public.exam_attempts.id;


--
-- Name: exams; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.exams (
    id integer NOT NULL,
    title text NOT NULL,
    description text NOT NULL,
    course_id integer NOT NULL,
    tenant_id integer NOT NULL,
    created_by integer NOT NULL,
    accepting_responses boolean DEFAULT true
);


ALTER TABLE public.exams OWNER TO neondb_owner;

--
-- Name: exams_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.exams_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.exams_id_seq OWNER TO neondb_owner;

--
-- Name: exams_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.exams_id_seq OWNED BY public.exams.id;


--
-- Name: lesson_progress; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.lesson_progress (
    id integer NOT NULL,
    user_id integer NOT NULL,
    lesson_id integer NOT NULL,
    module_id integer NOT NULL,
    course_id integer NOT NULL,
    completed boolean DEFAULT true NOT NULL,
    completed_at timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.lesson_progress OWNER TO neondb_owner;

--
-- Name: lesson_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.lesson_progress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.lesson_progress_id_seq OWNER TO neondb_owner;

--
-- Name: lesson_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.lesson_progress_id_seq OWNED BY public.lesson_progress.id;


--
-- Name: lessons; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.lessons (
    id integer NOT NULL,
    title text NOT NULL,
    content text NOT NULL,
    content_type text NOT NULL,
    module_id integer NOT NULL,
    "order" integer NOT NULL,
    duration integer,
    is_required boolean DEFAULT true,
    quiz_data jsonb
);


ALTER TABLE public.lessons OWNER TO neondb_owner;

--
-- Name: lessons_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.lessons_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.lessons_id_seq OWNER TO neondb_owner;

--
-- Name: lessons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.lessons_id_seq OWNED BY public.lessons.id;


--
-- Name: modules; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.modules (
    id integer NOT NULL,
    title text NOT NULL,
    description text,
    course_id integer NOT NULL,
    "order" integer NOT NULL
);


ALTER TABLE public.modules OWNER TO neondb_owner;

--
-- Name: modules_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.modules_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.modules_id_seq OWNER TO neondb_owner;

--
-- Name: modules_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.modules_id_seq OWNED BY public.modules.id;


--
-- Name: questions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.questions (
    id integer NOT NULL,
    exam_id integer NOT NULL,
    text text NOT NULL,
    "order" integer NOT NULL
);


ALTER TABLE public.questions OWNER TO neondb_owner;

--
-- Name: questions_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.questions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.questions_id_seq OWNER TO neondb_owner;

--
-- Name: questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.questions_id_seq OWNED BY public.questions.id;


--
-- Name: session; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.session (
    sid character varying NOT NULL,
    sess json NOT NULL,
    expire timestamp(6) without time zone NOT NULL
);


ALTER TABLE public.session OWNER TO neondb_owner;

--
-- Name: tenants; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tenants (
    id integer NOT NULL,
    name text NOT NULL,
    subdomain text NOT NULL
);


ALTER TABLE public.tenants OWNER TO neondb_owner;

--
-- Name: tenants_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.tenants_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tenants_id_seq OWNER TO neondb_owner;

--
-- Name: tenants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.tenants_id_seq OWNED BY public.tenants.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username text NOT NULL,
    password text NOT NULL,
    email text,
    first_name text,
    last_name text,
    mobile_number text,
    gender text,
    date_of_birth text,
    education_level text,
    school_college text,
    year_of_study text,
    role text DEFAULT 'student'::text,
    tenant_id integer NOT NULL,
    profile_photo text DEFAULT 'null'::text
);


ALTER TABLE public.users OWNER TO neondb_owner;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: neondb_owner
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO neondb_owner;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: neondb_owner
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: activity_logs id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.activity_logs ALTER COLUMN id SET DEFAULT nextval('public.activity_logs_id_seq'::regclass);


--
-- Name: batch_enrollments id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.batch_enrollments ALTER COLUMN id SET DEFAULT nextval('public.batch_enrollments_id_seq'::regclass);


--
-- Name: batches id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.batches ALTER COLUMN id SET DEFAULT nextval('public.batches_id_seq'::regclass);


--
-- Name: courses id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.courses ALTER COLUMN id SET DEFAULT nextval('public.courses_id_seq'::regclass);


--
-- Name: enrollments id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.enrollments ALTER COLUMN id SET DEFAULT nextval('public.enrollments_id_seq'::regclass);


--
-- Name: exam_attempts id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.exam_attempts ALTER COLUMN id SET DEFAULT nextval('public.exam_attempts_id_seq'::regclass);


--
-- Name: exams id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.exams ALTER COLUMN id SET DEFAULT nextval('public.exams_id_seq'::regclass);


--
-- Name: lesson_progress id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.lesson_progress ALTER COLUMN id SET DEFAULT nextval('public.lesson_progress_id_seq'::regclass);


--
-- Name: lessons id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.lessons ALTER COLUMN id SET DEFAULT nextval('public.lessons_id_seq'::regclass);


--
-- Name: modules id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.modules ALTER COLUMN id SET DEFAULT nextval('public.modules_id_seq'::regclass);


--
-- Name: questions id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.questions ALTER COLUMN id SET DEFAULT nextval('public.questions_id_seq'::regclass);


--
-- Name: tenants id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tenants ALTER COLUMN id SET DEFAULT nextval('public.tenants_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: activity_logs; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.activity_logs (id, user_id, activity_type, resource_id, resource_type, "timestamp", tenant_id) FROM stdin;
1	1	dashboard_view	0	dashboard	2025-05-28 20:01:06.1	1
2	1	dashboard_view	0	dashboard	2025-05-28 20:01:09.329	1
3	1	dashboard_view	0	dashboard	2025-05-28 20:01:26.372	1
4	1	dashboard_view	0	dashboard	2025-05-28 20:01:30.423	1
5	1	dashboard_view	0	dashboard	2025-05-28 20:02:48.938	1
6	7	dashboard_view	0	dashboard	2025-05-28 20:05:55.153	1
7	7	ai_chat	0	general	2025-05-28 20:06:14.77	1
8	7	dashboard_view	0	dashboard	2025-05-28 20:06:20.5	1
9	1	dashboard_view	0	dashboard	2025-05-29 04:10:05.527	1
10	6	dashboard_view	0	dashboard	2025-05-29 04:10:49.186	1
11	7	dashboard_view	0	dashboard	2025-05-29 04:12:44.97	1
12	1	dashboard_view	0	dashboard	2025-05-29 04:17:47.249	1
13	1	dashboard_view	0	dashboard	2025-05-29 04:19:06.926	1
14	7	course_assign	2	course	2025-05-29 04:44:55.997	1
15	7	dashboard_view	0	dashboard	2025-05-29 04:45:17.526	1
16	7	lesson_complete	25	lesson	2025-05-29 04:48:10.518	1
17	7	lesson_complete	26	lesson	2025-05-29 04:48:18.476	1
18	7	lesson_complete	27	lesson	2025-05-29 04:48:45.352	1
19	7	exam_start	1	exam	2025-05-29 04:49:02.445	1
20	7	exam_complete	1	exam	2025-05-29 04:53:25.565	1
21	7	exam_start	1	exam	2025-05-29 04:53:37.641	1
22	7	exam_complete	1	exam	2025-05-29 04:54:26.963	1
23	1	dashboard_view	0	dashboard	2025-05-29 12:21:43.345	1
24	1	dashboard_view	0	dashboard	2025-05-29 12:23:03.568	1
25	7	exam_start	1	exam	2025-05-29 13:48:21.756	1
26	7	exam_complete	1	exam	2025-05-29 13:49:40.164	1
27	1	dashboard_view	0	dashboard	2025-05-30 04:06:19.459	1
28	6	dashboard_view	0	dashboard	2025-05-30 04:18:57.677	1
29	1	dashboard_view	0	dashboard	2025-05-30 06:55:13.61	1
30	7	dashboard_view	0	dashboard	2025-05-30 09:38:32.394	1
31	7	dashboard_view	0	dashboard	2025-05-30 11:30:44.588	1
32	1	dashboard_view	0	dashboard	2025-05-30 11:30:53.838	1
33	4	dashboard_view	0	dashboard	2025-05-30 11:50:13.047	1
34	6	dashboard_view	0	dashboard	2025-05-31 04:28:42.841	1
35	6	exam_start	2	exam	2025-05-31 05:11:16.97	1
36	1	dashboard_view	0	dashboard	2025-05-31 05:35:06.524	1
37	1	dashboard_view	0	dashboard	2025-05-31 05:40:50.164	1
38	1	dashboard_view	0	dashboard	2025-05-31 05:44:15.871	1
39	1	dashboard_view	0	dashboard	2025-05-31 05:45:29.501	1
40	6	dashboard_view	0	dashboard	2025-05-31 06:50:35.188	1
41	6	exam_complete	2	exam	2025-05-31 07:43:08.88	1
42	5	dashboard_view	0	dashboard	2025-05-31 07:43:54.999	1
43	1	dashboard_view	0	dashboard	2025-05-31 07:45:16.508	1
44	6	lesson_complete	92	lesson	2025-05-31 09:07:40.869	1
45	6	lesson_complete	88	lesson	2025-05-31 09:07:50.211	1
46	6	lesson_complete	94	lesson	2025-05-31 09:07:54.784	1
47	6	lesson_complete	96	lesson	2025-05-31 09:08:02.597	1
48	6	dashboard_view	0	dashboard	2025-05-31 09:08:08.867	1
49	6	dashboard_view	0	dashboard	2025-05-31 09:08:14.362	1
50	6	lesson_complete	98	lesson	2025-05-31 09:08:31.993	1
51	6	dashboard_view	0	dashboard	2025-05-31 09:08:37.66	1
52	6	lesson_complete	84	lesson	2025-05-31 09:08:49.183	1
53	6	lesson_complete	83	lesson	2025-05-31 09:08:53.064	1
54	6	lesson_complete	80	lesson	2025-05-31 09:09:01.387	1
55	6	exam_start	2	exam	2025-05-31 11:54:33.451	1
56	6	exam_complete	2	exam	2025-05-31 11:54:48.785	1
57	1	dashboard_view	0	dashboard	2025-06-02 04:27:03.312	1
58	1	dashboard_view	0	dashboard	2025-06-02 07:25:06.11	1
59	4	dashboard_view	0	dashboard	2025-06-02 07:46:09.187	1
60	4	dashboard_view	0	dashboard	2025-06-02 07:47:12.085	1
61	4	exam_start	2	exam	2025-06-02 07:51:54.539	1
62	1	dashboard_view	0	dashboard	2025-06-02 07:52:56.091	1
63	1	dashboard_view	0	dashboard	2025-06-02 10:21:02.111	1
64	1	dashboard_view	0	dashboard	2025-06-02 10:22:20.728	1
65	1	dashboard_view	0	dashboard	2025-06-02 10:22:55.288	1
66	1	dashboard_view	0	dashboard	2025-06-02 10:23:15.422	1
67	1	dashboard_view	0	dashboard	2025-06-02 10:24:05.496	1
68	1	dashboard_view	0	dashboard	2025-06-02 10:24:33.83	1
69	1	dashboard_view	0	dashboard	2025-06-02 10:44:02.104	1
70	1	dashboard_view	0	dashboard	2025-06-02 10:44:41.974	1
71	4	dashboard_view	0	dashboard	2025-06-02 11:17:02.223	1
72	4	course_assign	3	course	2025-06-02 11:46:04.906	1
73	1	dashboard_view	0	dashboard	2025-06-02 13:41:03.509	1
74	6	dashboard_view	0	dashboard	2025-06-03 04:18:54.351	1
75	1	dashboard_view	0	dashboard	2025-06-03 04:28:03.195	1
76	6	course_assign	3	course	2025-06-03 04:28:20.839	1
77	6	dashboard_view	0	dashboard	2025-06-03 04:29:17.677	1
78	1	dashboard_view	0	dashboard	2025-06-03 11:31:48.068	1
79	1	dashboard_view	0	dashboard	2025-06-03 11:37:25.254	1
80	5	course_assign	1	course	2025-06-03 11:44:23.573	1
81	1	dashboard_view	0	dashboard	2025-06-03 12:19:56.505	1
82	6	dashboard_view	0	dashboard	2025-06-04 04:16:34.272	1
83	1	dashboard_view	0	dashboard	2025-06-04 10:45:56.588	1
84	6	dashboard_view	0	dashboard	2025-06-04 13:03:31.02	1
85	6	lesson_complete	115	lesson	2025-06-04 13:03:43.185	1
86	6	dashboard_view	0	dashboard	2025-06-05 04:34:33.568	1
87	6	dashboard_view	0	dashboard	2025-06-05 05:47:40.402	1
88	6	dashboard_view	0	dashboard	2025-06-05 05:48:49.403	1
89	6	lesson_complete	130	lesson	2025-06-05 06:37:03.08	1
90	6	lesson_complete	119	lesson	2025-06-05 06:40:59.946	1
91	6	dashboard_view	0	dashboard	2025-06-05 10:16:15.281	1
92	6	dashboard_view	0	dashboard	2025-06-05 10:16:27.499	1
93	6	dashboard_view	0	dashboard	2025-06-05 10:16:44.246	1
94	1	dashboard_view	0	dashboard	2025-06-05 11:08:46.986	1
95	1	dashboard_view	0	dashboard	2025-06-05 11:12:38.285	1
96	6	lesson_complete	121	lesson	2025-06-05 12:27:02.89	1
97	6	lesson_complete	123	lesson	2025-06-05 12:27:09.629	1
98	6	lesson_complete	131	lesson	2025-06-05 13:00:36.498	1
99	6	lesson_complete	145	lesson	2025-06-05 13:04:39.51	1
100	6	lesson_complete	146	lesson	2025-06-05 13:08:13.725	1
101	6	dashboard_view	0	dashboard	2025-06-05 13:09:46.093	1
102	1	dashboard_view	0	dashboard	2025-06-06 04:44:22.56	1
103	6	dashboard_view	0	dashboard	2025-06-06 04:48:43.77	1
104	6	lesson_complete	82	lesson	2025-06-06 04:53:49.414	1
105	6	lesson_complete	85	lesson	2025-06-06 04:54:40.59	1
106	6	lesson_complete	25	lesson	2025-06-06 04:54:48.499	1
107	6	lesson_complete	26	lesson	2025-06-06 04:54:53.297	1
108	6	lesson_complete	38	lesson	2025-06-06 04:54:59.606	1
109	6	lesson_complete	39	lesson	2025-06-06 04:55:03.013	1
110	6	lesson_complete	41	lesson	2025-06-06 04:55:09.268	1
111	6	lesson_complete	42	lesson	2025-06-06 04:55:12.667	1
112	6	lesson_complete	44	lesson	2025-06-06 04:55:19.463	1
113	6	lesson_complete	45	lesson	2025-06-06 04:55:22.984	1
114	6	lesson_complete	47	lesson	2025-06-06 04:55:29.863	1
115	6	lesson_complete	48	lesson	2025-06-06 04:55:33.286	1
116	6	lesson_complete	50	lesson	2025-06-06 04:55:38.812	1
117	6	lesson_complete	51	lesson	2025-06-06 04:55:41.471	1
118	6	lesson_complete	81	lesson	2025-06-06 04:55:46.673	1
119	6	lesson_complete	89	lesson	2025-06-06 04:55:58.689	1
120	6	lesson_complete	93	lesson	2025-06-06 04:56:08.465	1
121	6	lesson_complete	95	lesson	2025-06-06 04:56:13.967	1
122	6	lesson_complete	97	lesson	2025-06-06 04:56:22.828	1
123	6	lesson_complete	99	lesson	2025-06-06 04:56:29.142	1
124	6	lesson_complete	100	lesson	2025-06-06 05:01:49.949	1
125	6	lesson_complete	116	lesson	2025-06-06 05:03:45.041	1
126	6	lesson_complete	129	lesson	2025-06-06 05:03:53.432	1
127	6	lesson_complete	117	lesson	2025-06-06 05:03:59.828	1
128	6	lesson_complete	118	lesson	2025-06-06 05:04:03.233	1
129	6	lesson_complete	120	lesson	2025-06-06 05:04:07.54	1
130	6	lesson_complete	122	lesson	2025-06-06 05:06:27.652	1
131	6	lesson_complete	124	lesson	2025-06-06 05:06:32.171	1
132	6	dashboard_view	0	dashboard	2025-06-06 12:16:12.488	1
133	6	dashboard_view	0	dashboard	2025-06-07 04:13:45.072	1
134	6	dashboard_view	0	dashboard	2025-06-07 04:14:39.075	1
135	1	dashboard_view	0	dashboard	2025-06-07 05:30:18.899	1
136	5	course_assign	3	course	2025-06-07 05:36:48.781	1
137	6	exam_start	3	exam	2025-06-07 05:38:02.566	1
138	5	dashboard_view	0	dashboard	2025-06-07 05:38:25.629	1
139	5	exam_start	3	exam	2025-06-07 06:01:59.554	1
140	5	exam_complete	3	exam	2025-06-07 06:16:40.342	1
141	6	exam_complete	3	exam	2025-06-07 07:31:15.301	1
142	5	exam_start	3	exam	2025-06-07 10:09:24.212	1
143	5	exam_complete	3	exam	2025-06-07 10:09:45.711	1
144	6	dashboard_view	0	dashboard	2025-06-09 04:03:45.426	1
145	6	lesson_complete	125	lesson	2025-06-09 12:15:47.648	1
146	6	lesson_complete	126	lesson	2025-06-09 12:15:52.25	1
147	6	lesson_complete	147	lesson	2025-06-09 12:17:35.597	1
148	6	lesson_complete	127	lesson	2025-06-09 12:23:59.897	1
149	6	lesson_complete	128	lesson	2025-06-09 12:31:04.527	1
150	6	lesson_complete	148	lesson	2025-06-09 12:32:22.75	1
151	1	dashboard_view	0	dashboard	2025-06-09 13:58:40.454	1
152	6	dashboard_view	0	dashboard	2025-06-10 05:17:13.37	1
153	1	dashboard_view	0	dashboard	2025-06-10 09:32:06.293	1
154	5	dashboard_view	0	dashboard	2025-06-10 13:29:26.267	1
155	5	exam_start	2	exam	2025-06-10 13:38:57.519	1
156	5	exam_complete	2	exam	2025-06-10 13:39:28.495	1
157	6	dashboard_view	0	dashboard	2025-06-11 04:07:45.19	1
158	1	dashboard_view	0	dashboard	2025-06-11 04:27:36.539	1
159	6	dashboard_view	0	dashboard	2025-06-11 07:34:11.211	1
160	6	lesson_complete	132	lesson	2025-06-11 10:00:32.753	1
161	6	lesson_complete	133	lesson	2025-06-11 10:00:37.419	1
162	6	lesson_complete	149	lesson	2025-06-11 10:04:01.494	1
163	6	lesson_complete	151	lesson	2025-06-11 10:08:24.478	1
164	6	lesson_complete	152	lesson	2025-06-11 10:08:41.735	1
165	1	dashboard_view	0	dashboard	2025-06-12 03:45:55.871	1
166	6	dashboard_view	0	dashboard	2025-06-12 04:32:24.211	1
167	6	dashboard_view	0	dashboard	2025-06-12 04:32:49.328	1
168	1	dashboard_view	0	dashboard	2025-06-12 05:03:10.4	1
169	1	dashboard_view	0	dashboard	2025-06-12 07:38:05.338	1
170	1	dashboard_view	0	dashboard	2025-06-12 07:39:11.9	1
171	1	dashboard_view	0	dashboard	2025-06-12 07:40:05.616	1
172	1	dashboard_view	0	dashboard	2025-06-12 07:40:42.281	1
173	1	dashboard_view	0	dashboard	2025-06-12 07:41:41.564	1
174	1	dashboard_view	0	dashboard	2025-06-12 07:43:31.824	1
175	1	dashboard_view	0	dashboard	2025-06-12 10:10:50.273	1
176	6	dashboard_view	0	dashboard	2025-06-13 04:23:30.298	1
177	1	dashboard_view	0	dashboard	2025-06-13 05:59:36.514	1
178	1	dashboard_view	0	dashboard	2025-06-13 06:04:49.727	1
179	5	dashboard_view	0	dashboard	2025-06-13 06:19:01.418	1
180	5	dashboard_view	0	dashboard	2025-06-13 06:20:24.177	1
181	5	lesson_complete	3	lesson	2025-06-13 06:23:13.358	1
182	5	lesson_complete	7	lesson	2025-06-13 06:24:16.415	1
183	5	exam_start	2	exam	2025-06-13 06:31:01.58	1
184	5	exam_complete	2	exam	2025-06-13 06:32:10.421	1
185	5	exam_start	2	exam	2025-06-13 06:39:04.252	1
186	5	exam_complete	2	exam	2025-06-13 06:39:13.31	1
187	5	ai_chat	0	general	2025-06-13 06:41:13.307	1
188	5	dashboard_view	0	dashboard	2025-06-13 06:42:36.489	1
189	1	dashboard_view	0	dashboard	2025-06-13 09:51:11.607	1
190	5	dashboard_view	0	dashboard	2025-06-13 09:55:02.717	1
191	5	exam_start	4	exam	2025-06-13 09:57:00.468	1
192	5	exam_complete	4	exam	2025-06-13 09:57:08.182	1
193	1	dashboard_view	0	dashboard	2025-06-13 10:09:01.611	1
194	1	dashboard_view	0	dashboard	2025-06-13 10:13:40.021	1
195	1	dashboard_view	0	dashboard	2025-06-13 10:13:53.885	1
196	7	course_assign	3	course	2025-06-13 10:24:18.482	1
197	1	dashboard_view	0	dashboard	2025-06-13 10:29:09.898	1
198	8	dashboard_view	0	dashboard	2025-06-13 10:33:35.142	1
199	8	course_enroll	1	course	2025-06-13 10:34:25.654	1
200	8	dashboard_view	0	dashboard	2025-06-13 10:35:25.588	1
201	8	lesson_complete	7	lesson	2025-06-13 10:42:02.448	1
202	8	ai_chat	1	course	2025-06-13 10:45:47.878	1
203	8	ai_chat	1	course	2025-06-13 10:46:19.652	1
204	8	dashboard_view	0	dashboard	2025-06-13 10:47:39.197	1
205	6	dashboard_view	0	dashboard	2025-06-13 11:33:39.652	1
206	6	lesson_complete	156	lesson	2025-06-13 11:34:11.859	1
207	6	lesson_complete	157	lesson	2025-06-13 11:35:58.974	1
208	6	lesson_complete	158	lesson	2025-06-13 11:39:46.186	1
209	6	lesson_complete	159	lesson	2025-06-13 11:41:47.879	1
210	6	lesson_complete	160	lesson	2025-06-13 11:41:57.45	1
211	6	lesson_complete	197	lesson	2025-06-13 11:46:18.464	1
212	6	dashboard_view	0	dashboard	2025-06-13 13:01:44.557	1
213	6	dashboard_view	0	dashboard	2025-06-14 04:41:54.189	1
214	6	dashboard_view	0	dashboard	2025-06-14 05:35:03.311	1
215	5	dashboard_view	0	dashboard	2025-06-14 05:58:20.587	1
216	1	dashboard_view	0	dashboard	2025-06-14 05:58:49.26	1
217	1	dashboard_view	0	dashboard	2025-06-14 06:31:47.939	1
218	6	exam_start	5	exam	2025-06-14 06:32:42.976	1
219	6	dashboard_view	0	dashboard	2025-06-14 07:29:34.61	1
220	6	exam_complete	5	exam	2025-06-14 07:41:34.564	1
221	6	dashboard_view	0	dashboard	2025-06-14 13:31:32.098	1
222	6	dashboard_view	0	dashboard	2025-06-16 04:42:52.508	1
223	1	dashboard_view	0	dashboard	2025-06-17 04:37:26.23	1
224	6	dashboard_view	0	dashboard	2025-06-17 04:40:10.563	1
225	6	dashboard_view	0	dashboard	2025-06-17 04:58:24.643	1
226	9	dashboard_view	0	dashboard	2025-06-17 06:18:20.828	1
227	5	dashboard_view	0	dashboard	2025-06-17 09:13:39.977	1
228	6	dashboard_view	0	dashboard	2025-06-17 12:33:47.205	1
229	1	dashboard_view	0	dashboard	2025-06-18 04:04:38.792	1
230	9	course_assign	2	course	2025-06-18 04:05:48.635	1
231	9	dashboard_view	0	dashboard	2025-06-18 04:10:43.141	1
232	9	dashboard_view	0	dashboard	2025-06-18 04:11:07.557	1
233	9	dashboard_view	0	dashboard	2025-06-18 04:11:42.494	1
234	9	dashboard_view	0	dashboard	2025-06-18 04:12:22.558	1
235	9	dashboard_view	0	dashboard	2025-06-18 04:15:29.277	1
236	6	dashboard_view	0	dashboard	2025-06-18 04:27:28.806	1
237	6	dashboard_view	0	dashboard	2025-06-18 05:41:40.69	1
238	6	lesson_complete	198	lesson	2025-06-18 05:42:10.149	1
239	6	lesson_complete	199	lesson	2025-06-18 05:42:14.814	1
240	6	lesson_complete	200	lesson	2025-06-18 05:47:24.048	1
241	6	lesson_complete	201	lesson	2025-06-18 05:49:56.113	1
242	6	lesson_complete	202	lesson	2025-06-18 05:50:02.493	1
243	6	lesson_complete	204	lesson	2025-06-18 05:52:05.425	1
244	6	lesson_complete	205	lesson	2025-06-18 05:52:09.77	1
245	6	lesson_complete	206	lesson	2025-06-18 05:59:17.487	1
246	6	dashboard_view	0	dashboard	2025-06-18 06:41:05.407	1
247	6	dashboard_view	0	dashboard	2025-06-18 10:28:58.596	1
248	9	lesson_complete	27	lesson	2025-06-18 11:41:37.727	1
249	9	lesson_complete	40	lesson	2025-06-18 12:01:17.062	1
250	6	dashboard_view	0	dashboard	2025-06-19 04:02:54.003	1
251	9	dashboard_view	0	dashboard	2025-06-19 04:50:53.143	1
252	6	dashboard_view	0	dashboard	2025-06-19 05:19:23.689	1
253	1	dashboard_view	0	dashboard	2025-06-19 05:53:21.407	1
254	5	dashboard_view	0	dashboard	2025-06-19 06:22:06.714	1
255	1	dashboard_view	0	dashboard	2025-06-19 06:22:45.388	1
256	9	lesson_complete	100	lesson	2025-06-19 10:43:31.901	1
257	9	dashboard_view	0	dashboard	2025-06-20 03:40:36.72	1
258	9	dashboard_view	0	dashboard	2025-06-20 04:08:51.226	1
259	9	dashboard_view	0	dashboard	2025-06-20 05:53:51.992	1
260	5	dashboard_view	0	dashboard	2025-06-20 07:13:48.218	1
261	6	dashboard_view	0	dashboard	2025-06-20 07:14:22.205	1
262	6	ai_chat	0	general	2025-06-20 07:14:36.096	1
263	6	ai_chat	0	general	2025-06-20 07:17:07.82	1
264	9	dashboard_view	0	dashboard	2025-06-21 03:41:39.181	1
265	6	dashboard_view	0	dashboard	2025-06-21 04:00:55.788	1
266	5	dashboard_view	0	dashboard	2025-06-21 05:06:20.197	1
267	5	dashboard_view	0	dashboard	2025-06-21 05:06:24.639	1
268	5	dashboard_view	0	dashboard	2025-06-21 05:06:26.255	1
269	5	dashboard_view	0	dashboard	2025-06-21 05:06:28.444	1
270	5	dashboard_view	0	dashboard	2025-06-21 05:06:29.097	1
271	1	dashboard_view	0	dashboard	2025-06-21 05:28:11.731	1
272	9	dashboard_view	0	dashboard	2025-06-21 06:01:25.263	1
273	1	dashboard_view	0	dashboard	2025-06-21 06:03:56.663	1
274	9	dashboard_view	0	dashboard	2025-06-21 06:31:11.351	1
275	9	dashboard_view	0	dashboard	2025-06-21 06:31:21.228	1
276	9	exam_start	5	exam	2025-06-21 06:32:05.888	1
277	9	exam_complete	5	exam	2025-06-21 06:32:27.488	1
278	6	dashboard_view	0	dashboard	2025-06-21 07:05:37.761	1
279	6	exam_start	8	exam	2025-06-21 07:07:25.568	1
280	6	dashboard_view	0	dashboard	2025-06-21 07:09:21.89	1
281	9	exam_start	7	exam	2025-06-21 07:46:42.96	1
282	6	exam_complete	8	exam	2025-06-21 08:36:53.232	1
283	1	dashboard_view	0	dashboard	2025-06-21 09:38:52.35	1
284	9	exam_start	7	exam	2025-06-21 09:40:43.619	1
285	5	dashboard_view	0	dashboard	2025-06-21 09:54:03.476	1
286	6	dashboard_view	0	dashboard	2025-06-21 11:50:21.848	1
287	6	dashboard_view	0	dashboard	2025-06-21 12:36:05.151	1
288	9	exam_complete	7	exam	2025-06-21 13:41:57.391	1
289	9	dashboard_view	0	dashboard	2025-06-23 04:08:44	1
290	1	dashboard_view	0	dashboard	2025-06-23 04:11:32.454	1
291	6	dashboard_view	0	dashboard	2025-06-23 04:14:13.483	1
292	1	dashboard_view	0	dashboard	2025-06-23 11:04:43.736	1
293	1	dashboard_view	0	dashboard	2025-06-23 11:05:25.949	1
294	5	dashboard_view	0	dashboard	2025-06-23 11:06:20.302	1
295	9	dashboard_view	0	dashboard	2025-06-24 03:26:22.921	1
296	9	dashboard_view	0	dashboard	2025-06-24 03:45:53.661	1
297	6	dashboard_view	0	dashboard	2025-06-24 04:22:38.815	1
298	9	dashboard_view	0	dashboard	2025-06-24 05:44:36.849	1
299	5	dashboard_view	0	dashboard	2025-06-24 06:44:52.902	1
300	1	dashboard_view	0	dashboard	2025-06-24 08:10:33.304	1
301	9	dashboard_view	0	dashboard	2025-06-24 11:15:20.485	1
302	9	dashboard_view	0	dashboard	2025-06-25 05:05:45.322	1
303	6	dashboard_view	0	dashboard	2025-06-25 05:19:33.935	1
304	5	dashboard_view	0	dashboard	2025-06-25 06:20:01.393	1
305	1	dashboard_view	0	dashboard	2025-06-25 06:20:06.929	1
306	9	dashboard_view	0	dashboard	2025-06-25 06:30:28.473	1
307	1	dashboard_view	0	dashboard	2025-06-25 06:30:45.195	1
308	6	dashboard_view	0	dashboard	2025-06-25 12:37:45.153	1
309	9	dashboard_view	0	dashboard	2025-06-26 03:53:17.727	1
310	1	dashboard_view	0	dashboard	2025-06-26 05:12:09.539	1
311	1	dashboard_view	0	dashboard	2025-06-26 05:16:27.732	1
312	5	dashboard_view	0	dashboard	2025-06-26 05:16:32.841	1
313	5	dashboard_view	0	dashboard	2025-06-26 05:21:20.797	1
314	5	dashboard_view	0	dashboard	2025-06-26 05:38:07.181	1
315	1	dashboard_view	0	dashboard	2025-06-26 05:38:27.373	1
316	1	dashboard_view	0	dashboard	2025-06-26 06:00:47.492	1
317	1	dashboard_view	0	dashboard	2025-06-26 06:01:05.783	1
318	1	dashboard_view	0	dashboard	2025-06-26 06:01:40.762	1
319	1	dashboard_view	0	dashboard	2025-06-26 06:02:00.78	1
320	10	dashboard_view	0	dashboard	2025-06-26 06:05:19.073	1
321	10	dashboard_view	0	dashboard	2025-06-26 06:05:31.858	1
322	10	course_assign	2	course	2025-06-26 06:07:31.752	1
323	10	lesson_complete	27	lesson	2025-06-26 06:11:02.083	1
324	10	ai_chat	2	course	2025-06-26 06:19:22.226	1
325	9	dashboard_view	0	dashboard	2025-06-26 06:45:44.231	1
326	10	dashboard_view	0	dashboard	2025-06-26 06:52:01.91	1
327	10	dashboard_view	0	dashboard	2025-06-26 06:54:03.562	1
328	10	dashboard_view	0	dashboard	2025-06-26 06:54:12.618	1
329	1	dashboard_view	0	dashboard	2025-06-26 06:54:37.767	1
330	1	dashboard_view	0	dashboard	2025-06-26 09:33:46.118	1
331	1	dashboard_view	0	dashboard	2025-06-26 09:39:53.109	1
332	9	dashboard_view	0	dashboard	2025-06-27 03:49:01.871	1
333	1	dashboard_view	0	dashboard	2025-06-27 03:57:56.183	1
334	11	dashboard_view	0	dashboard	2025-06-27 05:39:55.7	1
335	11	dashboard_view	0	dashboard	2025-06-27 05:40:07.737	1
336	1	dashboard_view	0	dashboard	2025-06-27 11:35:51.829	1
337	9	dashboard_view	0	dashboard	2025-06-28 04:24:38.011	1
338	1	dashboard_view	0	dashboard	2025-06-28 04:42:49.433	1
339	9	dashboard_view	0	dashboard	2025-06-28 04:53:35.964	1
340	9	exam_start	10	exam	2025-06-28 06:26:05.079	1
341	1	dashboard_view	0	dashboard	2025-06-28 07:44:09.91	1
342	1	dashboard_view	0	dashboard	2025-06-28 08:27:44.285	1
343	9	exam_complete	10	exam	2025-06-28 10:01:15.226	1
344	5	dashboard_view	0	dashboard	2025-06-28 13:08:55.81	1
345	9	dashboard_view	0	dashboard	2025-06-30 04:38:54.822	1
346	1	dashboard_view	0	dashboard	2025-06-30 11:52:50.16	1
347	9	course_assign	4	course	2025-06-30 11:53:12.733	1
348	9	dashboard_view	0	dashboard	2025-06-30 11:58:38.023	1
349	10	course_assign	4	course	2025-06-30 12:20:08.054	1
350	10	dashboard_view	0	dashboard	2025-06-30 12:20:58.741	1
351	1	dashboard_view	0	dashboard	2025-06-30 12:21:25.389	1
352	9	dashboard_view	0	dashboard	2025-07-01 03:49:55.719	1
353	1	dashboard_view	0	dashboard	2025-07-01 04:33:31.747	1
354	10	dashboard_view	0	dashboard	2025-07-01 06:16:08.406	1
355	9	dashboard_view	0	dashboard	2025-07-01 06:16:54.786	1
356	10	lesson_complete	248	lesson	2025-07-01 06:21:15.006	1
357	10	lesson_complete	245	lesson	2025-07-01 06:24:03.925	1
358	10	lesson_complete	246	lesson	2025-07-01 06:25:48.046	1
359	9	dashboard_view	0	dashboard	2025-07-01 13:55:30.24	1
360	9	dashboard_view	0	dashboard	2025-07-02 04:00:04.186	1
361	1	dashboard_view	0	dashboard	2025-07-02 04:33:34.683	1
362	1	dashboard_view	0	dashboard	2025-07-02 07:43:04.337	1
363	1	dashboard_view	0	dashboard	2025-07-02 09:51:50.916	1
364	5	course_assign	7	course	2025-07-02 10:59:04.943	1
365	5	dashboard_view	0	dashboard	2025-07-02 11:01:46.55	1
366	5	dashboard_view	0	dashboard	2025-07-02 12:38:51.504	1
367	12	dashboard_view	0	dashboard	2025-07-02 12:42:06.503	1
368	12	course_assign	7	course	2025-07-02 13:05:35.385	1
369	1	dashboard_view	0	dashboard	2025-07-03 04:12:00.341	1
370	9	dashboard_view	0	dashboard	2025-07-03 04:33:45.892	1
371	9	dashboard_view	0	dashboard	2025-07-03 05:16:48.098	1
372	5	dashboard_view	0	dashboard	2025-07-03 07:40:55.491	1
373	10	dashboard_view	0	dashboard	2025-07-03 10:08:13.453	1
374	5	dashboard_view	0	dashboard	2025-07-03 12:21:33.938	1
375	10	dashboard_view	0	dashboard	2025-07-07 12:17:57.624	1
376	1	dashboard_view	0	dashboard	2025-07-07 12:18:12.777	1
377	5	dashboard_view	0	dashboard	2025-07-07 12:18:59.828	1
378	5	dashboard_view	0	dashboard	2025-07-07 12:49:11.638	1
379	5	dashboard_view	0	dashboard	2025-07-07 12:52:58.646	1
380	5	dashboard_view	0	dashboard	2025-07-07 12:55:34.983	1
381	1	dashboard_view	0	dashboard	2025-07-07 12:56:44.167	1
382	10	course_assign	7	course	2025-07-07 12:58:29.052	1
383	5	dashboard_view	0	dashboard	2025-07-07 13:00:09.507	1
384	13	dashboard_view	0	dashboard	2025-07-07 13:11:39.957	1
385	13	course_enroll	7	course	2025-07-07 13:12:54.257	1
386	14	dashboard_view	0	dashboard	2025-07-07 13:22:02.01	1
387	14	course_enroll	7	course	2025-07-07 13:25:31.819	1
388	15	dashboard_view	0	dashboard	2025-07-07 13:38:55.737	1
389	15	dashboard_view	0	dashboard	2025-07-07 13:39:14.369	1
390	15	course_assign	7	course	2025-07-07 13:40:50.511	1
391	5	dashboard_view	0	dashboard	2025-07-07 13:48:43.426	1
392	15	lesson_complete	328	lesson	2025-07-07 13:51:04.487	1
393	15	dashboard_view	0	dashboard	2025-07-08 04:05:45.026	1
394	1	dashboard_view	0	dashboard	2025-07-08 04:15:08.234	1
395	10	dashboard_view	0	dashboard	2025-07-08 05:28:28.251	1
396	1	dashboard_view	0	dashboard	2025-07-08 05:35:47.811	1
397	14	dashboard_view	0	dashboard	2025-07-08 08:53:45.027	1
398	1	dashboard_view	0	dashboard	2025-07-08 10:57:02.435	1
399	16	dashboard_view	0	dashboard	2025-07-08 10:59:49.035	1
400	16	course_enroll	7	course	2025-07-08 11:00:21.027	1
401	13	dashboard_view	0	dashboard	2025-07-08 11:29:46.36	1
402	17	dashboard_view	0	dashboard	2025-07-08 11:39:38.147	1
403	17	dashboard_view	0	dashboard	2025-07-08 11:39:51.935	1
404	17	dashboard_view	0	dashboard	2025-07-08 11:39:55.17	1
405	11	dashboard_view	0	dashboard	2025-07-08 11:41:42.265	1
406	1	dashboard_view	0	dashboard	2025-07-09 04:36:09.9	1
407	16	dashboard_view	0	dashboard	2025-07-09 04:45:59.757	1
408	10	dashboard_view	0	dashboard	2025-07-09 11:25:10.479	1
409	15	dashboard_view	0	dashboard	2025-07-09 11:46:49.411	1
410	1	dashboard_view	0	dashboard	2025-07-10 05:18:06.765	1
411	12	dashboard_view	0	dashboard	2025-07-10 08:47:00.994	1
412	13	dashboard_view	0	dashboard	2025-07-10 09:35:28.37	1
413	5	dashboard_view	0	dashboard	2025-07-10 10:40:10.621	1
414	5	course_assign	6	course	2025-07-10 10:41:00.237	1
415	15	dashboard_view	0	dashboard	2025-07-10 12:07:15.903	1
416	14	dashboard_view	0	dashboard	2025-07-10 12:15:29.75	1
417	1	dashboard_view	0	dashboard	2025-07-10 12:27:35.057	1
418	1	dashboard_view	0	dashboard	2025-07-10 12:30:20.676	1
419	14	dashboard_view	0	dashboard	2025-07-10 16:34:10.786	1
420	1	dashboard_view	0	dashboard	2025-07-11 04:13:48.107	1
421	14	dashboard_view	0	dashboard	2025-07-11 10:48:06.92	1
422	14	dashboard_view	0	dashboard	2025-07-11 11:30:18.207	1
423	5	dashboard_view	0	dashboard	2025-07-11 11:32:45.256	1
424	1	dashboard_view	0	dashboard	2025-07-11 11:32:53.012	1
425	10	dashboard_view	0	dashboard	2025-07-11 11:47:14.261	1
426	10	lesson_complete	326	lesson	2025-07-11 11:49:23.463	1
427	1	dashboard_view	0	dashboard	2025-07-12 03:36:22.012	1
428	9	dashboard_view	0	dashboard	2025-07-12 05:41:22.71	1
429	10	dashboard_view	0	dashboard	2025-07-12 05:47:41.411	1
430	18	dashboard_view	0	dashboard	2025-07-12 10:07:26.196	1
431	18	dashboard_view	0	dashboard	2025-07-12 10:08:27.189	1
432	1	dashboard_view	0	dashboard	2025-07-12 10:08:47.073	1
433	1	dashboard_view	0	dashboard	2025-07-12 10:09:07.743	1
434	1	dashboard_view	0	dashboard	2025-07-12 10:11:47.136	1
435	1	dashboard_view	0	dashboard	2025-07-12 10:12:25.379	1
436	18	course_assign	7	course	2025-07-12 10:12:48.097	1
437	18	dashboard_view	0	dashboard	2025-07-12 10:13:02.878	1
438	18	dashboard_view	0	dashboard	2025-07-14 04:03:20.222	1
439	5	dashboard_view	0	dashboard	2025-07-14 04:58:30.809	1
440	14	dashboard_view	0	dashboard	2025-07-14 10:26:27.471	1
441	1	dashboard_view	0	dashboard	2025-07-15 04:29:10.525	1
442	1	dashboard_view	0	dashboard	2025-07-16 04:20:16.039	1
443	5	dashboard_view	0	dashboard	2025-07-16 08:34:52.002	1
444	5	dashboard_view	0	dashboard	2025-07-16 08:55:49.485	1
445	1	dashboard_view	0	dashboard	2025-07-16 08:55:59.949	1
446	1	dashboard_view	0	dashboard	2025-07-16 08:57:54.274	1
447	1	dashboard_view	0	dashboard	2025-07-16 08:58:18.885	1
448	1	dashboard_view	0	dashboard	2025-07-16 09:05:44.075	1
449	1	dashboard_view	0	dashboard	2025-07-16 09:05:59.332	1
450	1	dashboard_view	0	dashboard	2025-07-16 09:06:05.384	1
451	18	dashboard_view	0	dashboard	2025-07-16 11:29:49.223	1
452	1	dashboard_view	0	dashboard	2025-07-19 07:09:20.418	1
453	18	dashboard_view	0	dashboard	2025-07-19 11:34:59.932	1
454	1	dashboard_view	0	dashboard	2025-07-19 11:36:53.189	1
455	1	dashboard_view	0	dashboard	2025-07-19 11:49:54.555	1
456	2	course_assign	7	course	2025-07-19 11:50:29.84	1
457	1	dashboard_view	0	dashboard	2025-07-19 11:51:27.296	1
458	12	dashboard_view	0	dashboard	2025-07-19 11:51:50.962	1
459	1	dashboard_view	0	dashboard	2025-07-19 11:54:26.413	1
460	18	dashboard_view	0	dashboard	2025-07-19 11:54:42.521	1
461	9	dashboard_view	0	dashboard	2025-07-22 05:54:17.768	1
462	9	dashboard_view	0	dashboard	2025-07-23 04:25:07.992	1
463	1	dashboard_view	0	dashboard	2025-07-24 08:23:09.82	1
464	1	dashboard_view	0	dashboard	2025-07-24 08:23:28.111	1
465	1	dashboard_view	0	dashboard	2025-07-25 09:01:54.935	1
466	1	dashboard_view	0	dashboard	2025-07-26 04:37:04.51	1
467	9	dashboard_view	0	dashboard	2025-07-26 05:47:54.027	1
468	1	dashboard_view	0	dashboard	2025-07-26 09:20:31.548	1
469	5	dashboard_view	0	dashboard	2025-07-26 10:04:13.876	1
470	1	dashboard_view	0	dashboard	2025-07-26 10:08:18.605	1
471	5	dashboard_view	0	dashboard	2025-07-26 10:20:54.084	1
472	1	dashboard_view	0	dashboard	2025-07-26 10:22:23.081	1
473	5	dashboard_view	0	dashboard	2025-07-26 10:36:40.526	1
474	1	dashboard_view	0	dashboard	2025-07-26 10:40:41.202	1
475	5	dashboard_view	0	dashboard	2025-07-26 11:00:33.155	1
476	9	dashboard_view	0	dashboard	2025-07-28 04:11:25.36	1
477	1	dashboard_view	0	dashboard	2025-07-28 08:12:26.383	1
478	5	dashboard_view	0	dashboard	2025-07-28 08:20:25.277	1
479	1	dashboard_view	0	dashboard	2025-07-28 08:21:14.116	1
480	5	dashboard_view	0	dashboard	2025-07-28 10:43:24.824	1
481	5	dashboard_view	0	dashboard	2025-08-04 04:43:14.345	1
482	1	dashboard_view	0	dashboard	2025-08-04 04:45:47.466	1
483	1	dashboard_view	0	dashboard	2025-08-04 04:49:03.055	1
484	5	dashboard_view	0	dashboard	2025-08-04 05:10:31.378	1
485	1	dashboard_view	0	dashboard	2025-08-04 05:15:40.409	1
486	19	dashboard_view	0	dashboard	2025-08-04 05:22:44.853	1
487	20	dashboard_view	0	dashboard	2025-08-04 05:23:52.472	1
488	1	dashboard_view	0	dashboard	2025-08-04 05:24:26.571	1
489	20	dashboard_view	0	dashboard	2025-08-04 05:24:26.717	1
490	20	dashboard_view	0	dashboard	2025-08-04 05:24:33.311	1
491	21	dashboard_view	0	dashboard	2025-08-04 05:25:02.779	1
492	22	dashboard_view	0	dashboard	2025-08-04 05:25:06.051	1
493	23	dashboard_view	0	dashboard	2025-08-04 05:26:48.902	1
494	24	dashboard_view	0	dashboard	2025-08-04 05:26:58.077	1
495	20	dashboard_view	0	dashboard	2025-08-04 05:28:15.248	1
496	24	course_assign	2	course	2025-08-04 05:28:22.899	1
497	24	course_assign	4	course	2025-08-04 05:28:45.95	1
498	23	course_assign	2	course	2025-08-04 05:28:54.892	1
499	23	course_assign	4	course	2025-08-04 05:29:03.746	1
500	20	dashboard_view	0	dashboard	2025-08-04 05:29:08.469	1
501	24	dashboard_view	0	dashboard	2025-08-04 05:29:50.458	1
502	22	course_assign	4	course	2025-08-04 05:29:58.479	1
503	20	dashboard_view	0	dashboard	2025-08-04 05:29:59.061	1
504	19	dashboard_view	0	dashboard	2025-08-04 05:30:13.528	1
505	22	course_assign	2	course	2025-08-04 05:30:19.795	1
506	21	course_assign	2	course	2025-08-04 05:30:30.964	1
507	21	course_assign	4	course	2025-08-04 05:30:39.326	1
508	20	dashboard_view	0	dashboard	2025-08-04 05:30:44.292	1
509	19	course_assign	2	course	2025-08-04 05:31:07.612	1
510	20	dashboard_view	0	dashboard	2025-08-04 05:31:13.775	1
511	19	course_assign	4	course	2025-08-04 05:31:16.33	1
512	20	dashboard_view	0	dashboard	2025-08-04 05:32:42.272	1
513	20	course_assign	2	course	2025-08-04 05:32:52.575	1
514	20	dashboard_view	0	dashboard	2025-08-04 05:32:52.924	1
515	20	course_assign	4	course	2025-08-04 05:32:59.254	1
516	1	dashboard_view	0	dashboard	2025-08-04 05:35:53.038	1
517	20	dashboard_view	0	dashboard	2025-08-04 05:36:02.997	1
518	20	dashboard_view	0	dashboard	2025-08-04 05:36:06.077	1
519	21	dashboard_view	0	dashboard	2025-08-04 05:36:19.578	1
520	24	dashboard_view	0	dashboard	2025-08-04 05:36:38.188	1
521	24	dashboard_view	0	dashboard	2025-08-04 05:37:24.402	1
522	10	dashboard_view	0	dashboard	2025-08-04 05:38:01.917	1
523	25	dashboard_view	0	dashboard	2025-08-04 05:40:33.981	1
524	25	dashboard_view	0	dashboard	2025-08-04 05:41:14.835	1
525	25	dashboard_view	0	dashboard	2025-08-04 05:42:12.693	1
526	25	dashboard_view	0	dashboard	2025-08-04 05:43:16.344	1
527	25	dashboard_view	0	dashboard	2025-08-04 05:43:33.395	1
528	26	dashboard_view	0	dashboard	2025-08-04 05:44:28.275	1
529	25	course_assign	2	course	2025-08-04 05:44:41.659	1
530	25	course_assign	4	course	2025-08-04 05:44:49.131	1
531	26	course_assign	2	course	2025-08-04 05:44:57.274	1
532	26	course_assign	4	course	2025-08-04 05:45:07.494	1
533	25	dashboard_view	0	dashboard	2025-08-04 05:48:42.383	1
534	26	dashboard_view	0	dashboard	2025-08-04 05:51:56.314	1
535	25	dashboard_view	0	dashboard	2025-08-04 05:52:15.392	1
536	26	dashboard_view	0	dashboard	2025-08-04 05:54:35.334	1
537	26	dashboard_view	0	dashboard	2025-08-04 05:54:50.332	1
538	25	dashboard_view	0	dashboard	2025-08-04 05:56:11.672	1
539	26	dashboard_view	0	dashboard	2025-08-04 05:58:21.374	1
540	26	dashboard_view	0	dashboard	2025-08-04 05:58:22.477	1
541	26	dashboard_view	0	dashboard	2025-08-04 05:58:38.733	1
542	26	dashboard_view	0	dashboard	2025-08-04 05:58:40.089	1
543	26	dashboard_view	0	dashboard	2025-08-04 05:58:48.804	1
544	26	dashboard_view	0	dashboard	2025-08-04 06:01:14.979	1
545	26	dashboard_view	0	dashboard	2025-08-04 06:04:38.705	1
546	25	dashboard_view	0	dashboard	2025-08-04 06:06:12.392	1
547	26	dashboard_view	0	dashboard	2025-08-04 06:11:31.832	1
548	25	dashboard_view	0	dashboard	2025-08-04 06:11:51.237	1
549	25	dashboard_view	0	dashboard	2025-08-04 06:15:47.079	1
550	19	dashboard_view	0	dashboard	2025-08-04 06:57:21.008	1
551	22	dashboard_view	0	dashboard	2025-08-04 07:02:49.143	1
552	25	dashboard_view	0	dashboard	2025-08-04 07:03:20.173	1
553	25	dashboard_view	0	dashboard	2025-08-04 07:04:57.475	1
554	25	dashboard_view	0	dashboard	2025-08-04 07:08:17.767	1
555	25	dashboard_view	0	dashboard	2025-08-04 07:12:56.571	1
556	25	dashboard_view	0	dashboard	2025-08-04 07:17:11.416	1
557	25	dashboard_view	0	dashboard	2025-08-04 07:19:40.514	1
558	25	dashboard_view	0	dashboard	2025-08-04 07:24:16.882	1
559	25	dashboard_view	0	dashboard	2025-08-04 07:31:43.103	1
560	25	dashboard_view	0	dashboard	2025-08-04 08:05:21.607	1
561	25	dashboard_view	0	dashboard	2025-08-04 09:34:16.054	1
562	25	dashboard_view	0	dashboard	2025-08-04 09:39:17.447	1
563	22	dashboard_view	0	dashboard	2025-08-05 05:04:21.258	1
564	23	dashboard_view	0	dashboard	2025-08-05 05:06:02.168	1
565	10	dashboard_view	0	dashboard	2025-08-05 05:06:36.18	1
566	23	dashboard_view	0	dashboard	2025-08-05 05:06:39.761	1
567	19	dashboard_view	0	dashboard	2025-08-05 05:07:02.561	1
568	23	dashboard_view	0	dashboard	2025-08-05 05:07:15.955	1
569	20	dashboard_view	0	dashboard	2025-08-05 05:07:30.816	1
570	19	dashboard_view	0	dashboard	2025-08-05 05:21:42.171	1
571	24	dashboard_view	0	dashboard	2025-08-05 05:22:41.936	1
572	24	dashboard_view	0	dashboard	2025-08-05 05:24:51.142	1
573	25	dashboard_view	0	dashboard	2025-08-05 05:25:48.741	1
574	21	dashboard_view	0	dashboard	2025-08-05 05:28:11.715	1
575	19	dashboard_view	0	dashboard	2025-08-05 05:28:35.221	1
576	25	dashboard_view	0	dashboard	2025-08-05 05:28:56.655	1
577	21	lesson_complete	25	lesson	2025-08-05 05:31:04.703	1
578	26	dashboard_view	0	dashboard	2025-08-05 05:36:04.934	1
579	20	dashboard_view	0	dashboard	2025-08-05 05:40:02.666	1
580	20	lesson_complete	25	lesson	2025-08-05 05:41:16.207	1
581	20	lesson_complete	26	lesson	2025-08-05 05:41:22.911	1
582	25	dashboard_view	0	dashboard	2025-08-05 05:41:39.635	1
583	20	lesson_complete	27	lesson	2025-08-05 05:42:55.283	1
584	20	lesson_complete	38	lesson	2025-08-05 05:45:57.889	1
585	20	lesson_complete	39	lesson	2025-08-05 05:46:59.335	1
586	23	dashboard_view	0	dashboard	2025-08-05 05:47:34.588	1
587	23	lesson_complete	25	lesson	2025-08-05 05:50:22.242	1
588	19	lesson_complete	25	lesson	2025-08-05 05:53:04.415	1
589	19	lesson_complete	26	lesson	2025-08-05 05:53:11.553	1
594	26	lesson_complete	25	lesson	2025-08-05 06:00:02.346	1
595	26	lesson_complete	26	lesson	2025-08-05 06:00:15.752	1
597	26	lesson_complete	38	lesson	2025-08-05 06:01:41.734	1
598	26	lesson_complete	39	lesson	2025-08-05 06:01:48.613	1
599	23	dashboard_view	0	dashboard	2025-08-05 06:02:20.17	1
604	22	lesson_complete	26	lesson	2025-08-05 06:05:01.365	1
605	21	lesson_complete	26	lesson	2025-08-05 06:05:12.694	1
606	21	lesson_complete	27	lesson	2025-08-05 06:05:17.46	1
607	22	lesson_complete	27	lesson	2025-08-05 06:05:47.838	1
608	24	dashboard_view	0	dashboard	2025-08-05 06:05:53.21	1
609	24	lesson_complete	25	lesson	2025-08-05 06:06:15.085	1
617	21	lesson_complete	40	lesson	2025-08-05 06:09:27.623	1
618	22	lesson_complete	40	lesson	2025-08-05 06:10:58.377	1
619	25	lesson_complete	27	lesson	2025-08-05 06:12:38.903	1
620	23	lesson_complete	26	lesson	2025-08-05 06:14:30.57	1
621	23	lesson_complete	27	lesson	2025-08-05 06:16:38.945	1
622	23	lesson_complete	38	lesson	2025-08-05 06:20:20.54	1
623	19	lesson_complete	38	lesson	2025-08-05 06:21:55.847	1
628	25	dashboard_view	0	dashboard	2025-08-05 06:25:40.742	1
590	20	lesson_complete	40	lesson	2025-08-05 05:53:50.325	1
591	23	dashboard_view	0	dashboard	2025-08-05 05:54:13.136	1
592	19	lesson_complete	27	lesson	2025-08-05 05:55:15.875	1
593	26	dashboard_view	0	dashboard	2025-08-05 05:59:23.437	1
596	26	lesson_complete	27	lesson	2025-08-05 06:00:54.098	1
600	22	dashboard_view	0	dashboard	2025-08-05 06:02:55.424	1
601	26	lesson_complete	40	lesson	2025-08-05 06:03:10.571	1
602	22	lesson_complete	25	lesson	2025-08-05 06:04:24.639	1
603	21	dashboard_view	0	dashboard	2025-08-05 06:04:55.835	1
610	24	lesson_complete	26	lesson	2025-08-05 06:06:21.642	1
611	21	lesson_complete	38	lesson	2025-08-05 06:06:38.71	1
612	21	lesson_complete	39	lesson	2025-08-05 06:06:42.792	1
613	24	lesson_complete	27	lesson	2025-08-05 06:06:52.25	1
614	25	dashboard_view	0	dashboard	2025-08-05 06:07:03.899	1
615	22	lesson_complete	38	lesson	2025-08-05 06:07:49.323	1
616	22	lesson_complete	39	lesson	2025-08-05 06:07:59.302	1
624	23	lesson_complete	39	lesson	2025-08-05 06:22:33.918	1
625	23	lesson_complete	40	lesson	2025-08-05 06:23:49.483	1
626	19	lesson_complete	39	lesson	2025-08-05 06:24:05.724	1
627	19	lesson_complete	40	lesson	2025-08-05 06:24:57.284	1
629	24	lesson_complete	38	lesson	2025-08-05 06:26:54.377	1
630	24	lesson_complete	39	lesson	2025-08-05 06:27:10.5	1
631	25	lesson_complete	40	lesson	2025-08-05 06:33:02.304	1
632	24	lesson_complete	40	lesson	2025-08-05 06:33:54.395	1
633	25	lesson_complete	25	lesson	2025-08-05 06:35:18.979	1
634	24	dashboard_view	0	dashboard	2025-08-05 06:37:05.136	1
635	24	dashboard_view	0	dashboard	2025-08-05 07:13:06.802	1
636	24	dashboard_view	0	dashboard	2025-08-05 08:12:20.041	1
637	22	dashboard_view	0	dashboard	2025-08-05 08:14:02.289	1
638	19	dashboard_view	0	dashboard	2025-08-05 09:54:24.091	1
639	24	dashboard_view	0	dashboard	2025-08-05 10:51:41.674	1
640	25	dashboard_view	0	dashboard	2025-08-05 10:54:29.192	1
641	25	dashboard_view	0	dashboard	2025-08-05 10:55:17.411	1
642	24	dashboard_view	0	dashboard	2025-08-05 13:59:46.83	1
643	19	dashboard_view	0	dashboard	2025-08-05 14:02:36.123	1
644	1	dashboard_view	0	dashboard	2025-08-05 14:12:38.254	1
645	19	lesson_complete	41	lesson	2025-08-05 16:08:00.535	1
646	19	lesson_complete	42	lesson	2025-08-05 16:10:27.587	1
647	19	lesson_complete	43	lesson	2025-08-05 16:12:30.446	1
648	19	lesson_complete	44	lesson	2025-08-05 16:30:42.475	1
649	24	lesson_complete	43	lesson	2025-08-05 18:36:12.096	1
650	24	lesson_complete	46	lesson	2025-08-05 18:48:16.379	1
651	22	dashboard_view	0	dashboard	2025-08-06 03:56:34.526	1
652	26	dashboard_view	0	dashboard	2025-08-06 03:57:32.631	1
653	20	dashboard_view	0	dashboard	2025-08-06 03:59:06.036	1
654	25	dashboard_view	0	dashboard	2025-08-06 03:59:56.371	1
655	25	dashboard_view	0	dashboard	2025-08-06 04:02:25.516	1
656	20	lesson_complete	41	lesson	2025-08-06 04:05:59.442	1
657	20	lesson_complete	42	lesson	2025-08-06 04:06:05.264	1
658	25	dashboard_view	0	dashboard	2025-08-06 04:07:32.768	1
659	20	lesson_complete	43	lesson	2025-08-06 04:08:58.453	1
660	1	dashboard_view	0	dashboard	2025-08-06 04:10:53.851	1
661	10	dashboard_view	0	dashboard	2025-08-06 04:14:15.326	1
662	25	dashboard_view	0	dashboard	2025-08-06 04:14:39.933	1
663	27	dashboard_view	0	dashboard	2025-08-06 04:16:12.416	1
664	25	dashboard_view	0	dashboard	2025-08-06 04:16:51.111	1
665	27	course_assign	2	course	2025-08-06 04:17:32.906	1
666	27	course_assign	4	course	2025-08-06 04:17:42.111	1
667	25	dashboard_view	0	dashboard	2025-08-06 04:18:31.309	1
668	25	dashboard_view	0	dashboard	2025-08-06 04:19:45.431	1
669	25	dashboard_view	0	dashboard	2025-08-06 04:20:19.885	1
670	1	dashboard_view	0	dashboard	2025-08-06 04:22:07.79	1
671	1	dashboard_view	0	dashboard	2025-08-06 04:22:13.074	1
672	22	dashboard_view	0	dashboard	2025-08-06 04:23:09.805	1
673	20	lesson_complete	44	lesson	2025-08-06 04:23:28.424	1
674	20	lesson_complete	45	lesson	2025-08-06 04:23:33.09	1
675	27	dashboard_view	0	dashboard	2025-08-06 04:25:05.91	1
676	21	dashboard_view	0	dashboard	2025-08-06 04:25:09.107	1
677	23	lesson_complete	41	lesson	2025-08-06 04:29:27.074	1
678	21	dashboard_view	0	dashboard	2025-08-06 04:29:35.001	1
679	20	lesson_complete	46	lesson	2025-08-06 04:30:32.74	1
680	21	dashboard_view	0	dashboard	2025-08-06 04:31:16.206	1
681	20	lesson_complete	47	lesson	2025-08-06 04:33:06.399	1
682	20	lesson_complete	48	lesson	2025-08-06 04:33:13.132	1
683	26	lesson_complete	41	lesson	2025-08-06 04:34:10.924	1
684	26	lesson_complete	42	lesson	2025-08-06 04:34:27.284	1
685	27	dashboard_view	0	dashboard	2025-08-06 04:35:03.122	1
686	27	dashboard_view	0	dashboard	2025-08-06 04:35:24.249	1
687	23	lesson_complete	43	lesson	2025-08-06 04:35:36.775	1
688	20	lesson_complete	49	lesson	2025-08-06 04:36:27.474	1
689	27	lesson_complete	27	lesson	2025-08-06 04:37:26.634	1
690	24	lesson_complete	41	lesson	2025-08-06 04:38:07.66	1
691	24	lesson_complete	42	lesson	2025-08-06 04:38:17.991	1
692	26	lesson_complete	43	lesson	2025-08-06 04:38:28.811	1
693	27	lesson_complete	40	lesson	2025-08-06 04:39:19.452	1
694	27	dashboard_view	0	dashboard	2025-08-06 04:39:23.873	1
695	27	lesson_complete	25	lesson	2025-08-06 04:39:43.324	1
696	21	dashboard_view	0	dashboard	2025-08-06 04:40:48.658	1
697	22	lesson_complete	41	lesson	2025-08-06 04:41:06.062	1
698	27	lesson_complete	26	lesson	2025-08-06 04:41:53.668	1
699	27	lesson_complete	39	lesson	2025-08-06 04:42:07.611	1
700	21	lesson_complete	41	lesson	2025-08-06 04:42:15.826	1
701	27	dashboard_view	0	dashboard	2025-08-06 04:42:18.279	1
702	21	lesson_complete	42	lesson	2025-08-06 04:42:50.274	1
703	26	lesson_complete	44	lesson	2025-08-06 04:43:04.122	1
704	26	lesson_complete	45	lesson	2025-08-06 04:43:13.426	1
705	21	lesson_complete	43	lesson	2025-08-06 04:46:26.964	1
706	22	lesson_complete	43	lesson	2025-08-06 04:46:41.319	1
707	22	lesson_complete	44	lesson	2025-08-06 04:46:53.914	1
708	23	lesson_complete	46	lesson	2025-08-06 04:47:04.545	1
709	27	lesson_complete	43	lesson	2025-08-06 04:47:55.641	1
710	26	lesson_complete	46	lesson	2025-08-06 04:47:56.158	1
711	23	lesson_complete	45	lesson	2025-08-06 04:48:57.329	1
712	23	lesson_complete	44	lesson	2025-08-06 04:49:00.075	1
713	22	lesson_complete	46	lesson	2025-08-06 04:49:13.329	1
714	22	lesson_complete	45	lesson	2025-08-06 04:49:20.287	1
720	27	lesson_complete	42	lesson	2025-08-06 04:50:03.013	1
721	22	lesson_complete	49	lesson	2025-08-06 04:52:33.749	1
715	22	lesson_complete	42	lesson	2025-08-06 04:49:25.618	1
716	20	lesson_complete	50	lesson	2025-08-06 04:49:26.237	1
717	22	lesson_complete	47	lesson	2025-08-06 04:49:35.384	1
718	22	lesson_complete	48	lesson	2025-08-06 04:49:39.243	1
719	27	lesson_complete	41	lesson	2025-08-06 04:49:51.411	1
722	1	dashboard_view	0	dashboard	2025-08-06 04:52:42.526	1
723	20	lesson_complete	51	lesson	2025-08-06 04:53:24.673	1
724	20	lesson_complete	52	lesson	2025-08-06 04:54:52.858	1
725	20	lesson_complete	80	lesson	2025-08-06 04:56:28.251	1
726	1	dashboard_view	0	dashboard	2025-08-06 06:20:02.733	1
727	1	dashboard_view	0	dashboard	2025-08-06 06:20:57.332	1
728	27	dashboard_view	0	dashboard	2025-08-06 06:22:21.039	1
729	22	dashboard_view	0	dashboard	2025-08-06 06:22:38.534	1
730	24	lesson_complete	98	lesson	2025-08-06 06:35:11.525	1
731	24	lesson_complete	99	lesson	2025-08-06 06:35:17.898	1
732	24	dashboard_view	0	dashboard	2025-08-06 06:38:35.529	1
733	24	lesson_complete	100	lesson	2025-08-06 06:42:50.601	1
734	19	dashboard_view	0	dashboard	2025-08-06 06:43:18.446	1
735	19	lesson_complete	45	lesson	2025-08-06 06:43:33.62	1
736	19	lesson_complete	98	lesson	2025-08-06 06:43:43.772	1
737	19	lesson_complete	99	lesson	2025-08-06 06:43:48.425	1
738	23	dashboard_view	0	dashboard	2025-08-06 06:45:20.953	1
739	19	lesson_complete	100	lesson	2025-08-06 06:46:39.962	1
740	26	dashboard_view	0	dashboard	2025-08-06 06:53:58.489	1
741	21	lesson_complete	98	lesson	2025-08-06 07:09:41.059	1
742	21	lesson_complete	99	lesson	2025-08-06 07:10:33.155	1
743	23	dashboard_view	0	dashboard	2025-08-06 07:11:16.223	1
744	26	lesson_complete	98	lesson	2025-08-06 07:18:01.634	1
745	26	lesson_complete	99	lesson	2025-08-06 07:18:19.45	1
746	19	lesson_complete	46	lesson	2025-08-06 07:19:39.437	1
747	26	lesson_complete	100	lesson	2025-08-06 07:21:00.706	1
748	22	lesson_complete	98	lesson	2025-08-06 08:12:31.671	1
749	1	dashboard_view	0	dashboard	2025-08-06 08:24:54.482	1
750	27	lesson_complete	38	lesson	2025-08-06 08:37:30.712	1
751	27	lesson_complete	100	lesson	2025-08-06 08:38:43.896	1
752	23	lesson_complete	98	lesson	2025-08-06 08:45:57.189	1
753	23	lesson_complete	99	lesson	2025-08-06 08:52:52.654	1
754	23	lesson_complete	100	lesson	2025-08-06 08:54:33.693	1
755	27	lesson_complete	99	lesson	2025-08-06 09:13:25.9	1
756	27	lesson_complete	98	lesson	2025-08-06 09:13:39.208	1
757	27	dashboard_view	0	dashboard	2025-08-06 09:14:49.439	1
758	20	dashboard_view	0	dashboard	2025-08-06 09:19:05.799	1
759	20	lesson_complete	98	lesson	2025-08-06 09:19:22.036	1
760	20	lesson_complete	99	lesson	2025-08-06 09:19:28.351	1
761	20	lesson_complete	100	lesson	2025-08-06 09:22:38.958	1
762	19	lesson_complete	47	lesson	2025-08-06 09:34:11.462	1
763	19	lesson_complete	48	lesson	2025-08-06 09:34:15.664	1
764	19	lesson_complete	49	lesson	2025-08-06 09:37:06.422	1
765	19	lesson_complete	50	lesson	2025-08-06 15:49:01.339	1
766	19	lesson_complete	51	lesson	2025-08-06 16:02:38.055	1
767	19	lesson_complete	52	lesson	2025-08-06 16:04:51.183	1
768	24	lesson_complete	44	lesson	2025-08-06 17:04:34.839	1
769	24	lesson_complete	45	lesson	2025-08-06 17:04:44.867	1
770	19	dashboard_view	0	dashboard	2025-08-07 03:47:34.19	1
771	24	dashboard_view	0	dashboard	2025-08-07 03:47:34.422	1
772	20	dashboard_view	0	dashboard	2025-08-07 03:48:40.423	1
773	20	dashboard_view	0	dashboard	2025-08-07 03:51:30.415	1
774	21	dashboard_view	0	dashboard	2025-08-07 03:54:50.421	1
775	22	dashboard_view	0	dashboard	2025-08-07 03:57:29.635	1
776	26	dashboard_view	0	dashboard	2025-08-07 03:58:33.618	1
777	27	dashboard_view	0	dashboard	2025-08-07 04:00:52.976	1
778	27	dashboard_view	0	dashboard	2025-08-07 04:05:59.389	1
779	27	dashboard_view	0	dashboard	2025-08-07 04:06:09.425	1
780	22	lesson_complete	50	lesson	2025-08-07 04:15:04.305	1
781	22	lesson_complete	51	lesson	2025-08-07 04:15:34.941	1
782	22	lesson_complete	52	lesson	2025-08-07 04:17:48.692	1
783	20	dashboard_view	0	dashboard	2025-08-07 04:20:30.214	1
784	20	dashboard_view	0	dashboard	2025-08-07 04:20:47.038	1
785	21	lesson_complete	44	lesson	2025-08-07 04:21:47.579	1
786	21	lesson_complete	45	lesson	2025-08-07 04:24:31.219	1
787	21	lesson_complete	46	lesson	2025-08-07 04:26:50.286	1
788	20	dashboard_view	0	dashboard	2025-08-07 04:29:36.011	1
789	21	dashboard_view	0	dashboard	2025-08-07 05:31:29.655	1
790	20	dashboard_view	0	dashboard	2025-08-07 05:43:01.526	1
791	24	lesson_complete	49	lesson	2025-08-07 06:10:48.746	1
792	24	dashboard_view	0	dashboard	2025-08-07 07:01:50.903	1
793	24	lesson_complete	47	lesson	2025-08-07 07:02:48.927	1
794	21	lesson_complete	47	lesson	2025-08-07 07:05:20.584	1
795	21	lesson_complete	48	lesson	2025-08-07 07:06:25.737	1
796	27	dashboard_view	0	dashboard	2025-08-07 07:25:31.725	1
797	27	lesson_complete	44	lesson	2025-08-07 07:25:53.609	1
798	27	lesson_complete	45	lesson	2025-08-07 07:25:59.612	1
799	27	lesson_complete	46	lesson	2025-08-07 07:27:26.52	1
800	27	dashboard_view	0	dashboard	2025-08-07 07:27:56.166	1
801	21	lesson_complete	49	lesson	2025-08-07 07:28:39.029	1
802	23	dashboard_view	0	dashboard	2025-08-07 07:29:54.744	1
803	27	lesson_complete	47	lesson	2025-08-07 07:33:34.346	1
804	27	lesson_complete	48	lesson	2025-08-07 07:50:48.824	1
805	27	lesson_complete	49	lesson	2025-08-07 07:54:27.036	1
806	26	dashboard_view	0	dashboard	2025-08-07 08:41:07.95	1
807	26	lesson_complete	47	lesson	2025-08-07 08:49:04.302	1
808	26	lesson_complete	48	lesson	2025-08-07 08:49:13.419	1
809	19	lesson_complete	80	lesson	2025-08-07 08:51:23.443	1
810	26	lesson_complete	49	lesson	2025-08-07 08:52:27.484	1
811	19	lesson_complete	81	lesson	2025-08-07 08:55:21.956	1
812	19	lesson_complete	82	lesson	2025-08-07 08:56:13.405	1
813	19	lesson_complete	83	lesson	2025-08-07 09:02:56.294	1
814	19	lesson_complete	84	lesson	2025-08-07 09:03:25.801	1
815	19	lesson_complete	85	lesson	2025-08-07 09:04:00.538	1
816	19	lesson_complete	231	lesson	2025-08-07 09:05:06.824	1
817	23	lesson_complete	47	lesson	2025-08-07 09:24:03.666	1
818	23	lesson_complete	48	lesson	2025-08-07 09:24:19.059	1
819	20	dashboard_view	0	dashboard	2025-08-07 09:24:50.861	1
820	19	dashboard_view	0	dashboard	2025-08-07 09:35:17.515	1
821	22	dashboard_view	0	dashboard	2025-08-07 09:51:31.123	1
822	23	lesson_complete	49	lesson	2025-08-07 09:55:33.95	1
823	24	dashboard_view	0	dashboard	2025-08-07 14:12:52.068	1
824	24	lesson_complete	48	lesson	2025-08-07 14:13:16.989	1
825	24	dashboard_view	0	dashboard	2025-08-07 15:59:44.681	1
826	24	dashboard_view	0	dashboard	2025-08-07 15:59:47.854	1
827	24	dashboard_view	0	dashboard	2025-08-07 16:02:26.371	1
828	24	dashboard_view	0	dashboard	2025-08-07 18:24:34.981	1
829	24	lesson_complete	52	lesson	2025-08-07 18:27:34.897	1
830	24	dashboard_view	0	dashboard	2025-08-08 03:39:04.019	1
831	19	dashboard_view	0	dashboard	2025-08-08 03:53:24.7	1
832	22	lesson_complete	80	lesson	2025-08-08 03:57:57.434	1
833	27	dashboard_view	0	dashboard	2025-08-08 03:58:29.156	1
834	20	dashboard_view	0	dashboard	2025-08-08 04:00:09.416	1
835	26	dashboard_view	0	dashboard	2025-08-08 04:01:09.423	1
836	20	lesson_complete	83	lesson	2025-08-08 04:03:15.99	1
837	27	dashboard_view	0	dashboard	2025-08-08 04:03:25.016	1
838	27	dashboard_view	0	dashboard	2025-08-08 04:04:13.281	1
839	24	lesson_complete	82	lesson	2025-08-08 04:15:04.266	1
840	27	dashboard_view	0	dashboard	2025-08-08 04:17:13.398	1
841	27	dashboard_view	0	dashboard	2025-08-08 04:17:38.516	1
842	27	dashboard_view	0	dashboard	2025-08-08 04:18:37.676	1
843	27	lesson_complete	51	lesson	2025-08-08 04:47:58.655	1
844	27	lesson_complete	50	lesson	2025-08-08 04:48:05.322	1
845	22	dashboard_view	0	dashboard	2025-08-08 04:49:57.472	1
846	21	dashboard_view	0	dashboard	2025-08-08 04:52:53.965	1
847	1	dashboard_view	0	dashboard	2025-08-08 05:51:53.235	1
848	27	dashboard_view	0	dashboard	2025-08-08 06:10:35.044	1
849	21	dashboard_view	0	dashboard	2025-08-08 06:32:43.548	1
850	21	lesson_complete	50	lesson	2025-08-08 06:33:01.332	1
851	21	lesson_complete	51	lesson	2025-08-08 06:33:06.967	1
852	27	dashboard_view	0	dashboard	2025-08-08 06:39:39.989	1
853	21	lesson_complete	52	lesson	2025-08-08 06:39:47.504	1
854	27	lesson_complete	52	lesson	2025-08-08 06:46:06.583	1
855	27	dashboard_view	0	dashboard	2025-08-08 06:49:03.337	1
856	27	lesson_complete	95	lesson	2025-08-08 06:52:20.57	1
857	27	lesson_complete	94	lesson	2025-08-08 06:52:29.856	1
858	27	lesson_complete	82	lesson	2025-08-08 06:55:05.102	1
859	27	lesson_complete	81	lesson	2025-08-08 06:58:56.78	1
860	9	dashboard_view	0	dashboard	2025-08-08 07:00:12.863	1
861	21	lesson_complete	80	lesson	2025-08-08 07:00:38.757	1
862	21	lesson_complete	81	lesson	2025-08-08 07:01:06.604	1
863	27	lesson_complete	80	lesson	2025-08-08 07:03:19.252	1
864	21	lesson_complete	82	lesson	2025-08-08 07:07:21.977	1
865	26	dashboard_view	0	dashboard	2025-08-08 08:23:13.994	1
866	26	lesson_complete	52	lesson	2025-08-08 08:56:57.458	1
867	26	lesson_complete	50	lesson	2025-08-08 08:57:59.263	1
868	26	lesson_complete	51	lesson	2025-08-08 08:58:08.769	1
869	27	dashboard_view	0	dashboard	2025-08-08 09:49:24.906	1
870	23	dashboard_view	0	dashboard	2025-08-08 10:01:23.819	1
871	23	dashboard_view	0	dashboard	2025-08-08 10:01:34.442	1
872	22	dashboard_view	0	dashboard	2025-08-08 10:02:20.459	1
873	22	lesson_complete	81	lesson	2025-08-08 10:03:04.137	1
874	27	dashboard_view	0	dashboard	2025-08-08 10:05:15.513	1
875	22	lesson_complete	82	lesson	2025-08-08 10:06:16.752	1
876	22	lesson_complete	83	lesson	2025-08-08 10:06:29.684	1
877	22	lesson_complete	84	lesson	2025-08-08 10:06:38.802	1
878	27	dashboard_view	0	dashboard	2025-08-08 10:07:38.197	1
879	27	dashboard_view	0	dashboard	2025-08-08 10:07:53.262	1
880	23	lesson_complete	50	lesson	2025-08-08 10:10:30.18	1
881	23	dashboard_view	0	dashboard	2025-08-08 13:37:07.544	1
882	9	dashboard_view	0	dashboard	2025-08-09 04:03:56.287	1
883	15	dashboard_view	0	dashboard	2025-08-09 04:16:29.88	1
884	1	dashboard_view	0	dashboard	2025-08-09 04:23:34.039	1
885	15	course_assign	4	course	2025-08-09 04:23:57.976	1
886	19	dashboard_view	0	dashboard	2025-08-10 14:52:48.821	1
887	19	dashboard_view	0	dashboard	2025-08-10 15:09:06.527	1
888	19	lesson_complete	397	lesson	2025-08-10 15:09:27.039	1
889	19	lesson_complete	208	lesson	2025-08-10 15:09:51.756	1
890	19	lesson_complete	219	lesson	2025-08-10 16:44:30.439	1
891	19	dashboard_view	0	dashboard	2025-08-10 16:47:11.705	1
892	19	lesson_complete	220	lesson	2025-08-10 16:48:09.438	1
893	19	lesson_complete	245	lesson	2025-08-10 16:51:27.356	1
894	19	lesson_complete	398	lesson	2025-08-10 17:02:04.869	1
895	24	dashboard_view	0	dashboard	2025-08-11 03:25:08.834	1
896	20	dashboard_view	0	dashboard	2025-08-11 03:56:16.165	1
897	27	dashboard_view	0	dashboard	2025-08-11 03:56:50.417	1
898	9	dashboard_view	0	dashboard	2025-08-11 03:56:55.441	1
899	20	lesson_complete	81	lesson	2025-08-11 03:57:19.623	1
900	20	lesson_complete	84	lesson	2025-08-11 03:58:17.413	1
901	20	lesson_complete	85	lesson	2025-08-11 03:58:22.021	1
902	20	lesson_complete	88	lesson	2025-08-11 03:58:44.916	1
903	20	lesson_complete	89	lesson	2025-08-11 03:58:47.291	1
904	20	lesson_complete	92	lesson	2025-08-11 03:58:53.66	1
905	20	lesson_complete	93	lesson	2025-08-11 03:58:57.778	1
906	20	lesson_complete	94	lesson	2025-08-11 03:59:10.062	1
907	20	lesson_complete	95	lesson	2025-08-11 03:59:12.725	1
908	20	lesson_complete	96	lesson	2025-08-11 03:59:19.118	1
909	20	lesson_complete	97	lesson	2025-08-11 03:59:22.756	1
910	20	lesson_complete	231	lesson	2025-08-11 03:59:35.521	1
911	20	lesson_complete	82	lesson	2025-08-11 04:01:52.038	1
912	27	dashboard_view	0	dashboard	2025-08-11 04:14:02.51	1
913	22	dashboard_view	0	dashboard	2025-08-11 04:16:44.508	1
914	23	dashboard_view	0	dashboard	2025-08-11 04:17:30.22	1
915	23	lesson_complete	51	lesson	2025-08-11 04:17:57.101	1
916	23	lesson_complete	52	lesson	2025-08-11 04:19:44.839	1
917	23	lesson_complete	80	lesson	2025-08-11 04:19:53.832	1
918	23	lesson_complete	81	lesson	2025-08-11 04:19:56.589	1
919	23	lesson_complete	82	lesson	2025-08-11 04:20:49.117	1
920	27	dashboard_view	0	dashboard	2025-08-11 04:26:47.167	1
921	23	dashboard_view	0	dashboard	2025-08-11 04:28:17.575	1
922	26	dashboard_view	0	dashboard	2025-08-11 04:34:04.328	1
923	24	dashboard_view	0	dashboard	2025-08-11 04:37:37.739	1
924	21	dashboard_view	0	dashboard	2025-08-11 04:38:09.292	1
925	24	dashboard_view	0	dashboard	2025-08-11 04:41:10.747	1
926	22	dashboard_view	0	dashboard	2025-08-11 04:45:02.023	1
927	19	lesson_complete	221	lesson	2025-08-11 04:45:07.59	1
928	27	dashboard_view	0	dashboard	2025-08-11 04:45:23.79	1
929	19	lesson_complete	222	lesson	2025-08-11 04:45:35.172	1
930	26	lesson_complete	80	lesson	2025-08-11 04:46:12.29	1
931	26	lesson_complete	81	lesson	2025-08-11 04:46:21.873	1
932	23	lesson_complete	96	lesson	2025-08-11 04:47:04.959	1
933	19	lesson_complete	246	lesson	2025-08-11 04:47:10.033	1
934	26	lesson_complete	82	lesson	2025-08-11 04:49:12.85	1
935	23	lesson_complete	97	lesson	2025-08-11 04:49:46.928	1
936	1	dashboard_view	0	dashboard	2025-08-11 04:58:05.391	1
937	24	lesson_complete	50	lesson	2025-08-11 05:30:00.258	1
938	24	lesson_complete	51	lesson	2025-08-11 05:30:06.469	1
939	24	lesson_complete	80	lesson	2025-08-11 05:30:17.646	1
940	24	lesson_complete	81	lesson	2025-08-11 05:30:28.746	1
941	27	dashboard_view	0	dashboard	2025-08-11 05:33:09.921	1
942	23	dashboard_view	0	dashboard	2025-08-11 05:40:14.56	1
943	27	dashboard_view	0	dashboard	2025-08-11 05:55:32.536	1
944	21	lesson_complete	83	lesson	2025-08-11 05:56:38.999	1
945	21	lesson_complete	84	lesson	2025-08-11 05:58:32.792	1
946	27	dashboard_view	0	dashboard	2025-08-11 06:03:25.136	1
947	27	dashboard_view	0	dashboard	2025-08-11 06:03:28.008	1
948	24	lesson_complete	231	lesson	2025-08-11 06:12:54.098	1
949	24	lesson_complete	94	lesson	2025-08-11 06:13:08.976	1
950	24	lesson_complete	95	lesson	2025-08-11 06:13:15.967	1
951	27	lesson_complete	83	lesson	2025-08-11 06:23:40.715	1
952	21	dashboard_view	0	dashboard	2025-08-11 06:31:17.627	1
953	23	dashboard_view	0	dashboard	2025-08-11 07:01:14.01	1
954	26	dashboard_view	0	dashboard	2025-08-11 07:18:34.423	1
955	23	dashboard_view	0	dashboard	2025-08-11 07:32:06.413	1
956	9	dashboard_view	0	dashboard	2025-08-11 08:13:54.828	1
957	26	lesson_complete	84	lesson	2025-08-11 08:15:07.152	1
958	26	lesson_complete	85	lesson	2025-08-11 08:15:49.879	1
959	26	lesson_complete	83	lesson	2025-08-11 08:17:09.14	1
960	20	dashboard_view	0	dashboard	2025-08-11 08:36:07.153	1
961	23	dashboard_view	0	dashboard	2025-08-11 08:50:56.641	1
962	27	dashboard_view	0	dashboard	2025-08-11 09:08:14.339	1
963	27	lesson_complete	84	lesson	2025-08-11 09:09:12.824	1
964	27	lesson_complete	88	lesson	2025-08-11 09:26:14.128	1
965	27	lesson_complete	89	lesson	2025-08-11 09:26:48.724	1
966	27	lesson_complete	85	lesson	2025-08-11 09:27:22.228	1
967	21	dashboard_view	0	dashboard	2025-08-11 10:00:19.628	1
968	27	dashboard_view	0	dashboard	2025-08-11 11:46:32.673	1
969	23	dashboard_view	0	dashboard	2025-08-11 13:33:34.504	1
970	23	lesson_complete	83	lesson	2025-08-11 13:41:25.606	1
971	23	lesson_complete	84	lesson	2025-08-11 13:41:55.998	1
972	23	lesson_complete	85	lesson	2025-08-11 13:42:01.608	1
973	23	lesson_complete	88	lesson	2025-08-11 13:49:17.011	1
974	23	lesson_complete	89	lesson	2025-08-11 13:49:21.549	1
975	23	lesson_complete	93	lesson	2025-08-11 14:05:27.134	1
976	23	lesson_complete	94	lesson	2025-08-11 14:05:33.713	1
977	23	lesson_complete	95	lesson	2025-08-11 14:05:36.147	1
978	23	lesson_complete	231	lesson	2025-08-11 14:17:37.971	1
979	23	lesson_complete	92	lesson	2025-08-11 14:18:36.827	1
980	23	lesson_complete	42	lesson	2025-08-11 14:18:52.702	1
981	15	dashboard_view	0	dashboard	2025-08-11 14:23:48.807	1
982	23	lesson_complete	397	lesson	2025-08-11 14:26:49.543	1
983	23	lesson_complete	208	lesson	2025-08-11 14:26:53.011	1
984	23	dashboard_view	0	dashboard	2025-08-11 15:06:08.273	1
985	24	dashboard_view	0	dashboard	2025-08-11 16:16:25.889	1
986	24	lesson_complete	83	lesson	2025-08-11 16:31:23.298	1
987	24	lesson_complete	84	lesson	2025-08-11 16:31:30.796	1
988	24	lesson_complete	85	lesson	2025-08-11 16:31:38.218	1
989	24	lesson_complete	88	lesson	2025-08-11 16:31:48.543	1
990	24	lesson_complete	89	lesson	2025-08-11 16:31:51.659	1
991	24	lesson_complete	92	lesson	2025-08-11 16:31:58.213	1
992	24	lesson_complete	93	lesson	2025-08-11 16:32:01.444	1
993	24	lesson_complete	96	lesson	2025-08-11 16:32:19.241	1
994	24	lesson_complete	97	lesson	2025-08-11 16:32:22.66	1
995	24	dashboard_view	0	dashboard	2025-08-11 16:32:35.116	1
996	24	lesson_complete	245	lesson	2025-08-11 17:34:57.099	1
997	24	lesson_complete	246	lesson	2025-08-11 17:56:52.912	1
998	24	dashboard_view	0	dashboard	2025-08-12 03:42:17.289	1
999	22	lesson_complete	85	lesson	2025-08-12 03:44:56.752	1
1000	20	dashboard_view	0	dashboard	2025-08-12 03:46:36.79	1
1001	27	dashboard_view	0	dashboard	2025-08-12 03:47:27.826	1
1002	27	dashboard_view	0	dashboard	2025-08-12 03:47:38.404	1
1003	20	dashboard_view	0	dashboard	2025-08-12 03:56:01.987	1
1004	27	dashboard_view	0	dashboard	2025-08-12 03:57:40.095	1
1005	27	lesson_complete	397	lesson	2025-08-12 03:58:11.175	1
1006	27	lesson_complete	208	lesson	2025-08-12 03:58:17.091	1
1007	19	dashboard_view	0	dashboard	2025-08-12 04:16:48.649	1
1008	19	lesson_complete	88	lesson	2025-08-12 04:17:05.463	1
1009	19	lesson_complete	89	lesson	2025-08-12 04:17:07.742	1
1010	19	lesson_complete	92	lesson	2025-08-12 04:17:12.801	1
1011	19	lesson_complete	93	lesson	2025-08-12 04:17:15.183	1
1012	19	lesson_complete	94	lesson	2025-08-12 04:17:21.009	1
1013	19	lesson_complete	95	lesson	2025-08-12 04:17:22.971	1
1014	19	lesson_complete	96	lesson	2025-08-12 04:17:27.599	1
1015	19	lesson_complete	97	lesson	2025-08-12 04:17:30.441	1
1016	27	dashboard_view	0	dashboard	2025-08-12 04:18:09.943	1
1017	22	dashboard_view	0	dashboard	2025-08-12 04:19:42.787	1
1018	20	dashboard_view	0	dashboard	2025-08-12 04:26:59.088	1
1019	9	dashboard_view	0	dashboard	2025-08-12 04:30:24.354	1
1020	21	dashboard_view	0	dashboard	2025-08-12 04:33:05.202	1
1021	23	dashboard_view	0	dashboard	2025-08-12 04:37:53.098	1
1022	23	dashboard_view	0	dashboard	2025-08-12 04:46:27.868	1
1023	24	dashboard_view	0	dashboard	2025-08-12 04:48:32.447	1
1024	24	dashboard_view	0	dashboard	2025-08-12 04:52:02.06	1
1025	1	dashboard_view	0	dashboard	2025-08-12 04:54:33.774	1
1026	21	dashboard_view	0	dashboard	2025-08-12 05:01:30.307	1
1027	27	dashboard_view	0	dashboard	2025-08-12 05:05:58.203	1
1028	27	dashboard_view	0	dashboard	2025-08-12 05:09:21.444	1
1029	21	lesson_complete	219	lesson	2025-08-12 05:29:46.159	1
1030	21	lesson_complete	220	lesson	2025-08-12 05:31:19.621	1
1031	21	lesson_complete	245	lesson	2025-08-12 05:33:16.812	1
1032	21	lesson_complete	398	lesson	2025-08-12 05:38:22.124	1
1033	23	lesson_complete	245	lesson	2025-08-12 05:45:39.307	1
1034	23	lesson_complete	219	lesson	2025-08-12 05:46:21.791	1
1035	23	lesson_complete	220	lesson	2025-08-12 05:46:25.156	1
1036	27	dashboard_view	0	dashboard	2025-08-12 05:47:56.373	1
1037	23	lesson_complete	398	lesson	2025-08-12 05:51:14.245	1
1038	23	lesson_complete	221	lesson	2025-08-12 05:53:12.126	1
1039	23	lesson_complete	246	lesson	2025-08-12 05:53:40.839	1
1040	21	lesson_complete	221	lesson	2025-08-12 05:59:07.529	1
1041	23	lesson_complete	222	lesson	2025-08-12 06:00:33.947	1
1042	23	lesson_complete	399	lesson	2025-08-12 06:00:37.254	1
1043	21	lesson_complete	222	lesson	2025-08-12 06:00:59.499	1
1044	21	lesson_complete	246	lesson	2025-08-12 06:03:48.946	1
1045	21	lesson_complete	399	lesson	2025-08-12 06:03:58.654	1
1046	23	lesson_complete	247	lesson	2025-08-12 06:05:35.623	1
1047	19	lesson_complete	223	lesson	2025-08-12 06:06:25.817	1
1048	19	lesson_complete	224	lesson	2025-08-12 06:06:29.956	1
1049	19	lesson_complete	247	lesson	2025-08-12 06:07:45.623	1
1050	23	lesson_complete	223	lesson	2025-08-12 06:16:13.93	1
1051	23	lesson_complete	224	lesson	2025-08-12 06:16:17.525	1
1052	23	lesson_complete	400	lesson	2025-08-12 06:16:20.593	1
1053	26	dashboard_view	0	dashboard	2025-08-12 06:19:32.317	1
1054	26	dashboard_view	0	dashboard	2025-08-12 06:20:00.49	1
1055	19	lesson_complete	400	lesson	2025-08-12 06:20:47.556	1
1056	26	lesson_complete	219	lesson	2025-08-12 06:26:14.686	1
1057	26	lesson_complete	220	lesson	2025-08-12 06:26:26.648	1
1058	26	lesson_complete	245	lesson	2025-08-12 06:30:13.347	1
1059	21	dashboard_view	0	dashboard	2025-08-12 06:51:05.583	1
1060	21	lesson_complete	223	lesson	2025-08-12 06:51:25.456	1
1061	21	lesson_complete	224	lesson	2025-08-12 06:51:35.904	1
1062	21	lesson_complete	247	lesson	2025-08-12 06:56:59.488	1
1063	21	lesson_complete	400	lesson	2025-08-12 06:57:08.026	1
1064	27	dashboard_view	0	dashboard	2025-08-12 06:58:07.747	1
1065	27	dashboard_view	0	dashboard	2025-08-12 06:58:52.438	1
1066	21	lesson_complete	225	lesson	2025-08-12 07:14:35.131	1
1067	21	lesson_complete	226	lesson	2025-08-12 07:15:08.962	1
1068	21	lesson_complete	248	lesson	2025-08-12 07:19:21.678	1
1069	21	lesson_complete	333	lesson	2025-08-12 07:19:31.305	1
1070	27	dashboard_view	0	dashboard	2025-08-12 07:38:41.846	1
1071	27	lesson_complete	219	lesson	2025-08-12 07:41:58.946	1
1072	20	dashboard_view	0	dashboard	2025-08-12 07:42:03.753	1
1073	27	lesson_complete	220	lesson	2025-08-12 07:42:57.538	1
1074	20	lesson_complete	219	lesson	2025-08-12 07:43:17.175	1
1075	20	lesson_complete	220	lesson	2025-08-12 07:43:22.107	1
1076	27	lesson_complete	398	lesson	2025-08-12 07:46:10.958	1
1077	20	lesson_complete	245	lesson	2025-08-12 07:46:38.594	1
1078	20	lesson_complete	398	lesson	2025-08-12 07:48:27.569	1
1079	20	lesson_complete	208	lesson	2025-08-12 07:48:32.786	1
1080	20	lesson_complete	397	lesson	2025-08-12 07:48:36.446	1
1081	20	lesson_complete	221	lesson	2025-08-12 07:48:45.557	1
1082	20	lesson_complete	222	lesson	2025-08-12 07:49:44.576	1
1083	27	lesson_complete	245	lesson	2025-08-12 07:50:01.909	1
1084	23	lesson_complete	248	lesson	2025-08-12 07:50:15.163	1
1085	20	lesson_complete	246	lesson	2025-08-12 07:50:48.688	1
1086	20	lesson_complete	399	lesson	2025-08-12 07:51:01.656	1
1087	20	lesson_complete	223	lesson	2025-08-12 07:51:11.319	1
1088	23	lesson_complete	225	lesson	2025-08-12 07:52:01.697	1
1089	23	lesson_complete	226	lesson	2025-08-12 07:52:04.335	1
1090	20	lesson_complete	224	lesson	2025-08-12 07:53:25.811	1
1091	27	lesson_complete	221	lesson	2025-08-12 07:55:51.806	1
1092	27	lesson_complete	222	lesson	2025-08-12 07:55:59.389	1
1093	20	lesson_complete	247	lesson	2025-08-12 07:56:39.422	1
1094	20	lesson_complete	400	lesson	2025-08-12 07:57:45.929	1
1095	19	lesson_complete	225	lesson	2025-08-12 08:01:01.888	1
1096	19	lesson_complete	226	lesson	2025-08-12 08:01:06.915	1
1097	19	lesson_complete	248	lesson	2025-08-12 08:02:52.982	1
1098	27	lesson_complete	399	lesson	2025-08-12 08:03:32.406	1
1100	19	lesson_complete	333	lesson	2025-08-12 08:22:06.904	1
1101	19	lesson_complete	333	lesson	2025-08-12 08:22:06.994	1
1102	19	lesson_complete	333	lesson	2025-08-12 08:22:06.995	1
1099	19	lesson_complete	333	lesson	2025-08-12 08:22:06.988	1
1103	19	lesson_complete	399	lesson	2025-08-12 08:23:26.614	1
1104	27	lesson_complete	246	lesson	2025-08-12 08:28:12.642	1
1105	27	lesson_complete	223	lesson	2025-08-12 08:32:50.554	1
1106	26	lesson_complete	221	lesson	2025-08-12 08:36:15.73	1
1107	26	lesson_complete	222	lesson	2025-08-12 08:36:22.198	1
1108	27	lesson_complete	224	lesson	2025-08-12 08:36:51.72	1
1109	26	lesson_complete	246	lesson	2025-08-12 08:43:33.891	1
1110	27	lesson_complete	400	lesson	2025-08-12 08:45:59.123	1
1111	27	lesson_complete	247	lesson	2025-08-12 08:47:28.156	1
1112	26	lesson_complete	399	lesson	2025-08-12 08:49:17.105	1
1113	27	dashboard_view	0	dashboard	2025-08-12 08:52:12.306	1
1114	27	lesson_complete	231	lesson	2025-08-12 08:53:18.835	1
1115	26	lesson_complete	223	lesson	2025-08-12 08:53:45.295	1
1116	27	lesson_complete	96	lesson	2025-08-12 08:54:14.556	1
1117	27	lesson_complete	97	lesson	2025-08-12 08:54:43.104	1
1118	27	lesson_complete	92	lesson	2025-08-12 08:55:08.112	1
1119	27	lesson_complete	93	lesson	2025-08-12 08:55:12.905	1
1120	27	dashboard_view	0	dashboard	2025-08-12 08:55:19.263	1
1121	26	lesson_complete	224	lesson	2025-08-12 08:57:28.996	1
1122	27	dashboard_view	0	dashboard	2025-08-12 08:57:50.342	1
1123	26	lesson_complete	247	lesson	2025-08-12 09:00:10.704	1
1124	26	lesson_complete	400	lesson	2025-08-12 09:01:17.632	1
1125	26	lesson_complete	208	lesson	2025-08-12 09:02:07.128	1
1126	26	lesson_complete	397	lesson	2025-08-12 09:03:12.207	1
1127	26	lesson_complete	398	lesson	2025-08-12 09:03:46.802	1
1128	26	lesson_complete	225	lesson	2025-08-12 09:06:05.678	1
1129	26	lesson_complete	226	lesson	2025-08-12 09:08:35.423	1
1130	26	lesson_complete	248	lesson	2025-08-12 09:12:17.31	1
1131	26	lesson_complete	333	lesson	2025-08-12 09:18:54.402	1
1132	23	lesson_complete	333	lesson	2025-08-12 09:23:21.027	1
1133	23	dashboard_view	0	dashboard	2025-08-12 09:43:02.039	1
1134	23	lesson_complete	249	lesson	2025-08-12 13:57:01.221	1
1135	23	lesson_complete	228	lesson	2025-08-12 13:57:56.505	1
1136	1	dashboard_view	0	dashboard	2025-08-12 14:48:26.213	1
1137	1	dashboard_view	0	dashboard	2025-08-12 14:48:55.273	1
1138	1	dashboard_view	0	dashboard	2025-08-12 14:49:20.232	1
1139	24	dashboard_view	0	dashboard	2025-08-12 16:17:44.412	1
1140	27	dashboard_view	0	dashboard	2025-08-12 16:23:28.672	1
1141	27	dashboard_view	0	dashboard	2025-08-12 17:35:56.103	1
1142	27	lesson_complete	227	lesson	2025-08-12 18:06:47.609	1
1143	19	dashboard_view	0	dashboard	2025-08-13 04:19:20.847	1
1144	21	dashboard_view	0	dashboard	2025-08-13 04:19:21.425	1
1145	24	dashboard_view	0	dashboard	2025-08-13 04:22:02.238	1
1146	27	dashboard_view	0	dashboard	2025-08-13 04:25:48.133	1
1147	20	dashboard_view	0	dashboard	2025-08-13 04:26:00.725	1
1148	22	dashboard_view	0	dashboard	2025-08-13 04:27:38.938	1
1149	22	lesson_complete	208	lesson	2025-08-13 04:27:56.086	1
1150	22	lesson_complete	397	lesson	2025-08-13 04:28:01.085	1
1151	22	lesson_complete	219	lesson	2025-08-13 04:28:12.597	1
1152	22	lesson_complete	220	lesson	2025-08-13 04:28:17.146	1
1153	22	lesson_complete	245	lesson	2025-08-13 04:30:51.884	1
1154	22	lesson_complete	221	lesson	2025-08-13 04:30:59.863	1
1155	22	lesson_complete	222	lesson	2025-08-13 04:31:05.275	1
1156	22	lesson_complete	246	lesson	2025-08-13 04:32:46.071	1
1157	22	lesson_complete	399	lesson	2025-08-13 04:32:51.078	1
1158	22	lesson_complete	223	lesson	2025-08-13 04:32:59.064	1
1159	22	lesson_complete	224	lesson	2025-08-13 04:33:03.476	1
1160	27	lesson_complete	225	lesson	2025-08-13 04:34:40.106	1
1161	22	lesson_complete	247	lesson	2025-08-13 04:35:10.898	1
1162	22	lesson_complete	400	lesson	2025-08-13 04:35:21.065	1
1163	22	lesson_complete	225	lesson	2025-08-13 04:35:34.83	1
1164	22	lesson_complete	226	lesson	2025-08-13 04:35:38.405	1
1165	24	lesson_complete	247	lesson	2025-08-13 04:35:44.11	1
1166	9	dashboard_view	0	dashboard	2025-08-13 04:38:52.195	1
1167	27	lesson_complete	333	lesson	2025-08-13 04:46:54.043	1
1168	27	lesson_complete	226	lesson	2025-08-13 04:47:00.876	1
1169	27	lesson_complete	248	lesson	2025-08-13 04:49:24.061	1
1170	26	dashboard_view	0	dashboard	2025-08-13 04:56:47.248	1
1171	21	dashboard_view	0	dashboard	2025-08-13 05:27:30.742	1
1172	27	dashboard_view	0	dashboard	2025-08-13 05:31:29.057	1
1173	27	dashboard_view	0	dashboard	2025-08-13 05:44:55.943	1
1174	20	dashboard_view	0	dashboard	2025-08-13 06:01:27.35	1
1175	24	lesson_complete	248	lesson	2025-08-13 06:09:00.172	1
1176	23	lesson_complete	227	lesson	2025-08-13 06:10:01.105	1
1177	27	dashboard_view	0	dashboard	2025-08-13 06:17:25.861	1
1178	20	dashboard_view	0	dashboard	2025-08-13 06:18:26.114	1
1179	23	lesson_complete	334	lesson	2025-08-13 06:22:44.759	1
1180	20	lesson_complete	225	lesson	2025-08-13 06:24:42.797	1
1181	20	lesson_complete	226	lesson	2025-08-13 06:24:49.116	1
1182	20	lesson_complete	248	lesson	2025-08-13 06:26:07.222	1
1183	20	lesson_complete	333	lesson	2025-08-13 06:26:54.99	1
1184	20	lesson_complete	227	lesson	2025-08-13 06:27:01.78	1
1185	20	lesson_complete	228	lesson	2025-08-13 06:27:05.862	1
1186	20	lesson_complete	249	lesson	2025-08-13 06:27:55.686	1
1187	20	lesson_complete	334	lesson	2025-08-13 06:28:01.568	1
1188	21	lesson_complete	227	lesson	2025-08-13 06:45:20.637	1
1189	21	lesson_complete	228	lesson	2025-08-13 06:45:26.92	1
1190	21	lesson_complete	249	lesson	2025-08-13 06:47:39.044	1
1191	27	dashboard_view	0	dashboard	2025-08-13 06:48:07.043	1
1192	21	lesson_complete	334	lesson	2025-08-13 06:48:23.704	1
1193	27	lesson_complete	334	lesson	2025-08-13 06:48:42.977	1
1194	27	lesson_complete	249	lesson	2025-08-13 06:49:52.988	1
1195	27	lesson_complete	228	lesson	2025-08-13 06:51:52.07	1
1196	27	dashboard_view	0	dashboard	2025-08-13 06:51:54.737	1
1197	27	dashboard_view	0	dashboard	2025-08-13 06:52:55.667	1
1198	27	dashboard_view	0	dashboard	2025-08-13 07:23:14.744	1
1199	19	lesson_complete	227	lesson	2025-08-13 07:32:07.25	1
1200	19	lesson_complete	228	lesson	2025-08-13 07:32:13.103	1
1201	19	lesson_complete	334	lesson	2025-08-13 07:32:35.914	1
1202	26	dashboard_view	0	dashboard	2025-08-13 07:50:31.285	1
1203	26	lesson_complete	227	lesson	2025-08-13 08:08:20.601	1
1204	19	lesson_complete	249	lesson	2025-08-13 08:16:08.847	1
1205	26	lesson_complete	249	lesson	2025-08-13 08:27:42.099	1
1206	26	lesson_complete	228	lesson	2025-08-13 08:47:00.494	1
1207	26	lesson_complete	334	lesson	2025-08-13 08:47:09.285	1
1208	27	dashboard_view	0	dashboard	2025-08-13 08:49:01.147	1
1209	27	dashboard_view	0	dashboard	2025-08-13 09:27:26.807	1
1210	27	dashboard_view	0	dashboard	2025-08-13 09:27:35.306	1
1211	19	dashboard_view	0	dashboard	2025-08-13 09:49:33.49	1
1212	24	dashboard_view	0	dashboard	2025-08-13 13:39:47.136	1
1213	24	lesson_complete	208	lesson	2025-08-13 13:44:15.527	1
1214	24	lesson_complete	397	lesson	2025-08-13 13:44:20.96	1
1215	24	lesson_complete	219	lesson	2025-08-13 13:44:31.349	1
1216	24	lesson_complete	220	lesson	2025-08-13 13:44:37.447	1
1217	24	lesson_complete	398	lesson	2025-08-13 13:44:46.697	1
1218	24	lesson_complete	221	lesson	2025-08-13 13:45:13.133	1
1219	24	lesson_complete	222	lesson	2025-08-13 13:45:16.785	1
1220	24	lesson_complete	399	lesson	2025-08-13 13:45:21.975	1
1221	24	lesson_complete	223	lesson	2025-08-13 13:45:37.734	1
1222	24	lesson_complete	224	lesson	2025-08-13 13:45:40.887	1
1223	24	lesson_complete	400	lesson	2025-08-13 13:45:47.354	1
1224	24	lesson_complete	225	lesson	2025-08-13 13:45:54.892	1
1225	24	lesson_complete	226	lesson	2025-08-13 13:45:58.045	1
1226	24	lesson_complete	333	lesson	2025-08-13 13:46:02.438	1
1227	24	lesson_complete	227	lesson	2025-08-13 13:46:20.696	1
1228	24	lesson_complete	228	lesson	2025-08-13 13:46:25.743	1
1229	24	lesson_complete	249	lesson	2025-08-13 13:48:33.751	1
1230	24	lesson_complete	334	lesson	2025-08-13 13:50:20.751	1
1231	19	dashboard_view	0	dashboard	2025-08-13 15:55:19.965	1
1232	19	dashboard_view	0	dashboard	2025-08-14 03:34:55.973	1
1233	24	dashboard_view	0	dashboard	2025-08-14 03:43:59.643	1
1234	27	dashboard_view	0	dashboard	2025-08-14 03:46:42.902	1
1235	24	dashboard_view	0	dashboard	2025-08-14 03:51:29.326	1
1236	20	dashboard_view	0	dashboard	2025-08-14 03:56:52.997	1
1237	21	dashboard_view	0	dashboard	2025-08-14 03:59:29.118	1
1238	21	dashboard_view	0	dashboard	2025-08-14 04:01:12.315	1
1239	27	dashboard_view	0	dashboard	2025-08-14 04:13:49.186	1
1240	27	dashboard_view	0	dashboard	2025-08-14 04:21:27.249	1
1241	21	lesson_complete	229	lesson	2025-08-14 04:27:10.081	1
1242	21	lesson_complete	230	lesson	2025-08-14 04:27:38.592	1
1243	20	dashboard_view	0	dashboard	2025-08-14 04:29:44.291	1
1244	21	lesson_complete	250	lesson	2025-08-14 04:29:45.184	1
1245	21	lesson_complete	335	lesson	2025-08-14 04:31:06.782	1
1246	24	dashboard_view	0	dashboard	2025-08-14 04:36:34.03	1
1247	26	dashboard_view	0	dashboard	2025-08-14 04:47:31.644	1
1248	23	dashboard_view	0	dashboard	2025-08-14 04:53:17.902	1
1249	23	lesson_complete	250	lesson	2025-08-14 04:55:25.198	1
1250	23	lesson_complete	230	lesson	2025-08-14 04:56:18.671	1
1251	23	lesson_complete	335	lesson	2025-08-14 04:56:22.195	1
1252	23	lesson_complete	229	lesson	2025-08-14 04:56:25.175	1
1253	24	lesson_complete	250	lesson	2025-08-14 05:39:41.151	1
1254	27	dashboard_view	0	dashboard	2025-08-14 05:43:32.67	1
1255	20	dashboard_view	0	dashboard	2025-08-14 08:07:11.54	1
1256	20	lesson_complete	229	lesson	2025-08-14 08:07:55.134	1
1257	20	lesson_complete	230	lesson	2025-08-14 08:07:58.07	1
1258	20	lesson_complete	250	lesson	2025-08-14 08:09:11.85	1
1259	20	lesson_complete	335	lesson	2025-08-14 08:09:55.742	1
1260	20	dashboard_view	0	dashboard	2025-08-14 09:51:13.632	1
1261	24	dashboard_view	0	dashboard	2025-08-15 12:52:42.143	1
1262	24	lesson_complete	229	lesson	2025-08-15 12:55:48.295	1
1263	24	lesson_complete	230	lesson	2025-08-15 12:55:53.349	1
1264	24	lesson_complete	335	lesson	2025-08-15 12:55:57.035	1
1265	24	lesson_complete	256	lesson	2025-08-15 12:59:51.842	1
1266	24	dashboard_view	0	dashboard	2025-08-15 13:04:05.89	1
1267	24	dashboard_view	0	dashboard	2025-08-15 13:04:28.125	1
1268	24	dashboard_view	0	dashboard	2025-08-15 13:20:46.833	1
1269	9	dashboard_view	0	dashboard	2025-08-16 05:32:58.003	1
1270	23	dashboard_view	0	dashboard	2025-08-16 06:07:19.404	1
1271	23	lesson_complete	256	lesson	2025-08-16 06:08:47.822	1
1272	23	lesson_complete	337	lesson	2025-08-16 06:09:37.328	1
1273	23	lesson_complete	254	lesson	2025-08-16 06:09:41.21	1
1274	23	lesson_complete	255	lesson	2025-08-16 06:09:44.551	1
1275	27	dashboard_view	0	dashboard	2025-08-17 07:46:06.217	1
1276	19	dashboard_view	0	dashboard	2025-08-17 11:04:10.009	1
1277	27	dashboard_view	0	dashboard	2025-08-17 11:23:04.079	1
1278	19	lesson_complete	229	lesson	2025-08-17 11:37:27.908	1
1279	19	lesson_complete	230	lesson	2025-08-17 11:37:32.695	1
1280	19	lesson_complete	250	lesson	2025-08-17 11:38:21.985	1
1281	19	lesson_complete	335	lesson	2025-08-17 11:38:54.728	1
1282	19	lesson_complete	254	lesson	2025-08-17 11:39:05.235	1
1283	19	lesson_complete	255	lesson	2025-08-17 11:39:08.779	1
1284	19	lesson_complete	256	lesson	2025-08-17 11:39:58.118	1
1285	19	lesson_complete	337	lesson	2025-08-17 11:40:11.881	1
1286	27	lesson_complete	253	lesson	2025-08-17 12:01:33.92	1
1287	27	lesson_complete	251	lesson	2025-08-17 12:01:41.577	1
1288	27	lesson_complete	252	lesson	2025-08-17 12:01:43.922	1
1289	24	dashboard_view	0	dashboard	2025-08-17 18:06:55.664	1
1290	24	lesson_complete	254	lesson	2025-08-17 18:07:28.542	1
1291	24	lesson_complete	255	lesson	2025-08-17 18:07:34.143	1
1292	24	lesson_complete	337	lesson	2025-08-17 18:08:37.733	1
1293	24	lesson_complete	262	lesson	2025-08-17 18:22:23.466	1
1294	19	dashboard_view	0	dashboard	2025-08-18 03:57:48.679	1
1295	20	dashboard_view	0	dashboard	2025-08-18 03:57:57.993	1
1296	19	dashboard_view	0	dashboard	2025-08-18 03:58:05.326	1
1297	21	dashboard_view	0	dashboard	2025-08-18 03:58:42.899	1
1298	23	dashboard_view	0	dashboard	2025-08-18 04:23:04.839	1
1299	21	lesson_complete	257	lesson	2025-08-18 04:26:49.529	1
1300	23	lesson_complete	253	lesson	2025-08-18 04:27:24.631	1
1301	9	dashboard_view	0	dashboard	2025-08-18 04:43:43.208	1
1302	21	lesson_complete	258	lesson	2025-08-18 04:59:22.918	1
1303	21	lesson_complete	258	lesson	2025-08-18 04:59:23.003	1
1304	21	lesson_complete	259	lesson	2025-08-18 05:01:24.394	1
1305	21	lesson_complete	338	lesson	2025-08-18 05:02:06.595	1
1306	27	dashboard_view	0	dashboard	2025-08-18 05:08:15.127	1
1307	27	dashboard_view	0	dashboard	2025-08-18 05:18:03.555	1
1308	23	dashboard_view	0	dashboard	2025-08-18 06:34:05.633	1
1309	27	dashboard_view	0	dashboard	2025-08-18 06:52:42.717	1
1310	27	dashboard_view	0	dashboard	2025-08-18 06:55:08.575	1
1311	27	dashboard_view	0	dashboard	2025-08-18 07:05:04.228	1
1312	27	dashboard_view	0	dashboard	2025-08-18 07:14:06.595	1
1313	27	dashboard_view	0	dashboard	2025-08-18 07:14:14.027	1
1314	27	lesson_complete	258	lesson	2025-08-18 07:38:26.325	1
1315	19	lesson_complete	257	lesson	2025-08-18 07:43:02.285	1
1316	19	lesson_complete	258	lesson	2025-08-18 07:43:06.239	1
1317	19	lesson_complete	259	lesson	2025-08-18 07:44:33.467	1
1318	19	lesson_complete	338	lesson	2025-08-18 07:45:16.281	1
1319	19	lesson_complete	260	lesson	2025-08-18 07:45:23.056	1
1320	19	lesson_complete	261	lesson	2025-08-18 07:45:27.316	1
1321	19	lesson_complete	262	lesson	2025-08-18 07:46:49.528	1
1322	19	lesson_complete	339	lesson	2025-08-18 07:49:41.874	1
1323	19	lesson_complete	251	lesson	2025-08-18 07:49:49.313	1
1324	19	lesson_complete	252	lesson	2025-08-18 07:49:53.002	1
1325	19	lesson_complete	253	lesson	2025-08-18 07:51:31.472	1
1326	19	lesson_complete	336	lesson	2025-08-18 07:51:35.373	1
1327	21	lesson_complete	260	lesson	2025-08-18 08:02:00.757	1
1328	21	lesson_complete	261	lesson	2025-08-18 08:02:03.831	1
1329	23	lesson_complete	259	lesson	2025-08-18 08:05:44.891	1
1330	23	lesson_complete	257	lesson	2025-08-18 08:06:02.676	1
1331	23	lesson_complete	258	lesson	2025-08-18 08:06:05.512	1
1332	21	lesson_complete	262	lesson	2025-08-18 08:08:07.614	1
1333	21	lesson_complete	339	lesson	2025-08-18 08:08:12.53	1
1334	21	lesson_complete	339	lesson	2025-08-18 08:08:12.531	1
1335	23	lesson_complete	338	lesson	2025-08-18 08:08:58.358	1
1336	23	lesson_complete	260	lesson	2025-08-18 08:35:12.477	1
1337	23	lesson_complete	261	lesson	2025-08-18 08:35:15.89	1
1338	23	lesson_complete	262	lesson	2025-08-18 08:36:01.186	1
1339	23	lesson_complete	339	lesson	2025-08-18 08:36:08.933	1
1340	20	dashboard_view	0	dashboard	2025-08-18 08:39:15.084	1
1341	20	lesson_complete	257	lesson	2025-08-18 08:40:02.527	1
1342	20	lesson_complete	258	lesson	2025-08-18 08:40:07.039	1
1343	20	lesson_complete	259	lesson	2025-08-18 08:41:02.978	1
1344	20	lesson_complete	338	lesson	2025-08-18 08:41:11.271	1
1345	27	dashboard_view	0	dashboard	2025-08-18 09:34:18.574	1
1346	21	dashboard_view	0	dashboard	2025-08-18 09:38:31.948	1
1347	27	lesson_complete	260	lesson	2025-08-18 10:00:07.006	1
1348	27	lesson_complete	257	lesson	2025-08-18 10:00:21.577	1
1349	27	lesson_complete	259	lesson	2025-08-18 10:00:57.664	1
1350	27	lesson_complete	261	lesson	2025-08-18 10:01:35.409	1
1351	21	dashboard_view	0	dashboard	2025-08-18 11:06:04.17	1
1352	27	dashboard_view	0	dashboard	2025-08-18 12:26:56.246	1
1353	27	lesson_complete	229	lesson	2025-08-18 12:27:24.411	1
1354	27	lesson_complete	230	lesson	2025-08-18 12:27:27.976	1
1355	27	lesson_complete	250	lesson	2025-08-18 12:28:25.19	1
1356	27	lesson_complete	335	lesson	2025-08-18 13:30:06.846	1
1357	27	dashboard_view	0	dashboard	2025-08-18 13:30:14.075	1
1358	27	dashboard_view	0	dashboard	2025-08-18 14:00:51.086	1
1359	27	lesson_complete	254	lesson	2025-08-18 14:06:04.073	1
1360	27	lesson_complete	255	lesson	2025-08-18 14:06:10.373	1
1361	27	lesson_complete	256	lesson	2025-08-18 14:07:02.089	1
1362	27	lesson_complete	337	lesson	2025-08-18 14:11:04.991	1
1363	27	lesson_complete	338	lesson	2025-08-18 14:13:30.021	1
1364	24	dashboard_view	0	dashboard	2025-08-18 14:15:07.576	1
1365	22	dashboard_view	0	dashboard	2025-08-18 14:23:27.676	1
1366	27	lesson_complete	339	lesson	2025-08-18 14:24:09.876	1
1367	27	lesson_complete	262	lesson	2025-08-18 14:25:43.087	1
1368	19	dashboard_view	0	dashboard	2025-08-19 03:52:47.406	1
1369	24	dashboard_view	0	dashboard	2025-08-19 03:54:19.014	1
1370	19	dashboard_view	0	dashboard	2025-08-19 05:39:51.581	1
1371	27	dashboard_view	0	dashboard	2025-08-19 05:54:41.035	1
1372	23	dashboard_view	0	dashboard	2025-08-19 06:01:12.61	1
1373	23	lesson_complete	252	lesson	2025-08-19 06:01:28.73	1
1374	23	lesson_complete	251	lesson	2025-08-19 06:01:31.63	1
1375	23	lesson_complete	336	lesson	2025-08-19 06:01:34.473	1
1376	23	lesson_complete	281	lesson	2025-08-19 06:05:17.394	1
1377	23	lesson_complete	264	lesson	2025-08-19 06:06:13.109	1
1378	23	lesson_complete	263	lesson	2025-08-19 06:06:17.379	1
1379	23	lesson_complete	340	lesson	2025-08-19 06:09:19.615	1
1380	23	lesson_complete	282	lesson	2025-08-19 06:11:33.737	1
1381	23	lesson_complete	267	lesson	2025-08-19 06:14:22.416	1
1382	23	lesson_complete	268	lesson	2025-08-19 06:14:25.755	1
1383	23	lesson_complete	342	lesson	2025-08-19 06:14:28.893	1
1384	27	lesson_complete	263	lesson	2025-08-19 06:21:10.726	1
1385	27	lesson_complete	264	lesson	2025-08-19 06:25:11.53	1
1386	27	lesson_complete	340	lesson	2025-08-19 06:55:32.638	1
1387	27	lesson_complete	281	lesson	2025-08-19 06:57:08.815	1
1388	19	dashboard_view	0	dashboard	2025-08-19 07:01:29.044	1
1389	19	lesson_complete	281	lesson	2025-08-19 07:02:47.944	1
1390	19	lesson_complete	263	lesson	2025-08-19 07:03:22.053	1
1391	19	lesson_complete	264	lesson	2025-08-19 07:03:31.426	1
1392	19	lesson_complete	340	lesson	2025-08-19 07:03:36.417	1
1393	19	lesson_complete	282	lesson	2025-08-19 07:07:45.219	1
1394	19	lesson_complete	267	lesson	2025-08-19 07:10:30.135	1
1395	19	lesson_complete	268	lesson	2025-08-19 07:10:34.712	1
1396	19	lesson_complete	342	lesson	2025-08-19 07:10:39.468	1
1397	9	dashboard_view	0	dashboard	2025-08-19 07:25:29.395	1
1398	1	dashboard_view	0	dashboard	2025-08-19 07:25:52.021	1
1399	9	course_assign	6	course	2025-08-19 07:26:12.857	1
1400	27	dashboard_view	0	dashboard	2025-08-19 07:49:32.993	1
1401	19	lesson_complete	283	lesson	2025-08-19 08:48:00.266	1
1402	19	lesson_complete	269	lesson	2025-08-19 08:48:08.45	1
1403	19	lesson_complete	270	lesson	2025-08-19 08:48:11.972	1
1404	19	lesson_complete	343	lesson	2025-08-19 08:48:14.925	1
1405	27	dashboard_view	0	dashboard	2025-08-19 09:14:20.232	1
1406	27	lesson_complete	267	lesson	2025-08-19 09:18:29.189	1
1407	27	dashboard_view	0	dashboard	2025-08-19 09:21:17.129	1
1408	23	dashboard_view	0	dashboard	2025-08-19 09:29:22.931	1
1409	19	dashboard_view	0	dashboard	2025-08-19 13:55:23.343	1
1410	23	dashboard_view	0	dashboard	2025-08-19 13:56:52.832	1
1411	22	lesson_complete	398	lesson	2025-08-19 13:57:05.076	1
1412	22	lesson_complete	248	lesson	2025-08-19 14:01:00.92	1
1413	22	lesson_complete	333	lesson	2025-08-19 14:01:07.185	1
1414	24	dashboard_view	0	dashboard	2025-08-20 03:51:08.93	1
1415	24	dashboard_view	0	dashboard	2025-08-20 03:54:43.979	1
1416	22	dashboard_view	0	dashboard	2025-08-20 03:55:01.027	1
1417	24	lesson_complete	253	lesson	2025-08-20 03:56:39.75	1
1418	24	lesson_complete	251	lesson	2025-08-20 03:57:08.059	1
1419	24	lesson_complete	252	lesson	2025-08-20 03:57:12.536	1
1420	24	lesson_complete	336	lesson	2025-08-20 03:57:20.726	1
1421	26	dashboard_view	0	dashboard	2025-08-20 03:57:21.924	1
1422	24	lesson_complete	259	lesson	2025-08-20 03:59:21.128	1
1423	24	lesson_complete	257	lesson	2025-08-20 03:59:36.548	1
1424	24	lesson_complete	258	lesson	2025-08-20 03:59:41.088	1
1425	24	lesson_complete	338	lesson	2025-08-20 03:59:47.64	1
1426	26	lesson_complete	229	lesson	2025-08-20 04:01:40.533	1
1427	26	lesson_complete	230	lesson	2025-08-20 04:01:48.362	1
1428	24	lesson_complete	260	lesson	2025-08-20 04:02:19.176	1
1429	24	lesson_complete	261	lesson	2025-08-20 04:02:24.638	1
1430	24	lesson_complete	339	lesson	2025-08-20 04:02:30.386	1
1431	26	lesson_complete	250	lesson	2025-08-20 04:05:37.383	1
1432	26	lesson_complete	335	lesson	2025-08-20 04:11:53.548	1
1433	24	lesson_complete	281	lesson	2025-08-20 04:13:00.724	1
1434	26	lesson_complete	254	lesson	2025-08-20 04:14:32.368	1
1435	26	lesson_complete	255	lesson	2025-08-20 04:14:41.084	1
1436	26	lesson_complete	256	lesson	2025-08-20 04:17:06.223	1
1437	24	lesson_complete	263	lesson	2025-08-20 04:18:18.891	1
1438	24	lesson_complete	264	lesson	2025-08-20 04:18:24.828	1
1439	24	lesson_complete	340	lesson	2025-08-20 04:18:29.47	1
1440	26	lesson_complete	337	lesson	2025-08-20 04:18:40.465	1
1441	27	dashboard_view	0	dashboard	2025-08-20 04:18:46.022	1
1442	26	lesson_complete	257	lesson	2025-08-20 04:21:22.463	1
1443	26	lesson_complete	258	lesson	2025-08-20 04:21:29.568	1
1444	26	lesson_complete	259	lesson	2025-08-20 04:24:51.501	1
1445	26	lesson_complete	338	lesson	2025-08-20 04:28:35.815	1
1446	26	lesson_complete	263	lesson	2025-08-20 04:30:30.914	1
1447	26	lesson_complete	264	lesson	2025-08-20 04:30:39.94	1
1448	26	lesson_complete	281	lesson	2025-08-20 04:35:06.386	1
1449	26	lesson_complete	340	lesson	2025-08-20 04:36:41.231	1
1450	26	lesson_complete	267	lesson	2025-08-20 04:37:10.624	1
1451	26	lesson_complete	268	lesson	2025-08-20 04:37:14.434	1
1452	23	dashboard_view	0	dashboard	2025-08-20 04:38:58.803	1
1453	26	lesson_complete	282	lesson	2025-08-20 04:41:54.814	1
1454	26	lesson_complete	342	lesson	2025-08-20 04:42:07.053	1
1455	21	dashboard_view	0	dashboard	2025-08-20 05:32:06.627	1
1456	21	lesson_complete	263	lesson	2025-08-20 05:32:26.169	1
1457	21	lesson_complete	264	lesson	2025-08-20 05:32:31.709	1
1458	27	dashboard_view	0	dashboard	2025-08-20 05:32:55.052	1
1459	21	lesson_complete	281	lesson	2025-08-20 05:36:04.624	1
1460	21	lesson_complete	340	lesson	2025-08-20 05:36:12.231	1
1461	21	lesson_complete	267	lesson	2025-08-20 05:36:20.311	1
1462	21	lesson_complete	268	lesson	2025-08-20 05:36:24.991	1
1463	21	lesson_complete	268	lesson	2025-08-20 05:36:25.116	1
1464	21	lesson_complete	282	lesson	2025-08-20 05:38:42.996	1
1465	21	lesson_complete	342	lesson	2025-08-20 05:38:57.391	1
1466	27	dashboard_view	0	dashboard	2025-08-20 05:39:56.599	1
1467	27	lesson_complete	268	lesson	2025-08-20 05:40:15.979	1
1468	23	dashboard_view	0	dashboard	2025-08-20 05:40:17.117	1
1469	27	dashboard_view	0	dashboard	2025-08-20 05:44:43.04	1
1470	27	lesson_complete	342	lesson	2025-08-20 05:53:38.012	1
1471	27	lesson_complete	282	lesson	2025-08-20 05:55:08.716	1
1472	27	lesson_complete	265	lesson	2025-08-20 06:02:12.967	1
1473	27	lesson_complete	266	lesson	2025-08-20 06:06:26.892	1
1474	27	lesson_complete	341	lesson	2025-08-20 06:22:33.742	1
1475	21	lesson_complete	401	lesson	2025-08-20 06:24:33.771	1
1476	21	lesson_complete	401	lesson	2025-08-20 06:24:34.016	1
1477	21	lesson_complete	402	lesson	2025-08-20 06:25:25.81	1
1478	21	lesson_complete	403	lesson	2025-08-20 06:28:48.987	1
1479	27	dashboard_view	0	dashboard	2025-08-20 06:28:51.349	1
1480	21	lesson_complete	404	lesson	2025-08-20 06:29:01.005	1
1481	27	lesson_complete	401	lesson	2025-08-20 07:24:00.768	1
1482	27	lesson_complete	401	lesson	2025-08-20 07:24:00.769	1
1483	23	dashboard_view	0	dashboard	2025-08-20 08:15:41.434	1
1484	23	lesson_complete	401	lesson	2025-08-20 08:15:53.179	1
1485	23	lesson_complete	402	lesson	2025-08-20 08:15:58.15	1
1486	23	lesson_complete	403	lesson	2025-08-20 08:16:01.084	1
1487	23	lesson_complete	404	lesson	2025-08-20 08:16:03.68	1
1488	24	dashboard_view	0	dashboard	2025-08-20 09:49:52.253	1
1489	27	dashboard_view	0	dashboard	2025-08-20 09:55:26.636	1
1490	22	dashboard_view	0	dashboard	2025-08-20 10:00:42.428	1
1491	27	dashboard_view	0	dashboard	2025-08-20 10:20:40.506	1
1492	24	dashboard_view	0	dashboard	2025-08-20 15:38:46.348	1
1493	24	dashboard_view	0	dashboard	2025-08-20 17:33:06.515	1
1494	20	dashboard_view	0	dashboard	2025-08-21 03:58:16.449	1
1495	24	dashboard_view	0	dashboard	2025-08-21 03:58:56.542	1
1496	19	dashboard_view	0	dashboard	2025-08-21 04:18:12.541	1
1497	19	lesson_complete	403	lesson	2025-08-21 04:19:32.965	1
1498	19	lesson_complete	401	lesson	2025-08-21 04:20:07.156	1
1499	19	lesson_complete	402	lesson	2025-08-21 04:20:12.416	1
1500	19	lesson_complete	404	lesson	2025-08-21 04:20:16.179	1
1501	27	dashboard_view	0	dashboard	2025-08-21 04:52:18.821	1
1502	27	lesson_complete	402	lesson	2025-08-21 04:53:07.427	1
1503	20	dashboard_view	0	dashboard	2025-08-21 05:57:39.555	1
1504	20	dashboard_view	0	dashboard	2025-08-22 03:59:07.723	1
1505	21	dashboard_view	0	dashboard	2025-08-22 03:59:51.357	1
1506	24	dashboard_view	0	dashboard	2025-08-22 04:14:08.725	1
1507	24	lesson_complete	403	lesson	2025-08-22 04:24:13.189	1
1508	24	lesson_complete	402	lesson	2025-08-22 04:26:14.445	1
1509	24	lesson_complete	401	lesson	2025-08-22 04:26:18.837	1
1510	24	lesson_complete	404	lesson	2025-08-22 04:26:24.906	1
1511	24	lesson_complete	282	lesson	2025-08-22 04:28:26.431	1
1512	24	lesson_complete	267	lesson	2025-08-22 04:30:07.752	1
1513	24	lesson_complete	268	lesson	2025-08-22 04:30:10.651	1
1514	24	lesson_complete	342	lesson	2025-08-22 04:30:15.349	1
1515	23	dashboard_view	0	dashboard	2025-08-22 04:36:13.751	1
1516	23	lesson_complete	265	lesson	2025-08-22 04:40:12.85	1
1517	26	dashboard_view	0	dashboard	2025-08-22 04:45:35.036	1
1518	26	lesson_complete	401	lesson	2025-08-22 04:46:22.988	1
1519	26	lesson_complete	402	lesson	2025-08-22 04:46:29.389	1
1520	26	lesson_complete	403	lesson	2025-08-22 04:49:33.331	1
1521	26	lesson_complete	404	lesson	2025-08-22 04:49:57.563	1
1522	20	dashboard_view	0	dashboard	2025-08-22 05:03:53.705	1
1523	20	dashboard_view	0	dashboard	2025-08-22 05:03:54.814	1
1524	9	dashboard_view	0	dashboard	2025-08-22 05:15:50.345	1
1525	19	dashboard_view	0	dashboard	2025-08-22 05:16:34.497	1
1526	21	dashboard_view	0	dashboard	2025-08-22 06:06:59.222	1
1527	19	dashboard_view	0	dashboard	2025-08-22 06:07:00.104	1
1528	22	dashboard_view	0	dashboard	2025-08-22 06:07:04.688	1
1529	27	dashboard_view	0	dashboard	2025-08-22 06:07:10.119	1
1530	21	lesson_complete	285	lesson	2025-08-22 06:07:27.529	1
1531	9	dashboard_view	0	dashboard	2025-08-22 06:07:53.486	1
1532	22	lesson_complete	285	lesson	2025-08-22 06:11:14.836	1
1533	27	dashboard_view	0	dashboard	2025-08-22 06:15:11.449	1
1534	20	dashboard_view	0	dashboard	2025-08-22 06:41:21.403	1
1535	21	lesson_complete	286	lesson	2025-08-22 06:52:02.22	1
1536	21	lesson_complete	286	lesson	2025-08-22 06:52:02.308	1
1537	21	lesson_complete	286	lesson	2025-08-22 06:52:02.319	1
1538	21	lesson_complete	286	lesson	2025-08-22 06:52:02.318	1
1539	21	lesson_complete	286	lesson	2025-08-22 06:52:02.323	1
1540	21	lesson_complete	286	lesson	2025-08-22 06:52:02.412	1
1541	21	lesson_complete	286	lesson	2025-08-22 06:52:02.418	1
1542	21	lesson_complete	286	lesson	2025-08-22 06:52:02.421	1
1543	21	lesson_complete	286	lesson	2025-08-22 06:52:02.423	1
1544	21	dashboard_view	0	dashboard	2025-08-22 06:52:03.763	1
1545	21	lesson_complete	295	lesson	2025-08-22 06:54:40.491	1
1546	21	lesson_complete	344	lesson	2025-08-22 06:54:57.857	1
1547	21	lesson_complete	265	lesson	2025-08-22 06:55:06.08	1
1548	27	dashboard_view	0	dashboard	2025-08-22 07:05:24.011	1
1549	27	dashboard_view	0	dashboard	2025-08-22 07:05:33.534	1
1550	23	lesson_complete	266	lesson	2025-08-22 07:21:18.15	1
1551	23	lesson_complete	341	lesson	2025-08-22 07:21:32.713	1
1552	23	lesson_complete	294	lesson	2025-08-22 07:24:30.607	1
1553	26	lesson_complete	285	lesson	2025-08-22 07:25:35.159	1
1554	23	lesson_complete	285	lesson	2025-08-22 07:27:44.074	1
1555	23	dashboard_view	0	dashboard	2025-08-22 09:27:44.266	1
1556	26	dashboard_view	0	dashboard	2025-08-22 09:54:08.321	1
1557	26	lesson_complete	286	lesson	2025-08-22 09:54:42.465	1
1558	21	dashboard_view	0	dashboard	2025-08-22 09:54:52.091	1
1559	26	lesson_complete	295	lesson	2025-08-22 09:56:44.374	1
1560	26	lesson_complete	344	lesson	2025-08-22 09:56:55.687	1
1561	26	lesson_complete	265	lesson	2025-08-22 09:57:39.306	1
1562	26	lesson_complete	266	lesson	2025-08-22 09:57:45.9	1
1563	26	lesson_complete	294	lesson	2025-08-22 10:00:28.773	1
1564	26	lesson_complete	341	lesson	2025-08-22 10:00:41.958	1
1565	27	dashboard_view	0	dashboard	2025-08-22 10:04:06.379	1
1566	15	dashboard_view	0	dashboard	2025-08-23 04:22:50.53	1
1567	24	dashboard_view	0	dashboard	2025-08-23 10:33:41.31	1
1568	15	dashboard_view	0	dashboard	2025-08-23 12:34:01.929	1
\.


--
-- Data for Name: batch_enrollments; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.batch_enrollments (id, batch_id, user_id, enrolled_at, enrolled_by, status) FROM stdin;
1	1	2	2025-05-12 11:24:22.485627	1	active
2	1	3	2025-05-12 11:24:22.485627	1	active
3	2	4	2025-05-12 11:26:03.568386	1	active
5	3	6	2025-05-21 06:18:01.65899	1	active
8	3	4	2025-06-02 07:33:08.658856	1	active
9	1	4	2025-06-13 10:25:18.905018	1	active
\.


--
-- Data for Name: batches; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.batches (id, name, batch_code, course_id, trainer_id, start_date, batch_time, tenant_id, created_by, created_at, description, max_students, is_active) FROM stdin;
1	1stMarchBatch-1	MarBatch1	1	1	2025-05-12	09:00 AM	1	1	2025-05-12 11:24:11.418048		\N	t
2	TestBatch-2	TestBatch2	1	1	2025-05-12	09:00 AM	1	1	2025-05-12 11:25:52.903279		\N	t
3	21May2025TestingBatch2	21MayTestingBatch2	2	1	2025-05-21	09:30 AM	1	1	2025-05-21 05:04:03.905147		\N	t
\.


--
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.courses (id, title, description, category, difficulty, duration, module_count, lesson_count, thumbnail, instructor_id, is_enrollment_required, tenant_id, created_by) FROM stdin;
1	React Js Full Course	This beginner-friendly course introduces you to React, one of the most powerful and widely used JavaScript libraries for building modern, fast, interactive user interfaces. Whether youΓÇÖre new to web development or transitioning from HTML/CSS and vanilla JavaScript, this course will guide you step-by-step through the fundamentals of React and its real-world applications.	Computer Science	Intermediate	4	15	74	\N	1	t	1	1
2	The Agile Methodology	This Agile Methodology course is designed for beginners, freshers, and aspiring professionals who want to build a strong foundation in modern software development practices. Whether you're from a technical or non-technical background, this course will help you understand, implement, and manage Agile principles and frameworks in real-world projects.\n\nYou'll explore the core values, principles, and practices of Agile, dive deep into popular Agile frameworks like Scrum, Kanban, Lean, and SAFe, and learn how Agile transforms project management, team collaboration, customer satisfaction, and product delivery.\n\nThe course is beginner-friendly, gradually progressing into advanced Agile concepts with a strong focus on practical application, project scenarios, tools, case studies, and certification guidance.\n\nΓ£à Key Highlights:\n -No prior experience needed ΓÇô perfect for freshers\n\n -Step-by-step breakdown of Agile fundamentals and frameworks\n\n -Real-world project examples and simulations\n\n -Interactive quizzes, assignments, and role-based learning\n\n -AI-generated content for enhanced learning\n\nBonus: Agile interview prep and certification tips\n\n	Computer Science	Beginner	2	15	36	\N	1	t	1	1
3	Manual Testing Full Course	This Manual Testing course is specially designed for beginners and freshers who are aspiring to start their career in software testing. The course covers everything from the fundamentals of software testing to advanced manual testing concepts, ensuring a strong foundation and practical understanding of the QA process.\n\nYou will learn the core principles of testing, the types and levels of testing, how to write effective test cases, execute them, and report bugs. The course also introduces you to real-world testing techniques, industry-standard processes, and best practices followed by QA professionals.\n\nWhether you are a student, a job-seeker, or someone switching to a career in IT, this course will equip you with the knowledge and confidence to start working as a Manual Test Engineer in any organization.	Computer Science	Intermediate	8	14	41	\N	1	t	1	1
4	MySQL Full Course (Basic to Advance)	This MySQL Full Course is a complete, beginner-friendly guide to learning MySQL ΓÇô the most popular open-source relational database management system (RDBMS). The course is specially designed for freshers and absolute beginners who want to master the skills required to manage, manipulate, and analyze data using SQL in real-world applications.\n\nStarting from the very basics of database concepts, this course gradually progresses to intermediate and advanced MySQL features. It combines theory with hands-on practice, helping learners gain a strong command over writing efficient queries, working with relational data, creating and managing databases, and understanding advanced SQL features like joins, subqueries, views, indexing, stored procedures, and more.\n\nBy the end of the course, learners will be able to design, manage, and query databases effectively, making them job-ready for roles like Database Developer, SQL Analyst, Backend Developer, or QA Test Engineer.	Computer Science	Intermediate	2	20	77	\N	1	t	1	1
6	.NET MVC API Course	This .NET MVC API Full Course is an industry-relevant, beginner-friendly training program tailored for freshers and beginners who want to build a strong foundation in web development using MicrosoftΓÇÖs .NET Framework. The course covers everything from the basics of ASP.NET MVC to advanced Web API development, following real-world practices used in software companies.\n\nLearners will explore the architecture of MVC (Model-View-Controller), understand how to create dynamic web applications, work with Entity Framework, and build scalable RESTful APIs. With a focus on hands-on coding, practical projects, and interview preparation, this course is ideal for anyone aiming to become a .NET Full Stack Developer or Backend API Developer.\nKey Highlights:\nStructured for absolute beginnersΓÇöno prior backend knowledge needed\n\nComplete coverage of ASP.NET MVC and Web API\n\nReal-time projects, practical examples, and interview questions\n\nIncludes database integration with Entity Framework\n\nFocus on API development, authentication, and deployment	Computer Science	Intermediate	3	7	18	\N	1	t	1	1
7	AI Automation Masterclass 	Course Overview:\nThe AI Automation Masterclass is a hands-on, beginner-friendly course designed to teach freshers, students, and professionals how to harness the power of AI and automation tools to streamline tasks, build intelligent workflows, and create powerful AI-driven applications without writing complex code.\n\nCovering everything from prompt engineering to building Custom GPTs, automating workflows using Make.com, deploying AI Assistants, and integrating Relevance AI for data analysis and vector search, this course bridges the gap between theory and real-world implementation.\n\nWhether you want to automate personal tasks, optimize business operations, or build AI-powered products, this course is your all-in-one guide to becoming AI Automation ready.\n\nKey Highlights:\nPerfect for beginners and non-coders\n\nCovers tools like ChatGPT, Make.com, Relevance AI, and more\n\nHands-on projects and real-world automation examples\n\nBuild your own AI assistant and custom GPT bots\n\nLearn to integrate AI into business processes, customer service, and workflows.	Computer Science	Intermediate	5	4	18	\N	1	t	1	1
\.


--
-- Data for Name: enrollments; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.enrollments (id, user_id, course_id, enrolled_at, completed_at, progress) FROM stdin;
44	26	2	2025-08-04 05:44:57.27	\N	75
10	6	3	2025-06-03 04:28:20.832	\N	98
46	27	2	2025-08-06 04:17:32.898	2025-08-12 08:55:12.903	100
16	9	2	2025-06-18 04:05:48.629	\N	9
17	10	2	2025-06-26 06:07:31.744	\N	3
18	9	4	2025-06-30 11:53:12.727	\N	0
2	3	1	2025-05-07 09:44:34.453	2025-05-08 05:36:54.633	100
45	26	4	2025-08-04 05:45:07.49	\N	70
19	10	4	2025-06-30 12:20:08.036	\N	6
20	5	7	2025-07-02 10:59:04.931	\N	0
21	12	7	2025-07-02 13:05:35.378	\N	0
23	13	7	2025-07-07 13:12:54.252	\N	0
24	14	7	2025-07-07 13:25:31.759	\N	0
25	15	7	2025-07-07 13:40:50.503	\N	7
26	16	7	2025-07-08 11:00:21.018	\N	0
1	2	1	2025-05-07 09:22:00.844	\N	65
27	5	6	2025-07-10 10:41:00.23	\N	0
22	10	7	2025-07-07 12:58:29.044	\N	7
28	18	7	2025-07-12 10:12:48.064	\N	0
3	4	1	2025-05-12 11:48:36.664	\N	20
4	5	2	2025-05-20 07:54:51.449	\N	0
6	4	2	2025-05-21 07:04:20.777	\N	0
29	2	7	2025-07-19 11:50:29.83	\N	0
7	7	2	2025-05-29 04:44:55.971	\N	9
43	25	4	2025-08-04 05:44:49.127	\N	0
8	4	2	2025-06-02 07:33:08.666	\N	0
9	4	3	2025-06-02 11:46:04.9	\N	0
49	9	6	2025-08-19 07:26:12.849	\N	0
48	15	4	2025-08-09 04:23:57.966	\N	0
32	23	2	2025-08-04 05:28:54.889	2025-08-11 14:18:52.698	100
30	24	2	2025-08-04 05:28:22.895	2025-08-11 16:32:22.656	100
5	6	2	2025-05-21 05:05:55.398	\N	106
35	22	2	2025-08-04 05:30:19.791	\N	69
39	19	4	2025-08-04 05:31:16.327	\N	79
47	27	4	2025-08-06 04:17:42.106	\N	71
40	20	2	2025-08-04 05:32:52.571	2025-08-11 04:01:52.033	100
12	5	3	2025-06-07 05:36:48.775	\N	0
38	19	2	2025-08-04 05:31:07.608	2025-08-12 04:17:30.431	100
41	20	4	2025-08-04 05:32:59.249	\N	39
31	24	4	2025-08-04 05:28:45.946	\N	70
42	25	2	2025-08-04 05:44:41.655	\N	8
11	5	1	2025-06-03 11:44:23.566	\N	10
13	7	3	2025-06-13 10:24:18.474	\N	0
14	4	1	2025-06-13 10:25:18.917	\N	0
15	8	1	2025-06-13 10:34:25.65	\N	5
34	22	4	2025-08-04 05:29:58.475	\N	25
36	21	2	2025-08-04 05:30:30.961	\N	69
37	21	4	2025-08-04 05:30:39.323	\N	77
33	23	4	2025-08-04 05:29:03.743	\N	77
\.


--
-- Data for Name: exam_attempts; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.exam_attempts (id, user_id, exam_id, started_at, completed_at, answers, feedback, reviewed_at) FROM stdin;
1	7	1	2025-05-29 04:49:02.368	2025-05-29 04:53:40.72	{"5": "hgfcfsjdcg fvcvbnbtyshjxnzdgshxb", "6": "azxcvfgqwertyutgvfcvb", "7": "https://lms-trial-xchw.onrender.com/student/upcoming-exams", "8": "write the appropriate Answers for the following question, also attach the attachment if required"}	\N	\N
2	7	1	2025-05-29 04:53:37.637	2025-05-29 04:54:42.114	{"13": "write the appropriate Answers for the following question, also attach the attachment if required", "14": "write the appropriate Answers for the following question, also attach the attachment if required", "15": "write the appropriate Answers for the following question, also attach the attachment if required", "16": "write the appropriate Answers for the following question, also attach the attachment if required"}	need to improve your performance	2025-05-29 04:58:01.053
3	7	1	2025-05-29 13:48:21.745	2025-05-29 13:49:39.692	{"13": "", "14": "", "15": "", "16": ""}	\N	\N
4	6	2	2025-05-31 05:11:16.95	2025-05-31 07:42:25.927	{"34": "Agile is best methodology to allows adding new features incrementally. ", "35": "SDLC term refer to repeating the same process to refine a product", "36": "Product Owner gathers the requirements from customer", "37": "", "38": "Agile Methodology in More in use reasons -\\n1. Agile Methodology is easy to make quickly changes.\\n2. It simple to follow and easy to understand making customer happy.\\n3. It give more focuse on cutomers satisfaction \\n4. Using Aile Methodology customer sees his progress early. ", "39": "Advantages:- \\n1. Easy to make changes on customer requirements\\n2. It Focus on customers value.\\n3. Enhace to team morale and motivate.\\n4. It delivery high quality software products.\\n\\nDisadvantages:-\\n1. Lack of predictability\\n2. Dependency of customer availability- Agile highly depends on ongoing cutomers and stakeholders feedback and participation. Customer who are unavailable or who don't know enoght about the domain can impede development and show it down. \\n3. Dependency of Team Dynamics - Also Agile highly depends on ongoing team members or team members work. They required highly knowedgable and self-managing team members", "40": "In Agile Methodology totally 4 core values are present; \\n1.  Individuals & Interactions over process & tools-  The success of team is determined by the ability to communicate effectively and efficiently. Other thongs such as the tools and the process used are of less importance. \\n2. Working software over Comprehensive documentation- Agile prioritize delivering functional s/w to the customer over extensive documentation. While documnetation is importanat, it should be focused on providing values to the customer and not overly complex or detailed.\\n3. Customer collaboration over Contract Negotiation\\n4. Responding to chnage over following", "41": "Agile have 12 principles", "42": "Principles in Agile Methodology; \\n1. Customer Satisfaction : Prioritize delivering value to the customer through early and continuous delivery. Like regulary show customer a working product, even if it is not fully finished, so they can provide feedback\\n\\n2. Welcoming Change : Welcome change is requirements even late in development\\n\\n3. Frequently Delivery : Delivery working s/w frequently, from a couple of weeks to couple of months, with a preference for shorter timeframes.\\n\\n4. Work togethar : Business people and developers must work together daily throughout the project\\n\\n5. Motivated team : Build projects around motivated individuals. Give them the environment and support they need, And trust them to get the job done.\\n\\n6. face-to-Face Communnication : The most efficient and effective method of conveying information to and within a development team is face-to-face conversation", "43": "-SDLC is stands for \\"Software Development Life Cycle\\".\\n- It is structured process that software teams use to develop applications in high-quality and cost-effective way.\\n- SDLC used in software companies to build high-quality, well tested & maintainable software applications.\\n- The goal of SDLC is to minimize project risks and ensure that the software meets customers expectations throghtout its l lifecycle.\\n- SDLC consists of precise plan that describe how to develop, maintain, replace and enhace specific software.\\n- It is very important because it provides a structured, systematic approach to s/w development, leading higher quality, more efficient and cost-effective projects.", "44": "SDLC performed in 7 phases;\\n1. Requirement gathering and Analysis - It is first phase in SDLC, which all the neccessary information is collected from the customer to develop the software as per there expectation. Tha main aim of this phase is to collect details of each requirement of the customer so that the developers will clearly understand what they are developing and how to fulfill the customer's requiremnts. \\n\\n2. Planning - After gathering requiremnets it come near Plannng for how estimate plan, deside cost and resourses. It defines the scope and identify risks.\\n\\n3. Design - It is the 3rd phase in SDLC, which architects start working on logical designig of the software\\n\\n4.  Development - When designing of the s/w is completed, then a group of developers starts coding of the design using a programming language. The interface of the s/w and all its internal working according to design phase is implemented in coding phase. It is the longest phase in SDLC model.\\n\\n5. Testing - The s/w development work is completed then it is sent to the tester. The testing team starts testing the functionality of the entire system. In this phase, the s/w is checked for bugs or errors, whenever bug is found then the s/w is resent to the coders to fix the bug and then overall s/w is re-tested. This is done to verify that the entire aplication works according to the customer requirement.\\n\\n6. Deployment - After overall testing of the s/w and after checking that is bug free, then the s/w is launched and available for the users to use it.\\n\\n7.  Maintenace & Support - Maintenance is neccessary to elimate errors in the system dusring its working life and to tune the s/w. The bug fixing, upgrade and enhancement of the s/w is looked over by the maintanance team.    ", "45": "-User Story is short and simple description of a features or functionality, written from the end users perspectives.\\n- It helps the team understand what the user wants, why they want it. \\n- User story is nothing but a simple description of your users requiremnts.", "46": "format of writing user story:-\\n\\nAs a [User],\\nI want to [Perform an action],\\nSo that [Goal or benefit].", "47": "1) Testcases - \\nTest case is a set of conditions or variables used to determine whether a s/w application or one of its feature is working correctly. It provides a structured way to test fuctionalities and validations that the system behaves correctly for a specific input or action.\\n2) Essential/Need in our Project - \\n- To verify and validate that s/w functions as intended.\\n- To indentify defects or bugs in the s/w\\n- To ensure the s/w meets its requiremnts and specifications\\n- To improve s/w quality by maintaining consistent testing.\\n     ", "48": "", "49": "User Story:- Forgot Password Feild\\nTitle -  RITeSchool-On Login Page, Forgot Password Feild\\nPre-requisite - 1) Teacher should be present for login\\n                        2) Teacher Should have its own username. \\nDescription - As a Teacher, I want to own password for login on Pawar Public School for take detailed information, so that I observe or store all information related to PP school.\\nDetails - 1. Header\\n              2. Lable - Username, Mobile No, Date of Birth, Notes\\n              3. Icon - Calender\\n              4. Textbox\\n              5. Button- Submit, Close\\n              6. Hyperlink - Change Mobile Number  \\nAcceptance Criteria- 1. Display and clickable \\"Forgot Password\\" hyperlink on Login Page.\\n     2. After click on hyperlink display page for reset password\\n     3. Display header \\"Please enter below information to receive the login details.\\" upper middle of the page.\\n     4.  Lable -  Lable is used for match the attribute. lables are used here:-\\n         a) Username, Mobile No., Date of Birth :  It shows to user what type of information is to be filled on next textbox. \\n         b) Notes : Provide requiremntes to follow for users.\\n    5. TextBox - It allows users to enter text-based information, such as names, email addresses, search queries, or comments. Here textboxes used for; \\n              TextBox 1 - User Name - It allows to user enter his username\\n              TextBox 2 - Mobile No.- It allows to user enter his Mobile No. \\n         Textbox 1 and 2 is optional for each other.\\n              TextBox 3 - Date of Birth - It allows to user enter his Date of Birth\\nAction Result - \\n      1) Icon - Calender - It allows to user select his birth date from this calender\\n      2) Button - 2.1) Submit - After clicking on submit button the success alert message should be displayed \\"Password Reset Successfully\\" and Throught test messgae with new password on mobile no.\\n              When fulfilled details are invalid then error message should be displayed \\" Provided details are not valid.\\"\\n                       2.2) Close - User Should want to close forgot page window then click on \\"Close\\" button\\n     3) Hyperlink - Change Mobile No. - User should have to change his last saved mobile no. then use this hyperlink   \\n     4) Password is reset successfully then should want to open login page once again.", "50": ""}	Question 2 is wrong\nQuestion 13 is wrong\nquestion 4 and 15 not answered\nRemaining performance is Good.	2025-05-31 09:51:46.876
5	6	2	2025-05-31 11:54:33.442	2025-05-31 11:54:48.713	{"34": "", "35": "", "36": "", "37": "", "38": "", "39": "", "40": "", "41": "", "42": "", "43": "", "44": "", "45": "", "46": "", "47": "", "48": "", "49": "", "50": ""}	\N	\N
6	4	2	2025-06-02 07:51:54.53	\N	\N	\N	\N
7	6	3	2025-06-07 05:38:02.559	2025-06-07 07:30:27.234	{"71": "- Scrum is a management framework that teams use to self-organize tasks and work towards a common goal. It is a framework within which people can address complex adaptive problems while the productivity and creativity of delivering products are at the highest possible value.\\n- Scrum framework is one of the best and popular Agile project management methodology. \\n- Scrum Framework used in various types of companies like marketing, banking, pharmasitical, sells, etc.\\n- Scrum is light weight, iterative, and increamental framework. \\n- Scrum breaks down the development phases into stages or cycles called \\"Sprints\\"", "72": "In Scrum Framework Team 3 main roles are worked;\\n1. Product Owner - They act as the voice of the customer. They are responsible for creating and managing the product backlog, ensuring it reflects the customer's needs and business value. They decide the priority of tasks and accept or reject work result.\\n2. Scrum Master - Scrum Master is a several leader and coach who ensures that the scrum team follows scrum theory, practices and rules. They are not a project manager or boss-they are a facilitator, protector and enabler.\\n3. Developers & Quality Assurance - Developers write the code, And QA tester ensure the product functions as intended. Together they bring the product  to life.", "73": "Scrum defines main three artifacts that provides \\"Transparency of key information\\" so everyone involved understands what's being worked on, what's done , and what's next?  \\n1. Product Backlog - It is an ordered list of everythig that might be needed in the product like, features, enhancements, And bug fixes. It is the single source of work for the scrum team. Product backlog is created and maintained by the product owner. In which backlog refinement i.e. Groming perform his ongoing effort like;\\n- Break down large product backlog items into smaller ones.\\n- Add details, estimates, and acceptance criteria.\\n2. Sprint Backlog- A subset of a product backlog is selected for a particular sprint. Sprint Planning and owned by the development team. It also delivers the increment and achieve the sprint goal. Sprint backlog are created during sprint planning. They owned and maintained by the developers. It living document, and update daily.\\n3. Burn down Chart- It shows the amount of work remaining versus time. It \\"Burns down\\" to zero, ideally by the end of the sprint or project.", "74": "In Scrume Framework, Scrum Ceremonies are \\"Structured meetings. It designed to facilitates communication, collaboration, and decision making among team members\\".\\n Scrum Ceremonies are break down into main 5 ceremonies; \\n1. Sprint Planning - \\nIn which , decide what will be delivered and how the work will be done. In which also Product owner, Scrum master and , developers are participates.\\n2. Daily Scrum - \\n Daily scrums are quick meetings held each day at the same time for members of the product development team working on a particular sprint. The team collectively reviews the progress made toward achieving the Sprint Goal. Daily Scrum time meetings are maximize held 15-20min per day.\\n3. Sprint Review - \\nSprint review held at the end of the sprint to review completed work. In which team shows updated work to the Stakeholders and take feedback on it from stakeholders.\\n4. Sprint Retrospective - \\nThis is an Internal team meeting. It is a review conducted after a sprint that plays a key role in the Agile methodology. A sprint retrospective aims to determine what went well and where you had problems and identify areas where you can improve. Regular reviews are an essential part of team collaboration", "75": "Software Testing(ST) - \\nST is the process of checking whether a software application does what it's supposed  to do-kind of like a bouncer checking ID's at a club. It helps detect bugs, verify functionality, and ensure that everything works smothly & securely. It's a key phase of the SDLC, responsible for maintainig quality. \\n\\nWhy is it important - \\n1. Bug Detection Early : Teasting in early development helps catch issues before they grow into big problems. \\n2. Ensuring Software Quality : The primary goal of software testing is to ensure software quality by identifying and resolving defects early in the development process. This involes quality likes; Correctness, Reliability, Performance, Usability, Security.\\n3. Verify Business Requirements : Testing confirms that the app meets businees goals. It avoids situations like building a social media app that forgets the \\"Social\\" part\\n4. Validating the whole System : The parts might work great separately, but the entire system must also function well as a whole. \\n5. Reducing Risks - Testing minimizes potential disasters like app crashesh, security breaches,or negative user reviews.", "76": "he main objectives of software testing are to ensure the software is free from defects, meets user requirements, and is of high quality before release. This involves identifying bugs, verifying functionality, and validating requirements. Ultimately, software testing aims to deliver a reliable, secure, and user-friendly software product. \\n1. Bug Detection Early : Teasting in early development helps catch issues before they grow into big problems. \\n2. Ensuring Software Quality : The primary goal of software testing is to ensure software quality by identifying and resolving defects early in the development process. This involes quality likes; Correctness, Reliability, Performance, Usability, Security.\\n3. Verify Business Requirements : Testing confirms that the app meets businees goals. It avoids situations like building a social media app that forgets the \\"Social\\" part\\n4. Validating the whole System : The parts might work great separately, but the entire system must also function well as a whole. \\n5. Reducing Risks - Testing minimizes potential disasters like app crashesh, security breaches,or negative user reviews.\\n6. Improving User Satisfaction : A well tested app leads to fewer, bugs, happier user, & better ratings. Nobady enjoys crashing apps.", "77": "\\"Black Box Testing\\"\\t\\n1) Black Box Testing is a way of software testing in which the internal structure or the program or the code is hidden and nothing is known about it. \\n2) Black box testing is mainly focused on testing the functionality of the software, ensuring that it meets the requirements and specifications.\\n3) Black box testing uses methods like equivalence partitioning, boundary value analysis, and error guessing to create test cases.\\n4) Black box testing does not require any knowledge of the internal workings of the software, and can be performed by testers who are not familiar with programming languages.\\n5) Black box testing is generally used for testing the software at the functional level.\\n\\n\\"White Box Testing\\"\\n1) White Box Testing is a way of testing the software in which the tester has knowledge about the internal structure or the code or the program of the software.\\n2) White box testing is mainly focused on ensuring that the internal code of the software is correct and efficient\\n3) White box testing uses methods like control flow testing, data flow testing and statement coverage testing.\\n4) White box testing requires knowledge of programming languages, software architecture and design patterns.\\n5) White box testing is used for testing the software at the unit level, integration level and system level.", "78": "Functional Testing - \\n Functional testing is a type of software testing in which the system is tested against the functional requirements and specifications. It ensures that the requirements or specifications are properly satisfied by the application. This type of testing is particularly concerned with the reset of processing. This testing is not concerned about the source code of the application. Each functionality of the software application is tested by providing appropriate test input, expecting the output and comparing the actual output with the expected output. In which 4 types of testing are included;\\n1. Unit Testing\\n2. Integration Testing\\n3. System Testing\\n4. Acceptance Testing\\n\\nNon-Functional Testing - \\nNon-functional testing is type of software testing that is performed to verify the non-functional requirememnts of the application. It verifies whether the behavior of the system is as per the requirement or not. It tests all the aspects that are not tested in functional testing. In which 4 types of testing included;\\n1. Performance Testing\\n2. Security Testing\\n3. Usability Testing\\n4. Compatibility Testing", "79": "STLC (Software Testing Life Cycle)- \\n- STLC is a process that defines the stages involved in software testing. Each stage has specific goals, tasks, and deliverables.\\n- STLC, in which a process to verify whether the software quality meets to the expectations or not. STLC is an important process that provides a simple approach to testing through the step-by-step process, which we are discussing here. There are 6 major phases like; \\n1. Reuirement analyasis\\n2. Test Planning\\n3. Test Case Development\\n4. Environment Setup\\n5. Test Execution\\n6. Test Cycle Closure ,etc.", "80": "SDLC(Software Devolopment Life Cycle) :-\\n1) SDLC is mainly related to software development.\\n2) Besides development other phases like testing is also included\\n3) SDLC involves total six phases or steps.\\n4) In SDLC, more number of members (developers) are required for the whole process.\\n5) In SDLC, development team makes the plans and designs based on the requirements.\\n6) Goal of SDLC is to complete successful development of software\\n7) It helps in developing good quality software.\\n\\nSTLC(Software Testing Life Cycle) - \\n1) STLC is mainly related to software testing.\\n2) It focuses only on testing the software.\\n3) STLC involves only five phases or steps.\\n4) In STLC, less number of members (testers) are needed.\\n5) In STLC, testing team(Test Lead or Test Architect) makes the plans and designs.\\n6) Goal of STLC is to complete successful testing of software.\\n7) It helps in making the software defects free."}	Good Work	2025-06-07 10:07:09.396
9	5	3	2025-06-07 10:09:24.183	2025-06-07 10:09:44.257	{"71": "", "72": "", "73": "", "74": "", "75": "", "76": "", "77": "", "78": "", "79": "", "80": ""}	\N	\N
10	5	2	2025-06-10 13:38:57.509	2025-06-10 13:39:28.149	{"34": "", "35": "", "36": "", "37": "", "38": "", "39": "", "40": "", "41": "", "42": "", "43": "", "44": "", "45": "", "46": "", "47": "", "48": "", "49": "", "50": ""}	\N	\N
11	5	2	2025-06-13 06:31:01.572	2025-06-13 06:32:06.627	{"34": "", "35": "", "36": "", "37": "", "38": "", "39": "", "40": "", "41": "", "42": "", "43": "", "44": "", "45": "", "46": "", "47": "", "48": "", "49": "", "50": ""}	\N	\N
12	5	2	2025-06-13 06:39:04.247	2025-06-13 06:39:09.866	{"34": "", "35": "", "36": "", "37": "", "38": "", "39": "", "40": "", "41": "", "42": "", "43": "", "44": "", "45": "", "46": "", "47": "", "48": "", "49": "", "50": ""}	\N	\N
13	5	4	2025-06-13 09:57:00.46	2025-06-13 09:57:06.383	{}	reviewed	2025-06-13 10:22:56.967
14	6	5	2025-06-14 06:32:42.968	2025-06-14 07:41:32.6	{"81": "Quality Assurance :- \\n1. QA is simply a way to assure quality in the software. \\n2. QA is process oriented\\n3. QA is performed in parallel with a project.\\n4. It is a pro-active strategy.\\n\\nQuality Control :-\\n1. QC is simply a way to control quality in the software. \\n2. QC is product oriented\\n3. QC is performed after the final product is ready.\\n4. It is a re-active strategy.", "82": "Test Case\\n- A test case is a set of conditions or variables used to determines whether a software application or one of its features is working correctly. \\n- A test case is a collection of actions that are carried out to check certain features or functionality, where as a test scenario is any capability that may be evaluated. \\n\\nFormat for writing test case\\n1. Test Case ID\\n     - Give unique ID\\n2. Title/Objective\\n     - Full description of what is being tested.\\n3. Pre-conditions\\n     - It requires pre-conditions before test execution.\\n4. Test Steps\\n     - Mention all steps in details and in required order.\\n5. Test Data\\n     - it is used for provide inpute data for test case.\\n6. Expected Data\\n     - Mention expected result from screen\\n7. Actual Data\\n    - After test execution, actual test result should be filled \\n8. Status\\n    - Status is in two ways Pass or Fail. When test case is failed mark the feild as Fail and when the test case is passed then mark the feild as Pass.\\n9. Remark/Comments\\n    - Additional notes is feild here.", "84": "Types of test cases - \\n1. Positive Test Cases\\n2. Negative Test Cases\\n3. Functional Test Cases\\n4. Non-Functional Test Cases\\n\\nTest cases are important - \\n1. Ensure software behaves correctly \\n2. Help to find bugs early\\n3. Enable repetable testing\\n4. Improve collaboration among developers, testers, & Stakeholders", "86": "Types of test cases - \\n1. Positive Test Cases\\n2. Negative Test Cases\\n3. Functional Test Cases\\n4. Non-Functional Test Cases", "88": "Test plan is a detailed document that outlines the objectives, strategies, timelines, goals, estimation, deadlines, & resurces needed for the successful completion of a project. ", "90": "Components of Test Plan\\n1. Test Objectives\\n2. Scope Of Testing \\n3. Test Items\\n4. Test Strategy\\n5. Test Environment\\n6. Resources\\n7. Schedule\\n8. Risks & Mitigation\\n9. Deliverables\\n\\nBenefits of test plan\\n1) Clear tetsing directions :- Everyone knows what to test and how\\n2) Time management :- Tasks are prioritized with deadlines.\\n3) Better resourse allocation :- know who is doing what\\n4) Risk management :- Risks are indentified and planned for in advance\\n ", "92": "A Bug Life Cycle is also knows as \\"Defect Life Cycle\\". \\nA Bug Life Cycle in software testing is the process a defect goes through from its identification to its resolve and closure.\\nThis cycle is helps in tracking and managing defects effectivily and ensures they resolved in a timely manner.", "94": "- Jira is a powerful issue tracking and project management tool developed by Atlassian. While it originally began as a bug-tracking application for software developers, it has evolved into a full-fledged work management tool for various use cases including Agile project tracking, task management, and incident reporting. \\n- Bugs are logged with title, description, severity, and attachments.\\n- Workflow typically includes statuses like To Do --> In Progress --> Done.\\n- Developers and QA update status regularly for transparency.\\n- If the issue reoccurs, it's moved to Reopened and sent back through the cycle.", "96": "Severity :- \\n1) Impact of the issue on the system\\n2) Usually set by the tester and QA team\\n3) Divided into 4 categories.\\n\\nPriority :- \\n1) Urgency of Fixing the issues \\n2) Usually set by the project manager or developer team\\n3) Divided into 3 categories.", "98": "Severity :-  \\nSeverity in software testing is divided into 4 categories are as follows; \\n1) Critical Severity\\n2) Major Severity\\n3) Moderate Severity \\n4) Minor Severity \\n\\nPriority :-\\nPriority in software testing is divided into 3 categories are as follows; \\n1) High Priority\\n2) Midium Priority\\n3) Low Priority"}	Reviewed	2025-06-14 07:52:26.089
8	5	3	2025-06-07 06:01:59.543	2025-06-07 06:16:39.044	{"71": "The Scrum Framework is a lightweight, agile process framework used to manage complex software and product development. It emphasizes iterative progress, accountability, and collaboration. Scrum divides work into fixed-length iterations called Sprints, typically 1 to 4 weeks long.\\nIt includes clearly defined roles (Scrum Master, Product Owner, and Development Team), regular ceremonies (like Sprint Planning, Daily Scrum), and defined artifacts (like Product Backlog, Sprint Backlog). It supports continuous improvement and adaptability in fast-changing environments.\\n\\n", "72": "A Scrum Team includes the Product Owner, who defines the features and prioritizes the backlog; the Scrum Master, who facilitates the process and removes impediments; and the Development Team, who build the product increment. The team is cross-functional and self-organizing.", "73": "Scrum Artifacts are tools that provide transparency and help track progress. The main artifacts are:\\n\\nProduct Backlog: A dynamic list of all features, changes, or fixes required in the product.\\n\\nSprint Backlog: A subset of the Product Backlog items chosen for a Sprint, along with a plan for delivering them.\\n\\nIncrement: The sum of all completed backlog items at the end of a Sprint.\\nThese artifacts help maintain alignment and ensure all team members are focused on Sprint goals.", "74": "Scrum Artifacts are tools that provide transparency and help track progress. The main artifacts are:\\n\\nProduct Backlog: A dynamic list of all features, changes, or fixes required in the product.\\n\\nSprint Backlog: A subset of the Product Backlog items chosen for a Sprint, along with a plan for delivering them.\\n\\nIncrement: The sum of all completed backlog items at the end of a Sprint.\\nThese artifacts help maintain alignment and ensure all team members are focused on Sprint goals.", "75": "Software Testing is the process of evaluating a software application to identify defects and ensure it meets the required quality standards. It helps in validating functionality, performance, and security, and ensures the software is reliable and bug-free before release.", "76": "The main goals include:\\n\\nFinding bugs or defects\\n\\nEnsuring the software meets business and technical requirements\\n\\nVerifying performance, usability, and security\\n\\nImproving product quality and reducing failure risk in production.", "77": "Black Box Testing tests the application without knowledge of internal code ΓÇö focusing on input/output and user behavior.\\nWhite Box Testing involves understanding the internal logic and structure of the code ΓÇö testing conditions, loops, and paths.\\n\\nFeature\\tBlack Box Testing\\tWhite Box Testing\\nKnowledge of Code\\tNot Required\\tRequired\\nFocus\\tFunctionality\\tInternal logic\\nTester Role\\tUsually Testers\\tUsually Developers\\n\\n", "78": "Functional Testing checks if the software behaves according to the defined functional requirements. Examples include unit testing, integration testing, and system testing.\\nNon-Functional Testing verifies non-functional aspects like performance, usability, and security. Examples include load testing, stress testing, and scalability testing.\\nBoth are critical to ensure comprehensive software quality.\\n\\n", "79": "STLC is a sequence of specific steps carried out during the testing process to ensure software quality. Major phases include:\\n\\nRequirement Analysis\\n\\nTest Planning\\n\\nTest Case Design\\n\\nEnvironment Setup\\n\\nTest Execution\\n\\nTest Cycle Closure\\nEach phase has specific objectives and deliverables that ensure the thoroughness and structure of the testing process.", "80": "SDLC (Software Development Life Cycle) focuses on the complete software development process ΓÇö from requirement gathering to deployment and maintenance.\\nSTLC (Software Testing Life Cycle) is a part of SDLC and focuses solely on testing activities, including planning, design, execution, and closure.\\n\\n"}	reviewed	2025-06-14 07:53:39.626
15	9	5	2025-06-21 06:32:05.881	2025-06-21 06:32:28.176	{"81": "", "82": "", "84": "", "86": "", "88": "", "90": "", "92": "", "94": "", "96": "", "98": ""}	\N	\N
17	9	7	2025-06-21 07:46:42.951	\N	\N	\N	\N
16	6	8	2025-06-21 07:07:25.559	2025-06-21 08:36:52.596	{"141": "1. Login to your Jira account.\\n2. Navigate to the relevant project dashboard.\\n3. Click on the ΓÇ£CreateΓÇ¥ button at the top.\\n4. Select ΓÇ£BugΓÇ¥ as the issue type.\\n5. Fill in the bug details:\\n          Summary: A short, clear title\\n          Description: A detailed explanation of the bug\\n          Steps to Reproduce: Step-by-step process to recreate the issue\\n          Expected Result vs. Actual Result\\n          Severity and Priority\\n          Attachments: Screenshots or logs\\n6. Assign it to a developer or relevant team member.\\n7. Click ΓÇ£CreateΓÇ¥ to submit the issue.", "142": "1. Bugs are logged with title, description, severity, and attachments.\\n2. Workflow typically includes statuses like To Do ΓåÆ In Progress ΓåÆ In Review ΓåÆ Done.\\n3. Developers and QA update status regularly for transparency.\\n4. If the issue reoccurs, it's moved to Reopened and sent back through the cycle.", "143": "-Root Cause Analysis(RCA) is a systematic process for identifying the underlying causes of problems or incidents within an organization. \\n-It is used to determine what happened, wht it happened, and what can be done to prevent it form happeining again in the future. ", "144": "1. Reduces future defects by fixing the root problem - RCA goes root problem of bug and solve actual cause.\\n2. Improves product quality - By removing systemic flaws in the product or development process, RCA directly contributes to higher quality software.\\n3. Saves time and cost in the long run. - Fixing symptoms over and over again wastes time and resources, RCA save to this time\\n4. Helps in process improvement - RCA solves process weakness.\\n5. Encourages a proactive quality culture. - When teams regularly perform RCA, they begin to think preventively, not reactively. This promotes a culture of ownership, accountability, and continuous improvement.\\n\\n", "145": "1. When high severity and critical bug is found.\\n2. After discovering high-severity or repeated defects.\\n3. During post-mortem or retrospective meetings.\\n4. For production issues or customer-reported bugs.\\n5. When conducting process audits.", "146": "5 Whys - \\n1) Why did the issue occur?\\n2) Why did that happen?\\n3) Why did that happen?\\n4) Why did that happen?\\n5) Why did that happen?\\n\\nThe 5 Whys technique is a question asking process used to explore the cause and effect relationships underlying a particular problem. You ask \\"Why?\\" five times (or as many as needed) until the root cause is identified. It's based on the idea that symptoms are usually caused by deeper system level problems, not just surface issues.", "147": "5 Why ex. \\"The Car's won't start\\"\\n\\n1) Why won't the car start?\\n- Because the car's battery is dead\\n2) Why the car's battery is dead? \\n - becasue overnight car's headlight going on\\n3) Why overnight headlight's was going on?\\n - Because i was districted and forgot to turn then off. \\n4) Why was you districted?\\n- Because I received an urgent phone call right after parking the car.\\n5) Why did you answer the phone call immediately?\\n- Because, I thought it might be important and i didn't to miss it.\\n\\nIn this example, the root cause isn't just the dead battery but the underlying reason is answering the urgent phone call that led to the dead battery.", "148": "- Responsive tesing involves testing a website or mobile app on devices of diffrent screen sizes to ensure it renders properly in each devices. \\n- Responsive testing invloves how a website or web application looks and behaves on different devices, screen sizes, and resolutions.", "149": "Key Goals - \\n1) Visual Consistency :\\nIt define, we use different process on different Layouts, buttons, images website or web applications that are matches without breaking or distorting with all screen sizes.\\n2) Context Accessibility :\\nAll text, headings and lables should be easily readable across devices, without requiring user to pinch-zoom or scroll horizontally.\\n3) Interaction Quality : \\nAll interation components, such as buttons, links, dropdowns, and forms must work flawlessly on both touch based devices like phones or tablets, and tradittional input.\\n4) Orientation Handling : \\nApps should switch smoothly between portrait and landscape modes.\\n5) Performance : \\nThe app should remain fast and responsive, especially on low-powered or smaller devices, despite the layout adjustments required for responsiveness.", "150": "Tools used for responsive testing;\\n1) Chrome DevTools \\n2) BrowserStack \\n3) LambdaTest\\n4) Responsively App\\n", "151": "-A user story is an informal, general explanation of a software feature written from the perspective of the end user or customer. \\n- The purpose of a user story is to articulate how a piece of work will deliver a particular value back to the customer. \\nUnderstanding user stories before executing test cases is crucial for effective testing and product quality. It ensures that testers create relevant and accurate test cases aligned with user needs and expectations, leading to better test coverage and fewer defects. By grasping the \\"why\\" behind the feature, testers can identify potential issues and edge cases that might be missed otherwise, resulting in a more robust and user-friendly product. ", "152": "*Functional Testing:\\n1) Focus: Ensures the application performs all its specified functions as expected. \\n2) Goal: Verify that each feature of the application works according to the requirements and business needs. \\n3) Examples: Checking if a login form accepts valid credentials, verifying that a button performs the correct action, or ensuring data is saved correctly. \\n4) Key aspect: Validates the application's logic, APIs, and user interface. \\n5) Tools: Unit testing, integration testing, system testing, regression testing. \\n\\n*Responsive Testing:\\n1) Focus: Ensures the application adapts to different screen sizes and devices. \\n2) Goal: Verify that the website or application looks and functions correctly on various devices (desktops, tablets, smartphones) and in both landscape and portrait orientations. \\n3) Examples: Checking if text is readable, images are properly displayed, and navigation is accessible on different screen sizes. \\n4) Key aspect: Assesses layout, images, navigation, and interactive elements. \\n5) Tools: Browser emulators, real devices, cross-browser testing tools. "}	Reviewed	2025-06-21 09:37:26.576
18	9	7	2025-06-21 09:40:43.613	2025-06-21 13:41:56.74	{"153": "1. Agile is the process of to build  software step by step \\n2. That the step is called sprint\\n3. In agile we get the feedback and improve in that feedback\\nworking process of agile :-\\n1.There is a product owner that collect the requirements \\n2. Agile divided the work into the small iterations\\n3. agile can check each iteration are include are not\\n4.Agile working cycle:-\\n                                    Plan   >   Design   >   Development   >  Test     >     Review     >    Lanch\\n", "154": "1.Advantages :-\\n                        a. better to commination\\n                        b. simple to use and easy to understand\\n                        c. Focused on customer satisfaction\\n2. Disadvantages :- \\n                              a. It is less predictable in cost and time \\n                              b. It requirement in high skills and committed team\\n                              c. It less focuses on documentation ", "155": "1.Scrum framework is a light wight agile framework it work manage a complex software it is way of building software \\n   step by step\\n2. Scrum framework is divided the work in small parts its called the sprint \\n3.Each sprint is the 2 to 4 weeks \\n4.The team work together and shears the ideas and improvement on work feedback\\n5.Scrum help the team to make changes easily \\n", "156": "There are 3 types of team role in scrum  1) Product Owner, 2) Scrum Master ,3) Developer and QA\\n1.product Owner :- \\n                               a.  Product Owner thinks like a customer\\n                               b. Product Owner can decide the what team can work \\n                               c. Product Owner it check the work is done correctly or not\\n 2.Scrum Master :- \\n                              a .Scrum Master is helping a team to follow the rules \\n                              b. Scrum Master its solve the problems\\n                              c. Scrum Master is arrange the daily meetings discus with the team\\n3.Developer and QA :- \\n                                     a. Developers  :- create the code for product\\n                                     b.QA (Tester)   :- check in code everything is work correctly  or not", "157": "Scrum Ceremonies  are meeting to plan, check, and review and improve work in each sprit \\n1.sprint  planning :-  \\n                                 A meeting  at the start of the sprint the team tasks to work  on and break them into steps \\n2.Daily scrum :- \\n                         Arrang a daily meeting a every day and shares a day pain and problems there is a15  minute   meeting it     \\n                         called as stand up call\\n3.Sprint  review :- \\n                               Taking  a feedback in meeting and update in the information\\n4.Sprint retrospective :-  \\n                                     Team look back at the sprint ,talks about what will do and what to do and improve in sprint ", "158": "The perpose of sprint planning is  \\n1.Define  sprint goal\\n2.Select the tasks form the back\\n3. Break the task into small parts \\n4. Estimate time for ech task\\n5 And decide who will work on that work and how will work\\n Planning decide  its work into the sprint in the meeting ", "159": "Scrum artifacts  :-T here are 3 types of scrum artifact\\n                          1. Product backlog :-A list of all things we want to build or fix made by the product owner\\n                          2.sprint backlog :- A sprint backlog is the process which task can remain in 1st sprint  that arrange in next     \\n                                                          sprint that is called as sprint backlog \\n                         3.Burn down chart :- There is a graph it shows us to work progress and track that progress with  the \\n                                                          help of chart", "160": "1.SDLC is the (Software Development life cycle). \\n     it is basically use to create the  software for example MS world, Web application \\n     there is the process and then follow the rules then creating a web application \\n2.SDLC is important because its works that software is build properly & on time with the good \\n   quality work in low cost \\n3. And it also make sure that every stage is completely correct or not and the error can minimize it", "161": "4 agile values :-\\n                      1.Include and interreacting over process and tools :-\\n                                                                                                       a.   people matter more than tools \\n                                                                                                       b.  good teamwork beat completed system\\n                      2.working software over Comperes've documentation:-\\n                                                                                                         a. focuses on delivering the project on time  \\n                                                                                                         b. not just write a document\\n                       3.customer collaboration over contract negotiation:-\\n                                                                                                           a.talk with customer\\n                                                                                                           b. getting there feedback\\n                   4.responding to changes over following plain :-\\n                                                                                              a. plain  can change \\n                                                                                              b. team are flexible just needed\\n it just not a process it can way of thing  and working this mind set based on agile manifesto which highlights ", "162": "The 12 agile principles :-\\n                                        1.custmore satisfaction : deliver   working software early & often\\n                                         2.well come changes : even late in the project \\n                                         3.deliver frequently :  even few week\\n                                         4.work together : business people and develop collaboration\\n                                         5. motivated team : trust & empower them \\n                                         6.faceto face :it most effective \\n                                         7.working software : it best process indicator\\n                                         8. sustainable face : keep to study \\n                                         9.good design : focused on quality archerite \\n                                       10. simple city : remove things unnecessary \\n                                       11. self organization :team makes better designs\\n                                       12. reflect and adjust : improve continuously"}	great but only check question 1 and 3 Ans and practice it	2025-06-26 05:47:47.453
19	9	10	2025-06-28 06:26:05.068	2025-06-28 10:01:14.215	{"200": "User Story  give us a documentation of form it gives in deities is a short and simple description of  f features \\nits important because it guide the team to build the product and it see the requirements \\n1. help to understand the need \\n2. improve Communitions \\n3. to a developer\\nand its a part of a Agile \\n", "203": "structure format of user story user \\n1. title :- in this we give the title of story  lust like a name \\n2. per-requisite :-  basic information purpose of story\\n3. description :- it give a story  in simple way in user story like points , button help to teams deliver value \\n4. details:-  it gives a deities like as s ,I want and so that like this type \\n5. acceptance criteria :-the  all information of this page or form how to show the page and page  giving button and \\n                                     icons how page work\\n6. result :- show the result of page  or any errors in page the  ", "206": "test case in software testing a condition and steps and how  its work its working properly or not step \\nis use to verify the conditions work properly or not \\ntest case help to find error or bugs to improve quality of software  \\ntest case is work step by step \\neach test has clear condition  pass or fail ", "209": "there are the 9 types of components in test case  that that we use and check the tests \\n1. Test case ID :-every tase cade have different id and for test \\n2. Title ;- in title have name of that we want to use to test the case \\n3. Preconditions :-  in this test case condition must be true before running the test\\n4. test step:- that step we can use in test case that step we use and check before the test\\n5.test data :-input the information using during the test \\n6. expected result :- what should happen while using the  after test case \\n7.actul result :-  what should giving the result after the we test the test case \\n8. status :-showing  the   test  status like pass/fail \\n9.remark:- showing the comments in  after the test case use ", "211": "there are the many type of test case but we see the four types that are mostly use\\n1.positive test case :-   check it information correct or not  in this test case\\n2. negative test case :-  check the how system handle wrong or invalid inputs \\n3. functional test case :- verifies that the system behaver as per functionals requirement\\n4. regression test case :- ensure that new changes do not break existing   features \\nThise are the main 4 types of test case  ", "214": "test case is most important in software \\n1. for improve the communication between developer and tester \\n2. it provide the clear steps  for tester to know what to test\\n3.help in documentation they act as record of what was tested and how \\n4. it work to improve the quality  in software ", "216": "1. understand the requirement\\n2.isentify test scenarios \\n3.write test case \\n4. review test case \\n5.test data \\n6.result\\n7. find bugs  \\n8.remark "}	Good 	2025-06-28 11:37:13.299
\.


--
-- Data for Name: exams; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.exams (id, title, description, course_id, tenant_id, created_by, accepting_responses) FROM stdin;
2	Agile Week 1& 2  Assignment	Write answers for all the questions given below and after completion of each question don't forget to click next button or else the answer you wrote is not considered.	2	1	1	f
3	Assignment 3 (Manual Testing Week 3 & 4)	Write answers for all the questions given below and after completion of each question don't forget to click next button or else the answer you wrote is not considered.	3	1	1	f
5	Assignment No 4	Write answers of following quations	3	1	1	f
8	Assignment No 5	Write answers for all the questions given below and after completion of each question don't forget to click next button or else the answer you wrote is not considered.	3	1	1	f
7	Assignment No 1 Agile  For React	Write answers for all the questions given below and after completion of each question don't forget to click next button or else the answer you wrote is not considered.	2	1	1	f
10	Assignment No 2 Agile for React	Write answers for all the questions given below and after completion of each question don't forget to click next button or else the answer you wrote is not considered.	2	1	1	f
\.


--
-- Data for Name: lesson_progress; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.lesson_progress (id, user_id, lesson_id, module_id, course_id, completed, completed_at) FROM stdin;
1	3	1	1	1	t	2025-05-07 10:29:47.047506
2	3	3	1	1	t	2025-05-07 10:30:54.496639
3	3	2	1	1	t	2025-05-07 10:31:26.684892
4	3	4	1	1	t	2025-05-07 11:04:45.756202
5	3	5	2	1	t	2025-05-07 11:31:19.488642
6	3	6	2	1	t	2025-05-07 11:31:50.383831
7	3	7	2	1	t	2025-05-07 11:37:02.704262
8	3	9	3	1	t	2025-05-07 12:23:16.791018
9	3	10	3	1	t	2025-05-07 12:24:35.033542
10	3	11	3	1	t	2025-05-07 12:26:39.618165
11	3	12	3	1	t	2025-05-08 05:36:01.223865
12	3	8	2	1	t	2025-05-08 05:36:54.606347
13	2	1	1	1	t	2025-05-08 06:43:18.276208
14	2	3	1	1	t	2025-05-08 06:44:40.843821
15	2	2	1	1	t	2025-05-08 06:56:55.825437
16	2	4	1	1	t	2025-05-08 06:57:02.366397
17	2	5	2	1	t	2025-05-08 07:29:29.224948
18	2	6	2	1	t	2025-05-08 07:29:37.773848
19	2	7	2	1	t	2025-05-08 07:30:35.21544
20	2	8	2	1	t	2025-05-08 07:32:25.801682
21	2	9	3	1	t	2025-05-08 11:12:07.129977
22	2	11	3	1	t	2025-05-08 11:12:33.647118
23	2	10	3	1	t	2025-05-09 04:28:01.775995
24	2	12	3	1	t	2025-05-09 04:28:06.966931
25	2	19	4	1	t	2025-05-10 06:04:48.676127
26	4	1	1	1	t	2025-05-12 12:03:26.763202
27	4	2	1	1	t	2025-05-12 12:03:35.899363
28	4	3	1	1	t	2025-05-12 12:05:05.420779
29	4	4	1	1	t	2025-05-12 12:05:36.589437
30	6	40	7	2	t	2025-05-21 10:38:00.304888
31	6	27	6	2	t	2025-05-23 05:14:33.580233
32	6	43	8	2	t	2025-05-23 08:56:19.50926
33	6	46	9	2	t	2025-05-24 09:54:53.936191
34	6	49	10	2	t	2025-05-26 04:49:24.256746
35	6	77	13	2	t	2025-05-26 12:49:13.058193
36	6	52	11	2	t	2025-05-26 12:50:40.372778
37	6	76	12	2	t	2025-05-26 12:52:15.643247
38	7	25	6	2	t	2025-05-29 04:48:10.407097
39	7	26	6	2	t	2025-05-29 04:48:18.398968
40	7	27	6	2	t	2025-05-29 04:48:45.194522
41	6	92	16	2	t	2025-05-31 09:07:40.709092
42	6	88	15	2	t	2025-05-31 09:07:50.125629
43	6	94	17	2	t	2025-05-31 09:07:54.729333
44	6	96	18	2	t	2025-05-31 09:08:02.512534
45	6	98	19	2	t	2025-05-31 09:08:31.896686
46	6	84	14	2	t	2025-05-31 09:08:49.050715
47	6	83	13	2	t	2025-05-31 09:08:52.976954
48	6	80	12	2	t	2025-05-31 09:09:01.301067
49	6	115	27	3	t	2025-06-04 13:03:43.136491
50	6	130	28	3	t	2025-06-05 06:37:03.009983
51	6	119	29	3	t	2025-06-05 06:40:59.868552
52	6	121	30	3	t	2025-06-05 12:27:02.804504
53	6	123	31	3	t	2025-06-05 12:27:09.59207
54	6	131	29	3	t	2025-06-05 13:00:36.394781
55	6	145	30	3	t	2025-06-05 13:04:39.410564
56	6	146	31	3	t	2025-06-05 13:08:13.669377
57	6	82	12	2	t	2025-06-06 04:53:49.309608
58	6	85	14	2	t	2025-06-06 04:54:40.465686
59	6	25	6	2	t	2025-06-06 04:54:48.411926
60	6	26	6	2	t	2025-06-06 04:54:53.098451
61	6	38	7	2	t	2025-06-06 04:54:59.553804
62	6	39	7	2	t	2025-06-06 04:55:02.936314
63	6	41	8	2	t	2025-06-06 04:55:09.090541
64	6	42	8	2	t	2025-06-06 04:55:12.597366
65	6	44	9	2	t	2025-06-06 04:55:19.400039
66	6	45	9	2	t	2025-06-06 04:55:22.927637
67	6	47	10	2	t	2025-06-06 04:55:29.776577
68	6	48	10	2	t	2025-06-06 04:55:33.210665
69	6	50	11	2	t	2025-06-06 04:55:38.764003
70	6	51	11	2	t	2025-06-06 04:55:41.415414
71	6	81	12	2	t	2025-06-06 04:55:46.565624
72	6	89	15	2	t	2025-06-06 04:55:58.628649
73	6	93	16	2	t	2025-06-06 04:56:08.27824
74	6	95	17	2	t	2025-06-06 04:56:13.901881
75	6	97	18	2	t	2025-06-06 04:56:22.778286
76	6	99	19	2	t	2025-06-06 04:56:29.077839
77	6	100	19	2	t	2025-06-06 05:01:49.885437
78	6	116	27	3	t	2025-06-06 05:03:44.998592
79	6	129	27	3	t	2025-06-06 05:03:53.400021
80	6	117	28	3	t	2025-06-06 05:03:59.790874
81	6	118	28	3	t	2025-06-06 05:04:03.193872
82	6	120	29	3	t	2025-06-06 05:04:07.498759
83	6	122	30	3	t	2025-06-06 05:06:27.612936
84	6	124	31	3	t	2025-06-06 05:06:32.129138
85	6	125	32	3	t	2025-06-09 12:15:47.525214
86	6	126	32	3	t	2025-06-09 12:15:52.190323
87	6	147	32	3	t	2025-06-09 12:17:35.510963
88	6	127	33	3	t	2025-06-09 12:23:59.792757
89	6	128	33	3	t	2025-06-09 12:31:04.453574
90	6	148	33	3	t	2025-06-09 12:32:22.689441
91	6	132	34	3	t	2025-06-11 10:00:32.689457
92	6	133	34	3	t	2025-06-11 10:00:37.295122
93	6	149	34	3	t	2025-06-11 10:04:01.406163
94	6	151	35	3	t	2025-06-11 10:08:24.41735
95	6	152	35	3	t	2025-06-11 10:08:41.683924
96	5	3	1	1	t	2025-06-13 06:23:13.254578
97	5	7	2	1	t	2025-06-13 06:24:16.381056
98	8	7	2	1	t	2025-06-13 10:42:02.360592
99	6	156	36	3	t	2025-06-13 11:34:11.733884
100	6	157	36	3	t	2025-06-13 11:35:58.855513
101	6	158	36	3	t	2025-06-13 11:39:46.099548
102	6	159	37	3	t	2025-06-13 11:41:47.758698
103	6	160	37	3	t	2025-06-13 11:41:57.342453
104	6	197	37	3	t	2025-06-13 11:46:18.350065
105	6	198	38	3	t	2025-06-18 05:42:10.045807
106	6	199	38	3	t	2025-06-18 05:42:14.700479
107	6	200	38	3	t	2025-06-18 05:47:23.947768
108	6	201	39	3	t	2025-06-18 05:49:55.963768
109	6	202	39	3	t	2025-06-18 05:50:02.409881
110	6	204	40	3	t	2025-06-18 05:52:05.311862
111	6	205	40	3	t	2025-06-18 05:52:09.705562
112	6	206	40	3	t	2025-06-18 05:59:17.409123
113	9	27	6	2	t	2025-06-18 11:41:37.608419
114	9	40	7	2	t	2025-06-18 12:01:16.952349
115	9	100	19	2	t	2025-06-19 10:43:31.82215
116	10	27	6	2	t	2025-06-26 06:11:01.910912
117	10	248	45	4	t	2025-07-01 06:21:14.746484
118	10	245	42	4	t	2025-07-01 06:24:03.75386
119	10	246	43	4	t	2025-07-01 06:25:47.822204
120	15	328	75	7	t	2025-07-07 13:51:04.456799
121	10	326	75	7	t	2025-07-11 11:49:23.419342
122	21	25	6	2	t	2025-08-05 05:31:04.62242
123	20	25	6	2	t	2025-08-05 05:41:16.137722
124	20	26	6	2	t	2025-08-05 05:41:22.845474
125	20	27	6	2	t	2025-08-05 05:42:55.227025
126	20	38	7	2	t	2025-08-05 05:45:57.820629
127	20	39	7	2	t	2025-08-05 05:46:59.259706
128	23	25	6	2	t	2025-08-05 05:50:22.152977
129	19	25	6	2	t	2025-08-05 05:53:04.340802
130	19	26	6	2	t	2025-08-05 05:53:11.485862
131	20	40	7	2	t	2025-08-05 05:53:50.257775
132	19	27	6	2	t	2025-08-05 05:55:15.788802
133	26	25	6	2	t	2025-08-05 06:00:02.255001
134	26	26	6	2	t	2025-08-05 06:00:15.667771
135	26	27	6	2	t	2025-08-05 06:00:54.041585
136	26	38	7	2	t	2025-08-05 06:01:41.658172
137	26	39	7	2	t	2025-08-05 06:01:48.522457
140	22	26	6	2	t	2025-08-05 06:05:01.30687
141	21	26	6	2	t	2025-08-05 06:05:12.632115
142	21	27	6	2	t	2025-08-05 06:05:17.341795
143	22	27	6	2	t	2025-08-05 06:05:47.752111
144	24	25	6	2	t	2025-08-05 06:06:15.033432
151	21	40	7	2	t	2025-08-05 06:09:27.54599
152	22	40	7	2	t	2025-08-05 06:10:58.310206
153	25	27	6	2	t	2025-08-05 06:12:38.765925
154	23	26	6	2	t	2025-08-05 06:14:30.451387
155	23	27	6	2	t	2025-08-05 06:16:38.840713
156	23	38	7	2	t	2025-08-05 06:20:20.480349
157	19	38	7	2	t	2025-08-05 06:21:55.789
138	26	40	7	2	t	2025-08-05 06:03:10.376344
139	22	25	6	2	t	2025-08-05 06:04:24.448629
145	24	26	6	2	t	2025-08-05 06:06:21.586728
146	21	38	7	2	t	2025-08-05 06:06:38.632412
147	21	39	7	2	t	2025-08-05 06:06:42.642621
148	24	27	6	2	t	2025-08-05 06:06:52.201263
149	22	38	7	2	t	2025-08-05 06:07:49.27175
150	22	39	7	2	t	2025-08-05 06:07:59.252963
158	23	39	7	2	t	2025-08-05 06:22:33.864385
159	23	40	7	2	t	2025-08-05 06:23:49.411349
160	19	39	7	2	t	2025-08-05 06:24:05.644005
161	19	40	7	2	t	2025-08-05 06:24:57.208323
162	24	38	7	2	t	2025-08-05 06:26:54.327407
163	24	39	7	2	t	2025-08-05 06:27:10.435674
164	25	40	7	2	t	2025-08-05 06:33:02.209713
165	24	40	7	2	t	2025-08-05 06:33:54.319529
166	25	25	6	2	t	2025-08-05 06:35:18.875291
167	19	41	8	2	t	2025-08-05 16:08:00.233794
168	19	42	8	2	t	2025-08-05 16:10:27.483774
169	19	43	8	2	t	2025-08-05 16:12:30.344555
170	19	44	9	2	t	2025-08-05 16:30:42.385267
171	24	43	8	2	t	2025-08-05 18:36:11.952128
172	24	46	9	2	t	2025-08-05 18:48:16.265171
173	20	41	8	2	t	2025-08-06 04:05:59.331542
174	20	42	8	2	t	2025-08-06 04:06:05.1916
175	20	43	8	2	t	2025-08-06 04:08:58.365829
176	20	44	9	2	t	2025-08-06 04:23:28.301325
177	20	45	9	2	t	2025-08-06 04:23:33.021312
178	23	41	8	2	t	2025-08-06 04:29:26.995719
179	20	46	9	2	t	2025-08-06 04:30:32.639398
180	20	47	10	2	t	2025-08-06 04:33:06.324069
181	20	48	10	2	t	2025-08-06 04:33:13.039372
182	26	41	8	2	t	2025-08-06 04:34:10.856029
183	26	42	8	2	t	2025-08-06 04:34:27.218804
184	23	43	8	2	t	2025-08-06 04:35:36.708896
185	20	49	10	2	t	2025-08-06 04:36:27.386447
186	27	27	6	2	t	2025-08-06 04:37:26.561585
187	24	41	8	2	t	2025-08-06 04:38:07.580513
188	24	42	8	2	t	2025-08-06 04:38:17.925278
189	26	43	8	2	t	2025-08-06 04:38:28.743207
190	27	40	7	2	t	2025-08-06 04:39:19.386356
191	27	25	6	2	t	2025-08-06 04:39:42.833398
192	22	41	8	2	t	2025-08-06 04:41:05.901795
193	27	26	6	2	t	2025-08-06 04:41:53.587514
194	27	39	7	2	t	2025-08-06 04:42:07.546762
195	21	41	8	2	t	2025-08-06 04:42:15.721637
196	21	42	8	2	t	2025-08-06 04:42:50.153142
197	26	44	9	2	t	2025-08-06 04:43:04.013369
198	26	45	9	2	t	2025-08-06 04:43:13.358034
199	21	43	8	2	t	2025-08-06 04:46:26.894843
200	22	43	8	2	t	2025-08-06 04:46:41.25243
201	22	44	9	2	t	2025-08-06 04:46:53.847431
202	23	46	9	2	t	2025-08-06 04:47:04.501663
203	27	43	8	2	t	2025-08-06 04:47:55.582939
204	26	46	9	2	t	2025-08-06 04:47:56.103004
205	23	45	9	2	t	2025-08-06 04:48:57.258205
206	23	44	9	2	t	2025-08-06 04:48:59.934827
207	22	46	9	2	t	2025-08-06 04:49:13.276325
208	22	45	9	2	t	2025-08-06 04:49:20.234258
209	22	42	8	2	t	2025-08-06 04:49:25.566352
210	20	50	11	2	t	2025-08-06 04:49:26.141651
211	22	47	10	2	t	2025-08-06 04:49:35.328336
212	22	48	10	2	t	2025-08-06 04:49:39.117633
213	27	41	8	2	t	2025-08-06 04:49:51.349826
214	27	42	8	2	t	2025-08-06 04:50:02.953001
215	22	49	10	2	t	2025-08-06 04:52:33.678359
216	20	51	11	2	t	2025-08-06 04:53:24.610669
217	20	52	11	2	t	2025-08-06 04:54:52.768069
218	20	80	12	2	t	2025-08-06 04:56:28.186344
219	24	98	19	2	t	2025-08-06 06:35:11.276983
220	24	99	19	2	t	2025-08-06 06:35:17.819536
221	24	100	19	2	t	2025-08-06 06:42:50.490603
222	19	45	9	2	t	2025-08-06 06:43:33.348184
223	19	98	19	2	t	2025-08-06 06:43:43.624192
224	19	99	19	2	t	2025-08-06 06:43:48.338299
225	19	100	19	2	t	2025-08-06 06:46:39.903841
226	21	98	19	2	t	2025-08-06 07:09:40.906473
227	21	99	19	2	t	2025-08-06 07:10:32.987859
228	26	98	19	2	t	2025-08-06 07:18:01.519517
229	26	99	19	2	t	2025-08-06 07:18:19.386507
230	19	46	9	2	t	2025-08-06 07:19:39.302828
231	26	100	19	2	t	2025-08-06 07:21:00.656889
232	22	98	19	2	t	2025-08-06 08:12:31.594412
233	27	38	7	2	t	2025-08-06 08:37:30.652902
234	27	100	19	2	t	2025-08-06 08:38:43.820743
235	23	98	19	2	t	2025-08-06 08:45:57.117881
236	23	99	19	2	t	2025-08-06 08:52:52.588662
237	23	100	19	2	t	2025-08-06 08:54:33.645639
238	27	99	19	2	t	2025-08-06 09:13:25.838218
239	27	98	19	2	t	2025-08-06 09:13:39.154416
240	20	98	19	2	t	2025-08-06 09:19:21.641347
241	20	99	19	2	t	2025-08-06 09:19:28.275736
242	20	100	19	2	t	2025-08-06 09:22:38.858506
243	19	47	10	2	t	2025-08-06 09:34:11.374633
244	19	48	10	2	t	2025-08-06 09:34:15.596966
245	19	49	10	2	t	2025-08-06 09:37:06.355663
246	19	50	11	2	t	2025-08-06 15:49:01.182309
247	19	51	11	2	t	2025-08-06 16:02:37.943973
248	19	52	11	2	t	2025-08-06 16:04:51.096072
249	24	44	9	2	t	2025-08-06 17:04:34.763182
250	24	45	9	2	t	2025-08-06 17:04:44.77549
251	22	50	11	2	t	2025-08-07 04:15:04.23453
252	22	51	11	2	t	2025-08-07 04:15:34.884878
253	22	52	11	2	t	2025-08-07 04:17:48.619933
254	21	44	9	2	t	2025-08-07 04:21:47.505161
255	21	45	9	2	t	2025-08-07 04:24:31.127222
256	21	46	9	2	t	2025-08-07 04:26:50.210423
257	24	49	10	2	t	2025-08-07 06:10:48.666515
258	24	47	10	2	t	2025-08-07 07:02:48.849823
259	21	47	10	2	t	2025-08-07 07:05:20.512306
260	21	48	10	2	t	2025-08-07 07:06:25.642657
261	27	44	9	2	t	2025-08-07 07:25:53.485104
262	27	45	9	2	t	2025-08-07 07:25:59.557433
263	27	46	9	2	t	2025-08-07 07:27:26.401777
264	21	49	10	2	t	2025-08-07 07:28:38.966
265	27	47	10	2	t	2025-08-07 07:33:34.265836
266	27	48	10	2	t	2025-08-07 07:50:48.732063
267	27	49	10	2	t	2025-08-07 07:54:26.96445
268	26	47	10	2	t	2025-08-07 08:49:04.214068
269	26	48	10	2	t	2025-08-07 08:49:13.351091
270	19	80	12	2	t	2025-08-07 08:51:23.376639
271	26	49	10	2	t	2025-08-07 08:52:27.418028
272	19	81	12	2	t	2025-08-07 08:55:21.887277
273	19	82	12	2	t	2025-08-07 08:56:13.347519
274	19	83	13	2	t	2025-08-07 09:02:56.19472
275	19	84	14	2	t	2025-08-07 09:03:25.499282
276	19	85	14	2	t	2025-08-07 09:04:00.483811
277	19	231	48	2	t	2025-08-07 09:05:06.734632
278	23	47	10	2	t	2025-08-07 09:24:03.572613
279	23	48	10	2	t	2025-08-07 09:24:18.975633
280	23	49	10	2	t	2025-08-07 09:55:33.890005
281	24	48	10	2	t	2025-08-07 14:13:16.800696
282	24	52	11	2	t	2025-08-07 18:27:34.712557
283	22	80	12	2	t	2025-08-08 03:57:57.31385
284	20	83	13	2	t	2025-08-08 04:03:15.907994
285	24	82	12	2	t	2025-08-08 04:15:04.190665
286	27	51	11	2	t	2025-08-08 04:47:58.551742
287	27	50	11	2	t	2025-08-08 04:48:05.252462
288	21	50	11	2	t	2025-08-08 06:33:01.21627
289	21	51	11	2	t	2025-08-08 06:33:06.82768
290	21	52	11	2	t	2025-08-08 06:39:47.4222
291	27	52	11	2	t	2025-08-08 06:46:06.373738
292	27	95	17	2	t	2025-08-08 06:52:20.500066
293	27	94	17	2	t	2025-08-08 06:52:29.752435
294	27	82	12	2	t	2025-08-08 06:55:05.043377
295	27	81	12	2	t	2025-08-08 06:58:56.717695
296	21	80	12	2	t	2025-08-08 07:00:38.702717
297	21	81	12	2	t	2025-08-08 07:01:06.5404
298	27	80	12	2	t	2025-08-08 07:03:19.187024
299	21	82	12	2	t	2025-08-08 07:07:21.917118
300	26	52	11	2	t	2025-08-08 08:56:57.349661
301	26	50	11	2	t	2025-08-08 08:57:59.165195
302	26	51	11	2	t	2025-08-08 08:58:08.694522
303	22	81	12	2	t	2025-08-08 10:03:04.051187
304	22	82	12	2	t	2025-08-08 10:06:16.658741
305	22	83	13	2	t	2025-08-08 10:06:29.61329
306	22	84	14	2	t	2025-08-08 10:06:38.728595
307	23	50	11	2	t	2025-08-08 10:10:30.1028
308	19	397	41	4	t	2025-08-10 15:09:26.824415
309	19	208	41	4	t	2025-08-10 15:09:51.605702
310	19	219	42	4	t	2025-08-10 16:44:29.725075
311	19	220	42	4	t	2025-08-10 16:48:09.322852
312	19	245	42	4	t	2025-08-10 16:51:27.242801
313	19	398	42	4	t	2025-08-10 17:02:04.760616
314	20	81	12	2	t	2025-08-11 03:57:19.533954
315	20	84	14	2	t	2025-08-11 03:58:17.326208
316	20	85	14	2	t	2025-08-11 03:58:21.936754
317	20	88	15	2	t	2025-08-11 03:58:44.83632
318	20	89	15	2	t	2025-08-11 03:58:47.210673
319	20	92	16	2	t	2025-08-11 03:58:53.562016
320	20	93	16	2	t	2025-08-11 03:58:57.694976
321	20	94	17	2	t	2025-08-11 03:59:09.671105
322	20	95	17	2	t	2025-08-11 03:59:12.653375
323	20	96	18	2	t	2025-08-11 03:59:19.010464
324	20	97	18	2	t	2025-08-11 03:59:22.67659
325	20	231	48	2	t	2025-08-11 03:59:35.453769
326	20	82	12	2	t	2025-08-11 04:01:51.817177
327	23	51	11	2	t	2025-08-11 04:17:57.042931
328	23	52	11	2	t	2025-08-11 04:19:44.752965
329	23	80	12	2	t	2025-08-11 04:19:53.702282
330	23	81	12	2	t	2025-08-11 04:19:56.507194
331	23	82	12	2	t	2025-08-11 04:20:49.034176
332	19	221	43	4	t	2025-08-11 04:45:07.467505
333	19	222	43	4	t	2025-08-11 04:45:35.072063
334	26	80	12	2	t	2025-08-11 04:46:12.218831
335	26	81	12	2	t	2025-08-11 04:46:21.805987
336	23	96	18	2	t	2025-08-11 04:47:04.890381
337	19	246	43	4	t	2025-08-11 04:47:09.944446
338	26	82	12	2	t	2025-08-11 04:49:12.79451
339	23	97	18	2	t	2025-08-11 04:49:46.836602
340	24	50	11	2	t	2025-08-11 05:30:00.158068
341	24	51	11	2	t	2025-08-11 05:30:06.399256
342	24	80	12	2	t	2025-08-11 05:30:17.577655
343	24	81	12	2	t	2025-08-11 05:30:28.655144
344	21	83	13	2	t	2025-08-11 05:56:38.927191
345	21	84	14	2	t	2025-08-11 05:58:32.726896
346	24	231	48	2	t	2025-08-11 06:12:53.998023
347	24	94	17	2	t	2025-08-11 06:13:08.889131
348	24	95	17	2	t	2025-08-11 06:13:15.885212
349	27	83	13	2	t	2025-08-11 06:23:40.645186
350	26	84	14	2	t	2025-08-11 08:15:07.04856
351	26	85	14	2	t	2025-08-11 08:15:49.750822
352	26	83	13	2	t	2025-08-11 08:17:09.057231
353	27	84	14	2	t	2025-08-11 09:09:12.717535
354	27	88	15	2	t	2025-08-11 09:26:13.989377
355	27	89	15	2	t	2025-08-11 09:26:48.620462
356	27	85	14	2	t	2025-08-11 09:27:22.114314
357	23	83	13	2	t	2025-08-11 13:41:25.399428
358	23	84	14	2	t	2025-08-11 13:41:55.863923
359	23	85	14	2	t	2025-08-11 13:42:01.498755
360	23	88	15	2	t	2025-08-11 13:49:16.931291
361	23	89	15	2	t	2025-08-11 13:49:21.476822
362	23	93	16	2	t	2025-08-11 14:05:27.040845
363	23	94	17	2	t	2025-08-11 14:05:33.657495
364	23	95	17	2	t	2025-08-11 14:05:36.083784
365	23	231	48	2	t	2025-08-11 14:17:37.871677
366	23	92	16	2	t	2025-08-11 14:18:36.722601
367	23	42	8	2	t	2025-08-11 14:18:52.607518
368	23	397	41	4	t	2025-08-11 14:26:49.401686
369	23	208	41	4	t	2025-08-11 14:26:52.91766
370	24	83	13	2	t	2025-08-11 16:31:23.151718
371	24	84	14	2	t	2025-08-11 16:31:30.673685
372	24	85	14	2	t	2025-08-11 16:31:38.127193
373	24	88	15	2	t	2025-08-11 16:31:48.46567
374	24	89	15	2	t	2025-08-11 16:31:51.588895
375	24	92	16	2	t	2025-08-11 16:31:58.045906
376	24	93	16	2	t	2025-08-11 16:32:01.364054
377	24	96	18	2	t	2025-08-11 16:32:19.173903
378	24	97	18	2	t	2025-08-11 16:32:22.588467
379	24	245	42	4	t	2025-08-11 17:34:57.004112
380	24	246	43	4	t	2025-08-11 17:56:52.745049
381	22	85	14	2	t	2025-08-12 03:44:56.607666
382	27	397	41	4	t	2025-08-12 03:58:11.034032
383	27	208	41	4	t	2025-08-12 03:58:16.98247
384	19	88	15	2	t	2025-08-12 04:17:05.387192
385	19	89	15	2	t	2025-08-12 04:17:07.655104
386	19	92	16	2	t	2025-08-12 04:17:12.715818
387	19	93	16	2	t	2025-08-12 04:17:15.120018
388	19	94	17	2	t	2025-08-12 04:17:20.897694
389	19	95	17	2	t	2025-08-12 04:17:22.892284
390	19	96	18	2	t	2025-08-12 04:17:27.450263
391	19	97	18	2	t	2025-08-12 04:17:30.362455
392	21	219	42	4	t	2025-08-12 05:29:46.057302
393	21	220	42	4	t	2025-08-12 05:31:19.472632
394	21	245	42	4	t	2025-08-12 05:33:16.705958
395	21	398	42	4	t	2025-08-12 05:38:22.025922
396	23	245	42	4	t	2025-08-12 05:45:39.167592
397	23	219	42	4	t	2025-08-12 05:46:21.635294
398	23	220	42	4	t	2025-08-12 05:46:25.062582
399	23	398	42	4	t	2025-08-12 05:51:14.180671
400	23	221	43	4	t	2025-08-12 05:53:12.03095
401	23	246	43	4	t	2025-08-12 05:53:40.739564
402	21	221	43	4	t	2025-08-12 05:59:07.394132
403	23	222	43	4	t	2025-08-12 06:00:33.838349
404	23	399	43	4	t	2025-08-12 06:00:37.169954
405	21	222	43	4	t	2025-08-12 06:00:59.382911
406	21	246	43	4	t	2025-08-12 06:03:48.853593
407	21	399	43	4	t	2025-08-12 06:03:58.521917
408	23	247	44	4	t	2025-08-12 06:05:35.460922
409	19	223	44	4	t	2025-08-12 06:06:25.628153
410	19	224	44	4	t	2025-08-12 06:06:29.86904
411	19	247	44	4	t	2025-08-12 06:07:45.375679
412	23	223	44	4	t	2025-08-12 06:16:13.851962
413	23	224	44	4	t	2025-08-12 06:16:17.462252
414	23	400	44	4	t	2025-08-12 06:16:20.525925
415	19	400	44	4	t	2025-08-12 06:20:47.490285
416	26	219	42	4	t	2025-08-12 06:26:14.59868
417	26	220	42	4	t	2025-08-12 06:26:26.564662
418	26	245	42	4	t	2025-08-12 06:30:13.255817
419	21	223	44	4	t	2025-08-12 06:51:25.383791
420	21	224	44	4	t	2025-08-12 06:51:35.805124
421	21	247	44	4	t	2025-08-12 06:56:59.398947
422	21	400	44	4	t	2025-08-12 06:57:07.937669
423	21	225	45	4	t	2025-08-12 07:14:34.993626
424	21	226	45	4	t	2025-08-12 07:15:08.875011
425	21	248	45	4	t	2025-08-12 07:19:21.575625
426	21	333	45	4	t	2025-08-12 07:19:31.210084
427	27	219	42	4	t	2025-08-12 07:41:58.855932
428	27	220	42	4	t	2025-08-12 07:42:57.446641
429	20	219	42	4	t	2025-08-12 07:43:17.068072
430	20	220	42	4	t	2025-08-12 07:43:22.01636
431	27	398	42	4	t	2025-08-12 07:46:10.84106
432	20	245	42	4	t	2025-08-12 07:46:38.505135
433	20	398	42	4	t	2025-08-12 07:48:27.476703
434	20	208	41	4	t	2025-08-12 07:48:32.704101
435	20	397	41	4	t	2025-08-12 07:48:36.289205
436	20	221	43	4	t	2025-08-12 07:48:45.469075
437	20	222	43	4	t	2025-08-12 07:49:44.487224
438	27	245	42	4	t	2025-08-12 07:50:01.476542
439	23	248	45	4	t	2025-08-12 07:50:15.09969
440	20	246	43	4	t	2025-08-12 07:50:48.558425
441	20	399	43	4	t	2025-08-12 07:51:01.552307
442	20	223	44	4	t	2025-08-12 07:51:11.197585
443	23	225	45	4	t	2025-08-12 07:52:01.617811
444	23	226	45	4	t	2025-08-12 07:52:04.24656
445	20	224	44	4	t	2025-08-12 07:53:25.72409
446	27	221	43	4	t	2025-08-12 07:55:51.722857
447	27	222	43	4	t	2025-08-12 07:55:59.308039
448	20	247	44	4	t	2025-08-12 07:56:39.33865
449	20	400	44	4	t	2025-08-12 07:57:45.843237
450	19	225	45	4	t	2025-08-12 08:01:01.77642
451	19	226	45	4	t	2025-08-12 08:01:06.844345
452	19	248	45	4	t	2025-08-12 08:02:52.915629
453	27	399	43	4	t	2025-08-12 08:03:32.302979
456	19	333	45	4	t	2025-08-12 08:22:05.604936
454	19	333	45	4	t	2025-08-12 08:22:05.604526
455	19	333	45	4	t	2025-08-12 08:22:05.605025
457	19	333	45	4	t	2025-08-12 08:22:05.696246
458	19	399	43	4	t	2025-08-12 08:23:26.488966
459	27	246	43	4	t	2025-08-12 08:28:12.527395
460	27	223	44	4	t	2025-08-12 08:32:50.449278
461	26	221	43	4	t	2025-08-12 08:36:15.628202
462	26	222	43	4	t	2025-08-12 08:36:22.055873
463	27	224	44	4	t	2025-08-12 08:36:51.652509
464	26	246	43	4	t	2025-08-12 08:43:33.804774
465	27	400	44	4	t	2025-08-12 08:45:59.031466
466	27	247	44	4	t	2025-08-12 08:47:28.067319
467	26	399	43	4	t	2025-08-12 08:49:17.003651
468	27	231	48	2	t	2025-08-12 08:53:18.716242
469	26	223	44	4	t	2025-08-12 08:53:45.084169
470	27	96	18	2	t	2025-08-12 08:54:14.463039
471	27	97	18	2	t	2025-08-12 08:54:43.049582
472	27	92	16	2	t	2025-08-12 08:55:08.061735
473	27	93	16	2	t	2025-08-12 08:55:12.855492
474	26	224	44	4	t	2025-08-12 08:57:28.89658
475	26	247	44	4	t	2025-08-12 09:00:10.617647
476	26	400	44	4	t	2025-08-12 09:01:17.560333
477	26	208	41	4	t	2025-08-12 09:02:07.053727
478	26	397	41	4	t	2025-08-12 09:03:12.091403
479	26	398	42	4	t	2025-08-12 09:03:46.706558
480	26	225	45	4	t	2025-08-12 09:06:05.608736
481	26	226	45	4	t	2025-08-12 09:08:35.33832
482	26	248	45	4	t	2025-08-12 09:12:17.221811
483	26	333	45	4	t	2025-08-12 09:18:54.301316
484	23	333	45	4	t	2025-08-12 09:23:20.929479
485	23	249	46	4	t	2025-08-12 13:57:00.939522
486	23	228	46	4	t	2025-08-12 13:57:56.236536
487	27	227	46	4	t	2025-08-12 18:06:47.464973
488	22	208	41	4	t	2025-08-13 04:27:55.930594
489	22	397	41	4	t	2025-08-13 04:28:00.979591
490	22	219	42	4	t	2025-08-13 04:28:12.505041
491	22	220	42	4	t	2025-08-13 04:28:16.910464
492	22	245	42	4	t	2025-08-13 04:30:51.746402
493	22	221	43	4	t	2025-08-13 04:30:59.544735
494	22	222	43	4	t	2025-08-13 04:31:05.12401
495	22	246	43	4	t	2025-08-13 04:32:45.959421
496	22	399	43	4	t	2025-08-13 04:32:50.992188
497	22	223	44	4	t	2025-08-13 04:32:58.968573
498	22	224	44	4	t	2025-08-13 04:33:03.384973
499	27	225	45	4	t	2025-08-13 04:34:40.006116
500	22	247	44	4	t	2025-08-13 04:35:10.790607
501	22	400	44	4	t	2025-08-13 04:35:20.869135
502	22	225	45	4	t	2025-08-13 04:35:34.738708
503	22	226	45	4	t	2025-08-13 04:35:38.306276
504	24	247	44	4	t	2025-08-13 04:35:44.001594
505	27	333	45	4	t	2025-08-13 04:46:53.972836
506	27	226	45	4	t	2025-08-13 04:47:00.77183
507	27	248	45	4	t	2025-08-13 04:49:23.966967
508	24	248	45	4	t	2025-08-13 06:09:00.05341
509	23	227	46	4	t	2025-08-13 06:10:01.014024
510	23	334	46	4	t	2025-08-13 06:22:44.629392
511	20	225	45	4	t	2025-08-13 06:24:42.708345
512	20	226	45	4	t	2025-08-13 06:24:49.027372
513	20	248	45	4	t	2025-08-13 06:26:07.120557
514	20	333	45	4	t	2025-08-13 06:26:54.899923
515	20	227	46	4	t	2025-08-13 06:27:01.689146
516	20	228	46	4	t	2025-08-13 06:27:05.638018
517	20	249	46	4	t	2025-08-13 06:27:55.576981
518	20	334	46	4	t	2025-08-13 06:28:01.467973
519	21	227	46	4	t	2025-08-13 06:45:20.494889
520	21	228	46	4	t	2025-08-13 06:45:26.827852
521	21	249	46	4	t	2025-08-13 06:47:38.943878
522	21	334	46	4	t	2025-08-13 06:48:23.619573
523	27	334	46	4	t	2025-08-13 06:48:42.545856
524	27	249	46	4	t	2025-08-13 06:49:52.88969
525	27	228	46	4	t	2025-08-13 06:51:51.978482
526	19	227	46	4	t	2025-08-13 07:32:07.150878
527	19	228	46	4	t	2025-08-13 07:32:13.034277
528	19	334	46	4	t	2025-08-13 07:32:35.814973
529	26	227	46	4	t	2025-08-13 08:08:20.516496
530	19	249	46	4	t	2025-08-13 08:16:08.739968
531	26	249	46	4	t	2025-08-13 08:27:42.024567
532	26	228	46	4	t	2025-08-13 08:47:00.367758
533	26	334	46	4	t	2025-08-13 08:47:08.882232
534	24	208	41	4	t	2025-08-13 13:44:15.333283
535	24	397	41	4	t	2025-08-13 13:44:20.835318
536	24	219	42	4	t	2025-08-13 13:44:31.18577
537	24	220	42	4	t	2025-08-13 13:44:37.30847
538	24	398	42	4	t	2025-08-13 13:44:46.608851
539	24	221	43	4	t	2025-08-13 13:45:13.031215
540	24	222	43	4	t	2025-08-13 13:45:16.642496
541	24	399	43	4	t	2025-08-13 13:45:21.846498
542	24	223	44	4	t	2025-08-13 13:45:37.591834
543	24	224	44	4	t	2025-08-13 13:45:40.794853
544	24	400	44	4	t	2025-08-13 13:45:47.246493
545	24	225	45	4	t	2025-08-13 13:45:54.802967
546	24	226	45	4	t	2025-08-13 13:45:57.905719
547	24	333	45	4	t	2025-08-13 13:46:02.349353
548	24	227	46	4	t	2025-08-13 13:46:20.610232
549	24	228	46	4	t	2025-08-13 13:46:25.65645
550	24	249	46	4	t	2025-08-13 13:48:33.647013
551	24	334	46	4	t	2025-08-13 13:50:20.62675
552	21	229	47	4	t	2025-08-14 04:27:09.938085
553	21	230	47	4	t	2025-08-14 04:27:38.483776
554	21	250	47	4	t	2025-08-14 04:29:44.9764
555	21	335	47	4	t	2025-08-14 04:31:06.582231
556	23	250	47	4	t	2025-08-14 04:55:25.087378
557	23	230	47	4	t	2025-08-14 04:56:18.513929
558	23	335	47	4	t	2025-08-14 04:56:22.10769
559	23	229	47	4	t	2025-08-14 04:56:25.0809
560	24	250	47	4	t	2025-08-14 05:39:41.038839
561	20	229	47	4	t	2025-08-14 08:07:54.98584
562	20	230	47	4	t	2025-08-14 08:07:57.944681
563	20	250	47	4	t	2025-08-14 08:09:11.667195
564	20	335	47	4	t	2025-08-14 08:09:55.617848
565	24	229	47	4	t	2025-08-15 12:55:47.996826
566	24	230	47	4	t	2025-08-15 12:55:53.154264
567	24	335	47	4	t	2025-08-15 12:55:56.843483
568	24	256	56	4	t	2025-08-15 12:59:51.656213
569	23	256	56	4	t	2025-08-16 06:08:47.57847
570	23	337	56	4	t	2025-08-16 06:09:37.13058
571	23	254	56	4	t	2025-08-16 06:09:41.047795
572	23	255	56	4	t	2025-08-16 06:09:44.444668
573	19	229	47	4	t	2025-08-17 11:37:27.710587
574	19	230	47	4	t	2025-08-17 11:37:32.458103
575	19	250	47	4	t	2025-08-17 11:38:21.781523
576	19	335	47	4	t	2025-08-17 11:38:54.61587
577	19	254	56	4	t	2025-08-17 11:39:05.048977
578	19	255	56	4	t	2025-08-17 11:39:08.449472
579	19	256	56	4	t	2025-08-17 11:39:58.005525
580	19	337	56	4	t	2025-08-17 11:40:11.758297
581	27	253	55	4	t	2025-08-17 12:01:33.747865
582	27	251	55	4	t	2025-08-17 12:01:41.462775
583	27	252	55	4	t	2025-08-17 12:01:43.812414
584	24	254	56	4	t	2025-08-17 18:07:28.424677
585	24	255	56	4	t	2025-08-17 18:07:34.002555
586	24	337	56	4	t	2025-08-17 18:08:37.615191
587	24	262	51	4	t	2025-08-17 18:22:23.363949
588	21	257	57	4	t	2025-08-18 04:26:49.098612
589	23	253	55	4	t	2025-08-18 04:27:24.516602
591	21	258	57	4	t	2025-08-18 04:59:22.764929
590	21	258	57	4	t	2025-08-18 04:59:22.763208
592	21	259	57	4	t	2025-08-18 05:01:24.279598
593	21	338	57	4	t	2025-08-18 05:02:05.986697
594	27	258	57	4	t	2025-08-18 07:38:26.104717
595	19	257	57	4	t	2025-08-18 07:43:02.208963
596	19	258	57	4	t	2025-08-18 07:43:06.166364
597	19	259	57	4	t	2025-08-18 07:44:33.376192
598	19	338	57	4	t	2025-08-18 07:45:16.165203
599	19	260	51	4	t	2025-08-18 07:45:22.933056
600	19	261	51	4	t	2025-08-18 07:45:27.183355
601	19	262	51	4	t	2025-08-18 07:46:49.262956
602	19	339	51	4	t	2025-08-18 07:49:41.77298
603	19	251	55	4	t	2025-08-18 07:49:49.218379
604	19	252	55	4	t	2025-08-18 07:49:52.900137
605	19	253	55	4	t	2025-08-18 07:51:31.405362
606	19	336	55	4	t	2025-08-18 07:51:35.269236
607	21	260	51	4	t	2025-08-18 08:02:00.675373
608	21	261	51	4	t	2025-08-18 08:02:03.750932
609	23	259	57	4	t	2025-08-18 08:05:44.820901
610	23	257	57	4	t	2025-08-18 08:06:02.580621
611	23	258	57	4	t	2025-08-18 08:06:05.401839
612	21	262	51	4	t	2025-08-18 08:08:07.489259
613	21	339	51	4	t	2025-08-18 08:08:12.217405
614	21	339	51	4	t	2025-08-18 08:08:12.218409
615	23	338	57	4	t	2025-08-18 08:08:58.248307
616	23	260	51	4	t	2025-08-18 08:35:12.388221
617	23	261	51	4	t	2025-08-18 08:35:15.82559
618	23	262	51	4	t	2025-08-18 08:36:01.087003
619	23	339	51	4	t	2025-08-18 08:36:08.819847
620	20	257	57	4	t	2025-08-18 08:40:02.451515
621	20	258	57	4	t	2025-08-18 08:40:06.948313
622	20	259	57	4	t	2025-08-18 08:41:02.911817
623	20	338	57	4	t	2025-08-18 08:41:11.20658
624	27	260	51	4	t	2025-08-18 10:00:06.812652
625	27	257	57	4	t	2025-08-18 10:00:21.404812
626	27	259	57	4	t	2025-08-18 10:00:57.531446
627	27	261	51	4	t	2025-08-18 10:01:35.291511
628	27	229	47	4	t	2025-08-18 12:27:24.239261
629	27	230	47	4	t	2025-08-18 12:27:27.841222
630	27	250	47	4	t	2025-08-18 12:28:25.056884
631	27	335	47	4	t	2025-08-18 13:30:06.704053
632	27	254	56	4	t	2025-08-18 14:06:03.912497
633	27	255	56	4	t	2025-08-18 14:06:10.268659
634	27	256	56	4	t	2025-08-18 14:07:01.974942
635	27	337	56	4	t	2025-08-18 14:11:04.713025
636	27	338	57	4	t	2025-08-18 14:13:29.895826
637	27	339	51	4	t	2025-08-18 14:24:09.768386
638	27	262	51	4	t	2025-08-18 14:25:43.005846
639	23	252	55	4	t	2025-08-19 06:01:28.555757
640	23	251	55	4	t	2025-08-19 06:01:31.483598
641	23	336	55	4	t	2025-08-19 06:01:34.322431
642	23	281	58	4	t	2025-08-19 06:05:17.292838
643	23	264	58	4	t	2025-08-19 06:06:13.016514
644	23	263	58	4	t	2025-08-19 06:06:17.299039
645	23	340	58	4	t	2025-08-19 06:09:19.213676
646	23	282	60	4	t	2025-08-19 06:11:33.664066
647	23	267	60	4	t	2025-08-19 06:14:22.324671
648	23	268	60	4	t	2025-08-19 06:14:25.669847
649	23	342	60	4	t	2025-08-19 06:14:28.804024
650	27	263	58	4	t	2025-08-19 06:21:10.621847
651	27	264	58	4	t	2025-08-19 06:25:11.466252
652	27	340	58	4	t	2025-08-19 06:55:32.544144
653	27	281	58	4	t	2025-08-19 06:57:08.715005
654	19	281	58	4	t	2025-08-19 07:02:47.856115
655	19	263	58	4	t	2025-08-19 07:03:21.965985
656	19	264	58	4	t	2025-08-19 07:03:31.327103
657	19	340	58	4	t	2025-08-19 07:03:36.287303
658	19	282	60	4	t	2025-08-19 07:07:45.152368
659	19	267	60	4	t	2025-08-19 07:10:30.074104
660	19	268	60	4	t	2025-08-19 07:10:34.621312
661	19	342	60	4	t	2025-08-19 07:10:39.397323
662	19	283	61	4	t	2025-08-19 08:48:00.154734
663	19	269	61	4	t	2025-08-19 08:48:08.371454
664	19	270	61	4	t	2025-08-19 08:48:11.901859
665	19	343	61	4	t	2025-08-19 08:48:14.841801
666	27	267	60	4	t	2025-08-19 09:18:28.947707
667	22	398	42	4	t	2025-08-19 13:57:04.894387
668	22	248	45	4	t	2025-08-19 14:01:00.784235
669	22	333	45	4	t	2025-08-19 14:01:07.020367
670	24	253	55	4	t	2025-08-20 03:56:39.429435
671	24	251	55	4	t	2025-08-20 03:57:07.875841
672	24	252	55	4	t	2025-08-20 03:57:12.343347
673	24	336	55	4	t	2025-08-20 03:57:20.501389
674	24	259	57	4	t	2025-08-20 03:59:20.846965
675	24	257	57	4	t	2025-08-20 03:59:36.116098
676	24	258	57	4	t	2025-08-20 03:59:40.99127
677	24	338	57	4	t	2025-08-20 03:59:47.528957
678	26	229	47	4	t	2025-08-20 04:01:40.209832
679	26	230	47	4	t	2025-08-20 04:01:48.23084
680	24	260	51	4	t	2025-08-20 04:02:19.064403
681	24	261	51	4	t	2025-08-20 04:02:24.402531
682	24	339	51	4	t	2025-08-20 04:02:30.317921
683	26	250	47	4	t	2025-08-20 04:05:37.301337
684	26	335	47	4	t	2025-08-20 04:11:53.457191
685	24	281	58	4	t	2025-08-20 04:13:00.507809
686	26	254	56	4	t	2025-08-20 04:14:32.256197
687	26	255	56	4	t	2025-08-20 04:14:40.993324
688	26	256	56	4	t	2025-08-20 04:17:06.132249
689	24	263	58	4	t	2025-08-20 04:18:18.804433
690	24	264	58	4	t	2025-08-20 04:18:24.739577
691	24	340	58	4	t	2025-08-20 04:18:29.385433
692	26	337	56	4	t	2025-08-20 04:18:40.271266
693	26	257	57	4	t	2025-08-20 04:21:22.372023
694	26	258	57	4	t	2025-08-20 04:21:29.338333
695	26	259	57	4	t	2025-08-20 04:24:51.343138
696	26	338	57	4	t	2025-08-20 04:28:35.72397
697	26	263	58	4	t	2025-08-20 04:30:30.822454
698	26	264	58	4	t	2025-08-20 04:30:39.802523
699	26	281	58	4	t	2025-08-20 04:35:06.291099
700	26	340	58	4	t	2025-08-20 04:36:41.150161
701	26	267	60	4	t	2025-08-20 04:37:10.531502
702	26	268	60	4	t	2025-08-20 04:37:14.326771
703	26	282	60	4	t	2025-08-20 04:41:54.714574
704	26	342	60	4	t	2025-08-20 04:42:06.969918
705	21	263	58	4	t	2025-08-20 05:32:25.867764
706	21	264	58	4	t	2025-08-20 05:32:31.563832
707	21	281	58	4	t	2025-08-20 05:36:04.380679
708	21	340	58	4	t	2025-08-20 05:36:12.166336
709	21	267	60	4	t	2025-08-20 05:36:20.238303
710	21	268	60	4	t	2025-08-20 05:36:24.990776
711	21	282	60	4	t	2025-08-20 05:38:42.820816
712	21	342	60	4	t	2025-08-20 05:38:57.281245
713	27	268	60	4	t	2025-08-20 05:40:15.884106
714	27	342	60	4	t	2025-08-20 05:53:37.945439
715	27	282	60	4	t	2025-08-20 05:55:08.615224
716	27	265	59	4	t	2025-08-20 06:02:12.880767
717	27	266	59	4	t	2025-08-20 06:06:26.792809
718	27	341	59	4	t	2025-08-20 06:22:33.622838
719	21	401	87	4	t	2025-08-20 06:24:33.766677
720	21	402	87	4	t	2025-08-20 06:25:25.700274
721	21	403	87	4	t	2025-08-20 06:28:48.891046
722	21	404	87	4	t	2025-08-20 06:29:00.916107
723	27	401	87	4	t	2025-08-20 07:23:59.577708
724	27	401	87	4	t	2025-08-20 07:23:59.578851
725	23	401	87	4	t	2025-08-20 08:15:53.032272
726	23	402	87	4	t	2025-08-20 08:15:58.037086
727	23	403	87	4	t	2025-08-20 08:16:00.959638
728	23	404	87	4	t	2025-08-20 08:16:03.577816
729	19	403	87	4	t	2025-08-21 04:19:32.789875
730	19	401	87	4	t	2025-08-21 04:20:07.001241
731	19	402	87	4	t	2025-08-21 04:20:12.338085
732	19	404	87	4	t	2025-08-21 04:20:16.042254
733	27	402	87	4	t	2025-08-21 04:53:07.225847
734	24	403	87	4	t	2025-08-22 04:24:13.075994
735	24	402	87	4	t	2025-08-22 04:26:14.331978
736	24	401	87	4	t	2025-08-22 04:26:18.561859
737	24	404	87	4	t	2025-08-22 04:26:24.816405
738	24	282	60	4	t	2025-08-22 04:28:26.321856
739	24	267	60	4	t	2025-08-22 04:30:07.655025
740	24	268	60	4	t	2025-08-22 04:30:10.559016
741	24	342	60	4	t	2025-08-22 04:30:15.271727
742	23	265	59	4	t	2025-08-22 04:40:12.625208
743	26	401	87	4	t	2025-08-22 04:46:22.898399
744	26	402	87	4	t	2025-08-22 04:46:29.30238
745	26	403	87	4	t	2025-08-22 04:49:33.239625
746	26	404	87	4	t	2025-08-22 04:49:57.453078
747	21	285	65	4	t	2025-08-22 06:07:27.409517
748	22	285	65	4	t	2025-08-22 06:11:14.589818
753	21	286	65	4	t	2025-08-22 06:52:01.316766
754	21	286	65	4	t	2025-08-22 06:52:01.315408
750	21	286	65	4	t	2025-08-22 06:52:01.317738
756	21	286	65	4	t	2025-08-22 06:52:01.316298
751	21	286	65	4	t	2025-08-22 06:52:01.316612
749	21	286	65	4	t	2025-08-22 06:52:01.317918
757	21	286	65	4	t	2025-08-22 06:52:01.324718
755	21	286	65	4	t	2025-08-22 06:52:01.318673
752	21	286	65	4	t	2025-08-22 06:52:01.319335
758	21	295	65	4	t	2025-08-22 06:54:40.396776
759	21	344	65	4	t	2025-08-22 06:54:57.753707
760	21	265	59	4	t	2025-08-22 06:55:05.993128
761	23	266	59	4	t	2025-08-22 07:21:17.990733
762	23	341	59	4	t	2025-08-22 07:21:32.54269
763	23	294	59	4	t	2025-08-22 07:24:30.458031
764	26	285	65	4	t	2025-08-22 07:25:35.032991
765	23	285	65	4	t	2025-08-22 07:27:43.917495
766	26	286	65	4	t	2025-08-22 09:54:42.330849
767	26	295	65	4	t	2025-08-22 09:56:44.248309
768	26	344	65	4	t	2025-08-22 09:56:55.601312
769	26	265	59	4	t	2025-08-22 09:57:39.17525
770	26	266	59	4	t	2025-08-22 09:57:45.660851
771	26	294	59	4	t	2025-08-22 10:00:28.623605
772	26	341	59	4	t	2025-08-22 10:00:41.816343
\.


--
-- Data for Name: lessons; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.lessons (id, title, content, content_type, module_id, "order", duration, is_required, quiz_data) FROM stdin;
5	Rules of Writing JSX in React.	https://www.youtube.com/watch?v=KjHt6C-smN0	video	2	1	30	t	\N
6	Detailed Documentation on Rules of Writing JSX in React	https://drive.google.com/file/d/1H2PBiMCkf5W2YX75kYgdQLY1BgKRw_gZ/view?usp=drive_link	pdf	2	2	\N	t	\N
8	Extra Study Material	https://www.youtube.com/watch?v=sjJeyE-nuvs&authuser=0	text	2	4	\N	t	\N
52	Assignment	{"questions":[{"id":1,"text":"What best defines a test case?","options":[{"id":1,"text":" A design document for system architecture","isCorrect":false},{"id":2,"text":" A script used to compile source code","isCorrect":false},{"id":3,"text":" A set of instructions to validate a software function","isCorrect":true},{"id":4,"text":" A template for writing code","isCorrect":false}]},{"id":2,"text":" Which one of the following is NOT a component of a test case?","options":[{"id":1,"text":"Test Steps","isCorrect":false},{"id":2,"text":"Expected Result","isCorrect":false},{"id":3,"text":"Source Code","isCorrect":true},{"id":4,"text":"Test Case ID","isCorrect":false}]},{"id":3,"text":"What is the purpose of the 'Preconditions' field in a test case?","options":[{"id":1,"text":"To log errors found during execution","isCorrect":false},{"id":2,"text":" To describe the outcome of the test","isCorrect":false},{"id":3,"text":"To define what should be true before executing the test","isCorrect":true},{"id":4,"text":"To write comments about the code","isCorrect":false}]},{"id":4,"text":"What is the benefit of using unique Test Case IDs?","options":[{"id":1,"text":"They help identify failed builds","isCorrect":false},{"id":2,"text":"They allow easy reference and traceability","isCorrect":true},{"id":3,"text":"They show performance reports","isCorrect":false},{"id":4,"text":"They store source code backups","isCorrect":false}]},{"id":5,"text":"Which type of test case is written to test with invalid inputs?","options":[{"id":1,"text":"Functional","isCorrect":false},{"id":2,"text":"Positive","isCorrect":false},{"id":3,"text":"Negative","isCorrect":true},{"id":4,"text":"Regression","isCorrect":false}]}]}	quiz	11	3	\N	t	{"questions": [{"id": 1, "text": "What best defines a test case?", "options": [{"id": 1, "text": " A design document for system architecture", "isCorrect": false}, {"id": 2, "text": " A script used to compile source code", "isCorrect": false}, {"id": 3, "text": " A set of instructions to validate a software function", "isCorrect": true}, {"id": 4, "text": " A template for writing code", "isCorrect": false}]}, {"id": 2, "text": " Which one of the following is NOT a component of a test case?", "options": [{"id": 1, "text": "Test Steps", "isCorrect": false}, {"id": 2, "text": "Expected Result", "isCorrect": false}, {"id": 3, "text": "Source Code", "isCorrect": true}, {"id": 4, "text": "Test Case ID", "isCorrect": false}]}, {"id": 3, "text": "What is the purpose of the 'Preconditions' field in a test case?", "options": [{"id": 1, "text": "To log errors found during execution", "isCorrect": false}, {"id": 2, "text": " To describe the outcome of the test", "isCorrect": false}, {"id": 3, "text": "To define what should be true before executing the test", "isCorrect": true}, {"id": 4, "text": "To write comments about the code", "isCorrect": false}]}, {"id": 4, "text": "What is the benefit of using unique Test Case IDs?", "options": [{"id": 1, "text": "They help identify failed builds", "isCorrect": false}, {"id": 2, "text": "They allow easy reference and traceability", "isCorrect": true}, {"id": 3, "text": "They show performance reports", "isCorrect": false}, {"id": 4, "text": "They store source code backups", "isCorrect": false}]}, {"id": 5, "text": "Which type of test case is written to test with invalid inputs?", "options": [{"id": 1, "text": "Functional", "isCorrect": false}, {"id": 2, "text": "Positive", "isCorrect": false}, {"id": 3, "text": "Negative", "isCorrect": true}, {"id": 4, "text": "Regression", "isCorrect": false}]}]}
80	How to write a Test Cases	https://www.youtube.com/watch?v=y7UlsbAh_pY	video	12	1	30	t	\N
81	Detailed Documentation on How to write a Test Cases	https://drive.google.com/file/d/1Lhji8ESb4Pe7UnS-XUoeOSsfB24m87Ek/view?usp=drive_link	pdf	12	2	\N	t	\N
83	Application understanding overall-1	Refer to this Video and Understand the Domain\nhttps://www.youtube.com/watch?v=3L_sLwWXbpA	video	13	1	30	t	\N
84	Application understanding overall-1-implitation	https://www.youtube.com/watch?v=3L_sLwWXbpA&list=PL2m63TEpIN_RaFB01JeAZZDWxLqlbvC-H&index=1	video	14	1	30	t	\N
472	7] Search Functionality 	Search Functionality \n\nhttps://docs.google.com/document/d/1IbiMvE0vEhBHQnynn4D9diW1dIYoQ3mh/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	98	7	\N	t	\N
398	Extra study Material	https://www.youtube.com/watch?v=8AY4WmTwxp0&list=PLSwH4ViBDl2StbfU9WTfKGruPPScYEDeo	video	42	4	30	t	\N
85	Credentials of Application Understanding 	https://docs.google.com/document/d/1O-c1LBvlbs3q3UtCnEcR0nyMyjWK5Kjt/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	14	2	\N	t	\N
473	8] Single Upload File	Single Upload File\n\nhttps://docs.google.com/document/d/1R3Ajrvmn7LhdpZI0FjI9OsblM0aLJiUA/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true\n	pdf	98	8	\N	t	\N
474	9] Sorting ASC and DESC	Sorting ASC and DESC\n\nhttps://docs.google.com/document/d/1FhsDbZYKpi4dA_wihHdHHqYGjlHnl7-x/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	98	9	\N	t	\N
399	Extra study Material	https://www.youtube.com/watch?v=yH1zCq-iaeU&list=PLdOKnrf8EcP17p05q13WXbHO5Z_JfXNpw	video	43	4	30	t	\N
285	SQL Subqueries	https://youtu.be/VmDNCkLVZis	video	65	1	30	t	\N
220	Detailed Documentations on Introductions of SQL	https://drive.google.com/file/d/1w-hwHeXrBpEBIgQLSaR_ksSXFkybRmac/view?usp=drive_link	pdf	42	2	\N	t	\N
286	Detailed Documentation on SQL Subqueries	https://drive.google.com/file/d/13ZpadOFh14MCBSzGI8cdCcftBKiMNGJc/view?usp=drive_link	pdf	65	2	\N	t	\N
287	Stored Procedure 1	https://youtu.be/FlbfX6kI2EA	video	66	1	30	t	\N
288	Detailed Documentation on Stored Procedure 1	https://drive.google.com/file/d/1pxe4eN0sAKCTHhDGqM19nWOcT_0vCFPf/view?usp=drive_link	pdf	66	2	\N	t	\N
289	 Stored Procedure 2	https://youtu.be/OnRstJvkbEc	video	67	1	30	t	\N
1	 What is JSX in React?	https://www.youtube.com/watch?v=gl7HnYlR2xI	video	1	1	30	t	\N
2	Detailed Documentation On What is JSX in React ?	https://drive.google.com/file/d/18to4Wl6igmkUF2nwZ_hku3fQDtSHWsZA/view?usp=drive_link	pdf	1	2	\N	t	\N
4	Extra Study Material	https://www.youtube.com/watch?v=OfQDqMOzTD4&authuser=0	text	1	4	\N	t	\N
47	what is User story with Example	https://youtu.be/EGkihaJCM20	video	10	1	30	t	\N
48	Detailed Documentation of what is User story with Example	https://drive.google.com/file/d/1hmRct7ZQ7fbK_IMfVi4zstDlJCgDsiCU/view?usp=drive_link	pdf	10	2	\N	t	\N
49	MCQ Assignment 	{"questions":[{"id":1,"text":" What is the primary purpose of a User Story in Agile development?","options":[{"id":1,"text":" To explain database structures","isCorrect":false},{"id":2,"text":" To describe a feature from a userΓÇÖs perspective","isCorrect":true},{"id":3,"text":" To define the  project budget","isCorrect":false},{"id":4,"text":" To write detailed technical documentation","isCorrect":false}]},{"id":2,"text":" Which of the following best represents the correct User Story  format?","options":[{"id":1,"text":" I want [action] as a [user] because [reason]","isCorrect":false},{"id":2,"text":"As a [user], I want [action], so that [reason]","isCorrect":true},{"id":3,"text":" I am a [user] who wants [benefit]","isCorrect":false},{"id":4,"text":"The user performs [action] for [goal]","isCorrect":false}]},{"id":3,"text":" What would typically be part of the ΓÇ£Acceptance CriteriaΓÇ¥ in a user  story?","options":[{"id":1,"text":" Design sketches and logos","isCorrect":false},{"id":2,"text":"The release date and version control","isCorrect":false},{"id":3,"text":"Conditions that must be met for the feature to be considered complete","isCorrect":true},{"id":4,"text":"Backend SQL queries and relationships","isCorrect":false}]},{"id":4,"text":"In the Smart KidΓÇÖz Enquiry Form story, what is a required field for  submission?","options":[{"id":1,"text":" Student hobbies","isCorrect":false},{"id":2,"text":"GuardianΓÇÖs office address","isCorrect":false},{"id":3,"text":"Class (radio button)","isCorrect":true},{"id":4,"text":"School timetable","isCorrect":false}]},{"id":5,"text":" What happens when the Enquiry Form is successfully submitted  according to the user story?","options":[{"id":1,"text":"An email is sent to the admin","isCorrect":false},{"id":2,"text":"The data is saved, and a new form is opened","isCorrect":false},{"id":3,"text":" A success message appears, the form clears, and the record is added to the top of the  list","isCorrect":true},{"id":4,"text":"A PDF is downloaded","isCorrect":false}]}]}	quiz	10	3	\N	t	{"questions": [{"id": 1, "text": " What is the primary purpose of a User Story in Agile development?", "options": [{"id": 1, "text": " To explain database structures", "isCorrect": false}, {"id": 2, "text": " To describe a feature from a userΓÇÖs perspective", "isCorrect": true}, {"id": 3, "text": " To define the  project budget", "isCorrect": false}, {"id": 4, "text": " To write detailed technical documentation", "isCorrect": false}]}, {"id": 2, "text": " Which of the following best represents the correct User Story  format?", "options": [{"id": 1, "text": " I want [action] as a [user] because [reason]", "isCorrect": false}, {"id": 2, "text": "As a [user], I want [action], so that [reason]", "isCorrect": true}, {"id": 3, "text": " I am a [user] who wants [benefit]", "isCorrect": false}, {"id": 4, "text": "The user performs [action] for [goal]", "isCorrect": false}]}, {"id": 3, "text": " What would typically be part of the ΓÇ£Acceptance CriteriaΓÇ¥ in a user  story?", "options": [{"id": 1, "text": " Design sketches and logos", "isCorrect": false}, {"id": 2, "text": "The release date and version control", "isCorrect": false}, {"id": 3, "text": "Conditions that must be met for the feature to be considered complete", "isCorrect": true}, {"id": 4, "text": "Backend SQL queries and relationships", "isCorrect": false}]}, {"id": 4, "text": "In the Smart KidΓÇÖz Enquiry Form story, what is a required field for  submission?", "options": [{"id": 1, "text": " Student hobbies", "isCorrect": false}, {"id": 2, "text": "GuardianΓÇÖs office address", "isCorrect": false}, {"id": 3, "text": "Class (radio button)", "isCorrect": true}, {"id": 4, "text": "School timetable", "isCorrect": false}]}, {"id": 5, "text": " What happens when the Enquiry Form is successfully submitted  according to the user story?", "options": [{"id": 1, "text": "An email is sent to the admin", "isCorrect": false}, {"id": 2, "text": "The data is saved, and a new form is opened", "isCorrect": false}, {"id": 3, "text": " A success message appears, the form clears, and the record is added to the top of the  list", "isCorrect": true}, {"id": 4, "text": "A PDF is downloaded", "isCorrect": false}]}]}
50	What is Test Case?	https://youtu.be/uVCQbgQuD8E	video	11	1	30	t	\N
51	Detailed Documentation on What is Test case	https://drive.google.com/file/d/1J0tYhC9c7CYu35bgpx7thrDgTZZ0vR7E/view?usp=drive_link	pdf	11	2	\N	t	\N
149	MCQ Assignment	{"questions":[{"id":1,"text":"What is the primary purpose of a test plan?","options":[{"id":1,"text":"To write test cases","isCorrect":false},{"id":2,"text":"To define coding standards","isCorrect":false},{"id":3,"text":"To outline the approach and scope of testing","isCorrect":true},{"id":4,"text":"To design UI screens","isCorrect":false}]},{"id":2,"text":" Who is generally responsible for creating a test plan?","options":[{"id":1,"text":" Developer","isCorrect":false},{"id":2,"text":" Business Analyst","isCorrect":false},{"id":3,"text":"Test Lead or QA Manager","isCorrect":true},{"id":4,"text":"Project Client","isCorrect":false}]},{"id":3,"text":"Which of the following is NOT part of a typical test plan?","options":[{"id":1,"text":" Test objectives","isCorrect":false},{"id":2,"text":"Test environment","isCorrect":false},{"id":3,"text":"Source code review","isCorrect":false},{"id":4,"text":" Source code review","isCorrect":true}]},{"id":4,"text":"What is an example of a risk in a test plan?","options":[{"id":1,"text":"App may crash on old Android devices","isCorrect":true},{"id":2,"text":"User will log in successfully","isCorrect":false},{"id":3,"text":"Developer writes unit tests","isCorrect":false},{"id":4,"text":"Testers report bugs","isCorrect":false}]},{"id":5,"text":"Which of the following is a benefit of a test plan?","options":[{"id":1,"text":" Increased UI animations","isCorrect":false},{"id":2,"text":"Better resource management","isCorrect":true},{"id":3,"text":"Unlimited testing time","isCorrect":false},{"id":4,"text":"More bugs in production","isCorrect":false}]}]}	quiz	34	3	\N	t	{"questions": [{"id": 1, "text": "What is the primary purpose of a test plan?", "options": [{"id": 1, "text": "To write test cases", "isCorrect": false}, {"id": 2, "text": "To define coding standards", "isCorrect": false}, {"id": 3, "text": "To outline the approach and scope of testing", "isCorrect": true}, {"id": 4, "text": "To design UI screens", "isCorrect": false}]}, {"id": 2, "text": " Who is generally responsible for creating a test plan?", "options": [{"id": 1, "text": " Developer", "isCorrect": false}, {"id": 2, "text": " Business Analyst", "isCorrect": false}, {"id": 3, "text": "Test Lead or QA Manager", "isCorrect": true}, {"id": 4, "text": "Project Client", "isCorrect": false}]}, {"id": 3, "text": "Which of the following is NOT part of a typical test plan?", "options": [{"id": 1, "text": " Test objectives", "isCorrect": false}, {"id": 2, "text": "Test environment", "isCorrect": false}, {"id": 3, "text": "Source code review", "isCorrect": false}, {"id": 4, "text": " Source code review", "isCorrect": true}]}, {"id": 4, "text": "What is an example of a risk in a test plan?", "options": [{"id": 1, "text": "App may crash on old Android devices", "isCorrect": true}, {"id": 2, "text": "User will log in successfully", "isCorrect": false}, {"id": 3, "text": "Developer writes unit tests", "isCorrect": false}, {"id": 4, "text": "Testers report bugs", "isCorrect": false}]}, {"id": 5, "text": "Which of the following is a benefit of a test plan?", "options": [{"id": 1, "text": " Increased UI animations", "isCorrect": false}, {"id": 2, "text": "Better resource management", "isCorrect": true}, {"id": 3, "text": "Unlimited testing time", "isCorrect": false}, {"id": 4, "text": "More bugs in production", "isCorrect": false}]}]}
254	SQL DML Command	https://youtu.be/tzz78K9lnr0	video	56	1	30	t	\N
7	MCQ Assignment 	{"questions":[{"id":1,"text":"What is the primary purpose of JSX in React?","options":[{"id":1,"text":"To define server routes in React","isCorrect":false},{"id":2,"text":" To create backend logic","isCorrect":false},{"id":3,"text":"To describe UI using HTML-like syntax within JavaScript","isCorrect":true},{"id":4,"text":"To manage Redux state","isCorrect":false}]},{"id":2,"text":"In JSX, which attribute should be used instead of class?","options":[{"id":1,"text":"classID","isCorrect":false},{"id":2,"text":"classValue","isCorrect":false},{"id":3,"text":"classList","isCorrect":false},{"id":4,"text":"className","isCorrect":true}]},{"id":3,"text":" What must all JSX components return?","options":[{"id":1,"text":"A function call","isCorrect":false},{"id":2,"text":"Only HTML","isCorrect":false},{"id":3,"text":"A single root element","isCorrect":true},{"id":4,"text":"Multiple sibling tags without a wrapper","isCorrect":false}]},{"id":4,"text":"How do you embed a JavaScript variable in JSX markup?","options":[{"id":1,"text":"$(variable)","isCorrect":false},{"id":2,"text":"{{variable}}","isCorrect":false},{"id":3,"text":" variable;","isCorrect":false},{"id":4,"text":" {variable}","isCorrect":true}]},{"id":5,"text":"Which of the following is NOT a valid rule of JSX?","options":[{"id":1,"text":" Tags must be closed","isCorrect":false},{"id":2,"text":" Attribute names should use camelCase","isCorrect":false},{"id":3,"text":" React components must be in lowercase","isCorrect":true},{"id":4,"text":" You can use fragments to group multiple elements","isCorrect":false}]}]}	quiz	2	3	\N	t	{"questions": [{"id": 1, "text": "What is the primary purpose of JSX in React?", "options": [{"id": 1, "text": "To define server routes in React", "isCorrect": false}, {"id": 2, "text": " To create backend logic", "isCorrect": false}, {"id": 3, "text": "To describe UI using HTML-like syntax within JavaScript", "isCorrect": true}, {"id": 4, "text": "To manage Redux state", "isCorrect": false}]}, {"id": 2, "text": "In JSX, which attribute should be used instead of class?", "options": [{"id": 1, "text": "classID", "isCorrect": false}, {"id": 2, "text": "classValue", "isCorrect": false}, {"id": 3, "text": "classList", "isCorrect": false}, {"id": 4, "text": "className", "isCorrect": true}]}, {"id": 3, "text": " What must all JSX components return?", "options": [{"id": 1, "text": "A function call", "isCorrect": false}, {"id": 2, "text": "Only HTML", "isCorrect": false}, {"id": 3, "text": "A single root element", "isCorrect": true}, {"id": 4, "text": "Multiple sibling tags without a wrapper", "isCorrect": false}]}, {"id": 4, "text": "How do you embed a JavaScript variable in JSX markup?", "options": [{"id": 1, "text": "$(variable)", "isCorrect": false}, {"id": 2, "text": "{{variable}}", "isCorrect": false}, {"id": 3, "text": " variable;", "isCorrect": false}, {"id": 4, "text": " {variable}", "isCorrect": true}]}, {"id": 5, "text": "Which of the following is NOT a valid rule of JSX?", "options": [{"id": 1, "text": " Tags must be closed", "isCorrect": false}, {"id": 2, "text": " Attribute names should use camelCase", "isCorrect": false}, {"id": 3, "text": " React components must be in lowercase", "isCorrect": true}, {"id": 4, "text": " You can use fragments to group multiple elements", "isCorrect": false}]}]}
9	Props in React 	https://www.youtube.com/watch?v=DkNgP8Ad2A4	video	3	1	30	t	\N
10	Detailed Documentation of Props in React	https://drive.google.com/drive/folders/1a06--OppvUR9G7Fn9mG4xM_rVvIpJlvY	pdf	3	2	\N	t	\N
12	Extra Study Material	https://www.youtube.com/watch?v=hVebY_f08V4&authuser=0	text	3	4	\N	t	\N
255	Detailed Documentation of SQL DML Command	https://drive.google.com/file/d/1nVZOVHZ9I2NUSktxFcMO3VmmT24XZQjL/view?usp=drive_link	pdf	56	2	\N	t	\N
290	Detailed Documentation on Stored Procedure 2	https://drive.google.com/file/d/10hMOzr3Xd083ThsYUupWcELzIpGZOn83/view?usp=drive_link	pdf	67	2	\N	t	\N
291	Database Restoration	https://youtu.be/-KRd7U9t8yk	video	68	1	30	t	\N
292	Detailed Documentation on Database Restoration		pdf	68	2	\N	t	\N
377	SQL Joins	https://youtu.be/3XoUuBCYqUU	video	84	1	30	t	\N
17	States in React	https://www.youtube.com/watch?v=UMhT-beDHnA	video	4	1	30	t	\N
18	Detailed Documentation of States in  React	https://drive.google.com/drive/folders/1a06--OppvUR9G7Fn9mG4xM_rVvIpJlvY	pdf	4	2	\N	t	\N
378	Detailed Documentation On SQL Joins	https://drive.google.com/file/d/1oNtowIiJLHgEWwEwoEEmOoT1-738G39z/view?usp=drive_link	pdf	84	2	\N	t	\N
100	Assignment	{"questions":[{"id":1,"text":"What is the main responsibility of a Scrum Master?","options":[{"id":1,"text":"Writing code","isCorrect":false},{"id":2,"text":"Assigning tasks","isCorrect":false},{"id":3,"text":"Enforcing the Agile process","isCorrect":true},{"id":4,"text":"Managing sales","isCorrect":false}]},{"id":2,"text":"Which Scrum artifact shows remaining work in a sprint?","options":[{"id":1,"text":"Sprint Backlog","isCorrect":false},{"id":2,"text":" Product Backlog","isCorrect":false},{"id":3,"text":"Sprint Review Notes","isCorrect":false},{"id":4,"text":"Burn Down Chart","isCorrect":true}]},{"id":3,"text":"Who prioritizes the Product Backlog?","options":[{"id":1,"text":" Scrum Master","isCorrect":false},{"id":2,"text":"Developer","isCorrect":false},{"id":3,"text":"Product Owner","isCorrect":true},{"id":4,"text":"QA Lead","isCorrect":false}]},{"id":4,"text":"What happens during Sprint Retrospective?","options":[{"id":1,"text":"New features are developed","isCorrect":false},{"id":2,"text":"Work is reviewed with stakeholders","isCorrect":false},{"id":3,"text":"Team reflects on sprint performance","isCorrect":true},{"id":4,"text":" Product is deployed","isCorrect":false}]},{"id":5,"text":"How long is the Daily Scrum meeting?","options":[{"id":1,"text":"1 hour","isCorrect":false},{"id":2,"text":"30 minutes","isCorrect":false},{"id":3,"text":" 15ΓÇô20 minutes","isCorrect":true},{"id":4,"text":"Entire morning","isCorrect":false}]}]}	quiz	19	3	\N	t	{"questions": [{"id": 1, "text": "What is the main responsibility of a Scrum Master?", "options": [{"id": 1, "text": "Writing code", "isCorrect": false}, {"id": 2, "text": "Assigning tasks", "isCorrect": false}, {"id": 3, "text": "Enforcing the Agile process", "isCorrect": true}, {"id": 4, "text": "Managing sales", "isCorrect": false}]}, {"id": 2, "text": "Which Scrum artifact shows remaining work in a sprint?", "options": [{"id": 1, "text": "Sprint Backlog", "isCorrect": false}, {"id": 2, "text": " Product Backlog", "isCorrect": false}, {"id": 3, "text": "Sprint Review Notes", "isCorrect": false}, {"id": 4, "text": "Burn Down Chart", "isCorrect": true}]}, {"id": 3, "text": "Who prioritizes the Product Backlog?", "options": [{"id": 1, "text": " Scrum Master", "isCorrect": false}, {"id": 2, "text": "Developer", "isCorrect": false}, {"id": 3, "text": "Product Owner", "isCorrect": true}, {"id": 4, "text": "QA Lead", "isCorrect": false}]}, {"id": 4, "text": "What happens during Sprint Retrospective?", "options": [{"id": 1, "text": "New features are developed", "isCorrect": false}, {"id": 2, "text": "Work is reviewed with stakeholders", "isCorrect": false}, {"id": 3, "text": "Team reflects on sprint performance", "isCorrect": true}, {"id": 4, "text": " Product is deployed", "isCorrect": false}]}, {"id": 5, "text": "How long is the Daily Scrum meeting?", "options": [{"id": 1, "text": "1 hour", "isCorrect": false}, {"id": 2, "text": "30 minutes", "isCorrect": false}, {"id": 3, "text": " 15ΓÇô20 minutes", "isCorrect": true}, {"id": 4, "text": "Entire morning", "isCorrect": false}]}]}
293	MCQ Assignment	{"questions":[{"id":2,"text":"What is the primary purpose of database restoration?  ","options":[{"id":1,"text":"Increase performance","isCorrect":false},{"id":2,"text":"Backup encryption ","isCorrect":false},{"id":3,"text":"Recover from failure or data","isCorrect":true},{"id":4,"text":" loss Improve indexing","isCorrect":false}]},{"id":5,"text":"What should be done before performing restoration on a production database? ","options":[{"id":1,"text":" Run DROP DATABASE","isCorrect":false},{"id":2,"text":" Disable user access permanently ","isCorrect":false},{"id":3,"text":"Test the restoration on a development environment","isCorrect":false},{"id":4,"text":"Reinstall the DBMS","isCorrect":true}]},{"id":6,"text":"Which of these tools is commonly used for restoring Oracle databases?","options":[{"id":1,"text":"SSMS","isCorrect":false},{"id":2,"text":"RMAN","isCorrect":true},{"id":3,"text":"MySQL CLI ","isCorrect":false},{"id":4,"text":"SQLite Studio","isCorrect":false}]},{"id":7,"text":"Which command is used in SQL Server to restore a database?","options":[{"id":1,"text":"BACKUP DATABASE","isCorrect":false},{"id":2,"text":"INSERT INTO RESTORE","isCorrect":false},{"id":3,"text":"RESTORE DATABASE","isCorrect":false},{"id":4,"text":"CREATE DATABASE","isCorrect":true}]},{"id":8,"text":"Which of the following backups is used to restore data to a specific point in time?","options":[{"id":1,"text":"Full Backup","isCorrect":false},{"id":2,"text":"Differential Backup","isCorrect":false},{"id":3,"text":"Transaction Log Backup","isCorrect":true},{"id":4,"text":"Incremental Backup","isCorrect":false}]}]}	quiz	68	3	\N	t	{"questions": [{"id": 2, "text": "What is the primary purpose of database restoration?  ", "options": [{"id": 1, "text": "Increase performance", "isCorrect": false}, {"id": 2, "text": "Backup encryption ", "isCorrect": false}, {"id": 3, "text": "Recover from failure or data", "isCorrect": true}, {"id": 4, "text": " loss Improve indexing", "isCorrect": false}]}, {"id": 5, "text": "What should be done before performing restoration on a production database? ", "options": [{"id": 1, "text": " Run DROP DATABASE", "isCorrect": false}, {"id": 2, "text": " Disable user access permanently ", "isCorrect": false}, {"id": 3, "text": "Test the restoration on a development environment", "isCorrect": false}, {"id": 4, "text": "Reinstall the DBMS", "isCorrect": true}]}, {"id": 6, "text": "Which of these tools is commonly used for restoring Oracle databases?", "options": [{"id": 1, "text": "SSMS", "isCorrect": false}, {"id": 2, "text": "RMAN", "isCorrect": true}, {"id": 3, "text": "MySQL CLI ", "isCorrect": false}, {"id": 4, "text": "SQLite Studio", "isCorrect": false}]}, {"id": 7, "text": "Which command is used in SQL Server to restore a database?", "options": [{"id": 1, "text": "BACKUP DATABASE", "isCorrect": false}, {"id": 2, "text": "INSERT INTO RESTORE", "isCorrect": false}, {"id": 3, "text": "RESTORE DATABASE", "isCorrect": false}, {"id": 4, "text": "CREATE DATABASE", "isCorrect": true}]}, {"id": 8, "text": "Which of the following backups is used to restore data to a specific point in time?", "options": [{"id": 1, "text": "Full Backup", "isCorrect": false}, {"id": 2, "text": "Differential Backup", "isCorrect": false}, {"id": 3, "text": "Transaction Log Backup", "isCorrect": true}, {"id": 4, "text": "Incremental Backup", "isCorrect": false}]}]}
3	MCQ Assigmnet	{"questions":[{"id":1,"text":"What does JSX stand for in React?","options":[{"id":1,"text":"Java Syntax XML","isCorrect":false},{"id":2,"text":"JavaScript XML ","isCorrect":true},{"id":3,"text":"Java Simple XML","isCorrect":false},{"id":4,"text":"JSON Syntax Extension","isCorrect":false}]},{"id":2,"text":"Which attribute is used in JSX instead of class?","options":[{"id":1,"text":"classID","isCorrect":false},{"id":2,"text":"cssClass","isCorrect":false},{"id":3,"text":"className","isCorrect":true},{"id":4,"text":"htmlClass","isCorrect":false}]},{"id":3,"text":"Which of the following is NOT true about JSX?","options":[{"id":1,"text":"JSX helps you write HTML in JavaScript","isCorrect":false},{"id":2,"text":"JSX is a template engine","isCorrect":false},{"id":3,"text":"JSX code needs to be compiled","isCorrect":false},{"id":4,"text":"JSX can include JavaScript expressions inside {} ","isCorrect":true}]},{"id":4,"text":"What is the correct JSX syntax for a self-closing tag?","options":[{"id":1,"text":"<br>","isCorrect":false},{"id":2,"text":" <br />","isCorrect":true},{"id":3,"text":"<br/>","isCorrect":false},{"id":4,"text":"<br >","isCorrect":false}]},{"id":5,"text":"What does this JSX code compile into? <h1>Hello</h1>","options":[{"id":1,"text":"HTML element","isCorrect":false},{"id":2,"text":"A string","isCorrect":false},{"id":3,"text":"React.createElement('h1', null, 'Hello')","isCorrect":true},{"id":4,"text":"None of the above","isCorrect":false}]}]}	quiz	1	3	\N	t	{"questions": [{"id": 1, "text": "What does JSX stand for in React?", "options": [{"id": 1, "text": "Java Syntax XML", "isCorrect": false}, {"id": 2, "text": "JavaScript XML ", "isCorrect": true}, {"id": 3, "text": "Java Simple XML", "isCorrect": false}, {"id": 4, "text": "JSON Syntax Extension", "isCorrect": false}]}, {"id": 2, "text": "Which attribute is used in JSX instead of class?", "options": [{"id": 1, "text": "classID", "isCorrect": false}, {"id": 2, "text": "cssClass", "isCorrect": false}, {"id": 3, "text": "className", "isCorrect": true}, {"id": 4, "text": "htmlClass", "isCorrect": false}]}, {"id": 3, "text": "Which of the following is NOT true about JSX?", "options": [{"id": 1, "text": "JSX helps you write HTML in JavaScript", "isCorrect": false}, {"id": 2, "text": "JSX is a template engine", "isCorrect": false}, {"id": 3, "text": "JSX code needs to be compiled", "isCorrect": false}, {"id": 4, "text": "JSX can include JavaScript expressions inside {} ", "isCorrect": true}]}, {"id": 4, "text": "What is the correct JSX syntax for a self-closing tag?", "options": [{"id": 1, "text": "<br>", "isCorrect": false}, {"id": 2, "text": " <br />", "isCorrect": true}, {"id": 3, "text": "<br/>", "isCorrect": false}, {"id": 4, "text": "<br >", "isCorrect": false}]}, {"id": 5, "text": "What does this JSX code compile into? <h1>Hello</h1>", "options": [{"id": 1, "text": "HTML element", "isCorrect": false}, {"id": 2, "text": "A string", "isCorrect": false}, {"id": 3, "text": "React.createElement('h1', null, 'Hello')", "isCorrect": true}, {"id": 4, "text": "None of the above", "isCorrect": false}]}]}
258	Detailed Documentation on SQL DQL Command	https://drive.google.com/file/d/1ILZ65or-TUFTqiDV-iI9W3LTptodrlvc/view?usp=drive_link	pdf	57	2	\N	t	\N
260	SQL TCL Command	https://youtu.be/0mn9WqYDoUA	video	51	1	30	t	\N
261	Detailed Documentation of SQL TCL Command	https://drive.google.com/file/d/1p1-54AHJf1fYrs7LxjpIBqoopXEGf5AF/view?usp=drive_link	pdf	51	2	\N	t	\N
26	Detailed Documentation of What is Agile?	https://drive.google.com/file/d/1bWrHAXpAP28yHGz-Ar8t7jJThgAHcFPH/view?usp=drive_link	pdf	6	2	\N	t	\N
379	MCQ Assignment	{"questions":[{"id":1,"text":"What does an INNER JOIN return?","options":[{"id":1,"text":"All rows from the left table only","isCorrect":false},{"id":2,"text":"All rows from the right table only","isCorrect":false},{"id":3,"text":" Only rows with matching values in both tables","isCorrect":true},{"id":4,"text":" All rows from both tables, matched and unmatched","isCorrect":false}]},{"id":2,"text":"In a LEFT JOIN, what is returned when there is no match in the right table?","options":[{"id":1,"text":"No data","isCorrect":false},{"id":2,"text":" The row is excluded","isCorrect":false},{"id":3,"text":"A syntax error","isCorrect":false},{"id":4,"text":"NULL values are returned for the right table columns","isCorrect":true}]},{"id":3,"text":"Which JOIN combines all rows from both tables and fills unmatched fields with NULLs?","options":[{"id":1,"text":" INNER JOIN","isCorrect":false},{"id":2,"text":" LEFT JOIN","isCorrect":false},{"id":3,"text":"RIGHT JOIN","isCorrect":false},{"id":4,"text":"FULL OUTER JOIN","isCorrect":true}]},{"id":4,"text":"What does a CROSS JOIN do?","options":[{"id":1,"text":"Matches rows using a primary and foreign key","isCorrect":false},{"id":2,"text":"Returns only matching records","isCorrect":false},{"id":3,"text":"Returns every combination of rows from both tables","isCorrect":true},{"id":4,"text":"Joins a table to itself","isCorrect":false}]},{"id":5,"text":"Which JOIN is used to relate rows within the same table, like employee-manager relationships?","options":[{"id":1,"text":" RIGHT JOIN","isCorrect":false},{"id":2,"text":"CROSS JOIN","isCorrect":false},{"id":3,"text":"SELF JOIN","isCorrect":true},{"id":4,"text":" INNER JOIN","isCorrect":false}]}]}	quiz	84	3	\N	t	{"questions": [{"id": 1, "text": "What does an INNER JOIN return?", "options": [{"id": 1, "text": "All rows from the left table only", "isCorrect": false}, {"id": 2, "text": "All rows from the right table only", "isCorrect": false}, {"id": 3, "text": " Only rows with matching values in both tables", "isCorrect": true}, {"id": 4, "text": " All rows from both tables, matched and unmatched", "isCorrect": false}]}, {"id": 2, "text": "In a LEFT JOIN, what is returned when there is no match in the right table?", "options": [{"id": 1, "text": "No data", "isCorrect": false}, {"id": 2, "text": " The row is excluded", "isCorrect": false}, {"id": 3, "text": "A syntax error", "isCorrect": false}, {"id": 4, "text": "NULL values are returned for the right table columns", "isCorrect": true}]}, {"id": 3, "text": "Which JOIN combines all rows from both tables and fills unmatched fields with NULLs?", "options": [{"id": 1, "text": " INNER JOIN", "isCorrect": false}, {"id": 2, "text": " LEFT JOIN", "isCorrect": false}, {"id": 3, "text": "RIGHT JOIN", "isCorrect": false}, {"id": 4, "text": "FULL OUTER JOIN", "isCorrect": true}]}, {"id": 4, "text": "What does a CROSS JOIN do?", "options": [{"id": 1, "text": "Matches rows using a primary and foreign key", "isCorrect": false}, {"id": 2, "text": "Returns only matching records", "isCorrect": false}, {"id": 3, "text": "Returns every combination of rows from both tables", "isCorrect": true}, {"id": 4, "text": "Joins a table to itself", "isCorrect": false}]}, {"id": 5, "text": "Which JOIN is used to relate rows within the same table, like employee-manager relationships?", "options": [{"id": 1, "text": " RIGHT JOIN", "isCorrect": false}, {"id": 2, "text": "CROSS JOIN", "isCorrect": false}, {"id": 3, "text": "SELF JOIN", "isCorrect": true}, {"id": 4, "text": " INNER JOIN", "isCorrect": false}]}]}
380	Extra Study Material		video	84	4	30	t	\N
20	Extra Study Material	https://www.youtube.com/watch?v=4MkBPTfwP60&authuser=0	text	4	4	\N	t	\N
21	Components in React	https://www.youtube.com/watch?v=_XbHaxs7O1o	video	5	1	30	t	\N
22	Detailed Documentations of Components	https://drive.google.com/drive/folders/1a06--OppvUR9G7Fn9mG4xM_rVvIpJlvY	pdf	5	2	\N	t	\N
24	Extra study material	Components :-\nhttps://www.youtube.com/watch?v=Y2hgEGPzTZY&authuser=0\n\nFunctional Components :-\nhttps://www.youtube.com/watch?v=Cla1WwguArA&authuser=0\n\nClass Components :-\nhttps://www.youtube.com/watch?v=lnV34uLEzis&authuser=0	text	5	4	\N	t	\N
411	Instollation vedio	https://youtube.com/shorts/H6ljdhXlddI?feature=share	video	89	1	30	t	\N
412	Instollation Document of VS Code	https://drive.google.com/file/d/1pNXXaE6peMWVeUdllmQJurSov_vOL0Iw/view?usp=drive_link	pdf	89	2	\N	t	\N
257	SQL DQL Command	https://www.youtube.com/watch?v=S2i8CDb8KVw	video	57	1	30	t	\N
88	For Analysis Refer this Userstory	https://drive.google.com/file/d/1o39_yXtmm2ZjFQp-M0UV2X5TaewSYCQR/view?usp=drive_link	pdf	15	1	\N	t	\N
89	Browser the Given Application and Write the user story for Holiday Page	https://docs.google.com/document/d/1O-c1LBvlbs3q3UtCnEcR0nyMyjWK5Kjt/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	15	2	\N	t	\N
117	Types of Testing (White Box & Black Box Testing)	https://youtu.be/mPTRFlISvgw	video	28	1	30	t	\N
118	Types of Testing (White Box & Black Box Testing)	https://drive.google.com/file/d/1BB0rTZxWCAV5vjp5zijpxQxGX2XeizsE/view?usp=drive_link	pdf	28	2	\N	t	\N
119	 Types of Software Testing (Functional & Non- Functional Testing)	https://youtu.be/yeZ2TvdoAws	video	29	1	30	t	\N
101	Introduction of Testing	https://www.youtube.com/watch?v=n5n6q0RqhAg	video	20	1	30	t	\N
102	Detailed Document of Introduction of Testing	https://drive.google.com/file/d/16BcKBLU8h1m7bjA-VwEw5cVf2gYNgcFJ/view?usp=drive_link	pdf	20	2	\N	t	\N
103	Types of Testing (White Box & Black Box Testing)	https://youtu.be/mPTRFlISvgw	video	21	1	30	t	\N
104	Types of Testing (White Box & Black Box Testing)	https://drive.google.com/file/d/1BB0rTZxWCAV5vjp5zijpxQxGX2XeizsE/view?usp=drive_link	pdf	21	2	\N	t	\N
105	 Types of Software Testing (Functional & Non- Functional Testing)	https://youtu.be/yeZ2TvdoAws	video	22	1	30	t	\N
106	Types of Software Testing (Functional & Non- Functional Testing)	https://drive.google.com/file/d/1Druqaq61b9of8r3_GzADHN5dXKfnVoZw/view?usp=drive_link	pdf	22	2	\N	t	\N
107	Testing Phases	https://youtu.be/MsB9iof-UJY	video	23	1	30	t	\N
108	Testing Phases	https://drive.google.com/file/d/16wpHyXRQGSGqVBi7RTNYLCMxkbpwyjs2/view?usp=drive_link	pdf	23	2	\N	t	\N
109	SDLC vs STLC in Testing	https://youtu.be/fBCcKNNIRm8	video	24	1	30	t	\N
110	SDLC vs STLC in Testing	https://drive.google.com/file/d/1oQdBFfWOqR9YIn3yU1dGO40915p1xRWR/view?usp=drive_link	pdf	24	2	\N	t	\N
111	QA Vs QC in Testing	https://youtu.be/mgXBwPT3d8k	video	25	1	30	t	\N
112	QA Vs QC in Testing	https://drive.google.com/file/d/1qVmV6M5usulnXESsZ9xO7DwsOyr8VzZ1/view?usp=drive_link	pdf	25	2	\N	t	\N
113	Testcases in Testing	https://youtu.be/B4RV5ttEwmA	video	26	1	30	t	\N
114	Testcases in Testing	https://drive.google.com/file/d/15D3bwGswMHYflyHyoolvwqyr1S-BxJdI/view?usp=drive_link	pdf	26	2	\N	t	\N
38	What is Sprint Planning	https://youtu.be/J9G6thdgOIw	video	7	1	30	t	\N
39	Detailed  Documentation of What is Sprint Planning	https://drive.google.com/file/d/1mb7Ou-R1KVZ9sUmI_hvoRxl4l4jvUCWg/view?usp=drive_link	pdf	7	2	\N	t	\N
208	Detailed Documentations for Installations	Installations of SSMS\nhttps://drive.google.com/file/d/1qCl45rjIVggolZtSQ1ulMvgcO8wdnHt2/view?usp=drive_link\n\nInstallations of Postman & Visual Studio\nhttps://drive.google.com/file/d/1Z3y-XTVnZB3vv_e9FMkFYVfEwG3Kt31R/view?usp=drive_link\n\n\ninstallations of VS Code\n\nhttps://drive.google.com/file/d/1pNXXaE6peMWVeUdllmQJurSov_vOL0Iw/view?usp=drive_link	pdf	41	1	\N	t	\N
41	Agile Values and Principles	https://www.youtube.com/watch?v=WNAiiFaIr5M	video	8	1	30	t	\N
42	Detailed Documentation of Agile Values and Principles	https://drive.google.com/file/d/1qCCWvoM_tBw10gnRFJ6eirYc-PVEb0MN/view?usp=drive_link	pdf	8	2	\N	t	\N
120	Types of Software Testing (Functional & Non- Functional Testing)	https://drive.google.com/file/d/1Druqaq61b9of8r3_GzADHN5dXKfnVoZw/view?usp=drive_link	pdf	29	2	\N	t	\N
46	MCQ Assignment 	{"questions":[{"id":1,"text":"What is the first phase of SDLC?","options":[{"id":1,"text":"Design","isCorrect":false},{"id":2,"text":" Planning","isCorrect":false},{"id":3,"text":" Requirement Gathering & Analysis","isCorrect":true},{"id":4,"text":"Testing","isCorrect":false}]},{"id":2,"text":" What is the main purpose of the Testing phase?","options":[{"id":1,"text":"To write code","isCorrect":false},{"id":2,"text":" To gather requirements","isCorrect":false},{"id":3,"text":" To identify and fix bugs","isCorrect":true},{"id":4,"text":"To design UI","isCorrect":false}]},{"id":3,"text":"Which SDLC model is known for being flexible and iterative?","options":[{"id":1,"text":" Waterfall","isCorrect":false},{"id":2,"text":"Agile","isCorrect":true},{"id":3,"text":" V-Model","isCorrect":false},{"id":4,"text":"Spiral","isCorrect":false}]},{"id":4,"text":"What is a deliverable of the Design phase?","options":[{"id":1,"text":" Bug report","isCorrect":false},{"id":2,"text":"Software requirement document","isCorrect":false},{"id":3,"text":" Database schema","isCorrect":true},{"id":4,"text":"User feedback","isCorrect":false}]},{"id":5,"text":"What happens in the Maintenance phase?","options":[{"id":1,"text":" Planning new features","isCorrect":false},{"id":2,"text":" Writing test cases","isCorrect":false},{"id":3,"text":"Fixing bugs and updating the software","isCorrect":true},{"id":4,"text":" Coding the initial product","isCorrect":false}]}]}	quiz	9	3	\N	t	{"questions": [{"id": 1, "text": "What is the first phase of SDLC?", "options": [{"id": 1, "text": "Design", "isCorrect": false}, {"id": 2, "text": " Planning", "isCorrect": false}, {"id": 3, "text": " Requirement Gathering & Analysis", "isCorrect": true}, {"id": 4, "text": "Testing", "isCorrect": false}]}, {"id": 2, "text": " What is the main purpose of the Testing phase?", "options": [{"id": 1, "text": "To write code", "isCorrect": false}, {"id": 2, "text": " To gather requirements", "isCorrect": false}, {"id": 3, "text": " To identify and fix bugs", "isCorrect": true}, {"id": 4, "text": "To design UI", "isCorrect": false}]}, {"id": 3, "text": "Which SDLC model is known for being flexible and iterative?", "options": [{"id": 1, "text": " Waterfall", "isCorrect": false}, {"id": 2, "text": "Agile", "isCorrect": true}, {"id": 3, "text": " V-Model", "isCorrect": false}, {"id": 4, "text": "Spiral", "isCorrect": false}]}, {"id": 4, "text": "What is a deliverable of the Design phase?", "options": [{"id": 1, "text": " Bug report", "isCorrect": false}, {"id": 2, "text": "Software requirement document", "isCorrect": false}, {"id": 3, "text": " Database schema", "isCorrect": true}, {"id": 4, "text": "User feedback", "isCorrect": false}]}, {"id": 5, "text": "What happens in the Maintenance phase?", "options": [{"id": 1, "text": " Planning new features", "isCorrect": false}, {"id": 2, "text": " Writing test cases", "isCorrect": false}, {"id": 3, "text": "Fixing bugs and updating the software", "isCorrect": true}, {"id": 4, "text": " Coding the initial product", "isCorrect": false}]}]}
475	MCQ Assignment	{"questions":[{"id":1,"text":" Q1. What does useState return?","options":[{"id":1,"text":" A. An object with state and update function","isCorrect":false},{"id":2,"text":" B. A single value","isCorrect":false},{"id":3,"text":"  C. An array with current state and a setter function","isCorrect":true},{"id":4,"text":" D. A Promise","isCorrect":false}]},{"id":2,"text":" Q2. What is the correct way to initialize a counter with useState?","options":[{"id":1,"text":" A. let count = useState(0);","isCorrect":false},{"id":2,"text":"B. const [count, setCount] = useState(0);","isCorrect":true},{"id":3,"text":"C. useState(count = 0);","isCorrect":false},{"id":4,"text":" D. useState => count(0)","isCorrect":false}]},{"id":3,"text":"Q3. Why shouldnΓÇÖt you modify the state variable directly?","options":[{"id":1,"text":"A. React crashes","isCorrect":false},{"id":2,"text":"  B. React won't re-render the component","isCorrect":true},{"id":3,"text":"C. The state becomes readonly","isCorrect":false},{"id":4,"text":" D. You can, it doesnΓÇÖt matter","isCorrect":false}]},{"id":4,"text":" Q4. How do you handle updates based on previous state value?","options":[{"id":1,"text":"A. setCount(count + 1);","isCorrect":false},{"id":2,"text":"  B. setCount(prev => prev + 1);","isCorrect":true},{"id":3,"text":"C. setCount = count + 1;","isCorrect":false},{"id":4,"text":" D. update(count++);","isCorrect":false}]}]}	quiz	90	4	\N	t	{"questions": [{"id": 1, "text": " Q1. What does useState return?", "options": [{"id": 1, "text": " A. An object with state and update function", "isCorrect": false}, {"id": 2, "text": " B. A single value", "isCorrect": false}, {"id": 3, "text": "  C. An array with current state and a setter function", "isCorrect": true}, {"id": 4, "text": " D. A Promise", "isCorrect": false}]}, {"id": 2, "text": " Q2. What is the correct way to initialize a counter with useState?", "options": [{"id": 1, "text": " A. let count = useState(0);", "isCorrect": false}, {"id": 2, "text": "B. const [count, setCount] = useState(0);", "isCorrect": true}, {"id": 3, "text": "C. useState(count = 0);", "isCorrect": false}, {"id": 4, "text": " D. useState => count(0)", "isCorrect": false}]}, {"id": 3, "text": "Q3. Why shouldnΓÇÖt you modify the state variable directly?", "options": [{"id": 1, "text": "A. React crashes", "isCorrect": false}, {"id": 2, "text": "  B. React won't re-render the component", "isCorrect": true}, {"id": 3, "text": "C. The state becomes readonly", "isCorrect": false}, {"id": 4, "text": " D. You can, it doesnΓÇÖt matter", "isCorrect": false}]}, {"id": 4, "text": " Q4. How do you handle updates based on previous state value?", "options": [{"id": 1, "text": "A. setCount(count + 1);", "isCorrect": false}, {"id": 2, "text": "  B. setCount(prev => prev + 1);", "isCorrect": true}, {"id": 3, "text": "C. setCount = count + 1;", "isCorrect": false}, {"id": 4, "text": " D. update(count++);", "isCorrect": false}]}]}
121	Testing Phases	https://youtu.be/MsB9iof-UJY	video	30	1	30	t	\N
122	Testing Phases	https://drive.google.com/file/d/16wpHyXRQGSGqVBi7RTNYLCMxkbpwyjs2/view?usp=drive_link	pdf	30	2	\N	t	\N
123	SDLC vs STLC in Testing	https://youtu.be/fBCcKNNIRm8	video	31	1	30	t	\N
124	SDLC vs STLC in Testing	https://drive.google.com/file/d/1oQdBFfWOqR9YIn3yU1dGO40915p1xRWR/view?usp=drive_link	pdf	31	2	\N	t	\N
125	QA Vs QC in Testing	https://youtu.be/mgXBwPT3d8k	video	32	1	30	t	\N
128	Testcases in Testing	https://drive.google.com/file/d/15D3bwGswMHYflyHyoolvwqyr1S-BxJdI/view?usp=drive_link	pdf	33	2	\N	t	\N
148	MCQ Assignment	{"questions":[{"id":1,"text":" What is the main purpose of a test case?","options":[{"id":1,"text":"To develop the software","isCorrect":false},{"id":2,"text":"To define UI elements","isCorrect":false},{"id":3,"text":" To verify software functionality","isCorrect":true},{"id":4,"text":"architecture","isCorrect":false}]},{"id":2,"text":"Which of the following is part of a test case format?","options":[{"id":1,"text":" Font size","isCorrect":false},{"id":2,"text":" Test Scenario","isCorrect":true},{"id":3,"text":"Developer name","isCorrect":false},{"id":4,"text":"Code language","isCorrect":false}]},{"id":3,"text":"What does a ΓÇ£Negative Test CaseΓÇ¥ do?","options":[{"id":1,"text":"Tests only valid inputs","isCorrect":false},{"id":2,"text":" Tests invalid or wrong inputs","isCorrect":true},{"id":3,"text":" Tests performance","isCorrect":false},{"id":4,"text":"Deletes data","isCorrect":false}]},{"id":4,"text":"What is the benefit of using test cases?","options":[{"id":1,"text":" To speed up coding","isCorrect":false},{"id":2,"text":" To avoid testing","isCorrect":false},{"id":3,"text":" To ensure test coverage","isCorrect":true},{"id":4,"text":" To remove UI bugs only","isCorrect":false}]},{"id":5,"text":" Which is NOT a valid type of test case?","options":[{"id":1,"text":" Functional","isCorrect":false},{"id":2,"text":" Logical","isCorrect":true},{"id":3,"text":" UI","isCorrect":false},{"id":4,"text":" Performance","isCorrect":false}]}]}	quiz	33	3	\N	t	{"questions": [{"id": 1, "text": " What is the main purpose of a test case?", "options": [{"id": 1, "text": "To develop the software", "isCorrect": false}, {"id": 2, "text": "To define UI elements", "isCorrect": false}, {"id": 3, "text": " To verify software functionality", "isCorrect": true}, {"id": 4, "text": "architecture", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is part of a test case format?", "options": [{"id": 1, "text": " Font size", "isCorrect": false}, {"id": 2, "text": " Test Scenario", "isCorrect": true}, {"id": 3, "text": "Developer name", "isCorrect": false}, {"id": 4, "text": "Code language", "isCorrect": false}]}, {"id": 3, "text": "What does a ΓÇ£Negative Test CaseΓÇ¥ do?", "options": [{"id": 1, "text": "Tests only valid inputs", "isCorrect": false}, {"id": 2, "text": " Tests invalid or wrong inputs", "isCorrect": true}, {"id": 3, "text": " Tests performance", "isCorrect": false}, {"id": 4, "text": "Deletes data", "isCorrect": false}]}, {"id": 4, "text": "What is the benefit of using test cases?", "options": [{"id": 1, "text": " To speed up coding", "isCorrect": false}, {"id": 2, "text": " To avoid testing", "isCorrect": false}, {"id": 3, "text": " To ensure test coverage", "isCorrect": true}, {"id": 4, "text": " To remove UI bugs only", "isCorrect": false}]}, {"id": 5, "text": " Which is NOT a valid type of test case?", "options": [{"id": 1, "text": " Functional", "isCorrect": false}, {"id": 2, "text": " Logical", "isCorrect": true}, {"id": 3, "text": " UI", "isCorrect": false}, {"id": 4, "text": " Performance", "isCorrect": false}]}]}
126	QA Vs QC in Testing	https://drive.google.com/file/d/1qVmV6M5usulnXESsZ9xO7DwsOyr8VzZ1/view?usp=drive_link	pdf	32	2	\N	t	\N
25	What is Agile?	https://youtu.be/kFhXZC0UECA	video	6	1	30	t	\N
44	SDLC(Software Development Life Cycle)	https://www.youtube.com/watch?v=5AhwSbjRJuA	video	9	1	30	t	\N
45	Detailed Documentation On SDLC(Software Development Life Cycle)	https://drive.google.com/file/d/1JdEZmM0HhqW5ziTsGi5mwp0iI0BGj6L0/view?usp=drive_link	pdf	9	2	\N	t	\N
127	Testcases in Testing	https://youtu.be/B4RV5ttEwmA	video	33	1	30	t	\N
152	Overall Application Understanding	Video link for Understanding Application \n\nhttps://youtu.be/i8716frm5nM	video	35	2	30	t	\N
201	Root cause analysis	https://youtu.be/NPWuASiCb9w	video	39	1	30	t	\N
202	Root cause analysis	https://drive.google.com/file/d/1VAHS4WzUGFXvrMdPi5SIROklwf4YRDLG/view?usp=drive_link	pdf	39	2	\N	t	\N
219	Introductions of SQL	https://youtu.be/T6h-EdBDw6Q	video	42	1	30	t	\N
221	 Database Basics in SQL	https://youtu.be/HchGUxNqRdw	video	43	1	30	t	\N
229	SQL DDL Commands	https://youtu.be/cG6mAgNJnec	video	47	1	30	t	\N
230	Detailed Documentation on SQL DDL Commands	https://drive.google.com/file/d/1vp1Ajp7yIY93zTvHUoYe1MUb19QeWYTR/view?usp=drive_link	pdf	47	2	\N	t	\N
295	MCQ Assignment	{"questions":[{"id":1,"text":"What does a scalar subquery return?","options":[{"id":1,"text":"Multiple rows","isCorrect":false},{"id":2,"text":"A virtual table","isCorrect":false},{"id":3,"text":" One row and one column ","isCorrect":true},{"id":4,"text":"Aggregated groups","isCorrect":false}]},{"id":2,"text":"Which subquery type depends on data from the outer query?","options":[{"id":1,"text":"Scalar subquery","isCorrect":false},{"id":2,"text":"Derived subquery","isCorrect":false},{"id":3,"text":"Correlated subquery","isCorrect":true},{"id":4,"text":"Recursive subquery","isCorrect":false}]},{"id":3,"text":"Where can subqueries be used in SQL?","options":[{"id":1,"text":"SELECT only","isCorrect":false},{"id":2,"text":"FROM only","isCorrect":false},{"id":3,"text":" WHERE and HAVING only","isCorrect":false},{"id":4,"text":"SELECT, FROM, WHERE, HAVING","isCorrect":true}]},{"id":4,"text":"What is required when using a subquery in the FROM clause?","options":[{"id":1,"text":" It must be filtered","isCorrect":false},{"id":2,"text":" It must return multiple rows","isCorrect":false},{"id":3,"text":" It must be given an alias","isCorrect":true},{"id":4,"text":" It must be scalar","isCorrect":false}]},{"id":5,"text":" In which clause are subqueries used to filter aggregated groups?","options":[{"id":1,"text":"SELECT","isCorrect":false},{"id":2,"text":"WHERE","isCorrect":false},{"id":3,"text":"HAVING ","isCorrect":true},{"id":4,"text":" FROM","isCorrect":false}]}]}	quiz	65	3	\N	t	{"questions": [{"id": 1, "text": "What does a scalar subquery return?", "options": [{"id": 1, "text": "Multiple rows", "isCorrect": false}, {"id": 2, "text": "A virtual table", "isCorrect": false}, {"id": 3, "text": " One row and one column ", "isCorrect": true}, {"id": 4, "text": "Aggregated groups", "isCorrect": false}]}, {"id": 2, "text": "Which subquery type depends on data from the outer query?", "options": [{"id": 1, "text": "Scalar subquery", "isCorrect": false}, {"id": 2, "text": "Derived subquery", "isCorrect": false}, {"id": 3, "text": "Correlated subquery", "isCorrect": true}, {"id": 4, "text": "Recursive subquery", "isCorrect": false}]}, {"id": 3, "text": "Where can subqueries be used in SQL?", "options": [{"id": 1, "text": "SELECT only", "isCorrect": false}, {"id": 2, "text": "FROM only", "isCorrect": false}, {"id": 3, "text": " WHERE and HAVING only", "isCorrect": false}, {"id": 4, "text": "SELECT, FROM, WHERE, HAVING", "isCorrect": true}]}, {"id": 4, "text": "What is required when using a subquery in the FROM clause?", "options": [{"id": 1, "text": " It must be filtered", "isCorrect": false}, {"id": 2, "text": " It must return multiple rows", "isCorrect": false}, {"id": 3, "text": " It must be given an alias", "isCorrect": true}, {"id": 4, "text": " It must be scalar", "isCorrect": false}]}, {"id": 5, "text": " In which clause are subqueries used to filter aggregated groups?", "options": [{"id": 1, "text": "SELECT", "isCorrect": false}, {"id": 2, "text": "WHERE", "isCorrect": false}, {"id": 3, "text": "HAVING ", "isCorrect": true}, {"id": 4, "text": " FROM", "isCorrect": false}]}]}
222	Detailed Documentations on Database Basics in SQL	https://drive.google.com/file/d/1u5T9NoWY0WlzTcYHDIcIk8Misj-4LBFU/view?usp=drive_link	pdf	43	2	\N	t	\N
223	Client and server architecture in SQL	https://youtube.com/shorts/HwBLKvA-usQ?feature=share	video	44	1	30	t	\N
224	Detailed Documentations on Client and server architecture in SQL	https://drive.google.com/file/d/1-8Su3Ky-urt-ayUmijPbwh7E9Q2nA7Gs/view?usp=drive_link	pdf	44	2	\N	t	\N
203	MCQ Assignment	{"questions":[{"id":1,"text":"What is the primary goal of Root Cause Analysis in testing?","options":[{"id":1,"text":"To identify the tester responsible","isCorrect":false},{"id":2,"text":"To report more bugs","isCorrect":false},{"id":3,"text":"To fix the defect's symptoms","isCorrect":false},{"id":4,"text":"To identify the origin of a defect","isCorrect":true}]},{"id":2,"text":"Which technique is commonly used in RCA?","options":[{"id":1,"text":"Pair Programming","isCorrect":false},{"id":2,"text":"5 Whys","isCorrect":true},{"id":3,"text":"Agile Manifesto","isCorrect":false},{"id":4,"text":"DevOps Pipeline","isCorrect":false}]},{"id":3,"text":"When should you perform Root Cause Analysis?","options":[{"id":1,"text":" For spelling errors","isCorrect":false},{"id":2,"text":"Only during unit testing","isCorrect":false},{"id":3,"text":"When critical or recurring bugs appear","isCorrect":true},{"id":4,"text":"After every build","isCorrect":false}]},{"id":4,"text":"In the 5 Whys technique, the objective is to:","options":[{"id":1,"text":"Blame the developer","isCorrect":false},{"id":2,"text":"Find five bugs","isCorrect":false},{"id":3,"text":"Ask why repeatedly to find the root cause","isCorrect":true},{"id":4,"text":"Create five test cases","isCorrect":false}]},{"id":5,"text":"Which of the following is not a benefit of RCA?","options":[{"id":1,"text":"Preventing future bugs","isCorrect":false},{"id":2,"text":" Improving product quality","isCorrect":false},{"id":3,"text":"Increasing bug count","isCorrect":true},{"id":4,"text":"Saving time","isCorrect":false}]}]}	quiz	39	3	\N	t	{"questions": [{"id": 1, "text": "What is the primary goal of Root Cause Analysis in testing?", "options": [{"id": 1, "text": "To identify the tester responsible", "isCorrect": false}, {"id": 2, "text": "To report more bugs", "isCorrect": false}, {"id": 3, "text": "To fix the defect's symptoms", "isCorrect": false}, {"id": 4, "text": "To identify the origin of a defect", "isCorrect": true}]}, {"id": 2, "text": "Which technique is commonly used in RCA?", "options": [{"id": 1, "text": "Pair Programming", "isCorrect": false}, {"id": 2, "text": "5 Whys", "isCorrect": true}, {"id": 3, "text": "Agile Manifesto", "isCorrect": false}, {"id": 4, "text": "DevOps Pipeline", "isCorrect": false}]}, {"id": 3, "text": "When should you perform Root Cause Analysis?", "options": [{"id": 1, "text": " For spelling errors", "isCorrect": false}, {"id": 2, "text": "Only during unit testing", "isCorrect": false}, {"id": 3, "text": "When critical or recurring bugs appear", "isCorrect": true}, {"id": 4, "text": "After every build", "isCorrect": false}]}, {"id": 4, "text": "In the 5 Whys technique, the objective is to:", "options": [{"id": 1, "text": "Blame the developer", "isCorrect": false}, {"id": 2, "text": "Find five bugs", "isCorrect": false}, {"id": 3, "text": "Ask why repeatedly to find the root cause", "isCorrect": true}, {"id": 4, "text": "Create five test cases", "isCorrect": false}]}, {"id": 5, "text": "Which of the following is not a benefit of RCA?", "options": [{"id": 1, "text": "Preventing future bugs", "isCorrect": false}, {"id": 2, "text": " Improving product quality", "isCorrect": false}, {"id": 3, "text": "Increasing bug count", "isCorrect": true}, {"id": 4, "text": "Saving time", "isCorrect": false}]}]}
204	Responsive in Testing	https://youtu.be/nsTl1T2bjKc	video	40	1	30	t	\N
225	Key Constraints in SQL	https://youtu.be/hA7r0waDaug	video	45	1	30	t	\N
226	Detailed Documentation on Key Constraints in SQL	https://drive.google.com/file/d/10J4UdiBlMvTJVDI8M_m_h551H2j9aRnz/view?usp=drive_link	pdf	45	2	\N	t	\N
227	Data Types in SQL	https://youtu.be/YSrrsU3sdoo	video	46	1	30	t	\N
228	Data Types in SQL	https://drive.google.com/file/d/1J1Xop-UST4kzT6Fhg6pcxTSFPcRNcixD/view?usp=drive_link	pdf	46	2	\N	t	\N
115	Introduction of Testing	https://www.youtube.com/watch?v=n5n6q0RqhAg	video	27	1	30	t	\N
116	Detailed Document of Introduction of Testing	https://drive.google.com/file/d/16BcKBLU8h1m7bjA-VwEw5cVf2gYNgcFJ/view?usp=drive_link	pdf	27	2	\N	t	\N
205	Responsive in Testing	https://drive.google.com/file/d/1WtRga2qIUgyKvj8tH_IRBVDmkhNGdiN1/view?usp=drive_link	pdf	40	2	\N	t	\N
92	For Analysis Refer this Test case	https://docs.google.com/spreadsheets/d/1fNcm7eQkV-t5ZHSYAdtTIXII-ldoUqpD/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	16	1	\N	t	\N
93	Browser the Given Application and Write the Test case for Holiday Page	https://docs.google.com/document/d/1O-c1LBvlbs3q3UtCnEcR0nyMyjWK5Kjt/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	16	2	\N	t	\N
94	User Story of Holiday base Screen	https://docs.google.com/spreadsheets/d/1tGbuueW0i0JuWXww5pxTGA0_6N4nr1M5/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	17	1	\N	t	\N
95	Write the User Story for Add Aadhar Card Details 	https://docs.google.com/document/d/1O-c1LBvlbs3q3UtCnEcR0nyMyjWK5Kjt/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	17	2	\N	t	\N
96	Test Case for Holiday base Screen	https://docs.google.com/spreadsheets/d/1tGbuueW0i0JuWXww5pxTGA0_6N4nr1M5/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	18	1	\N	t	\N
97	Write the Test Case for Add Aadhar Card Details	https://docs.google.com/document/d/1O-c1LBvlbs3q3UtCnEcR0nyMyjWK5Kjt/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	18	2	\N	t	\N
98	Scrum Ceremonies	https://www.youtube.com/watch?v=JgafiZkG0u8	video	19	1	30	t	\N
99	Detailed Documentation on Scrum Ceremonies	https://drive.google.com/file/d/1oWrKm9euwDqSu09HuWJMEICWEUjQ2071/view?usp=drive_link	pdf	19	2	\N	t	\N
156	Bug Life Cycle	https://youtu.be/nH2QqGsYOqM	video	36	1	30	t	\N
131	MCQ Assignment	{"questions":[{"id":1,"text":"Which of the following is true about Black Box Testing?","options":[{"id":1,"text":"Requires knowledge of source code","isCorrect":false},{"id":2,"text":" Focuses on logic of the program","isCorrect":false},{"id":3,"text":"Used to test internal code structure","isCorrect":false},{"id":4,"text":" Focuses on input and output behavior","isCorrect":true}]},{"id":2,"text":" White Box Testing is also known as:","options":[{"id":1,"text":"Blind Testing","isCorrect":false},{"id":2,"text":" Glass Box Testing","isCorrect":true},{"id":3,"text":"Shadow Testing","isCorrect":false},{"id":4,"text":" Dark Testing","isCorrect":false}]},{"id":3,"text":"Which testing type typically involves checking loops and conditions?","options":[{"id":1,"text":"Black Box Testing","isCorrect":false},{"id":2,"text":"White Box Testing","isCorrect":true},{"id":3,"text":" Acceptance Testing","isCorrect":false},{"id":4,"text":" Manual Testing","isCorrect":false}]},{"id":4,"text":"Which type of testing is most user-focused?","options":[{"id":1,"text":" Black Box Testing","isCorrect":true},{"id":2,"text":" Unit Testing","isCorrect":false},{"id":3,"text":"White Box Testing","isCorrect":false},{"id":4,"text":"Integration Testing","isCorrect":false}]},{"id":5,"text":" What is a major advantage of using both Black Box and White Box Testing?","options":[{"id":1,"text":" Faster development","isCorrect":false},{"id":2,"text":" Complete software coverage","isCorrect":true},{"id":3,"text":" Lower electricity bills","isCorrect":false},{"id":4,"text":" Easier coding","isCorrect":false}]}]}	quiz	29	3	\N	t	{"questions": [{"id": 1, "text": "Which of the following is true about Black Box Testing?", "options": [{"id": 1, "text": "Requires knowledge of source code", "isCorrect": false}, {"id": 2, "text": " Focuses on logic of the program", "isCorrect": false}, {"id": 3, "text": "Used to test internal code structure", "isCorrect": false}, {"id": 4, "text": " Focuses on input and output behavior", "isCorrect": true}]}, {"id": 2, "text": " White Box Testing is also known as:", "options": [{"id": 1, "text": "Blind Testing", "isCorrect": false}, {"id": 2, "text": " Glass Box Testing", "isCorrect": true}, {"id": 3, "text": "Shadow Testing", "isCorrect": false}, {"id": 4, "text": " Dark Testing", "isCorrect": false}]}, {"id": 3, "text": "Which testing type typically involves checking loops and conditions?", "options": [{"id": 1, "text": "Black Box Testing", "isCorrect": false}, {"id": 2, "text": "White Box Testing", "isCorrect": true}, {"id": 3, "text": " Acceptance Testing", "isCorrect": false}, {"id": 4, "text": " Manual Testing", "isCorrect": false}]}, {"id": 4, "text": "Which type of testing is most user-focused?", "options": [{"id": 1, "text": " Black Box Testing", "isCorrect": true}, {"id": 2, "text": " Unit Testing", "isCorrect": false}, {"id": 3, "text": "White Box Testing", "isCorrect": false}, {"id": 4, "text": "Integration Testing", "isCorrect": false}]}, {"id": 5, "text": " What is a major advantage of using both Black Box and White Box Testing?", "options": [{"id": 1, "text": " Faster development", "isCorrect": false}, {"id": 2, "text": " Complete software coverage", "isCorrect": true}, {"id": 3, "text": " Lower electricity bills", "isCorrect": false}, {"id": 4, "text": " Easier coding", "isCorrect": false}]}]}
157	Bug Life Cycle	https://drive.google.com/file/d/1frwieCUmwaCStKuceh87kVeyNVh8Y6rF/view?usp=drive_link	pdf	36	2	\N	t	\N
298	Introduction on API Writing	https://youtu.be/4eZ_7q5fxPs	video	69	1	30	t	\N
129	MCQ Assignment	{"questions":[{"id":1,"text":" What is the main purpose of software testing?","options":[{"id":1,"text":" Increase app size","isCorrect":false},{"id":2,"text":" Introduce new bugs","isCorrect":false},{"id":3,"text":" Ensure the software works as intended  ","isCorrect":true},{"id":4,"text":"Make developersΓÇÖ lives harder","isCorrect":false}]},{"id":2,"text":" Which type of testing checks individual components or functions?","options":[{"id":1,"text":" System Testing","isCorrect":false},{"id":2,"text":"Unit Testing ","isCorrect":true},{"id":3,"text":" Performance Testing","isCorrect":false},{"id":4,"text":"Security Testing","isCorrect":false}]},{"id":3,"text":"Stress testing is used to:","options":[{"id":1,"text":"Check grammar in code","isCorrect":false},{"id":2,"text":"Verify UI colors","isCorrect":false},{"id":3,"text":" Evaluate system performance under normal load","isCorrect":false},{"id":4,"text":"Evaluate system behavior under extreme load","isCorrect":true}]},{"id":4,"text":"Which of the following is a type of non-functional testing?","options":[{"id":1,"text":" Integration Testing","isCorrect":false},{"id":2,"text":"Acceptance Testing","isCorrect":false},{"id":3,"text":" Usability Testing ","isCorrect":true},{"id":4,"text":"Unit Testing","isCorrect":false}]},{"id":5,"text":"Manual testing is best suited for:","options":[{"id":1,"text":"Large-scale load testing","isCorrect":false},{"id":2,"text":"Exploratory and UI testing ","isCorrect":true},{"id":3,"text":"Automating regression tests","isCorrect":false},{"id":4,"text":"Building software","isCorrect":false}]}]}	quiz	27	3	\N	t	{"questions": [{"id": 1, "text": " What is the main purpose of software testing?", "options": [{"id": 1, "text": " Increase app size", "isCorrect": false}, {"id": 2, "text": " Introduce new bugs", "isCorrect": false}, {"id": 3, "text": " Ensure the software works as intended  ", "isCorrect": true}, {"id": 4, "text": "Make developersΓÇÖ lives harder", "isCorrect": false}]}, {"id": 2, "text": " Which type of testing checks individual components or functions?", "options": [{"id": 1, "text": " System Testing", "isCorrect": false}, {"id": 2, "text": "Unit Testing ", "isCorrect": true}, {"id": 3, "text": " Performance Testing", "isCorrect": false}, {"id": 4, "text": "Security Testing", "isCorrect": false}]}, {"id": 3, "text": "Stress testing is used to:", "options": [{"id": 1, "text": "Check grammar in code", "isCorrect": false}, {"id": 2, "text": "Verify UI colors", "isCorrect": false}, {"id": 3, "text": " Evaluate system performance under normal load", "isCorrect": false}, {"id": 4, "text": "Evaluate system behavior under extreme load", "isCorrect": true}]}, {"id": 4, "text": "Which of the following is a type of non-functional testing?", "options": [{"id": 1, "text": " Integration Testing", "isCorrect": false}, {"id": 2, "text": "Acceptance Testing", "isCorrect": false}, {"id": 3, "text": " Usability Testing ", "isCorrect": true}, {"id": 4, "text": "Unit Testing", "isCorrect": false}]}, {"id": 5, "text": "Manual testing is best suited for:", "options": [{"id": 1, "text": "Large-scale load testing", "isCorrect": false}, {"id": 2, "text": "Exploratory and UI testing ", "isCorrect": true}, {"id": 3, "text": "Automating regression tests", "isCorrect": false}, {"id": 4, "text": "Building software", "isCorrect": false}]}]}
130	MCQ Assignment	{"questions":[{"id":1,"text":"Which type of testing is performed by the end-users before final deployment?","options":[{"id":1,"text":" Unit Testing","isCorrect":false},{"id":2,"text":"System Testing","isCorrect":false},{"id":3,"text":" Integration Testing","isCorrect":false},{"id":4,"text":"Acceptance Testing","isCorrect":true}]},{"id":2,"text":"Which testing method focuses on testing without running the code?","options":[{"id":1,"text":"Dynamic Testing","isCorrect":false},{"id":2,"text":" Static Testing","isCorrect":true},{"id":3,"text":"Load Testing","isCorrect":false},{"id":4,"text":"Regression Testing","isCorrect":false}]},{"id":3,"text":" In which testing type are different components tested together for interaction?","options":[{"id":1,"text":"Unit Testing","isCorrect":false},{"id":2,"text":" Integration Testing","isCorrect":true},{"id":3,"text":"Smoke Testing","isCorrect":false},{"id":4,"text":"Alpha Testing","isCorrect":false}]},{"id":4,"text":" What is the purpose of Regression Testing?","options":[{"id":1,"text":"Check UI usability","isCorrect":false},{"id":2,"text":" Test individual code units","isCorrect":false},{"id":3,"text":"Ensure new changes donΓÇÖt break existing features","isCorrect":true},{"id":4,"text":" Test performance under load","isCorrect":false}]},{"id":5,"text":"Which is not typically a part of Non-Functional Testing?","options":[{"id":1,"text":"Performance Testing","isCorrect":false},{"id":2,"text":" Integration Testing","isCorrect":true},{"id":3,"text":" Usability Testing","isCorrect":false},{"id":4,"text":"Security Testing","isCorrect":false}]}]}	quiz	28	3	\N	t	{"questions": [{"id": 1, "text": "Which type of testing is performed by the end-users before final deployment?", "options": [{"id": 1, "text": " Unit Testing", "isCorrect": false}, {"id": 2, "text": "System Testing", "isCorrect": false}, {"id": 3, "text": " Integration Testing", "isCorrect": false}, {"id": 4, "text": "Acceptance Testing", "isCorrect": true}]}, {"id": 2, "text": "Which testing method focuses on testing without running the code?", "options": [{"id": 1, "text": "Dynamic Testing", "isCorrect": false}, {"id": 2, "text": " Static Testing", "isCorrect": true}, {"id": 3, "text": "Load Testing", "isCorrect": false}, {"id": 4, "text": "Regression Testing", "isCorrect": false}]}, {"id": 3, "text": " In which testing type are different components tested together for interaction?", "options": [{"id": 1, "text": "Unit Testing", "isCorrect": false}, {"id": 2, "text": " Integration Testing", "isCorrect": true}, {"id": 3, "text": "Smoke Testing", "isCorrect": false}, {"id": 4, "text": "Alpha Testing", "isCorrect": false}]}, {"id": 4, "text": " What is the purpose of Regression Testing?", "options": [{"id": 1, "text": "Check UI usability", "isCorrect": false}, {"id": 2, "text": " Test individual code units", "isCorrect": false}, {"id": 3, "text": "Ensure new changes donΓÇÖt break existing features", "isCorrect": true}, {"id": 4, "text": " Test performance under load", "isCorrect": false}]}, {"id": 5, "text": "Which is not typically a part of Non-Functional Testing?", "options": [{"id": 1, "text": "Performance Testing", "isCorrect": false}, {"id": 2, "text": " Integration Testing", "isCorrect": true}, {"id": 3, "text": " Usability Testing", "isCorrect": false}, {"id": 4, "text": "Security Testing", "isCorrect": false}]}]}
304	Prompt Engineering	Refer this Video for understanding\nhttps://youtu.be/GuH4iOD0vBw\n	video	72	1	30	t	\N
306	Introduction On Custom GPT	https://youtu.be/Zze11i-xjk4	video	73	1	30	t	\N
307	Live session on Custom GPT	https://youtu.be/JokJe9vInF8	video	73	2	30	t	\N
145	MCQ Assignment	{"questions":[{"id":1,"text":" What is the first phase of the Software Testing Life Cycle (STLC)?","options":[{"id":1,"text":"Test Execution","isCorrect":false},{"id":2,"text":"Test Planning    ","isCorrect":false},{"id":3,"text":"Requirement Analysis","isCorrect":true},{"id":4,"text":"Environment Setup","isCorrect":false}]},{"id":2,"text":"Which document is created during the Test Planning phase?","options":[{"id":1,"text":"Bug Report","isCorrect":false},{"id":2,"text":" Test Plan","isCorrect":true},{"id":3,"text":" RTM","isCorrect":false},{"id":4,"text":" Summary Report","isCorrect":false}]},{"id":3,"text":"What is the main goal of Test Execution?","options":[{"id":1,"text":"Writing test cases","isCorrect":false},{"id":2,"text":"Setting up the environment","isCorrect":false},{"id":3,"text":" Executing test cases and finding bugs","isCorrect":true},{"id":4,"text":" Analyzing requirements","isCorrect":false}]},{"id":4,"text":"Which phase ensures the testing environment is ready?","options":[{"id":1,"text":"Test Execution","isCorrect":false},{"id":2,"text":"Test Planning","isCorrect":false},{"id":3,"text":" Environment Setup","isCorrect":true},{"id":4,"text":"Test Closure","isCorrect":false}]},{"id":5,"text":" What is the final output of the STLC?","options":[{"id":1,"text":"RTM","isCorrect":false},{"id":2,"text":"Test Summary Report","isCorrect":true},{"id":3,"text":" Bug Report","isCorrect":false},{"id":4,"text":"Test Plan","isCorrect":false}]}]}	quiz	30	3	\N	t	{"questions": [{"id": 1, "text": " What is the first phase of the Software Testing Life Cycle (STLC)?", "options": [{"id": 1, "text": "Test Execution", "isCorrect": false}, {"id": 2, "text": "Test Planning    ", "isCorrect": false}, {"id": 3, "text": "Requirement Analysis", "isCorrect": true}, {"id": 4, "text": "Environment Setup", "isCorrect": false}]}, {"id": 2, "text": "Which document is created during the Test Planning phase?", "options": [{"id": 1, "text": "Bug Report", "isCorrect": false}, {"id": 2, "text": " Test Plan", "isCorrect": true}, {"id": 3, "text": " RTM", "isCorrect": false}, {"id": 4, "text": " Summary Report", "isCorrect": false}]}, {"id": 3, "text": "What is the main goal of Test Execution?", "options": [{"id": 1, "text": "Writing test cases", "isCorrect": false}, {"id": 2, "text": "Setting up the environment", "isCorrect": false}, {"id": 3, "text": " Executing test cases and finding bugs", "isCorrect": true}, {"id": 4, "text": " Analyzing requirements", "isCorrect": false}]}, {"id": 4, "text": "Which phase ensures the testing environment is ready?", "options": [{"id": 1, "text": "Test Execution", "isCorrect": false}, {"id": 2, "text": "Test Planning", "isCorrect": false}, {"id": 3, "text": " Environment Setup", "isCorrect": true}, {"id": 4, "text": "Test Closure", "isCorrect": false}]}, {"id": 5, "text": " What is the final output of the STLC?", "options": [{"id": 1, "text": "RTM", "isCorrect": false}, {"id": 2, "text": "Test Summary Report", "isCorrect": true}, {"id": 3, "text": " Bug Report", "isCorrect": false}, {"id": 4, "text": "Test Plan", "isCorrect": false}]}]}
231	New Pdf Lesson	https://drive.google.com/file/d/1XGRJ1FF-iz_YBZqLw_swhEw1M4bKUiBE/view?usp=drive_link	pdf	48	1	\N	t	\N
416	 UseState in React	https://youtu.be/xx6C3AvUjU8	video	90	1	30	t	\N
27	MCQ Assignment	{"questions":[{"id":1,"text":"What is the main idea behind Agile methodology?","options":[{"id":1,"text":" Deliver the entire product at once after full development","isCorrect":false},{"id":2,"text":"Create detailed documents before starting the project","isCorrect":false},{"id":3,"text":" Build software in small steps and improve after feedback","isCorrect":true},{"id":4,"text":"Focus only on design and testing","isCorrect":false}]},{"id":2,"text":"In Agile, what is a ΓÇÿsprintΓÇÖ?","options":[{"id":1,"text":" A meeting between customers and developers","isCorrect":false},{"id":2,"text":"A full product development cycle","isCorrect":false},{"id":3,"text":"A phase where testing is skipped","isCorrect":false},{"id":4,"text":"A short development cycle where a part of the product is built","isCorrect":true}]},{"id":3,"text":" Which of the following is a key benefit of using Agile?","options":[{"id":1,"text":" Changes are not allowed once development starts","isCorrect":false},{"id":2,"text":"The final product is delivered without any customer interaction","isCorrect":false},{"id":3,"text":" It allows early and continuous delivery of useful software","isCorrect":true},{"id":4,"text":" Documentation is the most important aspect","isCorrect":false}]},{"id":4,"text":"When is it best to use Agile methodology?","options":[{"id":1,"text":"When all requirements are fixed and wonΓÇÖt change","isCorrect":false},{"id":2,"text":"When clients donΓÇÖt want regular updates","isCorrect":false},{"id":3,"text":" When the project is large, and requirements may change","isCorrect":true},{"id":4,"text":" When the product is already complete","isCorrect":false}]},{"id":5,"text":" What happens after each sprint in Agile?","options":[{"id":1,"text":"The team stops working","isCorrect":false},{"id":2,"text":"The client is ignored to save time","isCorrect":false},{"id":3,"text":" Feedback is collected, and improvements are made if needed","isCorrect":true},{"id":4,"text":"A full product is delivered","isCorrect":false}]}]}	quiz	6	3	\N	t	{"questions": [{"id": 1, "text": "What is the main idea behind Agile methodology?", "options": [{"id": 1, "text": " Deliver the entire product at once after full development", "isCorrect": false}, {"id": 2, "text": "Create detailed documents before starting the project", "isCorrect": false}, {"id": 3, "text": " Build software in small steps and improve after feedback", "isCorrect": true}, {"id": 4, "text": "Focus only on design and testing", "isCorrect": false}]}, {"id": 2, "text": "In Agile, what is a ΓÇÿsprintΓÇÖ?", "options": [{"id": 1, "text": " A meeting between customers and developers", "isCorrect": false}, {"id": 2, "text": "A full product development cycle", "isCorrect": false}, {"id": 3, "text": "A phase where testing is skipped", "isCorrect": false}, {"id": 4, "text": "A short development cycle where a part of the product is built", "isCorrect": true}]}, {"id": 3, "text": " Which of the following is a key benefit of using Agile?", "options": [{"id": 1, "text": " Changes are not allowed once development starts", "isCorrect": false}, {"id": 2, "text": "The final product is delivered without any customer interaction", "isCorrect": false}, {"id": 3, "text": " It allows early and continuous delivery of useful software", "isCorrect": true}, {"id": 4, "text": " Documentation is the most important aspect", "isCorrect": false}]}, {"id": 4, "text": "When is it best to use Agile methodology?", "options": [{"id": 1, "text": "When all requirements are fixed and wonΓÇÖt change", "isCorrect": false}, {"id": 2, "text": "When clients donΓÇÖt want regular updates", "isCorrect": false}, {"id": 3, "text": " When the project is large, and requirements may change", "isCorrect": true}, {"id": 4, "text": " When the product is already complete", "isCorrect": false}]}, {"id": 5, "text": " What happens after each sprint in Agile?", "options": [{"id": 1, "text": "The team stops working", "isCorrect": false}, {"id": 2, "text": "The client is ignored to save time", "isCorrect": false}, {"id": 3, "text": " Feedback is collected, and improvements are made if needed", "isCorrect": true}, {"id": 4, "text": "A full product is delivered", "isCorrect": false}]}]}
40	MCQ Assignment  	{"questions":[{"id":1,"text":"What is the main purpose of Sprint Planning?","options":[{"id":1,"text":"To test the application","isCorrect":false},{"id":2,"text":"To assign fixed deadlines","isCorrect":false},{"id":3,"text":"To plan the work for the upcoming sprint","isCorrect":true},{"id":4,"text":"To deploy the application","isCorrect":false}]},{"id":2,"text":"Who facilitates the Sprint Planning meeting?","options":[{"id":1,"text":"Product Owner","isCorrect":false},{"id":2,"text":" Developer","isCorrect":false},{"id":3,"text":"Scrum Master","isCorrect":true},{"id":4,"text":" Team Lead","isCorrect":false}]},{"id":3,"text":"What is a Sprint Goal?","options":[{"id":1,"text":"A deadline for the project","isCorrect":false},{"id":2,"text":" A learning topic","isCorrect":false},{"id":3,"text":"A single objective for the sprint","isCorrect":true},{"id":4,"text":"A list of errors","isCorrect":false}]},{"id":4,"text":"How long does a 1-week sprint planning session usually last?","options":[{"id":1,"text":" 5 minutes","isCorrect":false},{"id":2,"text":" 1 hour","isCorrect":true},{"id":3,"text":"3 hours","isCorrect":false},{"id":4,"text":"Full day","isCorrect":false}]},{"id":5,"text":" How can students use Sprint Planning?","options":[{"id":1,"text":"By skipping planning and jumping into work","isCorrect":false},{"id":2,"text":" By memorizing everything","isCorrect":false},{"id":3,"text":" By organizing topics with goals and timelines","isCorrect":true},{"id":4,"text":" By reading everything in one day","isCorrect":false}]}]}	quiz	7	3	\N	t	{"questions": [{"id": 1, "text": "What is the main purpose of Sprint Planning?", "options": [{"id": 1, "text": "To test the application", "isCorrect": false}, {"id": 2, "text": "To assign fixed deadlines", "isCorrect": false}, {"id": 3, "text": "To plan the work for the upcoming sprint", "isCorrect": true}, {"id": 4, "text": "To deploy the application", "isCorrect": false}]}, {"id": 2, "text": "Who facilitates the Sprint Planning meeting?", "options": [{"id": 1, "text": "Product Owner", "isCorrect": false}, {"id": 2, "text": " Developer", "isCorrect": false}, {"id": 3, "text": "Scrum Master", "isCorrect": true}, {"id": 4, "text": " Team Lead", "isCorrect": false}]}, {"id": 3, "text": "What is a Sprint Goal?", "options": [{"id": 1, "text": "A deadline for the project", "isCorrect": false}, {"id": 2, "text": " A learning topic", "isCorrect": false}, {"id": 3, "text": "A single objective for the sprint", "isCorrect": true}, {"id": 4, "text": "A list of errors", "isCorrect": false}]}, {"id": 4, "text": "How long does a 1-week sprint planning session usually last?", "options": [{"id": 1, "text": " 5 minutes", "isCorrect": false}, {"id": 2, "text": " 1 hour", "isCorrect": true}, {"id": 3, "text": "3 hours", "isCorrect": false}, {"id": 4, "text": "Full day", "isCorrect": false}]}, {"id": 5, "text": " How can students use Sprint Planning?", "options": [{"id": 1, "text": "By skipping planning and jumping into work", "isCorrect": false}, {"id": 2, "text": " By memorizing everything", "isCorrect": false}, {"id": 3, "text": " By organizing topics with goals and timelines", "isCorrect": true}, {"id": 4, "text": " By reading everything in one day", "isCorrect": false}]}]}
232	New Video Lesson		video	49	1	30	t	\N
233	New Pdf Lesson		pdf	49	2	\N	t	\N
234	New Quiz Lesson	{"questions":[]}	quiz	49	3	\N	t	{"questions": []}
417	Detailed Document of Use State in React	https://drive.google.com/file/d/1BwmkXO25tVEodlXYC1KAZZVq2D0Q9BRr/view?usp=drive_link	pdf	90	2	\N	t	\N
239	SQL DCL Command		video	52	1	30	t	\N
240	Detail Documentation of SQL DCL Command		pdf	52	2	\N	t	\N
132	Test Plan in Testing	https://youtu.be/VnkMqmvha88	video	34	1	30	t	\N
133	Test Plan in Testing	https://drive.google.com/file/d/1niqic2_5Mh2jSnxjFkc_Pyo2f1kWJO4H/view?usp=drive_link	pdf	34	2	\N	t	\N
159	Severity And Priority	https://youtu.be/TcZEJHg2vZk	video	37	1	30	t	\N
160	Severity And Priority	https://drive.google.com/file/d/1ZiRkTWqIYF7OmUhLmdydRk-Wc5qLL5t8/view?usp=drive_link	pdf	37	2	\N	t	\N
299	Detailed Documentation on API Writing 	https://drive.google.com/file/d/1OXIoFtIZlBOTlQL3aqYjjdm4lrZz_yro/view?usp=drive_link	pdf	69	2	\N	t	\N
301	JSON in .NET API	https://youtu.be/aQS6yyu3ES0	video	70	1	30	t	\N
302	Detailed Documentation on JSON in .NET API	https://youtu.be/aQS6yyu3ES0	pdf	70	2	\N	t	\N
151	Credentials for Overall Application Understanding 	Understand the process of application browsing.\nUse this credentials for Implementation   - \n\nPPS\tFor super admin login - PPS School\n\thttp://schoolwebsitewebpps.aaditechnology.com/RITeSchool/SuperAdmin/SuperAdminUI.aspx\n \t \n \t \n \t \nPPSN\tFor super admin login-PPSN School\n \thttp://schoolwebsitewebppsn.aaditechnology.com/RITeSchool/SuperAdmin/SuperAdminUI.aspx\n \t \n \t \n \t \nSNS\tFor super admin login-SNS school\n \thttp://schoolwebsitewebsns.aaditechnology.com/RITeSchool/SuperAdmin/SuperAdminUI.aspx\n \t \n \t \n	text	35	1	\N	t	\N
241	MCQ Assignment	{"questions":[{"id":1,"text":"What is the purpose of SQL DCL commands?","options":[{"id":1,"text":" To insert and delete data","isCorrect":false},{"id":2,"text":" To define tables and relationships","isCorrect":false},{"id":3,"text":"To control access and permissions","isCorrect":true},{"id":4,"text":" To sort and filter records","isCorrect":false}]},{"id":2,"text":"Which of the following is a DCL command?","options":[{"id":1,"text":"SELECT","isCorrect":false},{"id":2,"text":"GRANT","isCorrect":true},{"id":3,"text":"CREATE","isCorrect":false},{"id":4,"text":"ORDER BY","isCorrect":false}]},{"id":3,"text":"What happens if you use the REVOKE command on a user?","options":[{"id":1,"text":"Deletes the user","isCorrect":false},{"id":2,"text":"Removes the user's access rights","isCorrect":true},{"id":3,"text":"Grants full access to the user","isCorrect":false},{"id":4,"text":"Drops the database","isCorrect":false}]},{"id":4,"text":"Which user typically executes DCL commands?","options":[{"id":1,"text":" Every user in the system","isCorrect":false},{"id":2,"text":"Application developers","isCorrect":false},{"id":3,"text":"Database administrators (DBAs)","isCorrect":true},{"id":4,"text":"End users","isCorrect":false}]},{"id":5,"text":"What does this command do?     GRANT SELECT ON employees TO analyst;  ","options":[{"id":1,"text":"Deletes the employees table  ","isCorrect":false},{"id":2,"text":"Adds data to the employees table  ","isCorrect":false},{"id":3,"text":"Allows analyst to view data in employees table ","isCorrect":true},{"id":4,"text":" Updates all salaries in employees table  ","isCorrect":false}]}]}	quiz	52	3	\N	t	{"questions": [{"id": 1, "text": "What is the purpose of SQL DCL commands?", "options": [{"id": 1, "text": " To insert and delete data", "isCorrect": false}, {"id": 2, "text": " To define tables and relationships", "isCorrect": false}, {"id": 3, "text": "To control access and permissions", "isCorrect": true}, {"id": 4, "text": " To sort and filter records", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is a DCL command?", "options": [{"id": 1, "text": "SELECT", "isCorrect": false}, {"id": 2, "text": "GRANT", "isCorrect": true}, {"id": 3, "text": "CREATE", "isCorrect": false}, {"id": 4, "text": "ORDER BY", "isCorrect": false}]}, {"id": 3, "text": "What happens if you use the REVOKE command on a user?", "options": [{"id": 1, "text": "Deletes the user", "isCorrect": false}, {"id": 2, "text": "Removes the user's access rights", "isCorrect": true}, {"id": 3, "text": "Grants full access to the user", "isCorrect": false}, {"id": 4, "text": "Drops the database", "isCorrect": false}]}, {"id": 4, "text": "Which user typically executes DCL commands?", "options": [{"id": 1, "text": " Every user in the system", "isCorrect": false}, {"id": 2, "text": "Application developers", "isCorrect": false}, {"id": 3, "text": "Database administrators (DBAs)", "isCorrect": true}, {"id": 4, "text": "End users", "isCorrect": false}]}, {"id": 5, "text": "What does this command do?     GRANT SELECT ON employees TO analyst;  ", "options": [{"id": 1, "text": "Deletes the employees table  ", "isCorrect": false}, {"id": 2, "text": "Adds data to the employees table  ", "isCorrect": false}, {"id": 3, "text": "Allows analyst to view data in employees table ", "isCorrect": true}, {"id": 4, "text": " Updates all salaries in employees table  ", "isCorrect": false}]}]}
242	SQL DML Command		video	53	1	30	t	\N
243	Detailed Documentation of SQL DML Command		pdf	53	2	\N	t	\N
244	MCQ Assignment	{"questions":[]}	quiz	53	3	\N	t	{"questions": []}
147	MCQ Assignment	{"questions":[{"id":1,"text":"What does QA focus on?","options":[{"id":1,"text":"Only product testing  ","isCorrect":false},{"id":2,"text":"Customer complaints","isCorrect":false},{"id":3,"text":"The process to prevent defects","isCorrect":true},{"id":4,"text":" Fixing software bugs","isCorrect":false}]},{"id":2,"text":"Which of the following is a QC activity?","options":[{"id":1,"text":"Process audit","isCorrect":false},{"id":2,"text":"Test execution","isCorrect":true},{"id":3,"text":"Training","isCorrect":false},{"id":4,"text":" Documentation","isCorrect":false}]},{"id":3,"text":"Which one is preventive in nature?","options":[{"id":1,"text":" Quality Control","isCorrect":false},{"id":2,"text":" Quality Assurance","isCorrect":true},{"id":3,"text":"QL","isCorrect":false},{"id":4,"text":"QC","isCorrect":false}]},{"id":4,"text":"QA is performed by whom?","options":[{"id":1,"text":"End users","isCorrect":false},{"id":2,"text":"Developers","isCorrect":false},{"id":3,"text":"QA Engineers","isCorrect":true},{"id":4,"text":" Testers only","isCorrect":false}]},{"id":5,"text":"Which statement is true?","options":[{"id":1,"text":"QC is done before development","isCorrect":false},{"id":2,"text":" QA and QC are exactly the same","isCorrect":false},{"id":3,"text":"QA helps to prevent errors, QC helps to find them","isCorrect":true},{"id":4,"text":"QA is not important in software","isCorrect":false}]}]}	quiz	32	3	\N	t	{"questions": [{"id": 1, "text": "What does QA focus on?", "options": [{"id": 1, "text": "Only product testing  ", "isCorrect": false}, {"id": 2, "text": "Customer complaints", "isCorrect": false}, {"id": 3, "text": "The process to prevent defects", "isCorrect": true}, {"id": 4, "text": " Fixing software bugs", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is a QC activity?", "options": [{"id": 1, "text": "Process audit", "isCorrect": false}, {"id": 2, "text": "Test execution", "isCorrect": true}, {"id": 3, "text": "Training", "isCorrect": false}, {"id": 4, "text": " Documentation", "isCorrect": false}]}, {"id": 3, "text": "Which one is preventive in nature?", "options": [{"id": 1, "text": " Quality Control", "isCorrect": false}, {"id": 2, "text": " Quality Assurance", "isCorrect": true}, {"id": 3, "text": "QL", "isCorrect": false}, {"id": 4, "text": "QC", "isCorrect": false}]}, {"id": 4, "text": "QA is performed by whom?", "options": [{"id": 1, "text": "End users", "isCorrect": false}, {"id": 2, "text": "Developers", "isCorrect": false}, {"id": 3, "text": "QA Engineers", "isCorrect": true}, {"id": 4, "text": " Testers only", "isCorrect": false}]}, {"id": 5, "text": "Which statement is true?", "options": [{"id": 1, "text": "QC is done before development", "isCorrect": false}, {"id": 2, "text": " QA and QC are exactly the same", "isCorrect": false}, {"id": 3, "text": "QA helps to prevent errors, QC helps to find them", "isCorrect": true}, {"id": 4, "text": "QA is not important in software", "isCorrect": false}]}]}
197	MCQ Assignment	{"questions":[{"id":1,"text":"What does ΓÇ£SeverityΓÇ¥ primarily indicate in a software defect?","options":[{"id":1,"text":"How often the bug appears","isCorrect":false},{"id":2,"text":"How soon the bug should be fixed","isCorrect":false},{"id":3,"text":"The business importance of the bug","isCorrect":false},{"id":4,"text":"The impact of the bug on functionality","isCorrect":true}]},{"id":2,"text":"Who generally decides the priority of a defect?","options":[{"id":1,"text":"Tester","isCorrect":false},{"id":2,"text":"Project Manager or Developer","isCorrect":true},{"id":3,"text":"Database Administrator","isCorrect":false},{"id":4,"text":"Automation Tool","isCorrect":false}]},{"id":3,"text":"Which of the following is an example of High Severity but Low Priority?","options":[{"id":1,"text":"Misspelled word on homepage","isCorrect":false},{"id":2,"text":"Crash in a rarely used feature","isCorrect":true},{"id":3,"text":" Search bar not centered","isCorrect":false},{"id":4,"text":"Logo not loading properly","isCorrect":false}]},{"id":4,"text":"What is a Minor Severity defect?","options":[{"id":1,"text":"Stops entire app from working","isCorrect":false},{"id":2,"text":"Results in loss of critical data","isCorrect":false},{"id":3,"text":" Causes a cosmetic UI issue","isCorrect":true},{"id":4,"text":"Affects payment gateway","isCorrect":false}]},{"id":5,"text":"What does ΓÇ£PriorityΓÇ¥ NOT depend on?","options":[{"id":1,"text":"Business urgency","isCorrect":false},{"id":2,"text":"Size of the development team","isCorrect":true},{"id":3,"text":"Customer impact","isCorrect":false},{"id":4,"text":"Release timelines","isCorrect":false}]}]}	quiz	37	3	\N	t	{"questions": [{"id": 1, "text": "What does ΓÇ£SeverityΓÇ¥ primarily indicate in a software defect?", "options": [{"id": 1, "text": "How often the bug appears", "isCorrect": false}, {"id": 2, "text": "How soon the bug should be fixed", "isCorrect": false}, {"id": 3, "text": "The business importance of the bug", "isCorrect": false}, {"id": 4, "text": "The impact of the bug on functionality", "isCorrect": true}]}, {"id": 2, "text": "Who generally decides the priority of a defect?", "options": [{"id": 1, "text": "Tester", "isCorrect": false}, {"id": 2, "text": "Project Manager or Developer", "isCorrect": true}, {"id": 3, "text": "Database Administrator", "isCorrect": false}, {"id": 4, "text": "Automation Tool", "isCorrect": false}]}, {"id": 3, "text": "Which of the following is an example of High Severity but Low Priority?", "options": [{"id": 1, "text": "Misspelled word on homepage", "isCorrect": false}, {"id": 2, "text": "Crash in a rarely used feature", "isCorrect": true}, {"id": 3, "text": " Search bar not centered", "isCorrect": false}, {"id": 4, "text": "Logo not loading properly", "isCorrect": false}]}, {"id": 4, "text": "What is a Minor Severity defect?", "options": [{"id": 1, "text": "Stops entire app from working", "isCorrect": false}, {"id": 2, "text": "Results in loss of critical data", "isCorrect": false}, {"id": 3, "text": " Causes a cosmetic UI issue", "isCorrect": true}, {"id": 4, "text": "Affects payment gateway", "isCorrect": false}]}, {"id": 5, "text": "What does ΓÇ£PriorityΓÇ¥ NOT depend on?", "options": [{"id": 1, "text": "Business urgency", "isCorrect": false}, {"id": 2, "text": "Size of the development team", "isCorrect": true}, {"id": 3, "text": "Customer impact", "isCorrect": false}, {"id": 4, "text": "Release timelines", "isCorrect": false}]}]}
43	MCQ Assignment	{"questions":[{"id":1,"text":"Which is one of the 4 core values of Agile?","options":[{"id":1,"text":"Tools over people","isCorrect":false},{"id":2,"text":" Working software over documentation","isCorrect":true},{"id":3,"text":"Planning over flexibility","isCorrect":false},{"id":4,"text":"Negotiation over collaboration","isCorrect":false}]},{"id":2,"text":"How many principles are there in the Agile Manifesto?","options":[{"id":1,"text":"4","isCorrect":false},{"id":2,"text":"10","isCorrect":false},{"id":3,"text":"12","isCorrect":true},{"id":4,"text":"7","isCorrect":false}]},{"id":3,"text":" According to Agile, what is the best way to measure progress?","options":[{"id":1,"text":" Number of hours worked","isCorrect":false},{"id":2,"text":" Number of meetings held","isCorrect":false},{"id":3,"text":" Working software","isCorrect":true},{"id":4,"text":" Lines of code written","isCorrect":false}]},{"id":4,"text":"What does \\"responding to change over following a plan\\" mean?","options":[{"id":1,"text":"Never plan anything","isCorrect":false},{"id":2,"text":" Ignore customer needs","isCorrect":false},{"id":3,"text":"Be flexible when requirements change","isCorrect":true},{"id":4,"text":"Always follow the original plan","isCorrect":false}]},{"id":5,"text":"What is one benefit of self-organizing teams?","options":[{"id":1,"text":"They avoid responsibility","isCorrect":false},{"id":2,"text":"They always need a manager to assign work","isCorrect":false},{"id":3,"text":"They create better designs and decisions","isCorrect":true},{"id":4,"text":"They ignore the customer","isCorrect":false}]}]}	quiz	8	3	\N	t	{"questions": [{"id": 1, "text": "Which is one of the 4 core values of Agile?", "options": [{"id": 1, "text": "Tools over people", "isCorrect": false}, {"id": 2, "text": " Working software over documentation", "isCorrect": true}, {"id": 3, "text": "Planning over flexibility", "isCorrect": false}, {"id": 4, "text": "Negotiation over collaboration", "isCorrect": false}]}, {"id": 2, "text": "How many principles are there in the Agile Manifesto?", "options": [{"id": 1, "text": "4", "isCorrect": false}, {"id": 2, "text": "10", "isCorrect": false}, {"id": 3, "text": "12", "isCorrect": true}, {"id": 4, "text": "7", "isCorrect": false}]}, {"id": 3, "text": " According to Agile, what is the best way to measure progress?", "options": [{"id": 1, "text": " Number of hours worked", "isCorrect": false}, {"id": 2, "text": " Number of meetings held", "isCorrect": false}, {"id": 3, "text": " Working software", "isCorrect": true}, {"id": 4, "text": " Lines of code written", "isCorrect": false}]}, {"id": 4, "text": "What does \\"responding to change over following a plan\\" mean?", "options": [{"id": 1, "text": "Never plan anything", "isCorrect": false}, {"id": 2, "text": " Ignore customer needs", "isCorrect": false}, {"id": 3, "text": "Be flexible when requirements change", "isCorrect": true}, {"id": 4, "text": "Always follow the original plan", "isCorrect": false}]}, {"id": 5, "text": "What is one benefit of self-organizing teams?", "options": [{"id": 1, "text": "They avoid responsibility", "isCorrect": false}, {"id": 2, "text": "They always need a manager to assign work", "isCorrect": false}, {"id": 3, "text": "They create better designs and decisions", "isCorrect": true}, {"id": 4, "text": "They ignore the customer", "isCorrect": false}]}]}
158	MCQ Assignment	{"questions":[{"id":1,"text":"What is the first stage of a standard bug life cycle?","options":[{"id":1,"text":" Fixed","isCorrect":false},{"id":2,"text":"Closed","isCorrect":false},{"id":3,"text":"New","isCorrect":true},{"id":4,"text":"Retest","isCorrect":false}]},{"id":2,"text":"What does the 'Deferred' status mean?","options":[{"id":1,"text":"The bug is fixed","isCorrect":false},{"id":2,"text":" The bug is postponed for a future release","isCorrect":true},{"id":3,"text":" The bug is not valid","isCorrect":false},{"id":4,"text":" The bug is duplicated","isCorrect":false}]},{"id":3,"text":"Which of the following is NOT a standard status in the bug life cycle?","options":[{"id":1,"text":" Open","isCorrect":false},{"id":2,"text":"Retest","isCorrect":false},{"id":3,"text":" Approved","isCorrect":true},{"id":4,"text":" Closed","isCorrect":false}]},{"id":4,"text":" In JIRA, what typically follows after a bug is fixed by a developer?","options":[{"id":1,"text":" New","isCorrect":false},{"id":2,"text":"Rejected","isCorrect":false},{"id":3,"text":"Retest","isCorrect":true},{"id":4,"text":"Duplicate","isCorrect":false}]},{"id":5,"text":"Why is a defined bug life cycle important?","options":[{"id":1,"text":" It helps delete bugs quickly","isCorrect":false},{"id":2,"text":" It ensures bugs are never reported","isCorrect":false},{"id":3,"text":" It improves quality and communication ","isCorrect":true},{"id":4,"text":" It reduces coding time","isCorrect":false}]}]}	quiz	36	3	\N	t	{"questions": [{"id": 1, "text": "What is the first stage of a standard bug life cycle?", "options": [{"id": 1, "text": " Fixed", "isCorrect": false}, {"id": 2, "text": "Closed", "isCorrect": false}, {"id": 3, "text": "New", "isCorrect": true}, {"id": 4, "text": "Retest", "isCorrect": false}]}, {"id": 2, "text": "What does the 'Deferred' status mean?", "options": [{"id": 1, "text": "The bug is fixed", "isCorrect": false}, {"id": 2, "text": " The bug is postponed for a future release", "isCorrect": true}, {"id": 3, "text": " The bug is not valid", "isCorrect": false}, {"id": 4, "text": " The bug is duplicated", "isCorrect": false}]}, {"id": 3, "text": "Which of the following is NOT a standard status in the bug life cycle?", "options": [{"id": 1, "text": " Open", "isCorrect": false}, {"id": 2, "text": "Retest", "isCorrect": false}, {"id": 3, "text": " Approved", "isCorrect": true}, {"id": 4, "text": " Closed", "isCorrect": false}]}, {"id": 4, "text": " In JIRA, what typically follows after a bug is fixed by a developer?", "options": [{"id": 1, "text": " New", "isCorrect": false}, {"id": 2, "text": "Rejected", "isCorrect": false}, {"id": 3, "text": "Retest", "isCorrect": true}, {"id": 4, "text": "Duplicate", "isCorrect": false}]}, {"id": 5, "text": "Why is a defined bug life cycle important?", "options": [{"id": 1, "text": " It helps delete bugs quickly", "isCorrect": false}, {"id": 2, "text": " It ensures bugs are never reported", "isCorrect": false}, {"id": 3, "text": " It improves quality and communication ", "isCorrect": true}, {"id": 4, "text": " It reduces coding time", "isCorrect": false}]}]}
198	Bug logging on Jira	https://youtu.be/8aBIX9X3Akw	video	38	1	30	t	\N
199	Bug logging on Jira	https://drive.google.com/file/d/1R_kdbweewwRvUNJmbkspHmeNQ4_xH9R1/view?usp=drive_link	pdf	38	2	\N	t	\N
376	Detailed Documentation on XML Type API Writing	https://drive.google.com/file/d/1KlYdXzLLTzbhWAPsFuIba4CF0KyjLb_v/view?usp=drive_link	pdf	83	2	\N	t	\N
323	Make live Session - 2	https://youtu.be/zR4XmnLy4L4	video	74	3	30	t	\N
369	Execute Reader type API Writing	https://youtu.be/mvlc2jWZ2E8	video	80	1	30	t	\N
370	Detailed Documentation on Execute Reader type API Writing	https://drive.google.com/file/d/1dJrN0pZ-C3u6mCRAitSCJ-B9xL9hduG3/view?usp=drive_link	pdf	80	2	\N	t	\N
371	Non Execute Query type API Writing	https://youtu.be/7n9tTluJCO8	video	81	1	30	t	\N
372	Detailed Documentation on Non Execute Query type API Writing	https://drive.google.com/file/d/1wJZGB_yXOBl4P8xz62fhJUWYBT43vnJo/view?usp=drive_link	pdf	81	2	\N	t	\N
373	 Inline Query Type API Writing	https://youtu.be/k5WadNyQfOc\n\n\nhttps://youtu.be/qmwcq-aeZIw	video	82	1	30	t	\N
329	2.1 Sales Co Pilot in Relevance AI	https://youtu.be/LJ9GYjy1elk	video	75	4	30	t	\N
326	1.1 Introduction of Relevance AI	https://youtu.be/Mm5leknH5N4	video	75	1	30	t	\N
327	1.2 Agent used in Relevance AI	https://youtu.be/-Uz1HLLj1Jk	video	75	2	30	t	\N
328	1.3 The 3 Key Ingredients AI Agent 	https://drive.google.com/file/d/10qUmf3qcaylvogs_NPGe0l2XxvXeSweZ/view?usp=drive_link	pdf	75	3	\N	t	\N
374	Detailed Documentation on Inline Query Type API Writing	https://drive.google.com/file/d/1Kpl4gjOgW3IPm6XpSgxGe0mrwqUS6RNr/view?usp=drive_link	pdf	82	2	\N	t	\N
375	XML Type API Writing	https://drive.google.com/file/d/1HD7zNO-R3TWtTFO-GJkuuUXKSw3qMqk1/view?usp=drive_link	video	83	1	30	t	\N
324	Prompt for Content Creator	https://docs.google.com/document/d/1LrUJuY5q27oPQ8eafGgFDkrM2WwVGhe7/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	74	4	\N	t	\N
325	Steps for Linkedin Post using Make	https://docs.google.com/document/d/1FQ3Ro4DCLBHhBeLbuFazeKk27yWbQbC_/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	74	5	\N	t	\N
330	2.2 Steps of Sales Co Pilot in Relevance AI	https://drive.google.com/file/d/1A_9srCbVn17TxY_BjWFfcGMbR7xUxT-A/view?usp=drive_link	pdf	75	5	\N	t	\N
331	3 Blog post Prompt 	https://drive.google.com/file/d/1CoFhxxUSze-If5TxiQtKgiHv86J9ocwt/view?usp=drive_link	pdf	75	6	\N	t	\N
332	4 Assignment Task	https://docs.google.com/document/d/1ZD4iwa6BM2BfIF_YPRK5LeDtKDF9pACm/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	text	75	7	\N	t	\N
321	Introduction on Make	https://youtu.be/NoFX1hvQn-g	video	74	1	30	t	\N
322	Make live session - 1	https://youtu.be/bAGU0-i-HdU	video	74	2	30	t	\N
422	Video List Rendering in React JS	https://youtu.be/Vmn-ZFBzYHQ	video	92	1	30	t	\N
333	Extra study material	https://www.youtube.com/watch?v=HmH-76_2Ak8	video	45	4	30	t	\N
419	Video Of Use Effect Hook 	https://youtu.be/XvubMV_HyjU	video	91	1	30	t	\N
420	Detailed Doc Of Use Effect Hook	https://drive.google.com/file/d/1_xwN06aSLnQV23w0hdpCmxwhCr3Zf_R0/view?usp=drive_link	pdf	91	2	\N	t	\N
421	Extra Study Material	https://youtu.be/5e9_hp0nh1Q?si=VbD6FQ-mkYzsHHLl	text	91	3	\N	t	\N
146	MCQ Assignment	{"questions":[{"id":1,"text":" What is the main goal of SDLC?","options":[{"id":1,"text":" Only testing software","isCorrect":false},{"id":2,"text":"Designing only the UI","isCorrect":false},{"id":3,"text":"To develop and maintain software","isCorrect":true},{"id":4,"text":" To write test cases","isCorrect":false}]},{"id":2,"text":"STLC begins after which phase?","options":[{"id":1,"text":" Coding","isCorrect":false},{"id":2,"text":"Requirements are finalized","isCorrect":true},{"id":3,"text":"Software is deployed","isCorrect":false},{"id":4,"text":"Client approval","isCorrect":false}]},{"id":3,"text":" Which of these is NOT a phase in STLC?","options":[{"id":1,"text":"Test Case Development","isCorrect":false},{"id":2,"text":" Deployment","isCorrect":true},{"id":3,"text":"Test Execution","isCorrect":false},{"id":4,"text":" Environment Setup","isCorrect":false}]},{"id":4,"text":"Who is mainly involved in STLC?","options":[{"id":1,"text":"Designers","isCorrect":false},{"id":2,"text":"Test Engineers","isCorrect":true},{"id":3,"text":" Developers","isCorrect":false},{"id":4,"text":" Project Managers","isCorrect":false}]},{"id":5,"text":"Which statement is true?","options":[{"id":1,"text":"STLC is the same as SDLC","isCorrect":false},{"id":2,"text":"SDLC is a part of STLC","isCorrect":false},{"id":3,"text":"STLC is a part of SDLC","isCorrect":true},{"id":4,"text":"STLC and SDLC are unrelated","isCorrect":false}]}]}	quiz	31	3	\N	t	{"questions": [{"id": 1, "text": " What is the main goal of SDLC?", "options": [{"id": 1, "text": " Only testing software", "isCorrect": false}, {"id": 2, "text": "Designing only the UI", "isCorrect": false}, {"id": 3, "text": "To develop and maintain software", "isCorrect": true}, {"id": 4, "text": " To write test cases", "isCorrect": false}]}, {"id": 2, "text": "STLC begins after which phase?", "options": [{"id": 1, "text": " Coding", "isCorrect": false}, {"id": 2, "text": "Requirements are finalized", "isCorrect": true}, {"id": 3, "text": "Software is deployed", "isCorrect": false}, {"id": 4, "text": "Client approval", "isCorrect": false}]}, {"id": 3, "text": " Which of these is NOT a phase in STLC?", "options": [{"id": 1, "text": "Test Case Development", "isCorrect": false}, {"id": 2, "text": " Deployment", "isCorrect": true}, {"id": 3, "text": "Test Execution", "isCorrect": false}, {"id": 4, "text": " Environment Setup", "isCorrect": false}]}, {"id": 4, "text": "Who is mainly involved in STLC?", "options": [{"id": 1, "text": "Designers", "isCorrect": false}, {"id": 2, "text": "Test Engineers", "isCorrect": true}, {"id": 3, "text": " Developers", "isCorrect": false}, {"id": 4, "text": " Project Managers", "isCorrect": false}]}, {"id": 5, "text": "Which statement is true?", "options": [{"id": 1, "text": "STLC is the same as SDLC", "isCorrect": false}, {"id": 2, "text": "SDLC is a part of STLC", "isCorrect": false}, {"id": 3, "text": "STLC is a part of SDLC", "isCorrect": true}, {"id": 4, "text": "STLC and SDLC are unrelated", "isCorrect": false}]}]}
334	Extra study Material	https://www.youtube.com/watch?v=HmH-76_2Ak8	video	46	4	30	t	\N
476	New Quiz Lesson	{"questions":[{"id":1,"text":" Q1. What is the main purpose of the useEffect hook in React?","options":[{"id":1,"text":"A) To define styles","isCorrect":false},{"id":2,"text":"B) To perform side effects in components  ","isCorrect":true},{"id":3,"text":"C) To create new components","isCorrect":false},{"id":4,"text":"D) To update props","isCorrect":false}]},{"id":2,"text":"Q2. What happens if you omit the dependency array in useEffect?","options":[{"id":1,"text":" A) The effect never runs","isCorrect":false},{"id":2,"text":"B) The effect runs once","isCorrect":false},{"id":3,"text":"C) The effect runs only when state changes","isCorrect":false},{"id":4,"text":"D) The effect runs after every render  ","isCorrect":true}]},{"id":3,"text":" Q3. How can you run useEffect only once after the component mounts?","options":[{"id":1,"text":" A) Pass no parameters","isCorrect":false},{"id":2,"text":" B) Pass [true] as dependency","isCorrect":false},{"id":3,"text":" C) Pass an empty array as dependency  ","isCorrect":true},{"id":4,"text":" D) Use componentDidMount","isCorrect":false}]},{"id":4,"text":" Q4. Which of the following is a correct use of cleanup in useEffect?","options":[{"id":1,"text":"A) Returning a boolean","isCorrect":false},{"id":2,"text":" B) Calling setState()","isCorrect":false},{"id":3,"text":"C) Returning a function to clean up  ","isCorrect":true},{"id":4,"text":" D) Returning null","isCorrect":false}]},{"id":5,"text":" Q5. In which scenario would you add a variable to the dependency array?","options":[{"id":1,"text":" A) You never add variables","isCorrect":false},{"id":2,"text":" B) When the variable is global","isCorrect":false},{"id":3,"text":" C) When the effect uses that variable ","isCorrect":true},{"id":4,"text":"D) When using useState","isCorrect":false}]}]}	quiz	91	4	\N	t	{"questions": [{"id": 1, "text": " Q1. What is the main purpose of the useEffect hook in React?", "options": [{"id": 1, "text": "A) To define styles", "isCorrect": false}, {"id": 2, "text": "B) To perform side effects in components  ", "isCorrect": true}, {"id": 3, "text": "C) To create new components", "isCorrect": false}, {"id": 4, "text": "D) To update props", "isCorrect": false}]}, {"id": 2, "text": "Q2. What happens if you omit the dependency array in useEffect?", "options": [{"id": 1, "text": " A) The effect never runs", "isCorrect": false}, {"id": 2, "text": "B) The effect runs once", "isCorrect": false}, {"id": 3, "text": "C) The effect runs only when state changes", "isCorrect": false}, {"id": 4, "text": "D) The effect runs after every render  ", "isCorrect": true}]}, {"id": 3, "text": " Q3. How can you run useEffect only once after the component mounts?", "options": [{"id": 1, "text": " A) Pass no parameters", "isCorrect": false}, {"id": 2, "text": " B) Pass [true] as dependency", "isCorrect": false}, {"id": 3, "text": " C) Pass an empty array as dependency  ", "isCorrect": true}, {"id": 4, "text": " D) Use componentDidMount", "isCorrect": false}]}, {"id": 4, "text": " Q4. Which of the following is a correct use of cleanup in useEffect?", "options": [{"id": 1, "text": "A) Returning a boolean", "isCorrect": false}, {"id": 2, "text": " B) Calling setState()", "isCorrect": false}, {"id": 3, "text": "C) Returning a function to clean up  ", "isCorrect": true}, {"id": 4, "text": " D) Returning null", "isCorrect": false}]}, {"id": 5, "text": " Q5. In which scenario would you add a variable to the dependency array?", "options": [{"id": 1, "text": " A) You never add variables", "isCorrect": false}, {"id": 2, "text": " B) When the variable is global", "isCorrect": false}, {"id": 3, "text": " C) When the effect uses that variable ", "isCorrect": true}, {"id": 4, "text": "D) When using useState", "isCorrect": false}]}]}
423	 Detailed Doc List Rendering in React JS	https://drive.google.com/file/d/1ORIGqUWaQ2l8lfUWTkDyZCwtmCLfoutv/view?usp=drive_link	pdf	92	2	\N	t	\N
424	Extra Study Material		text	92	3	\N	t	\N
430	Extra Study Material	https://youtube.com/playlist?list=PLp18NAIKHWnvGWLw9MDCJ0_pi4scgGDTF&si=EpYhCecJrsmifmNa	text	94	3	\N	t	\N
431	Video of Axios in React	https://youtu.be/c4G5JP9SDyQ	video	95	1	30	t	\N
432	 Detailed Doc Axios in React	https://drive.google.com/file/d/1iQN-XbEn4ecq1n1mtckDHbJhsjkuHGQU/view?usp=drive_link	pdf	95	2	\N	t	\N
425	 Video List and Keys in React JS	https://youtu.be/funNzvbIgFk	video	93	1	30	t	\N
426	 Detailed Doc List and Keys in React JS	https://drive.google.com/file/d/1-gQPLMV3ylw1ZBvcg6WOR77XKyOmzAr9/view?usp=drive_link	pdf	93	2	\N	t	\N
427	Extra Study Material	https://youtu.be/bgmiKEPx2pY?si=vv8cbJ97-OV0ibeg	text	93	3	\N	t	\N
428	Video Navigation in React	https://youtu.be/Juf5dIHBAOc	video	94	1	30	t	\N
429	 Detailed Doc of Navigation in React	https://drive.google.com/file/d/1V8wYoSJw0NHKPg84SgQxyMOO32A7z86U/view?usp=drive_link	pdf	94	2	\N	t	\N
433	Extra Study Material	1] https://youtu.be/RQM5UyDrNDc?si=OgM4WQI3PfMDHWf0\n2]https://youtu.be/--Db-ZO-NVM?si=PekUvahoMMHs5WqA\n2]https://youtu.be/4uUwpZOCIqM?si=9XuF14Nfy5UYUsrO	text	95	3	\N	t	\N
434	1]  Doc - Registration Form-using material-ui components 	https://docs.google.com/document/d/1TElN16FuMFV_Z-Sq9TQPwEE96L0VC5be/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	96	1	\N	t	\N
435	Ragistration Form Video	https://youtu.be/Vd8kcLbLItc?si=wJAVjlMhuN-WWDJx	video	96	2	30	t	\N
436	2] Student details form- using own components	1. Understand Material UI \nhttps://docs.google.com/document/d/1tgxbVgFPOVgpCBcr_KTQXGmpO_iv6S3V/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true\n\n2.Which React functionalities should be learned to create a Holiday page\nhttps://docs.google.com/document/d/1219xz7awgRduVfGInmbGHkS-btV_CaWW/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	96	3	\N	t	\N
335	Extra study Material	https://www.youtube.com/watch?v=N8l5b6yQzDg	video	47	4	30	t	\N
336	Extra study material	https://www.youtube.com/watch?v=cDbK14a1-MQ	video	55	4	30	t	\N
337	Extra Study Material	https://www.youtube.com/watch?v=ocuyBvJFOXM	video	56	4	30	t	\N
477	MCQ Assignment 	{"questions":[{"id":1,"text":"Which JavaScript method is most commonly used to create lists of elements in React?","options":[{"id":1,"text":"A. forEach()","isCorrect":false},{"id":2,"text":"B. map()  Γ£à  ΓÇô map() returns a new array and is perfect for generating JSX.","isCorrect":true},{"id":3,"text":"C. filter()","isCorrect":false},{"id":4,"text":"D. reduce()","isCorrect":false}]},{"id":2,"text":"Why should each element in an array have a unique key prop?","options":[{"id":1,"text":" A. To style the element uniquely","isCorrect":false},{"id":2,"text":" B. To help React identify which items changed or moved   ΓÇô Keys enable efficient  diffing.","isCorrect":true},{"id":3,"text":" C. To attach event handlers","isCorrect":false},{"id":4,"text":"D. To make the element focusable","isCorrect":false}]},{"id":3,"text":"What is the safest key to use for a list item fetched from a database?","options":[{"id":1,"text":"A. Its array index","isCorrect":false},{"id":2,"text":"B. A random number on each render","isCorrect":false},{"id":3,"text":"C. The item's primary ID field   ΓÇô Stable, unique, and doesnΓÇÖt change between renders.","isCorrect":true},{"id":4,"text":"D. The length of the array","isCorrect":false}]},{"id":4,"text":" Which technique is recommended for rendering extremely long lists smoothly?","options":[{"id":1,"text":"A. Inline CSS styling","isCorrect":false},{"id":2,"text":" B. List virtualization/windowing    ΓÇô Renders only visible items, reducing DOM load.","isCorrect":true},{"id":3,"text":"C. Using setTimeout delays","isCorrect":false},{"id":4,"text":"D. Wrapping items in <marquee> tags","isCorrect":false}]},{"id":5,"text":"When mapping nested arrays (lists inside lists), which statement is TRUE?","options":[{"id":1,"text":"A. Each level must supply its own unique keys   ΓÇô Both parent and child elements  require distinct keys.","isCorrect":true},{"id":2,"text":"B. Only the outer list needs keys","isCorrect":false},{"id":3,"text":" C. You should always flatten the arrays first","isCorrect":false},{"id":4,"text":" D. React forbids nested maps","isCorrect":false}]}]}	quiz	92	4	\N	t	{"questions": [{"id": 1, "text": "Which JavaScript method is most commonly used to create lists of elements in React?", "options": [{"id": 1, "text": "A. forEach()", "isCorrect": false}, {"id": 2, "text": "B. map()  Γ£à  ΓÇô map() returns a new array and is perfect for generating JSX.", "isCorrect": true}, {"id": 3, "text": "C. filter()", "isCorrect": false}, {"id": 4, "text": "D. reduce()", "isCorrect": false}]}, {"id": 2, "text": "Why should each element in an array have a unique key prop?", "options": [{"id": 1, "text": " A. To style the element uniquely", "isCorrect": false}, {"id": 2, "text": " B. To help React identify which items changed or moved   ΓÇô Keys enable efficient  diffing.", "isCorrect": true}, {"id": 3, "text": " C. To attach event handlers", "isCorrect": false}, {"id": 4, "text": "D. To make the element focusable", "isCorrect": false}]}, {"id": 3, "text": "What is the safest key to use for a list item fetched from a database?", "options": [{"id": 1, "text": "A. Its array index", "isCorrect": false}, {"id": 2, "text": "B. A random number on each render", "isCorrect": false}, {"id": 3, "text": "C. The item's primary ID field   ΓÇô Stable, unique, and doesnΓÇÖt change between renders.", "isCorrect": true}, {"id": 4, "text": "D. The length of the array", "isCorrect": false}]}, {"id": 4, "text": " Which technique is recommended for rendering extremely long lists smoothly?", "options": [{"id": 1, "text": "A. Inline CSS styling", "isCorrect": false}, {"id": 2, "text": " B. List virtualization/windowing    ΓÇô Renders only visible items, reducing DOM load.", "isCorrect": true}, {"id": 3, "text": "C. Using setTimeout delays", "isCorrect": false}, {"id": 4, "text": "D. Wrapping items in <marquee> tags", "isCorrect": false}]}, {"id": 5, "text": "When mapping nested arrays (lists inside lists), which statement is TRUE?", "options": [{"id": 1, "text": "A. Each level must supply its own unique keys   ΓÇô Both parent and child elements  require distinct keys.", "isCorrect": true}, {"id": 2, "text": "B. Only the outer list needs keys", "isCorrect": false}, {"id": 3, "text": " C. You should always flatten the arrays first", "isCorrect": false}, {"id": 4, "text": " D. React forbids nested maps", "isCorrect": false}]}]}
82	Assignment 	{"questions":[{"id":1,"text":"What is the primary purpose of a test case?","options":[{"id":1,"text":" To create user interfaces","isCorrect":false},{"id":2,"text":" To automate database transactions","isCorrect":false},{"id":3,"text":"To verify that software behaves as expected","isCorrect":true},{"id":4,"text":"To design the system architecture","isCorrect":false}]},{"id":2,"text":" Which of the following is NOT typically a component of a test case?","options":[{"id":1,"text":" Test Case ID","isCorrect":false},{"id":2,"text":"Expected Result","isCorrect":false},{"id":3,"text":"Source Code","isCorrect":true},{"id":4,"text":"Test Steps","isCorrect":false}]},{"id":3,"text":"What should be included in the 'Preconditions' field of a test case?","options":[{"id":1,"text":"The test summary","isCorrect":false},{"id":2,"text":"The result after execution","isCorrect":false},{"id":3,"text":"The state required before running the test","isCorrect":true},{"id":4,"text":"The expected error message","isCorrect":false}]},{"id":4,"text":"Which of the following is an example of a good test case title?","options":[{"id":1,"text":"Login","isCorrect":false},{"id":2,"text":"Validate page","isCorrect":false},{"id":3,"text":"Check buttons","isCorrect":false},{"id":4,"text":"Verify login with valid credentials","isCorrect":true}]},{"id":5,"text":"Why is it important to include expected results in a test case?","options":[{"id":1,"text":"To fill out all required fields","isCorrect":false},{"id":2,"text":"To confuse developers","isCorrect":false},{"id":3,"text":"To compare it with actual results for validation","isCorrect":true},{"id":4,"text":"To make the test case shorter","isCorrect":false}]}]}	quiz	12	3	\N	t	{"questions": [{"id": 1, "text": "What is the primary purpose of a test case?", "options": [{"id": 1, "text": " To create user interfaces", "isCorrect": false}, {"id": 2, "text": " To automate database transactions", "isCorrect": false}, {"id": 3, "text": "To verify that software behaves as expected", "isCorrect": true}, {"id": 4, "text": "To design the system architecture", "isCorrect": false}]}, {"id": 2, "text": " Which of the following is NOT typically a component of a test case?", "options": [{"id": 1, "text": " Test Case ID", "isCorrect": false}, {"id": 2, "text": "Expected Result", "isCorrect": false}, {"id": 3, "text": "Source Code", "isCorrect": true}, {"id": 4, "text": "Test Steps", "isCorrect": false}]}, {"id": 3, "text": "What should be included in the 'Preconditions' field of a test case?", "options": [{"id": 1, "text": "The test summary", "isCorrect": false}, {"id": 2, "text": "The result after execution", "isCorrect": false}, {"id": 3, "text": "The state required before running the test", "isCorrect": true}, {"id": 4, "text": "The expected error message", "isCorrect": false}]}, {"id": 4, "text": "Which of the following is an example of a good test case title?", "options": [{"id": 1, "text": "Login", "isCorrect": false}, {"id": 2, "text": "Validate page", "isCorrect": false}, {"id": 3, "text": "Check buttons", "isCorrect": false}, {"id": 4, "text": "Verify login with valid credentials", "isCorrect": true}]}, {"id": 5, "text": "Why is it important to include expected results in a test case?", "options": [{"id": 1, "text": "To fill out all required fields", "isCorrect": false}, {"id": 2, "text": "To confuse developers", "isCorrect": false}, {"id": 3, "text": "To compare it with actual results for validation", "isCorrect": true}, {"id": 4, "text": "To make the test case shorter", "isCorrect": false}]}]}
478	MCQ Assignment	{"questions":[{"id":1,"text":"1. What is the primary purpose of the key prop in a React list?","options":[{"id":1,"text":"A. Styling elements uniquely","isCorrect":false},{"id":2,"text":" B. Tracking user clicks","isCorrect":false},{"id":3,"text":"C. Identifying elements for efficient re-renders  ","isCorrect":true},{"id":4,"text":"D. Setting CSS class dynamically","isCorrect":false}]},{"id":2,"text":"2. Which of the following is the safest way to assign keys in a dynamic list?","options":[{"id":1,"text":" A. key={Math.random()}","isCorrect":false},{"id":2,"text":" B. key={Date.now()}","isCorrect":false},{"id":3,"text":"C. key={index}","isCorrect":false},{"id":4,"text":"D. key={item.id} ","isCorrect":true}]},{"id":3,"text":" 3. When can using array index as a key be acceptable?","options":[{"id":1,"text":" A. When list items have forms","isCorrect":false},{"id":2,"text":" B. When the list does not change order ","isCorrect":true},{"id":3,"text":" C. Always","isCorrect":false},{"id":4,"text":"D. When debugging","isCorrect":false}]},{"id":4,"text":" 4. Where should the key prop be placed when rendering a list of components?","options":[{"id":1,"text":" A. Inside the child component","isCorrect":false},{"id":2,"text":" B. On the parent container","isCorrect":false},{"id":3,"text":"C. On the component in the map() return ","isCorrect":true},{"id":4,"text":"D. It doesnΓÇÖt matter","isCorrect":false}]},{"id":5,"text":"5. What happens if two items in a list have the same key?","options":[{"id":1,"text":" A. React automatically corrects it","isCorrect":false},{"id":2,"text":" B. React renders them in reverse","isCorrect":false},{"id":3,"text":"C. React may render them incorrectly and show warnings ","isCorrect":true},{"id":4,"text":" D. React treats them as the same item intentionally","isCorrect":false}]}]}	quiz	93	4	\N	t	{"questions": [{"id": 1, "text": "1. What is the primary purpose of the key prop in a React list?", "options": [{"id": 1, "text": "A. Styling elements uniquely", "isCorrect": false}, {"id": 2, "text": " B. Tracking user clicks", "isCorrect": false}, {"id": 3, "text": "C. Identifying elements for efficient re-renders  ", "isCorrect": true}, {"id": 4, "text": "D. Setting CSS class dynamically", "isCorrect": false}]}, {"id": 2, "text": "2. Which of the following is the safest way to assign keys in a dynamic list?", "options": [{"id": 1, "text": " A. key={Math.random()}", "isCorrect": false}, {"id": 2, "text": " B. key={Date.now()}", "isCorrect": false}, {"id": 3, "text": "C. key={index}", "isCorrect": false}, {"id": 4, "text": "D. key={item.id} ", "isCorrect": true}]}, {"id": 3, "text": " 3. When can using array index as a key be acceptable?", "options": [{"id": 1, "text": " A. When list items have forms", "isCorrect": false}, {"id": 2, "text": " B. When the list does not change order ", "isCorrect": true}, {"id": 3, "text": " C. Always", "isCorrect": false}, {"id": 4, "text": "D. When debugging", "isCorrect": false}]}, {"id": 4, "text": " 4. Where should the key prop be placed when rendering a list of components?", "options": [{"id": 1, "text": " A. Inside the child component", "isCorrect": false}, {"id": 2, "text": " B. On the parent container", "isCorrect": false}, {"id": 3, "text": "C. On the component in the map() return ", "isCorrect": true}, {"id": 4, "text": "D. It doesnΓÇÖt matter", "isCorrect": false}]}, {"id": 5, "text": "5. What happens if two items in a list have the same key?", "options": [{"id": 1, "text": " A. React automatically corrects it", "isCorrect": false}, {"id": 2, "text": " B. React renders them in reverse", "isCorrect": false}, {"id": 3, "text": "C. React may render them incorrectly and show warnings ", "isCorrect": true}, {"id": 4, "text": " D. React treats them as the same item intentionally", "isCorrect": false}]}]}
251	SQL DCL Command	https://youtu.be/8AgjrT7uvys	video	55	1	30	t	\N
252	Detail Documentation of SQL DCL Command	https://drive.google.com/file/d/1RjUa2Xvt437sSKjAyPeGUIdIG1Ze4070/view?usp=drive_link	pdf	55	2	\N	t	\N
338	Extra Study Material	https://www.youtube.com/watch?v=xNMcnnJ5dBQ	video	57	4	30	t	\N
339	Extra Study Material	https://www.youtube.com/watch?v=7gdo_kq4r7M	video	51	4	30	t	\N
340	Extra Study Material	https://www.youtube.com/watch?v=9NfthspfXEo	video	58	4	30	t	\N
341	Extra Study Material	https://www.youtube.com/watch?v=rUmmKzHWgN8	video	59	4	30	t	\N
342	Extra Study Material	https://www.youtube.com/watch?v=SvJLXj05cow&t=208s	video	60	4	30	t	\N
343	Extra Study Material	https://www.youtube.com/watch?v=s6MH7f3SnsY&t=383s	video	61	4	30	t	\N
200	MCQ Assignment	{"questions":[{"id":1,"text":"What is the primary purpose of using Jira in manual testing?","options":[{"id":1,"text":"To write automation scripts","isCorrect":false},{"id":2,"text":"To track and manage bugs","isCorrect":true},{"id":3,"text":"To build databases","isCorrect":false},{"id":4,"text":"To design UI","isCorrect":false}]},{"id":2,"text":"Which field is NOT typically included when logging a bug in Jira?","options":[{"id":1,"text":"Steps to reproduce","isCorrect":false},{"id":2,"text":"Expected vs. actual result","isCorrect":false},{"id":3,"text":"Favorite color of the tester","isCorrect":true},{"id":4,"text":"Bug severity","isCorrect":false}]},{"id":3,"text":" What is the first step to log a bug in Jira?","options":[{"id":1,"text":"Assign it to the developer","isCorrect":false},{"id":2,"text":"Click ΓÇ£Create IssueΓÇ¥","isCorrect":false},{"id":3,"text":"Write test cases","isCorrect":false},{"id":4,"text":"Login and go to the project dashboard","isCorrect":true}]},{"id":4,"text":"Which of the following best describes a good bug title?","options":[{"id":1,"text":"\\"ItΓÇÖs not working\\"","isCorrect":false},{"id":2,"text":"\\"Login is bad\\"","isCorrect":false},{"id":3,"text":" \\"Login page redirects to blank screen after correct credentials\\"","isCorrect":true},{"id":4,"text":"\\"Fix it please\\"","isCorrect":false}]},{"id":5,"text":"What role does severity play in bug logging?","options":[{"id":1,"text":"It defines the testerΓÇÖs salary","isCorrect":false},{"id":2,"text":"It shows how urgent the fix is","isCorrect":false},{"id":3,"text":" It indicates the impact of the bug","isCorrect":true},{"id":4,"text":" It indicates the impact of the bug","isCorrect":false}]}]}	quiz	38	3	\N	t	{"questions": [{"id": 1, "text": "What is the primary purpose of using Jira in manual testing?", "options": [{"id": 1, "text": "To write automation scripts", "isCorrect": false}, {"id": 2, "text": "To track and manage bugs", "isCorrect": true}, {"id": 3, "text": "To build databases", "isCorrect": false}, {"id": 4, "text": "To design UI", "isCorrect": false}]}, {"id": 2, "text": "Which field is NOT typically included when logging a bug in Jira?", "options": [{"id": 1, "text": "Steps to reproduce", "isCorrect": false}, {"id": 2, "text": "Expected vs. actual result", "isCorrect": false}, {"id": 3, "text": "Favorite color of the tester", "isCorrect": true}, {"id": 4, "text": "Bug severity", "isCorrect": false}]}, {"id": 3, "text": " What is the first step to log a bug in Jira?", "options": [{"id": 1, "text": "Assign it to the developer", "isCorrect": false}, {"id": 2, "text": "Click ΓÇ£Create IssueΓÇ¥", "isCorrect": false}, {"id": 3, "text": "Write test cases", "isCorrect": false}, {"id": 4, "text": "Login and go to the project dashboard", "isCorrect": true}]}, {"id": 4, "text": "Which of the following best describes a good bug title?", "options": [{"id": 1, "text": "\\"ItΓÇÖs not working\\"", "isCorrect": false}, {"id": 2, "text": "\\"Login is bad\\"", "isCorrect": false}, {"id": 3, "text": " \\"Login page redirects to blank screen after correct credentials\\"", "isCorrect": true}, {"id": 4, "text": "\\"Fix it please\\"", "isCorrect": false}]}, {"id": 5, "text": "What role does severity play in bug logging?", "options": [{"id": 1, "text": "It defines the testerΓÇÖs salary", "isCorrect": false}, {"id": 2, "text": "It shows how urgent the fix is", "isCorrect": false}, {"id": 3, "text": " It indicates the impact of the bug", "isCorrect": true}, {"id": 4, "text": " It indicates the impact of the bug", "isCorrect": false}]}]}
206	MCQ Assignment	{"questions":[{"id":1,"text":"What is the primary purpose of responsive testing?","options":[{"id":1,"text":"To test database security","isCorrect":false},{"id":2,"text":" To test how a website behaves on different screen sizes","isCorrect":true},{"id":3,"text":"To optimize server load","isCorrect":false},{"id":4,"text":"To perform load testing","isCorrect":false}]},{"id":2,"text":"Which of the following is NOT a tool used for responsive testing?","options":[{"id":1,"text":"BrowserStack","isCorrect":false},{"id":2,"text":"JMeter","isCorrect":true},{"id":3,"text":"Chrome DevTools","isCorrect":false},{"id":4,"text":"LambdaTest","isCorrect":false}]},{"id":3,"text":"What happens if responsive testing is skipped?","options":[{"id":1,"text":"Users will see an enhanced layout","isCorrect":false},{"id":2,"text":"Users will see an enhanced layout","isCorrect":false},{"id":3,"text":"Layout and features may break on small screens ","isCorrect":true},{"id":4,"text":"Database may crash","isCorrect":false}]},{"id":4,"text":"Which tool allows real-device cloud-based responsive testing?","options":[{"id":1,"text":"MS Paint","isCorrect":false},{"id":2,"text":"Responsively App","isCorrect":false},{"id":3,"text":"BrowserStack","isCorrect":true},{"id":4,"text":"Notepad++","isCorrect":false}]},{"id":5,"text":"Which of the following is a common goal of responsive testing?","options":[{"id":1,"text":"Testing backend logic","isCorrect":false},{"id":2,"text":"Maintaining layout across devices","isCorrect":true},{"id":3,"text":"Generating analytics","isCorrect":false},{"id":4,"text":" Reducing development time","isCorrect":false}]}]}	quiz	40	3	\N	t	{"questions": [{"id": 1, "text": "What is the primary purpose of responsive testing?", "options": [{"id": 1, "text": "To test database security", "isCorrect": false}, {"id": 2, "text": " To test how a website behaves on different screen sizes", "isCorrect": true}, {"id": 3, "text": "To optimize server load", "isCorrect": false}, {"id": 4, "text": "To perform load testing", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is NOT a tool used for responsive testing?", "options": [{"id": 1, "text": "BrowserStack", "isCorrect": false}, {"id": 2, "text": "JMeter", "isCorrect": true}, {"id": 3, "text": "Chrome DevTools", "isCorrect": false}, {"id": 4, "text": "LambdaTest", "isCorrect": false}]}, {"id": 3, "text": "What happens if responsive testing is skipped?", "options": [{"id": 1, "text": "Users will see an enhanced layout", "isCorrect": false}, {"id": 2, "text": "Users will see an enhanced layout", "isCorrect": false}, {"id": 3, "text": "Layout and features may break on small screens ", "isCorrect": true}, {"id": 4, "text": "Database may crash", "isCorrect": false}]}, {"id": 4, "text": "Which tool allows real-device cloud-based responsive testing?", "options": [{"id": 1, "text": "MS Paint", "isCorrect": false}, {"id": 2, "text": "Responsively App", "isCorrect": false}, {"id": 3, "text": "BrowserStack", "isCorrect": true}, {"id": 4, "text": "Notepad++", "isCorrect": false}]}, {"id": 5, "text": "Which of the following is a common goal of responsive testing?", "options": [{"id": 1, "text": "Testing backend logic", "isCorrect": false}, {"id": 2, "text": "Maintaining layout across devices", "isCorrect": true}, {"id": 3, "text": "Generating analytics", "isCorrect": false}, {"id": 4, "text": " Reducing development time", "isCorrect": false}]}]}
11	MCQ Assignment	{"questions":[{"id":1,"text":"what does \\"props\\" stand for in React ?","options":[{"id":1,"text":"Properties","isCorrect":true},{"id":2,"text":"Proper elements","isCorrect":false},{"id":3,"text":"Prototype","isCorrect":false},{"id":4,"text":"Propagate values","isCorrect":false}]},{"id":2,"text":"Which directions do props flow in a React component tree?","options":[{"id":1,"text":" Child to Parent","isCorrect":false},{"id":2,"text":" Parent to Child ","isCorrect":true},{"id":3,"text":"Bidirectional","isCorrect":false},{"id":4,"text":" Sibling to Sibling","isCorrect":false}]},{"id":3,"text":"Can props be modified inside a child component?","options":[{"id":1,"text":"Yes","isCorrect":false},{"id":2,"text":" Only in class components","isCorrect":false},{"id":3,"text":" No","isCorrect":true},{"id":4,"text":" Only if passed as state","isCorrect":false}]},{"id":4,"text":" Which of the following is the correct way to pass a prop in React?","options":[{"id":1,"text":" <MyComponent name='Ravi' /> ","isCorrect":true},{"id":2,"text":"<MyComponent: name='Ravi'>","isCorrect":false},{"id":3,"text":"MyComponent(name='Ravi')","isCorrect":false},{"id":4,"text":"<MyComponent.name='Ravi' />","isCorrect":false}]}]}	quiz	3	3	\N	t	{"questions": [{"id": 1, "text": "what does \\"props\\" stand for in React ?", "options": [{"id": 1, "text": "Properties", "isCorrect": true}, {"id": 2, "text": "Proper elements", "isCorrect": false}, {"id": 3, "text": "Prototype", "isCorrect": false}, {"id": 4, "text": "Propagate values", "isCorrect": false}]}, {"id": 2, "text": "Which directions do props flow in a React component tree?", "options": [{"id": 1, "text": " Child to Parent", "isCorrect": false}, {"id": 2, "text": " Parent to Child ", "isCorrect": true}, {"id": 3, "text": "Bidirectional", "isCorrect": false}, {"id": 4, "text": " Sibling to Sibling", "isCorrect": false}]}, {"id": 3, "text": "Can props be modified inside a child component?", "options": [{"id": 1, "text": "Yes", "isCorrect": false}, {"id": 2, "text": " Only in class components", "isCorrect": false}, {"id": 3, "text": " No", "isCorrect": true}, {"id": 4, "text": " Only if passed as state", "isCorrect": false}]}, {"id": 4, "text": " Which of the following is the correct way to pass a prop in React?", "options": [{"id": 1, "text": " <MyComponent name='Ravi' /> ", "isCorrect": true}, {"id": 2, "text": "<MyComponent: name='Ravi'>", "isCorrect": false}, {"id": 3, "text": "MyComponent(name='Ravi')", "isCorrect": false}, {"id": 4, "text": "<MyComponent.name='Ravi' />", "isCorrect": false}]}]}
385	SQL Joins	https://youtu.be/3XoUuBCYqUU	video	85	1	30	t	\N
386	Detailed Documentation On SQL Joins	https://drive.google.com/file/d/1oNtowIiJLHgEWwEwoEEmOoT1-738G39z/view?usp=drive_link	pdf	85	2	\N	t	\N
387	MCQ Assignment	{"questions":[{"id":1,"text":"What does an INNER JOIN return?","options":[{"id":1,"text":"All rows from the left table only","isCorrect":false},{"id":2,"text":"All rows from the right table only","isCorrect":false},{"id":3,"text":" Only rows with matching values in both tables","isCorrect":true},{"id":4,"text":" All rows from both tables, matched and unmatched","isCorrect":false}]},{"id":2,"text":"In a LEFT JOIN, what is returned when there is no match in the right table?","options":[{"id":1,"text":"No data","isCorrect":false},{"id":2,"text":" The row is excluded","isCorrect":false},{"id":3,"text":"A syntax error","isCorrect":false},{"id":4,"text":"NULL values are returned for the right table columns","isCorrect":true}]},{"id":3,"text":"Which JOIN combines all rows from both tables and fills unmatched fields with NULLs?","options":[{"id":1,"text":" INNER JOIN","isCorrect":false},{"id":2,"text":" LEFT JOIN","isCorrect":false},{"id":3,"text":"RIGHT JOIN","isCorrect":false},{"id":4,"text":"FULL OUTER JOIN","isCorrect":true}]},{"id":4,"text":"What does a CROSS JOIN do?","options":[{"id":1,"text":"Matches rows using a primary and foreign key","isCorrect":false},{"id":2,"text":"Returns only matching records","isCorrect":false},{"id":3,"text":"Returns every combination of rows from both tables","isCorrect":true},{"id":4,"text":"Joins a table to itself","isCorrect":false}]},{"id":5,"text":"Which JOIN is used to relate rows within the same table, like employee-manager relationships?","options":[{"id":1,"text":" RIGHT JOIN","isCorrect":false},{"id":2,"text":"CROSS JOIN","isCorrect":false},{"id":3,"text":"SELF JOIN","isCorrect":true},{"id":4,"text":" INNER JOIN","isCorrect":false}]}]}	quiz	85	3	\N	t	{"questions": [{"id": 1, "text": "What does an INNER JOIN return?", "options": [{"id": 1, "text": "All rows from the left table only", "isCorrect": false}, {"id": 2, "text": "All rows from the right table only", "isCorrect": false}, {"id": 3, "text": " Only rows with matching values in both tables", "isCorrect": true}, {"id": 4, "text": " All rows from both tables, matched and unmatched", "isCorrect": false}]}, {"id": 2, "text": "In a LEFT JOIN, what is returned when there is no match in the right table?", "options": [{"id": 1, "text": "No data", "isCorrect": false}, {"id": 2, "text": " The row is excluded", "isCorrect": false}, {"id": 3, "text": "A syntax error", "isCorrect": false}, {"id": 4, "text": "NULL values are returned for the right table columns", "isCorrect": true}]}, {"id": 3, "text": "Which JOIN combines all rows from both tables and fills unmatched fields with NULLs?", "options": [{"id": 1, "text": " INNER JOIN", "isCorrect": false}, {"id": 2, "text": " LEFT JOIN", "isCorrect": false}, {"id": 3, "text": "RIGHT JOIN", "isCorrect": false}, {"id": 4, "text": "FULL OUTER JOIN", "isCorrect": true}]}, {"id": 4, "text": "What does a CROSS JOIN do?", "options": [{"id": 1, "text": "Matches rows using a primary and foreign key", "isCorrect": false}, {"id": 2, "text": "Returns only matching records", "isCorrect": false}, {"id": 3, "text": "Returns every combination of rows from both tables", "isCorrect": true}, {"id": 4, "text": "Joins a table to itself", "isCorrect": false}]}, {"id": 5, "text": "Which JOIN is used to relate rows within the same table, like employee-manager relationships?", "options": [{"id": 1, "text": " RIGHT JOIN", "isCorrect": false}, {"id": 2, "text": "CROSS JOIN", "isCorrect": false}, {"id": 3, "text": "SELF JOIN", "isCorrect": true}, {"id": 4, "text": " INNER JOIN", "isCorrect": false}]}]}
388	Extra Study Material		video	85	4	30	t	\N
19	MCQ Assignment	{"questions":[{"id":1,"text":" What is the purpose of state in a React component?","options":[{"id":1,"text":"To store global application data","isCorrect":false},{"id":2,"text":"To store static values that donΓÇÖt change","isCorrect":false},{"id":3,"text":" To manage dynamic values and re-render the UI","isCorrect":true},{"id":4,"text":" To pass data between components","isCorrect":false}]},{"id":2,"text":"Which of the following is the correct way to declare a state variable in React?","options":[{"id":1,"text":" let count = useState(0);","isCorrect":false},{"id":2,"text":" var count = useState();","isCorrect":false},{"id":3,"text":" const [count, setCount] = useState(0);","isCorrect":true},{"id":4,"text":" useState(count, setCount)","isCorrect":false}]},{"id":3,"text":" What happens when you directly modify a state variable like count = 5?","options":[{"id":1,"text":" React re-renders the component","isCorrect":false},{"id":2,"text":"The state updates but no re-render occurs","isCorrect":true},{"id":3,"text":" An error is thrown","isCorrect":false},{"id":4,"text":" It resets the state to default","isCorrect":false}]},{"id":4,"text":" What is the difference between props and state in React?","options":[{"id":1,"text":" Both are used for styling","isCorrect":false},{"id":2,"text":" Props can change, state cannot","isCorrect":false},{"id":3,"text":"State is passed down, props are not","isCorrect":false},{"id":4,"text":"Props are passed to components, state is managed inside components","isCorrect":true}]},{"id":5,"text":"Which React hook is used to manage state in functional components?","options":[{"id":1,"text":" useEffect","isCorrect":false},{"id":2,"text":" useRef","isCorrect":false},{"id":3,"text":" useContext","isCorrect":false},{"id":4,"text":" useState","isCorrect":true}]}]}	quiz	4	3	\N	t	{"questions": [{"id": 1, "text": " What is the purpose of state in a React component?", "options": [{"id": 1, "text": "To store global application data", "isCorrect": false}, {"id": 2, "text": "To store static values that donΓÇÖt change", "isCorrect": false}, {"id": 3, "text": " To manage dynamic values and re-render the UI", "isCorrect": true}, {"id": 4, "text": " To pass data between components", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is the correct way to declare a state variable in React?", "options": [{"id": 1, "text": " let count = useState(0);", "isCorrect": false}, {"id": 2, "text": " var count = useState();", "isCorrect": false}, {"id": 3, "text": " const [count, setCount] = useState(0);", "isCorrect": true}, {"id": 4, "text": " useState(count, setCount)", "isCorrect": false}]}, {"id": 3, "text": " What happens when you directly modify a state variable like count = 5?", "options": [{"id": 1, "text": " React re-renders the component", "isCorrect": false}, {"id": 2, "text": "The state updates but no re-render occurs", "isCorrect": true}, {"id": 3, "text": " An error is thrown", "isCorrect": false}, {"id": 4, "text": " It resets the state to default", "isCorrect": false}]}, {"id": 4, "text": " What is the difference between props and state in React?", "options": [{"id": 1, "text": " Both are used for styling", "isCorrect": false}, {"id": 2, "text": " Props can change, state cannot", "isCorrect": false}, {"id": 3, "text": "State is passed down, props are not", "isCorrect": false}, {"id": 4, "text": "Props are passed to components, state is managed inside components", "isCorrect": true}]}, {"id": 5, "text": "Which React hook is used to manage state in functional components?", "options": [{"id": 1, "text": " useEffect", "isCorrect": false}, {"id": 2, "text": " useRef", "isCorrect": false}, {"id": 3, "text": " useContext", "isCorrect": false}, {"id": 4, "text": " useState", "isCorrect": true}]}]}
400	Extra study material	https://www.youtube.com/watch?v=a5CgfS0Y4Uc	video	44	4	30	t	\N
263	SQL Aggregate Functions	https://youtu.be/vHdRPh3O25o	video	58	1	30	t	\N
264	Detailed Documentation on Aggregate Functions	https://drive.google.com/file/d/1TTUF4lXw7vUHGjU6Niqxk2FeVRNSjPj0/view?usp=drive_link	pdf	58	2	\N	t	\N
265	SQL Views	https://youtu.be/pyZ_QumLlnY	video	59	1	30	t	\N
266	Detailed Documentation on SQL Views	https://drive.google.com/file/d/17imm42GsU9lGQP_mR5i7cjKlJRLZo-bQ/view?usp=drive_link	pdf	59	2	\N	t	\N
267	SQL Clauses	https://youtu.be/3TEld0Ovqzk	video	60	1	30	t	\N
268	Detailed Documentation on SQL Clauses	https://drive.google.com/file/d/14i2E1IbE68e8mxJr8374cZVG86FnLSft/view?usp=drive_link	pdf	60	2	\N	t	\N
269	 SQL Relationship	https://youtu.be/hn80JiwlQco	video	61	1	30	t	\N
271	Stored Procedure 1	https://youtu.be/FlbfX6kI2EA	video	62	1	30	t	\N
272	Detailed Documentation on Stored Procedure 1	https://drive.google.com/file/d/1pxe4eN0sAKCTHhDGqM19nWOcT_0vCFPf/view?usp=drive_link	pdf	62	2	\N	t	\N
273	Stored Procedure 2	https://youtu.be/OnRstJvkbEc	video	63	1	30	t	\N
274	Detailed Documentation on Stored Procedure 2	https://drive.google.com/file/d/10hMOzr3Xd083ThsYUupWcELzIpGZOn83/view?usp=drive_link	pdf	63	2	\N	t	\N
275	Database Restoration	https://youtu.be/-KRd7U9t8yk	video	64	1	30	t	\N
276	Detailed Documentation on Database Restoration		pdf	64	2	\N	t	\N
270	Detailed Documentation on  SQL Relationship	https://drive.google.com/file/d/1Bgz2rGSqPdlt1OcRunVwsYSJpzvWxv5_/view?usp=drive_link	pdf	61	2	\N	t	\N
282	MCQ Assignment	{"questions":[{"id":1,"text":" Which clause determines which columns are displayed in the result?","options":[{"id":1,"text":" WHERE","isCorrect":false},{"id":2,"text":" FROM","isCorrect":false},{"id":3,"text":" SELECT","isCorrect":true},{"id":4,"text":"GROUP BY","isCorrect":false}]},{"id":2,"text":"What is the correct clause to group rows in SQL?","options":[{"id":1,"text":"GROUPED","isCorrect":false},{"id":2,"text":" GROUP BY","isCorrect":true},{"id":3,"text":" ORDER BY","isCorrect":false},{"id":4,"text":" JOIN","isCorrect":false}]},{"id":3,"text":"Which clause is used to filter rows before aggregation?","options":[{"id":1,"text":" WHERE","isCorrect":true},{"id":2,"text":"HAVING","isCorrect":false},{"id":3,"text":"SELECT","isCorrect":false},{"id":4,"text":"LIMIT","isCorrect":false}]},{"id":4,"text":" What is the difference between HAVING and WHERE?","options":[{"id":1,"text":"HAVING works before SELECT","isCorrect":false},{"id":2,"text":" HAVING filters rows directly","isCorrect":false},{"id":3,"text":"HAVING filters grouped records","isCorrect":true},{"id":4,"text":"They are interchangeable","isCorrect":false}]},{"id":5,"text":" What does the LIMIT clause do in SQL?","options":[{"id":1,"text":" Limits column display","isCorrect":false},{"id":2,"text":" Limits query execution time","isCorrect":false},{"id":3,"text":"Limits number of rows returned ","isCorrect":true},{"id":4,"text":" Limits filtering options","isCorrect":false}]}]}	quiz	60	3	\N	t	{"questions": [{"id": 1, "text": " Which clause determines which columns are displayed in the result?", "options": [{"id": 1, "text": " WHERE", "isCorrect": false}, {"id": 2, "text": " FROM", "isCorrect": false}, {"id": 3, "text": " SELECT", "isCorrect": true}, {"id": 4, "text": "GROUP BY", "isCorrect": false}]}, {"id": 2, "text": "What is the correct clause to group rows in SQL?", "options": [{"id": 1, "text": "GROUPED", "isCorrect": false}, {"id": 2, "text": " GROUP BY", "isCorrect": true}, {"id": 3, "text": " ORDER BY", "isCorrect": false}, {"id": 4, "text": " JOIN", "isCorrect": false}]}, {"id": 3, "text": "Which clause is used to filter rows before aggregation?", "options": [{"id": 1, "text": " WHERE", "isCorrect": true}, {"id": 2, "text": "HAVING", "isCorrect": false}, {"id": 3, "text": "SELECT", "isCorrect": false}, {"id": 4, "text": "LIMIT", "isCorrect": false}]}, {"id": 4, "text": " What is the difference between HAVING and WHERE?", "options": [{"id": 1, "text": "HAVING works before SELECT", "isCorrect": false}, {"id": 2, "text": " HAVING filters rows directly", "isCorrect": false}, {"id": 3, "text": "HAVING filters grouped records", "isCorrect": true}, {"id": 4, "text": "They are interchangeable", "isCorrect": false}]}, {"id": 5, "text": " What does the LIMIT clause do in SQL?", "options": [{"id": 1, "text": " Limits column display", "isCorrect": false}, {"id": 2, "text": " Limits query execution time", "isCorrect": false}, {"id": 3, "text": "Limits number of rows returned ", "isCorrect": true}, {"id": 4, "text": " Limits filtering options", "isCorrect": false}]}]}
344	Extra Study Material	https://www.youtube.com/watch?v=5O2OuN1ougU	video	65	4	30	t	\N
345	Extra study Material	https://www.youtube.com/watch?v=Clp-UzIRoYE&t=443s	video	66	4	30	t	\N
346	Extra study Material	https://www.youtube.com/watch?v=ntsigyCkCas	video	68	4	30	t	\N
418	Extra Study Material	Refer this video Use State hook in React :-\nhttps://youtu.be/4MkBPTfwP60?si=cCWXVJi5fFlbPo2M\n	text	90	3	\N	t	\N
479	MCQ Assignment 	{"questions":[{"id":1,"text":"Q1: Which component is essential to enable routing in a React app?","options":[{"id":1,"text":" A) <AppRouter>","isCorrect":false},{"id":2,"text":"B) <RouteWrapper>","isCorrect":false},{"id":3,"text":"C) <BrowserRouter>","isCorrect":true},{"id":4,"text":" D) <Navigation>","isCorrect":false}]},{"id":2,"text":" Q2: What is the benefit of using <Link> instead of <a>?","options":[{"id":1,"text":"A) <Link> is shorter","isCorrect":false},{"id":2,"text":"B) <Link> prevents page reload ","isCorrect":true},{"id":3,"text":"C) <Link> adds SEO","isCorrect":false},{"id":4,"text":" D) <Link> supports dropdowns","isCorrect":false}]},{"id":3,"text":" Q3: How do you access a dynamic parameter in the route /user/:id?","options":[{"id":1,"text":"A) useNavigate()","isCorrect":false},{"id":2,"text":"B) useParams()","isCorrect":true},{"id":3,"text":" C) useRouter()","isCorrect":false},{"id":4,"text":"D) useLocation()","isCorrect":false}]},{"id":4,"text":" Q4: What is a proper way to navigate programmatically in React Router?","options":[{"id":1,"text":" A) history.push()","isCorrect":false},{"id":2,"text":" B) useRoute()","isCorrect":false},{"id":3,"text":"C) useNavigate()","isCorrect":true},{"id":4,"text":" D) routeTo()","isCorrect":false}]},{"id":5,"text":"Q5: What does lazy loading in routing help with?","options":[{"id":1,"text":" A) Improves CSS performance","isCorrect":false},{"id":2,"text":" B) Speeds up server response","isCorrect":false},{"id":3,"text":"C) Reduces initial bundle size","isCorrect":true},{"id":4,"text":" D) Adds more animations","isCorrect":false}]}]}	quiz	94	4	\N	t	{"questions": [{"id": 1, "text": "Q1: Which component is essential to enable routing in a React app?", "options": [{"id": 1, "text": " A) <AppRouter>", "isCorrect": false}, {"id": 2, "text": "B) <RouteWrapper>", "isCorrect": false}, {"id": 3, "text": "C) <BrowserRouter>", "isCorrect": true}, {"id": 4, "text": " D) <Navigation>", "isCorrect": false}]}, {"id": 2, "text": " Q2: What is the benefit of using <Link> instead of <a>?", "options": [{"id": 1, "text": "A) <Link> is shorter", "isCorrect": false}, {"id": 2, "text": "B) <Link> prevents page reload ", "isCorrect": true}, {"id": 3, "text": "C) <Link> adds SEO", "isCorrect": false}, {"id": 4, "text": " D) <Link> supports dropdowns", "isCorrect": false}]}, {"id": 3, "text": " Q3: How do you access a dynamic parameter in the route /user/:id?", "options": [{"id": 1, "text": "A) useNavigate()", "isCorrect": false}, {"id": 2, "text": "B) useParams()", "isCorrect": true}, {"id": 3, "text": " C) useRouter()", "isCorrect": false}, {"id": 4, "text": "D) useLocation()", "isCorrect": false}]}, {"id": 4, "text": " Q4: What is a proper way to navigate programmatically in React Router?", "options": [{"id": 1, "text": " A) history.push()", "isCorrect": false}, {"id": 2, "text": " B) useRoute()", "isCorrect": false}, {"id": 3, "text": "C) useNavigate()", "isCorrect": true}, {"id": 4, "text": " D) routeTo()", "isCorrect": false}]}, {"id": 5, "text": "Q5: What does lazy loading in routing help with?", "options": [{"id": 1, "text": " A) Improves CSS performance", "isCorrect": false}, {"id": 2, "text": " B) Speeds up server response", "isCorrect": false}, {"id": 3, "text": "C) Reduces initial bundle size", "isCorrect": true}, {"id": 4, "text": " D) Adds more animations", "isCorrect": false}]}]}
350	MVC (Model View Controller) in .NET API	https://youtu.be/KE5SK-519H4	video	71	1	30	t	\N
393	SQL Joins	https://youtu.be/3XoUuBCYqUU	video	86	1	30	t	\N
394	Detailed Documentation On SQL Joins	https://drive.google.com/file/d/1oNtowIiJLHgEWwEwoEEmOoT1-738G39z/view?usp=drive_link	pdf	86	2	\N	t	\N
351	Detailed Documentation on MVC (Model View Controller)	https://drive.google.com/file/d/1g4LgItD_pqwO-Rna_cOuAvKgJWwSlSJC/view?usp=drive_link	pdf	71	2	\N	t	\N
438	1]UserStory & Testcase Of Holiday Feature	1]UserStory & Testcase Of Holiday Feature\nhttps://docs.google.com/spreadsheets/d/13DmPo_R7QfvwUFsjQOpldhm0I8D0dHcz/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true\n\n	pdf	97	1	\N	t	\N
395	MCQ Assignment	{"questions":[{"id":1,"text":"What does an INNER JOIN return?","options":[{"id":1,"text":"All rows from the left table only","isCorrect":false},{"id":2,"text":"All rows from the right table only","isCorrect":false},{"id":3,"text":" Only rows with matching values in both tables","isCorrect":true},{"id":4,"text":" All rows from both tables, matched and unmatched","isCorrect":false}]},{"id":2,"text":"In a LEFT JOIN, what is returned when there is no match in the right table?","options":[{"id":1,"text":"No data","isCorrect":false},{"id":2,"text":" The row is excluded","isCorrect":false},{"id":3,"text":"A syntax error","isCorrect":false},{"id":4,"text":"NULL values are returned for the right table columns","isCorrect":true}]},{"id":3,"text":"Which JOIN combines all rows from both tables and fills unmatched fields with NULLs?","options":[{"id":1,"text":" INNER JOIN","isCorrect":false},{"id":2,"text":" LEFT JOIN","isCorrect":false},{"id":3,"text":"RIGHT JOIN","isCorrect":false},{"id":4,"text":"FULL OUTER JOIN","isCorrect":true}]},{"id":4,"text":"What does a CROSS JOIN do?","options":[{"id":1,"text":"Matches rows using a primary and foreign key","isCorrect":false},{"id":2,"text":"Returns only matching records","isCorrect":false},{"id":3,"text":"Returns every combination of rows from both tables","isCorrect":true},{"id":4,"text":"Joins a table to itself","isCorrect":false}]},{"id":5,"text":"Which JOIN is used to relate rows within the same table, like employee-manager relationships?","options":[{"id":1,"text":" RIGHT JOIN","isCorrect":false},{"id":2,"text":"CROSS JOIN","isCorrect":false},{"id":3,"text":"SELF JOIN","isCorrect":true},{"id":4,"text":" INNER JOIN","isCorrect":false}]}]}	quiz	86	3	\N	t	{"questions": [{"id": 1, "text": "What does an INNER JOIN return?", "options": [{"id": 1, "text": "All rows from the left table only", "isCorrect": false}, {"id": 2, "text": "All rows from the right table only", "isCorrect": false}, {"id": 3, "text": " Only rows with matching values in both tables", "isCorrect": true}, {"id": 4, "text": " All rows from both tables, matched and unmatched", "isCorrect": false}]}, {"id": 2, "text": "In a LEFT JOIN, what is returned when there is no match in the right table?", "options": [{"id": 1, "text": "No data", "isCorrect": false}, {"id": 2, "text": " The row is excluded", "isCorrect": false}, {"id": 3, "text": "A syntax error", "isCorrect": false}, {"id": 4, "text": "NULL values are returned for the right table columns", "isCorrect": true}]}, {"id": 3, "text": "Which JOIN combines all rows from both tables and fills unmatched fields with NULLs?", "options": [{"id": 1, "text": " INNER JOIN", "isCorrect": false}, {"id": 2, "text": " LEFT JOIN", "isCorrect": false}, {"id": 3, "text": "RIGHT JOIN", "isCorrect": false}, {"id": 4, "text": "FULL OUTER JOIN", "isCorrect": true}]}, {"id": 4, "text": "What does a CROSS JOIN do?", "options": [{"id": 1, "text": "Matches rows using a primary and foreign key", "isCorrect": false}, {"id": 2, "text": "Returns only matching records", "isCorrect": false}, {"id": 3, "text": "Returns every combination of rows from both tables", "isCorrect": true}, {"id": 4, "text": "Joins a table to itself", "isCorrect": false}]}, {"id": 5, "text": "Which JOIN is used to relate rows within the same table, like employee-manager relationships?", "options": [{"id": 1, "text": " RIGHT JOIN", "isCorrect": false}, {"id": 2, "text": "CROSS JOIN", "isCorrect": false}, {"id": 3, "text": "SELF JOIN", "isCorrect": true}, {"id": 4, "text": " INNER JOIN", "isCorrect": false}]}]}
396	Extra Study Material		video	86	4	30	t	\N
404	Extra Study Material	https://youtu.be/H6988OpZKTU?si=D4WAfNFPzrAlKxk8	video	87	4	30	t	\N
401	SQL Joins	https://youtu.be/3XoUuBCYqUU	video	87	1	30	t	\N
281	MCQ Assignment	{"questions":[{"id":1,"text":"Which function would you use to calculate the total sales?","options":[{"id":1,"text":"COUNT()","isCorrect":false},{"id":2,"text":"AVG()","isCorrect":false},{"id":3,"text":" SUM()","isCorrect":true},{"id":4,"text":"MAX()","isCorrect":false}]},{"id":2,"text":"What does COUNT(email) return?","options":[{"id":1,"text":"Total rows in the table","isCorrect":false},{"id":2,"text":" Total rows where email is NOT NULL","isCorrect":true},{"id":3,"text":" Length of email addresses","isCorrect":false},{"id":4,"text":" All email domains","isCorrect":false}]},{"id":3,"text":"Which of the following functions ignores NULLs by default?","options":[{"id":1,"text":"COUNT(*)","isCorrect":false},{"id":2,"text":" SUM()","isCorrect":false},{"id":3,"text":" AVG()","isCorrect":true},{"id":4,"text":"MAX()","isCorrect":false}]},{"id":4,"text":"What will this query return?  SELECT MAX(salary), MIN(salary) FROM employees;","options":[{"id":1,"text":" Total salary  ","isCorrect":false},{"id":2,"text":"All salary values ","isCorrect":false},{"id":3,"text":" Highest and lowest salary","isCorrect":true},{"id":4,"text":"Average salary","isCorrect":false}]}]}	quiz	58	3	\N	t	{"questions": [{"id": 1, "text": "Which function would you use to calculate the total sales?", "options": [{"id": 1, "text": "COUNT()", "isCorrect": false}, {"id": 2, "text": "AVG()", "isCorrect": false}, {"id": 3, "text": " SUM()", "isCorrect": true}, {"id": 4, "text": "MAX()", "isCorrect": false}]}, {"id": 2, "text": "What does COUNT(email) return?", "options": [{"id": 1, "text": "Total rows in the table", "isCorrect": false}, {"id": 2, "text": " Total rows where email is NOT NULL", "isCorrect": true}, {"id": 3, "text": " Length of email addresses", "isCorrect": false}, {"id": 4, "text": " All email domains", "isCorrect": false}]}, {"id": 3, "text": "Which of the following functions ignores NULLs by default?", "options": [{"id": 1, "text": "COUNT(*)", "isCorrect": false}, {"id": 2, "text": " SUM()", "isCorrect": false}, {"id": 3, "text": " AVG()", "isCorrect": true}, {"id": 4, "text": "MAX()", "isCorrect": false}]}, {"id": 4, "text": "What will this query return?  SELECT MAX(salary), MIN(salary) FROM employees;", "options": [{"id": 1, "text": " Total salary  ", "isCorrect": false}, {"id": 2, "text": "All salary values ", "isCorrect": false}, {"id": 3, "text": " Highest and lowest salary", "isCorrect": true}, {"id": 4, "text": "Average salary", "isCorrect": false}]}]}
402	Detailed Documentation On SQL Joins	https://drive.google.com/file/d/1oNtowIiJLHgEWwEwoEEmOoT1-738G39z/view?usp=drive_link	pdf	87	2	\N	t	\N
403	MCQ Assignment	{"questions":[{"id":1,"text":"What does an INNER JOIN return?","options":[{"id":1,"text":"All rows from the left table only","isCorrect":false},{"id":2,"text":"All rows from the right table only","isCorrect":false},{"id":3,"text":" Only rows with matching values in both tables","isCorrect":true},{"id":4,"text":" All rows from both tables, matched and unmatched","isCorrect":false}]},{"id":2,"text":"In a LEFT JOIN, what is returned when there is no match in the right table?","options":[{"id":1,"text":"No data","isCorrect":false},{"id":2,"text":" The row is excluded","isCorrect":false},{"id":3,"text":"A syntax error","isCorrect":false},{"id":4,"text":"NULL values are returned for the right table columns","isCorrect":true}]},{"id":3,"text":"Which JOIN combines all rows from both tables and fills unmatched fields with NULLs?","options":[{"id":1,"text":" INNER JOIN","isCorrect":false},{"id":2,"text":" LEFT JOIN","isCorrect":false},{"id":3,"text":"RIGHT JOIN","isCorrect":false},{"id":4,"text":"FULL OUTER JOIN","isCorrect":true}]},{"id":4,"text":"What does a CROSS JOIN do?","options":[{"id":1,"text":"Matches rows using a primary and foreign key","isCorrect":false},{"id":2,"text":"Returns only matching records","isCorrect":false},{"id":3,"text":"Returns every combination of rows from both tables","isCorrect":true},{"id":4,"text":"Joins a table to itself","isCorrect":false}]},{"id":5,"text":"Which JOIN is used to relate rows within the same table, like employee-manager relationships?","options":[{"id":1,"text":" RIGHT JOIN","isCorrect":false},{"id":2,"text":"CROSS JOIN","isCorrect":false},{"id":3,"text":"SELF JOIN","isCorrect":true},{"id":4,"text":" INNER JOIN","isCorrect":false}]}]}	quiz	87	3	\N	t	{"questions": [{"id": 1, "text": "What does an INNER JOIN return?", "options": [{"id": 1, "text": "All rows from the left table only", "isCorrect": false}, {"id": 2, "text": "All rows from the right table only", "isCorrect": false}, {"id": 3, "text": " Only rows with matching values in both tables", "isCorrect": true}, {"id": 4, "text": " All rows from both tables, matched and unmatched", "isCorrect": false}]}, {"id": 2, "text": "In a LEFT JOIN, what is returned when there is no match in the right table?", "options": [{"id": 1, "text": "No data", "isCorrect": false}, {"id": 2, "text": " The row is excluded", "isCorrect": false}, {"id": 3, "text": "A syntax error", "isCorrect": false}, {"id": 4, "text": "NULL values are returned for the right table columns", "isCorrect": true}]}, {"id": 3, "text": "Which JOIN combines all rows from both tables and fills unmatched fields with NULLs?", "options": [{"id": 1, "text": " INNER JOIN", "isCorrect": false}, {"id": 2, "text": " LEFT JOIN", "isCorrect": false}, {"id": 3, "text": "RIGHT JOIN", "isCorrect": false}, {"id": 4, "text": "FULL OUTER JOIN", "isCorrect": true}]}, {"id": 4, "text": "What does a CROSS JOIN do?", "options": [{"id": 1, "text": "Matches rows using a primary and foreign key", "isCorrect": false}, {"id": 2, "text": "Returns only matching records", "isCorrect": false}, {"id": 3, "text": "Returns every combination of rows from both tables", "isCorrect": true}, {"id": 4, "text": "Joins a table to itself", "isCorrect": false}]}, {"id": 5, "text": "Which JOIN is used to relate rows within the same table, like employee-manager relationships?", "options": [{"id": 1, "text": " RIGHT JOIN", "isCorrect": false}, {"id": 2, "text": "CROSS JOIN", "isCorrect": false}, {"id": 3, "text": "SELF JOIN", "isCorrect": true}, {"id": 4, "text": " INNER JOIN", "isCorrect": false}]}]}
284	MCQ Assignment	{"questions":[{"id":1,"text":"What is the primary purpose of database restoration?","options":[{"id":1,"text":" Increase performance","isCorrect":false},{"id":2,"text":" Backup encryption","isCorrect":false},{"id":3,"text":"Recover from failure or data loss","isCorrect":true},{"id":4,"text":" Improve indexing","isCorrect":false}]},{"id":2,"text":" Which of the following backups is used to restore data to a specific point in time?","options":[{"id":1,"text":" Full Backup","isCorrect":false},{"id":2,"text":"Differential Backup","isCorrect":false},{"id":3,"text":" Transaction Log Backup","isCorrect":true},{"id":4,"text":" Incremental Backup","isCorrect":false}]},{"id":3,"text":"Which command is used in SQL Server to restore a database?","options":[{"id":1,"text":"BACKUP DATABASE","isCorrect":false},{"id":2,"text":" INSERT INTO RESTORE","isCorrect":false},{"id":3,"text":"RESTORE DATABASE","isCorrect":true},{"id":4,"text":"CREATE DATABASE","isCorrect":false}]},{"id":4,"text":"Which of these tools is commonly used for restoring Oracle databases?","options":[{"id":1,"text":"SSMS","isCorrect":false},{"id":2,"text":" RMAN","isCorrect":true},{"id":3,"text":"MySQL CLI","isCorrect":false},{"id":4,"text":" SQLite Studio","isCorrect":false}]},{"id":5,"text":"What should be done before performing restoration on a production database?","options":[{"id":1,"text":"Run DROP DATABASE","isCorrect":false},{"id":2,"text":"Disable user access permanently","isCorrect":false},{"id":3,"text":"Test the restoration on a development environment","isCorrect":true},{"id":4,"text":"Reinstall the DBMS","isCorrect":false}]}]}	quiz	64	3	\N	t	{"questions": [{"id": 1, "text": "What is the primary purpose of database restoration?", "options": [{"id": 1, "text": " Increase performance", "isCorrect": false}, {"id": 2, "text": " Backup encryption", "isCorrect": false}, {"id": 3, "text": "Recover from failure or data loss", "isCorrect": true}, {"id": 4, "text": " Improve indexing", "isCorrect": false}]}, {"id": 2, "text": " Which of the following backups is used to restore data to a specific point in time?", "options": [{"id": 1, "text": " Full Backup", "isCorrect": false}, {"id": 2, "text": "Differential Backup", "isCorrect": false}, {"id": 3, "text": " Transaction Log Backup", "isCorrect": true}, {"id": 4, "text": " Incremental Backup", "isCorrect": false}]}, {"id": 3, "text": "Which command is used in SQL Server to restore a database?", "options": [{"id": 1, "text": "BACKUP DATABASE", "isCorrect": false}, {"id": 2, "text": " INSERT INTO RESTORE", "isCorrect": false}, {"id": 3, "text": "RESTORE DATABASE", "isCorrect": true}, {"id": 4, "text": "CREATE DATABASE", "isCorrect": false}]}, {"id": 4, "text": "Which of these tools is commonly used for restoring Oracle databases?", "options": [{"id": 1, "text": "SSMS", "isCorrect": false}, {"id": 2, "text": " RMAN", "isCorrect": true}, {"id": 3, "text": "MySQL CLI", "isCorrect": false}, {"id": 4, "text": " SQLite Studio", "isCorrect": false}]}, {"id": 5, "text": "What should be done before performing restoration on a production database?", "options": [{"id": 1, "text": "Run DROP DATABASE", "isCorrect": false}, {"id": 2, "text": "Disable user access permanently", "isCorrect": false}, {"id": 3, "text": "Test the restoration on a development environment", "isCorrect": true}, {"id": 4, "text": "Reinstall the DBMS", "isCorrect": false}]}]}
249	MCQ Assignment	{"questions":[{"id":1,"text":" Which data type is used to store whole numbers?","options":[{"id":1,"text":" VARCHAR","isCorrect":false},{"id":2,"text":"DECIMAL","isCorrect":false},{"id":3,"text":"INT","isCorrect":true},{"id":4,"text":"CHAR","isCorrect":false}]},{"id":2,"text":" Which data type is suitable for storing long paragraphs?","options":[{"id":1,"text":"CHAR","isCorrect":false},{"id":2,"text":"INT","isCorrect":false},{"id":3,"text":"TEXT","isCorrect":true},{"id":4,"text":"BOOLEAN","isCorrect":false}]},{"id":3,"text":" What does DECIMAL(8,2) represent?","options":[{"id":1,"text":" 8-digit number with 2 decimal places","isCorrect":true},{"id":2,"text":" 2-digit number with 8 decimals","isCorrect":false},{"id":3,"text":" 10-digit integer","isCorrect":false},{"id":4,"text":" 8 character string","isCorrect":false}]},{"id":4,"text":" Which data type stores true/false values in SQL?","options":[{"id":1,"text":" TEXT","isCorrect":false},{"id":2,"text":"BOOLEAN","isCorrect":true},{"id":3,"text":"FLOAT","isCorrect":false},{"id":4,"text":"VARCHAR","isCorrect":false}]},{"id":5,"text":" Which is a valid DATE format in SQL?","options":[{"id":1,"text":" '10/04/2025'","isCorrect":false},{"id":2,"text":"'April 10, 2025'","isCorrect":false},{"id":3,"text":" '2025-04-10'","isCorrect":true},{"id":4,"text":"'04-10-2025'","isCorrect":false}]}]}	quiz	46	3	\N	t	{"questions": [{"id": 1, "text": " Which data type is used to store whole numbers?", "options": [{"id": 1, "text": " VARCHAR", "isCorrect": false}, {"id": 2, "text": "DECIMAL", "isCorrect": false}, {"id": 3, "text": "INT", "isCorrect": true}, {"id": 4, "text": "CHAR", "isCorrect": false}]}, {"id": 2, "text": " Which data type is suitable for storing long paragraphs?", "options": [{"id": 1, "text": "CHAR", "isCorrect": false}, {"id": 2, "text": "INT", "isCorrect": false}, {"id": 3, "text": "TEXT", "isCorrect": true}, {"id": 4, "text": "BOOLEAN", "isCorrect": false}]}, {"id": 3, "text": " What does DECIMAL(8,2) represent?", "options": [{"id": 1, "text": " 8-digit number with 2 decimal places", "isCorrect": true}, {"id": 2, "text": " 2-digit number with 8 decimals", "isCorrect": false}, {"id": 3, "text": " 10-digit integer", "isCorrect": false}, {"id": 4, "text": " 8 character string", "isCorrect": false}]}, {"id": 4, "text": " Which data type stores true/false values in SQL?", "options": [{"id": 1, "text": " TEXT", "isCorrect": false}, {"id": 2, "text": "BOOLEAN", "isCorrect": true}, {"id": 3, "text": "FLOAT", "isCorrect": false}, {"id": 4, "text": "VARCHAR", "isCorrect": false}]}, {"id": 5, "text": " Which is a valid DATE format in SQL?", "options": [{"id": 1, "text": " '10/04/2025'", "isCorrect": false}, {"id": 2, "text": "'April 10, 2025'", "isCorrect": false}, {"id": 3, "text": " '2025-04-10'", "isCorrect": true}, {"id": 4, "text": "'04-10-2025'", "isCorrect": false}]}]}
445	D].ADD HOLIDAY - Api Binding For Two Tables Results	D].ADD HOLIDAY - Api Binding For Two Tables Results\nhttps://docs.google.com/document/d/1g2jg1gO3fAbeHHgBx91Duuj06-bEWrgD/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	8	\N	t	\N
446	E].Add Holiday Form Validation	E].Add Holiday Form Validation\nhttps://docs.google.com/document/d/1H36Lon74iB8MQjS7vMcsWTzA8sO_UMqo/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	9	\N	t	\N
447	E].Delete Holiday	E].Delete Holiday\nhttps://docs.google.com/document/d/1FbFgZgt6yn90dTvP045ApwZ9mpVMp_cq/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	10	\N	t	\N
450	H] Dropdown default section	H] Dropdown default section\nhttps://docs.google.com/document/d/1FNMA265i7WaCB6ug8O4nwYJqeF0mz5No/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	13	\N	t	\N
453	K] Searchable Dropdown	https://docs.google.com/document/d/1eePozm52LNcYgkCmaoDsBDJV7RejGNy3/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	16	\N	t	\N
397	SQL Installations	https://www.youtube.com/watch?v=FFp5BLoQLAA	video	41	2	30	t	\N
439	2]Git Repository Project Clone	2]Git Repository Project Clone\nhttps://docs.google.com/document/d/1yNGYtobz_MkGEzbKQvzqzHjy-XxE4fm3/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	2	\N	t	\N
440	3].Page Add and Import Component	3].Page Add and Import Component\nhttps://docs.google.com/document/d/1qk-EPU5m5IOSo__EESotl_vB8gx0V7rg/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	3	\N	t	\N
441	4].Add Holiday (Design form)	4].Add Holiday (Design form)\nhttps://docs.google.com/document/d/1ZCm_3NNLmUxgLp6byJBRRgWTYQB6V6RD/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	4	\N	t	\N
443	B] Holiday BaseScreen -API Binding for List Main page	B] Holiday BaseScreen -API Binding for List Main page\nhttps://docs.google.com/document/d/1wilcIb2M3xtKS5Sn9kbSl-e9VIFC8Dsq/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	6	\N	t	\N
444	C] Holiday BaseScreen -Call API - Get data for list	C] Holiday BaseScreen -Call API - Get data for list\nhttps://docs.google.com/document/d/1gpNqs3wnGwX1A7uWXekhQyckBdAVXUu-/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	7	\N	t	\N
250	MCQ Assignment	{"questions":[{"id":1,"text":" Which SQL command is used to delete all records from a table but keep its structure?","options":[{"id":1,"text":"DELETE","isCorrect":false},{"id":2,"text":"DROP","isCorrect":false},{"id":3,"text":"TRUNCATE","isCorrect":true},{"id":4,"text":"ERASE","isCorrect":false}]},{"id":2,"text":" What does the ALTER command do in SQL?","options":[{"id":1,"text":" Creates a new table","isCorrect":false},{"id":2,"text":" Changes existing table structure","isCorrect":true},{"id":3,"text":"Deletes a table","isCorrect":false},{"id":4,"text":"Inserts data into a table","isCorrect":false}]},{"id":3,"text":" Which of the following commands is irreversible and deletes a table completely?","options":[{"id":1,"text":"DELETE","isCorrect":false},{"id":2,"text":"DROP","isCorrect":true},{"id":3,"text":"TRUNCATE","isCorrect":false},{"id":4,"text":"REMOVE","isCorrect":false}]},{"id":4,"text":"How would you rename a table from \\"OldTable\\" to \\"NewTable\\"?","options":[{"id":1,"text":"ALTER TABLE OldTable TO NewTable;","isCorrect":false},{"id":2,"text":" UPDATE TABLE OldTable RENAME TO NewTable;","isCorrect":false},{"id":3,"text":"RENAME TABLE OldTable TO NewTable;","isCorrect":true},{"id":4,"text":"CHANGE TABLE OldTable TO NewTable;","isCorrect":false}]},{"id":5,"text":"Which DDL command can be used to add a new column to an existing table?","options":[{"id":1,"text":"CREATE","isCorrect":false},{"id":2,"text":"ADD COLUMN","isCorrect":false},{"id":3,"text":"ALTER","isCorrect":true},{"id":4,"text":"APPEND","isCorrect":false}]}]}	quiz	47	3	\N	t	{"questions": [{"id": 1, "text": " Which SQL command is used to delete all records from a table but keep its structure?", "options": [{"id": 1, "text": "DELETE", "isCorrect": false}, {"id": 2, "text": "DROP", "isCorrect": false}, {"id": 3, "text": "TRUNCATE", "isCorrect": true}, {"id": 4, "text": "ERASE", "isCorrect": false}]}, {"id": 2, "text": " What does the ALTER command do in SQL?", "options": [{"id": 1, "text": " Creates a new table", "isCorrect": false}, {"id": 2, "text": " Changes existing table structure", "isCorrect": true}, {"id": 3, "text": "Deletes a table", "isCorrect": false}, {"id": 4, "text": "Inserts data into a table", "isCorrect": false}]}, {"id": 3, "text": " Which of the following commands is irreversible and deletes a table completely?", "options": [{"id": 1, "text": "DELETE", "isCorrect": false}, {"id": 2, "text": "DROP", "isCorrect": true}, {"id": 3, "text": "TRUNCATE", "isCorrect": false}, {"id": 4, "text": "REMOVE", "isCorrect": false}]}, {"id": 4, "text": "How would you rename a table from \\"OldTable\\" to \\"NewTable\\"?", "options": [{"id": 1, "text": "ALTER TABLE OldTable TO NewTable;", "isCorrect": false}, {"id": 2, "text": " UPDATE TABLE OldTable RENAME TO NewTable;", "isCorrect": false}, {"id": 3, "text": "RENAME TABLE OldTable TO NewTable;", "isCorrect": true}, {"id": 4, "text": "CHANGE TABLE OldTable TO NewTable;", "isCorrect": false}]}, {"id": 5, "text": "Which DDL command can be used to add a new column to an existing table?", "options": [{"id": 1, "text": "CREATE", "isCorrect": false}, {"id": 2, "text": "ADD COLUMN", "isCorrect": false}, {"id": 3, "text": "ALTER", "isCorrect": true}, {"id": 4, "text": "APPEND", "isCorrect": false}]}]}
259	MCQ Assignment	{"questions":[{"id":1,"text":"Which of the following is a DQL command?","options":[{"id":1,"text":"INSERT","isCorrect":false},{"id":2,"text":"SELECT ","isCorrect":true},{"id":3,"text":"DELETE","isCorrect":false},{"id":4,"text":"UPDATE","isCorrect":false}]},{"id":2,"text":"What does the WHERE clause do in a SELECT statement?","options":[{"id":1,"text":"Deletes rows","isCorrect":false},{"id":2,"text":" Inserts rows","isCorrect":false},{"id":3,"text":"Filters rows","isCorrect":true},{"id":4,"text":"Sorts rows","isCorrect":false}]},{"id":3,"text":"What will the query SELECT * FROM students LIMIT 5; return?","options":[{"id":1,"text":"All records","isCorrect":false},{"id":2,"text":"Only the first 5 records","isCorrect":true},{"id":3,"text":"Only the last 5 records","isCorrect":false},{"id":4,"text":"5 columns of each record","isCorrect":false}]},{"id":4,"text":"Which clause is used to sort results in SQL?","options":[{"id":1,"text":"GROUP BY","isCorrect":false},{"id":2,"text":"SORT BY","isCorrect":false},{"id":3,"text":"ORDER BY ","isCorrect":true},{"id":4,"text":" FILTER BY","isCorrect":false}]}]}	quiz	57	3	\N	t	{"questions": [{"id": 1, "text": "Which of the following is a DQL command?", "options": [{"id": 1, "text": "INSERT", "isCorrect": false}, {"id": 2, "text": "SELECT ", "isCorrect": true}, {"id": 3, "text": "DELETE", "isCorrect": false}, {"id": 4, "text": "UPDATE", "isCorrect": false}]}, {"id": 2, "text": "What does the WHERE clause do in a SELECT statement?", "options": [{"id": 1, "text": "Deletes rows", "isCorrect": false}, {"id": 2, "text": " Inserts rows", "isCorrect": false}, {"id": 3, "text": "Filters rows", "isCorrect": true}, {"id": 4, "text": "Sorts rows", "isCorrect": false}]}, {"id": 3, "text": "What will the query SELECT * FROM students LIMIT 5; return?", "options": [{"id": 1, "text": "All records", "isCorrect": false}, {"id": 2, "text": "Only the first 5 records", "isCorrect": true}, {"id": 3, "text": "Only the last 5 records", "isCorrect": false}, {"id": 4, "text": "5 columns of each record", "isCorrect": false}]}, {"id": 4, "text": "Which clause is used to sort results in SQL?", "options": [{"id": 1, "text": "GROUP BY", "isCorrect": false}, {"id": 2, "text": "SORT BY", "isCorrect": false}, {"id": 3, "text": "ORDER BY ", "isCorrect": true}, {"id": 4, "text": " FILTER BY", "isCorrect": false}]}]}
262	MCQ Assignment	{"questions":[{"id":1,"text":"Which of the following SQL commands is used to save all changes made in the current  transaction?","options":[{"id":1,"text":"ROLLBACK","isCorrect":false},{"id":2,"text":"SAVEPOINT","isCorrect":false},{"id":3,"text":" COMMIT","isCorrect":true},{"id":4,"text":" INSERT","isCorrect":false}]},{"id":2,"text":" Which command is used to undo changes since the last COMMIT?","options":[{"id":1,"text":" SAVEPOINT","isCorrect":false},{"id":2,"text":"COMMIT","isCorrect":false},{"id":3,"text":" ROLLBACK  ","isCorrect":true},{"id":4,"text":"UPDATE","isCorrect":false}]},{"id":3,"text":"What is the function of SAVEPOINT in SQL?","options":[{"id":1,"text":"To remove all data","isCorrect":false},{"id":2,"text":" To set a point to roll back later ","isCorrect":true},{"id":3,"text":"To delete changes","isCorrect":false},{"id":4,"text":"To end a transaction","isCorrect":false}]},{"id":4,"text":"After which command can ROLLBACK not undo changes?","options":[{"id":1,"text":" Before COMMIT","isCorrect":false},{"id":2,"text":"After SAVEPOINT","isCorrect":false},{"id":3,"text":"After COMMIT ","isCorrect":true},{"id":4,"text":"After BEGIN","isCorrect":false}]},{"id":5,"text":"Which SQL command allows partial undo of a transaction?","options":[{"id":1,"text":"DELETE","isCorrect":false},{"id":2,"text":"COMMIT","isCorrect":false},{"id":3,"text":"ROLLBACK","isCorrect":false},{"id":4,"text":" SAVEPOINT ","isCorrect":true}]}]}	quiz	51	3	\N	t	{"questions": [{"id": 1, "text": "Which of the following SQL commands is used to save all changes made in the current  transaction?", "options": [{"id": 1, "text": "ROLLBACK", "isCorrect": false}, {"id": 2, "text": "SAVEPOINT", "isCorrect": false}, {"id": 3, "text": " COMMIT", "isCorrect": true}, {"id": 4, "text": " INSERT", "isCorrect": false}]}, {"id": 2, "text": " Which command is used to undo changes since the last COMMIT?", "options": [{"id": 1, "text": " SAVEPOINT", "isCorrect": false}, {"id": 2, "text": "COMMIT", "isCorrect": false}, {"id": 3, "text": " ROLLBACK  ", "isCorrect": true}, {"id": 4, "text": "UPDATE", "isCorrect": false}]}, {"id": 3, "text": "What is the function of SAVEPOINT in SQL?", "options": [{"id": 1, "text": "To remove all data", "isCorrect": false}, {"id": 2, "text": " To set a point to roll back later ", "isCorrect": true}, {"id": 3, "text": "To delete changes", "isCorrect": false}, {"id": 4, "text": "To end a transaction", "isCorrect": false}]}, {"id": 4, "text": "After which command can ROLLBACK not undo changes?", "options": [{"id": 1, "text": " Before COMMIT", "isCorrect": false}, {"id": 2, "text": "After SAVEPOINT", "isCorrect": false}, {"id": 3, "text": "After COMMIT ", "isCorrect": true}, {"id": 4, "text": "After BEGIN", "isCorrect": false}]}, {"id": 5, "text": "Which SQL command allows partial undo of a transaction?", "options": [{"id": 1, "text": "DELETE", "isCorrect": false}, {"id": 2, "text": "COMMIT", "isCorrect": false}, {"id": 3, "text": "ROLLBACK", "isCorrect": false}, {"id": 4, "text": " SAVEPOINT ", "isCorrect": true}]}]}
406	New Video Lesson		video	69	4	30	t	\N
449	G] Hide and Show , Disable enable Add Holiday	G] Hide and Show , Disable enable Add Holiday\nhttps://docs.google.com/document/d/1qZAX2lTR3j79kHl1lrnhClsi6JusSfrA/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	12	\N	t	\N
480	New Quiz Lesson	{"questions":[{"id":1,"text":" 1. What is Axios primarily used for in React?","options":[{"id":1,"text":"A. Styling Components","isCorrect":false},{"id":2,"text":"B. Navigating Pages","isCorrect":false},{"id":3,"text":"C. Making HTTP requests","isCorrect":true},{"id":4,"text":"D. Managing State","isCorrect":false}]},{"id":2,"text":" 2. Which of the following is the correct way to send a POST request using Axios?","options":[{"id":1,"text":"A. axios.send()","isCorrect":false},{"id":2,"text":" B. axios.post(url, data) ","isCorrect":true},{"id":3,"text":" C. axios.push()","isCorrect":false},{"id":4,"text":"D. axios.requestPost()","isCorrect":false}]},{"id":3,"text":" 3. What does response.data contain in an Axios request?","options":[{"id":1,"text":"A. The status code","isCorrect":false},{"id":2,"text":"B. The actual data from the server ","isCorrect":true},{"id":3,"text":"C. The entire HTTP response object","isCorrect":false},{"id":4,"text":"D. The Axios instance","isCorrect":false}]},{"id":4,"text":"4. Why would you create an Axios instance in your project?","options":[{"id":1,"text":"A. To reduce bundle size","isCorrect":false},{"id":2,"text":"B. To reuse base URLs and headers","isCorrect":true},{"id":3,"text":" C. To avoid using React hooks","isCorrect":false},{"id":4,"text":" D. To prevent errors","isCorrect":false}]},{"id":5,"text":" 5. How should you handle failed API requests using Axios?","options":[{"id":1,"text":" A. Use axios.retry()","isCorrect":false},{"id":2,"text":"B. Ignore the error","isCorrect":false},{"id":3,"text":"C. Use .catch() or try...catch","isCorrect":true},{"id":4,"text":"D. Reload the page","isCorrect":false}]}]}	quiz	95	4	\N	t	{"questions": [{"id": 1, "text": " 1. What is Axios primarily used for in React?", "options": [{"id": 1, "text": "A. Styling Components", "isCorrect": false}, {"id": 2, "text": "B. Navigating Pages", "isCorrect": false}, {"id": 3, "text": "C. Making HTTP requests", "isCorrect": true}, {"id": 4, "text": "D. Managing State", "isCorrect": false}]}, {"id": 2, "text": " 2. Which of the following is the correct way to send a POST request using Axios?", "options": [{"id": 1, "text": "A. axios.send()", "isCorrect": false}, {"id": 2, "text": " B. axios.post(url, data) ", "isCorrect": true}, {"id": 3, "text": " C. axios.push()", "isCorrect": false}, {"id": 4, "text": "D. axios.requestPost()", "isCorrect": false}]}, {"id": 3, "text": " 3. What does response.data contain in an Axios request?", "options": [{"id": 1, "text": "A. The status code", "isCorrect": false}, {"id": 2, "text": "B. The actual data from the server ", "isCorrect": true}, {"id": 3, "text": "C. The entire HTTP response object", "isCorrect": false}, {"id": 4, "text": "D. The Axios instance", "isCorrect": false}]}, {"id": 4, "text": "4. Why would you create an Axios instance in your project?", "options": [{"id": 1, "text": "A. To reduce bundle size", "isCorrect": false}, {"id": 2, "text": "B. To reuse base URLs and headers", "isCorrect": true}, {"id": 3, "text": " C. To avoid using React hooks", "isCorrect": false}, {"id": 4, "text": " D. To prevent errors", "isCorrect": false}]}, {"id": 5, "text": " 5. How should you handle failed API requests using Axios?", "options": [{"id": 1, "text": " A. Use axios.retry()", "isCorrect": false}, {"id": 2, "text": "B. Ignore the error", "isCorrect": false}, {"id": 3, "text": "C. Use .catch() or try...catch", "isCorrect": true}, {"id": 4, "text": "D. Reload the page", "isCorrect": false}]}]}
448	F] Call API - Get data for list (1)	F] Call API - Get data for list (1)\nhttps://docs.google.com/document/d/1ImGYhChh3Dx2M8P7xNq6aot0iCBRHWkG/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	11	\N	t	\N
451	I]How to pass Request Body to the API call - Session storage and Local storage.	I]How to pass Request Body to the API call - Session storage and Local storage.\nhttps://docs.google.com/document/d/1xyNc2J7gZBSuHJSzKLr9751IAM7iR4d-/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	14	\N	t	\N
452	J] Pagination	J] Pagination\nhttps://docs.google.com/document/d/1Eg2DOTIcPXz53wX7EU9KHcTGLDZEWyxF/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true\n	pdf	97	15	\N	t	\N
296	MCQ Assignment	{"questions":[{"id":1,"text":" What is a stored procedure in SQL?","options":[{"id":1,"text":" A SQL script saved on the client computer","isCorrect":false},{"id":2,"text":"A group of SQL statements stored and executed on the database server","isCorrect":true},{"id":3,"text":"A temporary table","isCorrect":false},{"id":4,"text":" A runtime compiler tool","isCorrect":false}]},{"id":2,"text":"Why are stored procedures typically faster than dynamic SQL?","options":[{"id":1,"text":" Because they run on the client side","isCorrect":false},{"id":2,"text":" Because they are pre-compiled by the database engine","isCorrect":true},{"id":3,"text":"Because they use more memory","isCorrect":false},{"id":4,"text":"Because they are longer","isCorrect":false}]},{"id":3,"text":"Which of the following is true about parameterized stored procedures?","options":[{"id":1,"text":" They can only accept numeric values","isCorrect":false},{"id":2,"text":"They allow dynamic input values during execution","isCorrect":true},{"id":3,"text":" They cannot return values","isCorrect":false},{"id":4,"text":"They are slower than regular procedures","isCorrect":false}]},{"id":4,"text":" What is the purpose of an OUTPUT parameter in a stored procedure?","options":[{"id":1,"text":" To store temporary variables","isCorrect":false},{"id":2,"text":" To return a value to the caller","isCorrect":true},{"id":3,"text":" To store query results in a table","isCorrect":false},{"id":4,"text":"To log errors","isCorrect":false}]},{"id":5,"text":"What is a recommended practice when naming stored procedures in SQL  Server?","options":[{"id":1,"text":"Use camelCase and omit schema","isCorrect":false},{"id":2,"text":"Always start with sp_","isCorrect":false},{"id":3,"text":" Use schema prefix and avoid sp_ ","isCorrect":true},{"id":4,"text":" Use emoji names for clarity","isCorrect":false}]}]}	quiz	66	3	\N	t	{"questions": [{"id": 1, "text": " What is a stored procedure in SQL?", "options": [{"id": 1, "text": " A SQL script saved on the client computer", "isCorrect": false}, {"id": 2, "text": "A group of SQL statements stored and executed on the database server", "isCorrect": true}, {"id": 3, "text": "A temporary table", "isCorrect": false}, {"id": 4, "text": " A runtime compiler tool", "isCorrect": false}]}, {"id": 2, "text": "Why are stored procedures typically faster than dynamic SQL?", "options": [{"id": 1, "text": " Because they run on the client side", "isCorrect": false}, {"id": 2, "text": " Because they are pre-compiled by the database engine", "isCorrect": true}, {"id": 3, "text": "Because they use more memory", "isCorrect": false}, {"id": 4, "text": "Because they are longer", "isCorrect": false}]}, {"id": 3, "text": "Which of the following is true about parameterized stored procedures?", "options": [{"id": 1, "text": " They can only accept numeric values", "isCorrect": false}, {"id": 2, "text": "They allow dynamic input values during execution", "isCorrect": true}, {"id": 3, "text": " They cannot return values", "isCorrect": false}, {"id": 4, "text": "They are slower than regular procedures", "isCorrect": false}]}, {"id": 4, "text": " What is the purpose of an OUTPUT parameter in a stored procedure?", "options": [{"id": 1, "text": " To store temporary variables", "isCorrect": false}, {"id": 2, "text": " To return a value to the caller", "isCorrect": true}, {"id": 3, "text": " To store query results in a table", "isCorrect": false}, {"id": 4, "text": "To log errors", "isCorrect": false}]}, {"id": 5, "text": "What is a recommended practice when naming stored procedures in SQL  Server?", "options": [{"id": 1, "text": "Use camelCase and omit schema", "isCorrect": false}, {"id": 2, "text": "Always start with sp_", "isCorrect": false}, {"id": 3, "text": " Use schema prefix and avoid sp_ ", "isCorrect": true}, {"id": 4, "text": " Use emoji names for clarity", "isCorrect": false}]}]}
23	MCQ Assignment	{"questions":[{"id":1,"text":" What is a React component?","options":[{"id":1,"text":"A CSS file","isCorrect":false},{"id":2,"text":" A reusable chunk of UI","isCorrect":true},{"id":3,"text":" A database connector","isCorrect":false},{"id":4,"text":" A server-side script","isCorrect":false}]},{"id":2,"text":"Which of the following is a functional component?","options":[{"id":1,"text":"class Hello extends React.Component {}","isCorrect":false},{"id":2,"text":" function Hello(props) { return <h1>Hello</h1>; }","isCorrect":true},{"id":3,"text":" render() { return <h1>Hello</h1>; }","isCorrect":false},{"id":4,"text":"const Hello = <h1>Hello</h1>","isCorrect":false}]},{"id":3,"text":" Props in React are:","options":[{"id":1,"text":"Writable values","isCorrect":false},{"id":2,"text":"Global variables","isCorrect":false},{"id":3,"text":"Read-only inputs to components","isCorrect":true},{"id":4,"text":" Local variables","isCorrect":false}]},{"id":4,"text":"What hook is used to handle state in functional components?","options":[{"id":1,"text":"useEffect()","isCorrect":false},{"id":2,"text":" useState()","isCorrect":true},{"id":3,"text":"useProps()","isCorrect":false},{"id":4,"text":"useClass()","isCorrect":false}]},{"id":5,"text":"Which component type requires a render() method?","options":[{"id":1,"text":"Functional","isCorrect":false},{"id":2,"text":"Stateless","isCorrect":false},{"id":3,"text":"Class","isCorrect":true},{"id":4,"text":"Arrow","isCorrect":false}]}]}	quiz	5	3	\N	t	{"questions": [{"id": 1, "text": " What is a React component?", "options": [{"id": 1, "text": "A CSS file", "isCorrect": false}, {"id": 2, "text": " A reusable chunk of UI", "isCorrect": true}, {"id": 3, "text": " A database connector", "isCorrect": false}, {"id": 4, "text": " A server-side script", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is a functional component?", "options": [{"id": 1, "text": "class Hello extends React.Component {}", "isCorrect": false}, {"id": 2, "text": " function Hello(props) { return <h1>Hello</h1>; }", "isCorrect": true}, {"id": 3, "text": " render() { return <h1>Hello</h1>; }", "isCorrect": false}, {"id": 4, "text": "const Hello = <h1>Hello</h1>", "isCorrect": false}]}, {"id": 3, "text": " Props in React are:", "options": [{"id": 1, "text": "Writable values", "isCorrect": false}, {"id": 2, "text": "Global variables", "isCorrect": false}, {"id": 3, "text": "Read-only inputs to components", "isCorrect": true}, {"id": 4, "text": " Local variables", "isCorrect": false}]}, {"id": 4, "text": "What hook is used to handle state in functional components?", "options": [{"id": 1, "text": "useEffect()", "isCorrect": false}, {"id": 2, "text": " useState()", "isCorrect": true}, {"id": 3, "text": "useProps()", "isCorrect": false}, {"id": 4, "text": "useClass()", "isCorrect": false}]}, {"id": 5, "text": "Which component type requires a render() method?", "options": [{"id": 1, "text": "Functional", "isCorrect": false}, {"id": 2, "text": "Stateless", "isCorrect": false}, {"id": 3, "text": "Class", "isCorrect": true}, {"id": 4, "text": "Arrow", "isCorrect": false}]}]}
303	MCQ Assignment	{"questions":[{"id":1,"text":" Which statement about  JSON is true?","options":[{"id":1,"text":" Only usable with  JavaScript","isCorrect":false},{"id":2,"text":"Supports comments  in the official spec","isCorrect":false},{"id":3,"text":"Uses key-value pairs  and arrays for  structure","isCorrect":true},{"id":4,"text":"Requires XML  headers","isCorrect":false}]},{"id":2,"text":" In valid JSON, which of  the following is NOT  allowed?","options":[{"id":1,"text":" \\"name\\": \\"Raj\\"","isCorrect":false},{"id":2,"text":"\\"age\\": 30, (note  comma)","isCorrect":true},{"id":3,"text":" [\\"apple\\", \\"banana\\"]","isCorrect":false},{"id":4,"text":"{ \\"on\\": true }","isCorrect":false}]},{"id":3,"text":"Which Postman  snippet correctly  parses a JSON  response?","options":[{"id":1,"text":" response.json()","isCorrect":false},{"id":2,"text":"pm.response.json()","isCorrect":true},{"id":3,"text":"JSON.parse(response)","isCorrect":false},{"id":4,"text":"res.bodyToJson()","isCorrect":false}]},{"id":4,"text":" What is the MIME type  automatically set by  Postman when you  send a raw JSON body?","options":[{"id":1,"text":" text/plain","isCorrect":false},{"id":2,"text":"application/xml","isCorrect":false},{"id":3,"text":" application/json","isCorrect":true},{"id":4,"text":" multipart/form-data","isCorrect":false}]},{"id":5,"text":"Which data type is not  explicitly defined in  JSON?","options":[{"id":1,"text":"Boolean","isCorrect":false},{"id":2,"text":"Null","isCorrect":false},{"id":3,"text":" Date","isCorrect":true},{"id":4,"text":"Number","isCorrect":false}]}]}	quiz	70	3	\N	t	{"questions": [{"id": 1, "text": " Which statement about  JSON is true?", "options": [{"id": 1, "text": " Only usable with  JavaScript", "isCorrect": false}, {"id": 2, "text": "Supports comments  in the official spec", "isCorrect": false}, {"id": 3, "text": "Uses key-value pairs  and arrays for  structure", "isCorrect": true}, {"id": 4, "text": "Requires XML  headers", "isCorrect": false}]}, {"id": 2, "text": " In valid JSON, which of  the following is NOT  allowed?", "options": [{"id": 1, "text": " \\"name\\": \\"Raj\\"", "isCorrect": false}, {"id": 2, "text": "\\"age\\": 30, (note  comma)", "isCorrect": true}, {"id": 3, "text": " [\\"apple\\", \\"banana\\"]", "isCorrect": false}, {"id": 4, "text": "{ \\"on\\": true }", "isCorrect": false}]}, {"id": 3, "text": "Which Postman  snippet correctly  parses a JSON  response?", "options": [{"id": 1, "text": " response.json()", "isCorrect": false}, {"id": 2, "text": "pm.response.json()", "isCorrect": true}, {"id": 3, "text": "JSON.parse(response)", "isCorrect": false}, {"id": 4, "text": "res.bodyToJson()", "isCorrect": false}]}, {"id": 4, "text": " What is the MIME type  automatically set by  Postman when you  send a raw JSON body?", "options": [{"id": 1, "text": " text/plain", "isCorrect": false}, {"id": 2, "text": "application/xml", "isCorrect": false}, {"id": 3, "text": " application/json", "isCorrect": true}, {"id": 4, "text": " multipart/form-data", "isCorrect": false}]}, {"id": 5, "text": "Which data type is not  explicitly defined in  JSON?", "options": [{"id": 1, "text": "Boolean", "isCorrect": false}, {"id": 2, "text": "Null", "isCorrect": false}, {"id": 3, "text": " Date", "isCorrect": true}, {"id": 4, "text": "Number", "isCorrect": false}]}]}
442	A] ADD HOLIDAY - .API Binding for Save Holiday	A] ADD HOLIDAY - .API Binding for Save Holiday\nhttps://docs.google.com/document/d/15gW7VUpvaqvE56gwr7uuYA_UhGLzp448/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	97	5	\N	t	\N
407	Detail Doc of Prompt Engineering	https://docs.google.com/document/d/1kk9Mgtx4IkM4Qy-oZL-VwT-F8QaXEIVeRCszaunFfeA/edit?usp=drive_link	pdf	72	2	\N	t	\N
408	Live Session -Intro & Example	https://youtu.be/lmxnyo5lHYo	video	72	3	30	t	\N
409	Doc Example	https://docs.google.com/document/d/12u7KN4ZPqkPdffY47ZkGV8s0MJWcK9CnGfPXTugHg04/edit?usp=drive_link	pdf	72	4	\N	t	\N
300	MCQ Assignment	{"questions":[{"id":1,"text":"What does API stand for?","options":[{"id":1,"text":"Advanced Programming Interface","isCorrect":false},{"id":2,"text":"Application Programming Interface","isCorrect":true},{"id":3,"text":"Applied Process Interaction","isCorrect":false},{"id":4,"text":"Automated Program Interchange","isCorrect":false}]},{"id":2,"text":" Which HTTP method is commonly used to retrieve data from an API?","options":[{"id":1,"text":"POST","isCorrect":false},{"id":2,"text":"PUT","isCorrect":false},{"id":3,"text":"GET","isCorrect":true},{"id":4,"text":"DELETE","isCorrect":false}]},{"id":3,"text":" What format is commonly used for API responses?","options":[{"id":1,"text":"CSV","isCorrect":false},{"id":2,"text":" JSON","isCorrect":true},{"id":3,"text":"XML","isCorrect":false},{"id":4,"text":"TXT","isCorrect":false}]},{"id":4,"text":"What does a 404 status code mean in an API response?","options":[{"id":1,"text":" Success","isCorrect":false},{"id":2,"text":" Unauthorized","isCorrect":false},{"id":3,"text":"Resource Not Found","isCorrect":true},{"id":4,"text":"Server Error","isCorrect":false}]},{"id":5,"text":"Which method is used to retrieve data in API interactions?","options":[{"id":1,"text":" ExecuteNonQuery","isCorrect":false},{"id":2,"text":"ExecuteReader","isCorrect":true},{"id":3,"text":"ExecuteScalar","isCorrect":false},{"id":4,"text":"InlineQuery","isCorrect":false}]},{"id":6,"text":"Which method is used to perform data insertions and deletions?","options":[{"id":1,"text":"ExecuteReader","isCorrect":false},{"id":2,"text":" GetQuery","isCorrect":false},{"id":3,"text":"ExecuteNonQuery","isCorrect":true},{"id":4,"text":" ExecuteAdapter","isCorrect":false}]}]}	quiz	69	3	\N	t	{"questions": [{"id": 1, "text": "What does API stand for?", "options": [{"id": 1, "text": "Advanced Programming Interface", "isCorrect": false}, {"id": 2, "text": "Application Programming Interface", "isCorrect": true}, {"id": 3, "text": "Applied Process Interaction", "isCorrect": false}, {"id": 4, "text": "Automated Program Interchange", "isCorrect": false}]}, {"id": 2, "text": " Which HTTP method is commonly used to retrieve data from an API?", "options": [{"id": 1, "text": "POST", "isCorrect": false}, {"id": 2, "text": "PUT", "isCorrect": false}, {"id": 3, "text": "GET", "isCorrect": true}, {"id": 4, "text": "DELETE", "isCorrect": false}]}, {"id": 3, "text": " What format is commonly used for API responses?", "options": [{"id": 1, "text": "CSV", "isCorrect": false}, {"id": 2, "text": " JSON", "isCorrect": true}, {"id": 3, "text": "XML", "isCorrect": false}, {"id": 4, "text": "TXT", "isCorrect": false}]}, {"id": 4, "text": "What does a 404 status code mean in an API response?", "options": [{"id": 1, "text": " Success", "isCorrect": false}, {"id": 2, "text": " Unauthorized", "isCorrect": false}, {"id": 3, "text": "Resource Not Found", "isCorrect": true}, {"id": 4, "text": "Server Error", "isCorrect": false}]}, {"id": 5, "text": "Which method is used to retrieve data in API interactions?", "options": [{"id": 1, "text": " ExecuteNonQuery", "isCorrect": false}, {"id": 2, "text": "ExecuteReader", "isCorrect": true}, {"id": 3, "text": "ExecuteScalar", "isCorrect": false}, {"id": 4, "text": "InlineQuery", "isCorrect": false}]}, {"id": 6, "text": "Which method is used to perform data insertions and deletions?", "options": [{"id": 1, "text": "ExecuteReader", "isCorrect": false}, {"id": 2, "text": " GetQuery", "isCorrect": false}, {"id": 3, "text": "ExecuteNonQuery", "isCorrect": true}, {"id": 4, "text": " ExecuteAdapter", "isCorrect": false}]}]}
352	New Quiz Lesson	{"questions":[{"id":1,"text":"Which layer is responsible for direct database interactions in MVC?","options":[{"id":1,"text":"View","isCorrect":false},{"id":2,"text":"Controller","isCorrect":false},{"id":3,"text":"Model","isCorrect":true},{"id":4,"text":"Router","isCorrect":false}]},{"id":2,"text":" In MVC, which action should a Controller avoid?","options":[{"id":1,"text":" Handling HTTP requests ","isCorrect":false},{"id":2,"text":"Returning JSON ","isCorrect":false},{"id":3,"text":" Embedding SQL queries directly ","isCorrect":true},{"id":4,"text":"Choosing a View","isCorrect":false}]},{"id":3,"text":" The main benefit of separating View from Model is:","options":[{"id":1,"text":"Faster network speed","isCorrect":false},{"id":2,"text":"Independent design changes ","isCorrect":true},{"id":3,"text":"Stronger encryption","isCorrect":false},{"id":4,"text":"Automatic AI integration","isCorrect":false}]},{"id":4,"text":"Which statement about MVC flow is incorrect?","options":[{"id":1,"text":"Controller receives user input.","isCorrect":false},{"id":2,"text":"Controller calls Model. ","isCorrect":false},{"id":3,"text":"View directly updates  Model.","isCorrect":true},{"id":4,"text":"View renders data.","isCorrect":false}]},{"id":5,"text":" A ΓÇ£Fat ControllerΓÇ¥ usually indicates:","options":[{"id":1,"text":" A performance optimization","isCorrect":false},{"id":2,"text":" Poor separation of concerns","isCorrect":true},{"id":3,"text":"Too many database  indexes ","isCorrect":false},{"id":4,"text":"Excessive CSS files","isCorrect":false}]}]}	quiz	71	3	\N	t	{"questions": [{"id": 1, "text": "Which layer is responsible for direct database interactions in MVC?", "options": [{"id": 1, "text": "View", "isCorrect": false}, {"id": 2, "text": "Controller", "isCorrect": false}, {"id": 3, "text": "Model", "isCorrect": true}, {"id": 4, "text": "Router", "isCorrect": false}]}, {"id": 2, "text": " In MVC, which action should a Controller avoid?", "options": [{"id": 1, "text": " Handling HTTP requests ", "isCorrect": false}, {"id": 2, "text": "Returning JSON ", "isCorrect": false}, {"id": 3, "text": " Embedding SQL queries directly ", "isCorrect": true}, {"id": 4, "text": "Choosing a View", "isCorrect": false}]}, {"id": 3, "text": " The main benefit of separating View from Model is:", "options": [{"id": 1, "text": "Faster network speed", "isCorrect": false}, {"id": 2, "text": "Independent design changes ", "isCorrect": true}, {"id": 3, "text": "Stronger encryption", "isCorrect": false}, {"id": 4, "text": "Automatic AI integration", "isCorrect": false}]}, {"id": 4, "text": "Which statement about MVC flow is incorrect?", "options": [{"id": 1, "text": "Controller receives user input.", "isCorrect": false}, {"id": 2, "text": "Controller calls Model. ", "isCorrect": false}, {"id": 3, "text": "View directly updates  Model.", "isCorrect": true}, {"id": 4, "text": "View renders data.", "isCorrect": false}]}, {"id": 5, "text": " A ΓÇ£Fat ControllerΓÇ¥ usually indicates:", "options": [{"id": 1, "text": " A performance optimization", "isCorrect": false}, {"id": 2, "text": " Poor separation of concerns", "isCorrect": true}, {"id": 3, "text": "Too many database  indexes ", "isCorrect": false}, {"id": 4, "text": "Excessive CSS files", "isCorrect": false}]}]}
468	3] DataTable	DataTable\n\nhttps://docs.google.com/document/d/1MZrzWEWqrpsp6TEIYVUv66X0JO5b17Pi/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	98	3	\N	t	\N
469	4]Hide and Show , Disable enable Add Holiday (1)	Hide and Show , Disable enable Add Holiday (1)\n\nhttps://docs.google.com/document/d/1qZAX2lTR3j79kHl1lrnhClsi6JusSfrA/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	98	4	\N	t	\N
246	MCQ Assignment	{"questions":[{"id":1,"text":"What is the main purpose of a database?","options":[{"id":1,"text":" To play multimedia files","isCorrect":false},{"id":2,"text":" To organize and manage data e ciently","isCorrect":true},{"id":3,"text":"To browse the internet","isCorrect":false},{"id":4,"text":" To send emails","isCorrect":false}]},{"id":2,"text":"Which of the following is a characteristic of a Relational Database (RDBMS)?","options":[{"id":1,"text":" Stores data as videos and images","isCorrect":false},{"id":2,"text":"Uses tables with rows and columns","isCorrect":true},{"id":3,"text":"Only works with social media data","isCorrect":false},{"id":4,"text":"DoesnΓÇÖt support structured data","isCorrect":false}]},{"id":3,"text":"Which of the following is an example of a NoSQL database?","options":[{"id":1,"text":"MySQL","isCorrect":false},{"id":2,"text":"Microsoft SQL Server","isCorrect":false},{"id":3,"text":" PostgreSQL","isCorrect":false},{"id":4,"text":"MongoDB","isCorrect":true}]},{"id":4,"text":" Why are databases important in today's digital world?","options":[{"id":1,"text":"They help build mobile apps","isCorrect":false},{"id":2,"text":"They improve image quality","isCorrect":false},{"id":3,"text":" They allow data to be stored, accessed, and protected efficiently","isCorrect":true},{"id":4,"text":" They are used for watching online videos","isCorrect":false}]},{"id":5,"text":"What type of data is best handled by Non-Relational Databases (NoSQL)?","options":[{"id":1,"text":"Tabular data with fixed columns","isCorrect":false},{"id":2,"text":" Unstructured data like documents and media","isCorrect":true},{"id":3,"text":" Only numeric values","isCorrect":false},{"id":4,"text":"Simple text files","isCorrect":false}]}]}	quiz	43	3	\N	t	{"questions": [{"id": 1, "text": "What is the main purpose of a database?", "options": [{"id": 1, "text": " To play multimedia files", "isCorrect": false}, {"id": 2, "text": " To organize and manage data e ciently", "isCorrect": true}, {"id": 3, "text": "To browse the internet", "isCorrect": false}, {"id": 4, "text": " To send emails", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is a characteristic of a Relational Database (RDBMS)?", "options": [{"id": 1, "text": " Stores data as videos and images", "isCorrect": false}, {"id": 2, "text": "Uses tables with rows and columns", "isCorrect": true}, {"id": 3, "text": "Only works with social media data", "isCorrect": false}, {"id": 4, "text": "DoesnΓÇÖt support structured data", "isCorrect": false}]}, {"id": 3, "text": "Which of the following is an example of a NoSQL database?", "options": [{"id": 1, "text": "MySQL", "isCorrect": false}, {"id": 2, "text": "Microsoft SQL Server", "isCorrect": false}, {"id": 3, "text": " PostgreSQL", "isCorrect": false}, {"id": 4, "text": "MongoDB", "isCorrect": true}]}, {"id": 4, "text": " Why are databases important in today's digital world?", "options": [{"id": 1, "text": "They help build mobile apps", "isCorrect": false}, {"id": 2, "text": "They improve image quality", "isCorrect": false}, {"id": 3, "text": " They allow data to be stored, accessed, and protected efficiently", "isCorrect": true}, {"id": 4, "text": " They are used for watching online videos", "isCorrect": false}]}, {"id": 5, "text": "What type of data is best handled by Non-Relational Databases (NoSQL)?", "options": [{"id": 1, "text": "Tabular data with fixed columns", "isCorrect": false}, {"id": 2, "text": " Unstructured data like documents and media", "isCorrect": true}, {"id": 3, "text": " Only numeric values", "isCorrect": false}, {"id": 4, "text": "Simple text files", "isCorrect": false}]}]}
466	1] Add Legend	Add Legend\n\nhttps://docs.google.com/document/d/1xdT2Wc6CvdxVLs77JJ-0adjWNAghgRD9/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	98	1	\N	t	\N
467	2] Chekbox Multiple Selections	Chekbox Multiple Selections\n\nhttps://docs.google.com/document/d/1KcL0FsoviQ4Jm9D3XJ9vGNbI7hTB5e9t/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	98	2	\N	t	\N
470	5] Navigate using Parameter in URL	Navigate using Parameter in URL\n\nhttps://docs.google.com/document/d/1mVLDnlE8i3O8qm7qYIHYcgdkgSz8VjuO/edit?usp=drive_link&ouid=110029847437732554667&rtpof=true&sd=true	pdf	98	5	\N	t	\N
471	6]Responsive_Doc (1)	Responsive_Doc (1)\n\nhttps://drive.google.com/file/d/1vyOo2GnhVNzVaXeUdzfFjIhIpjfXoW8T/view?usp=drive_link	pdf	98	6	\N	t	\N
245	MCQ Assignment	{"questions":[{"id":1,"text":"What is the main use of SQL?","options":[{"id":1,"text":"Designing websites","isCorrect":false},{"id":2,"text":" Managing operating systems","isCorrect":false},{"id":3,"text":" Interacting with relational databases","isCorrect":true},{"id":4,"text":" Creating mobile apps","isCorrect":false}]},{"id":2,"text":"Which of the following is a DDL command?","options":[{"id":1,"text":"SELECT","isCorrect":false},{"id":2,"text":"DELETE","isCorrect":false},{"id":3,"text":"INSERT","isCorrect":false},{"id":4,"text":" CREATE","isCorrect":true}]},{"id":3,"text":" Which statement is used to retrieve data?","options":[{"id":1,"text":"DELETE","isCorrect":false},{"id":2,"text":"SELECT","isCorrect":true},{"id":3,"text":"GRANT","isCorrect":false},{"id":4,"text":"DROP","isCorrect":false}]},{"id":4,"text":"WhatΓÇÖs a key difference between SQL and NoSQL?","options":[{"id":1,"text":" SQL is unstructured","isCorrect":false},{"id":2,"text":"NoSQL uses tables","isCorrect":false},{"id":3,"text":" SQL has a fixed schema; NoSQL doesnΓÇÖt ","isCorrect":true},{"id":4,"text":"SQL is always faster","isCorrect":false}]},{"id":5,"text":"Which command permanently saves changes in SQL?","options":[{"id":1,"text":"SAVEPOINT","isCorrect":false},{"id":2,"text":"ROLLBACK","isCorrect":false},{"id":3,"text":"COMMIT ","isCorrect":true},{"id":4,"text":"SELECT","isCorrect":false}]}]}	quiz	42	3	\N	t	{"questions": [{"id": 1, "text": "What is the main use of SQL?", "options": [{"id": 1, "text": "Designing websites", "isCorrect": false}, {"id": 2, "text": " Managing operating systems", "isCorrect": false}, {"id": 3, "text": " Interacting with relational databases", "isCorrect": true}, {"id": 4, "text": " Creating mobile apps", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is a DDL command?", "options": [{"id": 1, "text": "SELECT", "isCorrect": false}, {"id": 2, "text": "DELETE", "isCorrect": false}, {"id": 3, "text": "INSERT", "isCorrect": false}, {"id": 4, "text": " CREATE", "isCorrect": true}]}, {"id": 3, "text": " Which statement is used to retrieve data?", "options": [{"id": 1, "text": "DELETE", "isCorrect": false}, {"id": 2, "text": "SELECT", "isCorrect": true}, {"id": 3, "text": "GRANT", "isCorrect": false}, {"id": 4, "text": "DROP", "isCorrect": false}]}, {"id": 4, "text": "WhatΓÇÖs a key difference between SQL and NoSQL?", "options": [{"id": 1, "text": " SQL is unstructured", "isCorrect": false}, {"id": 2, "text": "NoSQL uses tables", "isCorrect": false}, {"id": 3, "text": " SQL has a fixed schema; NoSQL doesnΓÇÖt ", "isCorrect": true}, {"id": 4, "text": "SQL is always faster", "isCorrect": false}]}, {"id": 5, "text": "Which command permanently saves changes in SQL?", "options": [{"id": 1, "text": "SAVEPOINT", "isCorrect": false}, {"id": 2, "text": "ROLLBACK", "isCorrect": false}, {"id": 3, "text": "COMMIT ", "isCorrect": true}, {"id": 4, "text": "SELECT", "isCorrect": false}]}]}
247	MCQ Assignment	{"questions":[{"id":1,"text":" In SQL architecture, what is the role of the server?","options":[{"id":1,"text":"Write SQL queries","isCorrect":false},{"id":2,"text":"Display data on screen","isCorrect":false},{"id":3,"text":"Process SQL queries and manage data","isCorrect":true},{"id":4,"text":"Store HTML files","isCorrect":false}]},{"id":2,"text":"Which of the following is a client application?","options":[{"id":1,"text":"PostgreSQL","isCorrect":false},{"id":2,"text":" SQL Server","isCorrect":false},{"id":3,"text":"MySQL Workbench","isCorrect":true},{"id":4,"text":"Oracle DB","isCorrect":false}]},{"id":3,"text":" Which port is commonly used by Microsoft SQL Server?","options":[{"id":1,"text":"3306","isCorrect":false},{"id":2,"text":"8080","isCorrect":false},{"id":3,"text":"1433","isCorrect":true},{"id":4,"text":"1521","isCorrect":false}]},{"id":4,"text":"What does the client send to the server in SQL architecture?","options":[{"id":1,"text":"A URL","isCorrect":false},{"id":2,"text":" HTML content","isCorrect":false},{"id":3,"text":"An SQL query","isCorrect":true},{"id":4,"text":"A script","isCorrect":false}]},{"id":5,"text":" Which layer performs user authentication in the client-server model?","options":[{"id":1,"text":"Client","isCorrect":false},{"id":2,"text":"Router","isCorrect":false},{"id":3,"text":"Switch","isCorrect":false},{"id":4,"text":"Server","isCorrect":true}]}]}	quiz	44	3	\N	t	{"questions": [{"id": 1, "text": " In SQL architecture, what is the role of the server?", "options": [{"id": 1, "text": "Write SQL queries", "isCorrect": false}, {"id": 2, "text": "Display data on screen", "isCorrect": false}, {"id": 3, "text": "Process SQL queries and manage data", "isCorrect": true}, {"id": 4, "text": "Store HTML files", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is a client application?", "options": [{"id": 1, "text": "PostgreSQL", "isCorrect": false}, {"id": 2, "text": " SQL Server", "isCorrect": false}, {"id": 3, "text": "MySQL Workbench", "isCorrect": true}, {"id": 4, "text": "Oracle DB", "isCorrect": false}]}, {"id": 3, "text": " Which port is commonly used by Microsoft SQL Server?", "options": [{"id": 1, "text": "3306", "isCorrect": false}, {"id": 2, "text": "8080", "isCorrect": false}, {"id": 3, "text": "1433", "isCorrect": true}, {"id": 4, "text": "1521", "isCorrect": false}]}, {"id": 4, "text": "What does the client send to the server in SQL architecture?", "options": [{"id": 1, "text": "A URL", "isCorrect": false}, {"id": 2, "text": " HTML content", "isCorrect": false}, {"id": 3, "text": "An SQL query", "isCorrect": true}, {"id": 4, "text": "A script", "isCorrect": false}]}, {"id": 5, "text": " Which layer performs user authentication in the client-server model?", "options": [{"id": 1, "text": "Client", "isCorrect": false}, {"id": 2, "text": "Router", "isCorrect": false}, {"id": 3, "text": "Switch", "isCorrect": false}, {"id": 4, "text": "Server", "isCorrect": true}]}]}
248	MCQ Assignment	{"questions":[{"id":1,"text":" Which of the following constraints ensures that a column cannot have  duplicate values?","options":[{"id":1,"text":"Primary Key","isCorrect":false},{"id":2,"text":" Unique Key","isCorrect":true},{"id":3,"text":"Foreign Key","isCorrect":false},{"id":4,"text":"Composite Key","isCorrect":false}]},{"id":2,"text":"How many primary keys can a table have?","options":[{"id":1,"text":"One or more","isCorrect":false},{"id":2,"text":"Only one","isCorrect":true},{"id":3,"text":"None","isCorrect":false},{"id":4,"text":"Two","isCorrect":false}]},{"id":3,"text":"Which constraint is used to enforce a link between two tables?","options":[{"id":1,"text":" Unique Key","isCorrect":false},{"id":2,"text":"Foreign Key","isCorrect":true},{"id":3,"text":"Candidate Key","isCorrect":false},{"id":4,"text":" Composite Key","isCorrect":false}]},{"id":4,"text":"Which key allows NULL values in the column?","options":[{"id":1,"text":"Primary Key","isCorrect":false},{"id":2,"text":"Foreign Key","isCorrect":false},{"id":3,"text":"Unique Key","isCorrect":true},{"id":4,"text":" Composite Key","isCorrect":false}]},{"id":5,"text":"What is a composite key?","options":[{"id":1,"text":" A key that has NULL values","isCorrect":false},{"id":2,"text":" A combination of columns acting as a Primary Key","isCorrect":true},{"id":3,"text":"A key that cannot be referenced","isCorrect":false},{"id":4,"text":"A foreign key that refers to another foreign key","isCorrect":false}]}]}	quiz	45	3	\N	t	{"questions": [{"id": 1, "text": " Which of the following constraints ensures that a column cannot have  duplicate values?", "options": [{"id": 1, "text": "Primary Key", "isCorrect": false}, {"id": 2, "text": " Unique Key", "isCorrect": true}, {"id": 3, "text": "Foreign Key", "isCorrect": false}, {"id": 4, "text": "Composite Key", "isCorrect": false}]}, {"id": 2, "text": "How many primary keys can a table have?", "options": [{"id": 1, "text": "One or more", "isCorrect": false}, {"id": 2, "text": "Only one", "isCorrect": true}, {"id": 3, "text": "None", "isCorrect": false}, {"id": 4, "text": "Two", "isCorrect": false}]}, {"id": 3, "text": "Which constraint is used to enforce a link between two tables?", "options": [{"id": 1, "text": " Unique Key", "isCorrect": false}, {"id": 2, "text": "Foreign Key", "isCorrect": true}, {"id": 3, "text": "Candidate Key", "isCorrect": false}, {"id": 4, "text": " Composite Key", "isCorrect": false}]}, {"id": 4, "text": "Which key allows NULL values in the column?", "options": [{"id": 1, "text": "Primary Key", "isCorrect": false}, {"id": 2, "text": "Foreign Key", "isCorrect": false}, {"id": 3, "text": "Unique Key", "isCorrect": true}, {"id": 4, "text": " Composite Key", "isCorrect": false}]}, {"id": 5, "text": "What is a composite key?", "options": [{"id": 1, "text": " A key that has NULL values", "isCorrect": false}, {"id": 2, "text": " A combination of columns acting as a Primary Key", "isCorrect": true}, {"id": 3, "text": "A key that cannot be referenced", "isCorrect": false}, {"id": 4, "text": "A foreign key that refers to another foreign key", "isCorrect": false}]}]}
253	MCQ Assignment	{"questions":[{"id":1,"text":"What is the purpose of SQL DCL commands?","options":[{"id":1,"text":" To insert and delete data","isCorrect":false},{"id":2,"text":" To define tables and relationships","isCorrect":false},{"id":3,"text":"To control access and permissions","isCorrect":true},{"id":4,"text":" To sort and filter records","isCorrect":false}]},{"id":2,"text":"Which of the following is a DCL command?","options":[{"id":1,"text":"SELECT","isCorrect":false},{"id":2,"text":"GRANT","isCorrect":true},{"id":3,"text":"CREATE","isCorrect":false},{"id":4,"text":"ORDER BY","isCorrect":false}]},{"id":3,"text":"What happens if you use the REVOKE command on a user?","options":[{"id":1,"text":"Deletes the user","isCorrect":false},{"id":2,"text":"Removes the user's access rights","isCorrect":true},{"id":3,"text":"Grants full access to the user","isCorrect":false},{"id":4,"text":"Drops the database","isCorrect":false}]},{"id":4,"text":"Which user typically executes DCL commands?","options":[{"id":1,"text":" Every user in the system","isCorrect":false},{"id":2,"text":"Application developers","isCorrect":false},{"id":3,"text":"Database administrators (DBAs)","isCorrect":true},{"id":4,"text":"End users","isCorrect":false}]},{"id":5,"text":"What does this command do?     GRANT SELECT ON employees TO analyst;  ","options":[{"id":1,"text":"Deletes the employees table  ","isCorrect":false},{"id":2,"text":"Adds data to the employees table  ","isCorrect":false},{"id":3,"text":"Allows analyst to view data in employees table ","isCorrect":true},{"id":4,"text":" Updates all salaries in employees table  ","isCorrect":false}]}]}	quiz	55	3	\N	t	{"questions": [{"id": 1, "text": "What is the purpose of SQL DCL commands?", "options": [{"id": 1, "text": " To insert and delete data", "isCorrect": false}, {"id": 2, "text": " To define tables and relationships", "isCorrect": false}, {"id": 3, "text": "To control access and permissions", "isCorrect": true}, {"id": 4, "text": " To sort and filter records", "isCorrect": false}]}, {"id": 2, "text": "Which of the following is a DCL command?", "options": [{"id": 1, "text": "SELECT", "isCorrect": false}, {"id": 2, "text": "GRANT", "isCorrect": true}, {"id": 3, "text": "CREATE", "isCorrect": false}, {"id": 4, "text": "ORDER BY", "isCorrect": false}]}, {"id": 3, "text": "What happens if you use the REVOKE command on a user?", "options": [{"id": 1, "text": "Deletes the user", "isCorrect": false}, {"id": 2, "text": "Removes the user's access rights", "isCorrect": true}, {"id": 3, "text": "Grants full access to the user", "isCorrect": false}, {"id": 4, "text": "Drops the database", "isCorrect": false}]}, {"id": 4, "text": "Which user typically executes DCL commands?", "options": [{"id": 1, "text": " Every user in the system", "isCorrect": false}, {"id": 2, "text": "Application developers", "isCorrect": false}, {"id": 3, "text": "Database administrators (DBAs)", "isCorrect": true}, {"id": 4, "text": "End users", "isCorrect": false}]}, {"id": 5, "text": "What does this command do?     GRANT SELECT ON employees TO analyst;  ", "options": [{"id": 1, "text": "Deletes the employees table  ", "isCorrect": false}, {"id": 2, "text": "Adds data to the employees table  ", "isCorrect": false}, {"id": 3, "text": "Allows analyst to view data in employees table ", "isCorrect": true}, {"id": 4, "text": " Updates all salaries in employees table  ", "isCorrect": false}]}]}
256	MCQ Assignment	{"questions":[{"id":1,"text":" Which SQL command is used to retrieve data from a table?","options":[{"id":1,"text":"INSERT","isCorrect":false},{"id":2,"text":"SELECT","isCorrect":true},{"id":3,"text":" UPDATE","isCorrect":false},{"id":4,"text":"DELETE","isCorrect":false}]},{"id":2,"text":" Which DML command adds new rows into a table?","options":[{"id":1,"text":" CREATE","isCorrect":false},{"id":2,"text":" UPDATE","isCorrect":false},{"id":3,"text":" INSERT","isCorrect":true},{"id":4,"text":" ALTER","isCorrect":false}]},{"id":3,"text":" Which of the following DML statements can be rolled back?","options":[{"id":1,"text":"INSERT","isCorrect":false},{"id":2,"text":"UPDATE","isCorrect":false},{"id":3,"text":"DELETE","isCorrect":false},{"id":4,"text":"All of the  above","isCorrect":true}]},{"id":4,"text":"Which DML command would you use to remove specific records from a  table?","options":[{"id":1,"text":"DROP","isCorrect":false},{"id":2,"text":"DELETE","isCorrect":true},{"id":3,"text":"ALTER","isCorrect":false},{"id":4,"text":"SELECT","isCorrect":false}]}]}	quiz	56	3	\N	t	{"questions": [{"id": 1, "text": " Which SQL command is used to retrieve data from a table?", "options": [{"id": 1, "text": "INSERT", "isCorrect": false}, {"id": 2, "text": "SELECT", "isCorrect": true}, {"id": 3, "text": " UPDATE", "isCorrect": false}, {"id": 4, "text": "DELETE", "isCorrect": false}]}, {"id": 2, "text": " Which DML command adds new rows into a table?", "options": [{"id": 1, "text": " CREATE", "isCorrect": false}, {"id": 2, "text": " UPDATE", "isCorrect": false}, {"id": 3, "text": " INSERT", "isCorrect": true}, {"id": 4, "text": " ALTER", "isCorrect": false}]}, {"id": 3, "text": " Which of the following DML statements can be rolled back?", "options": [{"id": 1, "text": "INSERT", "isCorrect": false}, {"id": 2, "text": "UPDATE", "isCorrect": false}, {"id": 3, "text": "DELETE", "isCorrect": false}, {"id": 4, "text": "All of the  above", "isCorrect": true}]}, {"id": 4, "text": "Which DML command would you use to remove specific records from a  table?", "options": [{"id": 1, "text": "DROP", "isCorrect": false}, {"id": 2, "text": "DELETE", "isCorrect": true}, {"id": 3, "text": "ALTER", "isCorrect": false}, {"id": 4, "text": "SELECT", "isCorrect": false}]}]}
294	MCA Assignment	{"questions":[{"id":1,"text":" A view primarily storesΓÇª","options":[{"id":1,"text":" Data rows","isCorrect":false},{"id":2,"text":" A SELECT statement  ","isCorrect":true},{"id":3,"text":"Index pages","isCorrect":false},{"id":4,"text":" User privileges","isCorrect":false}]},{"id":2,"text":" Which keyword creates a  materialized view in  Postgres/Oracle?","options":[{"id":1,"text":"CREATE VIEW","isCorrect":false},{"id":2,"text":"CREATE INDEX","isCorrect":false},{"id":3,"text":"CREATE MATERIALIZED VIEW","isCorrect":true},{"id":4,"text":"CREATE TABLE AS","isCorrect":false}]},{"id":3,"text":" A view is not updatable  when it...","options":[{"id":1,"text":"References one table","isCorrect":false},{"id":2,"text":"Contains an aggregate  function","isCorrect":true},{"id":3,"text":"Exposes all columns","isCorrect":false},{"id":4,"text":" Has a WHERE clause","isCorrect":false}]},{"id":4,"text":" The clause WITH CHECK  OPTION ensuresΓÇª","options":[{"id":1,"text":"Faster refresh","isCorrect":false},{"id":2,"text":"Only valid rows can be  inserted via the view","isCorrect":true},{"id":3,"text":"The view is indexed","isCorrect":false},{"id":4,"text":"Automatic privilege  grants","isCorrect":false}]},{"id":5,"text":"Biggest trade-off of  materialized views isΓÇª","options":[{"id":1,"text":" Slower reads","isCorrect":false},{"id":2,"text":"Extra storage & refresh  overhead","isCorrect":true},{"id":3,"text":" Loss of security","isCorrect":false},{"id":4,"text":"Lack of indexes","isCorrect":false}]}]}	quiz	59	3	\N	t	{"questions": [{"id": 1, "text": " A view primarily storesΓÇª", "options": [{"id": 1, "text": " Data rows", "isCorrect": false}, {"id": 2, "text": " A SELECT statement  ", "isCorrect": true}, {"id": 3, "text": "Index pages", "isCorrect": false}, {"id": 4, "text": " User privileges", "isCorrect": false}]}, {"id": 2, "text": " Which keyword creates a  materialized view in  Postgres/Oracle?", "options": [{"id": 1, "text": "CREATE VIEW", "isCorrect": false}, {"id": 2, "text": "CREATE INDEX", "isCorrect": false}, {"id": 3, "text": "CREATE MATERIALIZED VIEW", "isCorrect": true}, {"id": 4, "text": "CREATE TABLE AS", "isCorrect": false}]}, {"id": 3, "text": " A view is not updatable  when it...", "options": [{"id": 1, "text": "References one table", "isCorrect": false}, {"id": 2, "text": "Contains an aggregate  function", "isCorrect": true}, {"id": 3, "text": "Exposes all columns", "isCorrect": false}, {"id": 4, "text": " Has a WHERE clause", "isCorrect": false}]}, {"id": 4, "text": " The clause WITH CHECK  OPTION ensuresΓÇª", "options": [{"id": 1, "text": "Faster refresh", "isCorrect": false}, {"id": 2, "text": "Only valid rows can be  inserted via the view", "isCorrect": true}, {"id": 3, "text": "The view is indexed", "isCorrect": false}, {"id": 4, "text": "Automatic privilege  grants", "isCorrect": false}]}, {"id": 5, "text": "Biggest trade-off of  materialized views isΓÇª", "options": [{"id": 1, "text": " Slower reads", "isCorrect": false}, {"id": 2, "text": "Extra storage & refresh  overhead", "isCorrect": true}, {"id": 3, "text": " Loss of security", "isCorrect": false}, {"id": 4, "text": "Lack of indexes", "isCorrect": false}]}]}
283	MCQ Assignment	{"questions":[{"id":1,"text":"What does a foreign key do in SQL?","options":[{"id":1,"text":" Identifies unique rows within a table","isCorrect":false},{"id":2,"text":"Connects tables and enforces referential integrity","isCorrect":true},{"id":3,"text":"Deletes duplicate data","isCorrect":false},{"id":4,"text":"Acts as the primary key in all tables","isCorrect":false}]},{"id":2,"text":"Which of the following relationships allows one record in Table A to relate  to many in Table B?","options":[{"id":1,"text":"One-to-One","isCorrect":false},{"id":2,"text":" Many-to-Many","isCorrect":false},{"id":3,"text":"One-to-Many","isCorrect":true},{"id":4,"text":"Self Join","isCorrect":false}]},{"id":3,"text":"What is required to create a Many-to-Many relationship in SQL?","options":[{"id":1,"text":"A single table","isCorrect":false},{"id":2,"text":" A primary key","isCorrect":false},{"id":3,"text":"A bridge (junction) table ","isCorrect":true},{"id":4,"text":" A recursive query","isCorrect":false}]},{"id":4,"text":"Which of the following can never contain NULL values?","options":[{"id":1,"text":" Foreign key","isCorrect":false},{"id":2,"text":" Primary key","isCorrect":true},{"id":3,"text":"Check constraint","isCorrect":false},{"id":4,"text":" Unique key","isCorrect":false}]},{"id":5,"text":"Which relationship is best for linking a passport to a citizen?","options":[{"id":1,"text":" One-to-Many","isCorrect":false},{"id":2,"text":"Many-to-One","isCorrect":false},{"id":3,"text":"One-to-One","isCorrect":true},{"id":4,"text":"Many-to-Many","isCorrect":false}]}]}	quiz	61	3	\N	t	{"questions": [{"id": 1, "text": "What does a foreign key do in SQL?", "options": [{"id": 1, "text": " Identifies unique rows within a table", "isCorrect": false}, {"id": 2, "text": "Connects tables and enforces referential integrity", "isCorrect": true}, {"id": 3, "text": "Deletes duplicate data", "isCorrect": false}, {"id": 4, "text": "Acts as the primary key in all tables", "isCorrect": false}]}, {"id": 2, "text": "Which of the following relationships allows one record in Table A to relate  to many in Table B?", "options": [{"id": 1, "text": "One-to-One", "isCorrect": false}, {"id": 2, "text": " Many-to-Many", "isCorrect": false}, {"id": 3, "text": "One-to-Many", "isCorrect": true}, {"id": 4, "text": "Self Join", "isCorrect": false}]}, {"id": 3, "text": "What is required to create a Many-to-Many relationship in SQL?", "options": [{"id": 1, "text": "A single table", "isCorrect": false}, {"id": 2, "text": " A primary key", "isCorrect": false}, {"id": 3, "text": "A bridge (junction) table ", "isCorrect": true}, {"id": 4, "text": " A recursive query", "isCorrect": false}]}, {"id": 4, "text": "Which of the following can never contain NULL values?", "options": [{"id": 1, "text": " Foreign key", "isCorrect": false}, {"id": 2, "text": " Primary key", "isCorrect": true}, {"id": 3, "text": "Check constraint", "isCorrect": false}, {"id": 4, "text": " Unique key", "isCorrect": false}]}, {"id": 5, "text": "Which relationship is best for linking a passport to a citizen?", "options": [{"id": 1, "text": " One-to-Many", "isCorrect": false}, {"id": 2, "text": "Many-to-One", "isCorrect": false}, {"id": 3, "text": "One-to-One", "isCorrect": true}, {"id": 4, "text": "Many-to-Many", "isCorrect": false}]}]}
297	MCQ Assignment	{"questions":[{"id":1,"text":"Which SQL command is used to create a stored procedure?","options":[{"id":1,"text":" MAKE PROCEDURE","isCorrect":false},{"id":2,"text":"NEW PROCEDURE","isCorrect":false},{"id":3,"text":"CREATE PROCEDURE","isCorrect":true},{"id":4,"text":"INSERT PROCEDURE","isCorrect":false}]},{"id":2,"text":" What is the correct command to permanently remove a stored procedure?","options":[{"id":1,"text":" DELETE PROCEDURE","isCorrect":false},{"id":2,"text":"REMOVE PROCEDURE","isCorrect":false},{"id":3,"text":" ALTER PROCEDURE","isCorrect":false},{"id":4,"text":"DROP PROCEDURE","isCorrect":true}]},{"id":3,"text":"Can you use the UPDATE command to modify a stored procedureΓÇÖs logic?","options":[{"id":1,"text":"Yes, always","isCorrect":false},{"id":2,"text":"No, use ALTER or DROP + CREATE","isCorrect":true},{"id":3,"text":" Only in PostgreSQL","isCorrect":false},{"id":4,"text":"Yes, with limited syntax","isCorrect":false}]},{"id":4,"text":" Which of the following is NOT a benefit of using stored procedures?","options":[{"id":1,"text":"Precompiled execution","isCorrect":false},{"id":2,"text":" Enhanced security","isCorrect":false},{"id":3,"text":"Reduces hard drive size","isCorrect":true},{"id":4,"text":"Modular programming","isCorrect":false}]},{"id":5,"text":" Which SQL clause is used to define a parameter in a stored procedure?","options":[{"id":1,"text":"IN","isCorrect":true},{"id":2,"text":"OUTER","isCorrect":false},{"id":3,"text":"PARAM","isCorrect":false},{"id":4,"text":" FIELD","isCorrect":false}]}]}	quiz	67	3	\N	t	{"questions": [{"id": 1, "text": "Which SQL command is used to create a stored procedure?", "options": [{"id": 1, "text": " MAKE PROCEDURE", "isCorrect": false}, {"id": 2, "text": "NEW PROCEDURE", "isCorrect": false}, {"id": 3, "text": "CREATE PROCEDURE", "isCorrect": true}, {"id": 4, "text": "INSERT PROCEDURE", "isCorrect": false}]}, {"id": 2, "text": " What is the correct command to permanently remove a stored procedure?", "options": [{"id": 1, "text": " DELETE PROCEDURE", "isCorrect": false}, {"id": 2, "text": "REMOVE PROCEDURE", "isCorrect": false}, {"id": 3, "text": " ALTER PROCEDURE", "isCorrect": false}, {"id": 4, "text": "DROP PROCEDURE", "isCorrect": true}]}, {"id": 3, "text": "Can you use the UPDATE command to modify a stored procedureΓÇÖs logic?", "options": [{"id": 1, "text": "Yes, always", "isCorrect": false}, {"id": 2, "text": "No, use ALTER or DROP + CREATE", "isCorrect": true}, {"id": 3, "text": " Only in PostgreSQL", "isCorrect": false}, {"id": 4, "text": "Yes, with limited syntax", "isCorrect": false}]}, {"id": 4, "text": " Which of the following is NOT a benefit of using stored procedures?", "options": [{"id": 1, "text": "Precompiled execution", "isCorrect": false}, {"id": 2, "text": " Enhanced security", "isCorrect": false}, {"id": 3, "text": "Reduces hard drive size", "isCorrect": true}, {"id": 4, "text": "Modular programming", "isCorrect": false}]}, {"id": 5, "text": " Which SQL clause is used to define a parameter in a stored procedure?", "options": [{"id": 1, "text": "IN", "isCorrect": true}, {"id": 2, "text": "OUTER", "isCorrect": false}, {"id": 3, "text": "PARAM", "isCorrect": false}, {"id": 4, "text": " FIELD", "isCorrect": false}]}]}
\.


--
-- Data for Name: modules; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.modules (id, title, description, course_id, "order") FROM stdin;
29	Module 3: Types of Software Testing (Functional & Non- Functional Testing)	\N	3	3
30	Module 4: Testing Phases 	\N	3	4
31	Module 5: SDLC vs STLC in Testing	\N	3	5
32	Module 6: QA Vs QC in Testing	\N	3	6
6	Module 1: What is Agile?	\N	2	1
7	Module 2: What is Sprint Planning?	\N	2	2
8	Module 3: Agile Values and Principles	\N	2	3
9	Module 4:  SDLC (Software Development Life Cycle)	\N	2	4
10	Module 5: What is User Story with Example?	\N	2	5
11	Module 6: What is Test case with Example?	\N	2	6
12	Module 7: How to write a Test case?	\N	2	7
13	Module 8:Partical	\N	2	8
14	Module 9: Partical Implementation	\N	2	9
15	Module 10: Analysis and write  a User story for  Holiday page	\N	2	10
16	Module 11: Analysis and write a Test case for Holiday Page	\N	2	11
17	Module 12: Analysis and Write a User Story for Add Aadhar card details	\N	2	12
18	Module 13: Analysis and Write a Test case for Add Aadhar card details	\N	2	13
19	Module 14: Scrum Ceremonies	\N	2	14
48	Module : Example Reference (Formate Userstory) 	\N	2	15
33	Module 7: Testcases in Testing	\N	3	7
34	Module 8: Test Plan in Testing	\N	3	8
73	Module 2: Custom GPT	\N	7	2
74	Module 3: Make.com	\N	7	3
68	Module 20 : Database Restoration	\N	4	19
75	Module 4: Relevance AI	\N	7	4
49	Module 1: New Module	\N	5	1
50	Module 50: New Module	\N	5	2
35	Module 9: Practical	\N	3	9
36	Module 10 : Bug Life Cycle	\N	3	10
37	Module 11 : Severity And Priority	\N	3	11
38	Module 12: Bug logging on Jira	\N	3	12
39	Module 13 : Root cause analysis	\N	3	13
40	Module 14 : Responsive in testing	\N	3	14
91	Module 8: Use Effect Hook	\N	1	8
92	Module 9: List Rendering in React JS 	\N	1	9
93	Module 10:  List and Keys in React JS	\N	1	10
45	Module 5: Key Constraints in SQL	\N	4	5
46	Module 6: Data Types in SQL 	\N	4	6
47	Module 7: SQL DDL Commands	\N	4	7
55	Module 8: SQL DCL Command	\N	4	8
87	Module 13 : SQL Joins	\N	4	20
94	Module 11:  Navigation in React	\N	1	11
95	Module 12: Axios in React	\N	1	12
56	Module 9: SQL DML Command	\N	4	9
57	Module 10: SQL DQL Command	\N	4	10
69	Module 1: Introduction on API Writing	\N	6	1
70	Module 2 : JSON in .NET API	\N	6	2
71	Module 3 : MVC (Model View Controller) in  .NET API	\N	6	3
80	Module 4 : Execute Reader type API Writing	\N	6	4
81	Module 5 : Non Execute Query type API Writing	\N	6	5
27	Module 1:  Introduction of Manual Testing	\N	3	1
28	Module 2: Types of Testing (White Box & Black Box Testing)	\N	3	2
82	Module 74: Inline Query Type API Writing	\N	6	6
83	Module 7 : XML Type API Writing	\N	6	7
96	Module 13: Create Form Using Component 	\N	1	13
97	Module 14: Project documentation ( Holiday Page )	\N	1	14
98	Module 15: Project Additional Documentation	\N	1	15
41	Module 1: Installations  of SSMS , VS Code, Postman	\N	4	1
42	Module 2: Introductions of SQL	\N	4	2
1	Module 2: New Module	\N	1	1
2	Module 3: New Module	\N	1	2
3	Module 4: New Module	\N	1	3
43	Module 3: Database Basics in SQL 	\N	4	3
44	Module 4: Client and server architecture in SQL	\N	4	4
51	Module 11: SQL TCL Command	\N	4	11
4	Module 5: New Module	\N	1	4
72	Module 1: Prompt Engineering	\N	7	1
58	Module 12: SQL Aggregate Functions	\N	4	12
59	Module 14 : SQL Views	\N	4	13
60	 Module 15 : SQL Clauses	\N	4	14
61	Module 16 :  SQL Relationship	\N	4	15
65	Module 17 : SQL Subqueries	\N	4	16
66	Module 18 : Stored Procedure 1	\N	4	17
5	Module 6: New Module	\N	1	5
89	Module 1 : Instollation of Vs Code	\N	1	6
67	Module 19 : Stored Procedure 2	\N	4	18
90	Module 7: Use State in React	\N	1	7
\.


--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.questions (id, exam_id, text, "order") FROM stdin;
202	11	What is a User Story and its Important?	0
204	9	What is the format of a User Story?What are the key components of a detailed User Story?	1
212	9	What are the key components of a Test Case?	3
213	11	 What are different types of Test Cases?	4
221	8	How do you log a bug in Jira?	0
222	8	What are the key fields to include while logging a bug in Jira?	1
223	8	What is Root Cause Analysis (RCA) in testing?	2
224	8	Why is Root Cause Analysis important in software testing?\n	3
13	1	What is Agile?	0
14	1	What are the Phases in Agile?	1
15	1	write Agile values and principle	2
16	1		3
225	8	When is RCA performed during the software testing lifecycle?	4
226	8	Explain Root Cause Analysis using the 5 Whys method.	5
227	8	Give an example of Root Cause Analysis for a defect missed in testing.	6
228	8	What is responsive testing in software QA?	7
229	8	What are the key goals of responsive testing?	8
230	8	Which tools are commonly used for responsive testing?	9
231	8	Why is it important to understand the user story before executing test cases?	10
232	8	What is the difference between functional testing and responsive testing, and how are both performed on a web application?	11
233	7	What is Agile? What is the Agile process and how does it work?	0
234	7	What are the main advantages & Disadvantages of Agile?	1
235	7	What is the Scrum Framework and how is it used in Agile?	2
236	7	Who are the members of a Scrum Team and what are their responsibilities?	3
237	7	What are Scrum Ceremonies and what role do they play in development?	4
238	7	What is the purpose of Sprint Planning, and who participates in it?	5
239	7	What are Scrum Artifacts and how do they support project execution?	6
240	7	What is SDLC, why is it important, and what are its common models?	7
241	7	1. What are the 4 Agile Values, and why are they important?\n	8
242	7	 What are the 12 Principles of Agile, and how do they guide teams?	9
243	10	What is a User Story and its Important?	0
244	10	What is the format of a User Story?What are the key components of a detailed User Story?	1
245	10	What is a Test Case in software testing?	2
246	10	What are the key components of a Test Case?	3
247	10	 What are different types of Test Cases?	4
248	10	Why are Test Cases important in software development?	5
249	10	 What are the steps to define and execute test cases?	6
83	6	 1. What is the difference between Quality Assurance (QA) and Quality Control (QC)?	0
85	6	What is a test case? What is the standard format for writing test cases?	1
87	6	What are the different types of test cases?  Why are test cases important?	2
89	6	What are the different types of test cases?	3
91	6	What is a test plan?	4
93	6	What are the main components of a test plan?What are the benefits of a test plan?	5
95	6	 What is the bug life cycle?	6
97	6	How does a bug life cycle work in JIRA?	7
99	6	What is the difference between severity and priority?	8
100	6	 What are the different types of severity and priority? 	9
201	9	What is a User Story and its Important?	0
163	2	Which methodology allows adding new features incrementally?	0
164	2	What term refers to repeating the same process to refine a product?	1
165	2	Name the person who gathers the requirements from customer?	2
166	2	Name the Phases in Agile methodology and Define the Phases In it?	3
167	2	Give any 3 to 4 Reasons why now a days Agile Methodology in More in use?	4
168	2	Give the Advantages and disadvantages of Agile Methodology.	5
169	2	Describe any two Agile Values in few word 	6
170	2	How many Principles does Agile have?	7
171	2	Describe any 6 Principles of Agile Methodology.	8
172	2	What is SDLC?	9
173	2	How many Phases we have in SDLC? Describe them.	10
174	2	What is User Story?	11
175	2	How to write a user story, Describe its format of writing.	12
176	2	What is Testcase? How it is essential in our Project.	13
177	2	writes the Steps to check where a specific teacher name: ABC is having Holiday page full access or not.	14
178	2	Write userstory and Testcases for Forgot password field	15
179	2		16
180	3	What is the Scrum Framework and how does it support Agile software development?	0
181	3	Describe the three main roles in a Scrum Team.	1
182	3	 What are Scrum Artifacts? List and explain briefly.	2
183	3	Explain the four main Scrum Ceremonies.	3
184	3	What is Software Testing, and why is it important?	4
185	3	What are the primary goals of Software Testing?	5
186	3	Differentiate between Black Box Testing and White Box Testing.	6
187	3	What are Functional and Non-Functional Testing types? Give examples.	7
188	3	 What is the Software Testing Life Cycle (STLC) and its major phases?	8
189	3	 What is the key difference between SDLC and STLC?	9
190	5	 1. What is the difference between Quality Assurance (QA) and Quality Control (QC)?	0
191	5	What is a test case? What is the standard format for writing test cases?	1
192	5	What are the different types of test cases?  Why are test cases important?	2
193	5	What are the different types of test cases?	3
194	5	What is a test plan?	4
195	5	What are the main components of a test plan?What are the benefits of a test plan?	5
196	5	 What is the bug life cycle?	6
197	5	How does a bug life cycle work in JIRA?	7
198	5	What is the difference between severity and priority?	8
199	5	 What are the different types of severity and priority? 	9
205	11	What is the format of a User Story?What are the key components of a detailed User Story?	1
207	11	What is a Test Case in software testing?	2
208	9	What is a Test Case in software testing?	2
210	11	What are the key components of a Test Case?	3
215	11	Why are Test Cases important in software development?	5
217	9	 What are different types of Test Cases?	4
218	11	 What are the steps to define and execute test cases?	6
219	9	Why are Test Cases important in software development?	5
220	9	 What are the steps to define and execute test cases?	6
\.


--
-- Data for Name: session; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.session (sid, sess, expire) FROM stdin;
ZCN7S1WKCc1YdN0E5qigWm6702K7olZC	{"cookie":{"originalMaxAge":86400000,"expires":"2025-08-24T12:34:01.740Z","secure":true,"httpOnly":true,"path":"/"},"passport":{"user":15}}	2025-08-24 12:34:03
AiVG-Gt2PmO5nlm7WAUN4IzCmmu28jZC	{"cookie":{"originalMaxAge":86400000,"expires":"2025-08-24T10:33:41.166Z","secure":true,"httpOnly":true,"path":"/"},"passport":{"user":24}}	2025-08-24 11:49:41
PxAgJe_T6MUZMKl_3vYLq7lV-lP75Fz-	{"cookie":{"originalMaxAge":86400000,"expires":"2025-08-23T06:07:04.521Z","secure":true,"httpOnly":true,"path":"/"},"passport":{"user":22}}	2025-08-24 03:46:22
\.


--
-- Data for Name: tenants; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tenants (id, name, subdomain) FROM stdin;
1	Central University	central
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.users (id, username, password, email, first_name, last_name, mobile_number, gender, date_of_birth, education_level, school_college, year_of_study, role, tenant_id, profile_photo) FROM stdin;
1	admin	2ebb2dbf0cee4055e0aaf72fd099c966630dd30d29ee4222f3d42ce0d6472dcc111a878f954caa6f07baa0b414771dd31271b0d66e7243658b4c1d760434d93c.91dd66c6918ebfe64493637790414f0e	admin@gmail.com	Admin	User	9359273782	Male	2002-11-16	Graduate	YTC	Completed	admin	1	null
2	Yogesh	1363d1ab1369a086eb9a8d7faa53e4347954c0ab48ceebaa6be8f7f4a29d83b9e9420ea0070c91998446cc1db1bb368e145085ef7f6f8efac7baa2b950e02a39.d4a9922e3a5b11db552662c83061298e	yogeshkale9955@gmail.com	Yogesh	Kale	8149672576	Male	1999-05-05	Graduate	G H Raisoni college jalgaon	Completed	student	1	null
3	Sushant	a5b59701a233cc3100903e862031f3bea40f9fd4c5327126538b5203f708bf655a17f28ad046d9a4fb932295071e5f67d3ffd25970e097a0a580ec7a72157a92.f513fd3fc82b194ff0ae225d4ae3be4f	sushantsonawane2508@gmail.com	sushant	sonawane	8956339398	Male	2002-08-25	Postgraduate	MES Abasaheb Garware College Pune 	2nd Year	student	1	null
4	Student1	2c100c9b33380cd5615da2f337eeab93a65f5a4ca22c138a1cda4967696c9d5beb985c18a2baf15d988fb11fd05ce0f7e42269240a191f9ed8dd45f3af05611b.a1542843538c9ec0145885ad382effcf	gowrimane101@gmail.com	Keerthi	Jadhav	7558410549	Female	2000-02-01	Graduate	AITRC ,Vita	Completed	student	1	null
5	shejwalaa01@gmail.com	5fc5d3425896c138bb004292420149e6835a1c0bcc71c49982f14c432ec61b1fb50a1f5895f34d0695d6ade34910cadc51902469171a586a1d2db4205c7a6dd3.e454b79a88250ce4665d8c9c98dbe27e	shejwalaa01@gmail.com	Ankita	Shejwal	9067646685	Female	2001-01-22	Graduate	SNDDCOE & RC YEOLA	Completed	student	1	null
6	Yashashree Suryawanshi	bc30949391bbf62fbe2b10e846228895277a8a0c53866fe47637c87afe1ea14f73ef6fb9a8c98c00a1b541c9437f5dcdadb3a34fc3499ec358e4df083a3e5ccc.7f2a33c5c24968b486a94a1416054118	suryawanshiyashashree23@gmail.com	Yashashree	Suryawanshi	7499341390	Other	2002-04-02	Graduate	Adarsh Institute Of Technology And Research Center, Vita	Completed	student	1	null
7	student2	0f0c6fdc96fab7c0f4390cf8ccecdc20211bdbd7e3168e8f4f17fd0c340acc1451ab4932e30447613a685cf87272729d6f4a46ca18fe643ea75f3b93d1f30cf5.5d14a713720e828bf821ab9af76e2c29	student2@gmail.com	student2	user	4567891235	Male	2000-06-13	Graduate	YTC	Final Year	student	1	\N
8	john123	35ad9cdfa1fa2632fda3c03e9cdc6c5df19bcd753d70d8b32777689a37f209ce5802699b204b7d9ebb9714a7dc1e625bf1f431700b8958dbdeef976c362dc3ae.709022a38b5cfe1d8baadbe07cbd0e47	john@gmail.com	John	Doe	4859172558	Male	2008-02-05	Graduate	abc	Completed	student	1	profiles/profile-1749810814555-36941005.jpg
9	Kunal Bandal	07cbbc122a915ddd69f095a89a7c03170c63eb5954a436a1ed3df3fbee5f86d24223483fe4638cdab258cb80ca8274c15c6350f206f1c7ce566e82ae82e219e2.0db4ee87e384d275580e54d76e16b0ca	bandalkunal0@gmail.com	Kunal	Bandal	7249033506	Male	2004-04-24	Graduate	Anantrao thopte collage bhor	Completed	student	1	\N
20	AyushW11	812a90663aff102aa327cf7bd69b469b65f1aa19747610fbc1efd027faa92786453f52e65db85516b365c28e9d32bc17ecf5f16e52519902906f4140a6a1c017.3fc8cad2a6af33bce51481f9b834e75a	ayushwaghmode1995@gmai.com	Ayush	Waghmode	9130144812	Male	2003-03-11	Graduate	D.Y.Patil Agriculture and technical University,Talsande	4th Year	student	1	\N
10	GayatriK	018891edcffbbd92a7bc95a580df50b4f87d090b926ec7f455d36a144c05cc8fa3ead11fb5ee4668b86d2c99f20e10d83b01d27ee8d333e67498fc6607fb22e5.28c4156fc1904dc362fe10994c2e6ac1	gayatrikopnar@gmail.com	Gayatri 	kopnar	8767591451	Female	2003-11-26	Graduate	GSMCOE ,Balewadi	Completed	student	1	\N
11	Yashashree Suryawanshi 	ed648b4e7cfd3a52f1d271b5541fee7e80a58383022146bd50f4389b0e430e2ba8714a385cb99380be021c7a1e48eb31769c58ac468296524ef4139537a2956c.922ef591d7c7ea8a8c42c331b8e64ae9	suryawanshiyashashree23@gmail.com	Yashashree	Suryawanshi	7499341390	Female	2002-04-02	Graduate	AITRC,Vita	Completed	student	1	\N
12	sayalimhatre	c04745ad05046edf066f30924378e404d13dbaf04426af87d1bb1a134d9fce3f2def1e0c41393000d95a243dc4d329714f1211f2c872fb756022d1d6aab68661.476b46abe8bd8446d03468ac207c60b0	sayalimhatre0617@gmail.com	Sayali	Mhatre	08605971972	Female	2002-03-24	Graduate	PCE	Completed	student	1	\N
13	AkankshaK	6d692885c31bd3a5b3362370b9d7aeb688e11713dbf2162da1abae1315c04681bf5d758b7919856247493bb3e38fd900e7b204c186344dd056ec8b32b75038e8.43dfc44de85d29788fb9e51e1efbbbf4	akankshakurkute392@gmail.com	Akanksha	Kurkute	7385116969	Female	2001-08-01	Graduate	Adarsh Institute of technology research center , Vita	Completed	student	1	\N
14	Kalyani More	8a8ab3b8c1aa64997cf403768badc4c1ce6fc49592183c01d2c5c4152d528ebbea455627f271ff242697c7989c98cd29e5ae42e51407d0de5baaeaf217b40317.53cbb4bbc11c2a8852c2475dcb05d975	Kalyanimore91@gmail.com	Kalyani 	More	9893610502	Female	1992-09-02	Postgraduate	Science College	Completed	student	1	\N
15	Namrata15	ab484380e25fd8394fcbd19cd5bc6ad6edcc96b69e03d2c495e5b3112981dac0173218846d995336e55beb026e8590e57a4a3d260ee0d94cc8fcc43a36ccdf5d.f8f40e3e80ed1de02d0b204d09b54f78	jadhavnamrata785@gmail.com	Namrata	Jadhav	8983703314	Female	2004-05-15	Graduate	SPMM Satara	Completed	student	1	\N
16	Shital Bhalerao 	c570af0a353f46b89ee8a8117b7ab54117a9f5e488e5fc85a2f77e1020611f643b8f8076af76579cc1c6d7dc0aa53ec5f591aa0c1ded9bf3d27b601ee539e5da.7be45b64617452cc15721b025599fc99	shitalbhalerao1999@gmail.com	Shital	Bhalerao	9503294042	Female	1999-09-22	Graduate	SND COE OF ENGG &Research CENTER Yeola	Completed	student	1	\N
17	Yashu Suryawanshi	9fc62c6df70c92dec8eb6cd210174386a905913b93e6e00fd58fd976ccf603e80fe576813923f1ebca7bb7c16fb0bb12e8f476ef0fc253fb533f1fc7c5a4292d.cb5521d840f19a2bec19a432e617a914	suryawanshiyashashree23@gmail.com	Yashashree	Suryawanshi	7499341390	Female	2002-04-02	Graduate	AITRC	Completed	student	1	profiles/profile-1751974777635-175912853.jpg
18	shitalbhalerao1999@gmail.com	531a658ed1a792514f70101e49d36084bd51fd8bccf59eac74407327c2dab313747769ffdd761cb7d732cf6317efcb96a87b04893acac7a14a2ce298933ebeb7.896dc11982b93f4c70be59c6a8e8aba0	shitalbhalerao1999@gmail.com	Shital	Bhalerao	9503294042	Female	1999-09-22	Graduate	SND COE OF ENGG &Research CENTER Yeola	Completed	student	1	\N
19	rutujachavan_2030	343d1c91f6cdc4383ae8f089c9fe2c33917537884aac5c1b24c6bc3be3a2c0212f86af774cb134c65005d1efc8a0abb88a06cda9ed5b5cf4fd728cfc854700e4.409c33169d49db2f7f79a427cf2a15ab	rutujachavan6702@gmail.com	Rutuja	Chavan	8421190420	Prefer not to say	2005-03-30	Graduate	D.Y.Patil agricultural and technical university , Talsande	4th Year	student	1	\N
21	Pratiksha Nikam	7ec07ea8268fcf3a76df3e5a94f8de05a893819f492ad48753b30662f109cd470dcb424a7c39b146dcbaab04e279fb6cdfee9ea1988b9a32fc97116cfbfb7097.5597e6b5b26db23412d8298761542238	pratikshanikam247@gmail.com	Pratiksha	Nikam	9156909681	Female	2003-10-11	Graduate	DY patil agriculture and technical university,Talsande	4th Year	student	1	\N
22	PRATHMESH007	1af11af2e91fc6e9d76634886124290f2d6d4aaea6a6939eb863cf0db8ad3d911a052f52cc760e94f876e76a592b52fb6c99e1af2791939bada6f83eac824bbe.4e1751542e3cab57fe78b72c17ba85c0	ghagareprathmesh5@gmail.com	Prathmesh 	ghagare	8767354705	Male	2003-09-20	Graduate	D Y PATIL COLLAGE OF AGRICULTURE AND TECHNICAL UNIVERSITY  KOLHAPUR 	4th Year	student	1	\N
23	Aman Hukkerikar	ba248636e0009bbe99952ccebe7c3af0167cfb1a2335cb25135d0d41cd8f5ad7f3897a5b0dedc85daedfeb899f830b8df2e02f80dba2745b1125b6b3536c21ad.0640bf6768bb9fc27e339b91936f5637	ashhukkerikar27@gmail.com	Ashraf	Hukkerikar	9322628571	Male	2004-05-27	Graduate	 D. Y. Patil Agriculture & Technical University	4th Year	student	1	\N
24	Yutik Sonawane	c9a67d88220ae1e1ba5bd037e16089d293d9acda9ca6f9cb738c4e9fc4b62a37c1368a8c7b868938f6fcbc8d18f34ae06f0811e8d9e0abc5b503b116ab03180d.ce6c2d49ed377abecc7b8bfab680f8eb	yutiksonawane007@gmail.com	Yutik	Sonawane	8308480007	Male	2003-06-14	Graduate	K.T.H.M College, Nashik	Completed	student	1	\N
25	abhijeet 1903	910bdb279bd597fa0653d44402ea74dc56a60698b17759d62c62a8480f434281700488da92a6a59aed43623ce49df5b19ae9bc94e31eb769aa0255f9646fe4ae.3802a23adc47c4dd9ed69d02420100bf	abhijeet.dubal4@gmail.com	abhijeet	dubal	8600050689	Male	2003-03-19	Graduate	sahyadri college of agricultural enggineering;yeshwantnagar	Completed	student	1	\N
26	Shreyas2401	aa499a07aecb68c5ad5d67869e336ae033f119b86d2230e3a2842ce54d2bd05205a95a2f76ccdbec85b43f2dfe371bf2c23d3457dca81adb40832414ace90bf2.c64f6e01da943e5927386c8c7e33c7f9	shreyasmatale2004@gmail.com	Shreyas	Matale	9175853289	Male	2004-06-24	Graduate	D Y Patil Agriculture And Technical University	4th Year	student	1	\N
27	Abhi1903	0373be9fdf27e601a2c643eeb555c5097072c6c2c5b3d942cf8389c4c9c2c46f21fa6b8dc512b96001481f4a2277f7b9e5e8a28a9c987a650cdd200866bbf1d2.a147fadf84bd1ae4c6e5e726ba33771e	abhijeet.dubal4@gmail.com	Abhijeet	Dubal	8600050689	Male	2003-03-19	Graduate	sahyadri college of agricultural enggineering;yeshwantnagar	Completed	student	1	\N
\.


--
-- Name: activity_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.activity_logs_id_seq', 1568, true);


--
-- Name: batch_enrollments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.batch_enrollments_id_seq', 9, true);


--
-- Name: batches_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.batches_id_seq', 3, true);


--
-- Name: courses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.courses_id_seq', 7, true);


--
-- Name: enrollments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.enrollments_id_seq', 49, true);


--
-- Name: exam_attempts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.exam_attempts_id_seq', 19, true);


--
-- Name: exams_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.exams_id_seq', 11, true);


--
-- Name: lesson_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.lesson_progress_id_seq', 772, true);


--
-- Name: lessons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.lessons_id_seq', 480, true);


--
-- Name: modules_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.modules_id_seq', 98, true);


--
-- Name: questions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.questions_id_seq', 249, true);


--
-- Name: tenants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.tenants_id_seq', 1, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: neondb_owner
--

SELECT pg_catalog.setval('public.users_id_seq', 27, true);


--
-- Name: activity_logs activity_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.activity_logs
    ADD CONSTRAINT activity_logs_pkey PRIMARY KEY (id);


--
-- Name: batch_enrollments batch_enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.batch_enrollments
    ADD CONSTRAINT batch_enrollments_pkey PRIMARY KEY (id);


--
-- Name: batches batches_batch_code_unique; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.batches
    ADD CONSTRAINT batches_batch_code_unique UNIQUE (batch_code);


--
-- Name: batches batches_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.batches
    ADD CONSTRAINT batches_pkey PRIMARY KEY (id);


--
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (id);


--
-- Name: enrollments enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_pkey PRIMARY KEY (id);


--
-- Name: exam_attempts exam_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.exam_attempts
    ADD CONSTRAINT exam_attempts_pkey PRIMARY KEY (id);


--
-- Name: exams exams_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.exams
    ADD CONSTRAINT exams_pkey PRIMARY KEY (id);


--
-- Name: lesson_progress lesson_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT lesson_progress_pkey PRIMARY KEY (id);


--
-- Name: lessons lessons_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.lessons
    ADD CONSTRAINT lessons_pkey PRIMARY KEY (id);


--
-- Name: modules modules_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.modules
    ADD CONSTRAINT modules_pkey PRIMARY KEY (id);


--
-- Name: questions questions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.questions
    ADD CONSTRAINT questions_pkey PRIMARY KEY (id);


--
-- Name: session session_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.session
    ADD CONSTRAINT session_pkey PRIMARY KEY (sid);


--
-- Name: tenants tenants_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tenants
    ADD CONSTRAINT tenants_pkey PRIMARY KEY (id);


--
-- Name: tenants tenants_subdomain_unique; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tenants
    ADD CONSTRAINT tenants_subdomain_unique UNIQUE (subdomain);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_unique; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_unique UNIQUE (username);


--
-- Name: IDX_session_expire; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX "IDX_session_expire" ON public.session USING btree (expire);


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO neon_superuser WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON TABLES TO neon_superuser WITH GRANT OPTION;


--
-- PostgreSQL database dump complete
--

\unrestrict maGTmrQtZ921nMIj2TWLDQMawbZ49JbYNv2T3xkghR39BXu0Eod6B4p6n4vEGeb

