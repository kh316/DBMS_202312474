--
-- PostgreSQL database dump
--

\restrict DCx04UNuogvJyxlUKIHVvEsU9EI3gDrRxp2gTU4Y5NJvtJ0jj7OggWGNomeNYWp

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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
-- Name: address_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.address_type AS (
	street character varying(100),
	city character varying(50),
	country character varying(50)
);


ALTER TYPE public.address_type OWNER TO postgres;

--
-- Name: contact_info_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.contact_info_type AS (
	email character varying(100),
	phones character varying(20)[]
);


ALTER TYPE public.contact_info_type OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbl_academic_event; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_academic_event (
    event_id integer NOT NULL,
    event_name character varying(100) NOT NULL,
    event_date date NOT NULL
);


ALTER TABLE public.tbl_academic_event OWNER TO postgres;

--
-- Name: tbl_academic_event_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_academic_event_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_academic_event_event_id_seq OWNER TO postgres;

--
-- Name: tbl_academic_event_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_academic_event_event_id_seq OWNED BY public.tbl_academic_event.event_id;


--
-- Name: tbl_academic_space; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_academic_space (
    space_id integer NOT NULL,
    space_name character varying(50) NOT NULL,
    space_type character varying(20),
    capacity integer,
    CONSTRAINT tbl_academic_space_capacity_check CHECK ((capacity > 0)),
    CONSTRAINT tbl_academic_space_space_type_check CHECK (((space_type)::text = ANY ((ARRAY['Classroom'::character varying, 'Laboratory'::character varying, 'Auditorium'::character varying])::text[])))
);


ALTER TABLE public.tbl_academic_space OWNER TO postgres;

--
-- Name: tbl_academic_space_space_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_academic_space_space_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_academic_space_space_id_seq OWNER TO postgres;

--
-- Name: tbl_academic_space_space_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_academic_space_space_id_seq OWNED BY public.tbl_academic_space.space_id;


--
-- Name: tbl_course; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_course (
    course_id integer NOT NULL,
    course_name character varying(100) NOT NULL,
    credits integer,
    department_id integer,
    CONSTRAINT tbl_course_credits_check CHECK ((credits > 0))
);


ALTER TABLE public.tbl_course OWNER TO postgres;

--
-- Name: tbl_course_course_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_course_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_course_course_id_seq OWNER TO postgres;

--
-- Name: tbl_course_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_course_course_id_seq OWNED BY public.tbl_course.course_id;


--
-- Name: tbl_department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_department (
    department_id integer NOT NULL,
    department_name character varying(100) NOT NULL,
    faculty_id integer
);


ALTER TABLE public.tbl_department OWNER TO postgres;

--
-- Name: tbl_department_department_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_department_department_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_department_department_id_seq OWNER TO postgres;

--
-- Name: tbl_department_department_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_department_department_id_seq OWNED BY public.tbl_department.department_id;


--
-- Name: tbl_enrollment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_enrollment (
    enrollment_id integer NOT NULL,
    student_id integer,
    course_id integer,
    enrollment_date date DEFAULT CURRENT_DATE,
    grade numeric(5,2),
    CONSTRAINT tbl_enrollment_grade_check CHECK (((grade >= 0.00) AND (grade <= 100.00)))
);


ALTER TABLE public.tbl_enrollment OWNER TO postgres;

--
-- Name: tbl_enrollment_enrollment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_enrollment_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_enrollment_enrollment_id_seq OWNER TO postgres;

--
-- Name: tbl_enrollment_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_enrollment_enrollment_id_seq OWNED BY public.tbl_enrollment.enrollment_id;


--
-- Name: tbl_event_participant; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_event_participant (
    participant_id integer NOT NULL,
    event_id integer,
    person_id integer,
    participant_role character varying(20),
    CONSTRAINT tbl_event_participant_participant_role_check CHECK (((participant_role)::text = ANY ((ARRAY['Student'::character varying, 'Lecturer'::character varying, 'Guest'::character varying])::text[])))
);


ALTER TABLE public.tbl_event_participant OWNER TO postgres;

--
-- Name: tbl_event_participant_participant_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_event_participant_participant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_event_participant_participant_id_seq OWNER TO postgres;

--
-- Name: tbl_event_participant_participant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_event_participant_participant_id_seq OWNED BY public.tbl_event_participant.participant_id;


--
-- Name: tbl_faculty; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_faculty (
    faculty_id integer NOT NULL,
    faculty_name character varying(100) NOT NULL
);


ALTER TABLE public.tbl_faculty OWNER TO postgres;

--
-- Name: tbl_faculty_faculty_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_faculty_faculty_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_faculty_faculty_id_seq OWNER TO postgres;

--
-- Name: tbl_faculty_faculty_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_faculty_faculty_id_seq OWNED BY public.tbl_faculty.faculty_id;


--
-- Name: tbl_person; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_person (
    person_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    address public.address_type,
    contact public.contact_info_type
);


ALTER TABLE public.tbl_person OWNER TO postgres;

--
-- Name: tbl_lecturer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_lecturer (
    lecturer_id integer NOT NULL,
    employee_code character varying(20),
    department_id integer
)
INHERITS (public.tbl_person);


ALTER TABLE public.tbl_lecturer OWNER TO postgres;

--
-- Name: tbl_lecturer_lecturer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_lecturer_lecturer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_lecturer_lecturer_id_seq OWNER TO postgres;

--
-- Name: tbl_lecturer_lecturer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_lecturer_lecturer_id_seq OWNED BY public.tbl_lecturer.lecturer_id;


--
-- Name: tbl_person_person_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_person_person_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_person_person_id_seq OWNER TO postgres;

--
-- Name: tbl_person_person_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_person_person_id_seq OWNED BY public.tbl_person.person_id;


--
-- Name: tbl_research_project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_research_project (
    project_id integer NOT NULL,
    title character varying(200) NOT NULL,
    budget numeric(12,2),
    metadata jsonb
);


ALTER TABLE public.tbl_research_project OWNER TO postgres;

--
-- Name: tbl_research_project_project_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_research_project_project_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_research_project_project_id_seq OWNER TO postgres;

--
-- Name: tbl_research_project_project_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_research_project_project_id_seq OWNED BY public.tbl_research_project.project_id;


--
-- Name: tbl_resource; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_resource (
    resource_id integer NOT NULL,
    resource_name character varying(50) NOT NULL,
    quantity integer DEFAULT 1,
    department_id integer
);


ALTER TABLE public.tbl_resource OWNER TO postgres;

--
-- Name: tbl_resource_resource_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_resource_resource_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_resource_resource_id_seq OWNER TO postgres;

--
-- Name: tbl_resource_resource_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_resource_resource_id_seq OWNED BY public.tbl_resource.resource_id;


--
-- Name: tbl_student; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbl_student (
    student_id integer NOT NULL,
    department_id integer,
    enrollment_date date DEFAULT CURRENT_DATE
)
INHERITS (public.tbl_person);


ALTER TABLE public.tbl_student OWNER TO postgres;

--
-- Name: tbl_student_student_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tbl_student_student_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tbl_student_student_id_seq OWNER TO postgres;

--
-- Name: tbl_student_student_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tbl_student_student_id_seq OWNED BY public.tbl_student.student_id;


--
-- Name: tbl_academic_event event_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_academic_event ALTER COLUMN event_id SET DEFAULT nextval('public.tbl_academic_event_event_id_seq'::regclass);


--
-- Name: tbl_academic_space space_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_academic_space ALTER COLUMN space_id SET DEFAULT nextval('public.tbl_academic_space_space_id_seq'::regclass);


--
-- Name: tbl_course course_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_course ALTER COLUMN course_id SET DEFAULT nextval('public.tbl_course_course_id_seq'::regclass);


--
-- Name: tbl_department department_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_department ALTER COLUMN department_id SET DEFAULT nextval('public.tbl_department_department_id_seq'::regclass);


--
-- Name: tbl_enrollment enrollment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_enrollment ALTER COLUMN enrollment_id SET DEFAULT nextval('public.tbl_enrollment_enrollment_id_seq'::regclass);


--
-- Name: tbl_event_participant participant_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_event_participant ALTER COLUMN participant_id SET DEFAULT nextval('public.tbl_event_participant_participant_id_seq'::regclass);


--
-- Name: tbl_faculty faculty_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_faculty ALTER COLUMN faculty_id SET DEFAULT nextval('public.tbl_faculty_faculty_id_seq'::regclass);


--
-- Name: tbl_lecturer person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_lecturer ALTER COLUMN person_id SET DEFAULT nextval('public.tbl_person_person_id_seq'::regclass);


--
-- Name: tbl_lecturer lecturer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_lecturer ALTER COLUMN lecturer_id SET DEFAULT nextval('public.tbl_lecturer_lecturer_id_seq'::regclass);


--
-- Name: tbl_person person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_person ALTER COLUMN person_id SET DEFAULT nextval('public.tbl_person_person_id_seq'::regclass);


--
-- Name: tbl_research_project project_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_research_project ALTER COLUMN project_id SET DEFAULT nextval('public.tbl_research_project_project_id_seq'::regclass);


--
-- Name: tbl_resource resource_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_resource ALTER COLUMN resource_id SET DEFAULT nextval('public.tbl_resource_resource_id_seq'::regclass);


--
-- Name: tbl_student person_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_student ALTER COLUMN person_id SET DEFAULT nextval('public.tbl_person_person_id_seq'::regclass);


--
-- Name: tbl_student student_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_student ALTER COLUMN student_id SET DEFAULT nextval('public.tbl_student_student_id_seq'::regclass);


--
-- Data for Name: tbl_academic_event; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_academic_event (event_id, event_name, event_date) FROM stdin;
\.


--
-- Data for Name: tbl_academic_space; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_academic_space (space_id, space_name, space_type, capacity) FROM stdin;
1	Room 101	Classroom	60
2	Lab A	Laboratory	35
3	Main Auditorium	Auditorium	150
\.


--
-- Data for Name: tbl_course; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_course (course_id, course_name, credits, department_id) FROM stdin;
1	Advanced Database Course 1	4	2
2	Advanced Database Course 2	5	3
3	Advanced Database Course 3	3	4
4	Advanced Database Course 4	4	1
5	Advanced Database Course 5	5	2
6	Advanced Database Course 6	3	3
7	Advanced Database Course 7	4	4
8	Advanced Database Course 8	5	1
9	Advanced Database Course 9	3	2
10	Advanced Database Course 10	4	3
11	Advanced Database Course 11	5	4
12	Advanced Database Course 12	3	1
13	Advanced Database Course 13	4	2
14	Advanced Database Course 14	5	3
15	Advanced Database Course 15	3	4
16	Advanced Database Course 16	4	1
17	Advanced Database Course 17	5	2
18	Advanced Database Course 18	3	3
19	Advanced Database Course 19	4	4
20	Advanced Database Course 20	5	1
21	Advanced Database Course 21	3	2
22	Advanced Database Course 22	4	3
23	Advanced Database Course 23	5	4
24	Advanced Database Course 24	3	1
25	Advanced Database Course 25	4	2
26	Advanced Database Course 26	5	3
27	Advanced Database Course 27	3	4
28	Advanced Database Course 28	4	1
29	Advanced Database Course 29	5	2
30	Advanced Database Course 30	3	3
\.


--
-- Data for Name: tbl_department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_department (department_id, department_name, faculty_id) FROM stdin;
1	Computer Science	1
2	Information Technology	1
3	Finance	2
4	Accounting	2
\.


--
-- Data for Name: tbl_enrollment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_enrollment (enrollment_id, student_id, course_id, enrollment_date, grade) FROM stdin;
1	2	2	2026-06-16	60.26
2	3	3	2026-06-16	60.52
3	4	4	2026-06-16	60.78
4	5	5	2026-06-16	61.04
5	6	6	2026-06-16	61.30
6	7	7	2026-06-16	61.56
7	8	8	2026-06-16	61.82
8	9	9	2026-06-16	62.08
9	10	10	2026-06-16	62.34
10	11	11	2026-06-16	62.60
11	12	12	2026-06-16	62.86
12	13	13	2026-06-16	63.12
13	14	14	2026-06-16	63.38
14	15	15	2026-06-16	63.64
15	16	16	2026-06-16	63.90
16	17	17	2026-06-16	64.16
17	18	18	2026-06-16	64.42
18	19	19	2026-06-16	64.68
19	20	20	2026-06-16	64.94
20	21	21	2026-06-16	65.20
21	22	22	2026-06-16	65.46
22	23	23	2026-06-16	65.72
23	24	24	2026-06-16	65.98
24	25	25	2026-06-16	66.24
25	26	26	2026-06-16	66.50
26	27	27	2026-06-16	66.76
27	28	28	2026-06-16	67.02
28	29	29	2026-06-16	67.28
29	30	30	2026-06-16	67.54
30	31	1	2026-06-16	67.80
31	32	2	2026-06-16	68.06
32	33	3	2026-06-16	68.32
33	34	4	2026-06-16	68.58
34	35	5	2026-06-16	68.84
35	36	6	2026-06-16	69.10
36	37	7	2026-06-16	69.36
37	38	8	2026-06-16	69.62
38	39	9	2026-06-16	69.88
39	40	10	2026-06-16	70.14
40	41	11	2026-06-16	70.40
41	42	12	2026-06-16	70.66
42	43	13	2026-06-16	70.92
43	44	14	2026-06-16	71.18
44	45	15	2026-06-16	71.44
45	46	16	2026-06-16	71.70
46	47	17	2026-06-16	71.96
47	48	18	2026-06-16	72.22
48	49	19	2026-06-16	72.48
49	50	20	2026-06-16	72.74
50	51	21	2026-06-16	73.00
51	52	22	2026-06-16	73.26
52	53	23	2026-06-16	73.52
53	54	24	2026-06-16	73.78
54	55	25	2026-06-16	74.04
55	56	26	2026-06-16	74.30
56	57	27	2026-06-16	74.56
57	58	28	2026-06-16	74.82
58	59	29	2026-06-16	75.08
59	60	30	2026-06-16	75.34
60	61	1	2026-06-16	75.60
61	62	2	2026-06-16	75.86
62	63	3	2026-06-16	76.12
63	64	4	2026-06-16	76.38
64	65	5	2026-06-16	76.64
65	66	6	2026-06-16	76.90
66	67	7	2026-06-16	77.16
67	68	8	2026-06-16	77.42
68	69	9	2026-06-16	77.68
69	70	10	2026-06-16	77.94
70	71	11	2026-06-16	78.20
71	72	12	2026-06-16	78.46
72	73	13	2026-06-16	78.72
73	74	14	2026-06-16	78.98
74	75	15	2026-06-16	79.24
75	76	16	2026-06-16	79.50
76	77	17	2026-06-16	79.76
77	78	18	2026-06-16	80.02
78	79	19	2026-06-16	80.28
79	80	20	2026-06-16	80.54
80	81	21	2026-06-16	80.80
81	82	22	2026-06-16	81.06
82	83	23	2026-06-16	81.32
83	84	24	2026-06-16	81.58
84	85	25	2026-06-16	81.84
85	86	26	2026-06-16	82.10
86	87	27	2026-06-16	82.36
87	88	28	2026-06-16	82.62
88	89	29	2026-06-16	82.88
89	90	30	2026-06-16	83.14
90	91	1	2026-06-16	83.40
91	92	2	2026-06-16	83.66
92	93	3	2026-06-16	83.92
93	94	4	2026-06-16	84.18
94	95	5	2026-06-16	84.44
95	96	6	2026-06-16	84.70
96	97	7	2026-06-16	84.96
97	98	8	2026-06-16	85.22
98	99	9	2026-06-16	85.48
99	100	10	2026-06-16	85.74
100	1	11	2026-06-16	86.00
101	2	12	2026-06-16	86.26
102	3	13	2026-06-16	86.52
103	4	14	2026-06-16	86.78
104	5	15	2026-06-16	87.04
105	6	16	2026-06-16	87.30
106	7	17	2026-06-16	87.56
107	8	18	2026-06-16	87.82
108	9	19	2026-06-16	88.08
109	10	20	2026-06-16	88.34
110	11	21	2026-06-16	88.60
111	12	22	2026-06-16	88.86
112	13	23	2026-06-16	89.12
113	14	24	2026-06-16	89.38
114	15	25	2026-06-16	89.64
115	16	26	2026-06-16	89.90
116	17	27	2026-06-16	90.16
117	18	28	2026-06-16	90.42
118	19	29	2026-06-16	90.68
119	20	30	2026-06-16	90.94
120	21	1	2026-06-16	91.20
121	22	2	2026-06-16	91.46
122	23	3	2026-06-16	91.72
123	24	4	2026-06-16	91.98
124	25	5	2026-06-16	92.24
125	26	6	2026-06-16	92.50
126	27	7	2026-06-16	92.76
127	28	8	2026-06-16	93.02
128	29	9	2026-06-16	93.28
129	30	10	2026-06-16	93.54
130	31	11	2026-06-16	93.80
131	32	12	2026-06-16	94.06
132	33	13	2026-06-16	94.32
133	34	14	2026-06-16	94.58
134	35	15	2026-06-16	94.84
135	36	16	2026-06-16	95.10
136	37	17	2026-06-16	95.36
137	38	18	2026-06-16	95.62
138	39	19	2026-06-16	95.88
139	40	20	2026-06-16	96.14
140	41	21	2026-06-16	96.40
141	42	22	2026-06-16	96.66
142	43	23	2026-06-16	96.92
143	44	24	2026-06-16	97.18
144	45	25	2026-06-16	97.44
145	46	26	2026-06-16	97.70
146	47	27	2026-06-16	97.96
147	48	28	2026-06-16	98.22
148	49	29	2026-06-16	98.48
149	50	30	2026-06-16	98.74
150	51	1	2026-06-16	99.00
\.


--
-- Data for Name: tbl_event_participant; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_event_participant (participant_id, event_id, person_id, participant_role) FROM stdin;
\.


--
-- Data for Name: tbl_faculty; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_faculty (faculty_id, faculty_name) FROM stdin;
1	Faculty of Computing and IT
2	Faculty of Economics
\.


--
-- Data for Name: tbl_lecturer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_lecturer (person_id, first_name, last_name, address, contact, lecturer_id, employee_code, department_id) FROM stdin;
101	Lecturer_FN_1	Lecturer_LN_1	("Avenue 1",Kigali,Rwanda)	(lecturer_1@ulk.ac.rw,{+2507860001})	1	EMP1001	2
102	Lecturer_FN_2	Lecturer_LN_2	("Avenue 2",Kigali,Rwanda)	(lecturer_2@ulk.ac.rw,{+2507860002})	2	EMP1002	3
103	Lecturer_FN_3	Lecturer_LN_3	("Avenue 3",Kigali,Rwanda)	(lecturer_3@ulk.ac.rw,{+2507860003})	3	EMP1003	4
104	Lecturer_FN_4	Lecturer_LN_4	("Avenue 4",Kigali,Rwanda)	(lecturer_4@ulk.ac.rw,{+2507860004})	4	EMP1004	1
105	Lecturer_FN_5	Lecturer_LN_5	("Avenue 5",Kigali,Rwanda)	(lecturer_5@ulk.ac.rw,{+2507860005})	5	EMP1005	2
106	Lecturer_FN_6	Lecturer_LN_6	("Avenue 6",Kigali,Rwanda)	(lecturer_6@ulk.ac.rw,{+2507860006})	6	EMP1006	3
107	Lecturer_FN_7	Lecturer_LN_7	("Avenue 7",Kigali,Rwanda)	(lecturer_7@ulk.ac.rw,{+2507860007})	7	EMP1007	4
108	Lecturer_FN_8	Lecturer_LN_8	("Avenue 8",Kigali,Rwanda)	(lecturer_8@ulk.ac.rw,{+2507860008})	8	EMP1008	1
109	Lecturer_FN_9	Lecturer_LN_9	("Avenue 9",Kigali,Rwanda)	(lecturer_9@ulk.ac.rw,{+2507860009})	9	EMP1009	2
110	Lecturer_FN_10	Lecturer_LN_10	("Avenue 10",Kigali,Rwanda)	(lecturer_10@ulk.ac.rw,{+25078600010})	10	EMP1010	3
111	Lecturer_FN_11	Lecturer_LN_11	("Avenue 11",Kigali,Rwanda)	(lecturer_11@ulk.ac.rw,{+25078600011})	11	EMP1011	4
112	Lecturer_FN_12	Lecturer_LN_12	("Avenue 12",Kigali,Rwanda)	(lecturer_12@ulk.ac.rw,{+25078600012})	12	EMP1012	1
113	Lecturer_FN_13	Lecturer_LN_13	("Avenue 13",Kigali,Rwanda)	(lecturer_13@ulk.ac.rw,{+25078600013})	13	EMP1013	2
114	Lecturer_FN_14	Lecturer_LN_14	("Avenue 14",Kigali,Rwanda)	(lecturer_14@ulk.ac.rw,{+25078600014})	14	EMP1014	3
115	Lecturer_FN_15	Lecturer_LN_15	("Avenue 15",Kigali,Rwanda)	(lecturer_15@ulk.ac.rw,{+25078600015})	15	EMP1015	4
116	Lecturer_FN_16	Lecturer_LN_16	("Avenue 16",Kigali,Rwanda)	(lecturer_16@ulk.ac.rw,{+25078600016})	16	EMP1016	1
117	Lecturer_FN_17	Lecturer_LN_17	("Avenue 17",Kigali,Rwanda)	(lecturer_17@ulk.ac.rw,{+25078600017})	17	EMP1017	2
118	Lecturer_FN_18	Lecturer_LN_18	("Avenue 18",Kigali,Rwanda)	(lecturer_18@ulk.ac.rw,{+25078600018})	18	EMP1018	3
119	Lecturer_FN_19	Lecturer_LN_19	("Avenue 19",Kigali,Rwanda)	(lecturer_19@ulk.ac.rw,{+25078600019})	19	EMP1019	4
120	Lecturer_FN_20	Lecturer_LN_20	("Avenue 20",Kigali,Rwanda)	(lecturer_20@ulk.ac.rw,{+25078600020})	20	EMP1020	1
\.


--
-- Data for Name: tbl_person; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_person (person_id, first_name, last_name, address, contact) FROM stdin;
\.


--
-- Data for Name: tbl_research_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_research_project (project_id, title, budget, metadata) FROM stdin;
1	Research Initiative on Domain 1	5000.00	{"status": "Completed", "keywords": ["Data", "Optimization"]}
2	Research Initiative on Domain 2	10000.00	{"status": "Ongoing", "keywords": ["Data", "Optimization"]}
3	Research Initiative on Domain 3	15000.00	{"status": "Completed", "keywords": ["Data", "Optimization"]}
4	Research Initiative on Domain 4	20000.00	{"status": "Ongoing", "keywords": ["Data", "Optimization"]}
5	Research Initiative on Domain 5	25000.00	{"status": "Completed", "keywords": ["Data", "Optimization"]}
6	Research Initiative on Domain 6	30000.00	{"status": "Ongoing", "keywords": ["Data", "Optimization"]}
7	Research Initiative on Domain 7	35000.00	{"status": "Completed", "keywords": ["Data", "Optimization"]}
8	Research Initiative on Domain 8	40000.00	{"status": "Ongoing", "keywords": ["Data", "Optimization"]}
9	Research Initiative on Domain 9	45000.00	{"status": "Completed", "keywords": ["Data", "Optimization"]}
10	Research Initiative on Domain 10	50000.00	{"status": "Ongoing", "keywords": ["Data", "Optimization"]}
11	Research Initiative on Domain 11	55000.00	{"status": "Completed", "keywords": ["Data", "Optimization"]}
12	Research Initiative on Domain 12	60000.00	{"status": "Ongoing", "keywords": ["Data", "Optimization"]}
13	Research Initiative on Domain 13	65000.00	{"status": "Completed", "keywords": ["Data", "Optimization"]}
14	Research Initiative on Domain 14	70000.00	{"status": "Ongoing", "keywords": ["Data", "Optimization"]}
15	Research Initiative on Domain 15	75000.00	{"status": "Completed", "keywords": ["Data", "Optimization"]}
\.


--
-- Data for Name: tbl_resource; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_resource (resource_id, resource_name, quantity, department_id) FROM stdin;
1	Projector	5	1
2	Server Rack	2	1
\.


--
-- Data for Name: tbl_student; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbl_student (person_id, first_name, last_name, address, contact, student_id, department_id, enrollment_date) FROM stdin;
1	Student_FN_1	Student_LN_1	("Street 1",Kigali,Rwanda)	(student_1@ulk.ac.rw,{+2507880001})	1	2	2026-06-16
2	Student_FN_2	Student_LN_2	("Street 2",Kigali,Rwanda)	(student_2@ulk.ac.rw,{+2507880002})	2	3	2026-06-16
3	Student_FN_3	Student_LN_3	("Street 3",Kigali,Rwanda)	(student_3@ulk.ac.rw,{+2507880003})	3	4	2026-06-16
4	Student_FN_4	Student_LN_4	("Street 4",Kigali,Rwanda)	(student_4@ulk.ac.rw,{+2507880004})	4	1	2026-06-16
5	Student_FN_5	Student_LN_5	("Street 5",Kigali,Rwanda)	(student_5@ulk.ac.rw,{+2507880005})	5	2	2026-06-16
6	Student_FN_6	Student_LN_6	("Street 6",Kigali,Rwanda)	(student_6@ulk.ac.rw,{+2507880006})	6	3	2026-06-16
7	Student_FN_7	Student_LN_7	("Street 7",Kigali,Rwanda)	(student_7@ulk.ac.rw,{+2507880007})	7	4	2026-06-16
8	Student_FN_8	Student_LN_8	("Street 8",Kigali,Rwanda)	(student_8@ulk.ac.rw,{+2507880008})	8	1	2026-06-16
9	Student_FN_9	Student_LN_9	("Street 9",Kigali,Rwanda)	(student_9@ulk.ac.rw,{+2507880009})	9	2	2026-06-16
10	Student_FN_10	Student_LN_10	("Street 10",Kigali,Rwanda)	(student_10@ulk.ac.rw,{+25078800010})	10	3	2026-06-16
11	Student_FN_11	Student_LN_11	("Street 11",Kigali,Rwanda)	(student_11@ulk.ac.rw,{+25078800011})	11	4	2026-06-16
12	Student_FN_12	Student_LN_12	("Street 12",Kigali,Rwanda)	(student_12@ulk.ac.rw,{+25078800012})	12	1	2026-06-16
13	Student_FN_13	Student_LN_13	("Street 13",Kigali,Rwanda)	(student_13@ulk.ac.rw,{+25078800013})	13	2	2026-06-16
14	Student_FN_14	Student_LN_14	("Street 14",Kigali,Rwanda)	(student_14@ulk.ac.rw,{+25078800014})	14	3	2026-06-16
15	Student_FN_15	Student_LN_15	("Street 15",Kigali,Rwanda)	(student_15@ulk.ac.rw,{+25078800015})	15	4	2026-06-16
16	Student_FN_16	Student_LN_16	("Street 16",Kigali,Rwanda)	(student_16@ulk.ac.rw,{+25078800016})	16	1	2026-06-16
17	Student_FN_17	Student_LN_17	("Street 17",Kigali,Rwanda)	(student_17@ulk.ac.rw,{+25078800017})	17	2	2026-06-16
18	Student_FN_18	Student_LN_18	("Street 18",Kigali,Rwanda)	(student_18@ulk.ac.rw,{+25078800018})	18	3	2026-06-16
19	Student_FN_19	Student_LN_19	("Street 19",Kigali,Rwanda)	(student_19@ulk.ac.rw,{+25078800019})	19	4	2026-06-16
20	Student_FN_20	Student_LN_20	("Street 20",Kigali,Rwanda)	(student_20@ulk.ac.rw,{+25078800020})	20	1	2026-06-16
21	Student_FN_21	Student_LN_21	("Street 21",Kigali,Rwanda)	(student_21@ulk.ac.rw,{+25078800021})	21	2	2026-06-16
22	Student_FN_22	Student_LN_22	("Street 22",Kigali,Rwanda)	(student_22@ulk.ac.rw,{+25078800022})	22	3	2026-06-16
23	Student_FN_23	Student_LN_23	("Street 23",Kigali,Rwanda)	(student_23@ulk.ac.rw,{+25078800023})	23	4	2026-06-16
24	Student_FN_24	Student_LN_24	("Street 24",Kigali,Rwanda)	(student_24@ulk.ac.rw,{+25078800024})	24	1	2026-06-16
25	Student_FN_25	Student_LN_25	("Street 25",Kigali,Rwanda)	(student_25@ulk.ac.rw,{+25078800025})	25	2	2026-06-16
26	Student_FN_26	Student_LN_26	("Street 26",Kigali,Rwanda)	(student_26@ulk.ac.rw,{+25078800026})	26	3	2026-06-16
27	Student_FN_27	Student_LN_27	("Street 27",Kigali,Rwanda)	(student_27@ulk.ac.rw,{+25078800027})	27	4	2026-06-16
28	Student_FN_28	Student_LN_28	("Street 28",Kigali,Rwanda)	(student_28@ulk.ac.rw,{+25078800028})	28	1	2026-06-16
29	Student_FN_29	Student_LN_29	("Street 29",Kigali,Rwanda)	(student_29@ulk.ac.rw,{+25078800029})	29	2	2026-06-16
30	Student_FN_30	Student_LN_30	("Street 30",Kigali,Rwanda)	(student_30@ulk.ac.rw,{+25078800030})	30	3	2026-06-16
31	Student_FN_31	Student_LN_31	("Street 31",Kigali,Rwanda)	(student_31@ulk.ac.rw,{+25078800031})	31	4	2026-06-16
32	Student_FN_32	Student_LN_32	("Street 32",Kigali,Rwanda)	(student_32@ulk.ac.rw,{+25078800032})	32	1	2026-06-16
33	Student_FN_33	Student_LN_33	("Street 33",Kigali,Rwanda)	(student_33@ulk.ac.rw,{+25078800033})	33	2	2026-06-16
34	Student_FN_34	Student_LN_34	("Street 34",Kigali,Rwanda)	(student_34@ulk.ac.rw,{+25078800034})	34	3	2026-06-16
35	Student_FN_35	Student_LN_35	("Street 35",Kigali,Rwanda)	(student_35@ulk.ac.rw,{+25078800035})	35	4	2026-06-16
36	Student_FN_36	Student_LN_36	("Street 36",Kigali,Rwanda)	(student_36@ulk.ac.rw,{+25078800036})	36	1	2026-06-16
37	Student_FN_37	Student_LN_37	("Street 37",Kigali,Rwanda)	(student_37@ulk.ac.rw,{+25078800037})	37	2	2026-06-16
38	Student_FN_38	Student_LN_38	("Street 38",Kigali,Rwanda)	(student_38@ulk.ac.rw,{+25078800038})	38	3	2026-06-16
39	Student_FN_39	Student_LN_39	("Street 39",Kigali,Rwanda)	(student_39@ulk.ac.rw,{+25078800039})	39	4	2026-06-16
40	Student_FN_40	Student_LN_40	("Street 40",Kigali,Rwanda)	(student_40@ulk.ac.rw,{+25078800040})	40	1	2026-06-16
41	Student_FN_41	Student_LN_41	("Street 41",Kigali,Rwanda)	(student_41@ulk.ac.rw,{+25078800041})	41	2	2026-06-16
42	Student_FN_42	Student_LN_42	("Street 42",Kigali,Rwanda)	(student_42@ulk.ac.rw,{+25078800042})	42	3	2026-06-16
43	Student_FN_43	Student_LN_43	("Street 43",Kigali,Rwanda)	(student_43@ulk.ac.rw,{+25078800043})	43	4	2026-06-16
44	Student_FN_44	Student_LN_44	("Street 44",Kigali,Rwanda)	(student_44@ulk.ac.rw,{+25078800044})	44	1	2026-06-16
45	Student_FN_45	Student_LN_45	("Street 45",Kigali,Rwanda)	(student_45@ulk.ac.rw,{+25078800045})	45	2	2026-06-16
46	Student_FN_46	Student_LN_46	("Street 46",Kigali,Rwanda)	(student_46@ulk.ac.rw,{+25078800046})	46	3	2026-06-16
47	Student_FN_47	Student_LN_47	("Street 47",Kigali,Rwanda)	(student_47@ulk.ac.rw,{+25078800047})	47	4	2026-06-16
48	Student_FN_48	Student_LN_48	("Street 48",Kigali,Rwanda)	(student_48@ulk.ac.rw,{+25078800048})	48	1	2026-06-16
49	Student_FN_49	Student_LN_49	("Street 49",Kigali,Rwanda)	(student_49@ulk.ac.rw,{+25078800049})	49	2	2026-06-16
50	Student_FN_50	Student_LN_50	("Street 50",Kigali,Rwanda)	(student_50@ulk.ac.rw,{+25078800050})	50	3	2026-06-16
51	Student_FN_51	Student_LN_51	("Street 51",Kigali,Rwanda)	(student_51@ulk.ac.rw,{+25078800051})	51	4	2026-06-16
52	Student_FN_52	Student_LN_52	("Street 52",Kigali,Rwanda)	(student_52@ulk.ac.rw,{+25078800052})	52	1	2026-06-16
53	Student_FN_53	Student_LN_53	("Street 53",Kigali,Rwanda)	(student_53@ulk.ac.rw,{+25078800053})	53	2	2026-06-16
54	Student_FN_54	Student_LN_54	("Street 54",Kigali,Rwanda)	(student_54@ulk.ac.rw,{+25078800054})	54	3	2026-06-16
55	Student_FN_55	Student_LN_55	("Street 55",Kigali,Rwanda)	(student_55@ulk.ac.rw,{+25078800055})	55	4	2026-06-16
56	Student_FN_56	Student_LN_56	("Street 56",Kigali,Rwanda)	(student_56@ulk.ac.rw,{+25078800056})	56	1	2026-06-16
57	Student_FN_57	Student_LN_57	("Street 57",Kigali,Rwanda)	(student_57@ulk.ac.rw,{+25078800057})	57	2	2026-06-16
58	Student_FN_58	Student_LN_58	("Street 58",Kigali,Rwanda)	(student_58@ulk.ac.rw,{+25078800058})	58	3	2026-06-16
59	Student_FN_59	Student_LN_59	("Street 59",Kigali,Rwanda)	(student_59@ulk.ac.rw,{+25078800059})	59	4	2026-06-16
60	Student_FN_60	Student_LN_60	("Street 60",Kigali,Rwanda)	(student_60@ulk.ac.rw,{+25078800060})	60	1	2026-06-16
61	Student_FN_61	Student_LN_61	("Street 61",Kigali,Rwanda)	(student_61@ulk.ac.rw,{+25078800061})	61	2	2026-06-16
62	Student_FN_62	Student_LN_62	("Street 62",Kigali,Rwanda)	(student_62@ulk.ac.rw,{+25078800062})	62	3	2026-06-16
63	Student_FN_63	Student_LN_63	("Street 63",Kigali,Rwanda)	(student_63@ulk.ac.rw,{+25078800063})	63	4	2026-06-16
64	Student_FN_64	Student_LN_64	("Street 64",Kigali,Rwanda)	(student_64@ulk.ac.rw,{+25078800064})	64	1	2026-06-16
65	Student_FN_65	Student_LN_65	("Street 65",Kigali,Rwanda)	(student_65@ulk.ac.rw,{+25078800065})	65	2	2026-06-16
66	Student_FN_66	Student_LN_66	("Street 66",Kigali,Rwanda)	(student_66@ulk.ac.rw,{+25078800066})	66	3	2026-06-16
67	Student_FN_67	Student_LN_67	("Street 67",Kigali,Rwanda)	(student_67@ulk.ac.rw,{+25078800067})	67	4	2026-06-16
68	Student_FN_68	Student_LN_68	("Street 68",Kigali,Rwanda)	(student_68@ulk.ac.rw,{+25078800068})	68	1	2026-06-16
69	Student_FN_69	Student_LN_69	("Street 69",Kigali,Rwanda)	(student_69@ulk.ac.rw,{+25078800069})	69	2	2026-06-16
70	Student_FN_70	Student_LN_70	("Street 70",Kigali,Rwanda)	(student_70@ulk.ac.rw,{+25078800070})	70	3	2026-06-16
71	Student_FN_71	Student_LN_71	("Street 71",Kigali,Rwanda)	(student_71@ulk.ac.rw,{+25078800071})	71	4	2026-06-16
72	Student_FN_72	Student_LN_72	("Street 72",Kigali,Rwanda)	(student_72@ulk.ac.rw,{+25078800072})	72	1	2026-06-16
73	Student_FN_73	Student_LN_73	("Street 73",Kigali,Rwanda)	(student_73@ulk.ac.rw,{+25078800073})	73	2	2026-06-16
74	Student_FN_74	Student_LN_74	("Street 74",Kigali,Rwanda)	(student_74@ulk.ac.rw,{+25078800074})	74	3	2026-06-16
75	Student_FN_75	Student_LN_75	("Street 75",Kigali,Rwanda)	(student_75@ulk.ac.rw,{+25078800075})	75	4	2026-06-16
76	Student_FN_76	Student_LN_76	("Street 76",Kigali,Rwanda)	(student_76@ulk.ac.rw,{+25078800076})	76	1	2026-06-16
77	Student_FN_77	Student_LN_77	("Street 77",Kigali,Rwanda)	(student_77@ulk.ac.rw,{+25078800077})	77	2	2026-06-16
78	Student_FN_78	Student_LN_78	("Street 78",Kigali,Rwanda)	(student_78@ulk.ac.rw,{+25078800078})	78	3	2026-06-16
79	Student_FN_79	Student_LN_79	("Street 79",Kigali,Rwanda)	(student_79@ulk.ac.rw,{+25078800079})	79	4	2026-06-16
80	Student_FN_80	Student_LN_80	("Street 80",Kigali,Rwanda)	(student_80@ulk.ac.rw,{+25078800080})	80	1	2026-06-16
81	Student_FN_81	Student_LN_81	("Street 81",Kigali,Rwanda)	(student_81@ulk.ac.rw,{+25078800081})	81	2	2026-06-16
82	Student_FN_82	Student_LN_82	("Street 82",Kigali,Rwanda)	(student_82@ulk.ac.rw,{+25078800082})	82	3	2026-06-16
83	Student_FN_83	Student_LN_83	("Street 83",Kigali,Rwanda)	(student_83@ulk.ac.rw,{+25078800083})	83	4	2026-06-16
84	Student_FN_84	Student_LN_84	("Street 84",Kigali,Rwanda)	(student_84@ulk.ac.rw,{+25078800084})	84	1	2026-06-16
85	Student_FN_85	Student_LN_85	("Street 85",Kigali,Rwanda)	(student_85@ulk.ac.rw,{+25078800085})	85	2	2026-06-16
86	Student_FN_86	Student_LN_86	("Street 86",Kigali,Rwanda)	(student_86@ulk.ac.rw,{+25078800086})	86	3	2026-06-16
87	Student_FN_87	Student_LN_87	("Street 87",Kigali,Rwanda)	(student_87@ulk.ac.rw,{+25078800087})	87	4	2026-06-16
88	Student_FN_88	Student_LN_88	("Street 88",Kigali,Rwanda)	(student_88@ulk.ac.rw,{+25078800088})	88	1	2026-06-16
89	Student_FN_89	Student_LN_89	("Street 89",Kigali,Rwanda)	(student_89@ulk.ac.rw,{+25078800089})	89	2	2026-06-16
90	Student_FN_90	Student_LN_90	("Street 90",Kigali,Rwanda)	(student_90@ulk.ac.rw,{+25078800090})	90	3	2026-06-16
91	Student_FN_91	Student_LN_91	("Street 91",Kigali,Rwanda)	(student_91@ulk.ac.rw,{+25078800091})	91	4	2026-06-16
92	Student_FN_92	Student_LN_92	("Street 92",Kigali,Rwanda)	(student_92@ulk.ac.rw,{+25078800092})	92	1	2026-06-16
93	Student_FN_93	Student_LN_93	("Street 93",Kigali,Rwanda)	(student_93@ulk.ac.rw,{+25078800093})	93	2	2026-06-16
94	Student_FN_94	Student_LN_94	("Street 94",Kigali,Rwanda)	(student_94@ulk.ac.rw,{+25078800094})	94	3	2026-06-16
95	Student_FN_95	Student_LN_95	("Street 95",Kigali,Rwanda)	(student_95@ulk.ac.rw,{+25078800095})	95	4	2026-06-16
96	Student_FN_96	Student_LN_96	("Street 96",Kigali,Rwanda)	(student_96@ulk.ac.rw,{+25078800096})	96	1	2026-06-16
97	Student_FN_97	Student_LN_97	("Street 97",Kigali,Rwanda)	(student_97@ulk.ac.rw,{+25078800097})	97	2	2026-06-16
98	Student_FN_98	Student_LN_98	("Street 98",Kigali,Rwanda)	(student_98@ulk.ac.rw,{+25078800098})	98	3	2026-06-16
99	Student_FN_99	Student_LN_99	("Street 99",Kigali,Rwanda)	(student_99@ulk.ac.rw,{+25078800099})	99	4	2026-06-16
100	Student_FN_100	Student_LN_100	("Street 100",Kigali,Rwanda)	(student_100@ulk.ac.rw,{+250788000100})	100	1	2026-06-16
\.


--
-- Name: tbl_academic_event_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_academic_event_event_id_seq', 1, false);


--
-- Name: tbl_academic_space_space_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_academic_space_space_id_seq', 3, true);


--
-- Name: tbl_course_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_course_course_id_seq', 30, true);


--
-- Name: tbl_department_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_department_department_id_seq', 4, true);


--
-- Name: tbl_enrollment_enrollment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_enrollment_enrollment_id_seq', 150, true);


--
-- Name: tbl_event_participant_participant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_event_participant_participant_id_seq', 1, false);


--
-- Name: tbl_faculty_faculty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_faculty_faculty_id_seq', 2, true);


--
-- Name: tbl_lecturer_lecturer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_lecturer_lecturer_id_seq', 20, true);


--
-- Name: tbl_person_person_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_person_person_id_seq', 120, true);


--
-- Name: tbl_research_project_project_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_research_project_project_id_seq', 15, true);


--
-- Name: tbl_resource_resource_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_resource_resource_id_seq', 2, true);


--
-- Name: tbl_student_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tbl_student_student_id_seq', 100, true);


--
-- Name: tbl_academic_event tbl_academic_event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_academic_event
    ADD CONSTRAINT tbl_academic_event_pkey PRIMARY KEY (event_id);


--
-- Name: tbl_academic_space tbl_academic_space_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_academic_space
    ADD CONSTRAINT tbl_academic_space_pkey PRIMARY KEY (space_id);


--
-- Name: tbl_course tbl_course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_course
    ADD CONSTRAINT tbl_course_pkey PRIMARY KEY (course_id);


--
-- Name: tbl_department tbl_department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_department
    ADD CONSTRAINT tbl_department_pkey PRIMARY KEY (department_id);


--
-- Name: tbl_enrollment tbl_enrollment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_enrollment
    ADD CONSTRAINT tbl_enrollment_pkey PRIMARY KEY (enrollment_id);


--
-- Name: tbl_event_participant tbl_event_participant_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_event_participant
    ADD CONSTRAINT tbl_event_participant_pkey PRIMARY KEY (participant_id);


--
-- Name: tbl_faculty tbl_faculty_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_faculty
    ADD CONSTRAINT tbl_faculty_pkey PRIMARY KEY (faculty_id);


--
-- Name: tbl_lecturer tbl_lecturer_employee_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_lecturer
    ADD CONSTRAINT tbl_lecturer_employee_code_key UNIQUE (employee_code);


--
-- Name: tbl_lecturer tbl_lecturer_lecturer_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_lecturer
    ADD CONSTRAINT tbl_lecturer_lecturer_id_key UNIQUE (lecturer_id);


--
-- Name: tbl_person tbl_person_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_person
    ADD CONSTRAINT tbl_person_pkey PRIMARY KEY (person_id);


--
-- Name: tbl_research_project tbl_research_project_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_research_project
    ADD CONSTRAINT tbl_research_project_pkey PRIMARY KEY (project_id);


--
-- Name: tbl_resource tbl_resource_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_resource
    ADD CONSTRAINT tbl_resource_pkey PRIMARY KEY (resource_id);


--
-- Name: tbl_student tbl_student_student_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_student
    ADD CONSTRAINT tbl_student_student_id_key UNIQUE (student_id);


--
-- Name: idx_shell_grade; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_shell_grade ON public.tbl_enrollment USING btree (grade);


--
-- Name: tbl_course tbl_course_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_course
    ADD CONSTRAINT tbl_course_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.tbl_department(department_id);


--
-- Name: tbl_department tbl_department_faculty_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_department
    ADD CONSTRAINT tbl_department_faculty_id_fkey FOREIGN KEY (faculty_id) REFERENCES public.tbl_faculty(faculty_id) ON DELETE CASCADE;


--
-- Name: tbl_enrollment tbl_enrollment_course_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_enrollment
    ADD CONSTRAINT tbl_enrollment_course_id_fkey FOREIGN KEY (course_id) REFERENCES public.tbl_course(course_id) ON DELETE CASCADE;


--
-- Name: tbl_event_participant tbl_event_participant_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_event_participant
    ADD CONSTRAINT tbl_event_participant_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.tbl_academic_event(event_id) ON DELETE CASCADE;


--
-- Name: tbl_lecturer tbl_lecturer_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_lecturer
    ADD CONSTRAINT tbl_lecturer_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.tbl_department(department_id);


--
-- Name: tbl_resource tbl_resource_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_resource
    ADD CONSTRAINT tbl_resource_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.tbl_department(department_id) ON DELETE CASCADE;


--
-- Name: tbl_student tbl_student_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tbl_student
    ADD CONSTRAINT tbl_student_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.tbl_department(department_id);


--
-- PostgreSQL database dump complete
--

\unrestrict DCx04UNuogvJyxlUKIHVvEsU9EI3gDrRxp2gTU4Y5NJvtJ0jj7OggWGNomeNYWp

