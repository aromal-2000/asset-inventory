--
-- PostgreSQL database dump
--

\restrict LZzvAYR1OjfckwMEED3CbJ4v09iLF5zE0C9BXDqfc5dJUfZKsde2eaxRmOqI1VT

-- Dumped from database version 16.13
-- Dumped by pg_dump version 16.13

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

DROP DATABASE asset_db;
--
-- Name: asset_db; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE asset_db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


\unrestrict LZzvAYR1OjfckwMEED3CbJ4v09iLF5zE0C9BXDqfc5dJUfZKsde2eaxRmOqI1VT
\connect asset_db
\restrict LZzvAYR1OjfckwMEED3CbJ4v09iLF5zE0C9BXDqfc5dJUfZKsde2eaxRmOqI1VT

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
-- Name: assets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.assets (
    id integer NOT NULL,
    employee_name character varying NOT NULL,
    employee_designation character varying NOT NULL,
    asset_type character varying NOT NULL,
    asset_serial_no character varying NOT NULL,
    date_of_handover date NOT NULL
);


--
-- Name: assets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.assets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: assets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.assets_id_seq OWNED BY public.assets.id;


--
-- Name: assets id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assets ALTER COLUMN id SET DEFAULT nextval('public.assets_id_seq'::regclass);


--
-- Data for Name: assets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.assets (id, employee_name, employee_designation, asset_type, asset_serial_no, date_of_handover) FROM stdin;
1	Aromal Raj	Senior Engineer	Monitor	MNT-4K-9988	2024-03-16
2	sarath	software engineer	Desktop	123445	2000-12-31
6	aromal	software engineer 1	Laptop	12344522	2000-12-11
\.


--
-- Name: assets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.assets_id_seq', 6, true);


--
-- Name: assets assets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT assets_pkey PRIMARY KEY (id);


--
-- Name: ix_assets_asset_serial_no; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_assets_asset_serial_no ON public.assets USING btree (asset_serial_no);


--
-- Name: ix_assets_asset_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_assets_asset_type ON public.assets USING btree (asset_type);


--
-- Name: ix_assets_employee_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_assets_employee_name ON public.assets USING btree (employee_name);


--
-- Name: ix_assets_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_assets_id ON public.assets USING btree (id);


--
-- PostgreSQL database dump complete
--

\unrestrict LZzvAYR1OjfckwMEED3CbJ4v09iLF5zE0C9BXDqfc5dJUfZKsde2eaxRmOqI1VT

