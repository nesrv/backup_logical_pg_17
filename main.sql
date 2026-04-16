--
-- PostgreSQL database cluster dump
--

\restrict kQqoulJFuwoGrNdAehKpATZ1vRkJWF4UsH04rwM9Fr66KAOsdJhkobcv30p1YD7

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Drop databases (except postgres and template1)
--

DROP DATABASE backup_logical_dev_1;
DROP DATABASE backup_logical_dev_2;
DROP DATABASE mydb;




--
-- Drop roles
--

DROP ROLE admin;


--
-- Roles
--

CREATE ROLE admin;
ALTER ROLE admin WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:cDqmtfpkyWt6RAUt13jODQ==$msQ9nd/aTunyAQFh+qlKsRVBZteqIVzds/FW+nqWxiI=:j2Nu52qUaPaZ+DBPP5GLZjUVC7SRSkzW96KCW5ESggI=';

--
-- User Configurations
--








\unrestrict kQqoulJFuwoGrNdAehKpATZ1vRkJWF4UsH04rwM9Fr66KAOsdJhkobcv30p1YD7

--
-- Databases
--

--
-- Database "template1" dump
--

--
-- PostgreSQL database dump
--

\restrict UWBY4Ank0eHcSjeqmLhjZ1J6Iofheuys2Qz835oIrabkH6AV65qV2CwfEJAvbex

-- Dumped from database version 17.9 (Debian 17.9-1.pgdg13+1)
-- Dumped by pg_dump version 17.9 (Debian 17.9-1.pgdg13+1)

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

UPDATE pg_catalog.pg_database SET datistemplate = false WHERE datname = 'template1';
DROP DATABASE template1;
--
-- Name: template1; Type: DATABASE; Schema: -; Owner: admin
--

CREATE DATABASE template1 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE template1 OWNER TO admin;

\unrestrict UWBY4Ank0eHcSjeqmLhjZ1J6Iofheuys2Qz835oIrabkH6AV65qV2CwfEJAvbex
\connect template1
\restrict UWBY4Ank0eHcSjeqmLhjZ1J6Iofheuys2Qz835oIrabkH6AV65qV2CwfEJAvbex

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
-- Name: DATABASE template1; Type: COMMENT; Schema: -; Owner: admin
--

COMMENT ON DATABASE template1 IS 'default template for new databases';


--
-- Name: template1; Type: DATABASE PROPERTIES; Schema: -; Owner: admin
--

ALTER DATABASE template1 IS_TEMPLATE = true;


\unrestrict UWBY4Ank0eHcSjeqmLhjZ1J6Iofheuys2Qz835oIrabkH6AV65qV2CwfEJAvbex
\connect template1
\restrict UWBY4Ank0eHcSjeqmLhjZ1J6Iofheuys2Qz835oIrabkH6AV65qV2CwfEJAvbex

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
-- Name: DATABASE template1; Type: ACL; Schema: -; Owner: admin
--

REVOKE CONNECT,TEMPORARY ON DATABASE template1 FROM PUBLIC;
GRANT CONNECT ON DATABASE template1 TO PUBLIC;


--
-- PostgreSQL database dump complete
--

\unrestrict UWBY4Ank0eHcSjeqmLhjZ1J6Iofheuys2Qz835oIrabkH6AV65qV2CwfEJAvbex

--
-- Database "backup_logical_dev_1" dump
--

--
-- PostgreSQL database dump
--

\restrict xxHrVdm7xpLgIIqfrXsbT32KryKrEgeNC4OXVaU1Wevdqa2h9UnREvcUqzochJc

-- Dumped from database version 17.9 (Debian 17.9-1.pgdg13+1)
-- Dumped by pg_dump version 17.9 (Debian 17.9-1.pgdg13+1)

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
-- Name: backup_logical_dev_1; Type: DATABASE; Schema: -; Owner: admin
--

CREATE DATABASE backup_logical_dev_1 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE backup_logical_dev_1 OWNER TO admin;

\unrestrict xxHrVdm7xpLgIIqfrXsbT32KryKrEgeNC4OXVaU1Wevdqa2h9UnREvcUqzochJc
\connect backup_logical_dev_1
\restrict xxHrVdm7xpLgIIqfrXsbT32KryKrEgeNC4OXVaU1Wevdqa2h9UnREvcUqzochJc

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: admin
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: t; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.t (
    id integer NOT NULL,
    s text
);


ALTER TABLE public.t OWNER TO admin;

--
-- Name: t_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

ALTER TABLE public.t ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.t_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: t; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.t (id, s) FROM stdin;
1	Привет, мир!
2	
3	\N
4	Строка четыре
5	Строка пять
\.


--
-- Name: t_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.t_id_seq', 5, true);


--
-- Name: t t_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.t
    ADD CONSTRAINT t_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict xxHrVdm7xpLgIIqfrXsbT32KryKrEgeNC4OXVaU1Wevdqa2h9UnREvcUqzochJc

--
-- Database "backup_logical_dev_2" dump
--

--
-- PostgreSQL database dump
--

\restrict RQjXJJaYeyLq4PwpWWhtZ7utU3ReoF0LS6yYwiD8ib3PWpFN3vtBEaGhZf4eGd5

-- Dumped from database version 17.9 (Debian 17.9-1.pgdg13+1)
-- Dumped by pg_dump version 17.9 (Debian 17.9-1.pgdg13+1)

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
-- Name: backup_logical_dev_2; Type: DATABASE; Schema: -; Owner: admin
--

CREATE DATABASE backup_logical_dev_2 WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE backup_logical_dev_2 OWNER TO admin;

\unrestrict RQjXJJaYeyLq4PwpWWhtZ7utU3ReoF0LS6yYwiD8ib3PWpFN3vtBEaGhZf4eGd5
\connect backup_logical_dev_2
\restrict RQjXJJaYeyLq4PwpWWhtZ7utU3ReoF0LS6yYwiD8ib3PWpFN3vtBEaGhZf4eGd5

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
-- Name: public; Type: SCHEMA; Schema: -; Owner: admin
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: t; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.t (
    id integer NOT NULL,
    s text
);


ALTER TABLE public.t OWNER TO admin;

--
-- Name: t_id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

ALTER TABLE public.t ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.t_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: t; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.t (id, s) FROM stdin;
1	Привет, мир!
2	
3	\N
4	Строка четыре
5	Строка пять
\.


--
-- Name: t_id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.t_id_seq', 5, true);


--
-- Name: t t_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.t
    ADD CONSTRAINT t_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict RQjXJJaYeyLq4PwpWWhtZ7utU3ReoF0LS6yYwiD8ib3PWpFN3vtBEaGhZf4eGd5

--
-- Database "mydb" dump
--

--
-- PostgreSQL database dump
--

\restrict vIjxlQatuZSC6A5i0C9PiBSp4sYnKzDVoIf3TmC2BRW8RVcYQSuQbg6XLhKow6W

-- Dumped from database version 17.9 (Debian 17.9-1.pgdg13+1)
-- Dumped by pg_dump version 17.9 (Debian 17.9-1.pgdg13+1)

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
-- Name: mydb; Type: DATABASE; Schema: -; Owner: admin
--

CREATE DATABASE mydb WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE mydb OWNER TO admin;

\unrestrict vIjxlQatuZSC6A5i0C9PiBSp4sYnKzDVoIf3TmC2BRW8RVcYQSuQbg6XLhKow6W
\connect mydb
\restrict vIjxlQatuZSC6A5i0C9PiBSp4sYnKzDVoIf3TmC2BRW8RVcYQSuQbg6XLhKow6W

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
-- PostgreSQL database dump complete
--

\unrestrict vIjxlQatuZSC6A5i0C9PiBSp4sYnKzDVoIf3TmC2BRW8RVcYQSuQbg6XLhKow6W

--
-- Database "postgres" dump
--

--
-- PostgreSQL database dump
--

\restrict w5M5txPPmrGu6kOXRLmXRceeEYX3D76JILSW4GQj02HrMLszz58xlwD6YVhMgoW

-- Dumped from database version 17.9 (Debian 17.9-1.pgdg13+1)
-- Dumped by pg_dump version 17.9 (Debian 17.9-1.pgdg13+1)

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

DROP DATABASE postgres;
--
-- Name: postgres; Type: DATABASE; Schema: -; Owner: admin
--

CREATE DATABASE postgres WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE postgres OWNER TO admin;

\unrestrict w5M5txPPmrGu6kOXRLmXRceeEYX3D76JILSW4GQj02HrMLszz58xlwD6YVhMgoW
\connect postgres
\restrict w5M5txPPmrGu6kOXRLmXRceeEYX3D76JILSW4GQj02HrMLszz58xlwD6YVhMgoW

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
-- Name: DATABASE postgres; Type: COMMENT; Schema: -; Owner: admin
--

COMMENT ON DATABASE postgres IS 'default administrative connection database';


--
-- PostgreSQL database dump complete
--

\unrestrict w5M5txPPmrGu6kOXRLmXRceeEYX3D76JILSW4GQj02HrMLszz58xlwD6YVhMgoW

--
-- PostgreSQL database cluster dump complete
--

