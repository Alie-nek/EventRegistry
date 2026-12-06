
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

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);

CREATE TABLE public.decisions (
    decision_id integer NOT NULL,
    incident_id integer NOT NULL,
    decision_type character varying(64) NOT NULL,
    case_number character varying(64)
);

CREATE SEQUENCE public.decisions_decision_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.decisions_decision_id_seq OWNED BY public.decisions.decision_id;

CREATE TABLE public.incident_persons (
    participation_id integer NOT NULL,
    incident_id integer NOT NULL,
    person_id integer NOT NULL,
    role character varying(64) NOT NULL
);

CREATE SEQUENCE public.incident_persons_participation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.incident_persons_participation_id_seq OWNED BY public.incident_persons.participation_id;

CREATE TABLE public.incidents (
    incident_id integer NOT NULL,
    registration_number character varying(64) NOT NULL,
    registration_date date NOT NULL,
    description text NOT NULL,
    incident_type character varying(128) NOT NULL,
    location character varying(255)
);

CREATE SEQUENCE public.incidents_incident_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.incidents_incident_id_seq OWNED BY public.incidents.incident_id;

CREATE TABLE public.persons (
    person_id integer NOT NULL,
    registration_number character varying(64) NOT NULL,
    last_name character varying(64) NOT NULL,
    first_name character varying(64) NOT NULL,
    middle_name character varying(64),
    address character varying(256) NOT NULL,
    convictions_count integer NOT NULL,
    phone character varying(20)
);

CREATE SEQUENCE public.persons_person_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.persons_person_id_seq OWNED BY public.persons.person_id;

CREATE TABLE public.users (
    user_id integer NOT NULL,
    login character varying(64) NOT NULL,
    password_hash character varying(256) NOT NULL,
    role character varying(32) NOT NULL
);

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;

ALTER TABLE ONLY public.decisions ALTER COLUMN decision_id SET DEFAULT nextval('public.decisions_decision_id_seq'::regclass);

ALTER TABLE ONLY public.incident_persons ALTER COLUMN participation_id SET DEFAULT nextval('public.incident_persons_participation_id_seq'::regclass);

ALTER TABLE ONLY public.incidents ALTER COLUMN incident_id SET DEFAULT nextval('public.incidents_incident_id_seq'::regclass);

ALTER TABLE ONLY public.persons ALTER COLUMN person_id SET DEFAULT nextval('public.persons_person_id_seq'::regclass);

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);

ALTER TABLE ONLY public.decisions
    ADD CONSTRAINT decisions_incident_id_key UNIQUE (incident_id);

ALTER TABLE ONLY public.decisions
    ADD CONSTRAINT decisions_pkey PRIMARY KEY (decision_id);

ALTER TABLE ONLY public.incident_persons
    ADD CONSTRAINT incident_persons_pkey PRIMARY KEY (participation_id);

ALTER TABLE ONLY public.incidents
    ADD CONSTRAINT incidents_pkey PRIMARY KEY (incident_id);

ALTER TABLE ONLY public.incidents
    ADD CONSTRAINT incidents_registration_number_key UNIQUE (registration_number);

ALTER TABLE ONLY public.persons
    ADD CONSTRAINT persons_pkey PRIMARY KEY (person_id);

ALTER TABLE ONLY public.persons
    ADD CONSTRAINT persons_registration_number_key UNIQUE (registration_number);

ALTER TABLE ONLY public.incident_persons
    ADD CONSTRAINT uq_incident_person UNIQUE (incident_id, person_id);

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);

ALTER TABLE ONLY public.decisions
    ADD CONSTRAINT decisions_incident_id_fkey FOREIGN KEY (incident_id) REFERENCES public.incidents(incident_id);

ALTER TABLE ONLY public.incident_persons
    ADD CONSTRAINT incident_persons_incident_id_fkey FOREIGN KEY (incident_id) REFERENCES public.incidents(incident_id);

ALTER TABLE ONLY public.incident_persons
    ADD CONSTRAINT incident_persons_person_id_fkey FOREIGN KEY (person_id) REFERENCES public.persons(person_id);

