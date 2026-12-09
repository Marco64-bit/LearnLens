--
-- PostgreSQL database dump
--

\restrict XGQaZdh3tPgNZDjIFCZAQ2SzdygWyl5eIicjXikvxlijx5Itjd0YGoNSyEsINTC

-- Dumped from database version 16.16 (Ubuntu 16.16-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.16 (Ubuntu 16.16-0ubuntu0.24.04.1)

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
-- Data for Name: quizzes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.quizzes (quiz_id, title, description, created_at) FROM stdin;
1	Cloud Computing Quiz	Test your knowledge of cloud computing	2026-12-09 13:17:07.368908
\.


--
-- Data for Name: attempts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attempts (attempt_id, quiz_id, student_name, submitted_at) FROM stdin;
\.


--
-- Data for Name: topics; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.topics (topic_id, topic_name) FROM stdin;
1	Virtualization
2	Docker
3	Kubernetes
\.


--
-- Data for Name: questions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.questions (question_id, quiz_id, topic_id, question_text) FROM stdin;
1	1	1	What is virtualization?
2	1	1	Which tool is used to create virtual machines?
3	1	2	What is Docker used for?
4	1	2	What is a Docker image?
5	1	3	What is Kubernetes used for?
6	1	3	What is a Pod?
\.


--
-- Data for Name: options; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.options (option_id, question_id, option_text, is_correct) FROM stdin;
1	1	Creating virtual environments	t
2	1	Deleting databases	f
3	1	Designing websites	f
4	1	Sending emails	f
5	2	VMware	t
6	2	PostgreSQL	f
7	2	HTML	f
8	2	CSS	f
9	3	Running containers	t
10	3	Editing images	f
11	3	Writing documents	f
12	3	Managing emails	f
13	4	A template for creating containers	t
14	4	A database table	f
15	4	A virtual network cable	f
16	4	A web browser	f
17	5	Managing containers	t
18	5	Creating documents	f
19	5	Editing videos	f
20	5	Designing logos	f
21	6	The smallest deployable unit in Kubernetes	t
22	6	A physical computer	f
23	6	A database column	f
24	6	A programming language	f
\.


--
-- Data for Name: responses; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.responses (response_id, attempt_id, question_id, option_id) FROM stdin;
\.


--
-- Data for Name: revision_links; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.revision_links (link_id, topic_id, title, url) FROM stdin;
1	1	Learn Virtualization	https://www.ibm.com/think/topics/virtualization
2	2	Learn Docker	https://docs.docker.com/get-started/
3	3	Learn Kubernetes	https://kubernetes.io/docs/tutorials/
\.


--
-- Name: attempts_attempt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attempts_attempt_id_seq', 1, false);


--
-- Name: options_option_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.options_option_id_seq', 24, true);


--
-- Name: questions_question_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.questions_question_id_seq', 6, true);


--
-- Name: quizzes_quiz_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.quizzes_quiz_id_seq', 1, true);


--
-- Name: responses_response_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.responses_response_id_seq', 1, false);


--
-- Name: revision_links_link_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.revision_links_link_id_seq', 3, true);


--
-- Name: topics_topic_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.topics_topic_id_seq', 3, true);


--
-- PostgreSQL database dump complete
--

\unrestrict XGQaZdh3tPgNZDjIFCZAQ2SzdygWyl5eIicjXikvxlijx5Itjd0YGoNSyEsINTC

