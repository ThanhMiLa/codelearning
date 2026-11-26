--
-- PostgreSQL database dump
--

\restrict Sbh18eSe8xEEAleT1ywdRN6URdNwGJbGNIpivwWHHdeklrdzvoGcq53EYZBgcv7

-- Dumped from database version 15.18
-- Dumped by pg_dump version 15.19 (Homebrew)

-- Started on 2026-08-23 17:51:08 +07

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
-- TOC entry 926 (class 1247 OID 16386)
-- Name: contest_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.contest_status AS ENUM (
    'UPCOMING',
    'RUNNING',
    'ENDED',
    'CANCELLED'
);


--
-- TOC entry 929 (class 1247 OID 16396)
-- Name: conteststatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.conteststatus AS ENUM (
    'CANCELLED',
    'ENDED',
    'RUNNING',
    'UPCOMING'
);


--
-- TOC entry 932 (class 1247 OID 16406)
-- Name: course_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.course_status AS ENUM (
    'ACTIVE',
    'INACTIVE',
    'DRAFT'
);


--
-- TOC entry 935 (class 1247 OID 16414)
-- Name: coursestatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.coursestatus AS ENUM (
    'ACTIVE',
    'DRAFT',
    'INACTIVE'
);


--
-- TOC entry 938 (class 1247 OID 16422)
-- Name: enrollment_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enrollment_status AS ENUM (
    'ACTIVE',
    'CANCELLED',
    'COMPLETED'
);


--
-- TOC entry 941 (class 1247 OID 16430)
-- Name: enrollmentstatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.enrollmentstatus AS ENUM (
    'ACTIVE',
    'CANCELLED',
    'COMPLETED'
);


--
-- TOC entry 944 (class 1247 OID 16438)
-- Name: file_submission_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.file_submission_status AS ENUM (
    'SUBMITTED',
    'IN_REVIEW',
    'GRADED',
    'NEEDS_RESUBMISSION',
    'REPLACED',
    'RESUBMITTED'
);


--
-- TOC entry 947 (class 1247 OID 16452)
-- Name: filesubmissionstatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.filesubmissionstatus AS ENUM (
    'GRADED',
    'IN_REVIEW',
    'NEEDS_RESUBMISSION',
    'REPLACED',
    'RESUBMITTED',
    'SUBMITTED'
);


--
-- TOC entry 950 (class 1247 OID 16466)
-- Name: lesson_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.lesson_status AS ENUM (
    'ACTIVE',
    'INACTIVE',
    'DRAFT'
);


--
-- TOC entry 953 (class 1247 OID 16474)
-- Name: lessonstatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.lessonstatus AS ENUM (
    'ACTIVE',
    'DRAFT',
    'INACTIVE'
);


--
-- TOC entry 956 (class 1247 OID 16482)
-- Name: oj_verdict; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.oj_verdict AS ENUM (
    'PENDING',
    'PROCESSING',
    'ACCEPTED',
    'WRONG_ANSWER',
    'TIME_LIMIT_EXCEEDED',
    'COMPILATION_ERROR',
    'RUNTIME_ERROR',
    'MEMORY_LIMIT_EXCEEDED',
    'INTERNAL_ERROR'
);


--
-- TOC entry 959 (class 1247 OID 16502)
-- Name: ojverdict; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.ojverdict AS ENUM (
    'ACCEPTED',
    'COMPILATION_ERROR',
    'INTERNAL_ERROR',
    'MEMORY_LIMIT_EXCEEDED',
    'PENDING',
    'PROCESSING',
    'RUNTIME_ERROR',
    'TIME_LIMIT_EXCEEDED',
    'WRONG_ANSWER'
);


--
-- TOC entry 962 (class 1247 OID 16522)
-- Name: order_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.order_status AS ENUM (
    'PENDING',
    'COMPLETED',
    'CANCELLED',
    'FAILED'
);


--
-- TOC entry 965 (class 1247 OID 16532)
-- Name: orderstatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.orderstatus AS ENUM (
    'CANCELLED',
    'COMPLETED',
    'FAILED',
    'PENDING'
);


--
-- TOC entry 968 (class 1247 OID 16542)
-- Name: payment_transaction_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.payment_transaction_type AS ENUM (
    'DEPOSIT',
    'WITHDRAW'
);


--
-- TOC entry 971 (class 1247 OID 16548)
-- Name: paymenttransactiontype; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.paymenttransactiontype AS ENUM (
    'DEPOSIT',
    'WITHDRAW'
);


--
-- TOC entry 974 (class 1247 OID 16554)
-- Name: problem_difficulty; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.problem_difficulty AS ENUM (
    'EASY',
    'MEDIUM',
    'HARD'
);


--
-- TOC entry 977 (class 1247 OID 16562)
-- Name: problem_scope; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.problem_scope AS ENUM (
    'LESSON',
    'CONTEST',
    'SHARED',
    'PRACTICE'
);


--
-- TOC entry 980 (class 1247 OID 16572)
-- Name: problemdifficulty; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.problemdifficulty AS ENUM (
    'EASY',
    'HARD',
    'MEDIUM'
);


--
-- TOC entry 983 (class 1247 OID 16580)
-- Name: problemscope; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.problemscope AS ENUM (
    'CONTEST',
    'LESSON',
    'PRACTICE',
    'SHARED'
);


--
-- TOC entry 986 (class 1247 OID 16590)
-- Name: scoring_rule; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.scoring_rule AS ENUM (
    'ICPC',
    'IOI',
    'CUSTOM'
);


--
-- TOC entry 989 (class 1247 OID 16598)
-- Name: scoringrule; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.scoringrule AS ENUM (
    'CUSTOM',
    'ICPC',
    'IOI'
);


--
-- TOC entry 992 (class 1247 OID 16606)
-- Name: teacher_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.teacher_status AS ENUM (
    'ACTIVE',
    'INACTIVE',
    'LOCKED'
);


--
-- TOC entry 995 (class 1247 OID 16614)
-- Name: teacherstatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.teacherstatus AS ENUM (
    'ACTIVE',
    'INACTIVE',
    'LOCKED'
);


--
-- TOC entry 998 (class 1247 OID 16622)
-- Name: transaction_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.transaction_status AS ENUM (
    'PENDING',
    'SUCCESS',
    'FAILED',
    'CANCELLED',
    'LATE_SUCCESS'
);


--
-- TOC entry 1001 (class 1247 OID 16632)
-- Name: transactionstatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.transactionstatus AS ENUM (
    'CANCELLED',
    'FAILED',
    'PENDING',
    'SUCCESS'
);


--
-- TOC entry 1004 (class 1247 OID 16642)
-- Name: user_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.user_status AS ENUM (
    'ACTIVE',
    'LOCKED',
    'DISABLED'
);


--
-- TOC entry 1007 (class 1247 OID 16650)
-- Name: userstatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.userstatus AS ENUM (
    'ACTIVE',
    'DISABLED',
    'LOCKED'
);


--
-- TOC entry 1010 (class 1247 OID 16658)
-- Name: wallet_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.wallet_status AS ENUM (
    'ACTIVE',
    'LOCKED'
);


--
-- TOC entry 1013 (class 1247 OID 16664)
-- Name: wallet_transaction_type; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.wallet_transaction_type AS ENUM (
    'DEPOSIT',
    'PURCHASE',
    'REWARD',
    'REFUND',
    'WITHDRAW'
);


--
-- TOC entry 1016 (class 1247 OID 16676)
-- Name: walletstatus; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.walletstatus AS ENUM (
    'ACTIVE',
    'LOCKED'
);


--
-- TOC entry 1019 (class 1247 OID 16682)
-- Name: wallettransactiontype; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.wallettransactiontype AS ENUM (
    'DEPOSIT',
    'PURCHASE',
    'REFUND',
    'REWARD',
    'WITHDRAW'
);


--
-- TOC entry 3632 (class 2605 OID 16693)
-- Name: CAST (public.conteststatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.conteststatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3633 (class 2605 OID 16694)
-- Name: CAST (public.coursestatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.coursestatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3634 (class 2605 OID 16695)
-- Name: CAST (public.enrollmentstatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.enrollmentstatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3635 (class 2605 OID 16696)
-- Name: CAST (public.filesubmissionstatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.filesubmissionstatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3636 (class 2605 OID 16697)
-- Name: CAST (public.lessonstatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.lessonstatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3637 (class 2605 OID 16698)
-- Name: CAST (public.ojverdict AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.ojverdict AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3638 (class 2605 OID 16699)
-- Name: CAST (public.orderstatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.orderstatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3639 (class 2605 OID 16700)
-- Name: CAST (public.paymenttransactiontype AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.paymenttransactiontype AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3640 (class 2605 OID 16701)
-- Name: CAST (public.problemdifficulty AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.problemdifficulty AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3641 (class 2605 OID 16702)
-- Name: CAST (public.problemscope AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.problemscope AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3642 (class 2605 OID 16703)
-- Name: CAST (public.scoringrule AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.scoringrule AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3643 (class 2605 OID 16704)
-- Name: CAST (public.teacherstatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.teacherstatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3644 (class 2605 OID 16705)
-- Name: CAST (public.transactionstatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.transactionstatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3645 (class 2605 OID 16706)
-- Name: CAST (public.userstatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.userstatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3537 (class 2605 OID 16707)
-- Name: CAST (character varying AS public.conteststatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.conteststatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3538 (class 2605 OID 16708)
-- Name: CAST (character varying AS public.coursestatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.coursestatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3539 (class 2605 OID 16709)
-- Name: CAST (character varying AS public.enrollmentstatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.enrollmentstatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3540 (class 2605 OID 16710)
-- Name: CAST (character varying AS public.filesubmissionstatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.filesubmissionstatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3541 (class 2605 OID 16711)
-- Name: CAST (character varying AS public.lessonstatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.lessonstatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3542 (class 2605 OID 16712)
-- Name: CAST (character varying AS public.ojverdict); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.ojverdict) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3543 (class 2605 OID 16713)
-- Name: CAST (character varying AS public.orderstatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.orderstatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3544 (class 2605 OID 16714)
-- Name: CAST (character varying AS public.paymenttransactiontype); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.paymenttransactiontype) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3545 (class 2605 OID 16715)
-- Name: CAST (character varying AS public.problemdifficulty); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.problemdifficulty) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3546 (class 2605 OID 16716)
-- Name: CAST (character varying AS public.problemscope); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.problemscope) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3547 (class 2605 OID 16717)
-- Name: CAST (character varying AS public.scoringrule); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.scoringrule) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3548 (class 2605 OID 16718)
-- Name: CAST (character varying AS public.teacherstatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.teacherstatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3549 (class 2605 OID 16719)
-- Name: CAST (character varying AS public.transactionstatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.transactionstatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3550 (class 2605 OID 16720)
-- Name: CAST (character varying AS public.userstatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.userstatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3551 (class 2605 OID 16721)
-- Name: CAST (character varying AS public.walletstatus); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.walletstatus) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3552 (class 2605 OID 16722)
-- Name: CAST (character varying AS public.wallettransactiontype); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (character varying AS public.wallettransactiontype) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3646 (class 2605 OID 16723)
-- Name: CAST (public.walletstatus AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.walletstatus AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 3647 (class 2605 OID 16724)
-- Name: CAST (public.wallettransactiontype AS character varying); Type: CAST; Schema: -; Owner: -
--

CREATE CAST (public.wallettransactiontype AS character varying) WITH INOUT AS IMPLICIT;


--
-- TOC entry 303 (class 1255 OID 16725)
-- Name: set_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.set_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 214 (class 1259 OID 16726)
-- Name: cart_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cart_items (
    id bigint NOT NULL,
    cart_id bigint NOT NULL,
    course_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- TOC entry 215 (class 1259 OID 16730)
-- Name: cart_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cart_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4360 (class 0 OID 0)
-- Dependencies: 215
-- Name: cart_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cart_items_id_seq OWNED BY public.cart_items.id;


--
-- TOC entry 216 (class 1259 OID 16731)
-- Name: carts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.carts (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- TOC entry 217 (class 1259 OID 16736)
-- Name: carts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.carts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4361 (class 0 OID 0)
-- Dependencies: 217
-- Name: carts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.carts_id_seq OWNED BY public.carts.id;


--
-- TOC entry 218 (class 1259 OID 16737)
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    slug character varying(255) NOT NULL,
    description text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- TOC entry 219 (class 1259 OID 16744)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4362 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 220 (class 1259 OID 16745)
-- Name: chapters; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chapters (
    id bigint NOT NULL,
    course_id bigint NOT NULL,
    title character varying(255) NOT NULL,
    order_index integer NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_chapters_order_positive CHECK ((order_index > 0)),
    CONSTRAINT chk_chapters_title_not_blank CHECK ((length(TRIM(BOTH FROM title)) > 0))
);


--
-- TOC entry 221 (class 1259 OID 16752)
-- Name: chapters_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.chapters_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4363 (class 0 OID 0)
-- Dependencies: 221
-- Name: chapters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.chapters_id_seq OWNED BY public.chapters.id;


--
-- TOC entry 222 (class 1259 OID 16753)
-- Name: completed_lessons_count; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.completed_lessons_count (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    course_id bigint NOT NULL,
    completed_lessons_count integer DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_completed_lessons_count_non_negative CHECK ((completed_lessons_count >= 0))
);


--
-- TOC entry 223 (class 1259 OID 16759)
-- Name: completed_lessons_count_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.completed_lessons_count_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4364 (class 0 OID 0)
-- Dependencies: 223
-- Name: completed_lessons_count_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.completed_lessons_count_id_seq OWNED BY public.completed_lessons_count.id;


--
-- TOC entry 224 (class 1259 OID 16760)
-- Name: contest_participants; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contest_participants (
    id bigint NOT NULL,
    contest_id bigint NOT NULL,
    user_id bigint NOT NULL,
    joined_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- TOC entry 225 (class 1259 OID 16764)
-- Name: contest_participants_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.contest_participants_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4365 (class 0 OID 0)
-- Dependencies: 225
-- Name: contest_participants_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.contest_participants_id_seq OWNED BY public.contest_participants.id;


--
-- TOC entry 226 (class 1259 OID 16765)
-- Name: contest_problem_attempts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contest_problem_attempts (
    id bigint NOT NULL,
    contest_id bigint NOT NULL,
    user_id bigint NOT NULL,
    problem_id bigint NOT NULL,
    is_solved boolean DEFAULT false NOT NULL,
    solved_at_seconds integer,
    failed_attempts_count integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_contest_problem_attempts_failed_attempts CHECK ((failed_attempts_count >= 0)),
    CONSTRAINT chk_contest_problem_attempts_solved_at CHECK ((solved_at_seconds >= 0))
);


--
-- TOC entry 227 (class 1259 OID 16774)
-- Name: contest_problem_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.contest_problem_attempts ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.contest_problem_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 16775)
-- Name: contest_problems; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contest_problems (
    id bigint NOT NULL,
    contest_id bigint NOT NULL,
    problem_id bigint NOT NULL,
    order_index integer NOT NULL,
    CONSTRAINT chk_contest_problems_order_positive CHECK ((order_index > 0))
);


--
-- TOC entry 229 (class 1259 OID 16779)
-- Name: contest_problems_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.contest_problems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4366 (class 0 OID 0)
-- Dependencies: 229
-- Name: contest_problems_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.contest_problems_id_seq OWNED BY public.contest_problems.id;


--
-- TOC entry 230 (class 1259 OID 16780)
-- Name: contest_rankings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contest_rankings (
    id bigint NOT NULL,
    contest_id bigint NOT NULL,
    user_id bigint NOT NULL,
    problems_solved integer DEFAULT 0 NOT NULL,
    total_penalty integer DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_contest_rankings_problems_solved CHECK ((problems_solved >= 0)),
    CONSTRAINT chk_contest_rankings_total_penalty CHECK ((total_penalty >= 0))
);


--
-- TOC entry 231 (class 1259 OID 16788)
-- Name: contest_rankings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.contest_rankings ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.contest_rankings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 232 (class 1259 OID 16789)
-- Name: contests; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contests (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    password_hash character varying(255),
    start_time timestamp with time zone NOT NULL,
    end_time timestamp with time zone NOT NULL,
    status public.contest_status DEFAULT 'UPCOMING'::public.contest_status NOT NULL,
    created_by_teacher_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    scoring_rule public.scoring_rule DEFAULT 'ICPC'::public.scoring_rule NOT NULL,
    CONSTRAINT chk_contests_time_valid CHECK ((end_time > start_time)),
    CONSTRAINT chk_contests_title_not_blank CHECK ((length(TRIM(BOTH FROM title)) > 0))
);


--
-- TOC entry 233 (class 1259 OID 16800)
-- Name: contests_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.contests_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4367 (class 0 OID 0)
-- Dependencies: 233
-- Name: contests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.contests_id_seq OWNED BY public.contests.id;


--
-- TOC entry 234 (class 1259 OID 16801)
-- Name: course_category_mappings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.course_category_mappings (
    course_id bigint NOT NULL,
    category_id bigint NOT NULL
);


--
-- TOC entry 235 (class 1259 OID 16804)
-- Name: course_reviews; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.course_reviews (
    id bigint NOT NULL,
    course_id bigint NOT NULL,
    user_id bigint NOT NULL,
    content text,
    rating integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_course_reviews_rating_range CHECK (((rating >= 1) AND (rating <= 5)))
);


--
-- TOC entry 236 (class 1259 OID 16812)
-- Name: course_reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.course_reviews_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4368 (class 0 OID 0)
-- Dependencies: 236
-- Name: course_reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.course_reviews_id_seq OWNED BY public.course_reviews.id;


--
-- TOC entry 237 (class 1259 OID 16813)
-- Name: courses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.courses (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    short_description text,
    course_content text,
    learning_outcomes text,
    course_highlights text,
    technologies_tools text,
    prerequisites text,
    target_audience text,
    completion_benefits text,
    price numeric(12,2) DEFAULT 0 NOT NULL,
    thumbnail_url character varying(500),
    thumbnail_public_id character varying(255),
    estimated_duration_hours integer,
    status public.course_status DEFAULT 'DRAFT'::public.course_status NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    average_rating double precision DEFAULT 0.00 NOT NULL,
    total_reviews integer DEFAULT 0 NOT NULL,
    total_enrolled integer DEFAULT 0 NOT NULL,
    total_lessons integer DEFAULT 0 NOT NULL,
    total_quizzes integer DEFAULT 0 NOT NULL,
    total_assignments integer DEFAULT 0 NOT NULL,
    total_online_judge_problems integer DEFAULT 0 NOT NULL,
    total_videos integer DEFAULT 0 NOT NULL,
    CONSTRAINT chk_courses_estimated_duration_positive CHECK (((estimated_duration_hours IS NULL) OR (estimated_duration_hours > 0))),
    CONSTRAINT chk_courses_price_non_negative CHECK ((price >= (0)::numeric)),
    CONSTRAINT chk_courses_title_not_blank CHECK ((length(TRIM(BOTH FROM title)) > 0))
);


--
-- TOC entry 238 (class 1259 OID 16833)
-- Name: courses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.courses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4369 (class 0 OID 0)
-- Dependencies: 238
-- Name: courses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.courses_id_seq OWNED BY public.courses.id;


--
-- TOC entry 302 (class 1259 OID 17719)
-- Name: email_delivery_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.email_delivery_logs (
    id bigint NOT NULL,
    email character varying(255) NOT NULL,
    event_type character varying(50) NOT NULL,
    reason text,
    sg_event_id character varying(255),
    sg_message_id character varying(255),
    "timestamp" bigint,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- TOC entry 301 (class 1259 OID 17718)
-- Name: email_delivery_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.email_delivery_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4370 (class 0 OID 0)
-- Dependencies: 301
-- Name: email_delivery_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.email_delivery_logs_id_seq OWNED BY public.email_delivery_logs.id;


--
-- TOC entry 239 (class 1259 OID 16834)
-- Name: enrollments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.enrollments (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    course_id bigint NOT NULL,
    enrolled_at timestamp with time zone DEFAULT now() NOT NULL,
    status public.enrollment_status DEFAULT 'ACTIVE'::public.enrollment_status NOT NULL
);


--
-- TOC entry 240 (class 1259 OID 16839)
-- Name: enrollments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.enrollments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4371 (class 0 OID 0)
-- Dependencies: 240
-- Name: enrollments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.enrollments_id_seq OWNED BY public.enrollments.id;


--
-- TOC entry 300 (class 1259 OID 17706)
-- Name: failed_email_queues; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.failed_email_queues (
    id bigint NOT NULL,
    batch_id character varying(100) NOT NULL,
    payload_json jsonb NOT NULL,
    error_reason text,
    status character varying(50) DEFAULT 'PENDING_RETRY'::character varying NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- TOC entry 299 (class 1259 OID 17705)
-- Name: failed_email_queues_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.failed_email_queues_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4372 (class 0 OID 0)
-- Dependencies: 299
-- Name: failed_email_queues_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.failed_email_queues_id_seq OWNED BY public.failed_email_queues.id;


--
-- TOC entry 241 (class 1259 OID 16840)
-- Name: invalidated_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.invalidated_tokens (
    id bigint NOT NULL,
    token_jti character varying(255) NOT NULL,
    expiry_time timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- TOC entry 242 (class 1259 OID 16844)
-- Name: invalidated_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.invalidated_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4373 (class 0 OID 0)
-- Dependencies: 242
-- Name: invalidated_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.invalidated_tokens_id_seq OWNED BY public.invalidated_tokens.id;


--
-- TOC entry 243 (class 1259 OID 16845)
-- Name: lesson_comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lesson_comments (
    id bigint NOT NULL,
    lesson_id bigint NOT NULL,
    user_id bigint NOT NULL,
    parent_comment_id bigint,
    content text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_lesson_comments_content_not_blank CHECK ((length(TRIM(BOTH FROM content)) > 0)),
    CONSTRAINT chk_lesson_comments_not_self_parent CHECK (((parent_comment_id IS NULL) OR (parent_comment_id <> id)))
);


--
-- TOC entry 244 (class 1259 OID 16854)
-- Name: lesson_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lesson_comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4374 (class 0 OID 0)
-- Dependencies: 244
-- Name: lesson_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lesson_comments_id_seq OWNED BY public.lesson_comments.id;


--
-- TOC entry 245 (class 1259 OID 16855)
-- Name: lesson_problems; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lesson_problems (
    id bigint NOT NULL,
    lesson_id bigint NOT NULL,
    problem_id bigint NOT NULL,
    order_index integer DEFAULT 0 NOT NULL
);


--
-- TOC entry 246 (class 1259 OID 16859)
-- Name: lesson_problems_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lesson_problems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4375 (class 0 OID 0)
-- Dependencies: 246
-- Name: lesson_problems_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lesson_problems_id_seq OWNED BY public.lesson_problems.id;


--
-- TOC entry 247 (class 1259 OID 16860)
-- Name: lesson_progress; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lesson_progress (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    lesson_id bigint NOT NULL,
    course_id bigint NOT NULL,
    completed_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- TOC entry 248 (class 1259 OID 16864)
-- Name: lesson_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lesson_progress_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4376 (class 0 OID 0)
-- Dependencies: 248
-- Name: lesson_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lesson_progress_id_seq OWNED BY public.lesson_progress.id;


--
-- TOC entry 249 (class 1259 OID 16865)
-- Name: lessons; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lessons (
    id bigint NOT NULL,
    chapter_id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    video_url character varying(500),
    video_public_id character varying(255),
    theory_content text,
    sample_code text,
    is_trial boolean DEFAULT false NOT NULL,
    order_index integer NOT NULL,
    estimated_duration_minutes integer,
    status public.lesson_status DEFAULT 'DRAFT'::public.lesson_status NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_lessons_estimated_duration_positive CHECK (((estimated_duration_minutes IS NULL) OR (estimated_duration_minutes > 0))),
    CONSTRAINT chk_lessons_order_positive CHECK ((order_index > 0)),
    CONSTRAINT chk_lessons_title_not_blank CHECK ((length(TRIM(BOTH FROM title)) > 0))
);


--
-- TOC entry 250 (class 1259 OID 16877)
-- Name: lessons_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lessons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4377 (class 0 OID 0)
-- Dependencies: 250
-- Name: lessons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lessons_id_seq OWNED BY public.lessons.id;


--
-- TOC entry 251 (class 1259 OID 16878)
-- Name: online_judge_problems; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.online_judge_problems (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    input_description text,
    output_description text,
    constraints text,
    example_input text,
    example_output text,
    hint text,
    problem_scope public.problem_scope NOT NULL,
    difficulty public.problem_difficulty NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_by_teacher_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    total_testcase integer DEFAULT 0 NOT NULL,
    time_limit_ms integer DEFAULT 2000 NOT NULL,
    memory_limit_kb integer DEFAULT 128000 NOT NULL,
    is_public boolean DEFAULT false NOT NULL,
    total_submissions integer DEFAULT 0 NOT NULL,
    total_accepted integer DEFAULT 0 NOT NULL,
    score numeric(6,2) DEFAULT 100.00 NOT NULL,
    CONSTRAINT chk_online_judge_problems_title_not_blank CHECK ((length(TRIM(BOTH FROM title)) > 0)),
    CONSTRAINT chk_online_judge_problems_total_testcase_non_negative CHECK ((total_testcase >= 0))
);


--
-- TOC entry 252 (class 1259 OID 16895)
-- Name: online_judge_problems_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.online_judge_problems_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4378 (class 0 OID 0)
-- Dependencies: 252
-- Name: online_judge_problems_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.online_judge_problems_id_seq OWNED BY public.online_judge_problems.id;


--
-- TOC entry 253 (class 1259 OID 16896)
-- Name: online_judge_submission_details; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.online_judge_submission_details (
    id bigint NOT NULL,
    submission_id bigint NOT NULL,
    testcase_id bigint NOT NULL,
    token character varying(255) NOT NULL,
    verdict public.oj_verdict DEFAULT 'PENDING'::public.oj_verdict NOT NULL,
    execution_time_ms integer,
    memory_used_kb integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    compile_output text,
    stderr text,
    stdout text
);


--
-- TOC entry 254 (class 1259 OID 16903)
-- Name: online_judge_submission_details_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.online_judge_submission_details_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4379 (class 0 OID 0)
-- Dependencies: 254
-- Name: online_judge_submission_details_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.online_judge_submission_details_id_seq OWNED BY public.online_judge_submission_details.id;


--
-- TOC entry 255 (class 1259 OID 16904)
-- Name: online_judge_submissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.online_judge_submissions (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    problem_id bigint NOT NULL,
    lesson_id bigint,
    contest_id bigint,
    language_id integer NOT NULL,
    source_code text NOT NULL,
    execution_time_ms integer,
    memory_used_kb integer,
    score numeric(6,2),
    submitted_at timestamp with time zone DEFAULT now() NOT NULL,
    verdict public.oj_verdict DEFAULT 'PENDING'::public.oj_verdict NOT NULL,
    CONSTRAINT chk_online_judge_submissions_context CHECK ((((lesson_id IS NOT NULL) AND (contest_id IS NULL)) OR ((lesson_id IS NULL) AND (contest_id IS NOT NULL)) OR ((lesson_id IS NULL) AND (contest_id IS NULL)))),
    CONSTRAINT chk_online_judge_submissions_execution_time_non_negative CHECK (((execution_time_ms IS NULL) OR (execution_time_ms >= 0))),
    CONSTRAINT chk_online_judge_submissions_memory_non_negative CHECK (((memory_used_kb IS NULL) OR (memory_used_kb >= 0))),
    CONSTRAINT chk_online_judge_submissions_score_non_negative CHECK (((score IS NULL) OR (score >= (0)::numeric)))
);


--
-- TOC entry 256 (class 1259 OID 16915)
-- Name: online_judge_submissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.online_judge_submissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4380 (class 0 OID 0)
-- Dependencies: 256
-- Name: online_judge_submissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.online_judge_submissions_id_seq OWNED BY public.online_judge_submissions.id;


--
-- TOC entry 257 (class 1259 OID 16916)
-- Name: order_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_items (
    id bigint NOT NULL,
    order_id bigint NOT NULL,
    course_id bigint NOT NULL,
    price numeric(12,2) DEFAULT 0 NOT NULL
);


--
-- TOC entry 258 (class 1259 OID 16920)
-- Name: order_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.order_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4381 (class 0 OID 0)
-- Dependencies: 258
-- Name: order_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.order_items_id_seq OWNED BY public.order_items.id;


--
-- TOC entry 259 (class 1259 OID 16921)
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    total_amount numeric(12,2) DEFAULT 0 NOT NULL,
    status public.order_status DEFAULT 'PENDING'::public.order_status NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- TOC entry 260 (class 1259 OID 16928)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.orders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4382 (class 0 OID 0)
-- Dependencies: 260
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 261 (class 1259 OID 16929)
-- Name: payment_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payment_transactions (
    id bigint NOT NULL,
    wallet_id bigint NOT NULL,
    transaction_code character varying(50) NOT NULL,
    amount numeric(12,2) NOT NULL,
    type public.payment_transaction_type NOT NULL,
    status public.transaction_status DEFAULT 'PENDING'::public.transaction_status NOT NULL,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- TOC entry 262 (class 1259 OID 16937)
-- Name: payment_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.payment_transactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4383 (class 0 OID 0)
-- Dependencies: 262
-- Name: payment_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.payment_transactions_id_seq OWNED BY public.payment_transactions.id;


--
-- TOC entry 263 (class 1259 OID 16938)
-- Name: permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permissions (
    id bigint NOT NULL,
    name character varying(150) NOT NULL,
    CONSTRAINT chk_permissions_name_not_blank CHECK ((length(TRIM(BOTH FROM name)) > 0))
);


--
-- TOC entry 264 (class 1259 OID 16942)
-- Name: permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4384 (class 0 OID 0)
-- Dependencies: 264
-- Name: permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.permissions_id_seq OWNED BY public.permissions.id;


--
-- TOC entry 265 (class 1259 OID 16943)
-- Name: problem_tag_mappings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.problem_tag_mappings (
    id bigint NOT NULL,
    problem_id bigint NOT NULL,
    tag_id bigint NOT NULL
);


--
-- TOC entry 266 (class 1259 OID 16946)
-- Name: problem_tag_mappings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.problem_tag_mappings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4385 (class 0 OID 0)
-- Dependencies: 266
-- Name: problem_tag_mappings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.problem_tag_mappings_id_seq OWNED BY public.problem_tag_mappings.id;


--
-- TOC entry 267 (class 1259 OID 16947)
-- Name: problem_tags; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.problem_tags (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    slug character varying(255) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_problem_tags_name_not_blank CHECK ((length(TRIM(BOTH FROM name)) > 0)),
    CONSTRAINT chk_problem_tags_slug_not_blank CHECK ((length(TRIM(BOTH FROM slug)) > 0))
);


--
-- TOC entry 268 (class 1259 OID 16956)
-- Name: problem_tags_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.problem_tags_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4386 (class 0 OID 0)
-- Dependencies: 268
-- Name: problem_tags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.problem_tags_id_seq OWNED BY public.problem_tags.id;


--
-- TOC entry 269 (class 1259 OID 16957)
-- Name: problem_testcases; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.problem_testcases (
    id bigint NOT NULL,
    problem_id bigint NOT NULL,
    input_data text,
    expected_output text,
    is_hidden boolean DEFAULT false NOT NULL,
    order_index integer NOT NULL,
    token character varying(255),
    CONSTRAINT chk_problem_testcases_order_positive CHECK ((order_index > 0))
);


--
-- TOC entry 270 (class 1259 OID 16964)
-- Name: problem_testcases_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.problem_testcases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4387 (class 0 OID 0)
-- Dependencies: 270
-- Name: problem_testcases_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.problem_testcases_id_seq OWNED BY public.problem_testcases.id;


--
-- TOC entry 271 (class 1259 OID 16965)
-- Name: quiz_attempt_answers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quiz_attempt_answers (
    id bigint NOT NULL,
    attempt_id bigint NOT NULL,
    question_id bigint NOT NULL,
    selected_option_id bigint
);


--
-- TOC entry 272 (class 1259 OID 16968)
-- Name: quiz_attempt_answers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quiz_attempt_answers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4388 (class 0 OID 0)
-- Dependencies: 272
-- Name: quiz_attempt_answers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quiz_attempt_answers_id_seq OWNED BY public.quiz_attempt_answers.id;


--
-- TOC entry 273 (class 1259 OID 16969)
-- Name: quiz_attempts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quiz_attempts (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    quiz_id bigint NOT NULL,
    total_questions integer NOT NULL,
    correct_answers integer NOT NULL,
    score numeric(5,2) NOT NULL,
    submitted_at timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_quiz_attempts_correct_answers_valid CHECK (((correct_answers >= 0) AND (correct_answers <= total_questions))),
    CONSTRAINT chk_quiz_attempts_score_non_negative CHECK ((score >= (0)::numeric)),
    CONSTRAINT chk_quiz_attempts_total_questions_positive CHECK ((total_questions > 0))
);


--
-- TOC entry 274 (class 1259 OID 16978)
-- Name: quiz_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quiz_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4389 (class 0 OID 0)
-- Dependencies: 274
-- Name: quiz_attempts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quiz_attempts_id_seq OWNED BY public.quiz_attempts.id;


--
-- TOC entry 275 (class 1259 OID 16979)
-- Name: quiz_options; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quiz_options (
    id bigint NOT NULL,
    question_id bigint NOT NULL,
    content text NOT NULL,
    is_correct boolean DEFAULT false NOT NULL,
    order_index integer,
    CONSTRAINT chk_quiz_options_content_not_blank CHECK ((length(TRIM(BOTH FROM content)) > 0)),
    CONSTRAINT chk_quiz_options_order_positive CHECK (((order_index IS NULL) OR (order_index > 0)))
);


--
-- TOC entry 276 (class 1259 OID 16987)
-- Name: quiz_options_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quiz_options_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4390 (class 0 OID 0)
-- Dependencies: 276
-- Name: quiz_options_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quiz_options_id_seq OWNED BY public.quiz_options.id;


--
-- TOC entry 277 (class 1259 OID 16988)
-- Name: quiz_questions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quiz_questions (
    id bigint NOT NULL,
    quiz_id bigint NOT NULL,
    question_content text NOT NULL,
    order_index integer NOT NULL,
    CONSTRAINT chk_quiz_questions_content_not_blank CHECK ((length(TRIM(BOTH FROM question_content)) > 0)),
    CONSTRAINT chk_quiz_questions_order_positive CHECK ((order_index > 0))
);


--
-- TOC entry 278 (class 1259 OID 16995)
-- Name: quiz_questions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quiz_questions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4391 (class 0 OID 0)
-- Dependencies: 278
-- Name: quiz_questions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quiz_questions_id_seq OWNED BY public.quiz_questions.id;


--
-- TOC entry 279 (class 1259 OID 16996)
-- Name: quizzes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quizzes (
    id bigint NOT NULL,
    lesson_id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    created_by_teacher_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    is_deleted boolean DEFAULT false NOT NULL,
    CONSTRAINT chk_quizzes_title_not_blank CHECK ((length(TRIM(BOTH FROM title)) > 0))
);


--
-- TOC entry 280 (class 1259 OID 17005)
-- Name: quizzes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quizzes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4392 (class 0 OID 0)
-- Dependencies: 280
-- Name: quizzes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quizzes_id_seq OWNED BY public.quizzes.id;


--
-- TOC entry 281 (class 1259 OID 17006)
-- Name: refresh_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.refresh_tokens (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    token_hash character varying(255) NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    revoked_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


--
-- TOC entry 282 (class 1259 OID 17010)
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4393 (class 0 OID 0)
-- Dependencies: 282
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.refresh_tokens_id_seq OWNED BY public.refresh_tokens.id;


--
-- TOC entry 283 (class 1259 OID 17011)
-- Name: role_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.role_permissions (
    role_id bigint NOT NULL,
    permission_id bigint NOT NULL
);


--
-- TOC entry 284 (class 1259 OID 17014)
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    CONSTRAINT chk_roles_name_not_blank CHECK ((length(TRIM(BOTH FROM name)) > 0))
);


--
-- TOC entry 285 (class 1259 OID 17018)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4394 (class 0 OID 0)
-- Dependencies: 285
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 286 (class 1259 OID 17019)
-- Name: teacher_course_assignments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.teacher_course_assignments (
    id bigint NOT NULL,
    teacher_id bigint NOT NULL,
    course_id bigint NOT NULL,
    assigned_by_admin_id bigint NOT NULL,
    assigned_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- TOC entry 287 (class 1259 OID 17023)
-- Name: teacher_course_assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.teacher_course_assignments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4395 (class 0 OID 0)
-- Dependencies: 287
-- Name: teacher_course_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.teacher_course_assignments_id_seq OWNED BY public.teacher_course_assignments.id;


--
-- TOC entry 288 (class 1259 OID 17024)
-- Name: teachers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.teachers (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    status public.teacher_status DEFAULT 'ACTIVE'::public.teacher_status NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    full_name character varying(255) NOT NULL,
    headline character varying(255),
    bio text
);


--
-- TOC entry 289 (class 1259 OID 17032)
-- Name: teachers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.teachers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4396 (class 0 OID 0)
-- Dependencies: 289
-- Name: teachers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.teachers_id_seq OWNED BY public.teachers.id;


--
-- TOC entry 290 (class 1259 OID 17033)
-- Name: user_oauth_accounts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_oauth_accounts (
    id bigint NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    provider character varying(50) NOT NULL,
    provider_account_id character varying(255) NOT NULL,
    user_id bigint NOT NULL
);


--
-- TOC entry 291 (class 1259 OID 17036)
-- Name: user_oauth_accounts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.user_oauth_accounts ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_oauth_accounts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 292 (class 1259 OID 17037)
-- Name: user_roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_roles (
    user_id bigint NOT NULL,
    role_id bigint NOT NULL
);


--
-- TOC entry 293 (class 1259 OID 17040)
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    username character varying(100) NOT NULL,
    email character varying(255) NOT NULL,
    password_hash character varying(255) NOT NULL,
    display_name character varying(255),
    phone_number character varying(30),
    status public.user_status DEFAULT 'ACTIVE'::public.user_status NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    avatar_public_id character varying(255),
    avatar_url character varying(255),
    is_email_valid boolean DEFAULT true NOT NULL,
    CONSTRAINT chk_users_email_not_blank CHECK ((length(TRIM(BOTH FROM email)) > 0)),
    CONSTRAINT chk_users_username_not_blank CHECK ((length(TRIM(BOTH FROM username)) > 0))
);


--
-- TOC entry 294 (class 1259 OID 17050)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4397 (class 0 OID 0)
-- Dependencies: 294
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 295 (class 1259 OID 17051)
-- Name: wallet_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wallet_transactions (
    id bigint NOT NULL,
    wallet_id bigint NOT NULL,
    amount numeric(12,2) NOT NULL,
    type public.wallet_transaction_type NOT NULL,
    status public.transaction_status DEFAULT 'PENDING'::public.transaction_status NOT NULL,
    reference_id bigint,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    order_id bigint
);


--
-- TOC entry 296 (class 1259 OID 17059)
-- Name: wallet_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wallet_transactions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4398 (class 0 OID 0)
-- Dependencies: 296
-- Name: wallet_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wallet_transactions_id_seq OWNED BY public.wallet_transactions.id;


--
-- TOC entry 297 (class 1259 OID 17060)
-- Name: wallets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wallets (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    balance numeric(12,2) DEFAULT 0.00 NOT NULL,
    status public.wallet_status DEFAULT 'ACTIVE'::public.wallet_status NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_wallets_balance_positive CHECK ((balance >= (0)::numeric))
);


--
-- TOC entry 298 (class 1259 OID 17068)
-- Name: wallets_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wallets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4399 (class 0 OID 0)
-- Dependencies: 298
-- Name: wallets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wallets_id_seq OWNED BY public.wallets.id;


--
-- TOC entry 3648 (class 2604 OID 17069)
-- Name: cart_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items ALTER COLUMN id SET DEFAULT nextval('public.cart_items_id_seq'::regclass);


--
-- TOC entry 3650 (class 2604 OID 17070)
-- Name: carts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carts ALTER COLUMN id SET DEFAULT nextval('public.carts_id_seq'::regclass);


--
-- TOC entry 3653 (class 2604 OID 17071)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 3656 (class 2604 OID 17072)
-- Name: chapters id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chapters ALTER COLUMN id SET DEFAULT nextval('public.chapters_id_seq'::regclass);


--
-- TOC entry 3659 (class 2604 OID 17073)
-- Name: completed_lessons_count id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.completed_lessons_count ALTER COLUMN id SET DEFAULT nextval('public.completed_lessons_count_id_seq'::regclass);


--
-- TOC entry 3662 (class 2604 OID 17074)
-- Name: contest_participants id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_participants ALTER COLUMN id SET DEFAULT nextval('public.contest_participants_id_seq'::regclass);


--
-- TOC entry 3668 (class 2604 OID 17075)
-- Name: contest_problems id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problems ALTER COLUMN id SET DEFAULT nextval('public.contest_problems_id_seq'::regclass);


--
-- TOC entry 3672 (class 2604 OID 17076)
-- Name: contests id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contests ALTER COLUMN id SET DEFAULT nextval('public.contests_id_seq'::regclass);


--
-- TOC entry 3677 (class 2604 OID 17077)
-- Name: course_reviews id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course_reviews ALTER COLUMN id SET DEFAULT nextval('public.course_reviews_id_seq'::regclass);


--
-- TOC entry 3680 (class 2604 OID 17078)
-- Name: courses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.courses ALTER COLUMN id SET DEFAULT nextval('public.courses_id_seq'::regclass);


--
-- TOC entry 3784 (class 2604 OID 17722)
-- Name: email_delivery_logs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_delivery_logs ALTER COLUMN id SET DEFAULT nextval('public.email_delivery_logs_id_seq'::regclass);


--
-- TOC entry 3693 (class 2604 OID 17079)
-- Name: enrollments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments ALTER COLUMN id SET DEFAULT nextval('public.enrollments_id_seq'::regclass);


--
-- TOC entry 3780 (class 2604 OID 17709)
-- Name: failed_email_queues id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_email_queues ALTER COLUMN id SET DEFAULT nextval('public.failed_email_queues_id_seq'::regclass);


--
-- TOC entry 3696 (class 2604 OID 17080)
-- Name: invalidated_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.invalidated_tokens ALTER COLUMN id SET DEFAULT nextval('public.invalidated_tokens_id_seq'::regclass);


--
-- TOC entry 3698 (class 2604 OID 17081)
-- Name: lesson_comments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_comments ALTER COLUMN id SET DEFAULT nextval('public.lesson_comments_id_seq'::regclass);


--
-- TOC entry 3701 (class 2604 OID 17082)
-- Name: lesson_problems id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_problems ALTER COLUMN id SET DEFAULT nextval('public.lesson_problems_id_seq'::regclass);


--
-- TOC entry 3703 (class 2604 OID 17083)
-- Name: lesson_progress id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress ALTER COLUMN id SET DEFAULT nextval('public.lesson_progress_id_seq'::regclass);


--
-- TOC entry 3705 (class 2604 OID 17084)
-- Name: lessons id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lessons ALTER COLUMN id SET DEFAULT nextval('public.lessons_id_seq'::regclass);


--
-- TOC entry 3710 (class 2604 OID 17085)
-- Name: online_judge_problems id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_problems ALTER COLUMN id SET DEFAULT nextval('public.online_judge_problems_id_seq'::regclass);


--
-- TOC entry 3721 (class 2604 OID 17086)
-- Name: online_judge_submission_details id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submission_details ALTER COLUMN id SET DEFAULT nextval('public.online_judge_submission_details_id_seq'::regclass);


--
-- TOC entry 3724 (class 2604 OID 17087)
-- Name: online_judge_submissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submissions ALTER COLUMN id SET DEFAULT nextval('public.online_judge_submissions_id_seq'::regclass);


--
-- TOC entry 3727 (class 2604 OID 17088)
-- Name: order_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items ALTER COLUMN id SET DEFAULT nextval('public.order_items_id_seq'::regclass);


--
-- TOC entry 3729 (class 2604 OID 17089)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 3734 (class 2604 OID 17090)
-- Name: payment_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payment_transactions ALTER COLUMN id SET DEFAULT nextval('public.payment_transactions_id_seq'::regclass);


--
-- TOC entry 3738 (class 2604 OID 17091)
-- Name: permissions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions ALTER COLUMN id SET DEFAULT nextval('public.permissions_id_seq'::regclass);


--
-- TOC entry 3739 (class 2604 OID 17092)
-- Name: problem_tag_mappings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_tag_mappings ALTER COLUMN id SET DEFAULT nextval('public.problem_tag_mappings_id_seq'::regclass);


--
-- TOC entry 3740 (class 2604 OID 17093)
-- Name: problem_tags id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_tags ALTER COLUMN id SET DEFAULT nextval('public.problem_tags_id_seq'::regclass);


--
-- TOC entry 3743 (class 2604 OID 17094)
-- Name: problem_testcases id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_testcases ALTER COLUMN id SET DEFAULT nextval('public.problem_testcases_id_seq'::regclass);


--
-- TOC entry 3745 (class 2604 OID 17095)
-- Name: quiz_attempt_answers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempt_answers ALTER COLUMN id SET DEFAULT nextval('public.quiz_attempt_answers_id_seq'::regclass);


--
-- TOC entry 3746 (class 2604 OID 17096)
-- Name: quiz_attempts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempts ALTER COLUMN id SET DEFAULT nextval('public.quiz_attempts_id_seq'::regclass);


--
-- TOC entry 3750 (class 2604 OID 17097)
-- Name: quiz_options id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_options ALTER COLUMN id SET DEFAULT nextval('public.quiz_options_id_seq'::regclass);


--
-- TOC entry 3752 (class 2604 OID 17098)
-- Name: quiz_questions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_questions ALTER COLUMN id SET DEFAULT nextval('public.quiz_questions_id_seq'::regclass);


--
-- TOC entry 3753 (class 2604 OID 17099)
-- Name: quizzes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quizzes ALTER COLUMN id SET DEFAULT nextval('public.quizzes_id_seq'::regclass);


--
-- TOC entry 3757 (class 2604 OID 17100)
-- Name: refresh_tokens id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('public.refresh_tokens_id_seq'::regclass);


--
-- TOC entry 3759 (class 2604 OID 17101)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 3760 (class 2604 OID 17102)
-- Name: teacher_course_assignments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_course_assignments ALTER COLUMN id SET DEFAULT nextval('public.teacher_course_assignments_id_seq'::regclass);


--
-- TOC entry 3762 (class 2604 OID 17103)
-- Name: teachers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teachers ALTER COLUMN id SET DEFAULT nextval('public.teachers_id_seq'::regclass);


--
-- TOC entry 3766 (class 2604 OID 17104)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 3771 (class 2604 OID 17105)
-- Name: wallet_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wallet_transactions ALTER COLUMN id SET DEFAULT nextval('public.wallet_transactions_id_seq'::regclass);


--
-- TOC entry 3775 (class 2604 OID 17106)
-- Name: wallets id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wallets ALTER COLUMN id SET DEFAULT nextval('public.wallets_id_seq'::regclass);


--
-- TOC entry 4266 (class 0 OID 16726)
-- Dependencies: 214
-- Data for Name: cart_items; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4268 (class 0 OID 16731)
-- Dependencies: 216
-- Data for Name: carts; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.carts VALUES (2, 1, '2026-06-16 16:01:31.989254+00', '2026-06-16 16:01:31.989254+00');
INSERT INTO public.carts VALUES (6, 14, '2026-06-24 05:02:46.43295+00', '2026-06-24 05:02:46.43295+00');
INSERT INTO public.carts VALUES (7, 15, '2026-06-24 05:03:09.919481+00', '2026-06-24 05:03:09.919481+00');
INSERT INTO public.carts VALUES (8, 16, '2026-07-24 18:00:16.084653+00', '2026-07-24 18:00:16.084653+00');
INSERT INTO public.carts VALUES (9, 17, '2026-07-24 18:01:00.437323+00', '2026-07-24 18:01:00.437323+00');
INSERT INTO public.carts VALUES (10, 18, '2026-07-24 18:01:47.953443+00', '2026-07-24 18:01:47.953443+00');
INSERT INTO public.carts VALUES (11, 19, '2026-07-24 19:34:55.996186+00', '2026-07-24 19:34:55.996186+00');
INSERT INTO public.carts VALUES (12, 20, '2026-07-24 20:33:18.864717+00', '2026-07-24 20:33:18.864717+00');
INSERT INTO public.carts VALUES (13, 21, '2026-07-25 02:03:48.13594+00', '2026-07-25 02:03:48.13594+00');
INSERT INTO public.carts VALUES (14, 22, '2026-07-25 09:13:11.446058+00', '2026-07-25 09:13:11.446058+00');
INSERT INTO public.carts VALUES (15, 23, '2026-07-25 14:11:49.115062+00', '2026-07-25 14:11:49.115062+00');
INSERT INTO public.carts VALUES (16, 24, '2026-07-26 14:07:06.671444+00', '2026-07-26 14:07:06.671444+00');
INSERT INTO public.carts VALUES (17, 25, '2026-07-26 15:05:40.910015+00', '2026-07-26 15:05:40.910015+00');
INSERT INTO public.carts VALUES (18, 26, '2026-07-28 07:10:51.355687+00', '2026-07-28 07:10:51.355687+00');
INSERT INTO public.carts VALUES (19, 27, '2026-07-28 08:05:45.773301+00', '2026-07-28 08:05:45.773301+00');
INSERT INTO public.carts VALUES (20, 28, '2026-07-28 17:12:33.473189+00', '2026-07-28 17:12:33.473189+00');
INSERT INTO public.carts VALUES (21, 29, '2026-07-29 03:54:40.328525+00', '2026-07-29 03:54:40.328525+00');
INSERT INTO public.carts VALUES (22, 30, '2026-07-29 04:12:06.086427+00', '2026-07-29 04:12:06.086427+00');
INSERT INTO public.carts VALUES (23, 31, '2026-07-29 04:19:27.383563+00', '2026-07-29 04:19:27.383563+00');
INSERT INTO public.carts VALUES (24, 32, '2026-07-29 04:21:25.562467+00', '2026-07-29 04:21:25.562467+00');
INSERT INTO public.carts VALUES (25, 33, '2026-07-29 04:28:18.075155+00', '2026-07-29 04:28:18.075155+00');
INSERT INTO public.carts VALUES (26, 34, '2026-07-29 04:41:58.401693+00', '2026-07-29 04:41:58.401693+00');
INSERT INTO public.carts VALUES (27, 35, '2026-07-29 05:18:04.335745+00', '2026-07-29 05:18:04.335745+00');
INSERT INTO public.carts VALUES (28, 36, '2026-07-29 06:45:21.677371+00', '2026-07-29 06:45:21.677371+00');
INSERT INTO public.carts VALUES (29, 37, '2026-07-29 06:50:18.493657+00', '2026-07-29 06:50:18.493657+00');
INSERT INTO public.carts VALUES (30, 38, '2026-07-29 07:08:59.817458+00', '2026-07-29 07:08:59.817458+00');
INSERT INTO public.carts VALUES (31, 39, '2026-07-29 07:29:53.554329+00', '2026-07-29 07:29:53.554329+00');
INSERT INTO public.carts VALUES (32, 4, '2026-07-29 07:41:04.564697+00', '2026-07-29 07:41:04.564697+00');
INSERT INTO public.carts VALUES (33, 40, '2026-07-29 09:08:31.311521+00', '2026-07-29 09:08:31.311521+00');
INSERT INTO public.carts VALUES (34, 41, '2026-07-29 09:56:01.189539+00', '2026-07-29 09:56:01.189539+00');
INSERT INTO public.carts VALUES (35, 42, '2026-07-29 15:29:21.692111+00', '2026-07-29 15:29:21.692111+00');
INSERT INTO public.carts VALUES (36, 43, '2026-07-30 14:47:59.558771+00', '2026-07-30 14:47:59.558771+00');
INSERT INTO public.carts VALUES (37, 44, '2026-07-31 04:01:08.195347+00', '2026-07-31 04:01:08.195347+00');
INSERT INTO public.carts VALUES (38, 45, '2026-07-31 04:52:46.161713+00', '2026-07-31 04:52:46.161713+00');
INSERT INTO public.carts VALUES (39, 46, '2026-07-31 15:50:31.184142+00', '2026-07-31 15:50:31.184142+00');
INSERT INTO public.carts VALUES (40, 47, '2026-07-31 17:07:02.240123+00', '2026-07-31 17:07:02.240123+00');
INSERT INTO public.carts VALUES (41, 48, '2026-08-05 20:19:12.502506+00', '2026-08-05 20:19:12.502506+00');
INSERT INTO public.carts VALUES (42, 49, '2026-08-12 12:39:29.890551+00', '2026-08-12 12:39:29.890551+00');
INSERT INTO public.carts VALUES (43, 50, '2026-08-13 07:53:09.703973+00', '2026-08-13 07:53:09.703973+00');
INSERT INTO public.carts VALUES (44, 51, '2026-08-14 03:23:11.118111+00', '2026-08-14 03:23:11.118111+00');
INSERT INTO public.carts VALUES (45, 52, '2026-08-14 12:32:24.019379+00', '2026-08-14 12:32:24.019379+00');
INSERT INTO public.carts VALUES (46, 53, '2026-08-14 16:39:49.265702+00', '2026-08-14 16:39:49.265702+00');
INSERT INTO public.carts VALUES (47, 54, '2026-08-15 15:05:07.811412+00', '2026-08-15 15:05:07.811412+00');
INSERT INTO public.carts VALUES (48, 55, '2026-08-16 02:30:45.821858+00', '2026-08-16 02:30:45.821858+00');


--
-- TOC entry 4270 (class 0 OID 16737)
-- Dependencies: 218
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4272 (class 0 OID 16745)
-- Dependencies: 220
-- Data for Name: chapters; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4274 (class 0 OID 16753)
-- Dependencies: 222
-- Data for Name: completed_lessons_count; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4276 (class 0 OID 16760)
-- Dependencies: 224
-- Data for Name: contest_participants; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.contest_participants VALUES (18, 23, 14, '2026-07-28 23:05:18.562883+00');
INSERT INTO public.contest_participants VALUES (19, 23, 29, '2026-07-29 03:57:15.673349+00');
INSERT INTO public.contest_participants VALUES (20, 23, 27, '2026-07-29 12:51:52.53503+00');
INSERT INTO public.contest_participants VALUES (21, 23, 43, '2026-07-30 14:51:45.488685+00');
INSERT INTO public.contest_participants VALUES (22, 24, 14, '2026-08-03 03:21:07.707231+00');


--
-- TOC entry 4278 (class 0 OID 16765)
-- Dependencies: 226
-- Data for Name: contest_problem_attempts; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.contest_problem_attempts VALUES (37, 23, 14, 6, false, NULL, 0, '2026-07-28 23:05:18.618123+00', '2026-07-28 23:05:18.618128+00');
INSERT INTO public.contest_problem_attempts VALUES (38, 23, 14, 5, false, NULL, 0, '2026-07-28 23:05:18.619309+00', '2026-07-28 23:05:18.619311+00');
INSERT INTO public.contest_problem_attempts VALUES (39, 23, 14, 30, false, NULL, 0, '2026-07-28 23:05:18.62025+00', '2026-07-28 23:05:18.620252+00');
INSERT INTO public.contest_problem_attempts VALUES (40, 23, 14, 33, false, NULL, 0, '2026-07-28 23:05:18.621086+00', '2026-07-28 23:05:18.621088+00');
INSERT INTO public.contest_problem_attempts VALUES (41, 23, 14, 31, false, NULL, 0, '2026-07-28 23:05:18.622021+00', '2026-07-28 23:05:18.622023+00');
INSERT INTO public.contest_problem_attempts VALUES (42, 23, 14, 32, false, NULL, 0, '2026-07-28 23:05:18.622807+00', '2026-07-28 23:05:18.62281+00');
INSERT INTO public.contest_problem_attempts VALUES (43, 23, 14, 29, false, NULL, 0, '2026-07-28 23:05:18.623458+00', '2026-07-28 23:05:18.62346+00');
INSERT INTO public.contest_problem_attempts VALUES (36, 23, 14, 7, true, 89, 0, '2026-07-28 23:05:18.613486+00', '2026-07-28 23:06:31.551888+00');
INSERT INTO public.contest_problem_attempts VALUES (44, 23, 29, 7, false, NULL, 0, '2026-07-29 03:57:15.739057+00', '2026-07-29 03:57:15.739064+00');
INSERT INTO public.contest_problem_attempts VALUES (45, 23, 29, 6, false, NULL, 0, '2026-07-29 03:57:15.741431+00', '2026-07-29 03:57:15.741434+00');
INSERT INTO public.contest_problem_attempts VALUES (46, 23, 29, 5, false, NULL, 0, '2026-07-29 03:57:15.742493+00', '2026-07-29 03:57:15.742496+00');
INSERT INTO public.contest_problem_attempts VALUES (47, 23, 29, 30, false, NULL, 0, '2026-07-29 03:57:15.743354+00', '2026-07-29 03:57:15.743356+00');
INSERT INTO public.contest_problem_attempts VALUES (48, 23, 29, 33, false, NULL, 0, '2026-07-29 03:57:15.744203+00', '2026-07-29 03:57:15.744206+00');
INSERT INTO public.contest_problem_attempts VALUES (49, 23, 29, 31, false, NULL, 0, '2026-07-29 03:57:15.745136+00', '2026-07-29 03:57:15.745138+00');
INSERT INTO public.contest_problem_attempts VALUES (50, 23, 29, 32, false, NULL, 0, '2026-07-29 03:57:15.747138+00', '2026-07-29 03:57:15.74714+00');
INSERT INTO public.contest_problem_attempts VALUES (51, 23, 29, 29, false, NULL, 0, '2026-07-29 03:57:15.747948+00', '2026-07-29 03:57:15.74795+00');
INSERT INTO public.contest_problem_attempts VALUES (52, 23, 27, 7, false, NULL, 0, '2026-07-29 12:51:52.613663+00', '2026-07-29 12:51:52.613669+00');
INSERT INTO public.contest_problem_attempts VALUES (53, 23, 27, 6, false, NULL, 0, '2026-07-29 12:51:52.618292+00', '2026-07-29 12:51:52.618296+00');
INSERT INTO public.contest_problem_attempts VALUES (54, 23, 27, 5, false, NULL, 0, '2026-07-29 12:51:52.619198+00', '2026-07-29 12:51:52.619201+00');
INSERT INTO public.contest_problem_attempts VALUES (55, 23, 27, 30, false, NULL, 0, '2026-07-29 12:51:52.620016+00', '2026-07-29 12:51:52.620019+00');
INSERT INTO public.contest_problem_attempts VALUES (56, 23, 27, 33, false, NULL, 0, '2026-07-29 12:51:52.621469+00', '2026-07-29 12:51:52.621471+00');
INSERT INTO public.contest_problem_attempts VALUES (57, 23, 27, 31, false, NULL, 0, '2026-07-29 12:51:52.622232+00', '2026-07-29 12:51:52.622234+00');
INSERT INTO public.contest_problem_attempts VALUES (58, 23, 27, 32, false, NULL, 0, '2026-07-29 12:51:52.622933+00', '2026-07-29 12:51:52.622935+00');
INSERT INTO public.contest_problem_attempts VALUES (59, 23, 27, 29, false, NULL, 0, '2026-07-29 12:51:52.623429+00', '2026-07-29 12:51:52.623431+00');
INSERT INTO public.contest_problem_attempts VALUES (60, 23, 43, 7, false, NULL, 0, '2026-07-30 14:51:45.54183+00', '2026-07-30 14:51:45.541832+00');
INSERT INTO public.contest_problem_attempts VALUES (61, 23, 43, 6, false, NULL, 0, '2026-07-30 14:51:45.54569+00', '2026-07-30 14:51:45.545691+00');
INSERT INTO public.contest_problem_attempts VALUES (62, 23, 43, 5, false, NULL, 0, '2026-07-30 14:51:45.546504+00', '2026-07-30 14:51:45.546505+00');
INSERT INTO public.contest_problem_attempts VALUES (63, 23, 43, 30, false, NULL, 0, '2026-07-30 14:51:45.547165+00', '2026-07-30 14:51:45.547166+00');
INSERT INTO public.contest_problem_attempts VALUES (64, 23, 43, 33, false, NULL, 0, '2026-07-30 14:51:45.547766+00', '2026-07-30 14:51:45.547767+00');
INSERT INTO public.contest_problem_attempts VALUES (65, 23, 43, 31, false, NULL, 0, '2026-07-30 14:51:45.548528+00', '2026-07-30 14:51:45.548529+00');
INSERT INTO public.contest_problem_attempts VALUES (66, 23, 43, 32, false, NULL, 0, '2026-07-30 14:51:45.54907+00', '2026-07-30 14:51:45.54907+00');
INSERT INTO public.contest_problem_attempts VALUES (67, 23, 43, 29, false, NULL, 0, '2026-07-30 14:51:45.549507+00', '2026-07-30 14:51:45.549508+00');
INSERT INTO public.contest_problem_attempts VALUES (68, 24, 14, 33, false, NULL, 0, '2026-08-03 03:21:07.726482+00', '2026-08-03 03:21:07.726484+00');
INSERT INTO public.contest_problem_attempts VALUES (69, 24, 14, 6, false, NULL, 0, '2026-08-03 03:21:07.729109+00', '2026-08-03 03:21:07.72911+00');


--
-- TOC entry 4280 (class 0 OID 16775)
-- Dependencies: 228
-- Data for Name: contest_problems; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.contest_problems VALUES (45, 24, 6, 2);
INSERT INTO public.contest_problems VALUES (44, 24, 33, 1);
INSERT INTO public.contest_problems VALUES (41, 23, 7, 1);
INSERT INTO public.contest_problems VALUES (42, 23, 6, 2);
INSERT INTO public.contest_problems VALUES (39, 23, 30, 4);
INSERT INTO public.contest_problems VALUES (36, 23, 33, 5);
INSERT INTO public.contest_problems VALUES (38, 23, 31, 6);
INSERT INTO public.contest_problems VALUES (37, 23, 32, 7);
INSERT INTO public.contest_problems VALUES (40, 23, 29, 8);
INSERT INTO public.contest_problems VALUES (43, 23, 5, 3);


--
-- TOC entry 4282 (class 0 OID 16780)
-- Dependencies: 230
-- Data for Name: contest_rankings; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.contest_rankings VALUES (16, 23, 14, 1, 89, '2026-07-28 23:06:31.552025+00');
INSERT INTO public.contest_rankings VALUES (17, 23, 29, 0, 0, '2026-07-29 03:57:15.700831+00');
INSERT INTO public.contest_rankings VALUES (18, 23, 27, 0, 0, '2026-07-29 12:51:52.562638+00');
INSERT INTO public.contest_rankings VALUES (19, 23, 43, 0, 0, '2026-07-30 14:51:45.510799+00');
INSERT INTO public.contest_rankings VALUES (20, 24, 14, 0, 0, '2026-08-03 03:21:07.717378+00');


--
-- TOC entry 4284 (class 0 OID 16789)
-- Dependencies: 232
-- Data for Name: contests; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.contests VALUES (23, 'Contest 29-07-2026', 'Contest 29-07-2026', NULL, '2026-07-28 23:05:00+00', '2026-07-30 00:00:00+00', 'ENDED', 4, '2026-07-28 23:02:34.867723+00', '2026-07-31 05:36:51.88699+00', 'ICPC');
INSERT INTO public.contests VALUES (24, '03-08-2026', '03-08-2026', NULL, '2026-08-03 03:20:00+00', '2026-08-03 03:25:00+00', 'ENDED', 4, '2026-08-03 03:18:43.238993+00', '2026-08-03 03:25:00.009976+00', 'ICPC');


--
-- TOC entry 4286 (class 0 OID 16801)
-- Dependencies: 234
-- Data for Name: course_category_mappings; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4287 (class 0 OID 16804)
-- Dependencies: 235
-- Data for Name: course_reviews; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4289 (class 0 OID 16813)
-- Dependencies: 237
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4354 (class 0 OID 17719)
-- Dependencies: 302
-- Data for Name: email_delivery_logs; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.email_delivery_logs VALUES (1, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWt5TU9xWF9QU1ZDc1V0alFuM2lwVEEtMA', 'kyMOqX_PSVCsUtjQn3ipTA.recvd-546cc58b87-57bkr-1-6A76EA89-21.0', 1786178188, '2026-08-08 08:51:45.973108+00');
INSERT INTO public.email_delivery_logs VALUES (2, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTEtMTEyMjA1MTA1LWt5TU9xWF9QU1ZDc1V0alFuM2lwVEEtMQ', 'kyMOqX_PSVCsUtjQn3ipTA.recvd-546cc58b87-57bkr-1-6A76EA89-21.1', 1786178202, '2026-08-08 08:55:28.006441+00');
INSERT INTO public.email_delivery_logs VALUES (3, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LTV4bzFDX1JoU0lPYncxeHh5UDRvaFEtMA', '5xo1C_RhSIObw1xxyP4ohQ.recvd-546cc58b87-lbfr8-1-6A76E8F3-1C.0', 1786177782, '2026-08-08 08:55:28.320203+00');
INSERT INTO public.email_delivery_logs VALUES (4, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LTM1OGgtUGhmVFQyYTVUNTZMb1Z2SkEtMA', '358h-PhfTT2a5T56LoVvJA.recvd-546cc58b87-dxhz7-1-6A76EF76-25.0', 1786179449, '2026-08-08 08:57:44.443786+00');
INSERT INTO public.email_delivery_logs VALUES (5, 'thanhmila2005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS0zNThoLVBoZlRUMmE1VDU2TG9WdkpBLTA', '358h-PhfTT2a5T56LoVvJA.recvd-546cc58b87-dxhz7-1-6A76EF76-25.0', 1786179446, '2026-08-08 08:57:44.446303+00');
INSERT INTO public.email_delivery_logs VALUES (6, 'admin@gmail.com', 'dropped', 'Bounced Address', 'ZHJvcC0xMTIyMDUxMDUtNThnSFl1bUZRckttYzIzZ2daTmM4dy0w', '58gHYumFQrKmc23ggZNc8w.recvd-546cc58b87-gnj5m-1-6A76EFA3-12.0', 1786179491, '2026-08-08 08:58:13.612237+00');
INSERT INTO public.email_delivery_logs VALUES (7, 'teacher@gmail.com', 'dropped', 'Bounced Address', 'ZHJvcC0xMTIyMDUxMDUtNThnSFl1bUZRckttYzIzZ2daTmM4dy0x', '58gHYumFQrKmc23ggZNc8w.recvd-546cc58b87-gnj5m-1-6A76EFA3-12.1', 1786179491, '2026-08-08 08:58:27.819803+00');
INSERT INTO public.email_delivery_logs VALUES (8, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LVJzSXUwdTRLUzRDaUFWNHVsdzhsU0EtMA', 'RsIu0u4KS4CiAV4ulw8lSA.recvd-546cc58b87-xvn9l-1-6A76E811-1A.0', 1786177556, '2026-08-08 08:59:50.901413+00');
INSERT INTO public.email_delivery_logs VALUES (9, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LVNYemtyRXZhVHFTdEJaQ21lYXk2ZFEtMQ', 'SXzkrEvaTqStBZCmeay6dQ.recvd-85bbc79758-sjkt4-1-6A76E803-2E.1', 1786177544, '2026-08-08 08:59:59.015409+00');
INSERT INTO public.email_delivery_logs VALUES (10, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LVNYemtyRXZhVHFTdEJaQ21lYXk2ZFEtMA', 'SXzkrEvaTqStBZCmeay6dQ.recvd-85bbc79758-sjkt4-1-6A76E803-2E.0', 1786177543, '2026-08-08 08:59:59.344387+00');
INSERT INTO public.email_delivery_logs VALUES (11, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LV9qTnRaVVBuUmtXV0o0ZkFKc3VxVHctMA', '_jNtZUPnRkWWJ4fAJsuqTw.recvd-68db557557-q8d9k-1-6A76E91F-46.0', 1786177825, '2026-08-08 09:04:19.755432+00');
INSERT INTO public.email_delivery_logs VALUES (12, 'nnhut422@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1WUEZIWUw1WlFwVzlDT0p0VHhPckVBLTA', 'VPFHYL5ZQpW9COJtTxOrEA.recvd-546cc58b87-57bkr-1-6A76F112-13.0', 1786179858, '2026-08-08 09:04:26.631323+00');
INSERT INTO public.email_delivery_logs VALUES (13, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LV9qTnRaVVBuUmtXV0o0ZkFKc3VxVHctMQ', '_jNtZUPnRkWWJ4fAJsuqTw.recvd-68db557557-q8d9k-1-6A76E91F-46.1', 1786177824, '2026-08-08 09:04:32.656603+00');
INSERT INTO public.email_delivery_logs VALUES (14, 'nnhut422@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LVZQRkhZTDVaUXBXOUNPSnRUeE9yRUEtMA', 'VPFHYL5ZQpW9COJtTxOrEA.recvd-546cc58b87-57bkr-1-6A76F112-13.0', 1786179861, '2026-08-08 09:04:36.450998+00');
INSERT INTO public.email_delivery_logs VALUES (15, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LXZsc3RrdEJHUzJxOUdhWEY1T3hxRXctMQ', 'vlstktBGS2q9GaXF5OxqEw.recvd-85bbc79758-lm8n8-1-6A76E963-15.1', 1786177894, '2026-08-08 09:05:37.967687+00');
INSERT INTO public.email_delivery_logs VALUES (16, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LXZsc3RrdEJHUzJxOUdhWEY1T3hxRXctMA', 'vlstktBGS2q9GaXF5OxqEw.recvd-85bbc79758-lm8n8-1-6A76E963-15.0', 1786177892, '2026-08-08 09:05:38.125799+00');
INSERT INTO public.email_delivery_logs VALUES (17, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LXIzc0E5YmptUUlXdEs5NlBmeUZuV3ctMA', 'r3sA9bjmQIWtK96PfyFnWw.recvd-546cc58b87-thlkm-1-6A76E482-7.0', 1786176645, '2026-08-08 09:14:46.000415+00');
INSERT INTO public.email_delivery_logs VALUES (18, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LXo3aVVqakxwUmgtRkNOYkFNTTBWQlEtMQ', 'z7iUjjLpRh-FCNbAMM0VBQ.recvd-546cc58b87-xvn9l-1-6A76E494-1A.1', 1786176661, '2026-08-08 09:15:05.768288+00');
INSERT INTO public.email_delivery_logs VALUES (19, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LXo3aVVqakxwUmgtRkNOYkFNTTBWQlEtMA', 'z7iUjjLpRh-FCNbAMM0VBQ.recvd-546cc58b87-xvn9l-1-6A76E494-1A.0', 1786176663, '2026-08-08 09:15:14.748258+00');
INSERT INTO public.email_delivery_logs VALUES (20, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LXRUTFJrQ29lUWFhZl9GNnpJU2VSZlEtMA', 'tTLRkCoeQaaf_F6zISeRfQ.recvd-68db557557-q8d9k-1-6A76E4A3-13.0', 1786176678, '2026-08-08 09:15:25.42381+00');
INSERT INTO public.email_delivery_logs VALUES (21, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LVdOQkNOWWFkU0h5VmVTM09GNUJDMUEtNw', 'WNBCNYadSHyVeS3OF5BC1A.recvd-85bbc79758-lcgj5-1-6A76BF87-16.7', 1786167179, '2026-08-08 10:37:17.498867+00');
INSERT INTO public.email_delivery_logs VALUES (22, 'user@gmail.com', 'bounce', '550 5.1.1 The email account that you tried to reach does not exist. Please try double-checking the recipient''s email address for typos or unnecessary spaces. For more information, go to https://support.google.com/mail/?p=NoSuchUser 956f58d0204a3-66acad401e3si6860772d50.85 - gsmtp', 'Ym91bmNlLTAtMTEyMjA1MTA1LVdOQkNOWWFkU0h5VmVTM09GNUJDMUEtNg', 'WNBCNYadSHyVeS3OF5BC1A.recvd-85bbc79758-lcgj5-1-6A76BF87-16.6', 1786167176, '2026-08-08 10:37:18.108553+00');
INSERT INTO public.email_delivery_logs VALUES (23, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LVdOQkNOWWFkU0h5VmVTM09GNUJDMUEtOA', 'WNBCNYadSHyVeS3OF5BC1A.recvd-85bbc79758-lcgj5-1-6A76BF87-16.8', 1786167178, '2026-08-08 10:37:18.596915+00');
INSERT INTO public.email_delivery_logs VALUES (24, 'admin@gmail.com', 'bounce', '550 5.1.1 The email account that you tried to reach does not exist. Please try double-checking the recipient''s email address for typos or unnecessary spaces. For more information, go to https://support.google.com/mail/?p=NoSuchUser 00721157ae682-823fe703515si52756597b3.200 - gsmtp', 'Ym91bmNlLTAtMTEyMjA1MTA1LVdOQkNOWWFkU0h5VmVTM09GNUJDMUEtMA', 'WNBCNYadSHyVeS3OF5BC1A.recvd-85bbc79758-lcgj5-1-6A76BF87-16.0', 1786167177, '2026-08-08 10:37:31.070608+00');
INSERT INTO public.email_delivery_logs VALUES (25, 'user3@gmail.com', 'bounce', '550 5.1.1 The email account that you tried to reach does not exist. Please try double-checking the recipient''s email address for typos or unnecessary spaces. For more information, go to https://support.google.com/mail/?p=NoSuchUser 956f58d0204a3-66acb18b7basi5566397d50.254 - gsmtp', 'Ym91bmNlLTAtMTEyMjA1MTA1LVdOQkNOWWFkU0h5VmVTM09GNUJDMUEtMw', 'WNBCNYadSHyVeS3OF5BC1A.recvd-85bbc79758-lcgj5-1-6A76BF87-16.3', 1786167177, '2026-08-08 10:37:31.101534+00');
INSERT INTO public.email_delivery_logs VALUES (26, 'teacher@gmail.com', 'bounce', '552 5.2.2 The recipient''s inbox is out of storage space and inactive. Please direct the recipient to https://support.google.com/mail/?p=OverQuotaPerm 956f58d0204a3-66acad2761esi5225500d50.78 - gsmtp', 'Ym91bmNlLTAtMTEyMjA1MTA1LVdOQkNOWWFkU0h5VmVTM09GNUJDMUEtMQ', 'WNBCNYadSHyVeS3OF5BC1A.recvd-85bbc79758-lcgj5-1-6A76BF87-16.1', 1786167176, '2026-08-08 10:37:39.228551+00');
INSERT INTO public.email_delivery_logs VALUES (27, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWVfNURKQTRJVG5TRXVQaFRZSDFHTnctNA', 'e_5DJA4ITnSEuPhTYH1GNw.recvd-canary-6df88f9d84-wq4c5-1-6A76C383-F.4', 1786168200, '2026-08-08 10:53:59.267717+00');
INSERT INTO public.email_delivery_logs VALUES (28, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWVfNURKQTRJVG5TRXVQaFRZSDFHTnctMw', 'e_5DJA4ITnSEuPhTYH1GNw.recvd-canary-6df88f9d84-wq4c5-1-6A76C383-F.3', 1786168200, '2026-08-08 10:54:42.249729+00');
INSERT INTO public.email_delivery_logs VALUES (29, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWNSOG5vWjJIU2ZXYzUwSnpxVzdybFEtNA', 'cR8noZ2HSfWc50JzqW7rlQ.recvd-6d4864cb4-hglw4-1-6A76C64E-20.4', 1786168912, '2026-08-08 11:06:19.834217+00');
INSERT INTO public.email_delivery_logs VALUES (30, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWNSOG5vWjJIU2ZXYzUwSnpxVzdybFEtMw', 'cR8noZ2HSfWc50JzqW7rlQ.recvd-6d4864cb4-hglw4-1-6A76C64E-20.3', 1786168915, '2026-08-08 11:06:35.793428+00');
INSERT INTO public.email_delivery_logs VALUES (31, 'thanhmila2005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS00czRRN2JnUVF4ZUpXNGxtSWRqRHVRLTA', '4s4Q7bgQQxeJW4lmIdjDuQ.recvd-68db557557-55vl4-1-6A781CC9-C.0', 1786256585, '2026-08-09 06:23:13.971064+00');
INSERT INTO public.email_delivery_logs VALUES (32, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LTRzNFE3YmdRUXhlSlc0bG1JZGpEdVEtMA', '4s4Q7bgQQxeJW4lmIdjDuQ.recvd-68db557557-55vl4-1-6A781CC9-C.0', 1786256590, '2026-08-09 06:23:23.636232+00');
INSERT INTO public.email_delivery_logs VALUES (33, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWFXQkFMZDZvUzZTM25PZmdvTW5QSmctMA', 'aWBALd6oS6S3nOfgoMnPJg.recvd-85bbc79758-68sdx-1-6A781D3A-D.0', 1786256701, '2026-08-09 06:25:06.366891+00');
INSERT INTO public.email_delivery_logs VALUES (34, 'vntvlogs@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1hV0JBTGQ2b1M2UzNuT2Znb01uUEpnLTA', 'aWBALd6oS6S3nOfgoMnPJg.recvd-85bbc79758-68sdx-1-6A781D3A-D.0', 1786256698, '2026-08-09 06:25:06.368252+00');
INSERT INTO public.email_delivery_logs VALUES (35, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LXlRWmRzV1ZqVHg2Mm5FMFhRNTZvYlEtMA', 'yQZdsWVjTx62nE0XQ56obQ.recvd-68db557557-ggfdm-1-6A781DBF-4.0', 1786256834, '2026-08-09 06:27:22.785762+00');
INSERT INTO public.email_delivery_logs VALUES (36, 'thanhmila2005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS15UVpkc1dWalR4NjJuRTBYUTU2b2JRLTA', 'yQZdsWVjTx62nE0XQ56obQ.recvd-68db557557-ggfdm-1-6A781DBF-4.0', 1786256831, '2026-08-09 06:27:22.788272+00');
INSERT INTO public.email_delivery_logs VALUES (37, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LVVaRlNNMXdkUkJHeXd1S080eE1BelEtMA', 'UZFSM1wdRBGywuKO4xMAzQ.recvd-6d4864cb4-ntxrn-1-6A781E2A-28.0', 1786256941, '2026-08-09 06:29:19.856016+00');
INSERT INTO public.email_delivery_logs VALUES (38, 'vntvlogs@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1VWkZTTTF3ZFJCR3l3dUtPNHhNQXpRLTA', 'UZFSM1wdRBGywuKO4xMAzQ.recvd-6d4864cb4-ntxrn-1-6A781E2A-28.0', 1786256938, '2026-08-09 06:29:19.858155+00');
INSERT INTO public.email_delivery_logs VALUES (39, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LUVkM1Z3LUx3UjJLY0JoYjNocXZjeGctMA', 'Ed3Vw-LwR2KcBhb3hqvcxg.recvd-546cc58b87-wbn8t-1-6A781E65-E.0', 1786257000, '2026-08-09 06:30:15.555117+00');
INSERT INTO public.email_delivery_logs VALUES (40, 'thanhmila2005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1FZDNWdy1Md1IyS2NCaGIzaHF2Y3hnLTA', 'Ed3Vw-LwR2KcBhb3hqvcxg.recvd-546cc58b87-wbn8t-1-6A781E65-E.0', 1786256997, '2026-08-09 06:30:15.55646+00');
INSERT INTO public.email_delivery_logs VALUES (41, 'lucfrsever3@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWpHbWxXelM0VFAyQnhYalIyY1k5cGctMA', 'jGmlWzS4TP2BxXjR2cY9pg.recvd-85bbc79758-lm8n8-1-6A781EE2-28.0', 1786257125, '2026-08-09 06:32:13.345013+00');
INSERT INTO public.email_delivery_logs VALUES (42, 'lucfrsever3@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1qR21sV3pTNFRQMkJ4WGpSMmNZOXBnLTA', 'jGmlWzS4TP2BxXjR2cY9pg.recvd-85bbc79758-lm8n8-1-6A781EE2-28.0', 1786257122, '2026-08-09 06:32:13.34656+00');
INSERT INTO public.email_delivery_logs VALUES (43, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LS1PaEpYWHZTUXlTVm5kOS15SmxjYnctMA', '-OhJXXvSQySVnd9-yJlcbw.recvd-canary-6b74d45495-6bfr2-1-6A78217C-2.0', 1786257792, '2026-08-09 06:43:20.812085+00');
INSERT INTO public.email_delivery_logs VALUES (44, 'thanhmila2005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS0tT2hKWFh2U1F5U1ZuZDkteUpsY2J3LTA', '-OhJXXvSQySVnd9-yJlcbw.recvd-canary-6b74d45495-6bfr2-1-6A78217C-2.0', 1786257788, '2026-08-09 06:43:20.81466+00');
INSERT INTO public.email_delivery_logs VALUES (45, 'nnhut422@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LUpoUWkwbVVqVFcycnFMelBzUEk1d2ctMA', 'JhQi0mUjTW2rqLzPsPI5wg.recvd-546cc58b87-dxhz7-1-6A782499-14.0', 1786258590, '2026-08-09 06:56:43.184223+00');
INSERT INTO public.email_delivery_logs VALUES (46, 'nnhut422@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1KaFFpMG1ValRXMnJxTHpQc1BJNXdnLTA', 'JhQi0mUjTW2rqLzPsPI5wg.recvd-546cc58b87-dxhz7-1-6A782499-14.0', 1786258585, '2026-08-09 06:56:43.186867+00');
INSERT INTO public.email_delivery_logs VALUES (47, 'bimdiendie@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtNQ', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.5', 1786258665, '2026-08-09 06:57:48.859255+00');
INSERT INTO public.email_delivery_logs VALUES (48, 'bimdiendie@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTU', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.5', 1786258664, '2026-08-09 06:57:48.860679+00');
INSERT INTO public.email_delivery_logs VALUES (49, 'quang24101977@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTIw', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.20', 1786258664, '2026-08-09 06:57:49.291252+00');
INSERT INTO public.email_delivery_logs VALUES (50, 'lethivananh.94tcv@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMg', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.2', 1786258665, '2026-08-09 06:57:49.421033+00');
INSERT INTO public.email_delivery_logs VALUES (51, 'phamanh20102005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTI0', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.24', 1786258664, '2026-08-09 06:57:49.422222+00');
INSERT INTO public.email_delivery_logs VALUES (52, 'lethivananh.94tcv@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTI', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.2', 1786258664, '2026-08-09 06:57:49.423059+00');
INSERT INTO public.email_delivery_logs VALUES (53, 'minhnh0806@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTE1', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.15', 1786258664, '2026-08-09 06:57:50.907071+00');
INSERT INTO public.email_delivery_logs VALUES (54, 'nntoan261105@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMQ', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.1', 1786258665, '2026-08-09 06:57:51.085458+00');
INSERT INTO public.email_delivery_logs VALUES (55, 'nntoan261105@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTE', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.1', 1786258664, '2026-08-09 06:57:51.087455+00');
INSERT INTO public.email_delivery_logs VALUES (56, 'tranviet.hlu@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTE5', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.19', 1786258664, '2026-08-09 06:57:51.430083+00');
INSERT INTO public.email_delivery_logs VALUES (57, 'sont135792022@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTM', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.3', 1786258664, '2026-08-09 06:57:52.694592+00');
INSERT INTO public.email_delivery_logs VALUES (58, 'sanglantran0@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTI3', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.27', 1786258664, '2026-08-09 06:57:55.148651+00');
INSERT INTO public.email_delivery_logs VALUES (59, 'lucfrsever3@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtOQ', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.9', 1786258666, '2026-08-09 06:57:55.36877+00');
INSERT INTO public.email_delivery_logs VALUES (60, 'lucfrsever3@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTk', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.9', 1786258664, '2026-08-09 06:57:55.370135+00');
INSERT INTO public.email_delivery_logs VALUES (61, 'nl034993@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTg', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.8', 1786258664, '2026-08-09 06:57:55.852095+00');
INSERT INTO public.email_delivery_logs VALUES (62, 'bimdiendie2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtNA', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.4', 1786258666, '2026-08-09 06:57:56.321933+00');
INSERT INTO public.email_delivery_logs VALUES (63, 'hxhbang@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMzE', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.31', 1786258667, '2026-08-09 06:57:56.323122+00');
INSERT INTO public.email_delivery_logs VALUES (64, 'phamnyny78@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMzI', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.32', 1786258667, '2026-08-09 06:57:56.323919+00');
INSERT INTO public.email_delivery_logs VALUES (65, 'bimdiendie2005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTQ', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.4', 1786258664, '2026-08-09 06:57:56.324614+00');
INSERT INTO public.email_delivery_logs VALUES (66, 'hxhbang@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTMx', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.31', 1786258664, '2026-08-09 06:57:56.325156+00');
INSERT INTO public.email_delivery_logs VALUES (67, 'phamnyny78@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTMy', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.32', 1786258664, '2026-08-09 06:57:56.325718+00');
INSERT INTO public.email_delivery_logs VALUES (68, 'vntvlogs@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTQ', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.14', 1786258666, '2026-08-09 06:57:56.637433+00');
INSERT INTO public.email_delivery_logs VALUES (69, 'vntvlogs@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTE0', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.14', 1786258664, '2026-08-09 06:57:56.638576+00');
INSERT INTO public.email_delivery_logs VALUES (70, 'phamanh20102005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjQ', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.24', 1786258665, '2026-08-09 06:57:58.230863+00');
INSERT INTO public.email_delivery_logs VALUES (71, 'quang24101977@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjA', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.20', 1786258667, '2026-08-09 06:57:58.242246+00');
INSERT INTO public.email_delivery_logs VALUES (72, 'hothangtung1401@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTg', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.18', 1786258665, '2026-08-09 06:57:58.640798+00');
INSERT INTO public.email_delivery_logs VALUES (73, 'nvtdinh123@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjk', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.29', 1786258665, '2026-08-09 06:57:58.64205+00');
INSERT INTO public.email_delivery_logs VALUES (74, 'hothangtung1401@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTE4', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.18', 1786258664, '2026-08-09 06:57:58.642641+00');
INSERT INTO public.email_delivery_logs VALUES (75, 'nvtdinh123@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTI5', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.29', 1786258664, '2026-08-09 06:57:58.643205+00');
INSERT INTO public.email_delivery_logs VALUES (76, 'sangtq1403.05@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjY', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.26', 1786258667, '2026-08-09 06:57:59.216923+00');
INSERT INTO public.email_delivery_logs VALUES (77, 'sangtq1403.05@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTI2', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.26', 1786258664, '2026-08-09 06:57:59.217946+00');
INSERT INTO public.email_delivery_logs VALUES (78, 'n3tnw.shinigami2905@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTY', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.16', 1786258666, '2026-08-09 06:57:59.349134+00');
INSERT INTO public.email_delivery_logs VALUES (79, 'n3tnw.shinigami2905@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTE2', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.16', 1786258664, '2026-08-09 06:57:59.350154+00');
INSERT INTO public.email_delivery_logs VALUES (80, 'thanhtrung.nguyen.dev@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtNw', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.7', 1786258665, '2026-08-09 06:57:59.355522+00');
INSERT INTO public.email_delivery_logs VALUES (81, 'thanhtrung.nguyen.dev@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTc', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.7', 1786258664, '2026-08-09 06:57:59.356326+00');
INSERT INTO public.email_delivery_logs VALUES (82, 'phamtri488@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTEx', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.11', 1786258664, '2026-08-09 06:57:59.356855+00');
INSERT INTO public.email_delivery_logs VALUES (83, 'biminbon3@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTc', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.17', 1786258667, '2026-08-09 06:58:00.068575+00');
INSERT INTO public.email_delivery_logs VALUES (84, 'biminbon3@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTE3', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.17', 1786258664, '2026-08-09 06:58:00.069682+00');
INSERT INTO public.email_delivery_logs VALUES (85, 'phiemhuan10@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjE', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.21', 1786258667, '2026-08-09 06:58:00.859929+00');
INSERT INTO public.email_delivery_logs VALUES (86, 'hyanhyonxia@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMA', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.0', 1786258664, '2026-08-09 06:58:00.86111+00');
INSERT INTO public.email_delivery_logs VALUES (87, 'hoangchanelqbvn@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTA', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.10', 1786258665, '2026-08-09 06:58:00.861827+00');
INSERT INTO public.email_delivery_logs VALUES (88, 'phiemhuan10@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTIx', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.21', 1786258664, '2026-08-09 06:58:00.862426+00');
INSERT INTO public.email_delivery_logs VALUES (89, 'hyanhyonxia@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTA', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.0', 1786258664, '2026-08-09 06:58:00.862987+00');
INSERT INTO public.email_delivery_logs VALUES (90, 'hoangchanelqbvn@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTEw', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.10', 1786258664, '2026-08-09 06:58:00.863618+00');
INSERT INTO public.email_delivery_logs VALUES (91, 'dgkkienkji@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTI', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.12', 1786258667, '2026-08-09 06:58:00.973697+00');
INSERT INTO public.email_delivery_logs VALUES (92, 'minhnh0806@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTU', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.15', 1786258666, '2026-08-09 06:58:00.974756+00');
INSERT INTO public.email_delivery_logs VALUES (93, 'dgkkienkji@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTEy', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.12', 1786258664, '2026-08-09 06:58:00.975395+00');
INSERT INTO public.email_delivery_logs VALUES (94, 'thanhmila2005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTM', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.13', 1786258665, '2026-08-09 06:58:01.160138+00');
INSERT INTO public.email_delivery_logs VALUES (95, 'thanhmila2005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTEz', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.13', 1786258664, '2026-08-09 06:58:01.161379+00');
INSERT INTO public.email_delivery_logs VALUES (96, 'nguyenlinh21032005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtNg', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.6', 1786258666, '2026-08-09 06:58:01.23416+00');
INSERT INTO public.email_delivery_logs VALUES (97, 'nguyenlinh21032005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTY', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.6', 1786258664, '2026-08-09 06:58:01.235259+00');
INSERT INTO public.email_delivery_logs VALUES (98, 'annpde170426@fpt.edu.vn', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMzA', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.30', 1786258665, '2026-08-09 06:58:01.245825+00');
INSERT INTO public.email_delivery_logs VALUES (99, 'tranviet.hlu@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTk', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.19', 1786258667, '2026-08-09 06:58:01.246912+00');
INSERT INTO public.email_delivery_logs VALUES (100, 'annpde170426@fpt.edu.vn', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTMw', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.30', 1786258664, '2026-08-09 06:58:01.247586+00');
INSERT INTO public.email_delivery_logs VALUES (101, 'duyphuongg2410@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMzM', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.33', 1786258668, '2026-08-09 06:58:01.4186+00');
INSERT INTO public.email_delivery_logs VALUES (102, 'duyphuongg2410@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTMz', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.33', 1786258664, '2026-08-09 06:58:01.420755+00');
INSERT INTO public.email_delivery_logs VALUES (103, 'leson12072005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTIy', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.22', 1786258664, '2026-08-09 06:58:02.186395+00');
INSERT INTO public.email_delivery_logs VALUES (104, 'geminiht2285@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTIz', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.23', 1786258664, '2026-08-09 06:58:03.38953+00');
INSERT INTO public.email_delivery_logs VALUES (105, 'nl034993@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtOA', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.8', 1786258666, '2026-08-09 06:58:04.465089+00');
INSERT INTO public.email_delivery_logs VALUES (106, 'nguyenhoangtrong.10052005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTAtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjU', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.25', 1786258665, '2026-08-09 06:58:04.679841+00');
INSERT INTO public.email_delivery_logs VALUES (107, 'nguyenhoangtrong.10052005@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTI1', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.25', 1786258664, '2026-08-09 06:58:04.681257+00');
INSERT INTO public.email_delivery_logs VALUES (108, 'ducktest87@gmail.com', 'processed', NULL, 'cHJvY2Vzc2VkLTExMjIwNTEwNS1pQWpfTVRrV1JxeXgtRHI0S2JsSTJRLTI4', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.28', 1786258664, '2026-08-09 06:58:04.682369+00');
INSERT INTO public.email_delivery_logs VALUES (109, 'phamtri488@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTEtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMTE', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.11', 1786258675, '2026-08-09 06:58:08.772501+00');
INSERT INTO public.email_delivery_logs VALUES (110, 'geminiht2285@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTEtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjM', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.23', 1786258674, '2026-08-09 06:58:13.639604+00');
INSERT INTO public.email_delivery_logs VALUES (111, 'leson12072005@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTEtMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjI', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.22', 1786258696, '2026-08-09 06:58:32.727861+00');
INSERT INTO public.email_delivery_logs VALUES (112, 'sont135792022@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTItMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMw', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.3', 1786258713, '2026-08-09 06:58:43.014634+00');
INSERT INTO public.email_delivery_logs VALUES (113, 'ducktest87@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTItMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjg', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.28', 1786258708, '2026-08-09 06:58:45.546044+00');
INSERT INTO public.email_delivery_logs VALUES (114, 'sanglantran0@gmail.com', 'delivered', NULL, 'ZGVsaXZlcmVkLTItMTEyMjA1MTA1LWlBal9NVGtXUnF5eC1EcjRLYmxJMlEtMjc', 'iAj_MTkWRqyx-Dr4KblI2Q.recvd-85bbc79758-jrp75-1-6A7824E8-6.27', 1786258729, '2026-08-09 06:59:05.049828+00');


--
-- TOC entry 4291 (class 0 OID 16834)
-- Dependencies: 239
-- Data for Name: enrollments; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4352 (class 0 OID 17706)
-- Dependencies: 300
-- Data for Name: failed_email_queues; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4293 (class 0 OID 16840)
-- Dependencies: 241
-- Data for Name: invalidated_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.invalidated_tokens VALUES (1, 'eabf7728-ce9e-4922-8c1d-e50307ef54e4', '2026-06-13 17:22:33+00', '2026-06-13 17:12:38.616944+00');
INSERT INTO public.invalidated_tokens VALUES (2, 'e18d661e-504e-43d6-b5d1-d86c6a1f40f2', '2026-06-13 17:22:44+00', '2026-06-13 17:13:02.854054+00');
INSERT INTO public.invalidated_tokens VALUES (3, '4b341f34-a02e-44da-89fa-4eed52384bce', '2026-06-16 12:58:44+00', '2026-06-16 12:32:22.203827+00');
INSERT INTO public.invalidated_tokens VALUES (4, 'ca8cfb22-08bb-4cb3-9b89-c62497019998', '2026-06-16 16:10:54+00', '2026-06-16 16:01:25.708286+00');
INSERT INTO public.invalidated_tokens VALUES (5, '0c0f8804-20b7-41cc-9ab6-1d14edbe5a52', '2026-06-16 16:30:54+00', '2026-06-16 16:01:25.709695+00');
INSERT INTO public.invalidated_tokens VALUES (6, '69d79fc4-940c-4f60-89b8-0f6150c009a6', '2026-06-16 16:21:31+00', '2026-06-16 16:01:45.329344+00');
INSERT INTO public.invalidated_tokens VALUES (7, '1539102b-e72e-4f5c-9b86-2a419d4f961c', '2026-06-16 16:41:31+00', '2026-06-16 16:01:45.33106+00');
INSERT INTO public.invalidated_tokens VALUES (8, 'e017fcea-e808-4a42-96c3-8413ba30c674', '2026-06-16 16:41:53+00', '2026-06-16 16:25:53.16211+00');
INSERT INTO public.invalidated_tokens VALUES (9, 'c8c07b46-62e7-49c1-a4f4-7ccd98390b44', '2026-06-16 17:05:53+00', '2026-06-16 16:46:07.644294+00');
INSERT INTO public.invalidated_tokens VALUES (10, '320540d8-1946-47af-84a3-8ab6a5edd2f5', '2026-06-16 17:26:07+00', '2026-06-16 17:06:07.785656+00');
INSERT INTO public.invalidated_tokens VALUES (11, '3ef2f8da-b935-404f-935c-1266b6f9eb46', '2026-06-16 17:46:07+00', '2026-06-16 17:28:45.321589+00');
INSERT INTO public.invalidated_tokens VALUES (12, 'a339d6c4-4c06-49c0-b05a-abbc4f06b7ec', '2026-06-16 17:48:45+00', '2026-06-16 17:28:47.488681+00');
INSERT INTO public.invalidated_tokens VALUES (13, 'aba08bcd-fb41-403e-a74d-7eddb4aa64bb', '2026-06-16 18:08:45+00', '2026-06-16 17:28:47.491237+00');
INSERT INTO public.invalidated_tokens VALUES (14, '8a36ec52-b0f8-40e6-bdae-320c3227a8f2', '2026-06-16 18:08:55+00', '2026-06-16 18:02:22.032566+00');
INSERT INTO public.invalidated_tokens VALUES (15, 'c762bd55-5acd-42a1-b47d-a3b59c2de1fb', '2026-06-16 18:42:22+00', '2026-06-16 18:23:03.669974+00');
INSERT INTO public.invalidated_tokens VALUES (16, '19a6872f-351a-44e0-bee9-71c1b75b157d', '2026-06-16 19:03:03+00', '2026-06-16 18:44:23.801859+00');
INSERT INTO public.invalidated_tokens VALUES (17, '9a4dad4c-2ad9-4e0c-9acd-e7c1e5781245', '2026-06-16 19:24:23+00', '2026-06-16 19:05:57.3358+00');
INSERT INTO public.invalidated_tokens VALUES (18, '3241ad1d-31c3-4ba3-a8e5-5d6818e8fe18', '2026-06-16 19:25:57+00', '2026-06-16 19:14:00.188759+00');
INSERT INTO public.invalidated_tokens VALUES (19, 'be864705-603d-4d37-aeb2-434de51d4709', '2026-06-16 19:45:57+00', '2026-06-16 19:14:00.193114+00');
INSERT INTO public.invalidated_tokens VALUES (20, '117c01c0-73a7-4477-b583-08466d934d68', '2026-06-16 19:54:28+00', '2026-06-16 19:35:04.487066+00');
INSERT INTO public.invalidated_tokens VALUES (21, 'a1973a9e-acd6-476d-9ab4-bee95b591972', '2026-06-16 19:55:04+00', '2026-06-16 19:36:55.756571+00');
INSERT INTO public.invalidated_tokens VALUES (22, '38d757c8-5f65-4226-bacc-55212d94cdda', '2026-06-16 20:15:04+00', '2026-06-16 19:36:55.758044+00');
INSERT INTO public.invalidated_tokens VALUES (23, 'f648af3c-c60c-46b1-8ed3-90f6e44e9049', '2026-06-18 16:54:58+00', '2026-06-18 16:36:07.703405+00');
INSERT INTO public.invalidated_tokens VALUES (24, 'd78ee2ea-7380-41dd-8914-601064c77301', '2026-06-18 17:16:07+00', '2026-06-18 16:58:24.33985+00');
INSERT INTO public.invalidated_tokens VALUES (25, 'bc3cf868-85df-4777-b14d-0852a2ef4e0d', '2026-06-18 17:38:24+00', '2026-06-18 17:19:45.198096+00');
INSERT INTO public.invalidated_tokens VALUES (26, '11461594-4e2a-4048-b6f9-389f1c1ae9a4', '2026-06-18 17:59:45+00', '2026-06-18 17:40:08.112323+00');
INSERT INTO public.invalidated_tokens VALUES (27, '90b775df-3ede-49ec-a6c9-f7baabeac31b', '2026-06-18 18:20:08+00', '2026-06-18 18:01:13.772487+00');
INSERT INTO public.invalidated_tokens VALUES (28, 'a2f4f79c-9d42-4be2-bf0c-30b253a5bb9d', '2026-06-18 18:21:43+00', '2026-06-18 18:14:21.836143+00');
INSERT INTO public.invalidated_tokens VALUES (29, '1c5ca07f-9882-4288-bef0-fceb95f250a5', '2026-06-18 18:41:13+00', '2026-06-18 18:25:51.189586+00');
INSERT INTO public.invalidated_tokens VALUES (30, '1136f4ea-29a0-4cdf-b1fb-410707a1ae95', '2026-06-18 18:45:51+00', '2026-06-18 18:30:01.141083+00');
INSERT INTO public.invalidated_tokens VALUES (31, 'e96eba78-5330-4705-83fb-c09872999582', '2026-06-18 19:05:51+00', '2026-06-18 18:30:01.142058+00');
INSERT INTO public.invalidated_tokens VALUES (32, '61a96d61-adf7-42d9-ba53-63f4c1142979', '2026-06-18 19:10:04+00', '2026-06-18 18:50:53.067805+00');
INSERT INTO public.invalidated_tokens VALUES (33, '4a03dd0e-47c2-45c5-8c73-5dc40445c23c', '2026-06-18 22:33:46+00', '2026-06-18 22:26:00.532515+00');
INSERT INTO public.invalidated_tokens VALUES (34, 'fb29920e-b5d8-42d0-b289-f0074047299f', '2026-06-18 22:53:46+00', '2026-06-18 22:26:00.535775+00');
INSERT INTO public.invalidated_tokens VALUES (35, 'ecccb9ab-a534-4324-a619-71492c4bebd5', '2026-06-19 01:42:48+00', '2026-06-19 01:23:09.983385+00');
INSERT INTO public.invalidated_tokens VALUES (36, 'ad6e0f6c-d180-4cae-9b26-059281975638', '2026-06-19 02:03:09+00', '2026-06-19 01:43:18.244948+00');
INSERT INTO public.invalidated_tokens VALUES (37, '12edcfb9-e16b-4a1b-803b-985ffd019cc9', '2026-06-19 02:23:18+00', '2026-06-19 02:19:43.88785+00');
INSERT INTO public.invalidated_tokens VALUES (38, '0ad9af84-6d04-477b-bfaa-1fcd32a5c44c', '2026-06-20 08:27:04+00', '2026-06-20 08:13:15.676259+00');
INSERT INTO public.invalidated_tokens VALUES (39, 'c191419e-07a1-4d96-b018-f07f6ca1f8f2', '2026-06-20 08:33:15+00', '2026-06-20 08:28:14.804185+00');
INSERT INTO public.invalidated_tokens VALUES (40, '66ce5f8f-f553-4a05-bb5c-95fa7835e36d', '2026-06-20 08:53:15+00', '2026-06-20 08:28:14.805868+00');
INSERT INTO public.invalidated_tokens VALUES (41, '4645a827-00e3-40b7-9e5d-02e5343f6bb3', '2026-06-20 08:48:23+00', '2026-06-20 08:34:57.873698+00');
INSERT INTO public.invalidated_tokens VALUES (42, '3cbf6075-58ce-4203-a284-21dc548d8928', '2026-06-20 09:08:23+00', '2026-06-20 08:34:57.875286+00');
INSERT INTO public.invalidated_tokens VALUES (43, 'acc35fd5-7e64-4fea-a061-532482553ffc', '2026-06-20 18:38:48+00', '2026-06-20 18:19:47.064373+00');
INSERT INTO public.invalidated_tokens VALUES (44, '89f103ec-f94e-411d-a78f-44dad7f390b6', '2026-06-20 18:39:54+00', '2026-06-20 18:32:56.090927+00');
INSERT INTO public.invalidated_tokens VALUES (45, '85e6103d-ec59-42d7-834d-4fb14eb892e9', '2026-06-20 18:59:54+00', '2026-06-20 18:32:56.092589+00');
INSERT INTO public.invalidated_tokens VALUES (46, '09e78e0b-1c23-49cb-af95-29a656d3f2c8', '2026-06-20 18:52:59+00', '2026-06-20 18:36:24.211085+00');
INSERT INTO public.invalidated_tokens VALUES (47, '56c05a77-60c8-4536-9939-87d4d1e10e63', '2026-06-20 19:12:59+00', '2026-06-20 18:36:24.212045+00');
INSERT INTO public.invalidated_tokens VALUES (48, '712efcf5-e1f2-4a42-8945-eb307fcdf79e', '2026-06-20 18:56:25+00', '2026-06-20 18:37:24.250511+00');
INSERT INTO public.invalidated_tokens VALUES (49, '05b6d554-f64f-40f7-b0a2-86234152c128', '2026-06-20 19:16:25+00', '2026-06-20 18:37:24.25226+00');
INSERT INTO public.invalidated_tokens VALUES (50, 'f2c4868c-dd07-4640-a7c1-77c873fbcb74', '2026-06-20 18:57:25+00', '2026-06-20 18:37:41.101484+00');
INSERT INTO public.invalidated_tokens VALUES (51, 'a526d890-83d5-4199-a980-4ed550a60850', '2026-06-20 19:17:25+00', '2026-06-20 18:37:41.103383+00');
INSERT INTO public.invalidated_tokens VALUES (52, '55787348-c056-4627-9276-e21c25eda706', '2026-06-20 19:17:49+00', '2026-06-20 18:57:58.987466+00');
INSERT INTO public.invalidated_tokens VALUES (53, '96f977e1-7c9a-4cf1-96be-c221ffeebb30', '2026-06-20 19:17:58+00', '2026-06-20 18:58:01.465171+00');
INSERT INTO public.invalidated_tokens VALUES (54, 'c5e4927a-595a-47a9-987e-301c1a468364', '2026-06-20 19:37:59+00', '2026-06-20 18:58:01.466765+00');
INSERT INTO public.invalidated_tokens VALUES (55, 'cb9c06b3-3a93-4381-9fa9-94003c52a75b', '2026-06-20 19:18:08+00', '2026-06-20 19:00:43.660894+00');
INSERT INTO public.invalidated_tokens VALUES (56, '43464e5e-9cce-46d8-954d-1cae8e05f1c6', '2026-06-20 19:38:08+00', '2026-06-20 19:00:43.662316+00');
INSERT INTO public.invalidated_tokens VALUES (57, '051efdf7-a516-465a-afc1-3fb8a2e96080', '2026-06-20 19:20:50+00', '2026-06-20 19:01:17.144975+00');
INSERT INTO public.invalidated_tokens VALUES (58, '26cbbbab-1d19-4913-9062-621ff0d8822b', '2026-06-20 19:40:50+00', '2026-06-20 19:01:17.146802+00');
INSERT INTO public.invalidated_tokens VALUES (59, '95cbd5ed-ece9-4279-b501-d7dc057892ca', '2026-06-20 20:07:43+00', '2026-06-20 19:52:51.298183+00');
INSERT INTO public.invalidated_tokens VALUES (60, '2ca21e8f-b903-459f-a103-ff7c2034e311', '2026-06-20 20:27:43+00', '2026-06-20 19:52:51.301647+00');
INSERT INTO public.invalidated_tokens VALUES (61, '96413374-3c14-4216-80e1-387452c9af96', '2026-06-20 20:32:57+00', '2026-06-20 20:17:12.438509+00');
INSERT INTO public.invalidated_tokens VALUES (62, 'fd5fa51b-47c1-44d9-ac71-bef5a374a477', '2026-06-20 20:57:12+00', '2026-06-20 20:37:30.868277+00');
INSERT INTO public.invalidated_tokens VALUES (63, '51263419-1215-4c13-b787-3541175e2dbc', '2026-06-20 21:17:30+00', '2026-06-20 20:58:04.273183+00');
INSERT INTO public.invalidated_tokens VALUES (64, '180c6b31-94a0-4226-98fa-c4f2e0e7f8c1', '2026-06-20 21:18:04+00', '2026-06-20 21:02:10.909665+00');
INSERT INTO public.invalidated_tokens VALUES (65, 'b47984b3-9795-41cd-86db-fc005a62d633', '2026-06-20 21:38:04+00', '2026-06-20 21:02:10.911151+00');
INSERT INTO public.invalidated_tokens VALUES (66, '6a119188-4cad-4f5b-9e85-c40846b54d97', '2026-06-21 09:06:13+00', '2026-06-21 08:58:02.784953+00');
INSERT INTO public.invalidated_tokens VALUES (67, 'a57295db-7fbf-4a2d-aea0-3cd1edf83ec8', '2026-06-21 10:17:29+00', '2026-06-21 10:00:40.373343+00');
INSERT INTO public.invalidated_tokens VALUES (68, '77523669-c38e-42dd-84ba-4c9ccf2e842c', '2026-06-21 10:37:29+00', '2026-06-21 10:00:40.375845+00');
INSERT INTO public.invalidated_tokens VALUES (69, 'a93d3d96-f122-483a-b55e-c2f12f3c53f4', '2026-06-21 10:40:45+00', '2026-06-21 10:23:05.989072+00');
INSERT INTO public.invalidated_tokens VALUES (70, '8b8b48ba-173f-4597-bea8-c9121c05692e', '2026-06-21 10:43:05+00', '2026-06-21 10:42:46.749776+00');
INSERT INTO public.invalidated_tokens VALUES (71, 'bec4c672-0423-4e26-9492-79dd4d3e507f', '2026-06-21 11:03:06+00', '2026-06-21 10:42:46.753581+00');
INSERT INTO public.invalidated_tokens VALUES (72, '5530ad01-26a3-4dfa-bef9-d6f4aa36a14c', '2026-06-21 11:02:57+00', '2026-06-21 10:51:13.260649+00');
INSERT INTO public.invalidated_tokens VALUES (73, '58466552-b5c3-479a-b941-b427db7d7162', '2026-06-21 11:22:57+00', '2026-06-21 10:51:13.26235+00');
INSERT INTO public.invalidated_tokens VALUES (74, '0b15f820-ae48-455f-8bda-d3ec9aa0b53b', '2026-06-21 11:12:35+00', '2026-06-21 10:53:22.720247+00');
INSERT INTO public.invalidated_tokens VALUES (75, '3fdb371f-9485-4a3f-bed4-70ef8a5e9a77', '2026-06-21 11:32:35+00', '2026-06-21 10:53:22.722669+00');
INSERT INTO public.invalidated_tokens VALUES (76, 'b4307574-5f94-4760-9a73-c1cff48f11bd', '2026-06-24 13:37:18+00', '2026-06-23 13:37:21.491771+00');
INSERT INTO public.invalidated_tokens VALUES (77, '4fd1ad1f-ab09-4ab2-8f2e-28aa59485d94', '2026-06-24 13:37:19+00', '2026-06-23 13:37:21.511562+00');
INSERT INTO public.invalidated_tokens VALUES (78, '92ad249b-dfdc-4c22-8d66-3a5c5980112c', '2026-06-24 13:37:25+00', '2026-06-24 02:57:47.282873+00');
INSERT INTO public.invalidated_tokens VALUES (79, '51f2338f-0ea5-440e-bcc2-7eda55119e1c', '2026-06-24 13:37:25+00', '2026-06-24 02:57:47.297767+00');
INSERT INTO public.invalidated_tokens VALUES (80, 'db425df1-45d0-4671-8a61-a264ce28c298', '2026-06-25 02:57:49+00', '2026-06-24 02:58:09.776919+00');
INSERT INTO public.invalidated_tokens VALUES (81, '02c19acf-14b0-47d0-8287-2a9a3001aa16', '2026-06-25 02:58:16+00', '2026-06-24 03:22:17.913367+00');
INSERT INTO public.invalidated_tokens VALUES (82, 'f684d5df-f44d-4f4a-83db-7fea53af7d3a', '2026-06-25 02:58:16+00', '2026-06-24 03:22:17.929381+00');
INSERT INTO public.invalidated_tokens VALUES (83, 'ff8f1f22-eb36-4d16-963f-4a76532acff9', '2026-06-25 03:22:23+00', '2026-06-24 03:24:00.248488+00');
INSERT INTO public.invalidated_tokens VALUES (84, '1fa9e471-d8f3-433a-8827-d1fa54e90be1', '2026-06-25 03:22:23+00', '2026-06-24 03:24:00.250494+00');
INSERT INTO public.invalidated_tokens VALUES (85, 'd435aa57-db49-4dbd-b4f1-08f8fe6c85f1', '2026-06-25 03:24:03+00', '2026-06-24 04:55:10.28591+00');
INSERT INTO public.invalidated_tokens VALUES (86, '0a383b6f-b1c3-443c-ad3c-967bfa8fd324', '2026-06-25 03:24:03+00', '2026-06-24 04:55:10.304165+00');
INSERT INTO public.invalidated_tokens VALUES (87, '077d2ff6-488f-4634-a630-180ab63a584f', '2026-06-25 05:02:46+00', '2026-06-24 05:03:05.59409+00');
INSERT INTO public.invalidated_tokens VALUES (88, '0e4fdead-3ae9-4f5c-91cf-7a9f06074e8a', '2026-06-25 05:02:46+00', '2026-06-24 05:03:05.596837+00');
INSERT INTO public.invalidated_tokens VALUES (89, 'da955c9c-9f77-480a-b08e-ef956531fa6b', '2026-06-25 05:03:09+00', '2026-06-24 05:03:12.277264+00');
INSERT INTO public.invalidated_tokens VALUES (90, 'adb5d1ed-79e0-4ac1-857e-d3aad7e0aca6', '2026-06-25 05:03:09+00', '2026-06-24 05:03:12.281531+00');
INSERT INTO public.invalidated_tokens VALUES (91, '4a1335d0-f7a5-4e2f-a461-c5b8dd6492f7', '2026-06-25 05:03:16+00', '2026-06-24 05:03:41.455175+00');
INSERT INTO public.invalidated_tokens VALUES (92, 'e80b5e0b-028e-40ed-a500-919538056d5c', '2026-06-25 05:03:16+00', '2026-06-24 05:03:41.45922+00');
INSERT INTO public.invalidated_tokens VALUES (93, 'a5c32971-510f-49c7-b177-f8c1701275af', '2026-06-25 05:12:25+00', '2026-06-24 06:54:21.307418+00');
INSERT INTO public.invalidated_tokens VALUES (94, '2a692ebd-8266-4b39-80da-658f69e4a1fb', '2026-06-25 05:12:25+00', '2026-06-24 06:54:21.322459+00');
INSERT INTO public.invalidated_tokens VALUES (95, '9831685c-c1d8-4337-8cd1-227d003c1c85', '2026-06-25 06:54:27+00', '2026-06-24 06:55:24.23452+00');
INSERT INTO public.invalidated_tokens VALUES (96, '7a7d67d4-4929-4938-aa36-4c09939c4404', '2026-06-25 06:54:27+00', '2026-06-24 06:55:24.251629+00');
INSERT INTO public.invalidated_tokens VALUES (97, '1568a319-411b-4f1a-a85a-4978ce678efc', '2026-07-30 10:56:03+00', '2026-07-23 11:11:47.065101+00');
INSERT INTO public.invalidated_tokens VALUES (98, 'e6102554-0ec0-4f05-84d5-245a6cb0b18a', '2026-07-30 11:11:47+00', '2026-07-23 11:27:50.222916+00');
INSERT INTO public.invalidated_tokens VALUES (99, 'c6bb0336-d4ca-4b58-9b02-ee60ced2e054', '2026-07-23 11:42:50+00', '2026-07-23 11:27:50.465973+00');
INSERT INTO public.invalidated_tokens VALUES (100, '961402b2-8809-4ebf-9637-f5f2a447c0e1', '2026-07-30 11:27:50+00', '2026-07-23 11:27:50.468007+00');
INSERT INTO public.invalidated_tokens VALUES (101, 'eacf9622-77a6-4d70-a288-54af770bbe3b', '2026-07-30 11:27:56+00', '2026-07-23 11:50:51.092523+00');
INSERT INTO public.invalidated_tokens VALUES (102, 'fa8ae96c-f94a-4ee8-81ad-d474a283bc36', '2026-07-30 11:50:51+00', '2026-07-23 12:56:02.97932+00');
INSERT INTO public.invalidated_tokens VALUES (103, '8845d68d-afc3-498f-86c6-f23ea83d242d', '2026-07-30 12:56:03+00', '2026-07-24 03:25:21.193091+00');
INSERT INTO public.invalidated_tokens VALUES (104, '1e524c2d-745d-4cf5-8ecb-eeb0871d40ac', '2026-07-31 03:25:21+00', '2026-07-24 11:38:55.824221+00');
INSERT INTO public.invalidated_tokens VALUES (105, '2f9dc86d-c4aa-4b37-b3cb-87f9f68f3d95', '2026-07-31 11:38:55+00', '2026-07-24 16:42:12.901665+00');
INSERT INTO public.invalidated_tokens VALUES (106, '4a1a4a64-0b1c-43da-aa52-ee5dd8116089', '2026-07-31 19:34:55+00', '2026-07-25 01:30:15.017766+00');
INSERT INTO public.invalidated_tokens VALUES (107, 'd95c010d-61a7-4963-b16f-87ab1b54d61e', '2026-07-31 18:01:00+00', '2026-07-25 02:12:50.555778+00');
INSERT INTO public.invalidated_tokens VALUES (108, '09033e7f-1619-447c-9c01-1053ad44d19d', '2026-07-31 18:01:47+00', '2026-07-25 03:28:24.102467+00');
INSERT INTO public.invalidated_tokens VALUES (109, '6c0120bb-65c6-4fb8-9ce9-bf6fd30a6d76', '2026-08-01 01:30:15+00', '2026-07-25 06:04:00.249645+00');
INSERT INTO public.invalidated_tokens VALUES (110, '4ea5e0cb-7482-425d-a518-28eb310e5a3d', '2026-08-01 07:14:37+00', '2026-07-25 12:02:55.754888+00');
INSERT INTO public.invalidated_tokens VALUES (111, 'd51a9579-7145-4a24-941f-25d1d383e3b0', '2026-08-01 03:28:24+00', '2026-07-25 12:33:34.131834+00');
INSERT INTO public.invalidated_tokens VALUES (112, '63c9a324-44fc-4956-8a9f-77d6192d7e43', '2026-08-01 12:02:55+00', '2026-07-25 12:34:30.314182+00');
INSERT INTO public.invalidated_tokens VALUES (113, '744213fd-88a0-4597-bf76-757ba132a75c', '2026-08-01 12:34:30+00', '2026-07-25 12:55:42.104995+00');
INSERT INTO public.invalidated_tokens VALUES (114, 'ab285ce4-93f3-4995-8235-37b19b890b58', '2026-07-31 18:00:15+00', '2026-07-25 14:20:59.788694+00');
INSERT INTO public.invalidated_tokens VALUES (115, 'd34f3236-daae-48fe-8c75-a2f28ed54730', '2026-08-01 02:03:48+00', '2026-07-25 14:24:05.355805+00');
INSERT INTO public.invalidated_tokens VALUES (116, '1af7cb4a-54a7-43ab-a42d-c570122fb59e', '2026-07-31 16:42:12+00', '2026-07-25 17:13:46.010971+00');
INSERT INTO public.invalidated_tokens VALUES (117, 'a96bbd1c-c525-435c-94cc-65a8444d48bf', '2026-08-01 17:13:46+00', '2026-07-25 17:47:08.41779+00');
INSERT INTO public.invalidated_tokens VALUES (118, 'a578014b-9277-478e-96b5-49c397ce0509', '2026-08-01 18:47:17+00', '2026-07-25 19:19:24.73967+00');
INSERT INTO public.invalidated_tokens VALUES (119, '6de7859d-cc15-4681-8815-a89a3dbbb549', '2026-08-01 17:47:08+00', '2026-07-25 20:28:45.880338+00');
INSERT INTO public.invalidated_tokens VALUES (120, 'c6365678-e1cb-42a0-8bc9-9460adbddf3f', '2026-08-01 14:24:05+00', '2026-07-26 02:10:25.594528+00');
INSERT INTO public.invalidated_tokens VALUES (121, 'ab3109c7-7ba8-44dc-b18d-a7386710a6d4', '2026-08-01 06:04:00+00', '2026-07-26 06:10:06.379802+00');
INSERT INTO public.invalidated_tokens VALUES (122, 'b059112c-e910-47d9-8b36-b9a2e49311ba', '2026-08-01 20:28:45+00', '2026-07-26 14:33:43.310815+00');
INSERT INTO public.invalidated_tokens VALUES (123, '648450f7-2ba7-490e-8ea1-444e5a2262f4', '2026-08-02 14:33:43+00', '2026-07-26 15:00:58.608333+00');
INSERT INTO public.invalidated_tokens VALUES (124, 'a0699f37-24e8-464f-89de-892eedfc6880', '2026-08-02 06:10:06+00', '2026-07-26 15:11:32.892228+00');
INSERT INTO public.invalidated_tokens VALUES (125, 'b8b7d73c-93ed-4992-ad28-95f737cab3e0', '2026-08-02 15:00:58+00', '2026-07-26 15:30:09.86434+00');
INSERT INTO public.invalidated_tokens VALUES (126, '3449b1c5-40df-48b5-86e9-05864ed99473', '2026-08-02 15:30:09+00', '2026-07-26 19:43:21.230895+00');
INSERT INTO public.invalidated_tokens VALUES (127, 'a5f85177-a551-4b19-a63c-7ab8901768a5', '2026-08-02 15:11:32+00', '2026-07-27 01:09:56.655631+00');
INSERT INTO public.invalidated_tokens VALUES (128, '9167ae95-d491-47e0-b627-3a9e9912d962', '2026-08-02 14:07:06+00', '2026-07-27 08:29:58.196713+00');
INSERT INTO public.invalidated_tokens VALUES (129, '34ac8125-d018-47fa-9b27-883efaefea83', '2026-08-03 08:29:58+00', '2026-07-27 09:30:38.199489+00');
INSERT INTO public.invalidated_tokens VALUES (130, '32df85f6-aa9e-4c3b-b88a-b87782791da1', '2026-08-02 19:43:21+00', '2026-07-27 10:22:53.868641+00');
INSERT INTO public.invalidated_tokens VALUES (131, 'abd0b3a3-a110-4c3c-883a-6501d7f66854', '2026-08-02 15:05:40+00', '2026-07-27 10:30:15.113451+00');
INSERT INTO public.invalidated_tokens VALUES (132, '24e0da1c-a3a9-440c-ae39-67496ab5ed89', '2026-08-03 10:22:53+00', '2026-07-27 11:04:30.989539+00');
INSERT INTO public.invalidated_tokens VALUES (133, 'd4c2c5f1-5c5b-4200-afd4-cdf3de42fe01', '2026-07-27 11:19:31+00', '2026-07-27 11:06:33.425497+00');
INSERT INTO public.invalidated_tokens VALUES (134, '3ca0cd88-8924-4657-a0dd-c82b12ae2774', '2026-08-03 11:04:31+00', '2026-07-27 11:06:33.465302+00');
INSERT INTO public.invalidated_tokens VALUES (135, '0fc6cda0-059e-41eb-ae63-9e66c666f72d', '2026-08-03 11:06:41+00', '2026-07-27 11:28:15.949237+00');
INSERT INTO public.invalidated_tokens VALUES (136, 'ea7c64c5-0505-4660-bda9-3450efb1ee52', '2026-07-27 11:43:16+00', '2026-07-27 11:29:07.018326+00');
INSERT INTO public.invalidated_tokens VALUES (137, '6168cdb8-7c57-4c0d-9ed6-63c569906543', '2026-08-03 11:28:16+00', '2026-07-27 11:29:07.020473+00');
INSERT INTO public.invalidated_tokens VALUES (138, 'be32c0e7-ef4f-45f7-bddf-939ab5faca14', '2026-08-03 11:29:13+00', '2026-07-27 11:55:15.117237+00');
INSERT INTO public.invalidated_tokens VALUES (139, '001e6c6c-a126-4a21-907c-17b9516befd2', '2026-07-27 12:10:15+00', '2026-07-27 12:05:45.016556+00');
INSERT INTO public.invalidated_tokens VALUES (140, 'de330b2c-9e0c-492e-bf2c-764dfca51e99', '2026-08-03 11:55:15+00', '2026-07-27 12:05:45.055874+00');
INSERT INTO public.invalidated_tokens VALUES (141, 'fc9a9a83-670d-407a-83f3-4b74eddd24eb', '2026-08-03 01:09:56+00', '2026-07-27 12:07:44.419646+00');
INSERT INTO public.invalidated_tokens VALUES (142, '63c432df-bccf-48a5-a235-b752c8621673', '2026-07-27 12:20:51+00', '2026-07-27 12:15:14.569637+00');
INSERT INTO public.invalidated_tokens VALUES (143, '27388b6a-eb4e-454f-ada0-db58b369b8c4', '2026-08-03 12:05:51+00', '2026-07-27 12:15:14.6172+00');
INSERT INTO public.invalidated_tokens VALUES (144, 'c395e7cd-f2f2-4ab3-a208-d89e8a585c8e', '2026-08-03 12:15:21+00', '2026-07-27 12:43:01.454748+00');
INSERT INTO public.invalidated_tokens VALUES (145, 'c5e05880-02b9-4c38-a0b2-810efe556afc', '2026-08-01 19:19:24+00', '2026-07-27 12:49:08.277895+00');
INSERT INTO public.invalidated_tokens VALUES (146, '9807cfbc-209e-4f85-8010-c99b7e278725', '2026-08-03 09:30:38+00', '2026-07-27 13:13:37.28526+00');
INSERT INTO public.invalidated_tokens VALUES (147, '190e6413-cd2e-4ba0-9347-c537c90c439b', '2026-08-03 13:13:37+00', '2026-07-27 13:37:22.541388+00');
INSERT INTO public.invalidated_tokens VALUES (148, 'f6edb6a1-35b8-4ace-a144-8bce1395e62d', '2026-08-01 11:15:55+00', '2026-07-27 15:25:44.380483+00');
INSERT INTO public.invalidated_tokens VALUES (149, 'ba552263-1501-4069-9722-c3ed4ac33677', '2026-08-03 12:43:01+00', '2026-07-27 18:39:17.42416+00');
INSERT INTO public.invalidated_tokens VALUES (150, '2fc75e49-123d-40e4-a08e-cb3dd8de72de', '2026-08-03 18:39:17+00', '2026-07-27 22:31:33.186937+00');
INSERT INTO public.invalidated_tokens VALUES (151, '7bd54a5d-eaf2-4acc-a8e5-9cb3d85d0070', '2026-08-03 22:31:33+00', '2026-07-27 23:48:46.12074+00');
INSERT INTO public.invalidated_tokens VALUES (152, '588e8aa8-424e-4bcc-a859-f612a9c5700f', '2026-08-03 12:07:44+00', '2026-07-28 01:53:12.250975+00');
INSERT INTO public.invalidated_tokens VALUES (153, '6a653c56-fe0b-4c7a-a174-b3f1ed8972b8', '2026-08-04 01:53:12+00', '2026-07-28 04:15:53.478444+00');
INSERT INTO public.invalidated_tokens VALUES (154, '36981006-d990-4a8b-a624-c95381bdd90b', '2026-08-03 10:30:15+00', '2026-07-28 06:59:22.54278+00');
INSERT INTO public.invalidated_tokens VALUES (155, '2867dfb8-aa27-4c4b-bb15-e50677b0a358', '2026-08-02 02:10:25+00', '2026-07-28 07:08:19.932889+00');
INSERT INTO public.invalidated_tokens VALUES (156, '1e5fde64-bf8d-40af-9d0f-699b6de6d832', '2026-08-04 06:59:22+00', '2026-07-28 07:25:53.712029+00');
INSERT INTO public.invalidated_tokens VALUES (157, '5a5ba8cc-05df-42af-9cf8-5a2d14214eb3', '2026-08-03 23:48:46+00', '2026-07-28 08:23:10.992512+00');
INSERT INTO public.invalidated_tokens VALUES (158, '622b3a85-f47d-4dfc-a8c8-047af56a387a', '2026-08-04 08:23:11+00', '2026-07-28 09:32:14.362148+00');
INSERT INTO public.invalidated_tokens VALUES (159, '526cda50-58ab-4824-b081-e86c7c332504', '2026-08-04 04:15:53+00', '2026-07-28 10:30:15.325311+00');
INSERT INTO public.invalidated_tokens VALUES (160, 'da2fdff5-8451-4af7-9faa-629e0133e5d1', '2026-08-04 09:32:14+00', '2026-07-28 12:56:06.363347+00');
INSERT INTO public.invalidated_tokens VALUES (161, '413c44c0-e8fc-4ee8-bbaf-9582dfe9eabc', '2026-08-04 07:26:46+00', '2026-07-28 16:35:00.732062+00');
INSERT INTO public.invalidated_tokens VALUES (162, '2a9e6887-7691-4321-afd6-1c46abe60671', '2026-08-01 14:20:59+00', '2026-07-28 17:02:26.244417+00');
INSERT INTO public.invalidated_tokens VALUES (163, '409c905e-d069-4ff0-940a-515125df7d31', '2026-08-01 02:12:50+00', '2026-07-28 17:17:49.733524+00');
INSERT INTO public.invalidated_tokens VALUES (164, '6c29d058-c9a6-47d1-b49e-f9fdd3f93744', '2026-08-04 17:02:26+00', '2026-07-28 17:53:04.103347+00');
INSERT INTO public.invalidated_tokens VALUES (165, 'c5958039-5b98-40a8-8af7-64bf0945b833', '2026-08-01 12:33:34+00', '2026-07-28 18:08:08.212224+00');
INSERT INTO public.invalidated_tokens VALUES (166, 'd0cbfb73-71e7-4464-85d4-bfc7acf04e47', '2026-08-04 12:56:06+00', '2026-07-28 22:32:51.389835+00');
INSERT INTO public.invalidated_tokens VALUES (167, 'e58af861-4e61-4abc-a4fc-3b8d0348213b', '2026-07-28 22:47:51+00', '2026-07-28 22:34:48.644847+00');
INSERT INTO public.invalidated_tokens VALUES (168, 'dcd43003-8347-453e-9e09-1de9386b1781', '2026-08-04 22:32:51+00', '2026-07-28 22:34:48.646578+00');
INSERT INTO public.invalidated_tokens VALUES (169, '31f7de3e-8c5a-4e12-a7f8-e9af71f41cda', '2026-07-28 22:49:58+00', '2026-07-28 22:39:14.972794+00');
INSERT INTO public.invalidated_tokens VALUES (170, '08bb10f2-e64c-4593-8f09-138314cacb75', '2026-08-04 22:34:58+00', '2026-07-28 22:39:14.974897+00');
INSERT INTO public.invalidated_tokens VALUES (171, '136ed799-7d4f-436b-bfa3-76d8aafd8dc1', '2026-08-04 22:39:19+00', '2026-07-28 23:02:34.802021+00');
INSERT INTO public.invalidated_tokens VALUES (172, 'c8705a6f-b4a6-47d2-b1de-679b42176f57', '2026-07-28 23:17:34+00', '2026-07-28 23:13:53.665617+00');
INSERT INTO public.invalidated_tokens VALUES (173, 'dd3a6b0a-7272-4709-93e6-2aa9bf5cbe3a', '2026-08-04 23:02:34+00', '2026-07-28 23:13:53.667789+00');
INSERT INTO public.invalidated_tokens VALUES (174, '3a3ec646-500d-4869-80b2-88b562e4eb3c', '2026-07-28 23:28:58+00', '2026-07-28 23:14:25.812289+00');
INSERT INTO public.invalidated_tokens VALUES (175, '539a5d7e-98cf-4b88-af65-1cca827df204', '2026-08-04 23:13:58+00', '2026-07-28 23:14:25.813904+00');
INSERT INTO public.invalidated_tokens VALUES (176, 'e59d8813-3bbe-47a1-8129-cc24450d66c5', '2026-08-04 23:14:31+00', '2026-07-29 00:08:52.669888+00');
INSERT INTO public.invalidated_tokens VALUES (177, '6982bcbc-269e-4c74-a1db-af1607fdc8d9', '2026-08-05 00:08:52+00', '2026-07-29 02:43:30.794996+00');
INSERT INTO public.invalidated_tokens VALUES (178, 'c781cbf4-3ec9-4347-b390-8bb3c15c82e3', '2026-08-04 17:53:04+00', '2026-07-29 03:14:56.241895+00');
INSERT INTO public.invalidated_tokens VALUES (179, 'bee985ba-b017-4708-beb9-2cfaa113e65e', '2026-08-04 07:25:53+00', '2026-07-29 03:56:53.623597+00');
INSERT INTO public.invalidated_tokens VALUES (180, 'dba00c5e-74f5-4093-a59b-27200a0f1e9d', '2026-08-04 17:12:33+00', '2026-07-29 04:10:26.257922+00');
INSERT INTO public.invalidated_tokens VALUES (181, '18c4bec9-27b7-4b05-bad9-9bbe264ec4a4', '2026-08-05 02:43:30+00', '2026-07-29 04:11:54.407418+00');
INSERT INTO public.invalidated_tokens VALUES (182, '92966efb-2b8d-4347-a135-3445935a3d40', '2026-08-05 04:19:27+00', '2026-07-29 05:06:11.322647+00');
INSERT INTO public.invalidated_tokens VALUES (183, 'f1046ac8-c8c2-4f3b-b9b5-2241bca39e7a', '2026-08-05 04:21:25+00', '2026-07-29 05:06:51.434002+00');
INSERT INTO public.invalidated_tokens VALUES (184, '5a84f8c3-023a-4c43-9861-7a28ab8c1ed0', '2026-07-29 05:33:04+00', '2026-07-29 05:18:44.794844+00');
INSERT INTO public.invalidated_tokens VALUES (185, 'a677c869-16f1-43ec-a100-9d8f139a6432', '2026-08-05 05:18:04+00', '2026-07-29 05:18:44.796772+00');
INSERT INTO public.invalidated_tokens VALUES (186, 'dc607325-3617-4339-a06c-a3539b13a2ef', '2026-08-05 05:06:51+00', '2026-07-29 05:42:11.842263+00');
INSERT INTO public.invalidated_tokens VALUES (187, '43e29b14-bb04-4fc0-a1fb-864c4ed4b70f', '2026-08-05 05:06:11+00', '2026-07-29 07:26:19.392528+00');
INSERT INTO public.invalidated_tokens VALUES (188, '799a7d72-7f5c-4739-9a54-43e604a358ac', '2026-08-05 04:11:54+00', '2026-07-29 07:26:30.459511+00');
INSERT INTO public.invalidated_tokens VALUES (189, 'b2ec13f9-f191-4c16-a8f7-b9077d3c2ee4', '2026-08-04 07:08:19+00', '2026-07-29 07:27:04.908436+00');
INSERT INTO public.invalidated_tokens VALUES (190, '1d1db48d-f78e-4889-b49f-bbd860ae3202', '2026-07-29 07:41:30+00', '2026-07-29 07:33:48.512535+00');
INSERT INTO public.invalidated_tokens VALUES (191, 'c7d3d813-55f4-4498-9f4c-830fd78a379a', '2026-08-05 07:26:30+00', '2026-07-29 07:33:48.515251+00');
INSERT INTO public.invalidated_tokens VALUES (192, 'c115e9cf-9a2c-4356-b9cc-5a03d314e1d8', '2026-07-29 07:48:51+00', '2026-07-29 07:34:06.219616+00');
INSERT INTO public.invalidated_tokens VALUES (193, 'a65b060e-8c66-43e4-8caa-d819c0932bc8', '2026-07-29 07:49:18+00', '2026-07-29 07:34:20.88749+00');
INSERT INTO public.invalidated_tokens VALUES (194, '39b05f49-d7ba-4962-91c4-8561795c362c', '2026-08-05 07:34:18+00', '2026-07-29 07:34:20.889123+00');
INSERT INTO public.invalidated_tokens VALUES (195, 'e4aa8d3c-123d-47e3-add4-107fef2d4e02', '2026-07-29 07:49:27+00', '2026-07-29 07:40:58.365945+00');
INSERT INTO public.invalidated_tokens VALUES (196, '1bc6f837-ff93-4bd4-b888-0676a39de7a5', '2026-08-05 07:34:27+00', '2026-07-29 07:40:58.367591+00');
INSERT INTO public.invalidated_tokens VALUES (197, 'eea4dcc6-62b4-43d0-8865-59aa3d3e26b7', '2026-07-29 07:56:04+00', '2026-07-29 07:41:20.851146+00');
INSERT INTO public.invalidated_tokens VALUES (198, '30a1085c-e6b7-42d2-b9da-8eeee1c214d1', '2026-08-05 04:59:05+00', '2026-07-29 07:47:52.640157+00');
INSERT INTO public.invalidated_tokens VALUES (199, '5a35e5c0-590d-4a94-82db-7f12a839ca81', '2026-08-05 03:32:29+00', '2026-07-29 07:52:01.126894+00');
INSERT INTO public.invalidated_tokens VALUES (200, '1985532c-99d2-4349-b097-d7b2b88d82e5', '2026-08-05 03:14:56+00', '2026-07-29 08:27:42.301302+00');
INSERT INTO public.invalidated_tokens VALUES (201, 'cc2e1ef1-497e-4a84-811e-43164b650544', '2026-08-05 07:29:53+00', '2026-07-29 08:47:29.78342+00');
INSERT INTO public.invalidated_tokens VALUES (202, '4742bc25-9875-4839-8942-96036037b78a', '2026-08-05 07:41:28+00', '2026-07-29 08:48:31.820005+00');
INSERT INTO public.invalidated_tokens VALUES (203, '6ccb38b3-a769-4d1a-97d9-3eacb5aa5b04', '2026-08-05 08:48:31+00', '2026-07-29 09:04:45.315003+00');
INSERT INTO public.invalidated_tokens VALUES (204, '29f19244-04ab-4b64-bccb-ed69240f8a93', '2026-08-03 18:39:21+00', '2026-07-29 09:16:36.094546+00');
INSERT INTO public.invalidated_tokens VALUES (205, 'cb9e3fa5-b71c-4f4d-ac3e-2402c2c6226c', '2026-08-05 08:27:42+00', '2026-07-29 09:26:04.783502+00');
INSERT INTO public.invalidated_tokens VALUES (206, '0841d4b7-e563-4a1b-93a9-e820f5cf6138', '2026-08-04 17:17:49+00', '2026-07-29 09:42:28.846872+00');
INSERT INTO public.invalidated_tokens VALUES (207, '9a958c7f-0d4a-4577-b903-0d79fc96b57f', '2026-08-05 09:26:04+00', '2026-07-29 09:44:08.384376+00');
INSERT INTO public.invalidated_tokens VALUES (208, 'e61e09aa-c0b5-4670-bb7c-9da9d91a54f7', '2026-08-05 04:12:05+00', '2026-07-29 09:58:36.579783+00');
INSERT INTO public.invalidated_tokens VALUES (209, '8c90a1c6-5dc4-460f-9273-fc365ab67153', '2026-08-05 09:04:45+00', '2026-07-29 09:58:59.953701+00');
INSERT INTO public.invalidated_tokens VALUES (210, '553ecfb1-4503-4a5b-b799-d24790dbee38', '2026-08-03 13:37:22+00', '2026-07-29 10:25:05.574527+00');
INSERT INTO public.invalidated_tokens VALUES (211, 'e39e9238-38cc-48f3-8bdc-7b10b5b69826', '2026-08-05 09:58:59+00', '2026-07-29 10:52:57.251411+00');
INSERT INTO public.invalidated_tokens VALUES (212, 'a0834cf5-4388-4445-bbeb-8ec41596bff4', '2026-08-05 08:47:29+00', '2026-07-29 11:01:41.232516+00');
INSERT INTO public.invalidated_tokens VALUES (213, 'e9e76eb9-7875-4567-8a75-15ac0fca5046', '2026-08-05 07:52:01+00', '2026-07-29 11:59:21.788342+00');
INSERT INTO public.invalidated_tokens VALUES (214, 'a0c0b549-1dfe-4494-a090-6d2268c4e4cb', '2026-08-05 09:58:36+00', '2026-07-29 12:11:12.503765+00');
INSERT INTO public.invalidated_tokens VALUES (215, '076edf55-cac1-4cca-8389-c5d71ca1e062', '2026-08-05 10:25:05+00', '2026-07-29 12:13:02.234549+00');
INSERT INTO public.invalidated_tokens VALUES (216, '2a3e3490-611a-43f9-9b0c-1154648c4116', '2026-08-05 09:44:08+00', '2026-07-29 12:24:13.525612+00');
INSERT INTO public.invalidated_tokens VALUES (217, '32ca747b-573b-4530-8f67-e7fbd08aadf1', '2026-08-05 10:52:57+00', '2026-07-29 12:27:20.822362+00');
INSERT INTO public.invalidated_tokens VALUES (218, '6f5012d6-c308-420d-9dfe-9d9d932bf078', '2026-08-05 11:59:21+00', '2026-07-29 12:44:28.23245+00');
INSERT INTO public.invalidated_tokens VALUES (219, '5de89750-8ad5-4c72-a245-f37efbc2dcd6', '2026-08-05 12:24:13+00', '2026-07-29 12:52:10.948787+00');
INSERT INTO public.invalidated_tokens VALUES (220, 'ceb8f5cb-7421-4609-b693-8fdb9dcb62e1', '2026-08-04 18:08:08+00', '2026-07-29 12:54:34.074523+00');
INSERT INTO public.invalidated_tokens VALUES (221, '85d9642a-60a0-4380-9ca6-9e8431050806', '2026-08-05 12:13:02+00', '2026-07-29 12:59:34.917868+00');
INSERT INTO public.invalidated_tokens VALUES (222, '6592eb76-e54e-47a1-bc28-11596f38eaec', '2026-08-04 16:35:00+00', '2026-07-29 14:23:48.612862+00');
INSERT INTO public.invalidated_tokens VALUES (223, '122fe559-6569-4fa2-b6ea-202459346a30', '2026-08-05 11:01:41+00', '2026-07-29 14:27:59.588037+00');
INSERT INTO public.invalidated_tokens VALUES (224, '31fa1bff-6ae3-456d-ba52-deef8984ba8b', '2026-08-05 12:27:20+00', '2026-07-29 14:34:03.030088+00');
INSERT INTO public.invalidated_tokens VALUES (225, 'ad7220b1-646c-4bf8-a650-19b6588d3659', '2026-08-05 14:34:03+00', '2026-07-29 15:12:55.393619+00');
INSERT INTO public.invalidated_tokens VALUES (226, '1a4db6c5-85c0-4c17-bbdb-e3a34e8ad1db', '2026-08-05 14:27:59+00', '2026-07-29 15:17:04.430223+00');
INSERT INTO public.invalidated_tokens VALUES (227, '484e0bdf-5e40-40a0-b65b-053c4fb7daee', '2026-08-05 15:12:55+00', '2026-07-29 15:32:46.103387+00');
INSERT INTO public.invalidated_tokens VALUES (228, '8547ca2e-e0d7-4ade-883e-9ffac30557f8', '2026-08-05 15:17:04+00', '2026-07-29 15:55:49.910531+00');
INSERT INTO public.invalidated_tokens VALUES (229, '677d4c92-a0b7-4ffe-828d-09c1213955ec', '2026-08-05 09:08:31+00', '2026-07-29 16:02:12.912568+00');
INSERT INTO public.invalidated_tokens VALUES (230, '82b5b26c-dcb6-487e-b7de-ebeebf19580b', '2026-08-05 04:10:26+00', '2026-07-29 16:20:06.764273+00');
INSERT INTO public.invalidated_tokens VALUES (231, '28612484-e058-4edf-bc8d-a739493c9805', '2026-08-05 12:52:10+00', '2026-07-29 16:20:16.26148+00');
INSERT INTO public.invalidated_tokens VALUES (232, '7278c6d3-a0a6-4483-9be4-bc8a953c639a', '2026-08-05 15:32:46+00', '2026-07-29 16:23:54.460257+00');
INSERT INTO public.invalidated_tokens VALUES (233, '03e5d204-d358-42b2-b848-2962badbc7a3', '2026-08-05 12:59:34+00', '2026-07-29 16:25:19.814151+00');
INSERT INTO public.invalidated_tokens VALUES (234, 'c8a60bd3-ccad-4bed-86c0-99257d162cd0', '2026-08-05 09:16:36+00', '2026-07-29 16:25:50.750994+00');
INSERT INTO public.invalidated_tokens VALUES (235, 'd9aeb877-8fee-4d66-bcb2-7aa99dfe153c', '2026-08-05 14:23:48+00', '2026-07-29 16:39:55.12812+00');
INSERT INTO public.invalidated_tokens VALUES (236, '3982ced3-c338-47e8-b90e-9530898d2509', '2026-07-29 16:54:16+00', '2026-07-29 16:42:02.947431+00');
INSERT INTO public.invalidated_tokens VALUES (237, '0608791b-b323-4484-81aa-c87fb61d9d96', '2026-08-05 16:39:16+00', '2026-07-29 16:42:02.949431+00');
INSERT INTO public.invalidated_tokens VALUES (238, '668d61f0-9647-4fbb-aa10-9f45b189fb53', '2026-08-05 16:23:54+00', '2026-07-29 16:42:04.561635+00');
INSERT INTO public.invalidated_tokens VALUES (239, 'b5025544-d2b1-4ee9-9a99-af3840441a13', '2026-08-05 16:25:50+00', '2026-07-29 16:45:05.988944+00');
INSERT INTO public.invalidated_tokens VALUES (240, '3bf636ca-1dd5-495b-a0b7-ee809e05043a', '2026-08-04 10:30:15+00', '2026-07-29 16:47:02.688697+00');
INSERT INTO public.invalidated_tokens VALUES (241, '3064426f-819b-4f02-823c-3fea726e6e2c', '2026-08-05 16:20:16+00', '2026-07-29 16:49:54.614873+00');
INSERT INTO public.invalidated_tokens VALUES (242, 'aff91049-144a-415a-b219-06d34b987b9a', '2026-08-05 16:42:04+00', '2026-07-29 17:56:01.795898+00');
INSERT INTO public.invalidated_tokens VALUES (243, '003f072a-cb86-4000-b452-eaf896b98031', '2026-08-05 17:56:01+00', '2026-07-29 18:17:29.623721+00');
INSERT INTO public.invalidated_tokens VALUES (244, 'df3f4a03-88de-48b5-9ac6-596896c62922', '2026-08-03 12:49:08+00', '2026-07-29 18:32:56.850054+00');
INSERT INTO public.invalidated_tokens VALUES (245, '8e87cd1e-4de5-4286-8f99-9af15b427987', '2026-08-05 16:49:54+00', '2026-07-29 18:53:47.386943+00');
INSERT INTO public.invalidated_tokens VALUES (246, '8a4c6b23-eb97-44f6-b158-27a67612ec50', '2026-08-05 18:53:47+00', '2026-07-29 19:15:02.678011+00');
INSERT INTO public.invalidated_tokens VALUES (247, 'a6edf3e5-3c4f-483b-8c2d-2f01d7756870', '2026-08-05 09:42:28+00', '2026-07-29 19:35:46.506421+00');
INSERT INTO public.invalidated_tokens VALUES (248, 'a34bbf50-1306-44be-bf46-17d70b700b39', '2026-08-05 09:08:31+00', '2026-07-29 19:55:03.380447+00');
INSERT INTO public.invalidated_tokens VALUES (249, '216e882a-6156-4bee-8b5a-8222286c4e52', '2026-08-05 12:54:34+00', '2026-07-29 20:41:45.164161+00');
INSERT INTO public.invalidated_tokens VALUES (250, 'e0e77f57-f409-403b-9e6d-51b07292c6ad', '2026-08-05 16:42:57+00', '2026-07-29 22:22:24.54943+00');
INSERT INTO public.invalidated_tokens VALUES (251, 'c70c09ab-9be6-4854-9ac6-1bc1d991cb80', '2026-08-05 19:55:03+00', '2026-07-29 23:37:10.900136+00');
INSERT INTO public.invalidated_tokens VALUES (252, 'd514ee0a-decc-4822-8d5b-14b113cbd8be', '2026-08-05 15:55:49+00', '2026-07-30 00:07:29.071908+00');
INSERT INTO public.invalidated_tokens VALUES (253, '9d491a56-bd77-4558-bb50-678d5926bf9f', '2026-08-06 00:07:29+00', '2026-07-30 00:26:41.432127+00');
INSERT INTO public.invalidated_tokens VALUES (254, 'a9f546c9-1e5b-46dd-bf13-70017f14420c', '2026-08-05 12:11:12+00', '2026-07-30 00:34:01.685089+00');
INSERT INTO public.invalidated_tokens VALUES (255, 'e3adb020-4222-4ede-870c-93bcc9992f42', '2026-08-05 20:41:45+00', '2026-07-30 00:51:50.905682+00');
INSERT INTO public.invalidated_tokens VALUES (256, '422f53db-f553-46bc-9072-c9a00ae45fb5', '2026-08-05 22:22:24+00', '2026-07-30 00:55:36.203382+00');
INSERT INTO public.invalidated_tokens VALUES (257, '980bc56e-b95b-47a3-9fa8-d5839f0045d7', '2026-08-05 23:37:10+00', '2026-07-30 01:07:47.948018+00');
INSERT INTO public.invalidated_tokens VALUES (258, '5a5a6bbc-a873-48d2-810f-e0f804ef4afc', '2026-08-05 19:35:46+00', '2026-07-30 01:19:21.359361+00');
INSERT INTO public.invalidated_tokens VALUES (259, '4b370ed2-c0fc-454d-bd24-5f0b6907ffe0', '2026-08-05 16:45:05+00', '2026-07-30 01:49:19.420518+00');
INSERT INTO public.invalidated_tokens VALUES (260, 'b81c63ae-d642-4c7d-9aee-434f51f826f2', '2026-08-06 00:34:01+00', '2026-07-30 03:38:32.43212+00');
INSERT INTO public.invalidated_tokens VALUES (261, '02fc55ed-e720-467d-9f69-4dfc45246fba', '2026-08-06 00:55:36+00', '2026-07-30 03:41:34.788518+00');
INSERT INTO public.invalidated_tokens VALUES (262, '40c19c17-9bf3-41d9-867b-36b8915a17ce', '2026-08-05 13:47:20+00', '2026-07-30 03:59:54.193962+00');
INSERT INTO public.invalidated_tokens VALUES (263, '9cdcb75d-33f8-46e2-82eb-9964d4fda22d', '2026-08-05 03:54:40+00', '2026-07-30 04:20:29.217452+00');
INSERT INTO public.invalidated_tokens VALUES (264, '27d10f45-a85a-4c01-a9a5-f69c1643af2b', '2026-08-06 00:26:41+00', '2026-07-30 04:23:25.444613+00');
INSERT INTO public.invalidated_tokens VALUES (265, '7be22a8c-d4aa-45d9-b9eb-e89d9f6b6090', '2026-08-06 01:07:47+00', '2026-07-30 04:27:34.946623+00');
INSERT INTO public.invalidated_tokens VALUES (266, 'a4e67eb6-b470-4034-8689-fd90995e34b1', '2026-08-06 04:27:34+00', '2026-07-30 04:53:33.613031+00');
INSERT INTO public.invalidated_tokens VALUES (267, '1acb9647-58e7-4734-b9f2-e4d314d575d7', '2026-08-04 08:05:45+00', '2026-07-30 05:06:04.04932+00');
INSERT INTO public.invalidated_tokens VALUES (268, 'ccffc436-29e4-4f20-a0ea-e6053e1755a6', '2026-08-05 18:17:29+00', '2026-07-30 05:20:58.02373+00');
INSERT INTO public.invalidated_tokens VALUES (269, '90fb7cd8-c7e5-4bb0-979d-39747fe7a699', '2026-08-06 03:59:54+00', '2026-07-30 06:40:37.398845+00');
INSERT INTO public.invalidated_tokens VALUES (270, '231183d7-f325-4962-9a08-da7c7200f91d', '2026-08-05 03:56:53+00', '2026-07-30 09:14:16.972211+00');
INSERT INTO public.invalidated_tokens VALUES (271, '8234303f-77c0-47bb-8425-51580369637a', '2026-08-06 05:20:58+00', '2026-07-30 09:56:51.915101+00');
INSERT INTO public.invalidated_tokens VALUES (272, '5c95c086-580c-4b58-b979-2ed95144b3b0', '2026-08-06 09:56:51+00', '2026-07-30 11:02:02.317204+00');
INSERT INTO public.invalidated_tokens VALUES (273, '1dfdfcfb-7c51-4f26-a10e-08f88a687dfe', '2026-08-06 11:02:02+00', '2026-07-30 14:25:26.392408+00');
INSERT INTO public.invalidated_tokens VALUES (274, '269deec3-744a-4975-9a42-d9f1b6b1c598', '2026-08-06 03:38:32+00', '2026-07-30 15:23:03.462745+00');
INSERT INTO public.invalidated_tokens VALUES (275, '78a78a63-ab8f-4304-bca2-24da2381ea80', '2026-08-05 16:47:02+00', '2026-07-30 15:31:20.225324+00');
INSERT INTO public.invalidated_tokens VALUES (276, '6fe204ab-a155-4f3e-ab90-f0a49bcfce8d', '2026-08-06 01:19:21+00', '2026-07-30 15:46:07.429409+00');
INSERT INTO public.invalidated_tokens VALUES (277, '9805b50f-3780-4c1e-a122-ca098e080f76', '2026-08-06 14:25:26+00', '2026-07-30 16:00:51.477298+00');
INSERT INTO public.invalidated_tokens VALUES (278, 'b568cf6b-7dba-421d-95b0-c5f6bdc16bfb', '2026-08-06 16:00:51+00', '2026-07-30 16:22:04.294318+00');
INSERT INTO public.invalidated_tokens VALUES (279, 'a31fb0f9-1262-461f-88a4-bf09cac32087', '2026-08-06 16:22:04+00', '2026-07-30 18:04:59.517809+00');
INSERT INTO public.invalidated_tokens VALUES (280, '2eb437f3-4125-4f9f-80dd-bb0a7f5f6d02', '2026-08-06 18:04:59+00', '2026-07-30 18:30:46.361256+00');
INSERT INTO public.invalidated_tokens VALUES (281, '7563cbd6-2626-422e-88ef-f8c9d4a099fa', '2026-08-01 14:46:37+00', '2026-07-30 19:00:31.620109+00');
INSERT INTO public.invalidated_tokens VALUES (282, '1b06533c-207e-483f-9fc2-2cdfcdb1af52', '2026-08-06 14:47:59+00', '2026-07-31 02:41:14.739333+00');
INSERT INTO public.invalidated_tokens VALUES (283, 'f56e135d-7a7a-4ff0-964b-16f97914b459', '2026-08-05 07:47:52+00', '2026-07-31 03:24:50.760985+00');
INSERT INTO public.invalidated_tokens VALUES (284, 'f9579c5c-5afa-44fd-a3c8-a0bc029cfca2', '2026-08-06 18:30:46+00', '2026-07-31 05:32:12.229694+00');
INSERT INTO public.invalidated_tokens VALUES (285, 'ba7a4030-f70c-470d-9846-f005e8b1e650', '2026-08-07 05:32:12+00', '2026-07-31 06:07:53.223201+00');
INSERT INTO public.invalidated_tokens VALUES (286, 'e7f122ab-e041-4155-bf3f-e339e4883515', '2026-08-07 04:52:45+00', '2026-07-31 07:10:24.714317+00');
INSERT INTO public.invalidated_tokens VALUES (287, 'd0c7364e-f78f-499d-b7de-c3edff2e77d6', '2026-08-07 06:07:53+00', '2026-07-31 07:43:22.371884+00');
INSERT INTO public.invalidated_tokens VALUES (288, 'ce38330f-43af-4580-8510-e2494244ed36', '2026-08-06 01:49:19+00', '2026-07-31 08:34:40.098806+00');
INSERT INTO public.invalidated_tokens VALUES (289, '64832441-fd40-47c4-ba5e-0a499c3d0a12', '2026-08-06 19:00:31+00', '2026-07-31 09:14:50.340525+00');
INSERT INTO public.invalidated_tokens VALUES (290, 'e158ca86-5ce3-4779-8321-bee96c58e7f0', '2026-08-06 00:51:50+00', '2026-07-31 09:45:58.493162+00');
INSERT INTO public.invalidated_tokens VALUES (291, '41607c9d-da40-49b8-93bb-bd198cfa6c78', '2026-08-07 07:43:22+00', '2026-07-31 11:04:41.208329+00');
INSERT INTO public.invalidated_tokens VALUES (292, '36520f02-39ae-458e-9a7e-a749cd28683e', '2026-08-06 06:40:37+00', '2026-07-31 11:21:48.890671+00');
INSERT INTO public.invalidated_tokens VALUES (293, 'c34e8191-98f9-407a-9cd5-e4a375406ddf', '2026-08-07 11:04:41+00', '2026-07-31 12:35:43.446531+00');
INSERT INTO public.invalidated_tokens VALUES (294, '38409682-2f12-4c12-a635-e57e82b1b1f8', '2026-08-06 15:31:20+00', '2026-07-31 13:18:30.39135+00');
INSERT INTO public.invalidated_tokens VALUES (295, '550da688-483d-42cd-9e4b-bfd17c2a54aa', '2026-08-07 12:35:43+00', '2026-07-31 13:43:43.248244+00');
INSERT INTO public.invalidated_tokens VALUES (296, 'ea051f37-dded-40cb-b825-d17a9b41b804', '2026-08-07 13:18:30+00', '2026-07-31 14:01:22.111609+00');
INSERT INTO public.invalidated_tokens VALUES (297, 'fd08be2c-eb43-4179-9f69-1bfc79fd7a13', '2026-08-04 07:10:51+00', '2026-07-31 14:22:50.882361+00');
INSERT INTO public.invalidated_tokens VALUES (298, 'd544736c-dbf5-4e64-9060-f2e63a4d4e6b', '2026-08-07 13:43:43+00', '2026-07-31 15:01:03.291705+00');
INSERT INTO public.invalidated_tokens VALUES (299, '21b69ecd-c3cc-4e30-8daa-850130a93384', '2026-08-06 03:41:34+00', '2026-07-31 15:37:46.180347+00');
INSERT INTO public.invalidated_tokens VALUES (300, '7c2e0abb-ff70-4a98-8714-6ced03377165', '2026-08-07 08:34:40+00', '2026-07-31 15:55:45.510564+00');
INSERT INTO public.invalidated_tokens VALUES (301, '8222b281-cc15-4865-87b0-5c33bbdfe372', '2026-08-06 05:06:04+00', '2026-07-31 16:41:45.936111+00');
INSERT INTO public.invalidated_tokens VALUES (302, '3ed93abc-7d1e-4c54-bf28-78c40ccf42ee', '2026-08-07 16:41:45+00', '2026-07-31 17:06:21.970403+00');
INSERT INTO public.invalidated_tokens VALUES (303, 'b0689ddc-abda-4c6b-97e3-d8091ea5bb63', '2026-08-07 02:41:14+00', '2026-07-31 17:21:13.565081+00');
INSERT INTO public.invalidated_tokens VALUES (304, '0531d665-0bdf-44b7-a11c-c979fd10bb0d', '2026-08-07 15:01:03+00', '2026-08-01 00:28:39.424204+00');
INSERT INTO public.invalidated_tokens VALUES (305, '2bf80161-23da-4ba3-8c2d-023f99de9468', '2026-08-07 14:22:50+00', '2026-08-01 00:45:26.069695+00');
INSERT INTO public.invalidated_tokens VALUES (306, '5469d5bb-012e-422f-be6e-14ea8ee8de60', '2026-08-07 17:21:13+00', '2026-08-01 00:54:46.303593+00');
INSERT INTO public.invalidated_tokens VALUES (307, '72fbac57-99a9-4f22-b1eb-4cf2f335fbe0', '2026-08-07 11:21:48+00', '2026-08-01 02:25:19.34057+00');
INSERT INTO public.invalidated_tokens VALUES (308, 'e46dce32-9dcf-49d0-b8af-7d9892ad9a41', '2026-08-08 00:54:46+00', '2026-08-01 05:52:57.013142+00');
INSERT INTO public.invalidated_tokens VALUES (309, 'bc6c0e28-e721-4142-80b6-61ae2309b82c', '2026-08-08 00:28:39+00', '2026-08-01 13:58:53.454778+00');
INSERT INTO public.invalidated_tokens VALUES (310, 'e5104a86-62de-47fc-bd47-965d006b4054', '2026-08-07 15:50:31+00', '2026-08-01 17:34:11.860297+00');
INSERT INTO public.invalidated_tokens VALUES (311, 'f79c0bf0-c1ca-4fb1-a89a-93ebc8798757', '2026-08-07 07:10:24+00', '2026-08-01 20:54:39.095288+00');
INSERT INTO public.invalidated_tokens VALUES (312, '2c166773-a7f7-4bdc-b0a9-aa9f85582636', '2026-08-08 13:58:53+00', '2026-08-02 00:32:47.145706+00');
INSERT INTO public.invalidated_tokens VALUES (313, '335d2619-15ae-4ec2-aabe-df6870c61d4d', '2026-08-07 17:06:21+00', '2026-08-02 00:47:45.690853+00');
INSERT INTO public.invalidated_tokens VALUES (314, '498758c9-5cd3-416d-b24f-2c68362679da', '2026-08-05 12:51:34+00', '2026-08-02 00:51:17.042404+00');
INSERT INTO public.invalidated_tokens VALUES (315, '179b081b-ae5c-4839-a6f8-46b508b47eee', '2026-08-07 17:07:02+00', '2026-08-02 00:52:24.278161+00');
INSERT INTO public.invalidated_tokens VALUES (316, 'afab60a1-c056-4fb9-bff1-5cf60d06ecd4', '2026-08-08 05:52:57+00', '2026-08-02 01:07:36.974904+00');
INSERT INTO public.invalidated_tokens VALUES (317, 'aba08ecb-b89d-4b47-a08f-ba8ac88d07df', '2026-08-07 15:37:46+00', '2026-08-02 01:31:58.422503+00');
INSERT INTO public.invalidated_tokens VALUES (318, '9f3eb361-f145-4224-bc07-b8c7149f3be2', '2026-08-08 17:34:11+00', '2026-08-02 01:49:18.847799+00');
INSERT INTO public.invalidated_tokens VALUES (319, 'fcb07c34-1f78-46c6-b7f9-d32b4382433d', '2026-08-09 00:47:45+00', '2026-08-02 02:14:38.259395+00');
INSERT INTO public.invalidated_tokens VALUES (320, '9b869ed9-10de-4619-8b25-2e8fef855abb', '2026-08-06 04:20:29+00', '2026-08-02 02:17:01.554773+00');
INSERT INTO public.invalidated_tokens VALUES (321, 'd4a3d11f-e2a0-4264-8362-21710a870d9b', '2026-08-09 02:14:38+00', '2026-08-02 03:00:16.285791+00');
INSERT INTO public.invalidated_tokens VALUES (322, 'ec0e2e8d-4ee4-4bdd-b4aa-34148ae98dd6', '2026-08-07 09:45:58+00', '2026-08-02 03:41:12.265668+00');
INSERT INTO public.invalidated_tokens VALUES (323, 'a8f1f83e-b19f-44e3-8834-12009b51ee05', '2026-08-06 04:23:25+00', '2026-08-02 05:19:46.57911+00');
INSERT INTO public.invalidated_tokens VALUES (324, '11d44798-3fd1-4750-a223-d547df4daee4', '2026-08-09 05:19:46+00', '2026-08-02 05:58:06.128917+00');
INSERT INTO public.invalidated_tokens VALUES (325, '465658e1-8ec1-40e8-9af1-3e4db48ce16c', '2026-08-09 05:58:06+00', '2026-08-02 06:49:30.893966+00');
INSERT INTO public.invalidated_tokens VALUES (326, '17c63b32-65dd-401f-a2d5-338466f2c821', '2026-08-09 02:17:01+00', '2026-08-02 08:07:51.844834+00');
INSERT INTO public.invalidated_tokens VALUES (327, 'c7cb5aa0-8e17-4ebf-9a65-fb876e7f2723', '2026-08-09 00:51:17+00', '2026-08-02 10:30:43.275862+00');
INSERT INTO public.invalidated_tokens VALUES (328, 'fa06f4f0-3912-472d-a2d9-5957eb5b560c', '2026-08-09 01:07:36+00', '2026-08-02 11:52:43.003919+00');
INSERT INTO public.invalidated_tokens VALUES (329, 'add0d1b7-6c8f-45c4-bc2d-2fb0cd8e330d', '2026-08-05 06:50:18+00', '2026-08-02 12:44:56.000771+00');
INSERT INTO public.invalidated_tokens VALUES (330, '7aba8c00-2d44-4552-9598-a18193ee62b9', '2026-08-05 16:25:19+00', '2026-08-02 13:03:30.801553+00');
INSERT INTO public.invalidated_tokens VALUES (331, '86a23465-9814-49b0-a787-666aed0b1ecb', '2026-08-09 08:49:15+00', '2026-08-02 14:20:42.53432+00');
INSERT INTO public.invalidated_tokens VALUES (332, '9d68498a-9df6-4348-8a78-d18f3d424c20', '2026-08-09 13:03:30+00', '2026-08-02 15:33:45.09898+00');
INSERT INTO public.invalidated_tokens VALUES (333, '149bf1b7-45d0-45c8-83cd-a5479e49e25d', '2026-08-08 01:34:56+00', '2026-08-02 15:43:05.188999+00');
INSERT INTO public.invalidated_tokens VALUES (334, '5adbb0c6-9872-48fc-af1f-97f8e3155364', '2026-08-07 14:01:22+00', '2026-08-02 16:33:15.083435+00');
INSERT INTO public.invalidated_tokens VALUES (335, '2523afa6-4bfc-487c-b366-108a64ac4941', '2026-08-09 00:32:47+00', '2026-08-02 17:10:01.65987+00');
INSERT INTO public.invalidated_tokens VALUES (336, '59431808-6f6a-461b-a004-e5d437ed681a', '2026-08-09 15:33:45+00', '2026-08-02 17:20:44.435119+00');
INSERT INTO public.invalidated_tokens VALUES (337, '413e6d4f-9a28-4063-ba51-15739a55579d', '2026-08-09 14:27:12+00', '2026-08-02 17:47:15.713117+00');
INSERT INTO public.invalidated_tokens VALUES (338, '0e9d5ff2-190b-42e5-8d25-e70010d63a87', '2026-08-09 12:44:56+00', '2026-08-02 17:58:49.775824+00');
INSERT INTO public.invalidated_tokens VALUES (339, '4e4ea9bc-49be-4570-9396-969941400587', '2026-08-09 15:43:05+00', '2026-08-02 18:48:10.502317+00');
INSERT INTO public.invalidated_tokens VALUES (340, '839aaf3d-32cb-4fe1-9731-1fa1e8ed8211', '2026-08-09 11:52:43+00', '2026-08-02 23:51:42.277184+00');
INSERT INTO public.invalidated_tokens VALUES (341, '1c44022c-db84-4a22-bfc0-fafdf54d5d90', '2026-08-05 06:45:21+00', '2026-08-03 02:24:34.827064+00');
INSERT INTO public.invalidated_tokens VALUES (342, 'eff3eee6-fb73-4929-b4d8-c01b2fc61c2f', '2026-08-09 17:58:49+00', '2026-08-03 03:13:33.76976+00');
INSERT INTO public.invalidated_tokens VALUES (343, '3f36d041-87da-4ad9-987b-341296f13a8b', '2026-08-09 17:10:01+00', '2026-08-03 03:18:03.463041+00');
INSERT INTO public.invalidated_tokens VALUES (344, 'f502b4bb-d170-4160-abb2-0805c83ef961', '2026-08-08 02:25:19+00', '2026-08-03 03:26:33.303574+00');
INSERT INTO public.invalidated_tokens VALUES (345, '25e5fe76-0cbc-4505-b89c-c031be5c55dd', '2026-08-10 03:26:33+00', '2026-08-03 03:51:09.354871+00');
INSERT INTO public.invalidated_tokens VALUES (346, 'efe99fd9-cf0e-4f3e-b216-08ab7045ba73', '2026-08-08 20:54:39+00', '2026-08-03 03:54:50.570859+00');
INSERT INTO public.invalidated_tokens VALUES (347, '2df12b44-d475-4fab-9474-155fdeb6d223', '2026-08-10 03:18:03+00', '2026-08-03 04:12:12.720873+00');
INSERT INTO public.invalidated_tokens VALUES (348, '27642736-7025-436c-949c-3c9370572b68', '2026-08-09 08:07:51+00', '2026-08-03 04:44:58.773+00');
INSERT INTO public.invalidated_tokens VALUES (349, 'fbb25238-07ec-478c-b276-ad9af01a3b3b', '2026-08-10 04:12:12+00', '2026-08-03 05:26:50.385797+00');
INSERT INTO public.invalidated_tokens VALUES (350, '9919b275-10ff-42cb-8102-a86cf8341806', '2026-08-10 03:51:09+00', '2026-08-03 06:07:42.924856+00');
INSERT INTO public.invalidated_tokens VALUES (351, '91bd9d47-2a4a-4c7c-a4ff-d8d23333ad71', '2026-08-10 06:07:42+00', '2026-08-03 06:35:22.060592+00');
INSERT INTO public.invalidated_tokens VALUES (352, 'a0983e01-3655-42ae-9b84-80924adc10f0', '2026-08-10 06:35:22+00', '2026-08-03 09:01:33.569494+00');
INSERT INTO public.invalidated_tokens VALUES (353, 'ea1096b1-0c63-47df-ba44-bd9465fb073d', '2026-08-10 05:26:50+00', '2026-08-03 11:34:16.740624+00');
INSERT INTO public.invalidated_tokens VALUES (354, '0b60557a-3761-4037-8383-4bf81d2f96e7', '2026-08-10 11:34:16+00', '2026-08-03 12:29:59.658993+00');
INSERT INTO public.invalidated_tokens VALUES (355, 'a57bced7-16c0-47ea-8771-7fe62c3053d0', '2026-08-09 23:51:42+00', '2026-08-03 16:18:24.56879+00');
INSERT INTO public.invalidated_tokens VALUES (356, 'c865fa53-a7ce-4045-93f1-6636f39507ac', '2026-08-09 01:49:18+00', '2026-08-04 02:40:03.157858+00');
INSERT INTO public.invalidated_tokens VALUES (357, '546d29e6-513b-443a-a1b0-95dbba99469a', '2026-08-10 16:18:24+00', '2026-08-04 05:53:47.461006+00');
INSERT INTO public.invalidated_tokens VALUES (358, '3677f5cd-1911-4a33-99cc-a7575f3f611f', '2026-08-11 02:40:03+00', '2026-08-04 06:04:32.697615+00');
INSERT INTO public.invalidated_tokens VALUES (359, 'e0a4758c-48f0-4568-8aec-6963a1d31ddc', '2026-08-10 12:29:59+00', '2026-08-04 06:17:07.318488+00');
INSERT INTO public.invalidated_tokens VALUES (360, 'dc3a1e9b-ee55-4515-8d95-16f8556d194e', '2026-08-11 06:17:07+00', '2026-08-04 06:32:12.07187+00');
INSERT INTO public.invalidated_tokens VALUES (361, 'e311c952-b93e-4a79-a204-daedf940ae2e', '2026-08-11 06:32:12+00', '2026-08-04 10:31:51.537714+00');
INSERT INTO public.invalidated_tokens VALUES (362, '17abe772-a951-4420-89d6-6cefb793d56a', '2026-08-11 10:31:51+00', '2026-08-04 10:48:46.617252+00');
INSERT INTO public.invalidated_tokens VALUES (363, '614345b7-a143-42f3-84c3-f0c3dafab58b', '2026-08-11 10:48:46+00', '2026-08-04 11:06:17.351819+00');
INSERT INTO public.invalidated_tokens VALUES (364, 'e25553d1-b8af-4237-b3a5-8ee2b9c0b952', '2026-08-11 11:06:17+00', '2026-08-04 13:49:07.778712+00');
INSERT INTO public.invalidated_tokens VALUES (365, 'e195d67b-7348-4850-8dd6-66a3bb343dfd', '2026-08-11 05:53:47+00', '2026-08-04 15:51:07.000713+00');
INSERT INTO public.invalidated_tokens VALUES (366, '9fff4573-3d1e-450e-9ec8-ad0ba17cee57', '2026-08-07 15:55:45+00', '2026-08-05 07:54:11.445428+00');
INSERT INTO public.invalidated_tokens VALUES (367, '2fc333dc-3795-405f-942c-a18a064b0566', '2026-08-10 09:01:33+00', '2026-08-05 08:05:36.206936+00');
INSERT INTO public.invalidated_tokens VALUES (368, '56e88b68-f7b8-49fb-950d-208865452f05', '2026-08-09 01:31:58+00', '2026-08-05 10:43:01.848363+00');
INSERT INTO public.invalidated_tokens VALUES (369, 'c7b344ed-5b3e-4261-98e6-23ef3c259e8f', '2026-08-09 16:33:15+00', '2026-08-05 16:03:44.492519+00');
INSERT INTO public.invalidated_tokens VALUES (370, 'ad32662d-c1cd-4cc5-82bb-9cc52787150c', '2026-08-12 10:43:01+00', '2026-08-05 23:27:25.57501+00');
INSERT INTO public.invalidated_tokens VALUES (371, '41e0d144-e0b7-4573-a1d4-fed2204357dd', '2026-08-12 23:27:25+00', '2026-08-06 00:20:23.898263+00');
INSERT INTO public.invalidated_tokens VALUES (372, '056c9786-b4fe-49a5-873e-a43ab7ce3ee5', '2026-08-13 00:20:23+00', '2026-08-06 02:00:06.01148+00');
INSERT INTO public.invalidated_tokens VALUES (373, 'b63aa6a1-d96a-46bd-8ca8-398f0cdc78b2', '2026-08-12 08:05:36+00', '2026-08-06 02:00:20.203594+00');
INSERT INTO public.invalidated_tokens VALUES (374, '748ee766-1281-4f4c-b8e3-c3c8d0b826d6', '2026-08-13 02:00:20+00', '2026-08-06 03:10:41.100148+00');
INSERT INTO public.invalidated_tokens VALUES (375, '3c637eff-869b-44a1-91ad-a20d272b42be', '2026-08-11 13:49:07+00', '2026-08-06 03:11:44.839138+00');
INSERT INTO public.invalidated_tokens VALUES (376, 'a0dc256c-8dbe-4ce5-8fc1-22ca3ea8cbbb', '2026-08-13 03:11:44+00', '2026-08-06 04:15:22.741444+00');
INSERT INTO public.invalidated_tokens VALUES (377, '23d08246-5761-4c5a-80f4-0d973f6a0c01', '2026-08-13 04:15:22+00', '2026-08-06 05:03:42.417906+00');
INSERT INTO public.invalidated_tokens VALUES (378, '74cea9a1-cf67-4aa6-a69d-f639df07051d', '2026-08-13 05:03:42+00', '2026-08-06 05:20:34.030002+00');
INSERT INTO public.invalidated_tokens VALUES (379, '9a02f25b-b675-4f8d-9d04-c4efb8ed9af1', '2026-08-13 05:20:34+00', '2026-08-06 05:39:46.643844+00');
INSERT INTO public.invalidated_tokens VALUES (380, '75fd4b9b-3b55-4160-9f68-19cf23c6ed69', '2026-08-13 05:39:46+00', '2026-08-06 06:27:16.539083+00');
INSERT INTO public.invalidated_tokens VALUES (381, 'c6a9fd8c-6436-4674-a58d-5746cd91e344', '2026-08-10 03:54:50+00', '2026-08-06 06:57:43.888843+00');
INSERT INTO public.invalidated_tokens VALUES (382, 'fa995255-af6a-4a16-9478-ce1563db4727', '2026-08-13 06:57:43+00', '2026-08-06 08:10:53.831448+00');
INSERT INTO public.invalidated_tokens VALUES (383, '61e95471-d8c9-4129-91e4-79a1804bd023', '2026-08-11 15:51:07+00', '2026-08-06 08:21:50.329154+00');
INSERT INTO public.invalidated_tokens VALUES (384, '88e2b92d-ae48-497b-99cb-83c85758fd82', '2026-08-13 06:27:16+00', '2026-08-06 08:54:29.631615+00');
INSERT INTO public.invalidated_tokens VALUES (385, '79c41629-d8ad-4380-9b26-8c18bafd4ff6', '2026-08-06 09:09:29+00', '2026-08-06 08:58:41.386844+00');
INSERT INTO public.invalidated_tokens VALUES (386, 'e9c2c156-b86d-41dc-8b0b-50eb0318beb9', '2026-08-13 08:54:29+00', '2026-08-06 08:58:41.389319+00');
INSERT INTO public.invalidated_tokens VALUES (387, '8c5665ed-82ee-4f14-a595-1a8a27ba722f', '2026-08-06 09:13:46+00', '2026-08-06 09:00:48.298316+00');
INSERT INTO public.invalidated_tokens VALUES (388, 'b6133682-6ab4-4db1-9459-44dea84cd520', '2026-08-13 08:58:46+00', '2026-08-06 09:00:48.300506+00');
INSERT INTO public.invalidated_tokens VALUES (389, '983496d2-5d59-4203-ac08-bcbe3b3b4518', '2026-08-12 07:54:11+00', '2026-08-06 09:40:32.004695+00');
INSERT INTO public.invalidated_tokens VALUES (390, '5869c479-4418-458c-af46-9281f304e8f0', '2026-08-13 09:00:54+00', '2026-08-06 10:08:12.947379+00');
INSERT INTO public.invalidated_tokens VALUES (391, 'a4a81f23-0bb7-4303-904c-5fd89b887c62', '2026-08-06 11:18:37+00', '2026-08-06 11:07:50.801296+00');
INSERT INTO public.invalidated_tokens VALUES (392, '19885a31-0cf2-49e2-81ec-b081423d4ca2', '2026-08-13 11:03:37+00', '2026-08-06 11:07:50.866299+00');
INSERT INTO public.invalidated_tokens VALUES (393, '38ef6702-6419-4d92-be30-4435ff8cd881', '2026-08-13 11:10:52+00', '2026-08-06 13:49:14.016189+00');
INSERT INTO public.invalidated_tokens VALUES (394, 'c4f8791b-bb87-4bfe-9f5d-09633dbe03ac', '2026-08-13 13:49:14+00', '2026-08-06 14:24:40.459737+00');
INSERT INTO public.invalidated_tokens VALUES (395, 'b721acce-d4c5-4843-9e3b-dda2d16d4052', '2026-08-13 14:24:40+00', '2026-08-06 14:59:37.915502+00');
INSERT INTO public.invalidated_tokens VALUES (396, '6aaeeb9b-39a5-4c0d-934e-6da7df2d0951', '2026-08-13 14:59:37+00', '2026-08-06 15:56:15.029715+00');
INSERT INTO public.invalidated_tokens VALUES (397, '4fe057c3-a43d-4a16-846d-3351efd4aa0f', '2026-08-13 15:56:15+00', '2026-08-06 16:19:54.740833+00');
INSERT INTO public.invalidated_tokens VALUES (398, '5e1a5077-c2df-4deb-8dcf-fe9d9a1b1da0', '2026-08-13 02:00:06+00', '2026-08-07 07:52:28.536413+00');
INSERT INTO public.invalidated_tokens VALUES (399, 'c45e835f-04fe-4968-b5bf-e3a8dc9fa304', '2026-08-13 09:40:32+00', '2026-08-07 10:24:21.855598+00');
INSERT INTO public.invalidated_tokens VALUES (400, '9be1c29f-56f6-4c08-a7da-8d4110b64f7f', '2026-08-13 16:19:54+00', '2026-08-07 11:02:16.477137+00');
INSERT INTO public.invalidated_tokens VALUES (401, '591e1c00-2fa9-469f-b591-cfbfef56bebc', '2026-08-14 11:02:16+00', '2026-08-07 11:32:42.595826+00');
INSERT INTO public.invalidated_tokens VALUES (402, '7c5d8aed-8c63-4cde-97f4-3719a1b614de', '2026-08-13 08:21:50+00', '2026-08-07 14:45:50.317363+00');
INSERT INTO public.invalidated_tokens VALUES (403, '076b441d-95d5-4761-8526-604f3ca20575', '2026-08-14 11:32:42+00', '2026-08-08 01:35:17.809653+00');
INSERT INTO public.invalidated_tokens VALUES (404, 'a18d1538-e964-4c52-bc52-0aab18bf337d', '2026-08-15 01:35:17+00', '2026-08-08 02:18:38.509941+00');
INSERT INTO public.invalidated_tokens VALUES (405, '142a099e-b3c6-4020-9504-dd09f91d5d95', '2026-08-15 02:18:38+00', '2026-08-08 05:25:35.448431+00');
INSERT INTO public.invalidated_tokens VALUES (406, '6a2be3e4-8066-42c8-8cbd-41ed23ae74df', '2026-08-15 05:25:35+00', '2026-08-08 05:57:03.249726+00');
INSERT INTO public.invalidated_tokens VALUES (407, 'b77f704f-6d9c-480d-8b88-696570d540b5', '2026-08-15 06:03:38+00', '2026-08-08 08:52:45.705557+00');
INSERT INTO public.invalidated_tokens VALUES (408, '33d4f0b3-490d-4bb2-9bc3-5a56d7aae1a4', '2026-08-08 09:07:45+00', '2026-08-08 08:55:31.393238+00');
INSERT INTO public.invalidated_tokens VALUES (409, '6cb0322e-3bbc-45d0-b1c7-8d38bc7adc84', '2026-08-15 08:52:45+00', '2026-08-08 08:55:31.39725+00');
INSERT INTO public.invalidated_tokens VALUES (410, '285a65e8-c7f7-416f-b785-9526009e22f1', '2026-08-15 08:55:52+00', '2026-08-08 09:17:52.277189+00');
INSERT INTO public.invalidated_tokens VALUES (411, '7c390e60-922f-4229-953f-454bacecab73', '2026-08-15 09:17:52+00', '2026-08-08 11:38:24.632003+00');
INSERT INTO public.invalidated_tokens VALUES (412, '99fd42c8-cae6-4b09-9bb8-4102cfc9e596', '2026-08-15 11:38:24+00', '2026-08-08 13:24:23.537016+00');
INSERT INTO public.invalidated_tokens VALUES (413, 'e63c09f6-9d35-4e85-ad7b-0b0eeeb75a2b', '2026-08-13 03:10:41+00', '2026-08-08 13:56:30.838126+00');
INSERT INTO public.invalidated_tokens VALUES (414, 'bab67d6e-c0a1-4e21-8a16-eebc5b42bd4b', '2026-08-15 13:24:23+00', '2026-08-08 14:31:03.665437+00');
INSERT INTO public.invalidated_tokens VALUES (415, 'efa95668-dcc3-481f-a7da-1cea50be08c2', '2026-08-15 14:31:03+00', '2026-08-08 15:21:39.30777+00');
INSERT INTO public.invalidated_tokens VALUES (416, '14d10a9c-9653-444e-9c49-6391e1f7bd45', '2026-08-15 15:21:39+00', '2026-08-09 03:52:36.333712+00');
INSERT INTO public.invalidated_tokens VALUES (417, '62ae246f-fcc0-4541-a712-d450d51a9508', '2026-08-16 03:52:36+00', '2026-08-09 05:42:44.433987+00');
INSERT INTO public.invalidated_tokens VALUES (418, '51a83f39-0a3f-406f-841e-dc62a302fe4a', '2026-08-16 05:42:44+00', '2026-08-09 06:22:52.620316+00');
INSERT INTO public.invalidated_tokens VALUES (419, '0588db36-d7d8-4575-ad43-31005f788911', '2026-08-16 06:22:52+00', '2026-08-09 06:41:35.377737+00');
INSERT INTO public.invalidated_tokens VALUES (420, '5aa54e87-1c46-4dae-a9de-c0d17aa00d65', '2026-08-12 16:03:44+00', '2026-08-09 06:55:20.109546+00');
INSERT INTO public.invalidated_tokens VALUES (421, 'd208c404-6299-4605-9369-ffa0a2be1ffc', '2026-08-16 06:41:35+00', '2026-08-09 06:57:32.884289+00');
INSERT INTO public.invalidated_tokens VALUES (422, '8100828f-1ac2-43d0-ad89-945284ac1f3c', '2026-08-16 06:57:32+00', '2026-08-09 07:15:16.32486+00');
INSERT INTO public.invalidated_tokens VALUES (423, 'ee0f4e15-f900-4af5-9a48-73663f17fa1c', '2026-08-16 07:15:16+00', '2026-08-09 08:31:16.791476+00');
INSERT INTO public.invalidated_tokens VALUES (424, 'c1d2cf8f-0201-4087-a025-27d1addd2a63', '2026-08-16 08:31:16+00', '2026-08-09 09:44:25.974992+00');
INSERT INTO public.invalidated_tokens VALUES (425, '2691fa8b-f10f-498c-9c8b-a0ef83bb737e', '2026-08-16 09:44:26+00', '2026-08-09 09:59:46.35688+00');
INSERT INTO public.invalidated_tokens VALUES (426, '6f2ab9e0-f506-4ef7-931d-42b1c611a86a', '2026-08-16 09:59:46+00', '2026-08-09 14:09:10.707615+00');
INSERT INTO public.invalidated_tokens VALUES (427, '47f40781-4a3e-48c4-afa2-c9a5588c308b', '2026-08-16 14:09:10+00', '2026-08-09 23:54:19.506683+00');
INSERT INTO public.invalidated_tokens VALUES (428, 'f75d8cf7-e7cd-4c5a-ad47-59b43ee5b608', '2026-08-13 11:05:55+00', '2026-08-10 03:23:03.627453+00');
INSERT INTO public.invalidated_tokens VALUES (429, 'd9eaddd5-220c-42f0-844e-96ca23e07988', '2026-08-15 13:56:30+00', '2026-08-10 04:08:54.594819+00');
INSERT INTO public.invalidated_tokens VALUES (430, 'e7210009-01e9-43ac-83bc-f2a297ed0422', '2026-08-16 23:54:19+00', '2026-08-10 11:13:49.560539+00');
INSERT INTO public.invalidated_tokens VALUES (431, 'f5ba8be0-6693-44f8-b674-d1a680a50b90', '2026-08-17 11:13:49+00', '2026-08-10 11:46:51.132276+00');
INSERT INTO public.invalidated_tokens VALUES (432, 'f9d285a4-6ccf-413e-b47f-69e62a6d7628', '2026-08-17 11:46:51+00', '2026-08-10 12:06:29.301666+00');
INSERT INTO public.invalidated_tokens VALUES (433, '14e92e9c-349b-4c2e-a053-7c1c485e5d7f', '2026-08-17 12:06:29+00', '2026-08-10 17:49:51.789127+00');
INSERT INTO public.invalidated_tokens VALUES (434, '2e8bf3ae-225d-4a0f-a2b9-ec917269e3e2', '2026-08-17 17:49:51+00', '2026-08-11 06:39:28.096516+00');
INSERT INTO public.invalidated_tokens VALUES (435, '3ba83a9d-875e-4aa9-98d7-8f52e68d6980', '2026-08-18 06:39:28+00', '2026-08-11 07:40:44.057183+00');
INSERT INTO public.invalidated_tokens VALUES (436, 'fc53b286-f3a8-4cbc-bd3f-9054a02ebd9a', '2026-08-14 14:45:50+00', '2026-08-11 07:56:57.866645+00');
INSERT INTO public.invalidated_tokens VALUES (437, '1a8fbd18-a4b3-48e6-ab31-1632140cd237', '2026-08-17 03:23:03+00', '2026-08-11 10:18:36.831808+00');
INSERT INTO public.invalidated_tokens VALUES (438, 'ef68173d-e043-4d1e-ace4-072f2a133045', '2026-08-18 07:40:44+00', '2026-08-11 18:10:02.421597+00');
INSERT INTO public.invalidated_tokens VALUES (439, 'd12f3cac-ce75-423b-a59c-9a8f0bda1e88', '2026-08-18 18:10:02+00', '2026-08-12 04:45:43.657204+00');
INSERT INTO public.invalidated_tokens VALUES (440, '7f13ab9d-0574-4cde-b743-a8349eda449b', '2026-08-19 04:45:43+00', '2026-08-12 05:27:31.445093+00');
INSERT INTO public.invalidated_tokens VALUES (441, '6fc07aeb-2666-4cf6-87a9-65e111ab6cd8', '2026-08-19 05:27:31+00', '2026-08-12 05:51:22.210917+00');
INSERT INTO public.invalidated_tokens VALUES (442, '850d9a95-ce7d-4f94-a58e-99e37d9db630', '2026-08-14 07:52:28+00', '2026-08-12 07:38:11.81391+00');
INSERT INTO public.invalidated_tokens VALUES (443, '426d5c6b-43ab-4dd5-8730-817f3df29fc6', '2026-08-19 05:51:22+00', '2026-08-12 08:21:06.721949+00');
INSERT INTO public.invalidated_tokens VALUES (444, '9b5bbc3d-5638-42bf-bc94-618d37178465', '2026-08-19 08:00:51+00', '2026-08-12 08:22:47.990216+00');
INSERT INTO public.invalidated_tokens VALUES (445, '2d70a378-d024-490c-83d9-157f70fdce84', '2026-08-19 08:21:06+00', '2026-08-12 08:51:19.425216+00');
INSERT INTO public.invalidated_tokens VALUES (446, 'c886d899-0c3c-4890-ac24-6c4b5619e1aa', '2026-08-19 08:51:19+00', '2026-08-12 09:08:17.096864+00');
INSERT INTO public.invalidated_tokens VALUES (447, 'c9a8c1e9-cfb3-42b5-9df1-67950a532785', '2026-08-19 07:38:11+00', '2026-08-12 10:09:09.680452+00');
INSERT INTO public.invalidated_tokens VALUES (448, 'a08f3ba4-8399-4980-a6c7-49e4ee5e55ed', '2026-08-19 09:55:23+00', '2026-08-12 11:05:44.427894+00');
INSERT INTO public.invalidated_tokens VALUES (449, '83d996fd-7fec-4922-bccb-df9f3f39d861', '2026-08-19 10:09:09+00', '2026-08-12 11:30:02.717837+00');
INSERT INTO public.invalidated_tokens VALUES (450, 'f45ecd4e-5037-4165-8031-64a16028d0b8', '2026-08-19 11:05:44+00', '2026-08-12 11:57:08.93644+00');
INSERT INTO public.invalidated_tokens VALUES (451, '6768b67b-e174-4765-b7ca-2ea386e03f1d', '2026-08-19 09:08:17+00', '2026-08-12 12:14:15.077052+00');
INSERT INTO public.invalidated_tokens VALUES (452, '8f494b14-d15e-4d56-b00f-fa46a426cc06', '2026-08-19 13:04:32+00', '2026-08-12 13:20:31.867267+00');
INSERT INTO public.invalidated_tokens VALUES (453, 'd518a297-6c41-4b66-83d7-b73bd593e8bf', '2026-08-19 13:20:31+00', '2026-08-12 14:01:03.532462+00');
INSERT INTO public.invalidated_tokens VALUES (454, '390819cf-bd40-4561-9aa8-f340348a1711', '2026-08-16 06:55:20+00', '2026-08-12 15:30:14.996057+00');
INSERT INTO public.invalidated_tokens VALUES (455, '0751d873-5efd-44f0-a6b3-765adfafb461', '2026-08-19 12:14:15+00', '2026-08-12 16:54:18.939847+00');
INSERT INTO public.invalidated_tokens VALUES (456, '038f9bb5-7b35-44b8-96ba-8610a8c4970a', '2026-08-19 15:53:13+00', '2026-08-12 17:18:49.611383+00');
INSERT INTO public.invalidated_tokens VALUES (457, 'b16535f0-7a6e-4292-954e-acecd560d178', '2026-08-19 15:30:15+00', '2026-08-12 17:37:41.109616+00');
INSERT INTO public.invalidated_tokens VALUES (458, '436d6daa-71de-484d-9d87-1e298593a014', '2026-08-19 16:54:18+00', '2026-08-12 19:57:37.648641+00');
INSERT INTO public.invalidated_tokens VALUES (459, '01a3d64f-96ff-449b-9395-4c2d343e45ef', '2026-08-19 11:57:08+00', '2026-08-12 21:09:15.717092+00');
INSERT INTO public.invalidated_tokens VALUES (460, '63b81027-4c52-4ac7-b027-775b0b9aea43', '2026-08-19 11:30:02+00', '2026-08-13 03:54:57.556356+00');
INSERT INTO public.invalidated_tokens VALUES (461, '64891137-f008-43d6-8085-88d1939d4f44', '2026-08-19 08:33:46+00', '2026-08-13 04:16:08.128894+00');
INSERT INTO public.invalidated_tokens VALUES (462, '4456674c-9f35-44b7-a5df-6d593af2d450', '2026-08-17 04:08:54+00', '2026-08-13 04:58:39.574023+00');
INSERT INTO public.invalidated_tokens VALUES (463, 'a0512e02-3c26-46c7-bfa5-fd657b7791ee', '2026-08-19 17:37:41+00', '2026-08-13 05:23:25.289841+00');
INSERT INTO public.invalidated_tokens VALUES (464, 'aee40e19-1534-481d-9d72-030e78e6d9dd', '2026-08-19 19:57:37+00', '2026-08-13 05:29:45.139196+00');
INSERT INTO public.invalidated_tokens VALUES (465, 'cd3d7a2b-ac6d-4fee-8f15-4a477e1d8352', '2026-08-20 05:29:45+00', '2026-08-13 06:23:11.565602+00');
INSERT INTO public.invalidated_tokens VALUES (466, 'daf1ba02-f665-4793-aec7-e8f383fc2e3e', '2026-08-20 04:58:39+00', '2026-08-13 08:15:04.745728+00');
INSERT INTO public.invalidated_tokens VALUES (467, '033a9c64-a09a-4452-9ad9-8f864830a52d', '2026-08-20 03:54:57+00', '2026-08-13 09:18:49.51575+00');
INSERT INTO public.invalidated_tokens VALUES (468, 'dcc50e3a-9409-47ec-9d8f-f9f5270d1c52', '2026-08-19 12:39:29+00', '2026-08-13 09:19:15.701128+00');
INSERT INTO public.invalidated_tokens VALUES (469, '3e77e892-362b-4665-8915-987490b3f130', '2026-08-20 08:15:04+00', '2026-08-13 09:45:59.083504+00');
INSERT INTO public.invalidated_tokens VALUES (470, '2a5378db-bcd8-4c45-a7cc-3959c824e993', '2026-08-20 06:23:11+00', '2026-08-13 12:29:36.59648+00');
INSERT INTO public.invalidated_tokens VALUES (471, '935d3249-a8ec-4e35-a38f-29719dfcffa2', '2026-08-19 11:54:28+00', '2026-08-13 12:37:29.620089+00');
INSERT INTO public.invalidated_tokens VALUES (472, 'eb0941e6-0dbe-4222-85bf-da4b556d8db7', '2026-08-20 12:29:36+00', '2026-08-13 14:30:44.331821+00');
INSERT INTO public.invalidated_tokens VALUES (473, 'a0f5feb7-af1f-4679-be51-6fb1ddd707b0', '2026-08-20 09:18:49+00', '2026-08-13 14:38:24.373111+00');
INSERT INTO public.invalidated_tokens VALUES (474, 'f515c507-34f3-44fe-87b1-b7b98fda3bd5', '2026-08-20 14:07:05+00', '2026-08-13 15:02:37.214609+00');
INSERT INTO public.invalidated_tokens VALUES (475, '7239d736-32f4-4bc1-9946-6d43175df3da', '2026-08-20 14:30:44+00', '2026-08-13 15:16:28.962842+00');
INSERT INTO public.invalidated_tokens VALUES (476, '888d845a-91f1-4c91-8007-6b7b10d44be3', '2026-08-20 15:16:28+00', '2026-08-13 17:07:27.159743+00');
INSERT INTO public.invalidated_tokens VALUES (477, 'bcb10db6-049c-4de9-a16b-c7ecc372a736', '2026-08-20 15:02:37+00', '2026-08-13 17:51:00.893873+00');
INSERT INTO public.invalidated_tokens VALUES (478, 'c3caf868-0a6f-48de-81fb-a9f442623ed5', '2026-08-20 17:07:27+00', '2026-08-13 18:35:05.789797+00');
INSERT INTO public.invalidated_tokens VALUES (479, '9e885411-d1f2-412b-a816-5bdb15ba01d4', '2026-08-20 18:35:05+00', '2026-08-13 18:53:50.808597+00');
INSERT INTO public.invalidated_tokens VALUES (480, 'ea31f8f5-f0c8-4514-94eb-5c78a2943cc7', '2026-08-20 18:53:50+00', '2026-08-13 19:22:21.068498+00');
INSERT INTO public.invalidated_tokens VALUES (481, 'd2b8ae8d-f844-4e47-94d5-f7a5371968de', '2026-08-20 19:22:21+00', '2026-08-14 04:19:25.778+00');
INSERT INTO public.invalidated_tokens VALUES (482, '6eb3eca1-14a2-4b77-8b83-30f071213dd8', '2026-08-21 04:19:25+00', '2026-08-14 04:45:39.648456+00');
INSERT INTO public.invalidated_tokens VALUES (483, 'c340af40-6f1c-4675-b794-ac46bb57a933', '2026-08-21 04:45:39+00', '2026-08-14 06:28:26.335717+00');
INSERT INTO public.invalidated_tokens VALUES (484, '95ec23f1-0314-44b9-89df-37bd1385b43e', '2026-08-19 21:09:15+00', '2026-08-14 06:29:46.864477+00');
INSERT INTO public.invalidated_tokens VALUES (485, '5387796b-92c7-4751-a950-a85df061880a', '2026-08-20 17:51:00+00', '2026-08-14 07:10:35.121588+00');
INSERT INTO public.invalidated_tokens VALUES (486, 'a8496874-f046-4816-a13d-44e5b851174e', '2026-08-21 06:28:26+00', '2026-08-14 07:11:00.220495+00');
INSERT INTO public.invalidated_tokens VALUES (487, 'c1bc4c6d-80f1-4f94-a311-29ae6a9e37fa', '2026-08-21 07:11:00+00', '2026-08-14 07:30:26.177841+00');
INSERT INTO public.invalidated_tokens VALUES (488, 'c3f33dab-2b6e-46e1-868f-d7947004931b', '2026-08-21 07:30:26+00', '2026-08-14 09:13:46.073968+00');
INSERT INTO public.invalidated_tokens VALUES (489, '251833e8-25d0-488b-bb07-770f6605205a', '2026-08-21 06:29:46+00', '2026-08-14 09:43:42.187523+00');
INSERT INTO public.invalidated_tokens VALUES (490, 'e089d67d-21a7-4b70-8078-15981f8e8114', '2026-08-20 14:38:24+00', '2026-08-14 10:34:34.784884+00');
INSERT INTO public.invalidated_tokens VALUES (491, 'e416c5a8-5afd-49e2-bbba-d0c6085261b8', '2026-08-21 09:13:46+00', '2026-08-14 11:32:09.885271+00');
INSERT INTO public.invalidated_tokens VALUES (492, '105b2023-39a8-4646-838e-c50836ea88d4', '2026-08-21 11:32:09+00', '2026-08-14 12:16:32.74122+00');
INSERT INTO public.invalidated_tokens VALUES (493, 'c7bb8d96-bc04-457b-83e3-e097dfb547e2', '2026-08-21 07:10:35+00', '2026-08-14 12:21:23.567703+00');
INSERT INTO public.invalidated_tokens VALUES (494, 'dc810246-57c4-4ac2-a08a-73bb3f05b517', '2026-08-21 12:16:32+00', '2026-08-14 12:43:55.986455+00');
INSERT INTO public.invalidated_tokens VALUES (495, '3f93539c-24fd-41a9-abb4-2214964eb445', '2026-08-21 12:43:56+00', '2026-08-14 13:32:45.090355+00');
INSERT INTO public.invalidated_tokens VALUES (496, '16416005-9954-4cf6-add5-fa67ffcaf313', '2026-08-20 12:37:29+00', '2026-08-14 13:44:21.690839+00');
INSERT INTO public.invalidated_tokens VALUES (497, '1b58d304-8da4-406d-a4df-ff15f173b663', '2026-08-20 17:39:16+00', '2026-08-14 14:44:05.38571+00');
INSERT INTO public.invalidated_tokens VALUES (498, '6d85fafa-73ce-47a7-b289-eb74dae6a3f9', '2026-08-21 15:54:14+00', '2026-08-14 16:12:39.952004+00');
INSERT INTO public.invalidated_tokens VALUES (499, '09f1bdd7-950e-4f3a-8912-64c12c0ca324', '2026-08-21 10:34:34+00', '2026-08-14 16:43:17.12825+00');
INSERT INTO public.invalidated_tokens VALUES (500, 'f5e9f35e-4574-445c-83f7-6bf37ce3f319', '2026-08-21 16:12:40+00', '2026-08-14 16:54:03.761165+00');
INSERT INTO public.invalidated_tokens VALUES (501, 'e360e371-daf0-4fd1-b295-bd6be5768272', '2026-08-21 16:54:03+00', '2026-08-14 16:54:03.832964+00');
INSERT INTO public.invalidated_tokens VALUES (502, '292bddbe-2582-4c17-9785-d1216d7c378d', '2026-08-21 12:21:23+00', '2026-08-14 19:11:50.650168+00');
INSERT INTO public.invalidated_tokens VALUES (503, '7ccdfe77-61d2-43dd-8b29-f0b336cdf361', '2026-08-21 09:43:42+00', '2026-08-15 02:06:31.058599+00');
INSERT INTO public.invalidated_tokens VALUES (504, 'a2d2cc34-eda9-4b72-b958-8ded6c264cec', '2026-08-21 13:44:21+00', '2026-08-15 06:40:50.78516+00');
INSERT INTO public.invalidated_tokens VALUES (505, 'cd555dd5-addc-4969-b2da-902d3cf1297e', '2026-08-21 16:54:03+00', '2026-08-15 07:21:31.735682+00');
INSERT INTO public.invalidated_tokens VALUES (506, 'd43c6064-1b28-4463-8bd6-428a80fdd230', '2026-08-22 06:40:50+00', '2026-08-15 07:22:02.159448+00');
INSERT INTO public.invalidated_tokens VALUES (507, 'fc790ea5-b2b2-405f-8b76-fbe6c1a00257', '2026-08-21 19:11:50+00', '2026-08-15 07:28:48.684956+00');
INSERT INTO public.invalidated_tokens VALUES (508, '19ea2904-d3b9-4cba-a5f7-a9488f40d32d', '2026-08-22 07:21:31+00', '2026-08-15 07:43:36.114321+00');
INSERT INTO public.invalidated_tokens VALUES (509, '8700f2a7-fe6a-4b01-a2ff-0b8782f77ebd', '2026-08-22 07:43:36+00', '2026-08-15 08:04:18.399791+00');
INSERT INTO public.invalidated_tokens VALUES (510, '3e769f8e-1985-4739-8c05-18dd2e4e7fdd', '2026-08-20 04:16:08+00', '2026-08-15 08:55:46.138571+00');
INSERT INTO public.invalidated_tokens VALUES (511, '1b8b273e-5329-4acf-8eba-5535e281f143', '2026-08-22 08:04:18+00', '2026-08-15 09:14:05.092394+00');
INSERT INTO public.invalidated_tokens VALUES (512, 'c730467d-5057-4af6-91c7-aee98e7d1586', '2026-08-21 14:44:05+00', '2026-08-15 09:33:52.580972+00');
INSERT INTO public.invalidated_tokens VALUES (513, '885ce006-6790-42d6-85f5-cf682252bd41', '2026-08-22 07:22:02+00', '2026-08-15 09:42:05.335091+00');
INSERT INTO public.invalidated_tokens VALUES (514, '3732de14-add6-4e7a-b653-30a350f95aa4', '2026-08-21 16:43:17+00', '2026-08-15 09:46:14.937915+00');
INSERT INTO public.invalidated_tokens VALUES (515, '522170ae-5436-48a4-8ead-7ac739faf129', '2026-08-22 09:33:52+00', '2026-08-15 11:32:00.791238+00');
INSERT INTO public.invalidated_tokens VALUES (516, '9a57e06d-6450-42dd-9691-e5cc584a5437', '2026-08-19 17:18:49+00', '2026-08-15 11:43:36.097512+00');
INSERT INTO public.invalidated_tokens VALUES (517, 'e5108cce-ef0e-4659-bbad-c60ddba7dcfb', '2026-08-22 07:28:48+00', '2026-08-15 13:00:38.020404+00');
INSERT INTO public.invalidated_tokens VALUES (518, '92587b12-358c-4549-844f-30ac66b0145a', '2026-08-20 09:19:15+00', '2026-08-15 13:24:46.788653+00');
INSERT INTO public.invalidated_tokens VALUES (519, '3928404b-f507-43ef-9188-090a5e0ba998', '2026-08-22 09:46:14+00', '2026-08-15 13:31:24.28229+00');
INSERT INTO public.invalidated_tokens VALUES (520, '534e4ac5-0179-4730-bb7b-fdaa19da00e6', '2026-08-22 13:26:46+00', '2026-08-15 14:16:13.733898+00');
INSERT INTO public.invalidated_tokens VALUES (521, '10438d02-2a14-4993-9bb5-04ff4cc9a853', '2026-08-22 13:00:38+00', '2026-08-15 14:19:10.734852+00');
INSERT INTO public.invalidated_tokens VALUES (522, '86dcaab3-98e1-4f25-8079-9fee6c8d37ef', '2026-08-22 11:43:36+00', '2026-08-15 14:38:25.864101+00');
INSERT INTO public.invalidated_tokens VALUES (523, 'b65a9c7e-2bf4-4fe7-840a-0a3524a211e4', '2026-08-20 05:23:25+00', '2026-08-15 14:39:09.856906+00');
INSERT INTO public.invalidated_tokens VALUES (524, 'dfe7577b-a1c5-4336-bf4f-d425ab4148d2', '2026-08-22 14:38:25+00', '2026-08-15 15:21:01.32721+00');
INSERT INTO public.invalidated_tokens VALUES (525, '4e903c43-edfb-4cbd-85fd-79ce6538da67', '2026-08-22 14:39:09+00', '2026-08-15 16:24:46.728543+00');
INSERT INTO public.invalidated_tokens VALUES (526, '6ed93e3d-54e5-4c70-81f9-fb2f68086f70', '2026-08-22 09:14:05+00', '2026-08-15 16:31:51.385851+00');
INSERT INTO public.invalidated_tokens VALUES (527, 'c6a84fe3-7e12-460e-8f76-437108db082f', '2026-08-22 06:51:58+00', '2026-08-15 16:36:01.801951+00');
INSERT INTO public.invalidated_tokens VALUES (528, 'da29fb26-681e-4a84-b5cf-8d3a70af3949', '2026-08-22 11:32:00+00', '2026-08-15 16:36:44.35458+00');
INSERT INTO public.invalidated_tokens VALUES (529, 'fc00600a-3336-4791-9f8f-0fe8e591c689', '2026-08-22 13:31:24+00', '2026-08-15 16:39:29.84379+00');
INSERT INTO public.invalidated_tokens VALUES (530, '3052cb92-cf3b-484a-b8a2-1a2d432d6fe5', '2026-08-22 14:19:10+00', '2026-08-15 16:56:27.667755+00');
INSERT INTO public.invalidated_tokens VALUES (531, 'b20cf773-0121-4b07-9025-49aebf4370f5', '2026-08-22 16:31:51+00', '2026-08-15 17:24:01.592329+00');
INSERT INTO public.invalidated_tokens VALUES (532, '98070194-bd8a-4e5f-b852-07d5ccdc5f3d', '2026-08-22 16:56:27+00', '2026-08-15 18:04:13.516113+00');
INSERT INTO public.invalidated_tokens VALUES (533, 'ac4a912d-126c-4819-96d3-96dedbefeb4e', '2026-08-22 16:36:44+00', '2026-08-15 18:05:34.654219+00');
INSERT INTO public.invalidated_tokens VALUES (534, 'e9b2c1a6-11be-4a3c-9773-b9f3608ba698', '2026-08-22 17:24:01+00', '2026-08-15 18:06:56.23187+00');
INSERT INTO public.invalidated_tokens VALUES (535, '0c5588f5-8deb-4dec-9d53-369467eadd80', '2026-08-22 16:24:46+00', '2026-08-15 18:20:31.929397+00');
INSERT INTO public.invalidated_tokens VALUES (536, 'b374667d-73b3-48e8-9150-40329bd0fe1f', '2026-08-22 08:55:46+00', '2026-08-15 18:54:53.379986+00');
INSERT INTO public.invalidated_tokens VALUES (537, 'c752d4d1-1d55-4d79-a4d1-661039801794', '2026-08-22 02:06:31+00', '2026-08-15 18:55:22.24506+00');
INSERT INTO public.invalidated_tokens VALUES (538, 'd5feee31-0776-409b-a087-2eeb18037331', '2026-08-20 07:53:09+00', '2026-08-15 20:17:11.307134+00');
INSERT INTO public.invalidated_tokens VALUES (539, '0cd973fd-ab36-480e-b54f-812b5547ffe9', '2026-08-22 20:17:11+00', '2026-08-15 21:45:17.681839+00');
INSERT INTO public.invalidated_tokens VALUES (540, '1aa2d5c0-8674-4c8f-ac5f-8412ead9d90f', '2026-08-22 21:45:17+00', '2026-08-16 01:07:32.743983+00');
INSERT INTO public.invalidated_tokens VALUES (541, '699e9eb8-d249-4749-9863-a7c82e431a70', '2026-08-22 16:36:01+00', '2026-08-16 01:11:10.646196+00');
INSERT INTO public.invalidated_tokens VALUES (542, '66e28c9f-f3b2-40c8-b7ff-e1813fc4cd09', '2026-08-23 01:07:32+00', '2026-08-16 01:25:24.303742+00');
INSERT INTO public.invalidated_tokens VALUES (543, 'b9599184-4447-4b2c-8cbc-524bec2438da', '2026-08-22 20:19:44+00', '2026-08-16 01:25:32.232689+00');
INSERT INTO public.invalidated_tokens VALUES (544, '047b13f0-6377-4a74-8d88-694625f5b3c4', '2026-08-22 18:06:56+00', '2026-08-16 01:32:50.548784+00');
INSERT INTO public.invalidated_tokens VALUES (545, '5065a006-3204-49d7-bd8e-4300ce4fb8f9', '2026-08-23 01:25:24+00', '2026-08-16 01:49:50.639738+00');
INSERT INTO public.invalidated_tokens VALUES (546, '5d636cec-5744-4a21-98c6-05121489340f', '2026-08-23 01:25:32+00', '2026-08-16 01:49:52.382552+00');
INSERT INTO public.invalidated_tokens VALUES (547, '0f13a821-eead-4824-b415-17809d710a08', '2026-08-23 01:32:50+00', '2026-08-16 01:57:47.538552+00');
INSERT INTO public.invalidated_tokens VALUES (548, 'a1f7c465-3ad0-4145-b314-a774b7562f6d', '2026-08-22 18:54:53+00', '2026-08-16 02:11:05.349834+00');
INSERT INTO public.invalidated_tokens VALUES (549, '2fcad568-9c77-4887-b7fd-a04996d34fb3', '2026-08-23 01:49:52+00', '2026-08-16 02:18:10.726744+00');
INSERT INTO public.invalidated_tokens VALUES (550, 'a2d2116f-386b-4a99-ba72-fef53ed3c0f7', '2026-08-22 18:20:31+00', '2026-08-16 02:22:18.51615+00');
INSERT INTO public.invalidated_tokens VALUES (551, '927aba82-aca6-43a5-875f-ff976dfd6e0f', '2026-08-22 16:39:29+00', '2026-08-16 02:28:12.417522+00');
INSERT INTO public.invalidated_tokens VALUES (552, 'aeb17a9c-6bdc-4198-8bad-fbbd0014fae3', '2026-08-23 01:57:47+00', '2026-08-16 02:41:52.566349+00');
INSERT INTO public.invalidated_tokens VALUES (553, 'bb7ef054-b115-4602-b2b8-2b3a48f3129b', '2026-08-23 02:11:05+00', '2026-08-16 02:47:07.196097+00');
INSERT INTO public.invalidated_tokens VALUES (554, 'fbd4b829-6d69-436f-87a8-72d60a045cbb', '2026-08-23 01:49:50+00', '2026-08-16 02:53:20.160026+00');
INSERT INTO public.invalidated_tokens VALUES (555, '848358c3-3778-4ce9-85ec-2bac4e174bc6', '2026-08-23 02:18:10+00', '2026-08-16 02:53:21.267619+00');
INSERT INTO public.invalidated_tokens VALUES (556, 'ce91a09e-cf31-477c-a1ff-c9b69c3a6e99', '2026-08-23 02:30:45+00', '2026-08-16 02:53:48.966324+00');
INSERT INTO public.invalidated_tokens VALUES (557, '8c8faf0b-008a-4e95-972d-6768a263b76a', '2026-08-22 18:05:34+00', '2026-08-16 02:54:45.497812+00');
INSERT INTO public.invalidated_tokens VALUES (558, 'ea79a7ea-9178-4dff-a7cd-c35ffb8524ea', '2026-08-23 02:41:52+00', '2026-08-16 03:17:38.136699+00');
INSERT INTO public.invalidated_tokens VALUES (559, '25def28c-ff94-440e-a47e-ea83b5c6b781', '2026-08-23 02:22:18+00', '2026-08-16 03:40:01.911343+00');
INSERT INTO public.invalidated_tokens VALUES (560, '463ced29-af2b-4a0b-884a-6388a51ac5ec', '2026-08-23 02:28:12+00', '2026-08-16 03:45:08.781473+00');
INSERT INTO public.invalidated_tokens VALUES (561, '91b2354d-1c8e-423c-911e-45a81cdf5327', '2026-08-22 18:04:13+00', '2026-08-16 03:55:40.955697+00');
INSERT INTO public.invalidated_tokens VALUES (562, 'db3ccc5c-b072-443d-8c9e-6f601594daaa', '2026-08-22 14:16:13+00', '2026-08-16 04:38:23.553001+00');
INSERT INTO public.invalidated_tokens VALUES (563, '98b76771-d7b6-49fe-8a83-523fd22ea25d', '2026-08-23 03:17:38+00', '2026-08-16 05:43:02.973168+00');
INSERT INTO public.invalidated_tokens VALUES (564, 'b8239823-d18b-4ddc-a1a5-9b3ea7bbf615', '2026-08-23 05:43:02+00', '2026-08-16 06:09:07.52554+00');
INSERT INTO public.invalidated_tokens VALUES (565, '1b11c42d-cfd2-4751-85e6-843dd7bcc972', '2026-08-22 14:44:34+00', '2026-08-16 09:28:12.407668+00');
INSERT INTO public.invalidated_tokens VALUES (566, '60d055a7-2e45-44b6-b302-1bfa6d2bbe11', '2026-08-22 18:55:22+00', '2026-08-16 09:38:47.803132+00');
INSERT INTO public.invalidated_tokens VALUES (567, '709fedcb-a8dd-40d2-858b-4dc03c60f0db', '2026-08-23 02:47:07+00', '2026-08-16 10:16:49.971872+00');
INSERT INTO public.invalidated_tokens VALUES (568, '0a18d0c7-50d4-4d73-a2f8-2670cb72758a', '2026-08-18 07:56:57+00', '2026-08-18 04:34:13.501855+00');
INSERT INTO public.invalidated_tokens VALUES (569, 'c6f53dea-1b29-45cf-87cc-9a9dff56f3c4', '2026-08-20 09:45:59+00', '2026-08-18 19:44:49.21499+00');
INSERT INTO public.invalidated_tokens VALUES (570, '34885f25-226a-460f-a273-2e0b492a6a42', '2026-08-23 04:38:23+00', '2026-08-19 12:42:59.322924+00');
INSERT INTO public.invalidated_tokens VALUES (571, '220b8ef4-9b8c-4980-a38c-23d25f6ae477', '2026-08-26 12:42:59+00', '2026-08-20 03:36:10.755924+00');
INSERT INTO public.invalidated_tokens VALUES (572, '08bb929b-9064-4f60-8f37-82cab3d78bc9', '2026-08-27 03:36:10+00', '2026-08-20 13:38:36.890499+00');
INSERT INTO public.invalidated_tokens VALUES (573, 'df65bb88-e817-4e41-a4cd-3a14cf56de4e', '2026-08-27 13:38:36+00', '2026-08-21 13:35:29.071707+00');
INSERT INTO public.invalidated_tokens VALUES (574, 'c55a5c13-d1fb-43bc-ac32-6ecf857ec1d0', '2026-08-28 13:35:29+00', '2026-08-21 13:53:30.818803+00');
INSERT INTO public.invalidated_tokens VALUES (575, 'a6a36518-f469-4e99-b4ee-5972dba28213', '2026-08-23 03:40:01+00', '2026-08-21 15:06:58.770372+00');
INSERT INTO public.invalidated_tokens VALUES (576, '258e72a8-22b8-4055-b887-317d77d0c585', '2026-08-28 15:06:58+00', '2026-08-21 15:29:53.454113+00');
INSERT INTO public.invalidated_tokens VALUES (577, '2b2e9226-61e5-49a7-b1fa-601e57c34063', '2026-08-28 13:53:30+00', '2026-08-22 10:47:28.008505+00');
INSERT INTO public.invalidated_tokens VALUES (578, '1a85b989-8286-4083-9342-15f2712e62d6', '2026-08-23 02:54:45+00', '2026-08-22 15:26:12.801388+00');


--
-- TOC entry 4295 (class 0 OID 16845)
-- Dependencies: 243
-- Data for Name: lesson_comments; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4297 (class 0 OID 16855)
-- Dependencies: 245
-- Data for Name: lesson_problems; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4299 (class 0 OID 16860)
-- Dependencies: 247
-- Data for Name: lesson_progress; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4301 (class 0 OID 16865)
-- Dependencies: 249
-- Data for Name: lessons; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4303 (class 0 OID 16878)
-- Dependencies: 251
-- Data for Name: online_judge_problems; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.online_judge_problems VALUES (5, 'Tìm số nguyên tố tiếp theo', 'Cho một số nguyên dương N. Hãy tìm số nguyên tố nhỏ nhất lớn hơn N.', 'Một số nguyên dương N (1 <= N <= 10^6).', 'Số nguyên tố nhỏ nhất lớn hơn N.', 'N <= 1,000,000', '14', '17', 'Bắt đầu kiểm tra từ N + 1, tăng dần và viết hàm kiểm tra số nguyên tố.', 'CONTEST', 'EASY', true, 2, '2026-06-13 16:31:04.84462+00', '2026-06-18 18:30:09.111213+00', 18, 2000, 128000, true, 19, 9, 10.00);
INSERT INTO public.online_judge_problems VALUES (6, 'Ước số chung lớn nhất (GCD)', 'Tìm ước số chung lớn nhất của hai số nguyên dương A và B.', 'Một dòng chứa hai số nguyên dương A và B (1 <= A, B <= 10^9).', 'Ước số chung lớn nhất của A và B.', 'A, B <= 10^9', '12 18', '6', 'Sử dụng thuật toán Euclid tìm ước chung lớn nhất để đạt hiệu năng tối ưu.', 'CONTEST', 'EASY', true, 2, '2026-06-13 16:31:04.853447+00', '2026-06-18 18:05:06.264076+00', 2, 2000, 128000, true, 35, 6, 10.00);
INSERT INTO public.online_judge_problems VALUES (11, 'Sắp xếp mảng số nguyên', 'Cho một mảng gồm N số nguyên. Hãy sắp xếp mảng đó theo thứ tự tăng dần.', 'Dòng đầu chứa N (1 <= N <= 1000).
Dòng thứ hai chứa N số nguyên phân tách bởi dấu cách.', 'In ra mảng sau khi sắp xếp, các phần tử cách nhau bởi dấu cách.', 'N <= 1000', '5
4 2 5 1 3', '1 2 3 4 5', 'Sử dụng các thuật toán sắp xếp cơ bản (Bubble sort, Selection sort) hoặc hàm có sẵn Arrays.sort() trong Java.', 'LESSON', 'MEDIUM', true, 2, '2026-06-13 16:31:04.893251+00', '2026-06-20 19:54:00.86472+00', 2, 2000, 128000, true, 0, 0, 20.00);
INSERT INTO public.online_judge_problems VALUES (9, 'Tính giai thừa số nguyên', 'Nhập vào số nguyên dương N. Tính N! (giai thừa của N).', 'Một số nguyên dương N (1 <= N <= 15).', 'Giá trị N!.', 'N <= 15', '5', '120', 'Sử dụng vòng lặp hoặc đệ quy. Chú ý kiểu dữ liệu trả về vì giai thừa tăng rất nhanh.', 'LESSON', 'EASY', true, 2, '2026-06-13 16:31:04.884805+00', '2026-06-18 16:44:11.130829+00', 2, 2000, 128000, true, 1, 0, 10.00);
INSERT INTO public.online_judge_problems VALUES (8, 'Nhập xuất cơ bản', 'Nhập vào một chuỗi tên từ bàn phím và in ra câu chào ''Hello [tên]''.', 'Một dòng chứa chuỗi ký tự biểu diễn tên.', 'In ra ''Hello '' nối tiếp với tên vừa nhập.', 'Tên không chứa dấu cách, độ dài không quá 100.', 'Thanh', 'Hello Thanh', 'Sử dụng Scanner hoặc BufferedReader để nhập dữ liệu.', 'LESSON', 'EASY', true, 2, '2026-06-13 16:31:04.873265+00', '2026-06-18 16:44:11.130829+00', 2, 2000, 128000, true, 2, 2, 10.00);
INSERT INTO public.online_judge_problems VALUES (10, 'Đảo ngược chuỗi ký tự', 'Cho một chuỗi ký tự S. Hãy in ra chuỗi đảo ngược của chuỗi S.', 'Một chuỗi ký tự S bất kỳ.', 'Chuỗi S sau khi đảo ngược.', 'Độ dài chuỗi S <= 100', 'java', 'avaj', 'Có thể sử dụng StringBuilder.reverse() trong Java để giải quyết nhanh chóng.', 'LESSON', 'EASY', true, 2, '2026-06-13 16:31:04.889386+00', '2026-06-18 16:44:11.130829+00', 2, 2000, 128000, true, 0, 0, 10.00);
INSERT INTO public.online_judge_problems VALUES (21, 'Plus One', 'You are given a large integer represented as an integer array of digits. The digits are ordered from most significant to least significant in left-to-right order. The large integer does not contain any leading 0''s. Increment the large integer by one and return the resulting array of digits.', 'First line contains an integer N (the number of digits).
Second line contains N space-separated integers representing the digits.', 'Print N or N+1 space-separated integers representing the incremented digits.', '1 <= N <= 100
0 <= digits[i] <= 9', '3
1 2 3', '1 2 4', 'Start from the last digit, increment it. If it becomes 10, carry the 1 to the next digit.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.814297+00', '2026-06-21 12:07:34.814297+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (24, 'Valid Palindrome', 'Given a string S, return true if it is a palindrome, or false otherwise. A phrase is a palindrome if, after converting all uppercase characters into lowercase characters and removing all non-alphanumeric characters, it reads the same forward and backward.', 'A single line containing the string S.', 'Print true if S is a valid palindrome, otherwise false.', '1 <= length of S <= 2 * 10^5
S consists of printable ASCII characters.', 'A man, a plan, a canal: Panama', 'true', 'Use two pointers, one at the beginning and one at the end. Move them inward, skipping non-alphanumeric characters.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.816307+00', '2026-06-21 12:07:34.816307+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (13, 'Sum of 3 number', 'Sum of 3 number', 'Nhập vào 3 số a, b và c', 'In ra tổng của 3 số vừa nhập', '-10^9 <= a <= b <= c <= 10^9', '1 2 3', '6', '', 'PRACTICE', 'EASY', true, 3, '2026-06-21 10:02:38.763143+00', '2026-08-09 05:54:19.869915+00', 100, 1000, 262144, true, 9, 4, 10.00);
INSERT INTO public.online_judge_problems VALUES (20, 'Length of Last Word', 'Given a string S consisting of words and spaces, return the length of the last word in the string. A word is a maximal substring consisting of non-space characters only.', 'A single line containing the string S.', 'Print the length of the last word.', '1 <= length of S <= 10^4
S consists of only English letters and spaces.', 'Hello World', '5', 'Trim the string to remove trailing spaces, then count characters from the end until you hit a space.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.813811+00', '2026-08-14 17:04:52.735054+00', 10, 2000, 128000, true, 4, 3, 100.00);
INSERT INTO public.online_judge_problems VALUES (2, 'Tính tổng hai số nguyên', 'Viết chương trình nhận vào hai số nguyên a và b từ bàn phím. In ra tổng của hai số đó.', 'Một dòng chứa hai số nguyên a và b (-10^9 <= a, b <= 10^9).', 'Một số nguyên duy nhất là tổng của a và b.', 'Thời gian chạy: 1s, Bộ nhớ: 64MB', '3 5', '8', 'Sử dụng kiểu dữ liệu long nếu tổng vượt quá giới hạn của kiểu int.', 'PRACTICE', 'EASY', true, 2, '2026-06-13 16:31:04.823028+00', '2026-08-08 15:27:52.90366+00', 100, 2000, 128000, true, 75, 54, 10.00);
INSERT INTO public.online_judge_problems VALUES (3, 'Tìm số lớn nhất trong mảng', 'Cho một mảng gồm N số nguyên. Hãy tìm số có giá trị lớn nhất trong mảng.', 'Dòng đầu tiên chứa số nguyên N (1 <= N <= 10^5).
Dòng thứ hai chứa N số nguyên phân tách bởi dấu cách.', 'In ra số lớn nhất tìm được.', 'N <= 100,000', '5
1 5 3 9 2', '9', 'Khởi tạo giá trị max bằng phần tử đầu tiên, sau đó duyệt qua toàn bộ mảng để cập nhật max.', 'PRACTICE', 'EASY', true, 2, '2026-06-13 16:31:04.837773+00', '2026-08-09 05:47:02.895308+00', 2, 2000, 128000, true, 15, 11, 10.00);
INSERT INTO public.online_judge_problems VALUES (22, 'Climbing Stairs', 'You are climbing a staircase. It takes N steps to reach the top. Each time you can either climb 1 or 2 steps. In how many distinct ways can you climb to the top?', 'A single line containing the integer N.', 'Print the number of distinct ways to reach the top.', '1 <= N <= 45', '3', '3', 'This problem behaves like the Fibonacci sequence. The number of ways to reach step i is the sum of ways to reach step i-1 and i-2.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.814773+00', '2026-08-14 06:29:04.134187+00', 10, 2000, 128000, true, 3, 3, 100.00);
INSERT INTO public.online_judge_problems VALUES (15, 'Palindrome Number', 'Given an integer X, determine if X is a palindrome. An integer is a palindrome when it reads the same backward as forward.', 'A single line containing the integer X.', 'Print true if X is a palindrome, otherwise print false.', '-2^31 <= X <= 2^31 - 1', '121', 'true', 'Try reversing the entire number or comparing digit by digit. Be careful with negative numbers.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.804654+00', '2026-06-21 12:07:34.804654+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (16, 'Valid Parentheses', 'Given a string S containing only the characters ''('', '')'', ''{'', ''}'', ''['' and '']'', determine if the input string is valid.
An input string is valid if:
1. Open brackets must be closed by the same type of brackets.
2. Open brackets must be closed in the correct order.', 'A single line containing the parenthesized string S.', 'Print true if S is valid, otherwise print false.', '1 <= length of S <= 10^4', '()[]{}', 'true', 'Use a stack to keep track of open brackets. Push when you see open brackets, pop and check when you see closed ones.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.809717+00', '2026-06-21 12:07:34.809717+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (18, 'Search Insert Position', 'Given a sorted array of distinct integers and a target value, return the index if the target is found. If not, return the index where it would be if it were inserted in order.', 'First line contains N (size of array) and T (target value).
Second line contains N space-separated distinct sorted integers.', 'Print the index of the target or its insertion position.', '1 <= N <= 10^4
-10^4 <= nums[i], target <= 10^4', '4 5
1 3 5 6', '2', 'Try using binary search to achieve O(log N) runtime complexity.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.812526+00', '2026-06-21 12:07:34.812526+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (19, 'Maximum Subarray', 'Given an integer array nums, find the contiguous subarray (containing at least one number) which has the largest sum and return its sum.', 'First line contains N (size of array).
Second line contains N space-separated integers.', 'Print the maximum subarray sum.', '1 <= N <= 10^5
-10^4 <= nums[i] <= 10^4', '9
-2 1 -3 4 -1 2 1 -5 4', '6', 'Kadane''s algorithm is an elegant O(N) dynamic programming solution.', 'PRACTICE', 'MEDIUM', true, 3, '2026-06-21 12:07:34.813131+00', '2026-06-21 12:07:34.813131+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (27, 'Fizz Buzz', 'Given an integer N, print a list of strings representing Fizz Buzz up to N.
For values 1 to N:
- Print ''FizzBuzz'' if the number is divisible by both 3 and 5.
- Print ''Fizz'' if the number is divisible by 3.
- Print ''Buzz'' if the number is divisible by 5.
- Print the number itself as a string otherwise.', 'A single line containing the integer N.', 'Print N lines, each containing the Fizz Buzz value from 1 to N.', '1 <= N <= 10^4', '5', '1
2
Fizz
4
Buzz', 'Check divisibility by 15 first, or check 3 and 5 separately and concatenate strings.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.819376+00', '2026-06-21 12:07:34.819376+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (31, 'Longest Substring Without Repeating Characters', 'Given a string S, find the length of the longest substring without repeating characters.', 'A single line containing the string S.', 'Print the length of the longest substring.', '0 <= length of S <= 5 * 10^4
S consists of English letters, digits, symbols and spaces.', 'abcabcbb', '3', 'Use a sliding window approach with two pointers and a hash map to record the last seen index of each character.', 'CONTEST', 'MEDIUM', true, 3, '2026-06-21 12:07:34.824852+00', '2026-06-21 12:07:34.824852+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (33, 'House Robber', 'You are a professional robber planning to rob houses along a street. Each house has a certain amount of money stashed, the only constraint stopping you from robbing each of them is that adjacent houses have security systems connected and it will automatically contact the police if two adjacent houses were broken into on the same night. Given an integer array representing the amount of money of each house, return the maximum amount of money you can rob tonight without alerting the police.', 'First line contains N (the number of houses).
Second line contains N space-separated integers representing the stashed money of each house.', 'Print the maximum amount of money you can rob.', '1 <= N <= 100
0 <= nums[i] <= 400', '4
1 2 3 1', '4', 'Let dp[i] be the max money robbed from the first i houses. dp[i] = max(dp[i-1], dp[i-2] + nums[i]).', 'CONTEST', 'MEDIUM', true, 3, '2026-06-21 12:07:34.826322+00', '2026-06-21 12:07:34.826322+00', 10, 2000, 128000, true, 0, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (28, 'Power of Two', 'Given an integer N, return true if it is a power of two. Otherwise, return false. An integer N is a power of two if there exists an integer X such that N == 2^X.', 'A single line containing the integer N.', 'Print true if N is a power of two, otherwise false.', '-2^31 <= N <= 2^31 - 1', '16', 'true', 'In binary, a power of two has exactly one set bit. You can use (N > 0) && (N & (N - 1)) == 0 to check.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.820056+00', '2026-06-24 01:33:42.551912+00', 10, 2000, 128000, true, 5, 1, 100.00);
INSERT INTO public.online_judge_problems VALUES (17, 'Merge Two Sorted Arrays', 'Given two sorted integer arrays arr1 and arr2 of sizes N and M respectively, merge them into a single sorted array.', 'First line contains N and M (the sizes of the two arrays).
Second line contains N space-separated integers representing arr1.
Third line contains M space-separated integers representing arr2.', 'Print N + M space-separated integers representing the merged sorted array.', '1 <= N, M <= 1000
-10^9 <= arr1[i], arr2[i] <= 10^9', '3 3
1 3 5
2 4 6', '1 2 3 4 5 6', 'Use two pointers, one for each array, to pick the smaller element at each step.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.811122+00', '2026-06-23 13:43:03.183144+00', 10, 2000, 128000, true, 2, 2, 100.00);
INSERT INTO public.online_judge_problems VALUES (26, 'Fibonacci Number', 'The Fibonacci numbers, commonly denoted F(n), form a sequence called the Fibonacci sequence, such that each number is the sum of the two preceding ones, starting from 0 and 1. Given N, calculate F(N).', 'A single line containing the integer N.', 'Print the N-th Fibonacci number.', '0 <= N <= 30', '4', '3', 'Compute iteratively using two variables to avoid exponential recursion stack limits.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.817933+00', '2026-08-09 09:59:50.680222+00', 10, 2000, 128000, true, 1, 1, 100.00);
INSERT INTO public.online_judge_problems VALUES (25, 'Single Number', 'Given a non-empty array of integers nums, every element appears twice except for one. Find that single one. You must implement a solution with a linear runtime complexity and use only constant extra space.', 'First line contains N (size of array).
Second line contains N space-separated integers representing the array.', 'Print the single number.', '1 <= N <= 3 * 10^4
-3 * 10^4 <= nums[i] <= 3 * 10^4', '5
4 1 2 1 2', '4', 'XORing a number with itself yields 0. XORing all elements together will leave only the single number.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.81682+00', '2026-08-09 10:03:43.695989+00', 10, 2000, 128000, true, 1, 1, 100.00);
INSERT INTO public.online_judge_problems VALUES (30, '3Sum', 'Given an integer array nums, return all unique triplets [nums[i], nums[j], nums[k]] such that i != j, i != k, and j != k, and nums[i] + nums[j] + nums[k] == 0. The output triplets must be printed in ascending order lexicographically, with one triplet per line.', 'First line contains an integer N (the size of nums array).
Second line contains N space-separated integers representing the array.', 'Print each triplet on a separate line as space-separated integers. The triplets themselves should be sorted, and the entire set of triplets should be sorted ascending lexicographically.', '3 <= N <= 3000
-10^5 <= nums[i] <= 10^5', '6
-1 0 1 2 -1 -4', '-1 -1 2
-1 0 1', 'Sort the array first. Then, iterate through the array and use a two-pointer approach to find the other two numbers.', 'CONTEST', 'MEDIUM', true, 3, '2026-06-21 12:07:34.824262+00', '2026-06-24 03:24:43.844204+00', 10, 2000, 128000, true, 1, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (29, 'Container With Most Water', 'You are given an integer array height of length N. There are N vertical lines drawn such that the two endpoints of the i-th line are (i, 0) and (i, height[i]). Find two lines that together with the x-axis form a container, such that the container contains the most water. Return the maximum amount of water a container can store.', 'First line contains an integer N (the size of height array).
Second line contains N space-separated integers representing the height values.', 'Print the maximum amount of water.', '2 <= N <= 10^5
0 <= height[i] <= 10^4', '9
1 8 6 2 5 4 8 3 7', '49', 'Use a two-pointer approach, starting from the left and right boundary. Always shrink the side with smaller height.', 'CONTEST', 'MEDIUM', true, 3, '2026-06-21 12:07:34.820855+00', '2026-06-24 03:25:26.63137+00', 10, 2000, 128000, true, 1, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (32, 'Subarray Sum Equals K', 'Given an array of integers nums and an integer K, return the total number of continuous subarrays whose sum equals to K.', 'First line contains N (size of array) and K (target sum).
Second line contains N space-separated integers representing the array.', 'Print the number of subarrays whose sum is K.', '1 <= N <= 2 * 10^4
-1000 <= nums[i] <= 1000
-10^7 <= K <= 10^7', '3 2
1 1 1', '2', 'Use a prefix sum map to keep track of prefix sums seen so far. The number of subarrays ending at index i with sum K is prefix_sum[i] - K.', 'CONTEST', 'MEDIUM', true, 3, '2026-06-21 12:07:34.825824+00', '2026-06-24 03:26:12.666397+00', 10, 2000, 128000, true, 1, 0, 100.00);
INSERT INTO public.online_judge_problems VALUES (7, 'Dãy con tăng dài nhất (LIS)', 'Cho một dãy gồm N số nguyên. Hãy tìm độ dài của dãy con tăng dài nhất (không nhất thiết liên tiếp) trong dãy đó.', 'Dòng đầu chứa N (1 <= N <= 1000).
Dòng thứ hai chứa N số nguyên phân tách bởi dấu cách.', 'Một số nguyên duy nhất là độ dài dãy con tăng dài nhất.', 'N <= 1000', '5
1 3 2 4 5', '4', 'Sử dụng quy hoạch động. Gọi F[i] là độ dài dãy con tăng dài nhất kết thúc tại phần tử thứ i.', 'CONTEST', 'HARD', true, 2, '2026-06-13 16:31:04.863119+00', '2026-07-28 23:06:31.535022+00', 2, 2000, 128000, true, 15, 7, 30.00);
INSERT INTO public.online_judge_problems VALUES (14, 'Two Sum', 'Given an array of integers nums and an integer target, return indices of the two numbers such that they add up to target. You may assume that each input would have exactly one solution, and you may not use the same element twice.', 'First line contains N (size of array) and T (target value) separated by a space.
Second line contains N space-separated integers representing the elements of the array.', 'Print two space-separated 0-based indices of the two elements that add up to target, in ascending order.', '2 <= N <= 10^3
-10^9 <= nums[i] <= 10^9
-10^9 <= target <= 10^9', '4 9
2 7 11 15', '0 1', 'Try using a hash map to find the complement of each element in O(1) time.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.79203+00', '2026-08-08 15:25:09.900912+00', 10, 2000, 128000, true, 2, 1, 100.00);
INSERT INTO public.online_judge_problems VALUES (4, 'Kiểm tra chuỗi đối xứng (Palindrome)', 'Một chuỗi được gọi là đối xứng nếu đọc từ trái sang phải cũng giống như đọc từ phải sang trái. Hãy kiểm tra xem chuỗi S cho trước có đối xứng hay không.', 'Một dòng chứa chuỗi S chỉ gồm các ký tự chữ cái thường (độ dài không quá 1000).', 'In ra YES nếu chuỗi đối xứng, ngược lại in ra NO.', 'Độ dài chuỗi S <= 1000', 'radar', 'YES', 'Sử dụng kỹ thuật hai con trỏ trỏ từ hai đầu chuỗi và so sánh từng ký tự.', 'PRACTICE', 'MEDIUM', true, 2, '2026-06-13 16:31:04.840247+00', '2026-08-14 17:04:36.626756+00', 2, 2000, 128000, true, 29, 15, 20.00);
INSERT INTO public.online_judge_problems VALUES (34, 'Print Hello World', 'Print Hello World', 'Enter "Hello World"', 'Print "Hello World"', 'N/A', 'Hello World', 'Hello World', '', 'PRACTICE', 'EASY', true, 4, '2026-07-28 23:16:14.291155+00', '2026-08-08 15:26:10.250339+00', 49, 1000, 262144, true, 3, 3, 10.00);
INSERT INTO public.online_judge_problems VALUES (23, 'Best Time to Buy and Sell Stock', 'You are given an array prices where prices[i] is the price of a given stock on the i-th day. You want to maximize your profit by choosing a single day to buy one stock and choosing a different day in the future to sell that stock. Return the maximum profit you can achieve. If you cannot achieve any profit, return 0.', 'First line contains N (the number of days).
Second line contains N space-separated integers representing the stock prices.', 'Print the maximum possible profit.', '1 <= N <= 10^5
0 <= prices[i] <= 10^4', '6
7 1 5 3 6 4', '5', 'Keep track of the minimum price seen so far and calculate potential profit on each day.', 'PRACTICE', 'EASY', true, 3, '2026-06-21 12:07:34.81573+00', '2026-08-08 05:26:58.112691+00', 10, 2000, 128000, true, 1, 0, 100.00);


--
-- TOC entry 4305 (class 0 OID 16896)
-- Dependencies: 253
-- Data for Name: online_judge_submission_details; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.online_judge_submission_details VALUES (11069, 494, 5, 'cb6195db-95cf-49ea-901c-cb8d4b09624c', 'WRONG_ANSWER', 23, 7048, '2026-07-27 12:21:45.41983+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11070, 494, 6, '2940087e-df4e-4bcb-886f-4a2d5d073360', 'WRONG_ANSWER', 26, 4020, '2026-07-27 12:21:45.419854+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11072, 495, 6, '55242404-f098-4e93-ac0d-7a044c7e5490', 'WRONG_ANSWER', 17, 3132, '2026-07-27 12:24:02.345653+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11071, 495, 5, '2083f1b2-8099-4857-b7c2-400b02854139', 'WRONG_ANSWER', 18, 3308, '2026-07-27 12:24:02.345635+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12707, 527, 58, '61a4b4d5-84b5-4353-b5df-ec069eb7c770', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.325777+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11075, 496, 23, '833fa11e-e0b1-4dd6-b2c5-072c0fa0030f', 'ACCEPTED', 5, 904, '2026-07-27 12:24:08.777924+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11073, 496, 21, 'a9769ed5-8146-4f03-a534-450a3a36766c', 'ACCEPTED', 4, 1092, '2026-07-27 12:24:08.777909+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11077, 496, 25, '1a8d0090-13ef-4477-b691-040bea2f5179', 'ACCEPTED', 4, 796, '2026-07-27 12:24:08.777933+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (11074, 496, 22, 'ccd2bd13-8461-42c1-90a9-b3c55b443fb1', 'ACCEPTED', 4, 860, '2026-07-27 12:24:08.777919+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (11078, 496, 26, '1b377279-af03-4bbc-8cd1-4e55b693fa59', 'ACCEPTED', 4, 892, '2026-07-27 12:24:08.777936+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (11076, 496, 24, 'd5372ec7-708e-427c-af15-1368590d67a3', 'ACCEPTED', 5, 820, '2026-07-27 12:24:08.777929+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11079, 496, 27, 'a270999c-a5ee-4135-a951-53144b35559b', 'ACCEPTED', 4, 808, '2026-07-27 12:24:08.777939+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11080, 496, 28, '63a751e5-b27b-4b02-be6c-e1567cf178c5', 'ACCEPTED', 3, 804, '2026-07-27 12:24:08.777956+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (11083, 496, 31, '538dfa08-b6a3-40fc-b365-07321da55c1a', 'ACCEPTED', 4, 812, '2026-07-27 12:24:08.777969+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (11081, 496, 29, 'f56b5abd-dcb6-49fa-9996-c813467a0e89', 'ACCEPTED', 5, 828, '2026-07-27 12:24:08.777959+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (11082, 496, 30, '5396a6bb-3710-4882-a15a-9fc0bbd95a79', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.777962+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11084, 496, 32, '5124762f-1c57-4d72-9052-0cbc118527c9', 'ACCEPTED', 5, 812, '2026-07-27 12:24:08.777973+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11085, 496, 33, 'bc8e4d46-b69f-4138-825c-d344fc2361a8', 'ACCEPTED', 4, 896, '2026-07-27 12:24:08.777976+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11087, 496, 35, '4f27004b-7028-4c61-a993-75779a211490', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.778001+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (11089, 496, 37, '48de0033-2308-4aca-9005-ffa1d76c4eb5', 'ACCEPTED', 4, 908, '2026-07-27 12:24:08.778048+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11086, 496, 34, '4c6512cc-84dd-4af6-8b15-0d38be0b31fc', 'ACCEPTED', 4, 844, '2026-07-27 12:24:08.777997+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (11088, 496, 36, 'a799824a-ac21-4524-9f82-db20084c83ac', 'ACCEPTED', 4, 888, '2026-07-27 12:24:08.778044+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (11090, 496, 38, 'c537a004-ec33-4f30-9e46-62d909119732', 'ACCEPTED', 4, 808, '2026-07-27 12:24:08.778052+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (11091, 496, 57, '99817824-8af6-4970-ae81-d368d52c208b', 'ACCEPTED', 4, 884, '2026-07-27 12:24:08.778055+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (11092, 496, 58, '84a9a298-44cb-480a-ae0b-ec8d93916864', 'ACCEPTED', 4, 888, '2026-07-27 12:24:08.778058+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11094, 496, 60, '3e154f21-2208-4fc7-bb9c-73ad79521082', 'ACCEPTED', 4, 844, '2026-07-27 12:24:08.778065+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (11095, 496, 61, 'ece4e20d-9080-4f08-9fa8-0670431e4f7c', 'ACCEPTED', 4, 904, '2026-07-27 12:24:08.778069+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (11096, 496, 62, '85fa95a9-7ff7-426f-ba47-345d1d8ea82c', 'ACCEPTED', 4, 836, '2026-07-27 12:24:08.778073+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (11098, 496, 64, '72cb950c-5912-41c9-b29d-f058f080fa8d', 'ACCEPTED', 4, 808, '2026-07-27 12:24:08.778079+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (11097, 496, 63, '3f08ce5c-3aea-4354-b8bc-c5c71228156d', 'ACCEPTED', 3, 884, '2026-07-27 12:24:08.778076+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (11100, 496, 66, '2622403a-642f-48c9-b0cf-a90c8e1eb360', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.778085+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (11102, 496, 68, 'ba5824bb-2bd9-4dcb-b38a-5ffdc65ee95c', 'ACCEPTED', 4, 820, '2026-07-27 12:24:08.778091+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (11101, 496, 67, '5b2375b2-e88e-4f03-8375-b653f4640a2d', 'ACCEPTED', 4, 776, '2026-07-27 12:24:08.778088+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (11103, 496, 69, 'b9c3e9db-ebda-4b52-9daf-74413021335f', 'ACCEPTED', 4, 788, '2026-07-27 12:24:08.778094+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11104, 496, 70, '456a2554-c114-4378-a13d-1e8e97b07bcd', 'ACCEPTED', 4, 832, '2026-07-27 12:24:08.778097+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11105, 496, 71, '28e28c6a-818a-4b59-8543-36e3dae7d0ad', 'ACCEPTED', 4, 800, '2026-07-27 12:24:08.7781+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11108, 496, 74, '795c1b3f-da4e-4bde-80f0-84cfeecf3d89', 'ACCEPTED', 4, 892, '2026-07-27 12:24:08.778109+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11107, 496, 73, '3eda05ad-9eb0-4675-824b-d159e9ce5f48', 'ACCEPTED', 4, 836, '2026-07-27 12:24:08.778106+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (11109, 496, 75, 'dab3e7e0-b531-42e1-be49-1d8fd7307cf6', 'ACCEPTED', 4, 792, '2026-07-27 12:24:08.778113+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (11111, 496, 77, 'c9edeb69-1a82-4f78-a80b-2580f5598b63', 'ACCEPTED', 5, 840, '2026-07-27 12:24:08.77812+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (11110, 496, 76, 'c766d7e7-71e1-4762-aaf1-8c1e9e137b6d', 'ACCEPTED', 4, 904, '2026-07-27 12:24:08.778116+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (11112, 496, 78, 'd625ae33-83c3-4222-91b7-5636a7fb02d8', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.778124+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11113, 496, 79, '9b28358b-51a8-43eb-9445-14f18a58e1e4', 'ACCEPTED', 4, 916, '2026-07-27 12:24:08.778127+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11115, 496, 81, '2233aca0-927c-4e99-a5bf-71ab1070364a', 'ACCEPTED', 4, 820, '2026-07-27 12:24:08.778133+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (11116, 496, 82, 'e2dc9117-b1d5-4ed6-b226-31efb238a203', 'ACCEPTED', 4, 880, '2026-07-27 12:24:08.778136+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (11120, 496, 86, '6212a7dd-fa28-4602-b0f7-64775a9bdc78', 'ACCEPTED', 4, 796, '2026-07-27 12:24:08.778148+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (11119, 496, 85, '58eddb3a-70c7-4748-9149-0afc722cc11f', 'ACCEPTED', 4, 852, '2026-07-27 12:24:08.778145+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (11121, 496, 87, 'c86e566c-778c-4117-b62c-086e94597303', 'ACCEPTED', 4, 884, '2026-07-27 12:24:08.778151+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (11122, 496, 88, '38c4ba77-6d49-40bc-9306-f4632fb5d249', 'ACCEPTED', 4, 900, '2026-07-27 12:24:08.778154+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (11123, 496, 89, '675f1ecb-0c14-4377-867e-763add33cc84', 'ACCEPTED', 5, 808, '2026-07-27 12:24:08.778157+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (11124, 496, 90, 'f04f1526-0672-4c4d-9d46-46d7e766cfd1', 'ACCEPTED', 4, 856, '2026-07-27 12:24:08.77816+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (11126, 496, 92, 'c90927ff-30d7-4e02-9dca-be39d4f1be0a', 'ACCEPTED', 4, 844, '2026-07-27 12:24:08.778166+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (11127, 496, 93, '7d6fd9a7-e0f6-4dd4-91b1-50c759569acf', 'ACCEPTED', 4, 972, '2026-07-27 12:24:08.778169+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (11128, 496, 94, '4380d110-9284-4879-9547-d29103fb99cc', 'ACCEPTED', 4, 848, '2026-07-27 12:24:08.778172+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (11130, 496, 96, 'd86f7ef2-4c15-470b-bb31-4e335eb4c24f', 'ACCEPTED', 4, 796, '2026-07-27 12:24:08.778178+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (11129, 496, 95, 'de649c79-ea21-4690-9f3f-8f727502e0b8', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.778175+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (11131, 496, 97, '8c56c8c6-e713-4f80-9d31-5f146db3d29e', 'ACCEPTED', 4, 812, '2026-07-27 12:24:08.778181+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (11132, 496, 98, '0c1546b6-213b-4255-9fe5-fcd040b1da8a', 'ACCEPTED', 4, 796, '2026-07-27 12:24:08.77819+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (11133, 496, 99, 'a262f734-600e-4120-8cb7-e8f3261724e6', 'ACCEPTED', 4, 876, '2026-07-27 12:24:08.778193+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (11093, 496, 59, '1f36fcaf-060a-4c2a-aa57-b89bb00ac5de', 'ACCEPTED', 4, 880, '2026-07-27 12:24:08.778061+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (11099, 496, 65, 'f7c57116-d0a1-4fec-9de1-e027d7fb0920', 'ACCEPTED', 4, 896, '2026-07-27 12:24:08.778082+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11135, 496, 101, '02738489-5fc6-41e8-9f1b-1438f067e151', 'ACCEPTED', 5, 872, '2026-07-27 12:24:08.778199+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (11134, 496, 100, '52b79aa9-97ab-4283-9285-44cc73be24dc', 'ACCEPTED', 4, 808, '2026-07-27 12:24:08.778196+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (11136, 496, 102, '44575775-71b5-465b-9059-8275c7910c13', 'ACCEPTED', 4, 816, '2026-07-27 12:24:08.778202+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (11137, 496, 103, '26b4e7ca-512d-48c0-a805-c8aa8fe8d74f', 'ACCEPTED', 4, 884, '2026-07-27 12:24:08.778205+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (11138, 496, 104, '525ec01f-a4b0-4b7a-8c00-e9fc792a453f', 'ACCEPTED', 4, 864, '2026-07-27 12:24:08.778208+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (11140, 496, 106, 'cc032b7f-a114-4ae3-9f72-3ce589960904', 'ACCEPTED', 4, 896, '2026-07-27 12:24:08.778214+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (11139, 496, 105, 'c71b1888-e103-4a09-8bac-e456701fa794', 'ACCEPTED', 4, 916, '2026-07-27 12:24:08.778211+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (11141, 496, 107, '54f7cae6-0d5a-4429-85ee-2f325923958a', 'ACCEPTED', 4, 848, '2026-07-27 12:24:08.778217+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (11143, 496, 109, 'd6a18294-5f72-4a72-b8e1-6e9692e88e53', 'ACCEPTED', 4, 864, '2026-07-27 12:24:08.778223+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (11142, 496, 108, '10f2a123-4d1e-48d9-bc72-68b8f1970253', 'ACCEPTED', 4, 876, '2026-07-27 12:24:08.77822+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11144, 496, 110, '430ff1f2-1b1a-47fc-b289-a6798068339d', 'ACCEPTED', 4, 868, '2026-07-27 12:24:08.778226+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (11145, 496, 111, 'fbab3e29-ba6c-4160-8d75-a55d00ae9eee', 'ACCEPTED', 4, 820, '2026-07-27 12:24:08.778229+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (11148, 496, 114, '54d297bd-03dc-4eae-b738-bca4a4549c10', 'ACCEPTED', 4, 812, '2026-07-27 12:24:08.778239+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (11146, 496, 112, 'b805d013-7b61-4734-a4d9-699461209fb4', 'ACCEPTED', 4, 884, '2026-07-27 12:24:08.778232+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (11147, 496, 113, '82e76ac3-680e-4baf-b0cb-fbeae53ebaad', 'ACCEPTED', 4, 880, '2026-07-27 12:24:08.778235+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11149, 496, 115, 'cc7d4538-4068-48a5-aea5-fd05e2bc9939', 'ACCEPTED', 4, 784, '2026-07-27 12:24:08.778241+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (11150, 496, 116, '529f346f-0dfc-41c8-9296-22423b14838e', 'ACCEPTED', 4, 840, '2026-07-27 12:24:08.778244+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (11151, 496, 117, 'b0faac48-152f-46a1-99ec-9d885d3fb586', 'ACCEPTED', 4, 800, '2026-07-27 12:24:08.778248+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (11152, 496, 118, '1df14023-53b8-42f5-b5d7-41c938de0840', 'ACCEPTED', 4, 840, '2026-07-27 12:24:08.778251+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (11153, 496, 119, '7259eb40-d33d-402a-bf0c-990e06421147', 'ACCEPTED', 4, 860, '2026-07-27 12:24:08.778254+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (11154, 496, 120, '257726de-e031-47e6-863a-e5e111d800c6', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.778257+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (11155, 496, 121, 'bd682d6e-1e5f-4059-bd5a-78624631b69c', 'ACCEPTED', 4, 864, '2026-07-27 12:24:08.77826+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (11156, 496, 122, 'a144b202-c98a-4cd3-aa26-5442534b940c', 'ACCEPTED', 4, 780, '2026-07-27 12:24:08.778263+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (11158, 496, 124, 'f9ae7e31-df25-4a08-9b20-8fe18b041ae2', 'ACCEPTED', 4, 856, '2026-07-27 12:24:08.778269+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (11159, 496, 125, '67ed2c58-e521-4fa4-b8a7-d4ace3bdf707', 'ACCEPTED', 4, 860, '2026-07-27 12:24:08.778272+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (11157, 496, 123, '5e437f4b-f76d-4caa-9fb5-e6ea2dcd733d', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.778266+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (11161, 496, 127, '863379f7-c6f6-491d-ab5d-f4cd92a9e127', 'ACCEPTED', 4, 792, '2026-07-27 12:24:08.778288+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11160, 496, 126, 'd6b863aa-817e-4bb5-a1f1-175001b6f0b9', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.778275+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (11162, 496, 128, '0b6b008b-b4ea-4ef7-b6d3-24be4852e086', 'ACCEPTED', 4, 792, '2026-07-27 12:24:08.778291+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (11163, 496, 129, '5499aed6-121f-4cdf-959c-2bb231e0eb19', 'ACCEPTED', 4, 796, '2026-07-27 12:24:08.778294+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (11165, 496, 131, '6f3cdd3c-9412-4940-8e08-e1062addf1ff', 'ACCEPTED', 3, 900, '2026-07-27 12:24:08.778307+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (11164, 496, 130, '47a95779-27a9-4865-bdce-798935085793', 'ACCEPTED', 4, 856, '2026-07-27 12:24:08.778303+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (11166, 496, 132, '52c330e7-55f9-43ec-85d9-368ed222f5af', 'ACCEPTED', 4, 880, '2026-07-27 12:24:08.77831+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (11167, 496, 133, '59bee111-a355-4327-9e8b-2b65c51fa90f', 'ACCEPTED', 4, 796, '2026-07-27 12:24:08.77832+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (11168, 496, 134, 'ccf595da-8a3c-424f-8dcb-13957ae7f295', 'ACCEPTED', 4, 856, '2026-07-27 12:24:08.778323+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (11169, 496, 135, 'ce869466-30e4-48e5-aac9-1109ed3e0908', 'ACCEPTED', 5, 800, '2026-07-27 12:24:08.778342+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11170, 496, 136, '40187832-9c19-4c17-b9d3-bcf38ab602df', 'ACCEPTED', 5, 840, '2026-07-27 12:24:08.778346+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (11172, 496, 138, 'c11c717e-10c3-4210-9cae-5ade6fd491f9', 'ACCEPTED', 4, 804, '2026-07-27 12:24:08.778353+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (11171, 496, 137, 'f3c27da4-8f8c-46bd-93b6-6d9e24d2ec96', 'ACCEPTED', 5, 948, '2026-07-27 12:24:08.77835+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (12713, 527, 64, '30d345a7-39bc-4475-9a8e-1b6b4e521c61', 'ACCEPTED', 5, 836, '2026-08-08 15:27:06.325788+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (12719, 527, 70, 'aeabd2df-84c3-44c8-8aa0-4a50aed26377', 'ACCEPTED', 5, 848, '2026-08-08 15:27:06.3258+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (12726, 527, 77, '166ac376-ef3b-45f9-921e-f7a97dbd2269', 'ACCEPTED', 5, 804, '2026-08-08 15:27:06.32581+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (12731, 527, 82, '22a0683a-4ecc-431c-99c1-70fd3ea511b1', 'ACCEPTED', 5, 856, '2026-08-08 15:27:06.325821+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (12736, 527, 87, '324250ee-60cf-4f1b-81cd-70d1ffd030ae', 'ACCEPTED', 4, 856, '2026-08-08 15:27:06.325846+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (12743, 527, 94, 'bc4167e9-c972-4bff-b55b-797a18740b54', 'ACCEPTED', 5, 772, '2026-08-08 15:27:06.325877+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (12749, 527, 100, '923e2de0-16bf-4681-bb0c-ba8f1be06f07', 'ACCEPTED', 6, 848, '2026-08-08 15:27:06.325891+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (12755, 527, 106, '5a61c98a-e6f3-49a6-97bb-0d6e0bf3e712', 'ACCEPTED', 5, 940, '2026-08-08 15:27:06.325905+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (12762, 527, 113, '96b3b130-6a82-4b29-adc2-6fa5e705960d', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.325942+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11106, 496, 72, 'aa5d66e8-9d0b-4001-8203-d868b93b5a87', 'ACCEPTED', 4, 892, '2026-07-27 12:24:08.778103+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11114, 496, 80, '4d27d3e4-7588-4293-bfed-53ded8471ad7', 'ACCEPTED', 4, 888, '2026-07-27 12:24:08.77813+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (11117, 496, 83, 'f20568be-ca9f-4e48-a2df-7b410b09a55b', 'ACCEPTED', 4, 796, '2026-07-27 12:24:08.778139+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (11125, 496, 91, '6b9ca929-cea3-447e-bbe0-7b7ff05e071a', 'ACCEPTED', 4, 896, '2026-07-27 12:24:08.778163+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (11118, 496, 84, '3f9bfa09-47dc-4973-9dc4-4084f6d3aa7d', 'ACCEPTED', 4, 796, '2026-07-27 12:24:08.778142+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (12788, 528, 3, '5b650f92-9455-4fb5-9634-3dd59d712145', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 05:46:16.892214+00', 'Main.java:19: error: incompatible types: unexpected return value
        return max;
               ^
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (12789, 528, 4, '32c8db3e-aef1-46e9-b4cd-b231bef5d29f', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 05:46:16.892224+00', 'Main.java:19: error: incompatible types: unexpected return value
        return max;
               ^
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (12790, 529, 3, 'a3d0f60c-a2b6-476a-bbe3-83261f231075', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 05:46:44.132414+00', 'Main.java:19: error: cannot find symbol
        System.in.println(max);
                 ^
  symbol:   method println(int)
  location: variable in of type InputStream
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (12791, 529, 4, '69373d44-325b-4376-a6db-069be3f79bcd', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 05:46:44.132418+00', 'Main.java:19: error: cannot find symbol
        System.in.println(max);
                 ^
  symbol:   method println(int)
  location: variable in of type InputStream
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (12793, 530, 4, 'aaf07135-e9f3-4a41-8edf-58ea3aae85d6', 'ACCEPTED', 140, 13180, '2026-08-09 05:47:00.784457+00', NULL, NULL, '-1
');
INSERT INTO public.online_judge_submission_details VALUES (12792, 530, 3, '3c895066-67f7-4555-8e1e-835af8bb50ea', 'ACCEPTED', 128, 12804, '2026-08-09 05:47:00.784423+00', NULL, NULL, '9
');
INSERT INTO public.online_judge_submission_details VALUES (12798, 531, 243, '98d94512-fcbf-4260-89c0-7a4cdcfd8112', 'WRONG_ANSWER', 5, 848, '2026-08-09 05:47:45.056637+00', NULL, NULL, '-813243190
');
INSERT INTO public.online_judge_submission_details VALUES (12794, 531, 239, 'ccded321-952e-4a65-96ef-3044541c0961', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056616+00', NULL, NULL, '-645872732
');
INSERT INTO public.online_judge_submission_details VALUES (12799, 531, 244, 'de0928fa-8e6f-45c3-845d-919495dc7a30', 'WRONG_ANSWER', 5, 888, '2026-08-09 05:47:45.056638+00', NULL, NULL, '-701799749
');
INSERT INTO public.online_judge_submission_details VALUES (12797, 531, 242, 'f3b5186b-cd06-40df-b6e1-1a4212694dad', 'WRONG_ANSWER', 4, 808, '2026-08-09 05:47:45.056626+00', NULL, NULL, '-884737619
');
INSERT INTO public.online_judge_submission_details VALUES (12795, 531, 240, '7e2105ec-cadc-4ed0-8e78-9f0ab0d590e7', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056623+00', NULL, NULL, '-497654651
');
INSERT INTO public.online_judge_submission_details VALUES (12796, 531, 241, 'ec1c995e-b55c-443c-ad11-766d20d9b4fa', 'WRONG_ANSWER', 4, 888, '2026-08-09 05:47:45.056625+00', NULL, NULL, '-478967011
');
INSERT INTO public.online_judge_submission_details VALUES (12801, 531, 246, '87742635-db67-482e-ac8f-ae55ac88bba3', 'WRONG_ANSWER', 4, 800, '2026-08-09 05:47:45.05664+00', NULL, NULL, '-237445957
');
INSERT INTO public.online_judge_submission_details VALUES (12800, 531, 245, '7f1532fd-7a67-4949-9571-982308c4ad1e', 'WRONG_ANSWER', 4, 836, '2026-08-09 05:47:45.056639+00', NULL, NULL, '-752524815
');
INSERT INTO public.online_judge_submission_details VALUES (12802, 531, 247, '7abbde79-2820-49b2-9dea-a5325702fa91', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056641+00', NULL, NULL, '-830512507
');
INSERT INTO public.online_judge_submission_details VALUES (12804, 531, 249, '27c48dfb-6f8e-48a8-a1cd-4b985a44c331', 'WRONG_ANSWER', 4, 876, '2026-08-09 05:47:45.056643+00', NULL, NULL, '-532281182
');
INSERT INTO public.online_judge_submission_details VALUES (12803, 531, 248, '496f0fc4-542d-4d75-99a0-42e791a03069', 'WRONG_ANSWER', 4, 908, '2026-08-09 05:47:45.056642+00', NULL, NULL, '-850856725
');
INSERT INTO public.online_judge_submission_details VALUES (12805, 531, 250, 'd9d89d55-c1e0-401f-b31a-04568708f703', 'WRONG_ANSWER', 5, 800, '2026-08-09 05:47:45.056644+00', NULL, NULL, '-930693700
');
INSERT INTO public.online_judge_submission_details VALUES (12809, 531, 254, 'd6d680a6-057c-452e-813d-3a4a6f98132e', 'WRONG_ANSWER', 5, 892, '2026-08-09 05:47:45.056648+00', NULL, NULL, '-784987059
');
INSERT INTO public.online_judge_submission_details VALUES (12811, 531, 256, '6eaff382-156a-4f61-ae92-0cf822e50642', 'WRONG_ANSWER', 4, 768, '2026-08-09 05:47:45.056653+00', NULL, NULL, '-772430065
');
INSERT INTO public.online_judge_submission_details VALUES (12810, 531, 255, 'b359f730-096c-4475-8799-7605efa57c56', 'WRONG_ANSWER', 4, 860, '2026-08-09 05:47:45.056652+00', NULL, NULL, '482881795
');
INSERT INTO public.online_judge_submission_details VALUES (12806, 531, 251, '096d85b7-56c2-4cbc-946c-b935a67a310c', 'WRONG_ANSWER', 5, 848, '2026-08-09 05:47:45.056645+00', NULL, NULL, '241778344
');
INSERT INTO public.online_judge_submission_details VALUES (12807, 531, 252, '74d656fc-1432-4444-a5c6-fe9a070e20b7', 'WRONG_ANSWER', 4, 868, '2026-08-09 05:47:45.056646+00', NULL, NULL, '-199896942
');
INSERT INTO public.online_judge_submission_details VALUES (12808, 531, 253, '1dc2ca51-e23f-4040-9130-b5b81bb0e2ec', 'WRONG_ANSWER', 4, 856, '2026-08-09 05:47:45.056647+00', NULL, NULL, '-973336175
');
INSERT INTO public.online_judge_submission_details VALUES (12815, 531, 260, '262356d6-635a-4859-9b1f-d0b14555c693', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056656+00', NULL, NULL, '655063780
');
INSERT INTO public.online_judge_submission_details VALUES (12812, 531, 257, 'd9e7f584-a2df-4026-a34f-59836b51e7aa', 'WRONG_ANSWER', 4, 856, '2026-08-09 05:47:45.056654+00', NULL, NULL, '-478964202
');
INSERT INTO public.online_judge_submission_details VALUES (12817, 531, 262, '35500b95-9998-4686-a9eb-ef0ae15efb05', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:47:45.056658+00', NULL, NULL, '283625208
');
INSERT INTO public.online_judge_submission_details VALUES (12816, 531, 261, 'ba1a6716-c6ac-499e-864d-83ab8ffdb31d', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:47:45.056657+00', NULL, NULL, '-355171311
');
INSERT INTO public.online_judge_submission_details VALUES (12813, 531, 258, '4a71499c-c0ed-442a-a45c-c6ae8b4ce31a', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056655+00', NULL, NULL, '-474513287
');
INSERT INTO public.online_judge_submission_details VALUES (12822, 531, 267, '6be092c4-8176-4e87-97e2-a30c5285644d', 'WRONG_ANSWER', 5, 788, '2026-08-09 05:47:45.056667+00', NULL, NULL, '-844625698
');
INSERT INTO public.online_judge_submission_details VALUES (12819, 531, 264, '52f058f4-a7b0-4e00-bc8e-dd1b58f196f3', 'WRONG_ANSWER', 5, 832, '2026-08-09 05:47:45.05666+00', NULL, NULL, '-92946569
');
INSERT INTO public.online_judge_submission_details VALUES (12821, 531, 266, 'd3ccb112-a2e9-4a4e-870a-76ff69d9d86c', 'WRONG_ANSWER', 6, 864, '2026-08-09 05:47:45.056666+00', NULL, NULL, '-492183217
');
INSERT INTO public.online_judge_submission_details VALUES (12818, 531, 263, '464765e6-baa4-43e2-aa98-8a0c39ae1948', 'WRONG_ANSWER', 5, 852, '2026-08-09 05:47:45.056659+00', NULL, NULL, '-45316317
');
INSERT INTO public.online_judge_submission_details VALUES (12823, 531, 268, 'd4dc5f9b-7eb6-456e-b4e2-ca21c9f2f773', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:47:45.056668+00', NULL, NULL, '-806269618
');
INSERT INTO public.online_judge_submission_details VALUES (12826, 531, 271, 'af252fec-9d1c-4e2f-b0a6-679370c014af', 'WRONG_ANSWER', 4, 884, '2026-08-09 05:47:45.056671+00', NULL, NULL, '-683470783
');
INSERT INTO public.online_judge_submission_details VALUES (12824, 531, 269, '13ef3e4e-888e-46ce-819e-3d7717a56690', 'WRONG_ANSWER', 5, 836, '2026-08-09 05:47:45.056669+00', NULL, NULL, '-998098427
');
INSERT INTO public.online_judge_submission_details VALUES (12828, 531, 273, 'ee4a10b5-2861-4d05-bc27-1160aeb5b033', 'WRONG_ANSWER', 4, 800, '2026-08-09 05:47:45.056673+00', NULL, NULL, '104706192
');
INSERT INTO public.online_judge_submission_details VALUES (12829, 531, 274, '5db2d361-c851-470b-8137-6d2cd15ecf1f', 'WRONG_ANSWER', 5, 792, '2026-08-09 05:47:45.056673+00', NULL, NULL, '-342671158
');
INSERT INTO public.online_judge_submission_details VALUES (12830, 531, 275, '22705905-bf6d-424a-b26d-fab98851e8c8', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056674+00', NULL, NULL, '300548909
');
INSERT INTO public.online_judge_submission_details VALUES (12831, 531, 276, 'bceddc9f-e846-4568-897a-ff7dc2843f61', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:47:45.056675+00', NULL, NULL, '-598953805
');
INSERT INTO public.online_judge_submission_details VALUES (12834, 531, 279, '49c0212a-7a79-403b-8d62-2ef08cb1e1c7', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:47:45.056682+00', NULL, NULL, '-621143496
');
INSERT INTO public.online_judge_submission_details VALUES (12832, 531, 277, '0946362b-ea86-4f72-a52c-a887f0942853', 'WRONG_ANSWER', 5, 792, '2026-08-09 05:47:45.056676+00', NULL, NULL, '-994516475
');
INSERT INTO public.online_judge_submission_details VALUES (12835, 531, 280, '4ce34e89-c75b-4720-9b85-a5dce63f2b91', 'WRONG_ANSWER', 4, 920, '2026-08-09 05:47:45.056683+00', NULL, NULL, '-923284319
');
INSERT INTO public.online_judge_submission_details VALUES (12837, 531, 282, '10ef79de-9492-493e-a55f-b76cd3d0321d', 'WRONG_ANSWER', 5, 860, '2026-08-09 05:47:45.056685+00', NULL, NULL, '640174427
');
INSERT INTO public.online_judge_submission_details VALUES (12836, 531, 281, 'bbf7d6b9-9134-49ab-a0cc-642799ffdbac', 'WRONG_ANSWER', 4, 900, '2026-08-09 05:47:45.056684+00', NULL, NULL, '-946745346
');
INSERT INTO public.online_judge_submission_details VALUES (12839, 531, 284, '7a063c5b-e12a-41d8-aed1-1968727be9bf', 'WRONG_ANSWER', 4, 916, '2026-08-09 05:47:45.056687+00', NULL, NULL, '-613010501
');
INSERT INTO public.online_judge_submission_details VALUES (12838, 531, 283, '9b65b14c-b1f4-461f-9fca-1fde53343909', 'WRONG_ANSWER', 5, 840, '2026-08-09 05:47:45.056686+00', NULL, NULL, '-45003757
');
INSERT INTO public.online_judge_submission_details VALUES (11177, 497, 25, '21a1a716-4d42-4a3a-86a6-2c3d74779203', 'ACCEPTED', 4, 884, '2026-07-27 12:43:04.107376+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (11173, 497, 21, '5a4067cf-25c1-49e9-b425-ca56215a1776', 'ACCEPTED', 4, 872, '2026-07-27 12:43:04.107361+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11174, 497, 22, 'b2f5f2de-ec1a-4bbb-bc54-b7eb8c7fe62c', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.107366+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (11178, 497, 26, 'a3e4ddb8-ecfc-4218-84b2-aa1708b95127', 'ACCEPTED', 4, 848, '2026-07-27 12:43:04.107378+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (11179, 497, 27, '1a295813-5292-4f3b-9890-e56bd833ce5b', 'ACCEPTED', 5, 836, '2026-07-27 12:43:04.107379+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11180, 497, 28, 'db845b67-3921-4409-b6b2-158ee3bbc196', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.10738+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (11181, 497, 29, 'dd05cda1-dbe5-48ca-8878-0bcfa4102d9a', 'ACCEPTED', 5, 872, '2026-07-27 12:43:04.107381+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (11183, 497, 31, '0c01a8b1-0097-4ae8-81e1-16ea2599ea6a', 'ACCEPTED', 4, 828, '2026-07-27 12:43:04.107384+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (11184, 497, 32, '9f24bb7d-a2d3-4cc8-8842-2a389db3ebc5', 'ACCEPTED', 4, 880, '2026-07-27 12:43:04.107385+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11185, 497, 33, 'b5215e31-65ee-43f7-868e-e0021475f773', 'ACCEPTED', 4, 840, '2026-07-27 12:43:04.107387+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11188, 497, 36, '3379ab13-e9fc-4eec-86cf-9c04edc5d281', 'ACCEPTED', 4, 788, '2026-07-27 12:43:04.107391+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (11186, 497, 34, '47fdfa1e-b94c-4475-a3b7-3b6d24ab5fd1', 'ACCEPTED', 4, 864, '2026-07-27 12:43:04.107388+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (11187, 497, 35, '4ab7a4cd-5614-4198-968f-64d0973c3d1e', 'ACCEPTED', 4, 840, '2026-07-27 12:43:04.107389+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (11190, 497, 38, '96dcae3c-21e1-485e-a6bb-41e881d8b482', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.107394+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (11191, 497, 57, 'f080df89-855e-46f3-8d2c-7ab2bf9467be', 'ACCEPTED', 5, 796, '2026-07-27 12:43:04.107396+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (11192, 497, 58, '9951927d-dc5d-4454-ad2c-a946a555c627', 'ACCEPTED', 4, 884, '2026-07-27 12:43:04.107397+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11194, 497, 60, '67765e9e-ea6e-4194-8260-9ad750a62ee0', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.1074+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (11193, 497, 59, '5a1895ab-cc5e-4cd5-a540-b4ec8bf27c46', 'ACCEPTED', 4, 860, '2026-07-27 12:43:04.107398+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (11195, 497, 61, 'c3adf180-ab71-45fc-bec9-deda6ce46e64', 'ACCEPTED', 5, 788, '2026-07-27 12:43:04.107401+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (11197, 497, 63, '506b5161-e3ec-4ec6-b089-b41cf04005eb', 'ACCEPTED', 4, 816, '2026-07-27 12:43:04.107436+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (11199, 497, 65, 'a6ea55d6-df2f-4954-9fe3-be1bb1f26b7c', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.107439+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11198, 497, 64, 'a904c893-f770-4ac7-9e36-884be0830fc7', 'ACCEPTED', 4, 816, '2026-07-27 12:43:04.107437+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (11200, 497, 66, '6908475a-cae6-4489-b714-260b975bd255', 'ACCEPTED', 4, 808, '2026-07-27 12:43:04.10744+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (11201, 497, 67, '52880db7-1a5e-4a79-be1a-5448528a28d0', 'ACCEPTED', 4, 844, '2026-07-27 12:43:04.107442+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (11203, 497, 69, '54cf5f6f-ccb2-4b0e-a610-0146d291b12e', 'ACCEPTED', 4, 812, '2026-07-27 12:43:04.107444+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11204, 497, 70, 'eb6ac84f-560f-4bd3-8302-315251b06b1a', 'ACCEPTED', 4, 892, '2026-07-27 12:43:04.107446+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11205, 497, 71, 'f2fc65d1-4983-4bf0-8c16-ec33498a9707', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107465+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11206, 497, 72, '6b7a3ca5-660e-426e-b6d1-b8f35bb1515e', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.107466+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11208, 497, 74, '91ca6014-6a90-4ad4-ae4e-cbbc2fcf2400', 'ACCEPTED', 4, 892, '2026-07-27 12:43:04.107471+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11207, 497, 73, '12657605-b8ba-45f7-8143-9efc2979d010', 'ACCEPTED', 4, 864, '2026-07-27 12:43:04.10747+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (11210, 497, 76, '11ebed04-e919-47e4-a1bd-2a867d646f42', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107474+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (11211, 497, 77, 'd5d8c6f1-99d6-4abe-9d78-ef9e249bea9e', 'ACCEPTED', 4, 848, '2026-07-27 12:43:04.107477+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (11212, 497, 78, '271cca9e-0ad3-41d9-a2c1-fa30166f1bf6', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107479+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11214, 497, 80, 'ae20e7e2-348b-4972-af48-c807b86ffc27', 'ACCEPTED', 4, 876, '2026-07-27 12:43:04.107481+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (11213, 497, 79, 'db62d40b-19f0-4e1b-a4ca-90206f8f3779', 'ACCEPTED', 4, 824, '2026-07-27 12:43:04.10748+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11216, 497, 82, 'deac8dde-a44b-440a-b8bd-33b9591f0f08', 'ACCEPTED', 4, 768, '2026-07-27 12:43:04.107485+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (11217, 497, 83, '2e8d0643-e172-4735-8130-e413555e7e5f', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107486+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (11218, 497, 84, '9ab66daf-77e9-4f00-a3bc-5861c408d023', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107487+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (11219, 497, 85, '94692419-9533-4cce-8989-351442ff2c6c', 'ACCEPTED', 4, 800, '2026-07-27 12:43:04.107489+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (11220, 497, 86, 'ef86e795-5dd6-488c-a4c2-a8dd98d6518a', 'ACCEPTED', 4, 884, '2026-07-27 12:43:04.107491+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (11222, 497, 88, 'f36ff555-d387-4a54-8ecd-f8e253e5258b', 'ACCEPTED', 4, 772, '2026-07-27 12:43:04.107493+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (11223, 497, 89, '61c99170-127d-490c-a150-2ed004406158', 'ACCEPTED', 4, 904, '2026-07-27 12:43:04.107501+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (11224, 497, 90, 'dc67feef-a3a0-44d5-a2dd-ba611563ad0d', 'ACCEPTED', 5, 796, '2026-07-27 12:43:04.107502+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (11225, 497, 91, '74943a52-e7b2-4aa9-a2f5-351df207b904', 'ACCEPTED', 4, 876, '2026-07-27 12:43:04.107503+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (11227, 497, 93, '036ba975-f51b-4004-9b02-4a9964c4c7a3', 'ACCEPTED', 4, 788, '2026-07-27 12:43:04.107506+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (11228, 497, 94, 'ec6b0aa2-affb-4118-a2f6-2b6696ebec37', 'ACCEPTED', 5, 800, '2026-07-27 12:43:04.107508+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (11230, 497, 96, '342963f5-cae6-4b5f-a053-8d84eaf13b1e', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.10751+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (11229, 497, 95, 'ec772674-922f-4a74-9bde-6246149b1f43', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.107509+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (11231, 497, 97, '06ec51c6-6fc8-404e-8ff2-82f7df77ee81', 'ACCEPTED', 4, 828, '2026-07-27 12:43:04.107512+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (11232, 497, 98, 'e2536263-3ab3-41db-b986-b3591c935a4b', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107513+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (11235, 497, 101, '78c0aa6c-65c2-480f-805d-5057c65c1ac7', 'ACCEPTED', 4, 780, '2026-07-27 12:43:04.107519+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (11234, 497, 100, '7e6f8322-08d6-4f95-a137-99826131fb31', 'ACCEPTED', 4, 888, '2026-07-27 12:43:04.107517+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (11237, 497, 103, '0a9c1968-a2cc-4cb6-94b6-7bf9582bf449', 'ACCEPTED', 4, 788, '2026-07-27 12:43:04.107522+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (11236, 497, 102, 'dece461f-c018-441a-bf2e-8b490e9140a5', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.10752+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (11239, 497, 105, '2705e6bd-fad4-473a-84b2-53fc6548d009', 'ACCEPTED', 4, 812, '2026-07-27 12:43:04.107524+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (11240, 497, 106, '9fbf9768-a80f-43fe-bf1a-10ba05b9a026', 'ACCEPTED', 4, 888, '2026-07-27 12:43:04.107526+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (11242, 497, 108, '4a4efd2d-443f-4219-85e1-43d3efa32723', 'ACCEPTED', 4, 864, '2026-07-27 12:43:04.10753+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11241, 497, 107, '9a6eebec-38a0-4acc-be8d-d34f039a6a06', 'ACCEPTED', 4, 808, '2026-07-27 12:43:04.107528+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (11175, 497, 23, '358426d7-554a-447e-af42-86df8f8cd45a', 'ACCEPTED', 4, 852, '2026-07-27 12:43:04.107368+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11182, 497, 30, 'a744ad37-b865-4628-a824-2113e3e3469f', 'ACCEPTED', 4, 824, '2026-07-27 12:43:04.107383+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11189, 497, 37, 'acf70aae-91de-4b39-a06b-e77f1161123a', 'ACCEPTED', 4, 876, '2026-07-27 12:43:04.107393+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11196, 497, 62, '33237409-2715-46ce-86a2-4a13288ac518', 'ACCEPTED', 6, 844, '2026-07-27 12:43:04.107434+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (11202, 497, 68, '1c105684-0947-4621-bf48-49f1553055a8', 'ACCEPTED', 5, 796, '2026-07-27 12:43:04.107443+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (11209, 497, 75, '2ded94e7-9e3c-4a87-bcff-e82bd2a7f9d4', 'ACCEPTED', 4, 900, '2026-07-27 12:43:04.107472+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (11243, 497, 109, 'd8a65cdc-75f5-47ad-9837-57b967ac5a1e', 'ACCEPTED', 5, 900, '2026-07-27 12:43:04.107531+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (11244, 497, 110, '69496cd2-13cd-49b6-85dc-502ddeda18d5', 'ACCEPTED', 4, 888, '2026-07-27 12:43:04.107532+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (11245, 497, 111, 'a0f6ec6e-1d13-411a-8f79-0b6aee228686', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107534+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (11248, 497, 114, '21e7dde7-cf60-4dec-ba5f-a278c282004a', 'ACCEPTED', 4, 856, '2026-07-27 12:43:04.107538+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (11247, 497, 113, '937e5533-819a-47a1-a5ba-7ae5fe5d0c45', 'ACCEPTED', 4, 896, '2026-07-27 12:43:04.107537+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11246, 497, 112, '39b99ba1-7030-4b1e-8945-50198a679353', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107535+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (11249, 497, 115, '2de4cfd7-549f-48f0-a8e4-9f6b9058709d', 'ACCEPTED', 4, 908, '2026-07-27 12:43:04.10754+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (11250, 497, 116, 'e61d8085-6cf3-4877-9c16-dc2ce0456472', 'ACCEPTED', 4, 884, '2026-07-27 12:43:04.107541+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (11252, 497, 118, '94281cf5-e250-4fb2-b314-6cb322f1acf1', 'ACCEPTED', 5, 844, '2026-07-27 12:43:04.107544+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (11254, 497, 120, '1cfca20f-7ac8-4128-ba14-9b1a6b9ea568', 'ACCEPTED', 4, 868, '2026-07-27 12:43:04.107546+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (11251, 497, 117, '72a79411-b90e-4368-8f74-291112864076', 'ACCEPTED', 4, 848, '2026-07-27 12:43:04.107542+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (11253, 497, 119, '309ba9da-3e64-4557-b4e6-a0e0d541a6dd', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107545+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (11255, 497, 121, '7d51cd41-767c-404c-897d-7229c2a9646f', 'ACCEPTED', 4, 840, '2026-07-27 12:43:04.107548+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (11256, 497, 122, '4cabe1bd-3d3f-41f2-9f04-80a00af6edb8', 'ACCEPTED', 4, 896, '2026-07-27 12:43:04.107549+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (11257, 497, 123, 'd1e8491f-c47c-4e42-a893-e99994f31440', 'ACCEPTED', 5, 808, '2026-07-27 12:43:04.107551+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (11261, 497, 127, '95866b55-0647-443f-b9b6-4d6e1ef07fa0', 'ACCEPTED', 4, 784, '2026-07-27 12:43:04.107558+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11260, 497, 126, '0cfc7112-8cdf-4b37-bfbe-b8ffbe285abb', 'ACCEPTED', 4, 884, '2026-07-27 12:43:04.107557+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (11259, 497, 125, 'c529f1e6-3112-43e1-8d05-dacdfd4329cd', 'ACCEPTED', 4, 800, '2026-07-27 12:43:04.107555+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (11258, 497, 124, '079c4dec-82d9-43f9-9bb9-e24c642c59e8', 'ACCEPTED', 4, 892, '2026-07-27 12:43:04.107553+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (11262, 497, 128, '0e68d43d-768e-4869-99eb-395bd9b23115', 'ACCEPTED', 4, 820, '2026-07-27 12:43:04.10756+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (11263, 497, 129, 'd01e8869-a761-4b87-a581-d5505ed82271', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.107561+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (11265, 497, 131, '1062dcc2-8387-409d-880c-4fe467c28d75', 'ACCEPTED', 4, 804, '2026-07-27 12:43:04.107566+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (11264, 497, 130, 'e26b2aad-ebb3-4251-a7ee-14fc8f51f723', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.107565+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (11266, 497, 132, '4d864b0f-bf9f-4be0-a7c1-dc15b8cfe02f', 'ACCEPTED', 3, 796, '2026-07-27 12:43:04.107567+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (11267, 497, 133, 'fe4d0036-f8f9-492f-8cb6-c9984c904b4f', 'ACCEPTED', 4, 888, '2026-07-27 12:43:04.107569+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (11268, 497, 134, '4116c49c-6332-4901-824e-05d66794dd75', 'ACCEPTED', 4, 796, '2026-07-27 12:43:04.10757+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (11269, 497, 135, 'e1b6f71e-4dcb-42a4-8e77-b0a760cbbdbe', 'ACCEPTED', 4, 844, '2026-07-27 12:43:04.107572+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11270, 497, 136, '1002208b-bca2-4ca7-a5fa-828fafa28a8b', 'ACCEPTED', 4, 876, '2026-07-27 12:43:04.107574+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (11271, 497, 137, '3a679d68-1b1c-4d2b-b2d6-071b45109b04', 'ACCEPTED', 4, 844, '2026-07-27 12:43:04.107575+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (11272, 497, 138, 'b6859e70-6a51-4a40-8758-751566c9dc68', 'ACCEPTED', 4, 920, '2026-07-27 12:43:04.107577+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (12843, 531, 288, 'c3207fd7-112b-4f16-9ab2-7bd33d5d687a', 'WRONG_ANSWER', 4, 816, '2026-08-09 05:47:45.05669+00', NULL, NULL, '-858101099
');
INSERT INTO public.online_judge_submission_details VALUES (12845, 531, 290, 'fc9fb062-bd7f-4c48-a869-631aff6d722d', 'WRONG_ANSWER', 5, 820, '2026-08-09 05:47:45.056696+00', NULL, NULL, '-801100611
');
INSERT INTO public.online_judge_submission_details VALUES (12844, 531, 289, '2426baf0-667f-42d1-b713-bf0eae7ac8ee', 'WRONG_ANSWER', 5, 796, '2026-08-09 05:47:45.056695+00', NULL, NULL, '-397193750
');
INSERT INTO public.online_judge_submission_details VALUES (12847, 531, 292, '3abcd23f-246b-4c37-b7cd-2c7ac03ab360', 'WRONG_ANSWER', 5, 792, '2026-08-09 05:47:45.056698+00', NULL, NULL, '100290523
');
INSERT INTO public.online_judge_submission_details VALUES (12848, 531, 293, '2555b6e2-eeca-4943-8b78-86eff206d172', 'WRONG_ANSWER', 4, 804, '2026-08-09 05:47:45.056699+00', NULL, NULL, '-856400008
');
INSERT INTO public.online_judge_submission_details VALUES (12851, 531, 296, 'b6857e36-2f99-4e5a-bce7-71253422ec55', 'WRONG_ANSWER', 5, 796, '2026-08-09 05:47:45.056702+00', NULL, NULL, '-939131658
');
INSERT INTO public.online_judge_submission_details VALUES (12852, 531, 297, '24ba4196-5c5d-41f4-92cd-bbdd87342054', 'WRONG_ANSWER', 4, 800, '2026-08-09 05:47:45.056702+00', NULL, NULL, '-990377660
');
INSERT INTO public.online_judge_submission_details VALUES (12850, 531, 295, '713afeb6-ca77-4890-93a0-10a866d7900b', 'WRONG_ANSWER', 4, 848, '2026-08-09 05:47:45.056701+00', NULL, NULL, '-939355370
');
INSERT INTO public.online_judge_submission_details VALUES (12853, 531, 298, '440d1454-2095-4e6b-b04a-c0a6103ca167', 'WRONG_ANSWER', 4, 844, '2026-08-09 05:47:45.056703+00', NULL, NULL, '-108474702
');
INSERT INTO public.online_judge_submission_details VALUES (12854, 531, 299, '7e857323-0898-4923-90ea-3f3e9aa2c5ad', 'WRONG_ANSWER', 5, 864, '2026-08-09 05:47:45.056704+00', NULL, NULL, '-25922562
');
INSERT INTO public.online_judge_submission_details VALUES (12855, 531, 300, 'c5c0df62-33fa-491e-afb4-d56cebee0dbb', 'WRONG_ANSWER', 5, 848, '2026-08-09 05:47:45.056705+00', NULL, NULL, '-266662298
');
INSERT INTO public.online_judge_submission_details VALUES (12857, 531, 302, 'd1baab35-0fe6-4c03-93a0-305b2169e3dd', 'WRONG_ANSWER', 5, 872, '2026-08-09 05:47:45.056716+00', NULL, NULL, '-97771437
');
INSERT INTO public.online_judge_submission_details VALUES (12858, 531, 303, 'd5ec3565-75bf-48f7-8410-682ffdadea8d', 'WRONG_ANSWER', 5, 840, '2026-08-09 05:47:45.056717+00', NULL, NULL, '-189703074
');
INSERT INTO public.online_judge_submission_details VALUES (12859, 531, 304, '934d279a-849b-4ba1-9fcf-045e39c6b405', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:47:45.056718+00', NULL, NULL, '287509495
');
INSERT INTO public.online_judge_submission_details VALUES (12862, 531, 307, '106f2676-9fd6-4ddc-9f6b-d16dc4e1eab9', 'WRONG_ANSWER', 4, 836, '2026-08-09 05:47:45.056721+00', NULL, NULL, '-75351038
');
INSERT INTO public.online_judge_submission_details VALUES (12863, 531, 308, 'bdaa4591-142a-4455-a698-cf2ba185e2dd', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056722+00', NULL, NULL, '-692666012
');
INSERT INTO public.online_judge_submission_details VALUES (12861, 531, 306, 'f0276942-98ad-41a0-9457-af815e15b033', 'WRONG_ANSWER', 4, 888, '2026-08-09 05:47:45.05672+00', NULL, NULL, '-598707341
');
INSERT INTO public.online_judge_submission_details VALUES (12864, 531, 309, 'db2e3e89-e15e-48d3-90cd-3cd5b60c026a', 'WRONG_ANSWER', 6, 856, '2026-08-09 05:47:45.056723+00', NULL, NULL, '-868982983
');
INSERT INTO public.online_judge_submission_details VALUES (12868, 531, 313, '19a883fc-3ad7-4b8d-94d3-b3bc092eb596', 'WRONG_ANSWER', 4, 844, '2026-08-09 05:47:45.056731+00', NULL, NULL, '-848047212
');
INSERT INTO public.online_judge_submission_details VALUES (12866, 531, 311, 'cf7037ba-f9ec-4a19-a589-3607f5fa5192', 'WRONG_ANSWER', 4, 924, '2026-08-09 05:47:45.056725+00', NULL, NULL, '-667794497
');
INSERT INTO public.online_judge_submission_details VALUES (12867, 531, 312, '8ffe696c-921d-4326-83bd-2b761394a948', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056725+00', NULL, NULL, '-981937824
');
INSERT INTO public.online_judge_submission_details VALUES (11176, 497, 24, '1a7aec83-05e3-448a-bf10-520a086050c2', 'ACCEPTED', 4, 816, '2026-07-27 12:43:04.107375+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12827, 531, 272, '7bb4a512-f31e-48e9-9026-5f03d7a36855', 'WRONG_ANSWER', 4, 880, '2026-08-09 05:47:45.056672+00', NULL, NULL, '-731019844
');
INSERT INTO public.online_judge_submission_details VALUES (12833, 531, 278, 'b78b1a99-cd03-4d18-b8c4-1fcbf7bfbd81', 'WRONG_ANSWER', 5, 892, '2026-08-09 05:47:45.056681+00', NULL, NULL, '-739449446
');
INSERT INTO public.online_judge_submission_details VALUES (12869, 531, 314, '444c43c0-55ba-403e-84e0-0ce543ac39b7', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:47:45.056732+00', NULL, NULL, '-441223470
');
INSERT INTO public.online_judge_submission_details VALUES (12870, 531, 315, '73dc9275-c695-4d6c-98e3-4f4047c0a603', 'WRONG_ANSWER', 5, 832, '2026-08-09 05:47:45.056733+00', NULL, NULL, '-544714449
');
INSERT INTO public.online_judge_submission_details VALUES (12871, 531, 316, '7c4a96fb-ca42-43bc-8f11-35507cd606b1', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056734+00', NULL, NULL, '-924183543
');
INSERT INTO public.online_judge_submission_details VALUES (12872, 531, 317, 'd1699101-2665-4a8a-9894-b00d4391306b', 'WRONG_ANSWER', 4, 840, '2026-08-09 05:47:45.056734+00', NULL, NULL, '-773478399
');
INSERT INTO public.online_judge_submission_details VALUES (12873, 531, 318, '2c27140f-143b-42da-86fa-55f02212e6e6', 'WRONG_ANSWER', 5, 848, '2026-08-09 05:47:45.056735+00', NULL, NULL, '173324861
');
INSERT INTO public.online_judge_submission_details VALUES (12874, 531, 319, 'fe11f06d-fb28-41c1-b69e-bc71c30809fe', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056795+00', NULL, NULL, '-971520552
');
INSERT INTO public.online_judge_submission_details VALUES (12876, 531, 321, '37ad53a7-2c77-4180-be0c-cfe4b1103cac', 'WRONG_ANSWER', 5, 796, '2026-08-09 05:47:45.056797+00', NULL, NULL, '-663700120
');
INSERT INTO public.online_judge_submission_details VALUES (12875, 531, 320, 'cd8a6314-a13e-4ad7-b4ff-2d12c5da6f84', 'WRONG_ANSWER', 4, 784, '2026-08-09 05:47:45.056796+00', NULL, NULL, '-472009269
');
INSERT INTO public.online_judge_submission_details VALUES (12877, 531, 322, '4c434498-c231-4d57-b0f5-a4f254335513', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056798+00', NULL, NULL, '-152464498
');
INSERT INTO public.online_judge_submission_details VALUES (12878, 531, 323, 'cfbb534d-ee1a-4c4a-8666-72aa81786db6', 'WRONG_ANSWER', 5, 792, '2026-08-09 05:47:45.056799+00', NULL, NULL, '-74504972
');
INSERT INTO public.online_judge_submission_details VALUES (12880, 531, 325, '83615d92-1c30-4bd7-8b25-4e5b7c83fc30', 'WRONG_ANSWER', 5, 888, '2026-08-09 05:47:45.056805+00', NULL, NULL, '-48658914
');
INSERT INTO public.online_judge_submission_details VALUES (12879, 531, 324, '3d9183d0-5807-4fde-b331-a6f5faf5434b', 'WRONG_ANSWER', 4, 800, '2026-08-09 05:47:45.056804+00', NULL, NULL, '200408920
');
INSERT INTO public.online_judge_submission_details VALUES (12881, 531, 326, '5b64b0e5-c697-4c75-af70-cc3853a92537', 'WRONG_ANSWER', 5, 784, '2026-08-09 05:47:45.056807+00', NULL, NULL, '-674869721
');
INSERT INTO public.online_judge_submission_details VALUES (12882, 531, 327, '39e67859-7feb-40d8-9a5e-d0ac8bf33261', 'WRONG_ANSWER', 5, 928, '2026-08-09 05:47:45.056807+00', NULL, NULL, '-593465933
');
INSERT INTO public.online_judge_submission_details VALUES (12883, 531, 328, '151e16fd-aab4-4b10-88fa-d66d0b0d2fcf', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:47:45.056808+00', NULL, NULL, '-246776249
');
INSERT INTO public.online_judge_submission_details VALUES (12884, 531, 329, '31850b19-73cd-44a1-8f24-5fddee8c19b5', 'WRONG_ANSWER', 4, 868, '2026-08-09 05:47:45.056809+00', NULL, NULL, '-651140687
');
INSERT INTO public.online_judge_submission_details VALUES (12885, 531, 330, '113d287b-b508-4b17-a05b-17cccfa8930b', 'WRONG_ANSWER', 4, 812, '2026-08-09 05:47:45.05681+00', NULL, NULL, '-802598445
');
INSERT INTO public.online_judge_submission_details VALUES (12886, 531, 331, 'e0617f5c-b098-489b-9a7f-d9ded48d6b79', 'WRONG_ANSWER', 5, 848, '2026-08-09 05:47:45.056811+00', NULL, NULL, '-395291432
');
INSERT INTO public.online_judge_submission_details VALUES (12887, 531, 332, '986c8e7c-c989-48b2-838a-8d27389828bc', 'WRONG_ANSWER', 5, 840, '2026-08-09 05:47:45.056812+00', NULL, NULL, '-782336589
');
INSERT INTO public.online_judge_submission_details VALUES (12888, 531, 333, '5af4c330-46bb-4e10-8235-4a62790109d3', 'WRONG_ANSWER', 5, 800, '2026-08-09 05:47:45.056813+00', NULL, NULL, '-296446360
');
INSERT INTO public.online_judge_submission_details VALUES (12889, 531, 334, 'e4504480-96b9-4d2f-9ca1-4a52564d7ff1', 'WRONG_ANSWER', 4, 860, '2026-08-09 05:47:45.056814+00', NULL, NULL, '-729426496
');
INSERT INTO public.online_judge_submission_details VALUES (12890, 531, 335, 'eed95097-3834-4d83-a4f4-8b86d8fa29a1', 'WRONG_ANSWER', 4, 816, '2026-08-09 05:47:45.056814+00', NULL, NULL, '-686165019
');
INSERT INTO public.online_judge_submission_details VALUES (12892, 531, 337, '95b49280-e9fc-41f6-b0f7-c39708ef9988', 'WRONG_ANSWER', 5, 896, '2026-08-09 05:47:45.056821+00', NULL, NULL, '-746199998
');
INSERT INTO public.online_judge_submission_details VALUES (12891, 531, 336, '3b370e83-5d5e-411c-b81d-142921b36032', 'WRONG_ANSWER', 5, 872, '2026-08-09 05:47:45.05682+00', NULL, NULL, '-366086638
');
INSERT INTO public.online_judge_submission_details VALUES (12893, 531, 338, '2f1511dc-0a30-45a4-b3c0-123c35ad252b', 'WRONG_ANSWER', 4, 964, '2026-08-09 05:47:45.056822+00', NULL, NULL, '-797434856
');
INSERT INTO public.online_judge_submission_details VALUES (11215, 497, 81, '61d1388d-1b8a-4551-9ad6-20065bacca10', 'ACCEPTED', 4, 888, '2026-07-27 12:43:04.107483+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (11221, 497, 87, '4ba8a1bf-eef9-4258-bf0a-01423515cd4b', 'ACCEPTED', 4, 844, '2026-07-27 12:43:04.107492+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (11226, 497, 92, '8a8e3e1c-24a0-41c1-9575-b33f6f89432d', 'ACCEPTED', 4, 792, '2026-07-27 12:43:04.107505+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (12814, 531, 259, '0913c0fb-d40d-4271-8003-7916f2c46532', 'WRONG_ANSWER', 4, 888, '2026-08-09 05:47:45.056656+00', NULL, NULL, '-677905960
');
INSERT INTO public.online_judge_submission_details VALUES (12820, 531, 265, 'fbe4c81f-9d7f-4f67-89d3-727d69aed523', 'WRONG_ANSWER', 5, 840, '2026-08-09 05:47:45.05666+00', NULL, NULL, '-116844516
');
INSERT INTO public.online_judge_submission_details VALUES (12825, 531, 270, '430a82d0-dac6-47b8-beb7-20e6b884afa2', 'WRONG_ANSWER', 4, 892, '2026-08-09 05:47:45.05667+00', NULL, NULL, '-897572118
');
INSERT INTO public.online_judge_submission_details VALUES (11233, 497, 99, '2d410178-cda8-4693-8779-cd9f2bd72f39', 'ACCEPTED', 4, 828, '2026-07-27 12:43:04.107516+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (11238, 497, 104, '10da68d5-2a92-4a46-9b63-6f86faf247f8', 'ACCEPTED', 4, 880, '2026-07-27 12:43:04.107523+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (12840, 531, 285, 'a8b633eb-443b-4bb6-a0e0-86f5c62a1ab9', 'WRONG_ANSWER', 5, 1524, '2026-08-09 05:47:45.056688+00', NULL, NULL, '-750310846
');
INSERT INTO public.online_judge_submission_details VALUES (12841, 531, 286, '578b2946-cfed-4218-bd38-2721c73aa120', 'WRONG_ANSWER', 4, 1316, '2026-08-09 05:47:45.056689+00', NULL, NULL, '-474726669
');
INSERT INTO public.online_judge_submission_details VALUES (12842, 531, 287, '8dff5719-f785-44c0-9aeb-2ad9bdbb2ae7', 'WRONG_ANSWER', 4, 1516, '2026-08-09 05:47:45.05669+00', NULL, NULL, '-376697931
');
INSERT INTO public.online_judge_submission_details VALUES (12846, 531, 291, 'f726a61f-e42c-45cd-a2ea-2182cbf9830b', 'WRONG_ANSWER', 5, 796, '2026-08-09 05:47:45.056697+00', NULL, NULL, '-661843946
');
INSERT INTO public.online_judge_submission_details VALUES (12849, 531, 294, 'a4d554b2-5faf-4685-8e2e-c1bac8d57328', 'WRONG_ANSWER', 5, 796, '2026-08-09 05:47:45.0567+00', NULL, NULL, '-419822339
');
INSERT INTO public.online_judge_submission_details VALUES (12856, 531, 301, 'bc732813-df19-4ae8-a142-5adaeedea605', 'WRONG_ANSWER', 4, 836, '2026-08-09 05:47:45.05671+00', NULL, NULL, '-508273831
');
INSERT INTO public.online_judge_submission_details VALUES (12860, 531, 305, '6f2fd3a8-4e9e-4dcb-864f-4a756c20fdcf', 'WRONG_ANSWER', 4, 880, '2026-08-09 05:47:45.056719+00', NULL, NULL, '-568913764
');
INSERT INTO public.online_judge_submission_details VALUES (12865, 531, 310, 'b76c6168-e84d-4bd6-b610-3b175a51d021', 'WRONG_ANSWER', 5, 844, '2026-08-09 05:47:45.056724+00', NULL, NULL, '3579547
');
INSERT INTO public.online_judge_submission_details VALUES (12899, 532, 244, 'fdf392da-45cb-4e4c-a585-fc362809bb5e', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:49:06.901148+00', NULL, NULL, '-701799749
');
INSERT INTO public.online_judge_submission_details VALUES (12897, 532, 242, '74151490-d1ea-416a-a971-3f71a529fa8d', 'WRONG_ANSWER', 4, 852, '2026-08-09 05:49:06.901146+00', NULL, NULL, '-884737619
');
INSERT INTO public.online_judge_submission_details VALUES (12894, 532, 239, 'd2e3f69f-c551-4098-a5f7-54bebc889a43', 'WRONG_ANSWER', 4, 760, '2026-08-09 05:49:06.901129+00', NULL, NULL, '-645872732
');
INSERT INTO public.online_judge_submission_details VALUES (12898, 532, 243, '02ab3684-884e-4a4b-b12d-0515143359c9', 'WRONG_ANSWER', 4, 852, '2026-08-09 05:49:06.901148+00', NULL, NULL, '-813243190
');
INSERT INTO public.online_judge_submission_details VALUES (12901, 532, 246, '087ebcb8-dfda-4867-a53f-57171b712ba2', 'WRONG_ANSWER', 4, 884, '2026-08-09 05:49:06.90115+00', NULL, NULL, '-237445957
');
INSERT INTO public.online_judge_submission_details VALUES (12902, 532, 247, '307c9830-eaf2-4a8d-ab11-4149fe4b2295', 'WRONG_ANSWER', 4, 860, '2026-08-09 05:49:06.901151+00', NULL, NULL, '-830512507
');
INSERT INTO public.online_judge_submission_details VALUES (12903, 532, 248, '80c85ca5-92d7-4d35-a311-1068a471de1e', 'WRONG_ANSWER', 4, 856, '2026-08-09 05:49:06.901152+00', NULL, NULL, '-850856725
');
INSERT INTO public.online_judge_submission_details VALUES (12904, 532, 249, '29dfb8fe-595f-4264-8a96-9478b640fae9', 'WRONG_ANSWER', 5, 868, '2026-08-09 05:49:06.901153+00', NULL, NULL, '-532281182
');
INSERT INTO public.online_judge_submission_details VALUES (12905, 532, 250, 'd6da9a7c-8970-4499-807c-21bce01a507e', 'WRONG_ANSWER', 4, 892, '2026-08-09 05:49:06.901155+00', NULL, NULL, '-930693700
');
INSERT INTO public.online_judge_submission_details VALUES (12907, 532, 252, '57738be5-c241-4f90-886d-0c4153044f7c', 'WRONG_ANSWER', 5, 2784, '2026-08-09 05:49:06.901177+00', NULL, NULL, '-199896942
');
INSERT INTO public.online_judge_submission_details VALUES (12908, 532, 253, '50111785-0d22-4413-a4a6-c8f2388ca605', 'WRONG_ANSWER', 4, 804, '2026-08-09 05:49:06.901178+00', NULL, NULL, '-973336175
');
INSERT INTO public.online_judge_submission_details VALUES (12909, 532, 254, 'f8284d96-adaa-46bf-b24f-4b686ab4c908', 'WRONG_ANSWER', 4, 884, '2026-08-09 05:49:06.901179+00', NULL, NULL, '-784987059
');
INSERT INTO public.online_judge_submission_details VALUES (12910, 532, 255, '763b5e2d-d028-489d-973f-2bc32676bc85', 'WRONG_ANSWER', 4, 832, '2026-08-09 05:49:06.90118+00', NULL, NULL, '482881795
');
INSERT INTO public.online_judge_submission_details VALUES (12913, 532, 258, '2c36b1b5-2a1e-4bc9-ada0-e6ca40f98cbb', 'WRONG_ANSWER', 4, 800, '2026-08-09 05:49:06.901183+00', NULL, NULL, '-474513287
');
INSERT INTO public.online_judge_submission_details VALUES (12912, 532, 257, '644ade65-107c-4a40-97a2-c41a2152962d', 'WRONG_ANSWER', 5, 2520, '2026-08-09 05:49:06.901182+00', NULL, NULL, '-478964202
');
INSERT INTO public.online_judge_submission_details VALUES (12914, 532, 259, '752485f2-ddbf-40a3-b008-40fc663b5bf8', 'WRONG_ANSWER', 5, 788, '2026-08-09 05:49:06.901184+00', NULL, NULL, '-677905960
');
INSERT INTO public.online_judge_submission_details VALUES (12915, 532, 260, '6617aadc-6612-424a-85b5-805ee6ecb6d5', 'WRONG_ANSWER', 4, 800, '2026-08-09 05:49:06.901185+00', NULL, NULL, '655063780
');
INSERT INTO public.online_judge_submission_details VALUES (12916, 532, 261, '8be40f59-4075-464e-94e5-b173ed6240bb', 'WRONG_ANSWER', 5, 800, '2026-08-09 05:49:06.901185+00', NULL, NULL, '-355171311
');
INSERT INTO public.online_judge_submission_details VALUES (12918, 532, 263, 'abaaa66b-75fe-487e-bfdb-333156c455d1', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:49:06.901193+00', NULL, NULL, '-45316317
');
INSERT INTO public.online_judge_submission_details VALUES (12919, 532, 264, '3f84cb8b-5f98-4f1d-8736-4c182a94f95b', 'WRONG_ANSWER', 4, 868, '2026-08-09 05:49:06.901194+00', NULL, NULL, '-92946569
');
INSERT INTO public.online_judge_submission_details VALUES (12921, 532, 266, 'd1c09934-d45d-46aa-8365-19cbdcefb152', 'WRONG_ANSWER', 4, 864, '2026-08-09 05:49:06.901196+00', NULL, NULL, '-492183217
');
INSERT INTO public.online_judge_submission_details VALUES (12922, 532, 267, 'bea4ccde-2e86-40a2-9d3b-0e200116f8d7', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:49:06.901197+00', NULL, NULL, '-844625698
');
INSERT INTO public.online_judge_submission_details VALUES (12923, 532, 268, '2bac8d68-842e-4789-92c3-a1be7a583781', 'WRONG_ANSWER', 5, 828, '2026-08-09 05:49:06.901198+00', NULL, NULL, '-806269618
');
INSERT INTO public.online_judge_submission_details VALUES (12924, 532, 269, 'e4dc6acf-8bb4-4f28-a4a7-e2566f845dc8', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:49:06.901198+00', NULL, NULL, '-998098427
');
INSERT INTO public.online_judge_submission_details VALUES (12927, 532, 272, 'be7257dc-f50d-4856-bcb5-63acaf3980d9', 'WRONG_ANSWER', 4, 856, '2026-08-09 05:49:06.901201+00', NULL, NULL, '-731019844
');
INSERT INTO public.online_judge_submission_details VALUES (12928, 532, 273, '7643ba8f-17ca-4bf6-b17b-86b30dde4dd1', 'WRONG_ANSWER', 5, 824, '2026-08-09 05:49:06.901202+00', NULL, NULL, '104706192
');
INSERT INTO public.online_judge_submission_details VALUES (12926, 532, 271, '0cc5ebc8-2e6a-4e48-8830-f116a1e25335', 'WRONG_ANSWER', 5, 800, '2026-08-09 05:49:06.9012+00', NULL, NULL, '-683470783
');
INSERT INTO public.online_judge_submission_details VALUES (12929, 532, 274, '97ddc715-1849-48d2-9832-f2b14db5c43a', 'WRONG_ANSWER', 5, 888, '2026-08-09 05:49:06.901203+00', NULL, NULL, '-342671158
');
INSERT INTO public.online_judge_submission_details VALUES (12930, 532, 275, '1cceaf81-1790-4c18-91cd-c0cfb39077bd', 'WRONG_ANSWER', 5, 800, '2026-08-09 05:49:06.901207+00', NULL, NULL, '300548909
');
INSERT INTO public.online_judge_submission_details VALUES (12932, 532, 277, '7b979ae7-155c-4a37-85ae-0ed5ec016493', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:49:06.901209+00', NULL, NULL, '-994516475
');
INSERT INTO public.online_judge_submission_details VALUES (12933, 532, 278, 'fb9f8e69-1d55-40ac-90d2-e3b760510f16', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:49:06.901209+00', NULL, NULL, '-739449446
');
INSERT INTO public.online_judge_submission_details VALUES (12934, 532, 279, '182dfdfb-1fdd-47b5-bc52-bc6f863027c7', 'WRONG_ANSWER', 4, 860, '2026-08-09 05:49:06.90121+00', NULL, NULL, '-621143496
');
INSERT INTO public.online_judge_submission_details VALUES (12935, 532, 280, '123482f9-2ef1-4238-9dd9-fd65fd524c42', 'WRONG_ANSWER', 5, 892, '2026-08-09 05:49:06.901211+00', NULL, NULL, '-923284319
');
INSERT INTO public.online_judge_submission_details VALUES (12937, 532, 282, '81162041-ea1c-4256-b8f6-e8f035a5ca9b', 'WRONG_ANSWER', 5, 952, '2026-08-09 05:49:06.901213+00', NULL, NULL, '640174427
');
INSERT INTO public.online_judge_submission_details VALUES (12938, 532, 283, '66ffbb09-6902-4308-b2c0-555b23adb537', 'WRONG_ANSWER', 5, 812, '2026-08-09 05:49:06.901214+00', NULL, NULL, '-45003757
');
INSERT INTO public.online_judge_submission_details VALUES (12939, 532, 284, 'e2e94485-d0c1-4baf-ad46-35e45a817b5d', 'WRONG_ANSWER', 5, 872, '2026-08-09 05:49:06.901215+00', NULL, NULL, '-613010501
');
INSERT INTO public.online_judge_submission_details VALUES (12940, 532, 285, '6155190c-655e-4b16-808e-d180faee2573', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:49:06.901216+00', NULL, NULL, '-750310846
');
INSERT INTO public.online_judge_submission_details VALUES (12942, 532, 287, '2fa28533-0c83-454f-8342-53ee68ffb49b', 'WRONG_ANSWER', 5, 804, '2026-08-09 05:49:06.901221+00', NULL, NULL, '-376697931
');
INSERT INTO public.online_judge_submission_details VALUES (12944, 532, 289, 'e7d650b2-8010-4c55-af04-6d42ef860409', 'WRONG_ANSWER', 4, 788, '2026-08-09 05:49:06.901224+00', NULL, NULL, '-397193750
');
INSERT INTO public.online_judge_submission_details VALUES (12946, 532, 291, '8dda38d1-7083-4112-9b97-479ba90069bb', 'WRONG_ANSWER', 4, 788, '2026-08-09 05:49:06.901226+00', NULL, NULL, '-661843946
');
INSERT INTO public.online_judge_submission_details VALUES (12943, 532, 288, '65aac09b-c618-4e32-8e43-ed95894c6ecd', 'WRONG_ANSWER', 4, 884, '2026-08-09 05:49:06.901223+00', NULL, NULL, '-858101099
');
INSERT INTO public.online_judge_submission_details VALUES (12947, 532, 292, 'e275af84-6182-4e30-84b0-ac9450568a4f', 'WRONG_ANSWER', 5, 796, '2026-08-09 05:49:06.901227+00', NULL, NULL, '100290523
');
INSERT INTO public.online_judge_submission_details VALUES (12948, 532, 293, '8e3fa1ff-be53-4854-834b-e3070dd4f6be', 'WRONG_ANSWER', 4, 844, '2026-08-09 05:49:06.901227+00', NULL, NULL, '-856400008
');
INSERT INTO public.online_judge_submission_details VALUES (12949, 532, 294, '81c86ca4-1f35-49f3-9520-9b25d558b608', 'WRONG_ANSWER', 6, 868, '2026-08-09 05:49:06.901228+00', NULL, NULL, '-419822339
');
INSERT INTO public.online_judge_submission_details VALUES (12950, 532, 295, '5eb84d85-d6ea-4fae-af79-fb731094c971', 'WRONG_ANSWER', 5, 808, '2026-08-09 05:49:06.901229+00', NULL, NULL, '-939355370
');
INSERT INTO public.online_judge_submission_details VALUES (11274, 498, 6, 'c784424c-3721-4db0-be29-d62ddc189976', 'COMPILATION_ERROR', 0, NULL, '2026-07-28 08:25:41.888726+00', 'Main.java:7: error: cannot find symbol
        String s = sc.nextLine();
                   ^
  symbol:   variable sc
  location: class Main
Main.java:10: error: cannot find symbol
        StrinbBuilder stringReverse = sb.reverse();
        ^
  symbol:   class StrinbBuilder
  location: class Main
2 errors
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (11273, 498, 5, '0159c554-8e8e-47c8-bd6a-a64eb9198bda', 'COMPILATION_ERROR', 0, NULL, '2026-07-28 08:25:41.888714+00', 'Main.java:7: error: cannot find symbol
        String s = sc.nextLine();
                   ^
  symbol:   variable sc
  location: class Main
Main.java:10: error: cannot find symbol
        StrinbBuilder stringReverse = sb.reverse();
        ^
  symbol:   class StrinbBuilder
  location: class Main
2 errors
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (11276, 499, 6, 'df0ad2ec-c01d-476b-8001-458b6e58913d', 'COMPILATION_ERROR', 0, NULL, '2026-07-28 08:25:47.32249+00', 'Main.java:10: error: cannot find symbol
        StrinbBuilder stringReverse = sb.reverse();
        ^
  symbol:   class StrinbBuilder
  location: class Main
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (11275, 499, 5, 'dce8181b-2cc1-45d8-b656-68ae6e99b5c1', 'COMPILATION_ERROR', 0, NULL, '2026-07-28 08:25:47.322486+00', 'Main.java:10: error: cannot find symbol
        StrinbBuilder stringReverse = sb.reverse();
        ^
  symbol:   class StrinbBuilder
  location: class Main
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (11278, 500, 6, 'fad6631a-3ab8-49f5-95a9-eebe91d91692', 'WRONG_ANSWER', 113, 12536, '2026-07-28 08:26:17.774038+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (11277, 500, 5, '0445f3f7-51ca-4f73-8cd7-76226d65f7b6', 'ACCEPTED', 124, 12644, '2026-07-28 08:26:17.774033+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (11279, 501, 5, '15acae9e-878e-4dc7-a2a4-b75c80cf2622', 'ACCEPTED', 118, 12560, '2026-07-28 08:27:06.628049+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (11280, 501, 6, 'c88260f6-ed97-4db1-bbd1-7f41c06be957', 'WRONG_ANSWER', 114, 12876, '2026-07-28 08:27:06.62806+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (11281, 502, 5, 'c374768f-6a51-4460-b537-ca998a74ec05', 'ACCEPTED', 114, 12564, '2026-07-28 08:27:50.812457+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (11282, 502, 6, 'a3b9760d-acde-4884-9a6e-49952d6c4e61', 'ACCEPTED', 111, 12628, '2026-07-28 08:27:50.812461+00', NULL, NULL, 'NO
');
INSERT INTO public.online_judge_submission_details VALUES (11334, 505, 5, '9e5f5e1d-793c-4dc0-8699-a1a516f4b69a', 'ACCEPTED', 116, 16392, '2026-07-29 00:20:02.436676+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (11335, 505, 6, 'a4d4840f-5594-45f0-b2d0-06b50127a263', 'ACCEPTED', 113, 12700, '2026-07-29 00:20:02.436694+00', NULL, NULL, 'NO
');
INSERT INTO public.online_judge_submission_details VALUES (11339, 506, 24, '3f438cce-af39-4bb0-904f-ff2b841c8add', 'ACCEPTED', 5, 2544, '2026-07-29 00:20:12.161991+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11340, 506, 25, 'abd0d8f2-8caf-4969-8b84-bba2f5907411', 'ACCEPTED', 4, 956, '2026-07-29 00:20:12.161993+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (11336, 506, 21, '87e203aa-0cbf-4666-b001-4deab22844c5', 'ACCEPTED', 4, 15260, '2026-07-29 00:20:12.16198+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11337, 506, 22, '1ec181f3-9d62-45ba-8565-bf42a659fc26', 'ACCEPTED', 4, 780, '2026-07-29 00:20:12.161986+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (11338, 506, 23, '01ecd1bc-2b93-4f13-82ac-1469abce9446', 'ACCEPTED', 4, 1060, '2026-07-29 00:20:12.161989+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11341, 506, 26, '4c55ed31-df83-498b-910d-83d07abd9a5f', 'ACCEPTED', 4, 980, '2026-07-29 00:20:12.161996+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (11343, 506, 28, '0ce5e29a-0829-4a70-aeab-f628b4c6ed76', 'ACCEPTED', 4, 816, '2026-07-29 00:20:12.162+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (11342, 506, 27, '2dd341af-4d39-480f-915e-da1b25385e1a', 'ACCEPTED', 4, 860, '2026-07-29 00:20:12.161998+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11345, 506, 30, '6058ce55-b167-4d72-aff6-8bc137b0b816', 'ACCEPTED', 4, 808, '2026-07-29 00:20:12.162004+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11344, 506, 29, '47156217-cbef-4a7c-93c9-50d5d5c75c81', 'ACCEPTED', 4, 908, '2026-07-29 00:20:12.162002+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (11346, 506, 31, 'f2ef35e5-3cbc-401b-b413-0340bd9ccf31', 'ACCEPTED', 4, 936, '2026-07-29 00:20:12.162006+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (11347, 506, 32, 'e8351629-a0aa-48f0-a984-b3ed92523584', 'ACCEPTED', 4, 836, '2026-07-29 00:20:12.162008+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11348, 506, 33, 'ba13d019-8057-4b8d-82e1-1cb8baf11e7e', 'ACCEPTED', 4, 784, '2026-07-29 00:20:12.162011+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11349, 506, 34, '565cf167-f16e-4217-a1a1-0590017477ff', 'ACCEPTED', 4, 804, '2026-07-29 00:20:12.162013+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (11351, 506, 36, '372e4f32-4087-4367-b803-aa0ef29c22ea', 'ACCEPTED', 4, 816, '2026-07-29 00:20:12.162017+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (11350, 506, 35, '94600fd1-2aeb-465a-a73a-bb5b2c0b5536', 'ACCEPTED', 4, 792, '2026-07-29 00:20:12.162015+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (11352, 506, 37, '8d326bcb-2bac-46dc-b522-3134849dffa5', 'ACCEPTED', 4, 864, '2026-07-29 00:20:12.162019+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11353, 506, 38, '32ab0b83-4472-4415-95d6-7c5c9e0b1fb8', 'ACCEPTED', 4, 792, '2026-07-29 00:20:12.162021+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (11354, 506, 57, '3a45d7be-6fb3-4ac4-a075-10f146e3f0a7', 'ACCEPTED', 4, 800, '2026-07-29 00:20:12.162023+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (11355, 506, 58, 'c683ee4e-cc69-40c4-a50a-aa7fd2b409f5', 'ACCEPTED', 4, 864, '2026-07-29 00:20:12.162025+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11357, 506, 60, '269e8c44-cafe-47ca-9690-8670b6970add', 'ACCEPTED', 4, 872, '2026-07-29 00:20:12.162029+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (11356, 506, 59, '25cdc716-4bbe-4639-b818-b1eeb37b649e', 'ACCEPTED', 4, 876, '2026-07-29 00:20:12.162027+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (11358, 506, 61, '0c45399c-ef04-40bf-adba-5e302dccc284', 'ACCEPTED', 4, 900, '2026-07-29 00:20:12.162031+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (11359, 506, 62, '71c9723a-2e07-49ff-aa17-21ae5e69b92a', 'ACCEPTED', 4, 900, '2026-07-29 00:20:12.162033+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (11360, 506, 63, '82e10c55-a694-4ef5-9ecb-3cf68e08957e', 'ACCEPTED', 4, 800, '2026-07-29 00:20:12.162035+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (11361, 506, 64, '9083314c-e74d-475f-af6f-c68d9ad8cf96', 'ACCEPTED', 4, 852, '2026-07-29 00:20:12.162037+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (11362, 506, 65, 'bdf236f4-668e-4f3f-ab36-251428dc801f', 'ACCEPTED', 4, 852, '2026-07-29 00:20:12.16204+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11363, 506, 66, 'fd4b6212-7004-4128-8d16-8ed0cd4883c7', 'ACCEPTED', 4, 892, '2026-07-29 00:20:12.162042+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (11364, 506, 67, '71347b11-95cb-4421-8a94-42e4e5f53bb4', 'ACCEPTED', 4, 848, '2026-07-29 00:20:12.162044+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (11365, 506, 68, '54d71a50-a903-404e-9d94-32d7bd8932b6', 'ACCEPTED', 4, 868, '2026-07-29 00:20:12.16422+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (11366, 506, 69, '5fbd25e4-affc-4887-9f6b-0900b3f76be2', 'ACCEPTED', 4, 880, '2026-07-29 00:20:12.164234+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11367, 506, 70, '9b805c2a-bebd-4627-8e1e-8899b03c75eb', 'ACCEPTED', 4, 844, '2026-07-29 00:20:12.164241+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11368, 506, 71, 'dd22e29f-5c9a-4abe-8462-162ff6e8f41f', 'ACCEPTED', 4, 792, '2026-07-29 00:20:12.164243+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11369, 506, 72, '729e96c5-38db-4bbf-9938-58b3108a425f', 'ACCEPTED', 4, 800, '2026-07-29 00:20:12.164246+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11371, 506, 74, '9507603d-2026-4df7-8ff7-9c3111af4325', 'ACCEPTED', 4, 868, '2026-07-29 00:20:12.164251+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11370, 506, 73, 'f1eafa06-f5ff-45bd-b22c-057a0334d7a6', 'ACCEPTED', 4, 796, '2026-07-29 00:20:12.164248+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (12953, 532, 298, '26b5d203-e565-4fc4-91a2-ac3fa12d625c', 'WRONG_ANSWER', 4, 868, '2026-08-09 05:49:06.901235+00', NULL, NULL, '-108474702
');
INSERT INTO public.online_judge_submission_details VALUES (12955, 532, 300, '64406a20-7e74-4907-9b38-8a5e7d9057f6', 'WRONG_ANSWER', 4, 860, '2026-08-09 05:49:06.901237+00', NULL, NULL, '-266662298
');
INSERT INTO public.online_judge_submission_details VALUES (12956, 532, 301, '310bde93-3b9e-4b10-abcf-c0b8daf624ac', 'WRONG_ANSWER', 4, 864, '2026-08-09 05:49:06.901238+00', NULL, NULL, '-508273831
');
INSERT INTO public.online_judge_submission_details VALUES (12957, 532, 302, '5fa5f3f2-2569-4b10-a50c-41e77166420c', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:49:06.901239+00', NULL, NULL, '-97771437
');
INSERT INTO public.online_judge_submission_details VALUES (11284, 503, 12, 'dfcebc3e-ef44-4a8e-b965-ab2e20e02bc7', 'ACCEPTED', 4, 968, '2026-07-28 23:06:29.947188+00', NULL, NULL, '4
');
INSERT INTO public.online_judge_submission_details VALUES (11283, 503, 11, 'f43dd808-5acd-4129-a035-7652452121a0', 'ACCEPTED', 4, 888, '2026-07-28 23:06:29.947179+00', NULL, NULL, '4
');
INSERT INTO public.online_judge_submission_details VALUES (11373, 506, 76, 'f6f81f25-b9de-4709-b1e4-b0a6f8c3e416', 'ACCEPTED', 4, 796, '2026-07-29 00:20:12.164255+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (11372, 506, 75, 'e8e2c14c-a385-4e45-a2b0-bfe6433bb973', 'ACCEPTED', 4, 864, '2026-07-29 00:20:12.164253+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (11374, 506, 77, '03a7fac4-cbc4-4b8c-a4ad-e505f669c18e', 'ACCEPTED', 4, 864, '2026-07-29 00:20:12.164257+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (11375, 506, 78, 'ca00bb4a-7c14-46d5-b9f0-68b5e328ca62', 'ACCEPTED', 5, 904, '2026-07-29 00:20:12.164258+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11376, 506, 79, '43a6ba3b-9e84-4f93-8f1e-c5f2725d019a', 'ACCEPTED', 5, 776, '2026-07-29 00:20:12.16426+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11377, 506, 80, 'd89e7337-9b9c-4373-bc4e-1104af493c54', 'ACCEPTED', 4, 808, '2026-07-29 00:20:12.164262+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (11379, 506, 82, 'c62a25ea-5ab9-4266-ad9e-abaa36b6c6e6', 'ACCEPTED', 4, 852, '2026-07-29 00:20:12.164266+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (11378, 506, 81, 'ba4ab52e-6c36-4de7-b6a9-82e8c9f68c44', 'ACCEPTED', 4, 792, '2026-07-29 00:20:12.164264+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (11380, 506, 83, '03ca229a-cfef-4111-8f3a-a1b7a9576300', 'ACCEPTED', 4, 836, '2026-07-29 00:20:12.164269+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (11381, 506, 84, 'e9d5b527-0da4-48b2-85f4-d2e5a8804ae9', 'ACCEPTED', 4, 800, '2026-07-29 00:20:12.164271+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (11382, 506, 85, 'c6488b21-7937-430d-8c1c-9074526ab7fc', 'ACCEPTED', 4, 776, '2026-07-29 00:20:12.164273+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (11383, 506, 86, '65073041-0886-40f9-99a5-90735f0b51dd', 'ACCEPTED', 5, 896, '2026-07-29 00:20:12.164275+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (11384, 506, 87, '4f68b833-b272-4181-92cc-24261d46b015', 'ACCEPTED', 4, 820, '2026-07-29 00:20:12.164277+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (11385, 506, 88, 'bf69b338-1045-4437-b676-991dd07372bc', 'ACCEPTED', 4, 792, '2026-07-29 00:20:12.164279+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (11388, 506, 91, 'ef1a5c9a-91c1-4318-8297-e24524d1e2b0', 'ACCEPTED', 4, 884, '2026-07-29 00:20:12.164286+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (11386, 506, 89, '537e09a0-2aca-4151-a433-e4ce1bbdd0f4', 'ACCEPTED', 5, 840, '2026-07-29 00:20:12.164282+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (11389, 506, 92, '8d960ad4-beea-47f6-9791-b63eb52a4f86', 'ACCEPTED', 4, 796, '2026-07-29 00:20:12.164288+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (11391, 506, 94, '5f1d2b57-271e-42fb-b3c1-6cae3121975c', 'ACCEPTED', 4, 796, '2026-07-29 00:20:12.164292+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (11393, 506, 96, '9a7b0e11-0201-4aa7-94d7-a7656d772df3', 'ACCEPTED', 4, 884, '2026-07-29 00:20:12.164296+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (11390, 506, 93, '98b0c019-a842-4f96-b547-d705828aa850', 'ACCEPTED', 4, 816, '2026-07-29 00:20:12.16429+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (11394, 506, 97, '715a0f89-4d36-4534-948e-85a10a81885c', 'ACCEPTED', 4, 836, '2026-07-29 00:20:12.164298+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (11395, 506, 98, '7a87b878-74f3-4ff8-8452-b70f487e796c', 'ACCEPTED', 4, 888, '2026-07-29 00:20:12.1643+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (11396, 506, 99, 'c3e219c7-e300-4b99-90e9-7e519c593948', 'ACCEPTED', 4, 840, '2026-07-29 00:20:12.164302+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (11397, 506, 100, '892660f8-0f2a-45f0-a93e-b73d8326f58f', 'ACCEPTED', 4, 904, '2026-07-29 00:20:12.164304+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (11398, 506, 101, '3d6802cf-2d57-4f11-ba80-8a8af17dd4aa', 'ACCEPTED', 4, 800, '2026-07-29 00:20:12.164306+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (11399, 506, 102, '70490a87-a437-4662-83e8-f019c4875d98', 'ACCEPTED', 4, 804, '2026-07-29 00:20:12.164308+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (11400, 506, 103, 'e6a93a6d-73db-44c1-8f2e-45226963a4e4', 'ACCEPTED', 5, 792, '2026-07-29 00:20:12.16431+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (11402, 506, 105, '8df53374-d905-4ba3-a872-807795a0e932', 'ACCEPTED', 4, 856, '2026-07-29 00:20:12.164314+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (11404, 506, 107, 'ec15f7db-c522-44c1-b6fd-3e2f284ec639', 'ACCEPTED', 4, 896, '2026-07-29 00:20:12.164318+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (11403, 506, 106, '2802cba9-9c07-47f5-83c6-889c4f8cc1c6', 'ACCEPTED', 4, 860, '2026-07-29 00:20:12.164316+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (11405, 506, 108, '37399b4f-3b81-451f-9d89-f375f50d9788', 'ACCEPTED', 4, 880, '2026-07-29 00:20:12.16432+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11407, 506, 110, '8ae8a61b-b0e6-4d76-a3aa-83668f76dc91', 'ACCEPTED', 4, 892, '2026-07-29 00:20:12.164324+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (11408, 506, 111, 'd5c9bc3f-eacc-4f23-ad74-68233877dabc', 'ACCEPTED', 4, 808, '2026-07-29 00:20:12.164326+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (11409, 506, 112, '8337a723-b85a-426a-8ee3-41acc8ef0a7b', 'ACCEPTED', 4, 860, '2026-07-29 00:20:12.164328+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (11410, 506, 113, '01197481-9313-4598-9033-cfcf8f4997f4', 'ACCEPTED', 4, 960, '2026-07-29 00:20:12.16433+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11411, 506, 114, '03443d31-46e1-470d-a72b-775f23f16150', 'ACCEPTED', 4, 852, '2026-07-29 00:20:12.164332+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (11412, 506, 115, '02ff53ac-4ddd-4a2b-9ba2-37a1299f0d66', 'ACCEPTED', 4, 836, '2026-07-29 00:20:12.164334+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (11416, 506, 119, 'd9df7646-3236-4b65-9d43-c6e15feda8ff', 'ACCEPTED', 4, 908, '2026-07-29 00:20:12.164341+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (11414, 506, 117, '3d2e8300-0dc3-4d9e-9faa-9e6a5d7e6e96', 'ACCEPTED', 5, 3760, '2026-07-29 00:20:12.164337+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (11417, 506, 120, '4385e60d-367f-437d-bb44-13374dbf86aa', 'ACCEPTED', 4, 936, '2026-07-29 00:20:12.164343+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (11418, 506, 121, '39ce931b-7317-480c-9e76-c84b23824395', 'ACCEPTED', 4, 1120, '2026-07-29 00:20:12.164345+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (11419, 506, 122, '31f01577-6831-461a-ae85-1ec8f5cd0106', 'ACCEPTED', 4, 1272, '2026-07-29 00:20:12.164348+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (11422, 506, 125, 'fc535625-8c69-4375-b19b-223d85182cfa', 'ACCEPTED', 4, 848, '2026-07-29 00:20:12.164354+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (11424, 506, 127, '491e0c92-13f7-4bf6-8658-f62aa32c38c0', 'ACCEPTED', 4, 796, '2026-07-29 00:20:12.164359+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11421, 506, 124, 'c4496c91-ab30-48e7-854f-eb2ab14e411f', 'ACCEPTED', 4, 796, '2026-07-29 00:20:12.164352+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (11420, 506, 123, '7bb086d0-ed78-45a5-b6f2-353c9dca3f8a', 'ACCEPTED', 4, 880, '2026-07-29 00:20:12.16435+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (11425, 506, 128, '6cf18996-2593-46da-b199-6a2efb40d6cd', 'ACCEPTED', 4, 888, '2026-07-29 00:20:12.164361+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (11426, 506, 129, 'd10a1db7-046e-4fe7-91b4-b703406e4124', 'ACCEPTED', 4, 912, '2026-07-29 00:20:12.164363+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (11429, 506, 132, '7b158c6d-4947-4ee7-87f6-01656296dd0b', 'ACCEPTED', 4, 884, '2026-07-29 00:20:12.164369+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (11427, 506, 130, 'b7d9e519-bdf8-480a-a3b4-6eef46798fba', 'ACCEPTED', 5, 768, '2026-07-29 00:20:12.164365+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (11430, 506, 133, 'e72837b5-2ebc-4559-b4fa-afc120a5788a', 'ACCEPTED', 4, 888, '2026-07-29 00:20:12.164371+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (11431, 506, 134, '68ccb86a-aa3d-4093-a132-5af325f44ca4', 'ACCEPTED', 4, 820, '2026-07-29 00:20:12.164374+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (11432, 506, 135, 'e2eb43e0-416e-40f2-9a2a-5ed00f070494', 'ACCEPTED', 4, 888, '2026-07-29 00:20:12.164376+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11435, 506, 138, '9c91df3d-5215-493a-a7c3-ee9288291192', 'ACCEPTED', 4, 884, '2026-07-29 00:20:12.164382+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (11434, 506, 137, '10f13a20-c49f-411c-adcb-c6a92c5ab996', 'ACCEPTED', 4, 904, '2026-07-29 00:20:12.16438+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (11285, 504, 539, 'cc5a12c0-59c3-410f-be22-ab24cdf10dc5', 'ACCEPTED', 20, 3208, '2026-07-28 23:22:21.079627+00', NULL, NULL, 'Hello wORld
');
INSERT INTO public.online_judge_submission_details VALUES (11286, 504, 540, '714f8cd2-11ee-4fa1-af00-63db952d172a', 'ACCEPTED', 17, 3216, '2026-07-28 23:22:21.079662+00', NULL, NULL, 'HeLlO WoRLD
');
INSERT INTO public.online_judge_submission_details VALUES (11287, 504, 541, '522dfa1f-e7df-45e6-97dc-1858417a3ecd', 'ACCEPTED', 17, 3128, '2026-07-28 23:22:21.079675+00', NULL, NULL, 'HELlo worLd
');
INSERT INTO public.online_judge_submission_details VALUES (11289, 504, 543, 'f4b55a06-45d8-4836-b9b7-072b6723b4ef', 'ACCEPTED', 17, 3164, '2026-07-28 23:22:21.079678+00', NULL, NULL, 'hEllo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (11288, 504, 542, '3154dfa6-4e79-4690-83c3-f09189ba89ed', 'ACCEPTED', 17, 3116, '2026-07-28 23:22:21.079677+00', NULL, NULL, 'hELlO WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (11290, 504, 544, 'c9cde997-9279-48a3-80bf-72e7ca4d67bb', 'ACCEPTED', 17, 3192, '2026-07-28 23:22:21.079679+00', NULL, NULL, 'heLlo worlD
');
INSERT INTO public.online_judge_submission_details VALUES (11292, 504, 546, '43175245-854d-4e9d-b000-5372f032d2d9', 'ACCEPTED', 19, 3212, '2026-07-28 23:22:21.079682+00', NULL, NULL, 'HeLlO wORld
');
INSERT INTO public.online_judge_submission_details VALUES (11291, 504, 545, '65565548-2ecb-4605-9962-9da31ea8bf76', 'ACCEPTED', 16, 3300, '2026-07-28 23:22:21.07968+00', NULL, NULL, 'HellO WoRLD
');
INSERT INTO public.online_judge_submission_details VALUES (11296, 504, 550, '09bff3ee-3642-48d3-abec-a44bc3b6875f', 'ACCEPTED', 16, 3124, '2026-07-28 23:22:21.088492+00', NULL, NULL, 'HeLlo woRLD
');
INSERT INTO public.online_judge_submission_details VALUES (11294, 504, 548, 'f27dddec-5450-42d4-8855-16a2fc132deb', 'ACCEPTED', 16, 3224, '2026-07-28 23:22:21.079684+00', NULL, NULL, 'heLlO World
');
INSERT INTO public.online_judge_submission_details VALUES (11293, 504, 547, '55decc79-141c-4ff8-a9c4-e7bee9ce512c', 'ACCEPTED', 19, 3136, '2026-07-28 23:22:21.079683+00', NULL, NULL, 'HelLo wORLD
');
INSERT INTO public.online_judge_submission_details VALUES (11295, 504, 549, '1048b804-be8b-49eb-83d4-79ef7fa8339a', 'ACCEPTED', 18, 3152, '2026-07-28 23:22:21.079685+00', NULL, NULL, 'HelLo WorLd
');
INSERT INTO public.online_judge_submission_details VALUES (11299, 504, 553, 'effb9480-e0fb-4ad0-8416-c8e05f3b4c0f', 'ACCEPTED', 17, 3212, '2026-07-28 23:22:21.088538+00', NULL, NULL, 'HElLo WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (11298, 504, 552, '56cd4951-2ec8-48e2-9c4f-2aeaba8ccff6', 'ACCEPTED', 17, 3164, '2026-07-28 23:22:21.088536+00', NULL, NULL, 'HelLO wOrlD
');
INSERT INTO public.online_judge_submission_details VALUES (11297, 504, 551, '97ed0313-c170-48c3-b389-c4b424075128', 'ACCEPTED', 22, 3108, '2026-07-28 23:22:21.088535+00', NULL, NULL, 'HeLlO World
');
INSERT INTO public.online_judge_submission_details VALUES (11300, 504, 554, 'ddf43ebc-a432-4a77-a5fd-cfc820ef673f', 'ACCEPTED', 18, 3116, '2026-07-28 23:22:21.088539+00', NULL, NULL, 'helLo WOrld
');
INSERT INTO public.online_judge_submission_details VALUES (11301, 504, 555, '27b57287-2989-4be2-9066-2103fb836bbd', 'ACCEPTED', 21, 3168, '2026-07-28 23:22:21.088541+00', NULL, NULL, 'HELlo wORLd
');
INSERT INTO public.online_judge_submission_details VALUES (11302, 504, 556, '55be0407-6bbe-4c25-a009-1fadf2f3b4ec', 'ACCEPTED', 19, 3224, '2026-07-28 23:22:21.088542+00', NULL, NULL, 'HeLlO wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (11303, 504, 557, '3c24eb94-88b1-4b3f-a72a-4205ea66ef0e', 'ACCEPTED', 20, 3108, '2026-07-28 23:22:21.088543+00', NULL, NULL, 'HElLo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (11307, 504, 561, '6e6d1d73-d2a2-46f9-94fd-5301c2b320cc', 'ACCEPTED', 21, 3132, '2026-07-28 23:22:21.088547+00', NULL, NULL, 'heLlo WorlD
');
INSERT INTO public.online_judge_submission_details VALUES (11306, 504, 560, '9ea82e89-2275-48ae-9bcb-9d00018248ee', 'ACCEPTED', 18, 3120, '2026-07-28 23:22:21.088546+00', NULL, NULL, 'HeLlO wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (11304, 504, 558, '36e400e2-dadf-45e0-9a71-933a08ca070f', 'ACCEPTED', 20, 3136, '2026-07-28 23:22:21.088544+00', NULL, NULL, 'Hello woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (11305, 504, 559, '8f51ec91-e66c-4306-9524-f5f567c4baa9', 'ACCEPTED', 19, 3100, '2026-07-28 23:22:21.088545+00', NULL, NULL, 'HeLlo woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (11308, 504, 562, '14f1af15-198d-4a82-852b-a1da29c3402d', 'ACCEPTED', 20, 3248, '2026-07-28 23:22:21.088549+00', NULL, NULL, 'HeLLO world
');
INSERT INTO public.online_judge_submission_details VALUES (11309, 504, 563, 'b2682478-97cc-4e5f-b596-016609e5d771', 'ACCEPTED', 18, 3180, '2026-07-28 23:22:21.08855+00', NULL, NULL, 'HElLO wOrld
');
INSERT INTO public.online_judge_submission_details VALUES (11311, 504, 565, 'b47c9c2b-62d0-4e89-b6d3-69505015d358', 'ACCEPTED', 19, 3096, '2026-07-28 23:22:21.088553+00', NULL, NULL, 'HELLo WORlD
');
INSERT INTO public.online_judge_submission_details VALUES (11310, 504, 564, '8758462a-de2d-456f-967f-ba8f382f5427', 'ACCEPTED', 16, 3172, '2026-07-28 23:22:21.088551+00', NULL, NULL, 'HEllo wOrlD
');
INSERT INTO public.online_judge_submission_details VALUES (11313, 504, 567, 'ee76b7a5-4583-49ac-909b-07bbea1834c5', 'ACCEPTED', 18, 3180, '2026-07-28 23:22:21.088555+00', NULL, NULL, 'hello wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (11312, 504, 566, '525cd425-7f70-48fa-95ab-5d83dce1af13', 'ACCEPTED', 17, 3192, '2026-07-28 23:22:21.088554+00', NULL, NULL, 'HEllo wORLd
');
INSERT INTO public.online_judge_submission_details VALUES (11314, 504, 568, 'f9f36e53-e0db-41f7-a3fe-a68a1f426af7', 'ACCEPTED', 18, 3104, '2026-07-28 23:22:21.088556+00', NULL, NULL, 'heLLO WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (11315, 504, 569, '22a796de-cf3e-4f3d-8a04-01815c45120a', 'ACCEPTED', 17, 3136, '2026-07-28 23:22:21.088557+00', NULL, NULL, 'hEllo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (11316, 504, 570, 'e6399a14-de3a-4bd0-b8fd-682ccc39458a', 'ACCEPTED', 26, 3164, '2026-07-28 23:22:21.088558+00', NULL, NULL, 'hEllo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (11317, 504, 571, '9028c307-348e-4ba3-971f-94e36714aaf2', 'ACCEPTED', 18, 3208, '2026-07-28 23:22:21.088559+00', NULL, NULL, 'HEllO WoRlD
');
INSERT INTO public.online_judge_submission_details VALUES (11318, 504, 572, '0a690a25-7e20-436b-83a0-c8e3794b7696', 'ACCEPTED', 17, 3136, '2026-07-28 23:22:21.08856+00', NULL, NULL, 'helLO WOrLD
');
INSERT INTO public.online_judge_submission_details VALUES (11320, 504, 574, 'a0097da6-239e-4e5f-bab9-017e5f280d2d', 'ACCEPTED', 17, 3200, '2026-07-28 23:22:21.088563+00', NULL, NULL, 'heLLo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (11319, 504, 573, '32e7e270-9af3-461b-a226-6e4256b24e47', 'ACCEPTED', 17, 3136, '2026-07-28 23:22:21.088562+00', NULL, NULL, 'HeLLO wOrld
');
INSERT INTO public.online_judge_submission_details VALUES (11321, 504, 575, '94dbdab3-4962-4bcd-b810-2e539604cc58', 'ACCEPTED', 17, 3128, '2026-07-28 23:22:21.088564+00', NULL, NULL, 'HelLo WorLD
');
INSERT INTO public.online_judge_submission_details VALUES (11322, 504, 576, '8b5e0753-bce5-4771-8083-2077846afe57', 'ACCEPTED', 17, 3140, '2026-07-28 23:22:21.088565+00', NULL, NULL, 'HeLlo WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (11324, 504, 578, 'f93eb618-41b6-4da3-8bb4-990e31909504', 'ACCEPTED', 18, 3208, '2026-07-28 23:22:21.0886+00', NULL, NULL, 'Hello WORLD
');
INSERT INTO public.online_judge_submission_details VALUES (11323, 504, 577, '5168b385-e848-4c3b-9d38-97ccbf282748', 'ACCEPTED', 18, 3136, '2026-07-28 23:22:21.088567+00', NULL, NULL, 'hELlo WoRld
');
INSERT INTO public.online_judge_submission_details VALUES (11325, 504, 579, '6b9d675b-07cd-4344-b7cd-bb13589296cd', 'ACCEPTED', 18, 3204, '2026-07-28 23:22:21.088602+00', NULL, NULL, 'hElLO WOrLD
');
INSERT INTO public.online_judge_submission_details VALUES (11326, 504, 580, '185a8e59-23e9-4ee9-9c10-e0c766b69e3c', 'ACCEPTED', 20, 3160, '2026-07-28 23:22:21.088603+00', NULL, NULL, 'HellO WorlD
');
INSERT INTO public.online_judge_submission_details VALUES (11327, 504, 581, 'ea9f194b-fa2b-4014-9c87-accbe58c58d3', 'ACCEPTED', 21, 3188, '2026-07-28 23:22:21.088604+00', NULL, NULL, 'HeLLO WORld
');
INSERT INTO public.online_judge_submission_details VALUES (11328, 504, 582, '8821f4da-b0f5-4f71-8595-5231a79694de', 'ACCEPTED', 18, 3188, '2026-07-28 23:22:21.088606+00', NULL, NULL, 'hellO woRld
');
INSERT INTO public.online_judge_submission_details VALUES (11329, 504, 583, 'c1201fef-939d-4a2f-94ed-32352a9f727d', 'ACCEPTED', 18, 3216, '2026-07-28 23:22:21.088607+00', NULL, NULL, 'helLO World
');
INSERT INTO public.online_judge_submission_details VALUES (11330, 504, 584, '20359443-bb20-4082-bbcf-265364b62b8f', 'ACCEPTED', 20, 3116, '2026-07-28 23:22:21.088608+00', NULL, NULL, 'HELLO world
');
INSERT INTO public.online_judge_submission_details VALUES (11331, 504, 585, 'b005a4a4-78b0-40df-8516-434dd2d62062', 'ACCEPTED', 20, 3276, '2026-07-28 23:22:21.088609+00', NULL, NULL, 'hELLo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (11332, 504, 586, 'd19424a2-17d0-4d92-939c-d94dffa6fed4', 'ACCEPTED', 19, 3172, '2026-07-28 23:22:21.08861+00', NULL, NULL, 'HELLo world
');
INSERT INTO public.online_judge_submission_details VALUES (11333, 504, 587, 'd87189a7-90cc-42ef-887a-fdc62ce59571', 'ACCEPTED', 16, 3224, '2026-07-28 23:22:21.088611+00', NULL, NULL, 'HeLlO woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (11387, 506, 90, '0898089e-49b6-45c2-9360-c20a4cacaa9d', 'ACCEPTED', 4, 848, '2026-07-29 00:20:12.164284+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (11392, 506, 95, 'd9050764-d75b-441c-a323-7609319d3c2d', 'ACCEPTED', 4, 888, '2026-07-29 00:20:12.164294+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (11401, 506, 104, 'ebcae20a-7d3f-45dd-b61f-7aaf10d05b7d', 'ACCEPTED', 4, 876, '2026-07-29 00:20:12.164312+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (11406, 506, 109, 'be21a771-d83f-43b6-a4e6-9a82c2fd96cd', 'ACCEPTED', 5, 840, '2026-07-29 00:20:12.164322+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (11413, 506, 116, '7df0b52f-14df-4ebb-9b7d-1315cfea7bd6', 'ACCEPTED', 4, 828, '2026-07-29 00:20:12.164336+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (11415, 506, 118, 'e3bc5b6f-7623-4d79-813c-68ea429c76f4', 'ACCEPTED', 5, 956, '2026-07-29 00:20:12.164339+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (11423, 506, 126, '054fa0dc-68cf-4e72-b0d2-9e3361a27da8', 'ACCEPTED', 4, 848, '2026-07-29 00:20:12.164357+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (11428, 506, 131, 'fe1a372b-a253-4516-bcac-22b523890239', 'ACCEPTED', 4, 796, '2026-07-29 00:20:12.164367+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (11433, 506, 136, '7d620300-2588-4d54-bc52-e2aad15bb852', 'ACCEPTED', 4, 848, '2026-07-29 00:20:12.164378+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (12896, 532, 241, 'd218335e-9c85-4ea0-83a2-220a554a4a51', 'WRONG_ANSWER', 5, 804, '2026-08-09 05:49:06.901145+00', NULL, NULL, '-478967011
');
INSERT INTO public.online_judge_submission_details VALUES (12895, 532, 240, '955deb15-b210-4fb2-a269-6dca660cdad0', 'WRONG_ANSWER', 4, 892, '2026-08-09 05:49:06.901144+00', NULL, NULL, '-497654651
');
INSERT INTO public.online_judge_submission_details VALUES (12906, 532, 251, 'd4dbdc9f-7ba9-4292-b03f-af1dbdc6f455', 'WRONG_ANSWER', 5, 844, '2026-08-09 05:49:06.901156+00', NULL, NULL, '241778344
');
INSERT INTO public.online_judge_submission_details VALUES (12911, 532, 256, '9c75deb1-f301-47f9-ac5e-1dccfb08bb25', 'WRONG_ANSWER', 4, 984, '2026-08-09 05:49:06.901181+00', NULL, NULL, '-772430065
');
INSERT INTO public.online_judge_submission_details VALUES (12917, 532, 262, '8e088fe1-dbae-4045-bbfb-cd6701d18726', 'WRONG_ANSWER', 4, 800, '2026-08-09 05:49:06.901186+00', NULL, NULL, '283625208
');
INSERT INTO public.online_judge_submission_details VALUES (12920, 532, 265, '1b757c9f-7544-4b4d-9b56-9e299094163f', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:49:06.901195+00', NULL, NULL, '-116844516
');
INSERT INTO public.online_judge_submission_details VALUES (12962, 532, 307, 'fb8d0cc9-cde3-47a4-83e9-7f812299e314', 'WRONG_ANSWER', 4, 808, '2026-08-09 05:49:06.901242+00', NULL, NULL, '-75351038
');
INSERT INTO public.online_judge_submission_details VALUES (12961, 532, 306, '0a47451d-c6b2-4f94-9938-0b5647b4b4e4', 'WRONG_ANSWER', 4, 828, '2026-08-09 05:49:06.901242+00', NULL, NULL, '-598707341
');
INSERT INTO public.online_judge_submission_details VALUES (12964, 532, 309, 'cd8ac0ea-2c66-4d99-8b6b-05d1be98317a', 'WRONG_ANSWER', 5, 784, '2026-08-09 05:49:06.901244+00', NULL, NULL, '-868982983
');
INSERT INTO public.online_judge_submission_details VALUES (12969, 532, 314, 'b2064eba-7fdc-4e2f-9600-6ba6429038b3', 'WRONG_ANSWER', 4, 788, '2026-08-09 05:49:06.901253+00', NULL, NULL, '-441223470
');
INSERT INTO public.online_judge_submission_details VALUES (12967, 532, 312, '8eeda8f2-3a28-4428-949c-8a1d4bc61226', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:49:06.901251+00', NULL, NULL, '-981937824
');
INSERT INTO public.online_judge_submission_details VALUES (12968, 532, 313, '4de49668-4e4b-449c-832d-f1af56bbd70d', 'WRONG_ANSWER', 4, 864, '2026-08-09 05:49:06.901252+00', NULL, NULL, '-848047212
');
INSERT INTO public.online_judge_submission_details VALUES (12966, 532, 311, '864413cc-56d4-4aa5-aab5-1a9cbb8c730c', 'WRONG_ANSWER', 4, 856, '2026-08-09 05:49:06.90125+00', NULL, NULL, '-667794497
');
INSERT INTO public.online_judge_submission_details VALUES (12971, 532, 316, '5db2674d-8252-4cdb-8490-1c113568e505', 'WRONG_ANSWER', 4, 788, '2026-08-09 05:49:06.901254+00', NULL, NULL, '-924183543
');
INSERT INTO public.online_judge_submission_details VALUES (12972, 532, 317, 'eb928ef3-0fef-4da3-a917-f37438b04c05', 'WRONG_ANSWER', 4, 824, '2026-08-09 05:49:06.901255+00', NULL, NULL, '-773478399
');
INSERT INTO public.online_judge_submission_details VALUES (12973, 532, 318, '53162a78-6886-4736-9149-ccb080269f90', 'WRONG_ANSWER', 5, 800, '2026-08-09 05:49:06.901256+00', NULL, NULL, '173324861
');
INSERT INTO public.online_judge_submission_details VALUES (12974, 532, 319, 'fba9f7da-9983-4a22-8c43-642938995180', 'WRONG_ANSWER', 4, 864, '2026-08-09 05:49:06.901257+00', NULL, NULL, '-971520552
');
INSERT INTO public.online_judge_submission_details VALUES (12976, 532, 321, 'cd24b2b9-03a0-40f6-9ac8-1483fdd5cdc8', 'WRONG_ANSWER', 4, 800, '2026-08-09 05:49:06.901263+00', NULL, NULL, '-663700120
');
INSERT INTO public.online_judge_submission_details VALUES (12977, 532, 322, '48184b38-413c-49aa-a32d-2bd4ab064aa7', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:49:06.901264+00', NULL, NULL, '-152464498
');
INSERT INTO public.online_judge_submission_details VALUES (12978, 532, 323, '70b05028-dd68-421f-810b-7157a9339c88', 'WRONG_ANSWER', 4, 824, '2026-08-09 05:49:06.901265+00', NULL, NULL, '-74504972
');
INSERT INTO public.online_judge_submission_details VALUES (12979, 532, 324, 'dde43316-ff80-402a-8fb9-81216fdf98d6', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:49:06.901266+00', NULL, NULL, '200408920
');
INSERT INTO public.online_judge_submission_details VALUES (12980, 532, 325, '73a49058-1f4d-48f1-919f-540bb01a9615', 'WRONG_ANSWER', 4, 804, '2026-08-09 05:49:06.901267+00', NULL, NULL, '-48658914
');
INSERT INTO public.online_judge_submission_details VALUES (12982, 532, 327, '8ac1db57-bfdc-4d38-beb0-21cea1967e99', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:49:06.901269+00', NULL, NULL, '-593465933
');
INSERT INTO public.online_judge_submission_details VALUES (12984, 532, 329, '13a3d860-1856-4d55-9b8e-3fe617a9906b', 'WRONG_ANSWER', 4, 856, '2026-08-09 05:49:06.901271+00', NULL, NULL, '-651140687
');
INSERT INTO public.online_judge_submission_details VALUES (12985, 532, 330, '9692cd04-0977-48d7-8d29-108deeae36a2', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:49:06.901271+00', NULL, NULL, '-802598445
');
INSERT INTO public.online_judge_submission_details VALUES (12986, 532, 331, '95ae66f2-4a3d-4b16-9e52-b907886c275e', 'WRONG_ANSWER', 4, 900, '2026-08-09 05:49:06.901272+00', NULL, NULL, '-395291432
');
INSERT INTO public.online_judge_submission_details VALUES (12987, 532, 332, '7634d11b-41ca-4282-9116-f846c8996cf8', 'WRONG_ANSWER', 4, 920, '2026-08-09 05:49:06.901273+00', NULL, NULL, '-782336589
');
INSERT INTO public.online_judge_submission_details VALUES (12988, 532, 333, '1d6251b2-ccac-4255-914b-050e54f0526f', 'WRONG_ANSWER', 5, 804, '2026-08-09 05:49:06.901274+00', NULL, NULL, '-296446360
');
INSERT INTO public.online_judge_submission_details VALUES (12989, 532, 334, 'e8551af5-7ac3-4055-b79e-88558e05366c', 'WRONG_ANSWER', 5, 796, '2026-08-09 05:49:06.901279+00', NULL, NULL, '-729426496
');
INSERT INTO public.online_judge_submission_details VALUES (12991, 532, 336, '98facbfa-d0f0-462d-9702-559a3a541488', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:49:06.901281+00', NULL, NULL, '-366086638
');
INSERT INTO public.online_judge_submission_details VALUES (12992, 532, 337, 'c2c31208-a391-4700-b693-2b267dfe37f7', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:49:06.901282+00', NULL, NULL, '-746199998
');
INSERT INTO public.online_judge_submission_details VALUES (12993, 532, 338, 'ed5b5498-44aa-4820-ac0d-519a3ab3070f', 'WRONG_ANSWER', 4, 892, '2026-08-09 05:49:06.901283+00', NULL, NULL, '-797434856
');
INSERT INTO public.online_judge_submission_details VALUES (12994, 533, 239, '2ea30ee1-c5a7-40ff-8102-548c1dcf2d8c', 'ACCEPTED', 4, 848, '2026-08-09 05:49:22.428733+00', NULL, NULL, '273849385
');
INSERT INTO public.online_judge_submission_details VALUES (12999, 533, 244, 'fd39442e-4924-45a5-b937-8ca6e36fa065', 'ACCEPTED', 5, 848, '2026-08-09 05:49:22.428748+00', NULL, NULL, '-1431541138
');
INSERT INTO public.online_judge_submission_details VALUES (12998, 533, 243, '8d4a37e3-f8c7-4081-989f-9ebec6957f67', 'ACCEPTED', 5, 860, '2026-08-09 05:49:22.428747+00', NULL, NULL, '-1959672151
');
INSERT INTO public.online_judge_submission_details VALUES (12996, 533, 241, '884bf1d6-ac3e-41e1-b461-4d89d5c71c63', 'ACCEPTED', 4, 892, '2026-08-09 05:49:22.428744+00', NULL, NULL, '-203314843
');
INSERT INTO public.online_judge_submission_details VALUES (12997, 533, 242, 'b2f0a197-2260-4dda-8173-d7309ddaabe3', 'ACCEPTED', 5, 796, '2026-08-09 05:49:22.428745+00', NULL, NULL, '283641974
');
INSERT INTO public.online_judge_submission_details VALUES (13001, 533, 246, 'd87abac4-b9d3-4e50-811f-81ac690e3bcb', 'ACCEPTED', 5, 796, '2026-08-09 05:49:22.42875+00', NULL, NULL, '1266890788
');
INSERT INTO public.online_judge_submission_details VALUES (13003, 533, 248, '326b3ad7-7097-4b7d-b4b8-66766d839d05', 'ACCEPTED', 4, 792, '2026-08-09 05:49:22.428768+00', NULL, NULL, '-198032063
');
INSERT INTO public.online_judge_submission_details VALUES (13002, 533, 247, '46ab23b6-74dc-427e-aba7-086c323689a6', 'ACCEPTED', 5, 808, '2026-08-09 05:49:22.428766+00', NULL, NULL, '84391960
');
INSERT INTO public.online_judge_submission_details VALUES (13004, 533, 249, 'c579f261-2170-4c0f-a75d-2e7abdc1dd00', 'ACCEPTED', 5, 892, '2026-08-09 05:49:22.428769+00', NULL, NULL, '-211607636
');
INSERT INTO public.online_judge_submission_details VALUES (13006, 533, 251, 'f5aafcb2-fb24-47a7-85c7-2b8571d50661', 'ACCEPTED', 5, 868, '2026-08-09 05:49:22.428776+00', NULL, NULL, '1942154673
');
INSERT INTO public.online_judge_submission_details VALUES (13007, 533, 252, '21f9c4d9-4a0c-4523-aacd-e0f331fde724', 'ACCEPTED', 4, 800, '2026-08-09 05:49:22.428777+00', NULL, NULL, '483695203
');
INSERT INTO public.online_judge_submission_details VALUES (13008, 533, 253, '5ae970be-e910-462b-8284-539a2455a4aa', 'ACCEPTED', 4, 860, '2026-08-09 05:49:22.428778+00', NULL, NULL, '-887968648
');
INSERT INTO public.online_judge_submission_details VALUES (13009, 533, 254, '835da7d3-5a18-4694-a99a-a2ea8a0aa974', 'ACCEPTED', 4, 808, '2026-08-09 05:49:22.428779+00', NULL, NULL, '212429559
');
INSERT INTO public.online_judge_submission_details VALUES (13010, 533, 255, 'ed26f3c3-d3cd-4556-9f07-87ac55ac960a', 'ACCEPTED', 6, 836, '2026-08-09 05:49:22.428781+00', NULL, NULL, '1706352153
');
INSERT INTO public.online_judge_submission_details VALUES (13012, 533, 257, '19c73524-a743-4afb-9578-b6590ff8f0cb', 'ACCEPTED', 5, 900, '2026-08-09 05:49:22.428783+00', NULL, NULL, '422550355
');
INSERT INTO public.online_judge_submission_details VALUES (13015, 533, 260, 'ab342aca-7668-4809-b098-57e4c5834761', 'WRONG_ANSWER', 5, 788, '2026-08-09 05:49:22.428916+00', NULL, NULL, '-1706686337
');
INSERT INTO public.online_judge_submission_details VALUES (13014, 533, 259, '5cf11979-d508-4815-90a8-8e5494d5788d', 'ACCEPTED', 5, 796, '2026-08-09 05:49:22.428785+00', NULL, NULL, '579395528
');
INSERT INTO public.online_judge_submission_details VALUES (13017, 533, 262, 'b4054d3b-d5f9-49be-a06c-9b1071919d22', 'ACCEPTED', 4, 836, '2026-08-09 05:49:22.428935+00', NULL, NULL, '1666442378
');
INSERT INTO public.online_judge_submission_details VALUES (13016, 533, 261, 'ba085e07-c7f9-4759-bd68-c58b6f66b9aa', 'ACCEPTED', 13, 812, '2026-08-09 05:49:22.428929+00', NULL, NULL, '206560568
');
INSERT INTO public.online_judge_submission_details VALUES (13018, 533, 263, '862c24d5-559d-44c6-9c2e-76997e5564c0', 'ACCEPTED', 6, 836, '2026-08-09 05:49:22.428937+00', NULL, NULL, '580117325
');
INSERT INTO public.online_judge_submission_details VALUES (13019, 533, 264, '5f8cf743-aa87-45a6-9734-7edd18dc5bee', 'ACCEPTED', 4, 880, '2026-08-09 05:49:22.428938+00', NULL, NULL, '917783106
');
INSERT INTO public.online_judge_submission_details VALUES (11436, 507, 21, '2c2edc3e-5165-4d01-a590-00d4c29344b3', 'ACCEPTED', 4, 2956, '2026-07-29 03:56:27.831965+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11440, 507, 25, '4e4133cc-dac6-4159-8c99-dbb517e1e798', 'ACCEPTED', 4, 972, '2026-07-29 03:56:27.832006+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (11438, 507, 23, '8feca45d-7f32-4083-8d3d-0545fae71b5f', 'ACCEPTED', 4, 2076, '2026-07-29 03:56:27.832002+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11441, 507, 26, '8c544c01-8fbb-448c-bafc-5e19339335f7', 'ACCEPTED', 4, 892, '2026-07-29 03:56:27.832007+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (11445, 507, 30, '70a8be23-b084-44a4-917a-98914d09686e', 'ACCEPTED', 4, 1004, '2026-07-29 03:56:27.832014+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11442, 507, 27, 'fb34b067-012d-4c0f-a6e5-1bf27c0b3c7e', 'ACCEPTED', 5, 896, '2026-07-29 03:56:27.832009+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11444, 507, 29, 'ad61263d-80f6-4116-ac20-fdd8e3ee6d90', 'ACCEPTED', 5, 856, '2026-07-29 03:56:27.832012+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (11443, 507, 28, '9a8d77a1-55bb-4c5a-abe7-61637cc92d2e', 'ACCEPTED', 6, 864, '2026-07-29 03:56:27.832011+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (11447, 507, 32, '185c4f5d-a3e7-4e66-9324-0252f625c051', 'ACCEPTED', 4, 860, '2026-07-29 03:56:27.832017+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11448, 507, 33, '3054f398-dc7b-41ec-8b08-4121abfd731c', 'ACCEPTED', 4, 880, '2026-07-29 03:56:27.832019+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11450, 507, 35, '1536dfa0-cbb6-465f-b2e4-88c5b4fe659e', 'ACCEPTED', 4, 792, '2026-07-29 03:56:27.832022+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (11449, 507, 34, 'cdd4e8ab-fd70-4df6-907d-9b7c3b920536', 'ACCEPTED', 4, 828, '2026-07-29 03:56:27.832021+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (11451, 507, 36, '23ece05a-8792-401c-8472-829ecd1fcd46', 'ACCEPTED', 4, 804, '2026-07-29 03:56:27.832024+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (11453, 507, 38, 'd3bc968f-19e8-4840-8035-22abcc410be9', 'ACCEPTED', 4, 840, '2026-07-29 03:56:27.832027+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (11454, 507, 57, 'f6381b52-2836-4fc1-88b1-6debd44d8483', 'ACCEPTED', 4, 816, '2026-07-29 03:56:27.832029+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (11455, 507, 58, '1fd44283-cede-48eb-b8a5-a814186337f7', 'ACCEPTED', 4, 820, '2026-07-29 03:56:27.83203+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11456, 507, 59, '6c50d6cd-ffb6-4cd9-ac10-538b587b5512', 'ACCEPTED', 4, 868, '2026-07-29 03:56:27.832032+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (11457, 507, 60, '930ef1fe-59a2-46e5-b588-48f4ca5e8856', 'ACCEPTED', 5, 828, '2026-07-29 03:56:27.832033+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (11458, 507, 61, '27fc19e3-96c9-4bdc-ae5f-6d03cdc9e35f', 'ACCEPTED', 4, 852, '2026-07-29 03:56:27.832035+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (11460, 507, 63, 'aa64bd74-4c17-420f-bf1c-97967f8907e2', 'ACCEPTED', 4, 796, '2026-07-29 03:56:27.832038+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (11462, 507, 65, 'b981658a-2a1e-4e3a-b080-640d3201494f', 'ACCEPTED', 4, 852, '2026-07-29 03:56:27.832064+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11461, 507, 64, '5594f26a-3ac7-4b58-a6aa-16bff2aeeb8e', 'ACCEPTED', 4, 796, '2026-07-29 03:56:27.832061+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (11463, 507, 66, '926eaff5-570a-4888-bb9f-3c104915058e', 'ACCEPTED', 5, 844, '2026-07-29 03:56:27.832065+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (11464, 507, 67, '0e70cc0b-e479-4872-aaa2-5db86cf263f1', 'ACCEPTED', 4, 892, '2026-07-29 03:56:27.832067+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (11466, 507, 69, '3106f17d-e275-4719-a640-fac6269d77c4', 'ACCEPTED', 4, 900, '2026-07-29 03:56:27.83207+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11467, 507, 70, 'cfd16afe-54b8-4feb-8a6a-a79e6159e830', 'ACCEPTED', 5, 884, '2026-07-29 03:56:27.832072+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11468, 507, 71, '391e6b94-7db0-483e-9cd8-36ea6ca996af', 'ACCEPTED', 4, 864, '2026-07-29 03:56:27.832074+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11470, 507, 73, '0e62cff7-e5eb-4f38-936f-3b9f5a9b3d4b', 'ACCEPTED', 4, 816, '2026-07-29 03:56:27.832077+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (11469, 507, 72, '357ec102-eb37-42b2-9f7a-0e39cc20acfd', 'ACCEPTED', 4, 896, '2026-07-29 03:56:27.832075+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11471, 507, 74, 'f457f745-2646-454a-ae35-0acea299491b', 'ACCEPTED', 4, 792, '2026-07-29 03:56:27.832079+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11472, 507, 75, 'ec8ebc58-14bc-4319-9752-83f7ee3fea4e', 'ACCEPTED', 4, 796, '2026-07-29 03:56:27.832081+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (11474, 507, 77, '2bddf8a6-5cba-4b95-8816-918b85afad81', 'ACCEPTED', 4, 800, '2026-07-29 03:56:27.832084+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (11475, 507, 78, 'f2c658e2-c30f-4333-9afd-f8d0166b114d', 'ACCEPTED', 4, 792, '2026-07-29 03:56:27.832087+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11477, 507, 80, '7f102b33-33c2-4464-be62-16f63ef7d2fe', 'ACCEPTED', 4, 848, '2026-07-29 03:56:27.83209+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (11476, 507, 79, 'c35334a5-0511-48be-8a78-1d7ee7b774d2', 'ACCEPTED', 5, 892, '2026-07-29 03:56:27.832089+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11479, 507, 82, '279f69c3-4365-4e18-88af-cc9eef414644', 'ACCEPTED', 4, 788, '2026-07-29 03:56:27.832093+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (11480, 507, 83, '32f1daf4-0ce4-4b9c-9a5b-155925881a79', 'ACCEPTED', 4, 880, '2026-07-29 03:56:27.832095+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (11482, 507, 85, '77db82ff-9aea-4b3d-823d-0345834701a8', 'ACCEPTED', 4, 792, '2026-07-29 03:56:27.832098+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (11481, 507, 84, 'b4a4cc81-439d-4504-9b8f-7452db7e3ecf', 'ACCEPTED', 4, 812, '2026-07-29 03:56:27.832096+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (11483, 507, 86, 'b359d4d4-6353-41e2-bac4-230efe5fb09a', 'ACCEPTED', 4, 788, '2026-07-29 03:56:27.8321+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (11486, 507, 89, '9d224b25-5c58-407b-a99b-0e1386c73b01', 'ACCEPTED', 4, 888, '2026-07-29 03:56:27.832106+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (11485, 507, 88, '0d5e4b0e-60cd-4336-8c0a-29b8e2d07e6e', 'ACCEPTED', 4, 792, '2026-07-29 03:56:27.832104+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (11489, 507, 92, '4d49224c-624b-4641-8798-85153b15e392', 'ACCEPTED', 4, 852, '2026-07-29 03:56:27.832111+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (11488, 507, 91, '6e0f0d76-c53c-4136-ade1-55561b616b85', 'ACCEPTED', 4, 848, '2026-07-29 03:56:27.832109+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (11490, 507, 93, '23f06e2d-606f-4a1a-8799-5668535bc7ca', 'ACCEPTED', 4, 792, '2026-07-29 03:56:27.832112+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (11491, 507, 94, 'd828ec48-07a4-41e9-b2d3-949d08a3f3cf', 'ACCEPTED', 4, 808, '2026-07-29 03:56:27.832114+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (11492, 507, 95, '302f9b51-7d44-43c9-abfa-8466fc2bca21', 'ACCEPTED', 4, 864, '2026-07-29 03:56:27.832115+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (11493, 507, 96, '1a396bdd-03ea-4bca-9837-d4c4130d19e0', 'ACCEPTED', 4, 796, '2026-07-29 03:56:27.832117+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (11494, 507, 97, 'cd7e0bee-f4da-4f94-8631-85bb86d72424', 'ACCEPTED', 4, 876, '2026-07-29 03:56:27.832119+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (11496, 507, 99, '868120ec-f7a1-4774-b3f3-4822914ef240', 'ACCEPTED', 4, 844, '2026-07-29 03:56:27.832122+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (11497, 507, 100, '03ae311a-60a9-48bf-ab90-3d79ef6aadf6', 'ACCEPTED', 5, 820, '2026-07-29 03:56:27.832124+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (11498, 507, 101, '9cd3de1c-ccdd-4d93-8cbb-17123f385465', 'ACCEPTED', 5, 916, '2026-07-29 03:56:27.832125+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (11499, 507, 102, 'cc54b3a8-5a48-44cb-8579-46e0bb04262d', 'ACCEPTED', 4, 832, '2026-07-29 03:56:27.832127+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (11500, 507, 103, 'f4f12381-a440-46d2-a004-786a232fdc14', 'ACCEPTED', 4, 852, '2026-07-29 03:56:27.832128+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (11502, 507, 105, 'aea7a2fa-f266-48d7-b8ed-c935b109b134', 'ACCEPTED', 4, 816, '2026-07-29 03:56:27.832131+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (11503, 507, 106, '98085e6e-5e78-4ebc-a9e8-e97ef19e1ebe', 'ACCEPTED', 4, 888, '2026-07-29 03:56:27.832133+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (11504, 507, 107, '586c84cc-dd71-4aba-a6f3-a612db68dc92', 'ACCEPTED', 4, 796, '2026-07-29 03:56:27.832134+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (11505, 507, 108, '7fa631ef-ff5e-4bc2-b255-0f0a359eb1d0', 'ACCEPTED', 4, 780, '2026-07-29 03:56:27.832136+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11437, 507, 22, 'f5aa6fc6-341f-4ce8-82c4-179beba3b01d', 'ACCEPTED', 6, 10688, '2026-07-29 03:56:27.831998+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (11446, 507, 31, 'c900b103-afed-4a9a-9749-c20fbac84b96', 'ACCEPTED', 4, 896, '2026-07-29 03:56:27.832016+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (11452, 507, 37, '467593e3-301f-468a-8976-defd10cfa66f', 'ACCEPTED', 4, 896, '2026-07-29 03:56:27.832026+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11459, 507, 62, 'e8b3fcc6-9c28-497f-8ee9-ad20ca079493', 'ACCEPTED', 4, 896, '2026-07-29 03:56:27.832037+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (11465, 507, 68, 'b5f57503-aafc-410a-8241-2ee1d3f4cafb', 'ACCEPTED', 4, 840, '2026-07-29 03:56:27.832069+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (11473, 507, 76, 'b00ba07e-5f19-4dca-8245-bf7bacbbcc2f', 'ACCEPTED', 4, 904, '2026-07-29 03:56:27.832082+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (11478, 507, 81, '334c88d6-ab4e-4451-b19b-c13446fa1d27', 'ACCEPTED', 5, 864, '2026-07-29 03:56:27.832092+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (11484, 507, 87, '6372197f-4428-448f-87d0-b190219b258c', 'ACCEPTED', 4, 896, '2026-07-29 03:56:27.832102+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (11487, 507, 90, '816b8202-21fd-4c41-8f35-ec1ca2ce249b', 'ACCEPTED', 4, 892, '2026-07-29 03:56:27.832108+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (11495, 507, 98, 'e0d89351-6f2e-48d9-9945-38c8e41ac324', 'ACCEPTED', 4, 824, '2026-07-29 03:56:27.832121+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (11501, 507, 104, 'c6fa0d19-9792-4c14-af36-404815aaa935', 'ACCEPTED', 4, 864, '2026-07-29 03:56:27.83213+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (11506, 507, 109, '5fead89d-39e9-42b4-804c-ecfe65a2e46c', 'ACCEPTED', 4, 880, '2026-07-29 03:56:27.832139+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (11508, 507, 111, '7ec6ba06-43a8-4beb-8348-4e0d5bee5e44', 'ACCEPTED', 4, 824, '2026-07-29 03:56:27.832143+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (11507, 507, 110, '66820bf7-658c-407c-82ea-18e0fe528c04', 'ACCEPTED', 4, 824, '2026-07-29 03:56:27.832141+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (11509, 507, 112, '941392ea-3240-4863-8266-f9d53c6a4525', 'ACCEPTED', 4, 788, '2026-07-29 03:56:27.832144+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (11510, 507, 113, '701b52af-4b20-4b92-9258-e008361af283', 'ACCEPTED', 4, 796, '2026-07-29 03:56:27.832146+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11511, 507, 114, '1f41b358-cc09-4656-8b57-894041bf2393', 'ACCEPTED', 4, 828, '2026-07-29 03:56:27.832162+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (11512, 507, 115, '530b3407-f97e-41b7-b893-0847f9ee5c98', 'ACCEPTED', 4, 764, '2026-07-29 03:56:27.832164+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (11513, 507, 116, 'c20b5355-1dc8-4c99-a6d5-6e10ff19af9f', 'ACCEPTED', 5, 800, '2026-07-29 03:56:27.832284+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (11514, 507, 117, '22e8eb7e-07ed-493e-8889-06abcd8c1336', 'ACCEPTED', 5, 832, '2026-07-29 03:56:27.832286+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (11516, 507, 119, '5a736311-7ddc-4e00-997a-f3dae2b12470', 'ACCEPTED', 5, 860, '2026-07-29 03:56:27.832289+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (11515, 507, 118, 'ff0ee168-ac9f-415e-8209-7dbf4b38c823', 'ACCEPTED', 5, 796, '2026-07-29 03:56:27.832287+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (11517, 507, 120, '66be5c60-8995-419c-b0ba-6295bea820ef', 'ACCEPTED', 4, 832, '2026-07-29 03:56:27.832291+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (11518, 507, 121, '1eefa554-6e8d-4ae1-86ea-a223884d6787', 'ACCEPTED', 4, 808, '2026-07-29 03:56:27.832293+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (11519, 507, 122, '21359afa-052d-4493-b979-96fadd80910e', 'ACCEPTED', 4, 876, '2026-07-29 03:56:27.832295+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (11520, 507, 123, 'b6f09b9e-093d-4fd3-a156-c983f1976c71', 'ACCEPTED', 4, 836, '2026-07-29 03:56:27.832296+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (11521, 507, 124, '88be0617-37d5-4d6e-885b-ff0602553528', 'ACCEPTED', 4, 884, '2026-07-29 03:56:27.832298+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (11522, 507, 125, '5ff7ef0b-4045-4aef-bcc6-90f0215dcbce', 'ACCEPTED', 4, 796, '2026-07-29 03:56:27.832299+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (11523, 507, 126, '15388119-557b-4ab9-804d-be027cc5bdd1', 'ACCEPTED', 5, 820, '2026-07-29 03:56:27.832301+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (11524, 507, 127, 'a86fadda-853f-4f8b-af46-0a373565ec91', 'ACCEPTED', 4, 788, '2026-07-29 03:56:27.832302+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11525, 507, 128, 'fecefab9-c20c-4f73-a00f-c64e1c98c5b9', 'ACCEPTED', 4, 792, '2026-07-29 03:56:27.832304+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (11527, 507, 130, '1c2e061b-617c-4792-a0b8-b90e8ca65b68', 'ACCEPTED', 4, 876, '2026-07-29 03:56:27.832308+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (11526, 507, 129, 'b85d1b32-520b-4dce-88eb-de2c30c2c3a6', 'ACCEPTED', 5, 796, '2026-07-29 03:56:27.832306+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (11528, 507, 131, '4d5c6d59-9b3b-499e-a10b-3bd0fe829743', 'ACCEPTED', 5, 856, '2026-07-29 03:56:27.83231+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (11529, 507, 132, 'a3bd6c37-b5d1-4d5a-8fd0-b95c0c11bb86', 'ACCEPTED', 4, 892, '2026-07-29 03:56:27.832312+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (11530, 507, 133, 'd32e43df-ae6e-43c9-9dd9-24cca9eefd19', 'ACCEPTED', 4, 856, '2026-07-29 03:56:27.832314+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (11531, 507, 134, '9d6cd15c-e1ca-4a3d-adf7-c1a8d7c8da8a', 'ACCEPTED', 4, 844, '2026-07-29 03:56:27.832315+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (11533, 507, 136, '39953b22-7d8d-4252-91dd-c7af636c7538', 'ACCEPTED', 5, 816, '2026-07-29 03:56:27.832318+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (11532, 507, 135, '9f4e0e00-eeeb-4302-92f2-44824964eadf', 'ACCEPTED', 4, 800, '2026-07-29 03:56:27.832317+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11534, 507, 137, 'a1f9d638-9585-43e3-aec3-2d3aa95dd6a5', 'ACCEPTED', 4, 816, '2026-07-29 03:56:27.83232+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (11535, 507, 138, 'd385e2d5-7a7d-4141-93e5-c99c7135adde', 'ACCEPTED', 5, 884, '2026-07-29 03:56:27.83234+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (12900, 532, 245, '4d861b41-bdfd-451e-94bf-939e3277ebf7', 'WRONG_ANSWER', 5, 808, '2026-08-09 05:49:06.901149+00', NULL, NULL, '-752524815
');
INSERT INTO public.online_judge_submission_details VALUES (12925, 532, 270, '5010f4e9-8b65-4426-a05d-49205b2ce564', 'WRONG_ANSWER', 4, 848, '2026-08-09 05:49:06.901199+00', NULL, NULL, '-897572118
');
INSERT INTO public.online_judge_submission_details VALUES (11439, 507, 24, 'e40ff9c3-3ea6-4e2b-94e2-74c9e2f02c87', 'ACCEPTED', 4, 4636, '2026-07-29 03:56:27.832004+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (13022, 533, 267, '4e253f6f-b535-462e-81c4-42b2c3f57eb4', 'ACCEPTED', 5, 856, '2026-08-09 05:49:22.428941+00', NULL, NULL, '115400280
');
INSERT INTO public.online_judge_submission_details VALUES (13024, 533, 269, 'bd7590a7-baf6-456b-810a-1bd76f7dfc05', 'WRONG_ANSWER', 5, 900, '2026-08-09 05:49:22.428943+00', NULL, NULL, '2147407882
');
INSERT INTO public.online_judge_submission_details VALUES (13026, 533, 271, 'e85a05c6-431d-4b16-a0da-e70fe2a5962c', 'ACCEPTED', 4, 848, '2026-08-09 05:49:22.428945+00', NULL, NULL, '-556363809
');
INSERT INTO public.online_judge_submission_details VALUES (13027, 533, 272, '14fecec0-a2e5-45e1-9e37-0e9ccf0be2a7', 'ACCEPTED', 4, 856, '2026-08-09 05:49:22.428946+00', NULL, NULL, '-993490969
');
INSERT INTO public.online_judge_submission_details VALUES (13025, 533, 270, '94877daa-9877-4388-9174-93e387ee7245', 'ACCEPTED', 5, 796, '2026-08-09 05:49:22.428944+00', NULL, NULL, '-1007456528
');
INSERT INTO public.online_judge_submission_details VALUES (13029, 533, 274, 'a65c366e-cfae-4a5d-9bcb-d25e21bd0d4c', 'ACCEPTED', 5, 848, '2026-08-09 05:49:22.428951+00', NULL, NULL, '719715075
');
INSERT INTO public.online_judge_submission_details VALUES (13030, 533, 275, '589e44b0-6e0d-4ea7-99bb-d74b7f04d050', 'ACCEPTED', 4, 876, '2026-08-09 05:49:22.428952+00', NULL, NULL, '1840864532
');
INSERT INTO public.online_judge_submission_details VALUES (13031, 533, 276, 'ea2c0dae-db15-4bf4-824a-67fcf46d5d54', 'ACCEPTED', 4, 800, '2026-08-09 05:49:22.428953+00', NULL, NULL, '-112175442
');
INSERT INTO public.online_judge_submission_details VALUES (13032, 533, 277, '38827736-4733-4efe-9e6b-03d862606ce8', 'ACCEPTED', 4, 876, '2026-08-09 05:49:22.428954+00', NULL, NULL, '-1256582043
');
INSERT INTO public.online_judge_submission_details VALUES (13036, 533, 281, 'c3ef855c-8e23-4134-969c-68cc7403df8d', 'ACCEPTED', 4, 852, '2026-08-09 05:49:22.428958+00', NULL, NULL, '-1948669318
');
INSERT INTO public.online_judge_submission_details VALUES (13034, 533, 279, '098957cc-c2ac-4dca-b001-8b8a02751511', 'ACCEPTED', 5, 860, '2026-08-09 05:49:22.428956+00', NULL, NULL, '-283131955
');
INSERT INTO public.online_judge_submission_details VALUES (13035, 533, 280, 'c5093724-bb1d-49b1-866a-b3d5bcc0d5d5', 'ACCEPTED', 5, 888, '2026-08-09 05:49:22.428957+00', NULL, NULL, '-1388090652
');
INSERT INTO public.online_judge_submission_details VALUES (13038, 533, 283, 'd2dedebf-898b-4612-bd0d-f600efa3a6c9', 'ACCEPTED', 5, 836, '2026-08-09 05:49:22.42896+00', NULL, NULL, '1082551175
');
INSERT INTO public.online_judge_submission_details VALUES (13039, 533, 284, '6cda9f13-7b6e-48ea-8c4c-6505ddeab709', 'ACCEPTED', 4, 852, '2026-08-09 05:49:22.428961+00', NULL, NULL, '-813982319
');
INSERT INTO public.online_judge_submission_details VALUES (13041, 533, 286, 'f78d7406-34a1-4d93-841b-549ccf650476', 'ACCEPTED', 5, 800, '2026-08-09 05:49:22.428967+00', NULL, NULL, '-428385006
');
INSERT INTO public.online_judge_submission_details VALUES (13040, 533, 285, '1968995d-186d-4508-8d16-f6fa25a9e300', 'ACCEPTED', 4, 900, '2026-08-09 05:49:22.428966+00', NULL, NULL, '-1003208150
');
INSERT INTO public.online_judge_submission_details VALUES (13042, 533, 287, '20f584f3-da16-469c-a645-8022f12f095a', 'ACCEPTED', 5, 880, '2026-08-09 05:49:22.428968+00', NULL, NULL, '310533072
');
INSERT INTO public.online_judge_submission_details VALUES (13044, 533, 289, '7a3a8eb5-e557-43eb-958e-a50d9eecc007', 'ACCEPTED', 6, 844, '2026-08-09 05:49:22.42897+00', NULL, NULL, '-325602117
');
INSERT INTO public.online_judge_submission_details VALUES (13046, 533, 291, '6ee9066d-b318-40c4-9433-e9a5dadeffe3', 'ACCEPTED', 4, 804, '2026-08-09 05:49:22.428972+00', NULL, NULL, '-546435835
');
INSERT INTO public.online_judge_submission_details VALUES (13045, 533, 290, '58c9118d-32e1-4444-9946-8b66e0cb8736', 'ACCEPTED', 5, 888, '2026-08-09 05:49:22.428971+00', NULL, NULL, '-756103384
');
INSERT INTO public.online_judge_submission_details VALUES (13047, 533, 292, '0f0ffe40-9500-49a0-973f-3a2662db63a0', 'ACCEPTED', 4, 792, '2026-08-09 05:49:22.428973+00', NULL, NULL, '1267225372
');
INSERT INTO public.online_judge_submission_details VALUES (13050, 533, 295, '70910e71-d56a-4754-ad74-3201098c4a74', 'ACCEPTED', 4, 816, '2026-08-09 05:49:22.428985+00', NULL, NULL, '-794284974
');
INSERT INTO public.online_judge_submission_details VALUES (13049, 533, 294, '02fb8106-4c10-4622-b398-7863585ae3de', 'ACCEPTED', 4, 864, '2026-08-09 05:49:22.428975+00', NULL, NULL, '65733300
');
INSERT INTO public.online_judge_submission_details VALUES (13051, 533, 296, '60d8c761-871a-4af6-a690-8c8a69e2af11', 'ACCEPTED', 4, 764, '2026-08-09 05:49:22.428986+00', NULL, NULL, '-423710341
');
INSERT INTO public.online_judge_submission_details VALUES (13053, 533, 298, 'aa90a7dc-794a-4a2e-af38-d7c4a8e7d517', 'ACCEPTED', 4, 856, '2026-08-09 05:49:22.428992+00', NULL, NULL, '857940895
');
INSERT INTO public.online_judge_submission_details VALUES (13054, 533, 299, '31c40dea-8b57-457e-ab75-b675d794be08', 'ACCEPTED', 5, 884, '2026-08-09 05:49:22.428993+00', NULL, NULL, '1008635290
');
INSERT INTO public.online_judge_submission_details VALUES (13056, 533, 301, 'fd7ba3b0-7120-4d12-b7a7-11ac6091b4a8', 'ACCEPTED', 5, 904, '2026-08-09 05:49:22.428995+00', NULL, NULL, '197287472
');
INSERT INTO public.online_judge_submission_details VALUES (13055, 533, 300, '850b78c7-9be5-41f4-a59e-500bd3dec316', 'ACCEPTED', 5, 836, '2026-08-09 05:49:22.428994+00', NULL, NULL, '1064057979
');
INSERT INTO public.online_judge_submission_details VALUES (13059, 533, 304, 'fb343dd4-551b-4cec-b5d8-3471ecc75950', 'ACCEPTED', 5, 792, '2026-08-09 05:49:22.428997+00', NULL, NULL, '1428015247
');
INSERT INTO public.online_judge_submission_details VALUES (13058, 533, 303, '9ac163b5-4502-4b52-8d7c-eae17bfb0fc0', 'ACCEPTED', 4, 796, '2026-08-09 05:49:22.428997+00', NULL, NULL, '-247107212
');
INSERT INTO public.online_judge_submission_details VALUES (13062, 533, 307, '93a80894-1af5-42b7-b816-31414b935c83', 'ACCEPTED', 4, 888, '2026-08-09 05:49:22.429+00', NULL, NULL, '65578214
');
INSERT INTO public.online_judge_submission_details VALUES (13060, 533, 305, '86d089c5-2d77-4d97-9985-ffd5f874a222', 'ACCEPTED', 5, 876, '2026-08-09 05:49:22.428998+00', NULL, NULL, '-193325116
');
INSERT INTO public.online_judge_submission_details VALUES (13061, 533, 306, 'da1330b7-c90e-4acd-858c-65f0d5f70eb4', 'ACCEPTED', 4, 788, '2026-08-09 05:49:22.428999+00', NULL, NULL, '-869363187
');
INSERT INTO public.online_judge_submission_details VALUES (13064, 533, 309, '88ff599c-a9bb-4ebe-b662-4f0911e5c903', 'ACCEPTED', 4, 892, '2026-08-09 05:49:22.429008+00', NULL, NULL, '-345497442
');
INSERT INTO public.online_judge_submission_details VALUES (13065, 533, 310, 'e6d346ff-b849-45c6-b65a-4841ba2b59db', 'ACCEPTED', 5, 884, '2026-08-09 05:49:22.429009+00', NULL, NULL, '233362019
');
INSERT INTO public.online_judge_submission_details VALUES (13066, 533, 311, 'dc27477d-ea4a-4a8b-a8bc-8614e716a2f7', 'ACCEPTED', 4, 872, '2026-08-09 05:49:22.42901+00', NULL, NULL, '-366264446
');
INSERT INTO public.online_judge_submission_details VALUES (13067, 533, 312, '6ca81988-5b0b-4ffb-9162-16b1f2873a5b', 'ACCEPTED', 5, 844, '2026-08-09 05:49:22.429011+00', NULL, NULL, '-541492457
');
INSERT INTO public.online_judge_submission_details VALUES (13068, 533, 313, '16c1f536-3c48-4fe0-bcfa-91e7173cba3d', 'ACCEPTED', 4, 872, '2026-08-09 05:49:22.429012+00', NULL, NULL, '-731432829
');
INSERT INTO public.online_judge_submission_details VALUES (13070, 533, 315, 'f73a1f03-7f78-4e61-b2ad-fb493317ddd7', 'ACCEPTED', 4, 792, '2026-08-09 05:49:22.429014+00', NULL, NULL, '452408128
');
INSERT INTO public.online_judge_submission_details VALUES (13071, 533, 316, 'c1defbb8-2419-4e31-b5c8-1b2877fb6a6e', 'ACCEPTED', 5, 796, '2026-08-09 05:49:22.429015+00', NULL, NULL, '-620185796
');
INSERT INTO public.online_judge_submission_details VALUES (13072, 533, 317, '5f9a11b9-769c-4d64-ae3e-e1a6f96cb44a', 'ACCEPTED', 4, 852, '2026-08-09 05:49:22.429016+00', NULL, NULL, '-1637003401
');
INSERT INTO public.online_judge_submission_details VALUES (13073, 533, 318, 'a7625e5d-880c-4e58-b897-61bf6a3a922a', 'ACCEPTED', 5, 808, '2026-08-09 05:49:22.429017+00', NULL, NULL, '968934157
');
INSERT INTO public.online_judge_submission_details VALUES (13075, 533, 320, 'e06ffb5a-d287-40ca-9a13-d45481af25b0', 'ACCEPTED', 5, 868, '2026-08-09 05:49:22.429023+00', NULL, NULL, '-630572956
');
INSERT INTO public.online_judge_submission_details VALUES (13076, 533, 321, '5c0487fd-c0ec-4a89-894e-63ac965fe239', 'ACCEPTED', 4, 824, '2026-08-09 05:49:22.429024+00', NULL, NULL, '-581679214
');
INSERT INTO public.online_judge_submission_details VALUES (13077, 533, 322, 'e1abf219-75b5-4419-bb16-7896caf817a0', 'ACCEPTED', 4, 860, '2026-08-09 05:49:22.429025+00', NULL, NULL, '276496313
');
INSERT INTO public.online_judge_submission_details VALUES (13078, 533, 323, 'c221fd60-2fc6-49ee-ab9e-e4c94d338624', 'ACCEPTED', 4, 792, '2026-08-09 05:49:22.429026+00', NULL, NULL, '1097793035
');
INSERT INTO public.online_judge_submission_details VALUES (13080, 533, 325, 'e48674a1-f1ac-423a-a0bd-03225bd841c2', 'ACCEPTED', 4, 840, '2026-08-09 05:49:22.429028+00', NULL, NULL, '1643460398
');
INSERT INTO public.online_judge_submission_details VALUES (13081, 533, 326, 'f73a96c0-bc71-4485-ac53-c0d32420033a', 'ACCEPTED', 5, 836, '2026-08-09 05:49:22.429029+00', NULL, NULL, '-879751615
');
INSERT INTO public.online_judge_submission_details VALUES (13082, 533, 327, '8a939788-657a-4c1b-8679-6b835832f532', 'ACCEPTED', 4, 844, '2026-08-09 05:49:22.42903+00', NULL, NULL, '-822643951
');
INSERT INTO public.online_judge_submission_details VALUES (13085, 533, 330, '4c5f77d6-27dc-4e75-92c8-d81c7de3ab82', 'ACCEPTED', 4, 836, '2026-08-09 05:49:22.429034+00', NULL, NULL, '-786602146
');
INSERT INTO public.online_judge_submission_details VALUES (13084, 533, 329, 'c1926683-639c-48ab-a4d7-1afcc701bffb', 'ACCEPTED', 4, 792, '2026-08-09 05:49:22.429033+00', NULL, NULL, '-186053771
');
INSERT INTO public.online_judge_submission_details VALUES (13088, 533, 333, '93da27ee-d720-4071-91a2-f208fbb3d1eb', 'ACCEPTED', 4, 772, '2026-08-09 05:49:22.429041+00', NULL, NULL, '60626420
');
INSERT INTO public.online_judge_submission_details VALUES (13086, 533, 331, 'b2b6692f-d10f-46e1-b0e0-875c4b39de06', 'ACCEPTED', 4, 824, '2026-08-09 05:49:22.429035+00', NULL, NULL, '647440956
');
INSERT INTO public.online_judge_submission_details VALUES (11539, 508, 24, '2284523b-a239-4c97-abef-a4468e5ca44a', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862819+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11537, 508, 22, 'b484f482-aca5-4655-a9bb-83cf92e1a5fe', 'ACCEPTED', 4, 824, '2026-07-29 04:14:48.862806+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (11541, 508, 26, '761ad119-d95c-4658-8c51-af73f8a0a841', 'ACCEPTED', 4, 880, '2026-07-29 04:14:48.862821+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (11540, 508, 25, '42e7274c-8725-4035-99d8-3a34cfcfd5c6', 'ACCEPTED', 4, 856, '2026-07-29 04:14:48.86282+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (11542, 508, 27, 'ddb77c20-66d3-47bc-9e5f-8b75cbbbd8cd', 'ACCEPTED', 4, 800, '2026-07-29 04:14:48.862823+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11544, 508, 29, '850a8fcc-9ea4-401b-8c9a-a33b1be006d4', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.862825+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (11545, 508, 30, 'f61fc4f0-384b-4eb5-a35c-8b8469a4650f', 'ACCEPTED', 5, 856, '2026-07-29 04:14:48.862826+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11543, 508, 28, '69b410c2-5373-4d26-adc0-c7a13a4b9934', 'ACCEPTED', 4, 864, '2026-07-29 04:14:48.862824+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (11547, 508, 32, '91eb9a08-1659-4357-bbdf-e866bb74613e', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862829+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11548, 508, 33, 'b409bff8-d4a2-4273-bca7-eee23611096c', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862831+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11550, 508, 35, 'efd1da76-5dc4-4ecb-b669-ffe7583cbb33', 'ACCEPTED', 4, 824, '2026-07-29 04:14:48.862833+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (11549, 508, 34, 'f02a26b7-aa0c-4963-819f-0c0b7b925645', 'ACCEPTED', 4, 844, '2026-07-29 04:14:48.862832+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (11551, 508, 36, 'bf058f4f-2f08-437b-9aef-83a6aa3d1cfe', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.862834+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (11553, 508, 38, 'f5a573e7-7237-4a35-8fa0-bc671d0539ba', 'ACCEPTED', 4, 852, '2026-07-29 04:14:48.862837+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (11559, 508, 62, '50161f29-0dd0-4246-9679-90c91bca763f', 'ACCEPTED', 4, 896, '2026-07-29 04:14:48.862844+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (11555, 508, 58, '8e5219ee-2b67-435a-9f38-5b8b0e61bcf6', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.862839+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11554, 508, 57, '550008b6-06b7-48d4-94bc-5cca316c56ea', 'ACCEPTED', 4, 816, '2026-07-29 04:14:48.862838+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (11558, 508, 61, '9cb1f387-5fef-4437-b00f-30dc40fd87e9', 'ACCEPTED', 4, 868, '2026-07-29 04:14:48.862842+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (11556, 508, 59, 'fa898e8d-91c7-4327-92af-79e5016bab05', 'ACCEPTED', 4, 844, '2026-07-29 04:14:48.86284+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (11562, 508, 65, '37b2d540-ea5a-4bc9-ad4c-74d71ad97d1f', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862848+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11560, 508, 63, '2004856e-913a-4d01-aba8-ac91df3ea89b', 'ACCEPTED', 4, 836, '2026-07-29 04:14:48.862845+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (11561, 508, 64, '116fcb73-9343-4fe0-8f62-f6321bef37c6', 'ACCEPTED', 4, 804, '2026-07-29 04:14:48.862846+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (11563, 508, 66, '7ab4205e-cb88-458c-a9d3-d539089b59d7', 'ACCEPTED', 4, 860, '2026-07-29 04:14:48.862849+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (11564, 508, 67, '90729dcf-2263-4607-9124-564166bbc1bd', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.86285+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (11566, 508, 69, 'b6c15a1d-d7bc-4380-8db4-f17fe76fa60b', 'ACCEPTED', 4, 880, '2026-07-29 04:14:48.862853+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11570, 508, 73, 'd2a404e5-07fc-4350-a94a-b55b09c3ffc9', 'ACCEPTED', 4, 804, '2026-07-29 04:14:48.862857+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (11567, 508, 70, '5e711544-f71d-45ef-8249-db62e51c682c', 'ACCEPTED', 4, 808, '2026-07-29 04:14:48.862854+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11568, 508, 71, '06a5f1ac-eedd-4588-84dc-a46b63f2e165', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862855+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11569, 508, 72, 'ec9568aa-954a-49fa-82a9-03e86d0c2eb2', 'ACCEPTED', 4, 876, '2026-07-29 04:14:48.862856+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11571, 508, 74, '8ff4da69-bdf5-4c19-8e10-15d5e16ef1c3', 'ACCEPTED', 4, 916, '2026-07-29 04:14:48.862858+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11573, 508, 76, 'f1e98de3-52a5-4404-8645-0b374f142bb8', 'ACCEPTED', 4, 800, '2026-07-29 04:14:48.862861+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (11576, 508, 79, 'ab34147d-2c21-41d0-8b75-a46accd6dbf1', 'ACCEPTED', 4, 860, '2026-07-29 04:14:48.862865+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11574, 508, 77, 'eb9186f9-d980-45bb-aaa0-320201e4651a', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.862862+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (11575, 508, 78, '0ae69812-af59-4fd4-8f48-5b68fe6d484d', 'ACCEPTED', 5, 828, '2026-07-29 04:14:48.862863+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11577, 508, 80, '8b049288-641a-49bd-8a4f-3185abc63a4a', 'ACCEPTED', 4, 880, '2026-07-29 04:14:48.862866+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (11579, 508, 82, 'fb48bb4f-20e5-4c22-a17d-21e2aa119133', 'ACCEPTED', 4, 872, '2026-07-29 04:14:48.862868+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (11582, 508, 85, '860ad953-9ad7-46d9-aab4-8c441d9911d9', 'ACCEPTED', 4, 824, '2026-07-29 04:14:48.862871+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (11583, 508, 86, 'ebc11665-5036-4d0e-a109-014d35355d03', 'ACCEPTED', 4, 864, '2026-07-29 04:14:48.862872+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (11581, 508, 84, '71ca6831-ce79-467b-9370-1a0f13cf979c', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.86287+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (11584, 508, 87, 'df8ad640-d76c-4cf1-b3a7-0110bf685a32', 'ACCEPTED', 5, 888, '2026-07-29 04:14:48.862873+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (11587, 508, 90, 'b599cda8-a39c-4b1b-976b-bdf290178d83', 'ACCEPTED', 4, 844, '2026-07-29 04:14:48.862878+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (11588, 508, 91, '630e0b87-dfcb-42e8-a195-9f2c3809694c', 'ACCEPTED', 4, 896, '2026-07-29 04:14:48.862879+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (11585, 508, 88, 'b6f6ce0c-d81b-4974-b7f0-f99af352d889', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.862875+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (11586, 508, 89, '2921894e-0657-4e80-9196-ef0ab264f6ff', 'ACCEPTED', 5, 852, '2026-07-29 04:14:48.862876+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (11590, 508, 93, '47429ef3-a41e-442a-94b3-a63e158d4a58', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862896+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (11591, 508, 94, '341f83e3-7abf-4670-9652-a2ac7b35a430', 'ACCEPTED', 4, 828, '2026-07-29 04:14:48.862897+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (11592, 508, 95, '530aa25c-d1df-4bb6-9605-308d91606127', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862898+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (11593, 508, 96, 'cd99f88b-20d0-4595-976a-67877f9348b3', 'ACCEPTED', 4, 804, '2026-07-29 04:14:48.862899+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (11594, 508, 97, 'e73923ac-4681-4b3e-b210-e99741a71f31', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.8629+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (11597, 508, 100, '9efb56e2-c412-48c8-806b-909fe997fc9d', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.862905+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (11596, 508, 99, '1fa161c8-4a48-4041-a741-097687dce849', 'ACCEPTED', 4, 820, '2026-07-29 04:14:48.862903+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (11599, 508, 102, 'c30fceb5-c587-4e0f-a0a2-7406fafe4a98', 'ACCEPTED', 4, 800, '2026-07-29 04:14:48.862907+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (11598, 508, 101, 'cbe6e7e0-0eb0-4332-8f72-105f26c7789a', 'ACCEPTED', 4, 860, '2026-07-29 04:14:48.862906+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (11601, 508, 104, 'cbdadbce-e197-4704-ac48-acc980819841', 'ACCEPTED', 4, 896, '2026-07-29 04:14:48.86291+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (11603, 508, 106, '2f77e20f-a5e5-4d1a-98b3-f4baaa146255', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.862912+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (11602, 508, 105, '2de6b054-1723-46d5-9918-db837527827b', 'ACCEPTED', 4, 880, '2026-07-29 04:14:48.862911+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (11604, 508, 107, '05a5d62e-8cf5-4910-9ded-58bb07f1a24e', 'ACCEPTED', 4, 860, '2026-07-29 04:14:48.862913+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (11605, 508, 108, 'b5fb3636-4d8b-4027-8c1a-52207faf8067', 'ACCEPTED', 4, 832, '2026-07-29 04:14:48.862914+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11536, 508, 21, 'f6462875-8aaa-4d3f-a9da-c8d0b367ff98', 'ACCEPTED', 5, 844, '2026-07-29 04:14:48.8628+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11538, 508, 23, 'd0126fe5-6c65-42aa-88f3-e7f942e4e5b0', 'ACCEPTED', 4, 804, '2026-07-29 04:14:48.862807+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11546, 508, 31, '4ad1d457-5113-48be-8474-311229dc475c', 'ACCEPTED', 5, 904, '2026-07-29 04:14:48.862828+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (11552, 508, 37, '17551dd2-8122-4ee0-98ee-1b1e22d51080', 'ACCEPTED', 4, 848, '2026-07-29 04:14:48.862836+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11557, 508, 60, '9ef75af2-b8ac-4253-9ff0-e2592c3a94b0', 'ACCEPTED', 4, 892, '2026-07-29 04:14:48.862841+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (11565, 508, 68, 'c8f89434-0e8a-4adf-8f7b-2c48d941627b', 'ACCEPTED', 4, 876, '2026-07-29 04:14:48.862851+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (11572, 508, 75, 'c8cb74e1-0533-445e-b12b-d623124b16c6', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.86286+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (11578, 508, 81, '03e1dedf-de93-4243-9e14-e55b40cee84d', 'ACCEPTED', 4, 840, '2026-07-29 04:14:48.862867+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (11580, 508, 83, 'f45bded0-ab2d-4875-a58d-b59e5bba5be8', 'ACCEPTED', 4, 876, '2026-07-29 04:14:48.862869+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (11589, 508, 92, '65ea1752-2bdd-4231-9a92-b9238578abfc', 'ACCEPTED', 4, 800, '2026-07-29 04:14:48.862894+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (11595, 508, 98, '0fd3cd0e-6a85-457e-b95c-e620c1e8434d', 'ACCEPTED', 4, 892, '2026-07-29 04:14:48.862902+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (11600, 508, 103, '56efd7a4-edce-4cc2-b57c-3f327a43d9fd', 'ACCEPTED', 4, 800, '2026-07-29 04:14:48.862909+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (11606, 508, 109, 'e3611703-5a7b-4c54-83c9-5a4641955517', 'ACCEPTED', 4, 872, '2026-07-29 04:14:48.862915+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (11607, 508, 110, 'a8f40dca-c73e-4f7a-ba28-2febab592ae0', 'ACCEPTED', 4, 804, '2026-07-29 04:14:48.862917+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (11609, 508, 112, '289434c3-bbf4-4481-94bc-239ee02de6d2', 'ACCEPTED', 4, 788, '2026-07-29 04:14:48.862919+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (11608, 508, 111, 'ff3e5924-d19f-4a26-883d-bab172649489', 'ACCEPTED', 5, 808, '2026-07-29 04:14:48.862918+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (11610, 508, 113, '4aaca045-791f-44d6-8317-d0f37f019ced', 'ACCEPTED', 4, 852, '2026-07-29 04:14:48.862921+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11611, 508, 114, '611ad7d2-9c9d-436b-be4c-72029ade8b1e', 'ACCEPTED', 4, 912, '2026-07-29 04:14:48.862922+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (11613, 508, 116, 'd3b46f23-40a9-4f2c-8cd1-62eb98d061fa', 'ACCEPTED', 4, 856, '2026-07-29 04:14:48.862924+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (11615, 508, 118, 'dc1274b6-f4cc-4f84-ace6-6064e60d6039', 'ACCEPTED', 4, 892, '2026-07-29 04:14:48.862926+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (11612, 508, 115, '4d88910e-6c85-4b5c-9662-084ff4371986', 'ACCEPTED', 5, 804, '2026-07-29 04:14:48.862923+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (11614, 508, 117, '42845797-0fdb-4f34-92f7-434c02cc5ed3', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862925+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (11616, 508, 119, '402e44e9-63c0-47bf-aac1-1ec8b2b35673', 'ACCEPTED', 4, 816, '2026-07-29 04:14:48.862927+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (11617, 508, 120, 'dbedb7be-1e06-433c-833f-92fa34d92a89', 'ACCEPTED', 4, 792, '2026-07-29 04:14:48.862928+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (11618, 508, 121, '4c1ba429-8fe6-46ad-9634-5a74c880bed6', 'ACCEPTED', 5, 796, '2026-07-29 04:14:48.862929+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (11619, 508, 122, 'db25fe75-acb6-4786-9278-0905d1ffb40a', 'ACCEPTED', 4, 876, '2026-07-29 04:14:48.86293+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (11620, 508, 123, 'e617d891-e51d-41bc-a312-5bba8e3b934b', 'ACCEPTED', 4, 884, '2026-07-29 04:14:48.862932+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (11621, 508, 124, 'af6d9a5b-945b-406b-bd9c-19209f7d99c0', 'ACCEPTED', 4, 876, '2026-07-29 04:14:48.862934+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (11623, 508, 126, '8a352b9e-d2df-44c3-88d4-abde6c0448e5', 'ACCEPTED', 4, 796, '2026-07-29 04:14:48.862936+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (11622, 508, 125, 'de22da9b-2bb0-45db-a522-1a2c6be05810', 'ACCEPTED', 4, 912, '2026-07-29 04:14:48.862935+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (11624, 508, 127, '9333f932-b7ad-4230-9444-31016a342c93', 'ACCEPTED', 4, 868, '2026-07-29 04:14:48.862937+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11626, 508, 129, '322e93f8-8950-4cc1-a15c-e55d1c8b691d', 'ACCEPTED', 4, 840, '2026-07-29 04:14:48.86294+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (11625, 508, 128, 'd42901bc-04cd-4018-a0ec-f3c378219b0a', 'ACCEPTED', 4, 856, '2026-07-29 04:14:48.862939+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (11628, 508, 131, '838dd06f-044b-4071-a2d4-b4a2f733740a', 'ACCEPTED', 4, 852, '2026-07-29 04:14:48.862942+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (11629, 508, 132, 'd9d466fc-0322-40db-9331-259c80a05e54', 'ACCEPTED', 5, 808, '2026-07-29 04:14:48.862943+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (11630, 508, 133, '023840c7-f889-4239-adb7-7c653e4ade87', 'ACCEPTED', 4, 804, '2026-07-29 04:14:48.862944+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (11627, 508, 130, '430cd396-f5a9-4b99-afbe-6a90eeb0174b', 'ACCEPTED', 4, 828, '2026-07-29 04:14:48.862941+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (11631, 508, 134, 'f23d45e6-5863-44cf-9021-3445ae11ee44', 'ACCEPTED', 4, 812, '2026-07-29 04:14:48.862945+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (11632, 508, 135, '5c26a5cc-3149-4b02-9d4a-ddcaa6df5c00', 'ACCEPTED', 4, 900, '2026-07-29 04:14:48.862959+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11633, 508, 136, 'df933c47-97e1-43b8-8ce5-1b014cbac233', 'ACCEPTED', 4, 804, '2026-07-29 04:14:48.86296+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (11634, 508, 137, '995dc808-ad94-4f3c-9bfe-1f4550a57f02', 'ACCEPTED', 4, 936, '2026-07-29 04:14:48.862963+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (11635, 508, 138, '0960387f-2760-4188-a9b8-0ee7f7ffcd83', 'ACCEPTED', 4, 936, '2026-07-29 04:14:48.862965+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (11636, 509, 5, '4cccdb06-752c-468a-b8cb-8b7e726c7923', 'ACCEPTED', 118, 39416, '2026-07-29 04:15:53.117004+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (11637, 509, 6, '49566c88-8263-41ba-9430-dae5a8211709', 'ACCEPTED', 120, 26808, '2026-07-29 04:15:53.117011+00', NULL, NULL, 'NO
');
INSERT INTO public.online_judge_submission_details VALUES (12931, 532, 276, 'ed1a5f79-984c-4373-bb40-5accf12277d5', 'WRONG_ANSWER', 4, 864, '2026-08-09 05:49:06.901208+00', NULL, NULL, '-598953805
');
INSERT INTO public.online_judge_submission_details VALUES (12936, 532, 281, '32fe23e4-ecc3-4a68-9562-32c7a89fbc07', 'WRONG_ANSWER', 5, 848, '2026-08-09 05:49:06.901212+00', NULL, NULL, '-946745346
');
INSERT INTO public.online_judge_submission_details VALUES (12941, 532, 286, '81ae5327-318b-444f-82b2-a6c3187b8a28', 'WRONG_ANSWER', 5, 804, '2026-08-09 05:49:06.901216+00', NULL, NULL, '-474726669
');
INSERT INTO public.online_judge_submission_details VALUES (12945, 532, 290, 'a6e5fcee-b8e2-4407-9692-a3d5f1a1ce3f', 'WRONG_ANSWER', 5, 880, '2026-08-09 05:49:06.901225+00', NULL, NULL, '-801100611
');
INSERT INTO public.online_judge_submission_details VALUES (12952, 532, 297, '52f56256-e720-471e-8361-8845454bc0f6', 'WRONG_ANSWER', 4, 824, '2026-08-09 05:49:06.901231+00', NULL, NULL, '-990377660
');
INSERT INTO public.online_judge_submission_details VALUES (12951, 532, 296, '34cc2ec5-f0aa-4f09-b3b9-580121b42475', 'WRONG_ANSWER', 4, 804, '2026-08-09 05:49:06.90123+00', NULL, NULL, '-939131658
');
INSERT INTO public.online_judge_submission_details VALUES (12954, 532, 299, 'e4734451-b448-4cd8-be49-d351b5685bf8', 'WRONG_ANSWER', 4, 856, '2026-08-09 05:49:06.901236+00', NULL, NULL, '-25922562
');
INSERT INTO public.online_judge_submission_details VALUES (12958, 532, 303, '39fe596e-cdef-45a0-9250-6a5ce59e649b', 'WRONG_ANSWER', 4, 796, '2026-08-09 05:49:06.901239+00', NULL, NULL, '-189703074
');
INSERT INTO public.online_judge_submission_details VALUES (12959, 532, 304, 'de55e6ac-a211-4447-ad14-5d18f377f27c', 'WRONG_ANSWER', 5, 796, '2026-08-09 05:49:06.90124+00', NULL, NULL, '287509495
');
INSERT INTO public.online_judge_submission_details VALUES (12960, 532, 305, '11042709-9e94-44d4-a7c0-d350347a198a', 'WRONG_ANSWER', 6, 796, '2026-08-09 05:49:06.901241+00', NULL, NULL, '-568913764
');
INSERT INTO public.online_judge_submission_details VALUES (12963, 532, 308, 'aa9c8a4d-ce88-4aa0-85e6-a8a53357155f', 'WRONG_ANSWER', 4, 804, '2026-08-09 05:49:06.901243+00', NULL, NULL, '-692666012
');
INSERT INTO public.online_judge_submission_details VALUES (12965, 532, 310, '71a45ad9-9e2c-4eb5-bf1b-78ce64fb6de4', 'WRONG_ANSWER', 4, 792, '2026-08-09 05:49:06.901245+00', NULL, NULL, '3579547
');
INSERT INTO public.online_judge_submission_details VALUES (13092, 533, 337, 'ff06feee-037c-41b4-9521-6b448e0300d1', 'ACCEPTED', 6, 864, '2026-08-09 05:49:22.429045+00', NULL, NULL, '508540796
');
INSERT INTO public.online_judge_submission_details VALUES (11641, 510, 422, '8dbd5ebf-87f2-48a2-ad7b-fb2986656803', 'ACCEPTED', 4, 1132, '2026-07-29 07:45:37.591309+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (11638, 510, 419, 'ecb86a74-8c23-415b-addc-0b82a39f400f', 'ACCEPTED', 4, 864, '2026-07-29 07:45:37.591301+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (11639, 510, 420, 'bd120274-8ff8-4f03-8aab-ef6b78e24d00', 'ACCEPTED', 4, 924, '2026-07-29 07:45:37.591307+00', NULL, NULL, '2
');
INSERT INTO public.online_judge_submission_details VALUES (11640, 510, 421, '52c52e10-1830-4bb1-82f6-1b4ebcd6ed74', 'ACCEPTED', 4, 936, '2026-07-29 07:45:37.591308+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (11643, 510, 424, '15a8133d-0d36-465a-a9ef-6f35bddd5616', 'ACCEPTED', 4, 888, '2026-07-29 07:45:37.591311+00', NULL, NULL, '13
');
INSERT INTO public.online_judge_submission_details VALUES (11642, 510, 423, 'bcd6a26a-2c17-40be-b4a1-2c5dc896169a', 'ACCEPTED', 4, 840, '2026-07-29 07:45:37.59131+00', NULL, NULL, '8
');
INSERT INTO public.online_judge_submission_details VALUES (11645, 510, 426, '7520b3c1-7bc3-43fd-8eab-b84e461e60df', 'ACCEPTED', 4, 940, '2026-07-29 07:45:37.591313+00', NULL, NULL, '987
');
INSERT INTO public.online_judge_submission_details VALUES (11646, 510, 427, '1bcabf47-302a-4c4f-a1fa-b7fc3240666e', 'ACCEPTED', 4, 872, '2026-07-29 07:45:37.591314+00', NULL, NULL, '10946
');
INSERT INTO public.online_judge_submission_details VALUES (11644, 510, 425, '1a2758d0-cb60-46c5-b579-4ca8cc088a87', 'ACCEPTED', 4, 816, '2026-07-29 07:45:37.591312+00', NULL, NULL, '89
');
INSERT INTO public.online_judge_submission_details VALUES (11647, 510, 428, '13cb0435-8344-4940-b574-d4c26ae122b9', 'ACCEPTED', 5, 876, '2026-07-29 07:45:37.591315+00', NULL, NULL, '1346269
');
INSERT INTO public.online_judge_submission_details VALUES (12970, 532, 315, 'e48f99d3-0d74-44d8-8722-92c8fbf1ef7c', 'WRONG_ANSWER', 6, 816, '2026-08-09 05:49:06.901254+00', NULL, NULL, '-544714449
');
INSERT INTO public.online_judge_submission_details VALUES (12975, 532, 320, '9376b248-bd06-47d9-b5a9-13554f23b358', 'WRONG_ANSWER', 5, 884, '2026-08-09 05:49:06.901258+00', NULL, NULL, '-472009269
');
INSERT INTO public.online_judge_submission_details VALUES (12981, 532, 326, '717d6483-bdd8-4a8b-99b5-29968b471e8e', 'WRONG_ANSWER', 4, 804, '2026-08-09 05:49:06.901268+00', NULL, NULL, '-674869721
');
INSERT INTO public.online_judge_submission_details VALUES (12983, 532, 328, '2f0d46e8-86d5-4562-9676-943cf66b3a0b', 'WRONG_ANSWER', 4, 824, '2026-08-09 05:49:06.90127+00', NULL, NULL, '-246776249
');
INSERT INTO public.online_judge_submission_details VALUES (12990, 532, 335, 'ee201db8-b515-4cd7-8891-3aca027dc57d', 'WRONG_ANSWER', 5, 836, '2026-08-09 05:49:06.90128+00', NULL, NULL, '-686165019
');
INSERT INTO public.online_judge_submission_details VALUES (12995, 533, 240, '4efd80b9-805e-49a3-a691-5adfe3a0fa4f', 'ACCEPTED', 5, 824, '2026-08-09 05:49:22.428743+00', NULL, NULL, '-401027028
');
INSERT INTO public.online_judge_submission_details VALUES (13000, 533, 245, '255e723a-b217-4edd-a23b-fb775ab20cce', 'ACCEPTED', 4, 848, '2026-08-09 05:49:22.428749+00', NULL, NULL, '-700642287
');
INSERT INTO public.online_judge_submission_details VALUES (13005, 533, 250, '820b3274-feab-451d-adba-09cf863436a6', 'ACCEPTED', 4, 812, '2026-08-09 05:49:22.428775+00', NULL, NULL, '-751677862
');
INSERT INTO public.online_judge_submission_details VALUES (13011, 533, 256, '779cbe3a-c545-4b84-b152-5824132a3cf1', 'ACCEPTED', 4, 864, '2026-08-09 05:49:22.428782+00', NULL, NULL, '497623033
');
INSERT INTO public.online_judge_submission_details VALUES (13013, 533, 258, 'b2b7df14-f090-40c7-be8f-f77607cb5079', 'ACCEPTED', 6, 832, '2026-08-09 05:49:22.428784+00', NULL, NULL, '545030965
');
INSERT INTO public.online_judge_submission_details VALUES (13020, 533, 265, 'edab23e2-1ed7-4914-a8bf-c54113282511', 'ACCEPTED', 4, 900, '2026-08-09 05:49:22.428939+00', NULL, NULL, '1050493913
');
INSERT INTO public.online_judge_submission_details VALUES (11649, 511, 22, '1095290c-6df5-4018-bd13-4f5a2d692fe3', 'ACCEPTED', 4, 852, '2026-07-29 18:17:34.665577+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (11651, 511, 24, '642a539e-a37a-4a55-b3ca-d01ea971a85e', 'ACCEPTED', 4, 804, '2026-07-29 18:17:34.66558+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11650, 511, 23, '2aad5fdc-0272-461f-94b0-a011e078c4dc', 'ACCEPTED', 4, 860, '2026-07-29 18:17:34.665579+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11652, 511, 25, '9890c37f-83a0-480e-9cfb-a3ffd738db16', 'ACCEPTED', 4, 812, '2026-07-29 18:17:34.665581+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (11656, 511, 29, '4fd3b792-9561-43f7-aae1-4540254acd10', 'ACCEPTED', 4, 880, '2026-07-29 18:17:34.665585+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (11654, 511, 27, '36bc1624-b1ac-4191-b76c-0319809bdf04', 'ACCEPTED', 4, 808, '2026-07-29 18:17:34.665583+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11655, 511, 28, 'f4e4ca48-8cd9-46c2-89c3-ef6dc5348162', 'ACCEPTED', 4, 908, '2026-07-29 18:17:34.665584+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (11657, 511, 30, 'db4fe80f-e598-4852-89ed-3cf7c96a5be3', 'ACCEPTED', 4, 956, '2026-07-29 18:17:34.665586+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11659, 511, 32, '35b82622-22ac-4bbe-bc05-44454df5f2d1', 'ACCEPTED', 4, 908, '2026-07-29 18:17:34.665589+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11660, 511, 33, '0458ea7b-7692-493e-ba12-bca03e96b1ac', 'ACCEPTED', 4, 840, '2026-07-29 18:17:34.66559+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11662, 511, 35, 'e1172521-d509-4c97-a5fc-bc2db1d0cb33', 'ACCEPTED', 4, 840, '2026-07-29 18:17:34.665592+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (11661, 511, 34, 'b2991cf4-d14c-4249-b3ba-8e393bfe2298', 'ACCEPTED', 4, 856, '2026-07-29 18:17:34.665591+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (11663, 511, 36, 'd2aa8727-ee0a-4dae-86f6-358bdde3fb1b', 'ACCEPTED', 4, 848, '2026-07-29 18:17:34.665597+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (11664, 511, 37, '6dac7770-5f66-4f54-b898-9e8e051a0bff', 'ACCEPTED', 4, 900, '2026-07-29 18:17:34.665599+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11666, 511, 57, 'df5d4ccb-9bff-444c-af59-25ae782d6242', 'ACCEPTED', 4, 792, '2026-07-29 18:17:34.665601+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (11668, 511, 59, 'ccfdbcb3-e9a8-462a-8f81-fd13ab43b345', 'ACCEPTED', 4, 896, '2026-07-29 18:17:34.665603+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (11667, 511, 58, '86852603-bc01-4a03-b2a1-e4f9b9bbe366', 'ACCEPTED', 4, 804, '2026-07-29 18:17:34.665602+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11669, 511, 60, '61e9b234-10d8-4b0c-8bee-d4caed4d3a24', 'ACCEPTED', 4, 816, '2026-07-29 18:17:34.665604+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (11670, 511, 61, 'fbdcbb31-8dc7-48b9-a373-0a352755eba9', 'ACCEPTED', 4, 840, '2026-07-29 18:17:34.665605+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (11672, 511, 63, 'cb0e9596-8512-4c9c-81dc-33e23d9be222', 'ACCEPTED', 5, 812, '2026-07-29 18:17:34.665608+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (11673, 511, 64, 'eb90ff08-17c9-4cba-a6f3-184c1f5c8890', 'ACCEPTED', 4, 868, '2026-07-29 18:17:34.665615+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (11674, 511, 65, '560ada8e-a5be-408a-8ac3-f103d5d2b0fe', 'ACCEPTED', 4, 900, '2026-07-29 18:17:34.665616+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11676, 511, 67, '49f764aa-6a6a-4562-948b-2a4ba48c63fb', 'ACCEPTED', 4, 856, '2026-07-29 18:17:34.665618+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (11675, 511, 66, 'f3ef9c44-c7fb-4183-8c5d-d172dcd6b836', 'ACCEPTED', 4, 864, '2026-07-29 18:17:34.665617+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (11678, 511, 69, '81952553-2315-4aeb-8d25-56ac005986cc', 'ACCEPTED', 5, 828, '2026-07-29 18:17:34.665621+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11680, 511, 71, 'dfd5f9bc-6787-4a98-8c0e-4111cc24178d', 'ACCEPTED', 4, 852, '2026-07-29 18:17:34.665623+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11679, 511, 70, '3fe2bf79-7dcd-40f2-a290-ff97188aad9b', 'ACCEPTED', 4, 820, '2026-07-29 18:17:34.665622+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11681, 511, 72, '8d46ace4-3e66-4660-868c-992a5ff63cb9', 'ACCEPTED', 5, 844, '2026-07-29 18:17:34.665624+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11682, 511, 73, 'aae1beca-0d2e-417f-95f6-e7f3a8d3efd2', 'ACCEPTED', 7, 888, '2026-07-29 18:17:34.665625+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (11683, 511, 74, '065dae91-561c-4289-b2b3-d0834ff044a9', 'ACCEPTED', 5, 828, '2026-07-29 18:17:34.665627+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11686, 511, 77, '6f9bd98d-0d72-4533-903b-a9e487fae793', 'ACCEPTED', 4, 856, '2026-07-29 18:17:34.66563+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (11685, 511, 76, '609b44d3-9593-40b4-a631-d880068ff25d', 'ACCEPTED', 4, 848, '2026-07-29 18:17:34.665629+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (11687, 511, 78, '2d5fef36-7da8-452a-84f2-018b15f92974', 'ACCEPTED', 4, 888, '2026-07-29 18:17:34.665631+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11688, 511, 79, '7c7ae211-6648-4bdb-b1ae-ad7864a0983e', 'ACCEPTED', 4, 792, '2026-07-29 18:17:34.665632+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11689, 511, 80, 'b12fb354-e87f-4726-8fd8-829d9d3a5558', 'ACCEPTED', 5, 848, '2026-07-29 18:17:34.665633+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (11692, 511, 83, '56a68ce3-f964-4534-84a1-9f15d080526a', 'ACCEPTED', 4, 796, '2026-07-29 18:17:34.665636+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (11693, 511, 84, '2cc2359a-5d92-41f6-96b8-afad807888b3', 'ACCEPTED', 4, 792, '2026-07-29 18:17:34.665637+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (11691, 511, 82, '288c9fba-3c1c-4f8d-811c-e45c13323daf', 'ACCEPTED', 4, 864, '2026-07-29 18:17:34.665635+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (11694, 511, 85, '22c7b6a7-b02c-40a7-a220-c7943dc8b237', 'ACCEPTED', 4, 852, '2026-07-29 18:17:34.665638+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (11696, 511, 87, '2d8095df-0879-4d4b-9fb8-a54deeeffbfe', 'ACCEPTED', 4, 796, '2026-07-29 18:17:34.665641+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (11698, 511, 89, '97c26623-2bcd-453a-a35b-293e94935fcb', 'ACCEPTED', 4, 792, '2026-07-29 18:17:34.665643+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (11697, 511, 88, 'f0fdbd9b-c494-4ef8-a701-41d08ab3c433', 'ACCEPTED', 4, 808, '2026-07-29 18:17:34.665642+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (11699, 511, 90, 'b6dc44dd-8546-474f-8add-8f15f11124d8', 'ACCEPTED', 4, 900, '2026-07-29 18:17:34.665644+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (11700, 511, 91, 'ed89a2d2-9278-442e-91a7-75e4ad2b4793', 'ACCEPTED', 4, 800, '2026-07-29 18:17:34.665645+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (11701, 511, 92, '6d146481-ec62-4a1d-89ee-849040bddd0e', 'ACCEPTED', 4, 804, '2026-07-29 18:17:34.665646+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (11703, 511, 94, '7359bc70-7d02-42da-980a-f4acee579e5a', 'ACCEPTED', 4, 848, '2026-07-29 18:17:34.665649+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (11704, 511, 95, '5d72fd39-ac24-411b-bb0c-40cd9b55adda', 'ACCEPTED', 4, 868, '2026-07-29 18:17:34.66565+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (11705, 511, 96, '446e1a9c-fe2b-475c-b0b0-4a711c254b19', 'ACCEPTED', 5, 804, '2026-07-29 18:17:34.665651+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (11707, 511, 98, 'ba50afb0-1839-4817-a0f8-551a254512fa', 'ACCEPTED', 4, 792, '2026-07-29 18:17:34.665653+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (11708, 511, 99, '51657b35-0573-4428-8baa-7885c094fede', 'ACCEPTED', 5, 792, '2026-07-29 18:17:34.665654+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (11709, 511, 100, 'ef0793f2-dc40-4cd9-b9c0-e230a88a7c32', 'ACCEPTED', 4, 796, '2026-07-29 18:17:34.665655+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (11710, 511, 101, '7879b76f-1883-4d4f-8c95-79815f068b70', 'ACCEPTED', 4, 812, '2026-07-29 18:17:34.665656+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (11711, 511, 102, '0181a612-022c-4cfa-8789-a78a7c8cdc3b', 'ACCEPTED', 5, 812, '2026-07-29 18:17:34.665657+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (11712, 511, 103, '88138677-2f19-494d-8e48-7211795692d2', 'ACCEPTED', 5, 828, '2026-07-29 18:17:34.665658+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (11714, 511, 105, '6775cf16-99be-42fe-936a-b5c8fbde3f8b', 'ACCEPTED', 5, 796, '2026-07-29 18:17:34.66566+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (11716, 511, 107, '14ad6dcc-7db3-4684-b513-26a2ca1ec27d', 'ACCEPTED', 4, 900, '2026-07-29 18:17:34.665662+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (11715, 511, 106, 'afbccf11-ff5f-44e7-ac18-eee1c11f6cb2', 'ACCEPTED', 5, 792, '2026-07-29 18:17:34.665661+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (11717, 511, 108, 'e67de694-f604-4fab-84f9-aaa831fbf729', 'ACCEPTED', 4, 844, '2026-07-29 18:17:34.665675+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11648, 511, 21, '6ab06a91-0391-4e5b-9a07-34859231e637', 'ACCEPTED', 4, 812, '2026-07-29 18:17:34.665571+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11658, 511, 31, '5b768e76-1919-45da-a4c5-ba084349358d', 'ACCEPTED', 4, 876, '2026-07-29 18:17:34.665587+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (11665, 511, 38, '655d06ba-ce4b-4341-a669-10c9817dc2d0', 'ACCEPTED', 4, 892, '2026-07-29 18:17:34.6656+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (11671, 511, 62, '1af2c6c1-a1fc-4a9c-bd28-1e5a0d0fd2b0', 'ACCEPTED', 5, 884, '2026-07-29 18:17:34.665607+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (11677, 511, 68, '52cb519c-3e62-464a-8adc-701750232a51', 'ACCEPTED', 4, 812, '2026-07-29 18:17:34.665619+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (11684, 511, 75, '3e1366fd-1a3d-45a9-94d6-df960e6502fc', 'ACCEPTED', 4, 812, '2026-07-29 18:17:34.665628+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (11690, 511, 81, '83146463-09f9-4e77-bd2c-0e5a2d9a0b65', 'ACCEPTED', 4, 804, '2026-07-29 18:17:34.665634+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (11695, 511, 86, 'ec4787f1-38f3-4f9c-b7ba-61b95e2b8331', 'ACCEPTED', 4, 888, '2026-07-29 18:17:34.66564+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (11702, 511, 93, '52782016-7cb4-4e49-a02b-583acc753cc8', 'ACCEPTED', 4, 836, '2026-07-29 18:17:34.665647+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (11718, 511, 109, '06912888-faeb-4516-94a4-26ee7e221560', 'ACCEPTED', 4, 876, '2026-07-29 18:17:34.665677+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (11719, 511, 110, '15aba21a-d364-43bf-bb69-d016c23a6ba4', 'ACCEPTED', 4, 812, '2026-07-29 18:17:34.665678+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (11721, 511, 112, 'b76944e3-2cb4-4f66-83d0-129195f8acc2', 'ACCEPTED', 5, 808, '2026-07-29 18:17:34.66568+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (11722, 511, 113, '0aee4971-1e56-44f1-a132-f2d12de5414e', 'ACCEPTED', 5, 888, '2026-07-29 18:17:34.665682+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11720, 511, 111, 'c52110d5-4b2e-468d-89ba-c096e4e46be0', 'ACCEPTED', 4, 792, '2026-07-29 18:17:34.665679+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (11723, 511, 114, '6a208a4e-175e-4809-b0f0-3182c8de0dbd', 'ACCEPTED', 5, 804, '2026-07-29 18:17:34.665683+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (11724, 511, 115, 'eeec9fc6-5534-477a-87a8-0ef2017c5845', 'ACCEPTED', 5, 812, '2026-07-29 18:17:34.665684+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (11725, 511, 116, '341ebc60-fca1-4cee-aa36-4d67b016321c', 'ACCEPTED', 4, 880, '2026-07-29 18:17:34.665685+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (11726, 511, 117, '270ceae6-13be-41b2-a908-6d1445f3dd5e', 'ACCEPTED', 4, 792, '2026-07-29 18:17:34.665686+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (11728, 511, 119, 'b1fa1582-7bec-4595-8afb-0ab55def2c87', 'ACCEPTED', 4, 788, '2026-07-29 18:17:34.665688+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (11727, 511, 118, '969bf376-61eb-4555-a511-aa407edb7e62', 'ACCEPTED', 4, 872, '2026-07-29 18:17:34.665687+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (11729, 511, 120, 'd309a1d9-d5d8-4209-880c-920e6fa45cd5', 'ACCEPTED', 4, 964, '2026-07-29 18:17:34.66569+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (11731, 511, 122, 'b0cf2d88-9a32-4aa5-a4d8-40ee0409a91e', 'ACCEPTED', 5, 884, '2026-07-29 18:17:34.665692+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (11730, 511, 121, '249ea1aa-0b3a-4bdc-a7a6-d2559605ecbe', 'ACCEPTED', 5, 840, '2026-07-29 18:17:34.665691+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (11732, 511, 123, '7a0964b4-4a03-4c2d-a107-cc118dbc875d', 'ACCEPTED', 5, 860, '2026-07-29 18:17:34.665693+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (11733, 511, 124, 'f24aedff-c19d-4ba3-ae71-5b9a02b3fe10', 'ACCEPTED', 6, 796, '2026-07-29 18:17:34.665694+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (11734, 511, 125, 'd096e099-15ce-427a-b9a0-56e8b358e9eb', 'ACCEPTED', 5, 820, '2026-07-29 18:17:34.665695+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (11735, 511, 126, 'ffed76a1-e9cf-4515-b9b7-dc90c1988a3b', 'ACCEPTED', 4, 792, '2026-07-29 18:17:34.665696+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (11738, 511, 129, '4d30c8ab-5902-4bb0-a7e2-45ee507fdcc3', 'ACCEPTED', 4, 868, '2026-07-29 18:17:34.665699+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (11737, 511, 128, '39fa1bfa-d169-403a-b34f-e9bdad741286', 'ACCEPTED', 4, 816, '2026-07-29 18:17:34.665698+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (11736, 511, 127, '8bb2ddc8-fb2d-45c5-ba45-112de98349c9', 'ACCEPTED', 4, 804, '2026-07-29 18:17:34.665697+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11739, 511, 130, 'a855d78f-1d3f-494d-ac52-42a8f397768e', 'ACCEPTED', 5, 892, '2026-07-29 18:17:34.665701+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (11740, 511, 131, '31ca0030-657a-46ad-becc-1ccafb3bba44', 'ACCEPTED', 6, 840, '2026-07-29 18:17:34.665702+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (11741, 511, 132, '8effbcc9-978a-4706-92ad-1a38724a8736', 'ACCEPTED', 5, 892, '2026-07-29 18:17:34.665703+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (11742, 511, 133, '5e5c3943-5203-4740-a269-68d63f6202bb', 'ACCEPTED', 4, 776, '2026-07-29 18:17:34.665704+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (11745, 511, 136, '48063818-7494-407f-93a6-9f4e60a388eb', 'ACCEPTED', 4, 804, '2026-07-29 18:17:34.665707+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (11743, 511, 134, '555b92d1-0328-4a46-a36b-5304ee6bf2d7', 'ACCEPTED', 4, 876, '2026-07-29 18:17:34.665705+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (11744, 511, 135, 'fc4523b1-a00d-4f49-9a9a-386573f23da2', 'ACCEPTED', 4, 896, '2026-07-29 18:17:34.665706+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11746, 511, 137, '736982ef-5821-4703-b34c-e29174da74bc', 'ACCEPTED', 4, 780, '2026-07-29 18:17:34.665708+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (11747, 511, 138, '99182d55-7c7b-4544-95f2-1c76440dee84', 'ACCEPTED', 5, 980, '2026-07-29 18:17:34.665709+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (13021, 533, 266, '5a4ac5a9-9a89-4c85-bd10-918b07e14d56', 'ACCEPTED', 4, 796, '2026-08-09 05:49:22.42894+00', NULL, NULL, '-597076279
');
INSERT INTO public.online_judge_submission_details VALUES (13023, 533, 268, '05694b28-1897-4ed2-a708-8776faed5b83', 'ACCEPTED', 4, 852, '2026-08-09 05:49:22.428942+00', NULL, NULL, '-1014353723
');
INSERT INTO public.online_judge_submission_details VALUES (13028, 533, 273, '95e3ec7d-6372-4b3c-a993-ef61b761635c', 'ACCEPTED', 5, 800, '2026-08-09 05:49:22.42895+00', NULL, NULL, '1049691599
');
INSERT INTO public.online_judge_submission_details VALUES (13033, 533, 278, '10556dcd-d3b1-40f4-96f0-d44a3ce830ca', 'ACCEPTED', 4, 844, '2026-08-09 05:49:22.428955+00', NULL, NULL, '665324595
');
INSERT INTO public.online_judge_submission_details VALUES (13037, 533, 282, 'cfb6b7f6-1bc0-4e3e-9c5b-6f2997a38c89', 'WRONG_ANSWER', 4, 840, '2026-08-09 05:49:22.428959+00', NULL, NULL, '-2069301096
');
INSERT INTO public.online_judge_submission_details VALUES (13043, 533, 288, 'bcb0ea7f-5087-48e9-8470-3e734ef6767e', 'ACCEPTED', 4, 860, '2026-08-09 05:49:22.428969+00', NULL, NULL, '-550640949
');
INSERT INTO public.online_judge_submission_details VALUES (13048, 533, 293, 'cb395cfa-1ef9-4eb8-930a-e67984115fea', 'ACCEPTED', 5, 900, '2026-08-09 05:49:22.428974+00', NULL, NULL, '-642496329
');
INSERT INTO public.online_judge_submission_details VALUES (13052, 533, 297, '683a9eb6-1738-4d92-a6d6-1d392755bc0c', 'ACCEPTED', 4, 780, '2026-08-09 05:49:22.428991+00', NULL, NULL, '-874164890
');
INSERT INTO public.online_judge_submission_details VALUES (13057, 533, 302, '1c6023e0-2744-4e19-9159-8d3b09aa22ba', 'ACCEPTED', 5, 792, '2026-08-09 05:49:22.428996+00', NULL, NULL, '593436146
');
INSERT INTO public.online_judge_submission_details VALUES (13063, 533, 308, '9da08784-ce18-4b94-9b91-305e68d0152a', 'ACCEPTED', 4, 880, '2026-08-09 05:49:22.429001+00', NULL, NULL, '-809478706
');
INSERT INTO public.online_judge_submission_details VALUES (13069, 533, 314, '3c485c87-0d66-4137-b714-6a45e536e168', 'ACCEPTED', 4, 788, '2026-08-09 05:49:22.429013+00', NULL, NULL, '-735269831
');
INSERT INTO public.online_judge_submission_details VALUES (13074, 533, 319, 'f4c3f3f1-2b59-4cf4-9583-da829f797469', 'ACCEPTED', 4, 856, '2026-08-09 05:49:22.429018+00', NULL, NULL, '-902593901
');
INSERT INTO public.online_judge_submission_details VALUES (13079, 533, 324, 'c65639e8-6094-44f1-9674-e200b7ac67ed', 'ACCEPTED', 4, 800, '2026-08-09 05:49:22.429027+00', NULL, NULL, '1297326160
');
INSERT INTO public.online_judge_submission_details VALUES (13089, 533, 334, '5364743f-14ad-4ef1-95eb-3e4222d2c114', 'ACCEPTED', 4, 884, '2026-08-09 05:49:22.429042+00', NULL, NULL, '-511442434
');
INSERT INTO public.online_judge_submission_details VALUES (13090, 533, 335, 'e99f25a0-51cf-4984-bb80-761ccc5dda39', 'ACCEPTED', 5, 796, '2026-08-09 05:49:22.429043+00', NULL, NULL, '-112641021
');
INSERT INTO public.online_judge_submission_details VALUES (13091, 533, 336, 'c4fa0433-5a81-4ae6-8d9f-8ff5c72c7284', 'ACCEPTED', 4, 856, '2026-08-09 05:49:22.429044+00', NULL, NULL, '-635336328
');
INSERT INTO public.online_judge_submission_details VALUES (11653, 511, 26, '34e2cd9a-813d-499a-bb16-ea573db6c6cf', 'ACCEPTED', 4, 864, '2026-07-29 18:17:34.665582+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (13083, 533, 328, '3b8e416b-a5c9-4376-b4af-a9fad3bf983a', 'ACCEPTED', 4, 848, '2026-08-09 05:49:22.429031+00', NULL, NULL, '-253147592
');
INSERT INTO public.online_judge_submission_details VALUES (13087, 533, 332, '58d4d38c-cb58-49aa-b036-95439f5967f4', 'ACCEPTED', 4, 852, '2026-08-09 05:49:22.42904+00', NULL, NULL, '-1847625062
');
INSERT INTO public.online_judge_submission_details VALUES (13093, 533, 338, 'e5caf8c6-9725-4dfe-81b0-d44e20bcc57f', 'ACCEPTED', 5, 928, '2026-08-09 05:49:22.429045+00', NULL, NULL, '-685897372
');
INSERT INTO public.online_judge_submission_details VALUES (13097, 534, 242, 'd68c4623-2136-4898-8d5e-06a3144f2b1d', 'ACCEPTED', 5, 888, '2026-08-09 05:53:37.10172+00', NULL, NULL, '283641974
');
INSERT INTO public.online_judge_submission_details VALUES (13094, 534, 239, 'cf0eb27b-022c-4414-bf13-cd5113ff6a6c', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.101634+00', NULL, NULL, '273849385
');
INSERT INTO public.online_judge_submission_details VALUES (13096, 534, 241, 'f58abda1-55c2-4d6b-a9de-08b59cb41626', 'ACCEPTED', 5, 812, '2026-08-09 05:53:37.101716+00', NULL, NULL, '-203314843
');
INSERT INTO public.online_judge_submission_details VALUES (13099, 534, 244, 'd6f2a3a6-030d-4359-a2f5-55fea68ece5a', 'ACCEPTED', 5, 796, '2026-08-09 05:53:37.101726+00', NULL, NULL, '-1431541138
');
INSERT INTO public.online_judge_submission_details VALUES (13100, 534, 245, '03c69044-c439-4124-a154-17e5f0522446', 'ACCEPTED', 5, 884, '2026-08-09 05:53:37.101729+00', NULL, NULL, '-700642287
');
INSERT INTO public.online_judge_submission_details VALUES (13102, 534, 247, 'bc4519b9-c2f5-4cb4-bcc4-3799babca9c1', 'ACCEPTED', 5, 864, '2026-08-09 05:53:37.101735+00', NULL, NULL, '84391960
');
INSERT INTO public.online_judge_submission_details VALUES (13105, 534, 250, '9ec362c2-9d5d-41aa-86ea-684f755455f9', 'ACCEPTED', 4, 872, '2026-08-09 05:53:37.101759+00', NULL, NULL, '-751677862
');
INSERT INTO public.online_judge_submission_details VALUES (13104, 534, 249, 'f1225358-9807-452a-bcdb-1fb7fc3ef09b', 'ACCEPTED', 5, 884, '2026-08-09 05:53:37.101758+00', NULL, NULL, '-211607636
');
INSERT INTO public.online_judge_submission_details VALUES (13103, 534, 248, '41930104-3c44-44d8-8f45-7109906a255d', 'ACCEPTED', 4, 776, '2026-08-09 05:53:37.101757+00', NULL, NULL, '-198032063
');
INSERT INTO public.online_judge_submission_details VALUES (13106, 534, 251, 'aec4bc1f-17ba-44d3-bac5-f32d36d79f5c', 'ACCEPTED', 5, 848, '2026-08-09 05:53:37.101766+00', NULL, NULL, '1942154673
');
INSERT INTO public.online_judge_submission_details VALUES (13108, 534, 253, 'fe584de5-eb03-40dd-adf5-d297c426360b', 'ACCEPTED', 5, 884, '2026-08-09 05:53:37.101768+00', NULL, NULL, '-887968648
');
INSERT INTO public.online_judge_submission_details VALUES (13111, 534, 256, '95d1caa5-8caf-4ead-9c22-e090ce057c31', 'ACCEPTED', 5, 808, '2026-08-09 05:53:37.10177+00', NULL, NULL, '497623033
');
INSERT INTO public.online_judge_submission_details VALUES (13110, 534, 255, 'df5c615b-6dd5-4f0a-a260-34860d4faf3c', 'ACCEPTED', 4, 820, '2026-08-09 05:53:37.101769+00', NULL, NULL, '1706352153
');
INSERT INTO public.online_judge_submission_details VALUES (13109, 534, 254, '6a4e0af4-787a-4b7d-b75c-da24def94a6c', 'ACCEPTED', 5, 836, '2026-08-09 05:53:37.101768+00', NULL, NULL, '212429559
');
INSERT INTO public.online_judge_submission_details VALUES (13115, 534, 260, '549d410b-5b7c-4c4c-bafe-552de6072c67', 'ACCEPTED', 4, 904, '2026-08-09 05:53:37.101773+00', NULL, NULL, '2588280959
');
INSERT INTO public.online_judge_submission_details VALUES (13114, 534, 259, '63e63c25-f8fb-4050-aea9-cedca60df074', 'ACCEPTED', 4, 816, '2026-08-09 05:53:37.101772+00', NULL, NULL, '579395528
');
INSERT INTO public.online_judge_submission_details VALUES (13113, 534, 258, '737c2ab1-1ba1-48ae-b4ec-9fbaa2c03038', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101772+00', NULL, NULL, '545030965
');
INSERT INTO public.online_judge_submission_details VALUES (13116, 534, 261, 'fe871a32-0ad7-41d3-957a-695e8e270b0b', 'ACCEPTED', 5, 792, '2026-08-09 05:53:37.101774+00', NULL, NULL, '206560568
');
INSERT INTO public.online_judge_submission_details VALUES (13118, 534, 263, '55ce3bd8-b9bc-4709-b5d8-820536fefc2f', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.10178+00', NULL, NULL, '580117325
');
INSERT INTO public.online_judge_submission_details VALUES (13120, 534, 265, 'c85bca0b-ead8-4c52-8b27-fc2309ed5725', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.101782+00', NULL, NULL, '1050493913
');
INSERT INTO public.online_judge_submission_details VALUES (13122, 534, 267, '7a8d8843-6ae2-4921-b1a2-84dd4b0397cf', 'ACCEPTED', 4, 824, '2026-08-09 05:53:37.101783+00', NULL, NULL, '115400280
');
INSERT INTO public.online_judge_submission_details VALUES (13121, 534, 266, '0e50175e-4afb-4971-9378-4f610aa7eaaf', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101782+00', NULL, NULL, '-597076279
');
INSERT INTO public.online_judge_submission_details VALUES (13123, 534, 268, '1ab067f8-45bd-4f94-a5a4-587d1620748c', 'ACCEPTED', 6, 876, '2026-08-09 05:53:37.101784+00', NULL, NULL, '-1014353723
');
INSERT INTO public.online_judge_submission_details VALUES (13124, 534, 269, 'bf556031-18d5-40e5-b4e9-a51ea33c4e68', 'ACCEPTED', 5, 852, '2026-08-09 05:53:37.101784+00', NULL, NULL, '-2147559414
');
INSERT INTO public.online_judge_submission_details VALUES (13125, 534, 270, '2c3fbb36-5a75-4e79-bdb1-e14e8a5854ab', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101785+00', NULL, NULL, '-1007456528
');
INSERT INTO public.online_judge_submission_details VALUES (13128, 534, 273, 'c4c4cfa4-a8cb-4fa0-b0de-0354560ead29', 'ACCEPTED', 4, 844, '2026-08-09 05:53:37.101787+00', NULL, NULL, '1049691599
');
INSERT INTO public.online_judge_submission_details VALUES (13127, 534, 272, '9369bfbd-d195-415b-a034-ac97b49a1f12', 'ACCEPTED', 5, 876, '2026-08-09 05:53:37.101786+00', NULL, NULL, '-993490969
');
INSERT INTO public.online_judge_submission_details VALUES (13129, 534, 274, '2f4ce056-ea93-4d75-9295-48c3476e71a9', 'ACCEPTED', 5, 792, '2026-08-09 05:53:37.101792+00', NULL, NULL, '719715075
');
INSERT INTO public.online_judge_submission_details VALUES (13130, 534, 275, 'a3494f16-0571-46dc-a938-99dbb6007d0d', 'ACCEPTED', 5, 792, '2026-08-09 05:53:37.101792+00', NULL, NULL, '1840864532
');
INSERT INTO public.online_judge_submission_details VALUES (13133, 534, 278, '0c9c85a9-c823-4999-95b7-648e7d3a7a0d', 'ACCEPTED', 4, 820, '2026-08-09 05:53:37.101794+00', NULL, NULL, '665324595
');
INSERT INTO public.online_judge_submission_details VALUES (13132, 534, 277, '01303922-4bd0-4b26-ad80-ab482e6b5906', 'ACCEPTED', 5, 788, '2026-08-09 05:53:37.101794+00', NULL, NULL, '-1256582043
');
INSERT INTO public.online_judge_submission_details VALUES (13134, 534, 279, 'a043292b-061c-4f9f-bcaa-e47b9f7cdfbe', 'ACCEPTED', 4, 820, '2026-08-09 05:53:37.101795+00', NULL, NULL, '-283131955
');
INSERT INTO public.online_judge_submission_details VALUES (13135, 534, 280, 'f4cc26e0-47b2-4914-8abe-62885a409279', 'ACCEPTED', 6, 852, '2026-08-09 05:53:37.101796+00', NULL, NULL, '-1388090652
');
INSERT INTO public.online_judge_submission_details VALUES (13136, 534, 281, 'df90e810-d705-4535-973c-ac5cd7773694', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.101796+00', NULL, NULL, '-1948669318
');
INSERT INTO public.online_judge_submission_details VALUES (13139, 534, 284, '734f0788-7f5a-4cc3-9c41-2039b5d0fb1e', 'ACCEPTED', 5, 828, '2026-08-09 05:53:37.101798+00', NULL, NULL, '-813982319
');
INSERT INTO public.online_judge_submission_details VALUES (13138, 534, 283, '6ac93bdd-b71f-4a5a-a0db-e04907477d35', 'ACCEPTED', 5, 884, '2026-08-09 05:53:37.101798+00', NULL, NULL, '1082551175
');
INSERT INTO public.online_judge_submission_details VALUES (13141, 534, 286, 'bd464fb0-1300-4c93-be46-716438c1a9ba', 'ACCEPTED', 5, 800, '2026-08-09 05:53:37.101805+00', NULL, NULL, '-428385006
');
INSERT INTO public.online_judge_submission_details VALUES (13140, 534, 285, '58eb1ed6-8945-4222-802e-e2187197b589', 'ACCEPTED', 5, 880, '2026-08-09 05:53:37.101799+00', NULL, NULL, '-1003208150
');
INSERT INTO public.online_judge_submission_details VALUES (13143, 534, 288, '1460cb4c-cc37-46bc-b5f2-3ef6d2d38e4e', 'ACCEPTED', 4, 800, '2026-08-09 05:53:37.101806+00', NULL, NULL, '-550640949
');
INSERT INTO public.online_judge_submission_details VALUES (13144, 534, 289, '418a7870-5c37-43c5-8cc8-dbd0a81accc8', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.101808+00', NULL, NULL, '-325602117
');
INSERT INTO public.online_judge_submission_details VALUES (13145, 534, 290, '85b5e793-130f-4c61-993d-71b5da7c2739', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.101808+00', NULL, NULL, '-756103384
');
INSERT INTO public.online_judge_submission_details VALUES (13146, 534, 291, 'b220d2e1-2569-4ec0-bf6b-f3b265544096', 'ACCEPTED', 4, 880, '2026-08-09 05:53:37.101809+00', NULL, NULL, '-546435835
');
INSERT INTO public.online_judge_submission_details VALUES (13148, 534, 293, '8aa7dfbd-9654-43f4-b40e-4385ec453e86', 'ACCEPTED', 4, 948, '2026-08-09 05:53:37.10181+00', NULL, NULL, '-642496329
');
INSERT INTO public.online_judge_submission_details VALUES (13151, 534, 296, '50d7da47-7764-4c72-b059-44dc34394ae5', 'ACCEPTED', 4, 784, '2026-08-09 05:53:37.101812+00', NULL, NULL, '-423710341
');
INSERT INTO public.online_judge_submission_details VALUES (13149, 534, 294, '535415b3-aaa9-406f-aa59-055b65f23b0b', 'ACCEPTED', 5, 824, '2026-08-09 05:53:37.101811+00', NULL, NULL, '65733300
');
INSERT INTO public.online_judge_submission_details VALUES (13150, 534, 295, '3254360f-4e49-4cdd-937b-da71d055ae00', 'ACCEPTED', 6, 796, '2026-08-09 05:53:37.101812+00', NULL, NULL, '-794284974
');
INSERT INTO public.online_judge_submission_details VALUES (13153, 534, 298, '2a6818c2-70f7-46b2-aece-6837b1cf55a8', 'ACCEPTED', 5, 792, '2026-08-09 05:53:37.101832+00', NULL, NULL, '857940895
');
INSERT INTO public.online_judge_submission_details VALUES (13154, 534, 299, '3a8763a2-7f6d-4ce1-890e-ba0f527749b7', 'ACCEPTED', 4, 800, '2026-08-09 05:53:37.101834+00', NULL, NULL, '1008635290
');
INSERT INTO public.online_judge_submission_details VALUES (13155, 534, 300, 'd999213f-51ad-46f9-a069-5db784f4b922', 'ACCEPTED', 5, 848, '2026-08-09 05:53:37.101835+00', NULL, NULL, '1064057979
');
INSERT INTO public.online_judge_submission_details VALUES (13156, 534, 301, 'f8e9b738-f3e4-4745-b38f-f0294becece7', 'ACCEPTED', 5, 796, '2026-08-09 05:53:37.101835+00', NULL, NULL, '197287472
');
INSERT INTO public.online_judge_submission_details VALUES (13158, 534, 303, 'bdbe84db-573c-46f0-baa8-9caa27c8209e', 'ACCEPTED', 6, 764, '2026-08-09 05:53:37.101836+00', NULL, NULL, '-247107212
');
INSERT INTO public.online_judge_submission_details VALUES (11706, 511, 97, '3178b4a3-dc91-4829-a277-1b967d9f744d', 'ACCEPTED', 4, 880, '2026-07-29 18:17:34.665652+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (11713, 511, 104, '19c9a31a-1479-4f67-beec-4d8d8d67bc18', 'ACCEPTED', 4, 820, '2026-07-29 18:17:34.665659+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (13095, 534, 240, 'b7e8478e-cb15-48d8-bc2a-cd3721b5c0f7', 'ACCEPTED', 4, 848, '2026-08-09 05:53:37.101711+00', NULL, NULL, '-401027028
');
INSERT INTO public.online_judge_submission_details VALUES (13098, 534, 243, 'd55ed96c-c13b-4896-a908-8695ec88f219', 'ACCEPTED', 4, 800, '2026-08-09 05:53:37.101722+00', NULL, NULL, '-1959672151
');
INSERT INTO public.online_judge_submission_details VALUES (13101, 534, 246, 'c97b683c-3268-47bb-886d-4b72ec84a43e', 'ACCEPTED', 4, 808, '2026-08-09 05:53:37.101732+00', NULL, NULL, '1266890788
');
INSERT INTO public.online_judge_submission_details VALUES (13107, 534, 252, 'b19918f2-c4eb-4770-8618-2b1abea696b5', 'ACCEPTED', 4, 868, '2026-08-09 05:53:37.101767+00', NULL, NULL, '483695203
');
INSERT INTO public.online_judge_submission_details VALUES (13112, 534, 257, 'f94e674a-a5ef-4784-8d0f-3b9869d0ad6a', 'ACCEPTED', 5, 788, '2026-08-09 05:53:37.101771+00', NULL, NULL, '422550355
');
INSERT INTO public.online_judge_submission_details VALUES (13117, 534, 262, '8f860cd5-e82d-4017-87d4-c72bea50af83', 'ACCEPTED', 5, 808, '2026-08-09 05:53:37.101779+00', NULL, NULL, '1666442378
');
INSERT INTO public.online_judge_submission_details VALUES (13119, 534, 264, 'e52dc173-8aba-446a-9ff4-1138c46c30c5', 'ACCEPTED', 4, 832, '2026-08-09 05:53:37.101781+00', NULL, NULL, '917783106
');
INSERT INTO public.online_judge_submission_details VALUES (13126, 534, 271, 'd39c338c-6121-443f-908c-133f10ac410e', 'ACCEPTED', 4, 840, '2026-08-09 05:53:37.101786+00', NULL, NULL, '-556363809
');
INSERT INTO public.online_judge_submission_details VALUES (13131, 534, 276, '42988343-2ac3-4778-8711-b8cc1ba2aee6', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101793+00', NULL, NULL, '-112175442
');
INSERT INTO public.online_judge_submission_details VALUES (13137, 534, 282, 'd77758f7-7fdf-45b8-bae0-bc1b03b79b27', 'ACCEPTED', 5, 812, '2026-08-09 05:53:37.101797+00', NULL, NULL, '2225666200
');
INSERT INTO public.online_judge_submission_details VALUES (13142, 534, 287, '009d6382-a063-417f-9fd6-06014b25eed7', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101806+00', NULL, NULL, '310533072
');
INSERT INTO public.online_judge_submission_details VALUES (13147, 534, 292, 'e66d3e8f-573f-4229-8060-8913fcdecdb0', 'ACCEPTED', 4, 812, '2026-08-09 05:53:37.10181+00', NULL, NULL, '1267225372
');
INSERT INTO public.online_judge_submission_details VALUES (13152, 534, 297, '96b16564-3a13-4036-98a7-359c09540fda', 'ACCEPTED', 5, 832, '2026-08-09 05:53:37.101816+00', NULL, NULL, '-874164890
');
INSERT INTO public.online_judge_submission_details VALUES (13157, 534, 302, '512d39a3-7a2b-4f90-9183-c163164d4cd7', 'ACCEPTED', 6, 796, '2026-08-09 05:53:37.101836+00', NULL, NULL, '593436146
');
INSERT INTO public.online_judge_submission_details VALUES (13159, 534, 304, '3928939a-973c-4b8a-a735-4d64035440ef', 'ACCEPTED', 5, 892, '2026-08-09 05:53:37.101837+00', NULL, NULL, '1428015247
');
INSERT INTO public.online_judge_submission_details VALUES (13161, 534, 306, 'df47c17f-e655-4638-84fb-ee212c4e32a1', 'ACCEPTED', 5, 796, '2026-08-09 05:53:37.101838+00', NULL, NULL, '-869363187
');
INSERT INTO public.online_judge_submission_details VALUES (13160, 534, 305, '0ad77f59-0fd7-47bd-acb7-3a378e02802d', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101838+00', NULL, NULL, '-193325116
');
INSERT INTO public.online_judge_submission_details VALUES (13162, 534, 307, '167023bb-63e2-480e-ad55-f206788e9b63', 'ACCEPTED', 5, 852, '2026-08-09 05:53:37.101839+00', NULL, NULL, '65578214
');
INSERT INTO public.online_judge_submission_details VALUES (13163, 534, 308, '4f042371-53b0-4701-bdfb-3d0dea79917b', 'ACCEPTED', 5, 780, '2026-08-09 05:53:37.10184+00', NULL, NULL, '-809478706
');
INSERT INTO public.online_judge_submission_details VALUES (13164, 534, 309, '49ce3ae9-1b2a-4891-b70d-5ea31228ee42', 'ACCEPTED', 6, 828, '2026-08-09 05:53:37.10184+00', NULL, NULL, '-345497442
');
INSERT INTO public.online_judge_submission_details VALUES (13165, 534, 310, '5209842a-9dc3-481a-ad00-1bef22f01b04', 'ACCEPTED', 5, 780, '2026-08-09 05:53:37.101846+00', NULL, NULL, '233362019
');
INSERT INTO public.online_judge_submission_details VALUES (13166, 534, 311, 'eb9b7fca-ebf0-4c6e-b181-1992a7527054', 'ACCEPTED', 5, 812, '2026-08-09 05:53:37.101846+00', NULL, NULL, '-366264446
');
INSERT INTO public.online_judge_submission_details VALUES (13167, 534, 312, 'a36feac5-dbcf-45e8-9b1e-2989f67d9095', 'ACCEPTED', 4, 892, '2026-08-09 05:53:37.101847+00', NULL, NULL, '-541492457
');
INSERT INTO public.online_judge_submission_details VALUES (13168, 534, 313, 'b630655b-4c04-4d24-b833-c6af65ff3110', 'ACCEPTED', 5, 884, '2026-08-09 05:53:37.101848+00', NULL, NULL, '-731432829
');
INSERT INTO public.online_judge_submission_details VALUES (13169, 534, 314, '371442f6-d6d2-4558-bcb6-ad9b92fb9e23', 'ACCEPTED', 4, 836, '2026-08-09 05:53:37.101848+00', NULL, NULL, '-735269831
');
INSERT INTO public.online_judge_submission_details VALUES (13170, 534, 315, 'd4173f66-ae5d-4808-9bc7-0d19553aa539', 'ACCEPTED', 5, 852, '2026-08-09 05:53:37.101849+00', NULL, NULL, '452408128
');
INSERT INTO public.online_judge_submission_details VALUES (13171, 534, 316, '2bd63d4b-74b7-4469-9de1-3e91533a5fad', 'ACCEPTED', 5, 788, '2026-08-09 05:53:37.10185+00', NULL, NULL, '-620185796
');
INSERT INTO public.online_judge_submission_details VALUES (13172, 534, 317, 'e0cecf7c-c18e-4ff0-928a-d336500e3d5c', 'ACCEPTED', 4, 764, '2026-08-09 05:53:37.10185+00', NULL, NULL, '-1637003401
');
INSERT INTO public.online_judge_submission_details VALUES (13173, 534, 318, '2aa01025-1321-49d4-9e12-f87983b742b0', 'ACCEPTED', 5, 804, '2026-08-09 05:53:37.101851+00', NULL, NULL, '968934157
');
INSERT INTO public.online_judge_submission_details VALUES (13174, 534, 319, '0bc7949f-3d4b-4241-a939-bc1f199a4285', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101852+00', NULL, NULL, '-902593901
');
INSERT INTO public.online_judge_submission_details VALUES (13175, 534, 320, '16b67109-b21e-40d1-8bfa-1fadc0b6f95c', 'ACCEPTED', 4, 816, '2026-08-09 05:53:37.101855+00', NULL, NULL, '-630572956
');
INSERT INTO public.online_judge_submission_details VALUES (13176, 534, 321, 'fe4c385c-154d-4473-8707-5b4dc83b1bcf', 'ACCEPTED', 4, 888, '2026-08-09 05:53:37.101856+00', NULL, NULL, '-581679214
');
INSERT INTO public.online_judge_submission_details VALUES (13177, 534, 322, '7223ed36-bbcd-4c20-aa4c-dd2fa2a4cbbf', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.101857+00', NULL, NULL, '276496313
');
INSERT INTO public.online_judge_submission_details VALUES (13178, 534, 323, 'c084d637-aa52-4a64-a323-a68f1d00ce75', 'ACCEPTED', 4, 808, '2026-08-09 05:53:37.101858+00', NULL, NULL, '1097793035
');
INSERT INTO public.online_judge_submission_details VALUES (13179, 534, 324, 'd508652e-3916-40f7-a47c-82e78e9838b9', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.101859+00', NULL, NULL, '1297326160
');
INSERT INTO public.online_judge_submission_details VALUES (13180, 534, 325, 'ee16aafe-7231-4259-bd57-300645094f43', 'ACCEPTED', 4, 960, '2026-08-09 05:53:37.101859+00', NULL, NULL, '1643460398
');
INSERT INTO public.online_judge_submission_details VALUES (13181, 534, 326, '7ddf1c44-1dc1-4207-90e9-1c114e969070', 'ACCEPTED', 4, 808, '2026-08-09 05:53:37.10186+00', NULL, NULL, '-879751615
');
INSERT INTO public.online_judge_submission_details VALUES (13182, 534, 327, 'e5dff882-ff58-46ef-9429-16e6fbc44737', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.10186+00', NULL, NULL, '-822643951
');
INSERT INTO public.online_judge_submission_details VALUES (13183, 534, 328, '816e6842-a74a-4ecf-a202-64afb9c3326f', 'ACCEPTED', 4, 824, '2026-08-09 05:53:37.101861+00', NULL, NULL, '-253147592
');
INSERT INTO public.online_judge_submission_details VALUES (13185, 534, 330, '9b4f96e5-1ddd-4713-96ac-0083a719ee7a', 'ACCEPTED', 4, 816, '2026-08-09 05:53:37.101863+00', NULL, NULL, '-786602146
');
INSERT INTO public.online_judge_submission_details VALUES (13186, 534, 331, '0eb948ae-183b-45ce-91e7-015b3a0c8cbc', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101863+00', NULL, NULL, '647440956
');
INSERT INTO public.online_judge_submission_details VALUES (13184, 534, 329, 'fa488a89-511c-4e72-b0f5-2439a1e4bec9', 'ACCEPTED', 5, 880, '2026-08-09 05:53:37.101862+00', NULL, NULL, '-186053771
');
INSERT INTO public.online_judge_submission_details VALUES (13187, 534, 332, 'dec6c562-375d-4eac-b4ca-20bc569b8829', 'ACCEPTED', 4, 792, '2026-08-09 05:53:37.101864+00', NULL, NULL, '-1847625062
');
INSERT INTO public.online_judge_submission_details VALUES (13188, 534, 333, '9c6ff815-9e3a-490f-b211-da87dacc1645', 'ACCEPTED', 4, 896, '2026-08-09 05:53:37.10187+00', NULL, NULL, '60626420
');
INSERT INTO public.online_judge_submission_details VALUES (13189, 534, 334, 'd113ddc6-b96f-4533-b0ca-fe5d609be545', 'ACCEPTED', 5, 840, '2026-08-09 05:53:37.10187+00', NULL, NULL, '-511442434
');
INSERT INTO public.online_judge_submission_details VALUES (13190, 534, 335, 'a3706dc4-0f23-4529-970e-db6fdea92eb3', 'ACCEPTED', 4, 872, '2026-08-09 05:53:37.101871+00', NULL, NULL, '-112641021
');
INSERT INTO public.online_judge_submission_details VALUES (13193, 534, 338, '55c67ece-050c-425f-8d2a-0ce97fc478a1', 'ACCEPTED', 4, 796, '2026-08-09 05:53:37.101873+00', NULL, NULL, '-685897372
');
INSERT INTO public.online_judge_submission_details VALUES (13191, 534, 336, 'a38624e2-acff-4ae7-a62d-c5031142c28c', 'ACCEPTED', 4, 856, '2026-08-09 05:53:37.101872+00', NULL, NULL, '-635336328
');
INSERT INTO public.online_judge_submission_details VALUES (13192, 534, 337, 'a77b57e0-9810-48e0-b9b4-1e70714f29b5', 'ACCEPTED', 4, 936, '2026-08-09 05:53:37.101873+00', NULL, NULL, '508540796
');
INSERT INTO public.online_judge_submission_details VALUES (11753, 512, 26, '17c049bc-ee3d-411c-8289-6bd5f8687dd0', 'WRONG_ANSWER', 24, 5152, '2026-07-30 05:08:59.698472+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11748, 512, 21, '70f7c5f8-b02c-4011-bd42-9d4a6ffeaf75', 'WRONG_ANSWER', 18, 3192, '2026-07-30 05:08:59.69846+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11749, 512, 22, '445ccf89-66bb-469c-ae7d-0287aa81bd95', 'WRONG_ANSWER', 20, 3120, '2026-07-30 05:08:59.698467+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11751, 512, 24, '7ead1687-5a0d-4333-8f0e-beb21c07a554', 'WRONG_ANSWER', 18, 3088, '2026-07-30 05:08:59.69847+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11759, 512, 32, 'fee02ae0-7c3b-4349-98a6-814a37362f20', 'WRONG_ANSWER', 19, 3128, '2026-07-30 05:08:59.698479+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11754, 512, 27, 'bbe4d022-a796-40d0-99d6-86d48434ad01', 'WRONG_ANSWER', 20, 3200, '2026-07-30 05:08:59.698473+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11758, 512, 31, '43e6bb47-d773-46ab-901f-c4a447a51791', 'WRONG_ANSWER', 17, 3168, '2026-07-30 05:08:59.698478+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11755, 512, 28, '0db78c7e-8784-4612-9340-50eef1402cc8', 'WRONG_ANSWER', 19, 3132, '2026-07-30 05:08:59.698474+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11757, 512, 30, '5a980a1f-ce62-41a1-b718-a7b67f60e686', 'WRONG_ANSWER', 19, 3128, '2026-07-30 05:08:59.698476+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11763, 512, 36, 'e822c479-9c06-441a-b230-7103d391e02d', 'WRONG_ANSWER', 18, 3156, '2026-07-30 05:08:59.698484+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11765, 512, 38, '96aa573d-c171-48b6-b94b-400c04971777', 'WRONG_ANSWER', 18, 3128, '2026-07-30 05:08:59.698486+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11761, 512, 34, 'bcf6f5fe-d8f0-44be-9255-fe540cf87c66', 'WRONG_ANSWER', 19, 3116, '2026-07-30 05:08:59.698481+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11764, 512, 37, '5f1fcb51-2a40-4c3e-95ff-fe06846c56aa', 'WRONG_ANSWER', 19, 3108, '2026-07-30 05:08:59.698485+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11767, 512, 58, '7c30a550-5ab4-4955-895d-f24018888c49', 'WRONG_ANSWER', 17, 3172, '2026-07-30 05:08:59.698488+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11768, 512, 59, 'ba52c774-565d-4c06-bfc7-e78e36e277bf', 'WRONG_ANSWER', 17, 3116, '2026-07-30 05:08:59.698489+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11766, 512, 57, '5f73f306-ccd1-4289-8673-3f796cf6dd67', 'WRONG_ANSWER', 20, 3112, '2026-07-30 05:08:59.698487+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11769, 512, 60, 'c131cba8-e6c8-4d8b-94a5-4a38c90ede38', 'WRONG_ANSWER', 17, 3196, '2026-07-30 05:08:59.69849+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11771, 512, 62, '966e21a1-8cbb-48e2-b4a1-85d8218e6a20', 'WRONG_ANSWER', 18, 3084, '2026-07-30 05:08:59.698493+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11774, 512, 65, 'a2456b3e-8889-43db-993e-af14dc0f2034', 'WRONG_ANSWER', 17, 3236, '2026-07-30 05:08:59.698496+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11773, 512, 64, '4a89006a-44c7-4279-917f-74a51be168c6', 'WRONG_ANSWER', 17, 3156, '2026-07-30 05:08:59.698495+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11772, 512, 63, '8be061e6-f886-4cbd-aa2f-0c83e14b6f1b', 'WRONG_ANSWER', 21, 3208, '2026-07-30 05:08:59.698494+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11777, 512, 68, '325a3c21-c3f0-4cdd-9421-66e93ab2e475', 'WRONG_ANSWER', 18, 3208, '2026-07-30 05:08:59.698499+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11775, 512, 66, 'a77de69a-619e-4d08-99f7-7cd997807035', 'WRONG_ANSWER', 18, 3140, '2026-07-30 05:08:59.698497+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11779, 512, 70, '63fcfd2e-80f6-4675-9566-5d95dfe6be2a', 'WRONG_ANSWER', 18, 3204, '2026-07-30 05:08:59.698501+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11783, 512, 74, '72901555-79bd-41ab-bba7-ee2b7c5f2e9d', 'WRONG_ANSWER', 17, 3268, '2026-07-30 05:08:59.698506+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11780, 512, 71, 'bdfd51f7-adcf-4b7f-bf31-09dbe05bc73f', 'WRONG_ANSWER', 18, 3140, '2026-07-30 05:08:59.698502+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11782, 512, 73, '4534ee6c-75ac-46c3-99e6-f36d0a23024f', 'WRONG_ANSWER', 21, 3164, '2026-07-30 05:08:59.698505+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11781, 512, 72, 'e1d4ab7a-fbec-42ed-8b86-377587b5f3a5', 'WRONG_ANSWER', 20, 3252, '2026-07-30 05:08:59.698504+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11784, 512, 75, 'c09441a3-c2db-42f8-99d6-a62244a5b92b', 'WRONG_ANSWER', 20, 3224, '2026-07-30 05:08:59.698507+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11785, 512, 76, '8bb73e33-58d7-41b3-8c16-a6a0c0acaf45', 'WRONG_ANSWER', 19, 3076, '2026-07-30 05:08:59.698509+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11786, 512, 77, '75e41d63-92c9-42e7-b154-1b41fc63e59d', 'WRONG_ANSWER', 17, 3244, '2026-07-30 05:08:59.69851+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11789, 512, 80, 'b8d8832d-0aad-4b7b-9ed6-8f7812998267', 'WRONG_ANSWER', 19, 3136, '2026-07-30 05:08:59.698513+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11788, 512, 79, '27fd1b38-557d-4505-9dcb-5370676ba3cf', 'WRONG_ANSWER', 19, 3188, '2026-07-30 05:08:59.698512+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11791, 512, 82, '0519b88b-ea57-46c2-b497-acd592917255', 'WRONG_ANSWER', 19, 3132, '2026-07-30 05:08:59.698515+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11792, 512, 83, '5eac1d90-da7e-443d-9451-3b9a80643d9e', 'WRONG_ANSWER', 17, 3248, '2026-07-30 05:08:59.698516+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11793, 512, 84, '3d037efe-a470-41c2-ba05-ee2c561f1338', 'WRONG_ANSWER', 21, 3200, '2026-07-30 05:08:59.698517+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11794, 512, 85, 'd60d6731-0078-4ad5-8765-57c0d47d10a4', 'WRONG_ANSWER', 19, 3152, '2026-07-30 05:08:59.698518+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11796, 512, 87, 'b0fc52be-4793-4a05-ad5b-e99ba100b34b', 'WRONG_ANSWER', 19, 3224, '2026-07-30 05:08:59.69852+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11797, 512, 88, '1fc9f29a-7a0c-4da1-bc36-d5f940f3d8e0', 'WRONG_ANSWER', 18, 3220, '2026-07-30 05:08:59.698521+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11799, 512, 90, 'f8d06428-d3cc-4e3b-9649-1441ec5c1bb2', 'WRONG_ANSWER', 23, 3132, '2026-07-30 05:08:59.698524+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11798, 512, 89, '90989e0c-5b5f-42b1-b5fd-a8e26fce368d', 'WRONG_ANSWER', 22, 3124, '2026-07-30 05:08:59.698523+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11801, 512, 92, '6ea01f28-c392-4248-9a0b-b8ab2d309341', 'WRONG_ANSWER', 21, 3152, '2026-07-30 05:08:59.698526+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11802, 512, 93, '20215f36-3881-4ce1-9fe4-972f37d96a4e', 'WRONG_ANSWER', 20, 3188, '2026-07-30 05:08:59.698527+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11803, 512, 94, 'd052b117-25ea-456d-85f3-6f2e5f215dab', 'WRONG_ANSWER', 20, 3144, '2026-07-30 05:08:59.698528+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11804, 512, 95, '1abffae5-982b-4b1d-a9d6-5724f3811dc6', 'WRONG_ANSWER', 21, 3180, '2026-07-30 05:08:59.698529+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11806, 512, 97, 'b924fba8-fe0b-43f2-9b6a-dcec71e8c5a2', 'WRONG_ANSWER', 18, 3164, '2026-07-30 05:08:59.698531+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11807, 512, 98, '31492da2-5bd5-4b64-9840-1caf00903a54', 'WRONG_ANSWER', 24, 3108, '2026-07-30 05:08:59.698532+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11808, 512, 99, 'a922c275-cce0-45b8-b2a1-ab25e87b23c0', 'WRONG_ANSWER', 19, 3076, '2026-07-30 05:08:59.698533+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11809, 512, 100, '89a7de45-50e5-4084-b2c6-34acac9f02df', 'WRONG_ANSWER', 18, 3208, '2026-07-30 05:08:59.698534+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11813, 512, 104, 'f49d5186-629a-4797-8363-46510c5429a4', 'WRONG_ANSWER', 18, 3172, '2026-07-30 05:08:59.698538+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11812, 512, 103, '8c6b72f3-0d4d-4acc-a8e8-e6eb8a2fc749', 'WRONG_ANSWER', 17, 3148, '2026-07-30 05:08:59.698537+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11811, 512, 102, '0668fc41-07ac-4f72-91b6-d6c47bc44c4c', 'WRONG_ANSWER', 19, 3136, '2026-07-30 05:08:59.698536+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11814, 512, 105, '05519c85-3533-4c32-a808-8b43522aacdb', 'WRONG_ANSWER', 18, 3208, '2026-07-30 05:08:59.698539+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11815, 512, 106, 'df7ee251-af2b-4141-9c3f-c92a849c2eba', 'WRONG_ANSWER', 19, 3132, '2026-07-30 05:08:59.69854+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11816, 512, 107, '65403bf3-5b10-4d43-b636-cc9963afc276', 'WRONG_ANSWER', 20, 3184, '2026-07-30 05:08:59.698541+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11750, 512, 23, 'b9d1a893-81ed-4266-a39f-8091fda32350', 'WRONG_ANSWER', 18, 3452, '2026-07-30 05:08:59.698468+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11752, 512, 25, '41abbb0d-a836-438a-a10d-6448c342a9df', 'WRONG_ANSWER', 20, 4188, '2026-07-30 05:08:59.698471+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11756, 512, 29, '9ab1afca-ef99-440d-ac10-e48afd90e82d', 'WRONG_ANSWER', 20, 3096, '2026-07-30 05:08:59.698475+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11760, 512, 33, '257fb31a-7705-47b5-829f-6b107e63a338', 'WRONG_ANSWER', 20, 3236, '2026-07-30 05:08:59.698481+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11762, 512, 35, 'd5e243ce-a6c1-4f30-b2e0-f5e137253fed', 'WRONG_ANSWER', 17, 3084, '2026-07-30 05:08:59.698483+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11770, 512, 61, '58add69f-c6d7-4799-83d5-be7ee02a1b58', 'WRONG_ANSWER', 18, 3172, '2026-07-30 05:08:59.698491+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11776, 512, 67, 'd772c649-b19a-4071-876b-c27fb64e2b24', 'WRONG_ANSWER', 18, 3192, '2026-07-30 05:08:59.698498+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11778, 512, 69, '66a8f31d-bc70-4509-aeef-f66a61cd0355', 'WRONG_ANSWER', 21, 3208, '2026-07-30 05:08:59.6985+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11787, 512, 78, 'd44c2d6d-a290-4f07-afe0-d5b6bbbb9636', 'WRONG_ANSWER', 18, 3192, '2026-07-30 05:08:59.698511+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11790, 512, 81, '69603671-8202-4bd8-b2b7-f72ad53df509', 'WRONG_ANSWER', 19, 3080, '2026-07-30 05:08:59.698514+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11795, 512, 86, 'b816ba19-5db2-47e5-83ce-6519e361701c', 'WRONG_ANSWER', 17, 3296, '2026-07-30 05:08:59.698519+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11800, 512, 91, 'ff7dedcb-f498-4988-8150-c29ada399a97', 'WRONG_ANSWER', 19, 3200, '2026-07-30 05:08:59.698525+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11805, 512, 96, '27550fde-5175-43ae-b7a6-edab412b8ed1', 'WRONG_ANSWER', 19, 3132, '2026-07-30 05:08:59.69853+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11810, 512, 101, 'c445e634-3027-4e14-a907-00744190b402', 'WRONG_ANSWER', 23, 3108, '2026-07-30 05:08:59.698535+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11818, 512, 109, '7c289abb-c015-460e-ac09-4e442b20fd7c', 'WRONG_ANSWER', 19, 3104, '2026-07-30 05:08:59.698543+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11817, 512, 108, '2717ceda-3c18-4b42-bdce-9041c6acdccb', 'WRONG_ANSWER', 21, 3080, '2026-07-30 05:08:59.698542+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11819, 512, 110, '37237b20-5c37-4043-84a5-920cab04461d', 'WRONG_ANSWER', 20, 3120, '2026-07-30 05:08:59.698544+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11820, 512, 111, 'b259e1da-a75e-4186-9c4e-8ada3f76f8ce', 'WRONG_ANSWER', 18, 3164, '2026-07-30 05:08:59.698545+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11821, 512, 112, '3986fbaa-0010-4360-9929-540fd94232be', 'WRONG_ANSWER', 22, 3168, '2026-07-30 05:08:59.698546+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11822, 512, 113, '41043a06-8929-4705-8ee3-a4e84cff45e3', 'WRONG_ANSWER', 21, 3104, '2026-07-30 05:08:59.698547+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11823, 512, 114, 'a105d89b-7743-42b7-a32b-5d23d5e8e57f', 'WRONG_ANSWER', 20, 3096, '2026-07-30 05:08:59.698548+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11824, 512, 115, 'b391b898-d4b6-42aa-9795-d69011fdb2b5', 'WRONG_ANSWER', 18, 3132, '2026-07-30 05:08:59.698549+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11826, 512, 117, '29288740-789a-4b2c-bc55-476c5a2af73f', 'WRONG_ANSWER', 19, 3276, '2026-07-30 05:08:59.698551+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11827, 512, 118, '14a10c32-9196-4fe9-8e1b-bc36a131c6f1', 'WRONG_ANSWER', 18, 3184, '2026-07-30 05:08:59.698552+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11825, 512, 116, '43bd5167-4010-4290-845b-03c3f2d63bdd', 'WRONG_ANSWER', 17, 3228, '2026-07-30 05:08:59.69855+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11828, 512, 119, '24c68e14-5865-4efd-8030-8b2d4e5e7bb8', 'WRONG_ANSWER', 21, 3196, '2026-07-30 05:08:59.698554+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11830, 512, 121, '45d77cf5-4e8c-40e8-ae7d-65421fd11aa1', 'WRONG_ANSWER', 17, 3140, '2026-07-30 05:08:59.698556+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11831, 512, 122, '3497cf0a-4012-45d3-b3df-53d61c023313', 'WRONG_ANSWER', 18, 3208, '2026-07-30 05:08:59.698557+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11829, 512, 120, '4711250d-c9ae-4f5e-a8a5-326a8b34f227', 'WRONG_ANSWER', 21, 3124, '2026-07-30 05:08:59.698555+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11833, 512, 124, '9b12d309-dc9c-4461-adbf-84606999e447', 'WRONG_ANSWER', 18, 3132, '2026-07-30 05:08:59.698559+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11832, 512, 123, 'be6e352e-681b-42d7-a04d-9efff1623072', 'WRONG_ANSWER', 18, 3204, '2026-07-30 05:08:59.698558+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11834, 512, 125, '615e6f1a-85e6-464e-9615-721e40ff6a40', 'WRONG_ANSWER', 17, 3168, '2026-07-30 05:08:59.69856+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11837, 512, 128, 'e4f4a8e9-6901-41b0-b577-3992a902248c', 'WRONG_ANSWER', 19, 3116, '2026-07-30 05:08:59.698563+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11835, 512, 126, '29c45af3-0ab4-4d2e-b552-2ae994c9c6a9', 'WRONG_ANSWER', 21, 3188, '2026-07-30 05:08:59.698561+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11836, 512, 127, '2f690291-58d3-453f-b6e5-12067d016746', 'WRONG_ANSWER', 18, 3196, '2026-07-30 05:08:59.698562+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11839, 512, 130, 'e56ef37b-7908-459e-a4fd-e50d58bb3c66', 'WRONG_ANSWER', 18, 3140, '2026-07-30 05:08:59.698571+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11838, 512, 129, '2adf7188-961d-4a66-bf28-bce2af0ce6c4', 'WRONG_ANSWER', 17, 3280, '2026-07-30 05:08:59.698564+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11840, 512, 131, '7959516b-df40-4a59-b8eb-48603ed7e7f8', 'WRONG_ANSWER', 17, 3192, '2026-07-30 05:08:59.698573+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11841, 512, 132, '76bb084d-f976-4de3-9afc-fc2b71309038', 'WRONG_ANSWER', 19, 3180, '2026-07-30 05:08:59.698574+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11842, 512, 133, '01a69e27-3fd9-42a9-bf06-06b246ee96d3', 'WRONG_ANSWER', 18, 3164, '2026-07-30 05:08:59.698575+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11843, 512, 134, '0df1cbcb-fc5f-4024-b477-82b7306dfc72', 'WRONG_ANSWER', 17, 3292, '2026-07-30 05:08:59.698576+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11844, 512, 135, '73a3272c-b906-4919-b39a-83956b615888', 'WRONG_ANSWER', 18, 3212, '2026-07-30 05:08:59.698577+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11845, 512, 136, 'c8fa216f-968b-42cb-adc1-00b6bdc0a928', 'WRONG_ANSWER', 17, 3216, '2026-07-30 05:08:59.698834+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11846, 512, 137, '622593d3-5844-42b6-80b8-5c5eb6ad39bf', 'WRONG_ANSWER', 17, 3180, '2026-07-30 05:08:59.699818+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (11847, 512, 138, 'd934dd5d-8597-4450-9c13-9ddcd61127ac', 'WRONG_ANSWER', 17, 3136, '2026-07-30 05:08:59.699835+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (13198, 535, 403, 'aaa8972e-2ba5-490d-b6dd-13a89ac57524', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720937+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (13199, 535, 404, '9b3cbfdd-5809-447b-90f8-f526cb22b365', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720937+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (13197, 535, 402, 'cb43a853-f3bb-4795-9c89-fc702245c08d', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720936+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (13203, 535, 408, '1a9653ca-f0ab-4579-9115-d6cb34587448', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720944+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (11849, 513, 6, '54eedd9d-b65e-4086-9f85-0ce49836f901', 'ACCEPTED', 119, 30900, '2026-07-31 05:33:14.931985+00', NULL, NULL, 'NO
');
INSERT INTO public.online_judge_submission_details VALUES (11848, 513, 5, 'e8e9af08-6659-4dfc-8d95-bbd28c6599f3', 'ACCEPTED', 112, 24796, '2026-07-31 05:33:14.931968+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (11860, 515, 21, 'cb78e1a5-c4e0-4fbf-b828-9025eb20df4b', 'ACCEPTED', 5, 1940, '2026-08-03 04:12:21.102573+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11862, 515, 23, '0bb744f7-db3d-4264-a4fd-79aad8f8dc7b', 'ACCEPTED', 4, 9756, '2026-08-03 04:12:21.102604+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11864, 515, 25, 'd142eb3b-c1c1-409f-bee0-074c9e872cc4', 'ACCEPTED', 4, 1892, '2026-08-03 04:12:21.102624+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (11861, 515, 22, 'c45ed8ef-549d-4846-85e0-1401bdb73ab6', 'ACCEPTED', 4, 3340, '2026-08-03 04:12:21.102598+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (11863, 515, 24, '556c0677-5d26-4330-9c1b-329093641bab', 'ACCEPTED', 4, 1060, '2026-08-03 04:12:21.102619+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11865, 515, 26, '2e33a539-35bb-439f-9e09-1c388c479b7e', 'ACCEPTED', 4, 1000, '2026-08-03 04:12:21.102627+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (11868, 515, 29, '4f8730a4-af0b-453a-98b9-cba8ff28b93d', 'ACCEPTED', 4, 1416, '2026-08-03 04:12:21.102637+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (11870, 515, 31, '2ac160a2-d7d7-406d-9094-3255db3f0fc7', 'ACCEPTED', 4, 2160, '2026-08-03 04:12:21.102643+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (11866, 515, 27, '720e1550-532c-4af5-9d05-2a05a9f2044c', 'ACCEPTED', 4, 1728, '2026-08-03 04:12:21.10263+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11871, 515, 32, 'e2ff7470-d408-4aef-b3ff-0520c48f4295', 'ACCEPTED', 4, 1336, '2026-08-03 04:12:21.102647+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11867, 515, 28, 'ba7bb5dd-b74f-4c8a-bbd7-f6d0e0df2695', 'ACCEPTED', 4, 1016, '2026-08-03 04:12:21.102634+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (11874, 515, 35, '8c284a66-4ad3-4d27-9a8d-e21e15752f3b', 'ACCEPTED', 4, 1820, '2026-08-03 04:12:21.102669+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (11875, 515, 36, '1d37131b-3572-468c-81c8-7463c2249cba', 'ACCEPTED', 4, 868, '2026-08-03 04:12:21.102672+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (11872, 515, 33, '5e1c4e53-3ec1-450a-8a46-44f59808919e', 'ACCEPTED', 4, 860, '2026-08-03 04:12:21.102662+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11876, 515, 37, '85924fb9-1965-46a2-bf95-3a71d584b00d', 'ACCEPTED', 4, 848, '2026-08-03 04:12:21.102675+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11877, 515, 38, 'dd74c3d2-6b47-40db-90cf-c24868f6be49', 'ACCEPTED', 4, 864, '2026-08-03 04:12:21.102678+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (11879, 515, 58, '0d6ae6b0-5992-4da0-8f6f-600302829289', 'ACCEPTED', 4, 804, '2026-08-03 04:12:21.102685+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11881, 515, 60, 'cec85cd3-cf78-42ba-9dc8-cb147b1ec7cb', 'ACCEPTED', 4, 888, '2026-08-03 04:12:21.102691+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (11880, 515, 59, '36917579-5b3e-44d1-b1c2-aac2cf347c4e', 'ACCEPTED', 5, 804, '2026-08-03 04:12:21.102688+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (11883, 515, 62, '95f765a3-1b6f-4ec5-9ebb-0208f23dbef5', 'ACCEPTED', 5, 808, '2026-08-03 04:12:21.102698+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (11882, 515, 61, '9388981d-c4cb-4067-a2a9-91972c18d57f', 'ACCEPTED', 4, 812, '2026-08-03 04:12:21.102695+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (11886, 515, 65, 'f0e813e8-3b6c-488d-94df-0afcdf389c64', 'ACCEPTED', 6, 804, '2026-08-03 04:12:21.102707+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11884, 515, 63, '4797b88b-e41e-4b82-b5d0-373a3b4af73e', 'ACCEPTED', 5, 800, '2026-08-03 04:12:21.102701+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (11887, 515, 66, '0313819c-48ea-4a55-bae3-bc60387fa71f', 'ACCEPTED', 5, 804, '2026-08-03 04:12:21.10271+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (11889, 515, 68, '68dc6b5a-1afb-4c28-821e-98a805838553', 'ACCEPTED', 4, 848, '2026-08-03 04:12:21.102716+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (11888, 515, 67, 'd4eedc6d-afb1-432d-8152-b50033dd299a', 'ACCEPTED', 5, 852, '2026-08-03 04:12:21.102713+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (11890, 515, 69, '99ccf109-426b-440e-89ab-4142db71a268', 'ACCEPTED', 4, 796, '2026-08-03 04:12:21.102719+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11891, 515, 70, '6d4d896a-ec93-4ebb-9ea2-bab86b3d6a7e', 'ACCEPTED', 5, 876, '2026-08-03 04:12:21.102722+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11893, 515, 72, '84c4556e-19b6-4796-91ab-9ed3f4ee4271', 'ACCEPTED', 4, 856, '2026-08-03 04:12:21.102729+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11894, 515, 73, '5d68911d-cd36-43ec-9ecc-cbdca887c5ed', 'ACCEPTED', 5, 844, '2026-08-03 04:12:21.102732+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (11895, 515, 74, 'e7b92d4d-0f93-49ca-b133-9008ac5a8c4a', 'ACCEPTED', 5, 856, '2026-08-03 04:12:21.102735+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11896, 515, 75, 'dd11b885-bd8a-43ab-93cf-232a7c67513f', 'ACCEPTED', 5, 864, '2026-08-03 04:12:21.102738+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (11897, 515, 76, 'f10967d3-6f4a-478d-acc8-06e7e4940fff', 'ACCEPTED', 5, 912, '2026-08-03 04:12:21.102741+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (11898, 515, 77, '5d327630-e383-4c8e-9343-572041c9b3ec', 'ACCEPTED', 5, 852, '2026-08-03 04:12:21.102744+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (11899, 515, 78, '0864e370-f761-4a97-8296-6d6d19190d28', 'ACCEPTED', 5, 844, '2026-08-03 04:12:21.102747+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11901, 515, 80, '7b2cf792-dc14-44a9-9fa3-2896b2dd6fc4', 'ACCEPTED', 6, 892, '2026-08-03 04:12:21.102753+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (11902, 515, 81, '8a69e780-8bfd-4958-9532-9237fdc7496f', 'ACCEPTED', 4, 796, '2026-08-03 04:12:21.102756+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (11903, 515, 82, '7873f094-e784-4410-b901-a502f9a795c1', 'ACCEPTED', 4, 924, '2026-08-03 04:12:21.102759+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (11905, 515, 84, 'fcfdb0f6-0c70-41d4-8190-de7855b4d036', 'ACCEPTED', 5, 848, '2026-08-03 04:12:21.102765+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (11904, 515, 83, '39084f07-516e-4ad9-a92d-fab00ab0cdca', 'ACCEPTED', 6, 840, '2026-08-03 04:12:21.102762+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (11907, 515, 86, '37026c70-c673-4c90-896b-c5371da04863', 'ACCEPTED', 4, 884, '2026-08-03 04:12:21.102773+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (11909, 515, 88, '8bdade64-a38f-4b92-9e27-a75a4a7aac54', 'ACCEPTED', 5, 792, '2026-08-03 04:12:21.102779+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (11908, 515, 87, '426e0f0c-1a84-49b9-ab5f-d97b41e07be3', 'ACCEPTED', 5, 804, '2026-08-03 04:12:21.102776+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (11910, 515, 89, '17dc687c-72c1-4c81-90a1-85682b076ce4', 'ACCEPTED', 5, 908, '2026-08-03 04:12:21.102782+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (11911, 515, 90, 'ea52ee6f-da88-4739-bba2-68888d526a54', 'ACCEPTED', 5, 796, '2026-08-03 04:12:21.102786+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (11913, 515, 92, 'c2e507b6-8dbb-4d24-83a8-f650b69188bb', 'ACCEPTED', 5, 844, '2026-08-03 04:12:21.102791+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (11914, 515, 93, '691dd57b-8a08-4007-a5b8-79ff04b96129', 'ACCEPTED', 5, 884, '2026-08-03 04:12:21.102795+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (11915, 515, 94, 'f588560f-925f-4373-95e4-e2b1171dd1ec', 'ACCEPTED', 5, 840, '2026-08-03 04:12:21.102798+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (11917, 515, 96, '2c192469-5663-4abf-b347-6edd86a10c68', 'ACCEPTED', 4, 800, '2026-08-03 04:12:21.102812+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (11918, 515, 97, 'e5e98e4b-aa2d-407d-b016-f75fe3b8bb2f', 'ACCEPTED', 4, 864, '2026-08-03 04:12:21.102816+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (11919, 515, 98, '99835444-e00c-4e7f-a3bf-c7f491319f66', 'ACCEPTED', 5, 784, '2026-08-03 04:12:21.10282+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (11920, 515, 99, '19b006ce-1482-43d8-b793-9bb5da215798', 'ACCEPTED', 4, 796, '2026-08-03 04:12:21.102823+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (11921, 515, 100, '017a1453-119d-4d46-8dd4-23969ae6148b', 'ACCEPTED', 4, 876, '2026-08-03 04:12:21.102826+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (11923, 515, 102, '08cc8681-9af5-4a9a-b69f-24af3ca54e9d', 'ACCEPTED', 4, 796, '2026-08-03 04:12:21.102831+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (11924, 515, 103, '2d94ac12-ccf6-4913-8c7b-50033cdd0fd8', 'ACCEPTED', 6, 792, '2026-08-03 04:12:21.102835+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (11925, 515, 104, 'f8866ed3-e796-44e3-ad49-fe76a686a792', 'ACCEPTED', 4, 868, '2026-08-03 04:12:21.102837+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (11851, 514, 420, 'd6dd2f57-66a9-48f2-834a-dfd1416e2301', 'ACCEPTED', 5, 816, '2026-07-31 15:01:29.483641+00', NULL, NULL, '2
');
INSERT INTO public.online_judge_submission_details VALUES (11853, 514, 422, '9ca58aa6-99d3-4435-a322-a3510dd8efee', 'ACCEPTED', 5, 892, '2026-07-31 15:01:29.483649+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (11854, 514, 423, 'da6cdd15-46f4-4def-a711-7c6a60c2d192', 'ACCEPTED', 4, 912, '2026-07-31 15:01:29.48365+00', NULL, NULL, '8
');
INSERT INTO public.online_judge_submission_details VALUES (11852, 514, 421, '450990dc-07cb-429a-8713-d7ebc2fd080e', 'ACCEPTED', 5, 908, '2026-07-31 15:01:29.483643+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (11850, 514, 419, '929d0221-828a-4117-bb94-2cdd980c823b', 'ACCEPTED', 5, 900, '2026-07-31 15:01:29.483626+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (11855, 514, 424, '553e530a-c379-4ed2-be37-c245568ce33f', 'ACCEPTED', 4, 808, '2026-07-31 15:01:29.48365+00', NULL, NULL, '13
');
INSERT INTO public.online_judge_submission_details VALUES (11856, 514, 425, 'b39d9ab9-a79f-4679-9a1c-69b23aec636f', 'ACCEPTED', 6, 792, '2026-07-31 15:01:29.483651+00', NULL, NULL, '89
');
INSERT INTO public.online_judge_submission_details VALUES (11857, 514, 426, '9bae76da-8a4e-40e3-80f2-86da7a424bee', 'ACCEPTED', 4, 888, '2026-07-31 15:01:29.483651+00', NULL, NULL, '987
');
INSERT INTO public.online_judge_submission_details VALUES (11858, 514, 427, 'c3332663-5b0e-4079-b61a-9cd9d747c7a3', 'ACCEPTED', 4, 848, '2026-07-31 15:01:29.483652+00', NULL, NULL, '10946
');
INSERT INTO public.online_judge_submission_details VALUES (11859, 514, 428, '509cd746-da24-4206-8256-d977c821e649', 'ACCEPTED', 4, 888, '2026-07-31 15:01:29.483653+00', NULL, NULL, '1346269
');
INSERT INTO public.online_judge_submission_details VALUES (11869, 515, 30, 'd71f4f0d-8de2-49ae-a494-038f08210d63', 'ACCEPTED', 4, 7104, '2026-08-03 04:12:21.10264+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11873, 515, 34, 'd1aad9b1-2fc8-40f8-9ef1-a0424c2e8cbf', 'ACCEPTED', 4, 848, '2026-08-03 04:12:21.102666+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (11878, 515, 57, '11ada2f3-4210-45d8-98c2-67b913fe3ac9', 'ACCEPTED', 4, 928, '2026-08-03 04:12:21.102682+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (11885, 515, 64, 'b72a47b0-26ac-497b-addf-cb9d799a631e', 'ACCEPTED', 6, 796, '2026-08-03 04:12:21.102704+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (11892, 515, 71, '64dcb150-d144-48a9-8651-5957508dc6c6', 'ACCEPTED', 4, 808, '2026-08-03 04:12:21.102725+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11900, 515, 79, '1708876e-175d-4c81-9622-210dafcfc1ec', 'ACCEPTED', 5, 892, '2026-08-03 04:12:21.10275+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11906, 515, 85, '9509dbbe-826b-4dc0-b648-6d2d2b631e6e', 'ACCEPTED', 4, 880, '2026-08-03 04:12:21.10277+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (11912, 515, 91, '94b17100-fb64-4964-9a6b-9284018fa0a3', 'ACCEPTED', 5, 796, '2026-08-03 04:12:21.102789+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (11916, 515, 95, 'ad8cb76f-1401-420a-a992-2c27c047e1d3', 'ACCEPTED', 4, 812, '2026-08-03 04:12:21.1028+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (11922, 515, 101, '24940f78-21e3-412d-be29-172f96062b37', 'ACCEPTED', 5, 852, '2026-08-03 04:12:21.102829+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (11926, 515, 105, 'f9f6eda2-ae3c-42bc-9d0d-5c259b5f55fb', 'ACCEPTED', 5, 780, '2026-08-03 04:12:21.10284+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (11927, 515, 106, '7113deec-a983-4e8d-a408-fdb7b8c44c9c', 'ACCEPTED', 4, 816, '2026-08-03 04:12:21.102844+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (11928, 515, 107, 'aab8afa1-87f8-4f46-9b42-ab5996dba1d2', 'ACCEPTED', 4, 864, '2026-08-03 04:12:21.102847+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (11929, 515, 108, '99833b4b-48d5-45d0-9aa8-8cb259fb7745', 'ACCEPTED', 4, 840, '2026-08-03 04:12:21.10285+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11930, 515, 109, '9b10fa44-8ef4-4ae1-9aab-b6d00afe1edd', 'ACCEPTED', 4, 892, '2026-08-03 04:12:21.102853+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (11931, 515, 110, '1b8ed8a7-0fff-4209-9730-6c94f9698b71', 'ACCEPTED', 4, 868, '2026-08-03 04:12:21.102856+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (11932, 515, 111, '247c43f9-d5b6-455c-8c21-4abdf39b32fe', 'ACCEPTED', 4, 896, '2026-08-03 04:12:21.102859+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (11933, 515, 112, 'da2d9977-59c8-4dd7-b269-b121834ea875', 'ACCEPTED', 5, 792, '2026-08-03 04:12:21.102862+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (11934, 515, 113, '935fa3dc-2f48-44b5-b947-d2c722f3d509', 'ACCEPTED', 4, 804, '2026-08-03 04:12:21.102865+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11936, 515, 115, 'ad309b08-f9db-4125-9dd9-330811753d65', 'ACCEPTED', 4, 840, '2026-08-03 04:12:21.102871+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (11935, 515, 114, '76cac2d9-10e2-4daa-b3e3-711c81483640', 'ACCEPTED', 4, 792, '2026-08-03 04:12:21.102868+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (11937, 515, 116, 'e364aa5e-1640-4c93-91f8-63df6c5d9ad7', 'ACCEPTED', 6, 792, '2026-08-03 04:12:21.102874+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (11938, 515, 117, '8367ff14-27e3-4c3d-ad77-9764b98cbea3', 'ACCEPTED', 5, 816, '2026-08-03 04:12:21.102878+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (11939, 515, 118, '67576b21-d56c-4662-992b-fdc7d516b4a7', 'ACCEPTED', 4, 860, '2026-08-03 04:12:21.102881+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (11940, 515, 119, 'f32cd3f2-f38d-44f1-8514-db808f121cb9', 'ACCEPTED', 4, 888, '2026-08-03 04:12:21.102884+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (11942, 515, 121, '05d58503-59d3-4f1a-8a04-e75f2be21fda', 'ACCEPTED', 4, 812, '2026-08-03 04:12:21.10289+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (11941, 515, 120, 'cc6db768-ff43-4ad0-9151-5d3dce80b577', 'ACCEPTED', 4, 852, '2026-08-03 04:12:21.102887+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (11943, 515, 122, '34bc3779-52e5-4662-9003-65b4013f0d4c', 'ACCEPTED', 5, 904, '2026-08-03 04:12:21.102893+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (11944, 515, 123, '6c5b890f-95c3-496b-9199-e4570ec7212c', 'ACCEPTED', 4, 840, '2026-08-03 04:12:21.102896+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (11945, 515, 124, 'a2492fe9-04f2-4cdc-9219-8c71e3670851', 'ACCEPTED', 4, 852, '2026-08-03 04:12:21.102899+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (11946, 515, 125, '2f96fab9-1228-4d33-8618-ddae669e841a', 'ACCEPTED', 5, 852, '2026-08-03 04:12:21.102902+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (11948, 515, 127, '06db276a-7dc4-47f3-a20d-a332bd83171b', 'ACCEPTED', 4, 792, '2026-08-03 04:12:21.102909+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11947, 515, 126, '093f4f33-cca2-4800-94b7-bb1d4d6b109d', 'ACCEPTED', 6, 884, '2026-08-03 04:12:21.102905+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (11949, 515, 128, '09f71148-ace6-41b5-9322-9e49c0e862c2', 'ACCEPTED', 5, 828, '2026-08-03 04:12:21.102912+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (11950, 515, 129, '73177741-cc94-4b09-a539-15bc4f0132fe', 'ACCEPTED', 5, 844, '2026-08-03 04:12:21.102916+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (11952, 515, 131, 'd2a5f756-40c8-47ae-a30d-ccc949c4d598', 'ACCEPTED', 4, 792, '2026-08-03 04:12:21.102923+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (11951, 515, 130, 'cdb7e4a8-0e87-4d6c-b1b5-dbce4c83e8e0', 'ACCEPTED', 5, 820, '2026-08-03 04:12:21.10292+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (11953, 515, 132, '720bce22-2b74-4f05-93cd-a4526232c079', 'ACCEPTED', 5, 856, '2026-08-03 04:12:21.102927+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (11954, 515, 133, 'e009e113-baba-4a15-b706-a4497d56c65b', 'ACCEPTED', 4, 792, '2026-08-03 04:12:21.10293+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (11955, 515, 134, '6dfc3f02-02ab-4041-89ac-993ddbf5e750', 'ACCEPTED', 4, 840, '2026-08-03 04:12:21.102933+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (11956, 515, 135, '7c1611f9-ce3d-4883-9a6b-71424950b60f', 'ACCEPTED', 4, 840, '2026-08-03 04:12:21.102936+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11958, 515, 137, '16116f31-8b91-4de3-9e29-6ea37c1c5d86', 'ACCEPTED', 5, 896, '2026-08-03 04:12:21.102943+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (11957, 515, 136, 'bf737e90-bbeb-4fab-b506-9be5e6729505', 'ACCEPTED', 5, 932, '2026-08-03 04:12:21.10294+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (11959, 515, 138, 'b5388a27-ebb8-4f1c-810a-b6d704ac8209', 'ACCEPTED', 4, 836, '2026-08-03 04:12:21.102946+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (13196, 535, 401, 'e82e7815-9372-42d1-8ac9-d4f2becedb84', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720935+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (13195, 535, 400, 'f840559e-b871-438b-9b33-fea58cabceb4', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720934+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (11962, 516, 23, 'c7cdd6c2-edaf-4604-b27b-1952dfd13bb7', 'ACCEPTED', 5, 2128, '2026-08-03 11:34:26.726821+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11960, 516, 21, 'a28fa01c-e940-422f-ae48-045488644cd7', 'ACCEPTED', 4, 956, '2026-08-03 11:34:26.726812+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11963, 516, 24, 'cb411a13-5842-4e6e-868f-0a24e45349fa', 'ACCEPTED', 4, 968, '2026-08-03 11:34:26.726823+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11964, 516, 25, 'fdaa218e-15fa-4904-bb39-c37e13ef34bd', 'ACCEPTED', 5, 1104, '2026-08-03 11:34:26.726825+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (11967, 516, 28, '8d2c150c-5500-4de2-b295-08c95cc8d16d', 'ACCEPTED', 4, 888, '2026-08-03 11:34:26.726829+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (11969, 516, 30, 'd7938e6c-6dce-429e-964a-c1674d9a55a2', 'ACCEPTED', 4, 1400, '2026-08-03 11:34:26.726832+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11968, 516, 29, 'f02422d9-909b-4e66-9166-1c87a7c2a7ac', 'ACCEPTED', 4, 884, '2026-08-03 11:34:26.726831+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (11966, 516, 27, 'aa5f9302-4efd-4d5f-b003-9a4cb0d028e8', 'ACCEPTED', 4, 884, '2026-08-03 11:34:26.726828+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11971, 516, 32, '61436e7f-987f-48b1-8c6f-4cf85976c720', 'ACCEPTED', 5, 876, '2026-08-03 11:34:26.726835+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11976, 516, 37, 'd6141a4b-885b-4d2b-bec8-fad6669da7e3', 'ACCEPTED', 4, 852, '2026-08-03 11:34:26.726842+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (11972, 516, 33, '9af85ec8-3c60-473f-b20a-cdffbd09876a', 'ACCEPTED', 4, 796, '2026-08-03 11:34:26.726837+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11973, 516, 34, '5cbfa89a-f1c7-46f5-8354-86ecb81cd538', 'ACCEPTED', 5, 844, '2026-08-03 11:34:26.726838+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (11977, 516, 38, '3e384d61-a74c-4551-9671-549c8782ee7c', 'ACCEPTED', 4, 928, '2026-08-03 11:34:26.726844+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (11975, 516, 36, '65374159-609b-459d-8db5-ea88eeba387f', 'ACCEPTED', 4, 904, '2026-08-03 11:34:26.726841+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (11979, 516, 58, 'e510d2ae-2b23-477b-82c0-3e9e08c5bb49', 'ACCEPTED', 6, 2904, '2026-08-03 11:34:26.726847+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (11980, 516, 59, 'd57e1f15-10db-49df-b723-e2cd7f8cbf7e', 'ACCEPTED', 5, 2492, '2026-08-03 11:34:26.726849+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (11981, 516, 60, '4c8df5dc-dca0-41b3-b818-36e41f09674e', 'ACCEPTED', 5, 956, '2026-08-03 11:34:26.72685+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (11978, 516, 57, '82f9e1dc-5d7e-444a-a1d3-1feb58813e54', 'ACCEPTED', 6, 2260, '2026-08-03 11:34:26.726845+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (11982, 516, 61, 'e9dd403c-2b1d-4a13-9c40-ad95a3cb58d1', 'ACCEPTED', 4, 1208, '2026-08-03 11:34:26.726851+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (11985, 516, 64, 'c6ef8a4b-cb66-4c69-a113-f7e7bbd8bbcc', 'ACCEPTED', 4, 796, '2026-08-03 11:34:26.726855+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (11984, 516, 63, '7675bfaf-059e-4a45-b240-eb1bff3a3630', 'ACCEPTED', 4, 2996, '2026-08-03 11:34:26.726854+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (11986, 516, 65, 'a345f8f8-a384-48e0-b48d-45b0aa6c0b12', 'ACCEPTED', 4, 880, '2026-08-03 11:34:26.726867+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11987, 516, 66, '3d330bfd-bc7d-4691-9b3e-0e6164d96d55', 'ACCEPTED', 4, 848, '2026-08-03 11:34:26.726882+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (11988, 516, 67, '59d82c61-e380-4571-9d8c-5c77571ded64', 'ACCEPTED', 5, 808, '2026-08-03 11:34:26.726884+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (11993, 516, 72, '054f7cec-b688-4a2f-8ea0-67bce5074cb0', 'ACCEPTED', 5, 860, '2026-08-03 11:34:26.726892+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11991, 516, 70, '738d985a-3a61-41a9-bd50-5eb608c847b8', 'ACCEPTED', 5, 792, '2026-08-03 11:34:26.726889+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11992, 516, 71, '150e754c-70fa-4871-9989-10c2865939b0', 'ACCEPTED', 4, 848, '2026-08-03 11:34:26.72689+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11990, 516, 69, 'f0f58ff9-ee48-4ce0-b1ae-187020abf2bc', 'ACCEPTED', 4, 880, '2026-08-03 11:34:26.726887+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11994, 516, 73, '436679d9-012d-42a2-b23e-6d6d32ebd7df', 'ACCEPTED', 4, 880, '2026-08-03 11:34:26.726893+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (11995, 516, 74, '2af7e8b2-c42b-41dc-8aaa-8e2a5e77709e', 'ACCEPTED', 4, 792, '2026-08-03 11:34:26.726894+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11999, 516, 78, 'f813cd8e-9742-43d8-895d-76890dbd9295', 'ACCEPTED', 4, 804, '2026-08-03 11:34:26.726902+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11997, 516, 76, '6e9e54fb-66e1-46f6-b8bb-02de88e27271', 'ACCEPTED', 4, 792, '2026-08-03 11:34:26.726899+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (12000, 516, 79, 'a6c8462b-c22d-412f-a93a-799f67289776', 'ACCEPTED', 4, 832, '2026-08-03 11:34:26.726903+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11998, 516, 77, '7c067f21-458f-4dd4-ba28-d4e68b7f04db', 'ACCEPTED', 4, 804, '2026-08-03 11:34:26.7269+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (12001, 516, 80, 'cec92edf-f436-47a2-aab1-d0d86ad4ee91', 'ACCEPTED', 5, 800, '2026-08-03 11:34:26.726905+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (12003, 516, 82, 'a41d1816-a243-4253-b34a-ce9851b1b1d3', 'ACCEPTED', 4, 792, '2026-08-03 11:34:26.726908+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (12005, 516, 84, '160a29de-5a34-476f-91aa-714bd22d034d', 'ACCEPTED', 4, 876, '2026-08-03 11:34:26.72691+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (12006, 516, 85, '21e45589-f4c6-4096-b1d2-18d2c80192e4', 'ACCEPTED', 5, 904, '2026-08-03 11:34:26.726912+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (12004, 516, 83, 'b14799f2-d67a-40ee-8aed-48cd193d3aa4', 'ACCEPTED', 4, 896, '2026-08-03 11:34:26.726909+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (12008, 516, 87, '54aa6e88-2795-434b-894f-4062958dbb68', 'ACCEPTED', 5, 824, '2026-08-03 11:34:26.726915+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (12009, 516, 88, '1ac35711-eb2c-4ebd-800d-bb68d3f1e7d4', 'ACCEPTED', 5, 800, '2026-08-03 11:34:26.726916+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (12010, 516, 89, 'f7fb2f76-cfaa-4fdb-bdb8-8ef240e4870d', 'ACCEPTED', 5, 832, '2026-08-03 11:34:26.726917+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (12012, 516, 91, 'a728f81e-37c6-4d0c-b634-48e8e6e2b24f', 'ACCEPTED', 4, 888, '2026-08-03 11:34:26.726921+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (12011, 516, 90, '386be573-3712-42a2-8faf-4d93c7286ac1', 'ACCEPTED', 4, 860, '2026-08-03 11:34:26.726919+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (12014, 516, 93, 'a456bf80-aeb7-4801-9a0f-ee5c02b826f4', 'ACCEPTED', 5, 792, '2026-08-03 11:34:26.726926+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (12015, 516, 94, '2cacd1b5-fc86-4505-90d4-6a677a43b025', 'ACCEPTED', 5, 852, '2026-08-03 11:34:26.726927+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (12016, 516, 95, 'b02e9ecc-586a-477d-a920-36bd5e9ec1a8', 'ACCEPTED', 4, 888, '2026-08-03 11:34:26.726928+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (12018, 516, 97, 'ff425398-e409-4c0d-9365-ff7b9db194bc', 'ACCEPTED', 5, 796, '2026-08-03 11:34:26.726931+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (12019, 516, 98, '089ce486-2db3-404b-b96d-2fe65cd363ae', 'ACCEPTED', 5, 792, '2026-08-03 11:34:26.726933+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (12020, 516, 99, '9afdf736-cd84-46d0-9ce7-e3c47c7fc01b', 'ACCEPTED', 5, 876, '2026-08-03 11:34:26.726934+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (12023, 516, 102, '0c1a23da-ad82-4e65-97f7-eecb39eb1925', 'ACCEPTED', 5, 880, '2026-08-03 11:34:26.726938+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (12021, 516, 100, '4bc8490a-c235-45d1-82b3-9349187bc070', 'ACCEPTED', 4, 796, '2026-08-03 11:34:26.726935+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (12022, 516, 101, '179c216e-8da0-4000-8d36-97005f0248ce', 'ACCEPTED', 5, 856, '2026-08-03 11:34:26.726937+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (12026, 516, 105, '45507963-c9c5-4d55-b0cf-3facb752b69f', 'ACCEPTED', 4, 796, '2026-08-03 11:34:26.726951+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (12025, 516, 104, '89c3c66d-c342-4814-b833-43269ee7b240', 'ACCEPTED', 6, 796, '2026-08-03 11:34:26.726948+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (12027, 516, 106, 'f3edf520-75b7-4cee-8400-2b3fa31e6bc2', 'ACCEPTED', 4, 864, '2026-08-03 11:34:26.726953+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (12028, 516, 107, '1bd4adb3-98fd-46ff-abe6-1719cc473d45', 'ACCEPTED', 5, 808, '2026-08-03 11:34:26.726954+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (12029, 516, 108, '74a017b4-7a7f-4016-a96e-26d8bba1fced', 'ACCEPTED', 4, 808, '2026-08-03 11:34:26.726956+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11965, 516, 26, '9a3263d2-0003-4810-bb71-4095cda1a81d', 'ACCEPTED', 5, 1136, '2026-08-03 11:34:26.726826+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (11961, 516, 22, 'caa70007-2392-473f-a434-a8acc24270a9', 'ACCEPTED', 4, 16364, '2026-08-03 11:34:26.72682+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (11970, 516, 31, 'fab4ef6f-a599-44ea-ba7c-5c8649e2f884', 'ACCEPTED', 4, 880, '2026-08-03 11:34:26.726833+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (11974, 516, 35, '3db6db95-4e50-447e-9a73-b89f0e723e0b', 'ACCEPTED', 4, 812, '2026-08-03 11:34:26.726839+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (11989, 516, 68, '7acee46f-13b2-4825-94dd-856a8866a12d', 'ACCEPTED', 5, 860, '2026-08-03 11:34:26.726886+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (11996, 516, 75, 'b2e1ddcc-031e-46d4-b7c7-d7e6fd41f6f4', 'ACCEPTED', 5, 864, '2026-08-03 11:34:26.726897+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (12002, 516, 81, 'c8c2efd5-903c-4191-adb8-a9100b9ff7c7', 'ACCEPTED', 4, 896, '2026-08-03 11:34:26.726906+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (12007, 516, 86, '838f6628-e0bb-447b-be44-c96f0c6344cb', 'ACCEPTED', 5, 864, '2026-08-03 11:34:26.726913+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (12013, 516, 92, '55034bef-ff86-4ef1-91a4-5dc43eb58526', 'ACCEPTED', 5, 844, '2026-08-03 11:34:26.726924+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (12017, 516, 96, '26887af2-0d70-4f8d-a634-eb727931ae5c', 'ACCEPTED', 4, 836, '2026-08-03 11:34:26.72693+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (12024, 516, 103, 'd27ad826-14dd-420a-ad52-ca3f39d05e9e', 'ACCEPTED', 6, 900, '2026-08-03 11:34:26.726946+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (12030, 516, 109, 'a61f7db4-9632-430e-9589-40ae7a064382', 'ACCEPTED', 4, 888, '2026-08-03 11:34:26.726957+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (12031, 516, 110, '7aa583ae-5edd-43da-b5f9-b4108c19a7ba', 'ACCEPTED', 5, 800, '2026-08-03 11:34:26.726958+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (12032, 516, 111, '8420f1ee-0b3a-4175-b70f-b7a6e31371ba', 'ACCEPTED', 5, 788, '2026-08-03 11:34:26.72696+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (12033, 516, 112, 'e033afaa-94ba-4df1-a287-359cce1b69bd', 'ACCEPTED', 5, 824, '2026-08-03 11:34:26.726961+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (12035, 516, 114, 'dc1c2520-c3cb-4763-87ee-3d572a004a0a', 'ACCEPTED', 5, 812, '2026-08-03 11:34:26.726964+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (12034, 516, 113, '7e826a44-5362-402c-a6f5-14d37ae0f792', 'ACCEPTED', 6, 852, '2026-08-03 11:34:26.726962+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (12036, 516, 115, '2992e81a-033c-4343-b132-54be52a828b6', 'ACCEPTED', 5, 804, '2026-08-03 11:34:26.726966+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (12037, 516, 116, '949dfd56-4eb6-4958-882c-ccfb03020eb8', 'ACCEPTED', 5, 800, '2026-08-03 11:34:26.726968+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (12038, 516, 117, '4ef35a77-29fd-43b8-b3bc-483204fc02d1', 'ACCEPTED', 4, 796, '2026-08-03 11:34:26.726969+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (12039, 516, 118, '996bd28d-4a6b-4859-a10d-67c90460df0d', 'ACCEPTED', 5, 888, '2026-08-03 11:34:26.72697+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (12040, 516, 119, '0e3c928d-de98-42c6-8557-fb4d01b10c7e', 'ACCEPTED', 4, 832, '2026-08-03 11:34:26.726972+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (12041, 516, 120, '1d2c56a5-c81f-443c-a3d5-71e520f69e3d', 'ACCEPTED', 4, 792, '2026-08-03 11:34:26.726973+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (12042, 516, 121, 'efd7e11d-e3fb-45de-86d8-c5f1849f3de8', 'ACCEPTED', 4, 872, '2026-08-03 11:34:26.726975+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (12043, 516, 122, '1dfa7b58-8ec9-490f-a8e1-223ee4d42fb0', 'ACCEPTED', 5, 880, '2026-08-03 11:34:26.726976+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (12044, 516, 123, '6a85d37e-9f7e-46f1-ba3c-ed1f569bea3c', 'ACCEPTED', 6, 792, '2026-08-03 11:34:26.726977+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (12045, 516, 124, '9a04037d-f21d-44b0-ba71-2441f877932b', 'ACCEPTED', 4, 804, '2026-08-03 11:34:26.726979+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (12046, 516, 125, 'e250e014-3efc-4580-a1ab-d625218a09a7', 'ACCEPTED', 6, 836, '2026-08-03 11:34:26.72698+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (12048, 516, 127, 'f6f0291b-1c59-4763-8ec7-e8a9a8b150b1', 'ACCEPTED', 4, 828, '2026-08-03 11:34:26.726984+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12047, 516, 126, '5bed2265-b8d4-4529-83a4-09e10a728c3e', 'ACCEPTED', 4, 800, '2026-08-03 11:34:26.726982+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (12049, 516, 128, '4b3cf0ec-bfd6-47a1-991c-f3ab9083acff', 'ACCEPTED', 6, 852, '2026-08-03 11:34:26.726986+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (12050, 516, 129, '221190eb-6eb5-4c34-848d-7b45adad187d', 'ACCEPTED', 5, 840, '2026-08-03 11:34:26.726987+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (12051, 516, 130, 'b2ed46c9-d855-4cec-83b8-12f12818cb32', 'ACCEPTED', 4, 860, '2026-08-03 11:34:26.726988+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (12052, 516, 131, '00c5f364-249d-4908-b922-7e93e56be7fa', 'ACCEPTED', 4, 856, '2026-08-03 11:34:26.72699+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (12053, 516, 132, 'd40dc6bc-3a96-4521-85a5-f83cb435657f', 'ACCEPTED', 5, 796, '2026-08-03 11:34:26.726991+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (12055, 516, 134, '1d21d789-ef1b-46ed-8fdc-fe5b3d50ec43', 'ACCEPTED', 5, 856, '2026-08-03 11:34:26.726994+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (12054, 516, 133, 'a9a5d25b-64a3-487d-8a46-1a238791e311', 'ACCEPTED', 5, 896, '2026-08-03 11:34:26.726992+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (12056, 516, 135, 'adac859c-fca0-42f2-bd1d-09cdce7166f8', 'ACCEPTED', 4, 896, '2026-08-03 11:34:26.726995+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12057, 516, 136, 'a7c9c57a-cd96-48c6-9780-032f9a8a3500', 'ACCEPTED', 5, 888, '2026-08-03 11:34:26.726996+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (12058, 516, 137, '58471ecf-a9c6-4053-b313-21da41555706', 'ACCEPTED', 5, 844, '2026-08-03 11:34:26.726998+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (12059, 516, 138, 'd3c67cea-5bfa-4c86-8efe-042d7c4fa0bf', 'ACCEPTED', 4, 928, '2026-08-03 11:34:26.726999+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (13201, 535, 406, '5fdd65c8-f840-4aa8-b763-3fd9533a479f', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720939+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (13200, 535, 405, '889f1494-cce5-4c78-b06e-237ff1efaf50', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720938+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (13194, 535, 399, 'd5d7bd4d-74c5-4c37-8b20-f9edb96fc901', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.720912+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (13202, 535, 407, 'a11963c7-b511-4830-b0fb-e4e966b96787', 'COMPILATION_ERROR', 0, NULL, '2026-08-09 09:51:04.72094+00', 'Main.java:9: error: cannot find symbol
        int result = array[array.length() - 1].length();
                                ^
  symbol:   method length()
  location: variable array of type String[]
1 error
', NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (11983, 516, 62, '3791916b-c4ca-47d0-817e-54f07731e195', 'ACCEPTED', 4, 1068, '2026-08-03 11:34:26.726853+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (13204, 536, 399, 'e3a0de21-3b05-4969-95a8-f9379e383593', 'ACCEPTED', 155, 13476, '2026-08-09 09:53:38.995727+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13206, 536, 401, '03b4bfee-16b4-4a02-8548-d2d28da65266', 'ACCEPTED', 135, 12596, '2026-08-09 09:53:38.995735+00', NULL, NULL, '6
');
INSERT INTO public.online_judge_submission_details VALUES (13208, 536, 403, 'eadf4dac-7a4a-45cf-b5ab-fca56bc95fda', 'ACCEPTED', 137, 12576, '2026-08-09 09:53:38.995736+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13207, 536, 402, 'a10c29a2-0eee-4040-8287-8510c50e5ed2', 'ACCEPTED', 137, 12744, '2026-08-09 09:53:38.995736+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13209, 536, 404, 'ec8f50d2-232b-4081-9a2b-493ff362f9e1', 'ACCEPTED', 113, 12452, '2026-08-09 09:53:38.995742+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13205, 536, 400, '00afaab8-0c14-41b4-84e2-e6ee639cfe8e', 'ACCEPTED', 139, 12608, '2026-08-09 09:53:38.995734+00', NULL, NULL, '4
');
INSERT INTO public.online_judge_submission_details VALUES (13212, 536, 407, '65d5a043-6aed-4406-bcf5-d11732ed51e1', 'ACCEPTED', 133, 12564, '2026-08-09 09:53:38.995749+00', NULL, NULL, '6
');
INSERT INTO public.online_judge_submission_details VALUES (13210, 536, 405, 'ee38df8b-6214-4f29-a190-77742577c9b3', 'ACCEPTED', 138, 12548, '2026-08-09 09:53:38.995745+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (13211, 536, 406, '74d56dc1-8e9b-4c0b-b141-86561ee96f41', 'ACCEPTED', 131, 12568, '2026-08-09 09:53:38.995747+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (13213, 536, 408, 'b86ae653-9c7e-4a8f-afe9-0b9ee3d7bc1d', 'ACCEPTED', 139, 12592, '2026-08-09 09:53:38.995752+00', NULL, NULL, '12
');
INSERT INTO public.online_judge_submission_details VALUES (12062, 517, 541, '711f32ee-4273-48f0-9400-701fe76dec3d', 'ACCEPTED', 29, 7064, '2026-08-04 06:30:51.35038+00', NULL, NULL, 'HELlo worLd
');
INSERT INTO public.online_judge_submission_details VALUES (12060, 517, 539, '0409b708-9c68-4b62-9485-420c52acd485', 'ACCEPTED', 32, 3332, '2026-08-04 06:30:51.350304+00', NULL, NULL, 'Hello wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12064, 517, 543, '97346f75-ed0d-403a-9a93-2a53f1bed713', 'ACCEPTED', 20, 3184, '2026-08-04 06:30:51.350383+00', NULL, NULL, 'hEllo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12063, 517, 542, '0665ce9f-c8a4-41ba-b09c-394c8890e485', 'ACCEPTED', 19, 3172, '2026-08-04 06:30:51.350381+00', NULL, NULL, 'hELlO WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (12061, 517, 540, '25b53469-0b2b-4a72-9a32-37666196397c', 'ACCEPTED', 18, 3260, '2026-08-04 06:30:51.350378+00', NULL, NULL, 'HeLlO WoRLD
');
INSERT INTO public.online_judge_submission_details VALUES (12065, 517, 544, 'd2839939-d70c-4a2c-8e04-ed32af4ff424', 'ACCEPTED', 19, 3212, '2026-08-04 06:30:51.350384+00', NULL, NULL, 'heLlo worlD
');
INSERT INTO public.online_judge_submission_details VALUES (12071, 517, 550, 'a035c5ca-a063-4705-bb89-30f5879a7d62', 'ACCEPTED', 23, 3220, '2026-08-04 06:30:51.350402+00', NULL, NULL, 'HeLlo woRLD
');
INSERT INTO public.online_judge_submission_details VALUES (12068, 517, 547, 'd086307e-0e7b-40aa-83e2-668f87b2a428', 'ACCEPTED', 19, 3336, '2026-08-04 06:30:51.350394+00', NULL, NULL, 'HelLo wORLD
');
INSERT INTO public.online_judge_submission_details VALUES (12069, 517, 548, '7590de95-4d78-4214-b099-a909d1db40ae', 'ACCEPTED', 21, 3156, '2026-08-04 06:30:51.350396+00', NULL, NULL, 'heLlO World
');
INSERT INTO public.online_judge_submission_details VALUES (12067, 517, 546, 'eeecfd37-aa11-445b-8976-42039a679b5f', 'ACCEPTED', 23, 3124, '2026-08-04 06:30:51.350386+00', NULL, NULL, 'HeLlO wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12070, 517, 549, '7e3a6b3e-fd16-49aa-aa57-d5b1ac4f2634', 'ACCEPTED', 21, 3140, '2026-08-04 06:30:51.3504+00', NULL, NULL, 'HelLo WorLd
');
INSERT INTO public.online_judge_submission_details VALUES (12066, 517, 545, '9c04336d-46db-438c-8391-1257bf500ba1', 'ACCEPTED', 20, 3124, '2026-08-04 06:30:51.350385+00', NULL, NULL, 'HellO WoRLD
');
INSERT INTO public.online_judge_submission_details VALUES (12073, 517, 552, 'a06d3e91-fe6b-45d8-9769-831e8120f76e', 'ACCEPTED', 18, 3204, '2026-08-04 06:30:51.350404+00', NULL, NULL, 'HelLO wOrlD
');
INSERT INTO public.online_judge_submission_details VALUES (12072, 517, 551, '2e4659c5-3f18-42bc-bc7a-ff53b908ab04', 'ACCEPTED', 18, 3608, '2026-08-04 06:30:51.350403+00', NULL, NULL, 'HeLlO World
');
INSERT INTO public.online_judge_submission_details VALUES (12076, 517, 555, '7d3ac9d5-c785-469f-8373-6c64d761e6fe', 'ACCEPTED', 21, 3164, '2026-08-04 06:30:51.350408+00', NULL, NULL, 'HELlo wORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12074, 517, 553, '227f137e-f47b-448a-8ae9-4020898a4eaf', 'ACCEPTED', 20, 3184, '2026-08-04 06:30:51.350405+00', NULL, NULL, 'HElLo WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (12075, 517, 554, '3a3c7cab-ca60-4477-b695-fac0b03e0b42', 'ACCEPTED', 21, 3192, '2026-08-04 06:30:51.350407+00', NULL, NULL, 'helLo WOrld
');
INSERT INTO public.online_judge_submission_details VALUES (12077, 517, 556, 'a8c08149-cf1c-4177-a012-c04bc53c9659', 'ACCEPTED', 18, 3252, '2026-08-04 06:30:51.350409+00', NULL, NULL, 'HeLlO wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (12079, 517, 558, '8bff3d7d-d904-484b-abe6-8196dd883c83', 'ACCEPTED', 23, 3116, '2026-08-04 06:30:51.350411+00', NULL, NULL, 'Hello woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (12081, 517, 560, '1c8d86ca-4982-4974-90e7-5a3e8e5072a2', 'ACCEPTED', 22, 3120, '2026-08-04 06:30:51.350414+00', NULL, NULL, 'HeLlO wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (12082, 517, 561, '4285d059-4740-4147-9276-86290358f327', 'ACCEPTED', 20, 3208, '2026-08-04 06:30:51.350415+00', NULL, NULL, 'heLlo WorlD
');
INSERT INTO public.online_judge_submission_details VALUES (12080, 517, 559, '60dfc91a-55b5-4240-9ec3-35df3266a0f3', 'ACCEPTED', 18, 3180, '2026-08-04 06:30:51.350413+00', NULL, NULL, 'HeLlo woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (12078, 517, 557, 'c03f0533-b93c-4d3d-8ca2-9b9d0e546b87', 'ACCEPTED', 19, 3176, '2026-08-04 06:30:51.35041+00', NULL, NULL, 'HElLo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12083, 517, 562, '412ab84c-45d6-4d5b-bef6-d45475190aad', 'ACCEPTED', 20, 3136, '2026-08-04 06:30:51.350416+00', NULL, NULL, 'HeLLO world
');
INSERT INTO public.online_judge_submission_details VALUES (12087, 517, 566, 'c9435abf-5fe0-496d-97e7-d71bf08a39db', 'ACCEPTED', 21, 3120, '2026-08-04 06:30:51.350421+00', NULL, NULL, 'HEllo wORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12085, 517, 564, '4ce90b5a-7995-47c1-bee5-5ed4022d0600', 'ACCEPTED', 21, 3180, '2026-08-04 06:30:51.350419+00', NULL, NULL, 'HEllo wOrlD
');
INSERT INTO public.online_judge_submission_details VALUES (12084, 517, 563, '8c88ee8b-a695-4a6b-9070-a9c254d2ea3b', 'ACCEPTED', 20, 3292, '2026-08-04 06:30:51.350418+00', NULL, NULL, 'HElLO wOrld
');
INSERT INTO public.online_judge_submission_details VALUES (12086, 517, 565, 'fc600496-2e76-4d0b-97a7-447a07f8cb62', 'ACCEPTED', 20, 3148, '2026-08-04 06:30:51.35042+00', NULL, NULL, 'HELLo WORlD
');
INSERT INTO public.online_judge_submission_details VALUES (12089, 517, 568, '07323bb7-683a-4a10-b57c-80ef176086b9', 'ACCEPTED', 19, 3160, '2026-08-04 06:30:51.350423+00', NULL, NULL, 'heLLO WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (12088, 517, 567, '83fc260a-b6f5-4517-98ec-64dd1f66b0a0', 'ACCEPTED', 19, 3200, '2026-08-04 06:30:51.350422+00', NULL, NULL, 'hello wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (12090, 517, 569, 'b625ebb5-e782-47e9-b804-006a95e4e7fb', 'ACCEPTED', 19, 3196, '2026-08-04 06:30:51.350425+00', NULL, NULL, 'hEllo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12091, 517, 570, '4b69db89-d548-4317-b10e-b73b2a7e9513', 'ACCEPTED', 18, 3160, '2026-08-04 06:30:51.350426+00', NULL, NULL, 'hEllo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12094, 517, 573, '902fccaf-a804-427b-91f6-3bd13e9fd116', 'ACCEPTED', 19, 3180, '2026-08-04 06:30:51.35043+00', NULL, NULL, 'HeLLO wOrld
');
INSERT INTO public.online_judge_submission_details VALUES (12093, 517, 572, '8016cf18-3e54-4cca-8b22-11149ae1e42a', 'ACCEPTED', 18, 3208, '2026-08-04 06:30:51.350428+00', NULL, NULL, 'helLO WOrLD
');
INSERT INTO public.online_judge_submission_details VALUES (12092, 517, 571, '75aa457a-ce12-46a2-8fa2-ce9669606cd4', 'ACCEPTED', 22, 3208, '2026-08-04 06:30:51.350427+00', NULL, NULL, 'HEllO WoRlD
');
INSERT INTO public.online_judge_submission_details VALUES (12095, 517, 574, '0069ed73-235b-4cea-8613-e79d4d569816', 'ACCEPTED', 21, 3188, '2026-08-04 06:30:51.350431+00', NULL, NULL, 'heLLo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12097, 517, 576, '83d9166f-99f7-467c-bdc2-7eead85765b7', 'ACCEPTED', 22, 3144, '2026-08-04 06:30:51.350433+00', NULL, NULL, 'HeLlo WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (12096, 517, 575, '686e6a61-0dd6-49e1-a565-321e7e39e731', 'ACCEPTED', 24, 3160, '2026-08-04 06:30:51.350432+00', NULL, NULL, 'HelLo WorLD
');
INSERT INTO public.online_judge_submission_details VALUES (12098, 517, 577, '9f561c1b-9d24-46d0-b2bd-f9e17a8e4d7e', 'ACCEPTED', 20, 3224, '2026-08-04 06:30:51.350434+00', NULL, NULL, 'hELlo WoRld
');
INSERT INTO public.online_judge_submission_details VALUES (12099, 517, 578, '0061d825-dc79-42a7-90fb-272f196b7391', 'ACCEPTED', 20, 3592, '2026-08-04 06:30:51.350436+00', NULL, NULL, 'Hello WORLD
');
INSERT INTO public.online_judge_submission_details VALUES (12101, 517, 580, 'd1af6e6e-9f73-4f4d-931f-d6f33b786526', 'ACCEPTED', 18, 3216, '2026-08-04 06:30:51.350438+00', NULL, NULL, 'HellO WorlD
');
INSERT INTO public.online_judge_submission_details VALUES (12100, 517, 579, 'e7f7bb96-f8c5-4abd-b776-6e4b1f048ab4', 'ACCEPTED', 23, 3296, '2026-08-04 06:30:51.350437+00', NULL, NULL, 'hElLO WOrLD
');
INSERT INTO public.online_judge_submission_details VALUES (12103, 517, 582, '6efa779c-9ea2-4a22-9bbb-358a04a8e042', 'ACCEPTED', 20, 3144, '2026-08-04 06:30:51.35044+00', NULL, NULL, 'hellO woRld
');
INSERT INTO public.online_judge_submission_details VALUES (12102, 517, 581, 'fbe82efa-8479-48f2-9bb6-f7dc4a336568', 'ACCEPTED', 23, 5440, '2026-08-04 06:30:51.350439+00', NULL, NULL, 'HeLLO WORld
');
INSERT INTO public.online_judge_submission_details VALUES (12107, 517, 586, '3ef77880-00fe-47ce-9bcf-0cafd46cb39a', 'ACCEPTED', 19, 3200, '2026-08-04 06:30:51.350446+00', NULL, NULL, 'HELLo world
');
INSERT INTO public.online_judge_submission_details VALUES (12105, 517, 584, '9bd22dbf-8a26-4b85-b85b-baa0111560f7', 'ACCEPTED', 20, 3224, '2026-08-04 06:30:51.350443+00', NULL, NULL, 'HELLO world
');
INSERT INTO public.online_judge_submission_details VALUES (12106, 517, 585, 'c7234b55-a72b-4060-b82b-7290435ee40a', 'ACCEPTED', 22, 3224, '2026-08-04 06:30:51.350444+00', NULL, NULL, 'hELLo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12104, 517, 583, '38c9779d-1243-4103-afb4-bd35de71e230', 'ACCEPTED', 22, 3312, '2026-08-04 06:30:51.350442+00', NULL, NULL, 'helLO World
');
INSERT INTO public.online_judge_submission_details VALUES (12108, 517, 587, 'a12d6a54-9bf9-41e0-b63d-f6ca9f4bad96', 'ACCEPTED', 26, 4856, '2026-08-04 06:30:51.350447+00', NULL, NULL, 'HeLlO woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (12112, 518, 24, 'a5d30260-11b3-4da2-9bd6-b428658877e0', 'ACCEPTED', 7, 8328, '2026-08-04 06:31:15.899906+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12113, 518, 25, 'ecd12c21-a661-4038-b9ce-96dd80932aed', 'ACCEPTED', 4, 1008, '2026-08-04 06:31:15.899907+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (12110, 518, 22, '40282c93-ad36-402a-a3a9-1de11e61d144', 'ACCEPTED', 4, 8408, '2026-08-04 06:31:15.899904+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (12111, 518, 23, '8370bd30-272a-4f41-a7b0-05d7d9cfcba5', 'ACCEPTED', 4, 7412, '2026-08-04 06:31:15.899905+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12109, 518, 21, 'bb4cbced-a30c-4936-80a1-67da9a2852d6', 'ACCEPTED', 4, 2080, '2026-08-04 06:31:15.899897+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12116, 518, 28, '1824ddc2-5630-4fd0-832c-c9d5909b354c', 'ACCEPTED', 4, 792, '2026-08-04 06:31:15.899925+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (12115, 518, 27, '3bf64a30-c579-4864-81b3-65041b120dd5', 'ACCEPTED', 4, 812, '2026-08-04 06:31:15.899923+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12119, 518, 31, '859d0fd1-a32f-4ee8-b764-ea0a0161f8fb', 'ACCEPTED', 4, 904, '2026-08-04 06:31:15.899928+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (12117, 518, 29, '7f1f18c7-b7e9-418e-93e4-f45a918ddafd', 'ACCEPTED', 4, 860, '2026-08-04 06:31:15.899926+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (12122, 518, 34, '34feefe6-59c0-4ff7-bcfd-e5992b1ade73', 'ACCEPTED', 4, 880, '2026-08-04 06:31:15.899931+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (12121, 518, 33, '18e4c989-e8e8-47ab-8896-c6db91d64dec', 'ACCEPTED', 4, 884, '2026-08-04 06:31:15.89993+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (12125, 518, 37, 'cfcb1e7c-8070-4c5d-bce6-e941c221b36e', 'ACCEPTED', 4, 896, '2026-08-04 06:31:15.899935+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12124, 518, 36, '484bdf99-015b-496f-a078-c7acade9613c', 'ACCEPTED', 4, 804, '2026-08-04 06:31:15.899934+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (12123, 518, 35, 'd8265151-fb43-42a5-8a73-60c58c790804', 'ACCEPTED', 5, 820, '2026-08-04 06:31:15.899933+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (12126, 518, 38, '082345c0-edce-490f-8576-ec2b889b9ef5', 'ACCEPTED', 4, 808, '2026-08-04 06:31:15.899936+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (12131, 518, 61, 'ffb6c167-60f9-4ace-ad15-92464b865409', 'ACCEPTED', 4, 904, '2026-08-04 06:31:15.899941+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (12130, 518, 60, 'be9e7a8a-db40-4039-8a29-f26ed30fec4d', 'ACCEPTED', 5, 784, '2026-08-04 06:31:15.89994+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (12128, 518, 58, '8fee888f-aa94-4052-8636-8de0b073e43c', 'ACCEPTED', 4, 852, '2026-08-04 06:31:15.899938+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (12132, 518, 62, '49deb7f7-94ed-4a58-8f3b-26855f76d276', 'ACCEPTED', 5, 868, '2026-08-04 06:31:15.899942+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (12133, 518, 63, '0144eb31-6b51-412b-894a-d05876f5d4b6', 'ACCEPTED', 4, 832, '2026-08-04 06:31:15.899944+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (12134, 518, 64, '069b8acc-aafa-40a4-9523-ce1142b0d2c2', 'ACCEPTED', 4, 880, '2026-08-04 06:31:15.899944+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (12136, 518, 66, 'f295d53f-b4dd-472f-bfe5-a73d1963eede', 'ACCEPTED', 4, 832, '2026-08-04 06:31:15.899946+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (12135, 518, 65, '8f4f12d6-302d-495d-97e2-2bd0032b5f07', 'ACCEPTED', 5, 896, '2026-08-04 06:31:15.899945+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (12137, 518, 67, 'c1386265-374c-4902-8813-34adb146c6fd', 'ACCEPTED', 5, 888, '2026-08-04 06:31:15.899947+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (12138, 518, 68, '3ed02267-bc41-4c82-b893-9e7f5e7aacb7', 'ACCEPTED', 5, 904, '2026-08-04 06:31:15.899948+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (12139, 518, 69, '314e36d8-7bae-4561-b3b2-362df8c0d4fc', 'ACCEPTED', 5, 844, '2026-08-04 06:31:15.899949+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (12141, 518, 71, '5d26ede0-2f06-4e6e-b46c-c5bce1125a24', 'ACCEPTED', 4, 796, '2026-08-04 06:31:15.899951+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (12142, 518, 72, 'f7cfa0a8-0959-4054-9976-815c062951a7', 'ACCEPTED', 5, 852, '2026-08-04 06:31:15.899952+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (12143, 518, 73, '6de04b67-3eff-4ff8-9e8d-ef03dc7b626d', 'ACCEPTED', 4, 792, '2026-08-04 06:31:15.899954+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (12144, 518, 74, '9a26187a-66a7-4bb1-b79b-88a4646dbbc5', 'ACCEPTED', 5, 884, '2026-08-04 06:31:15.899955+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (12145, 518, 75, 'bd77432d-db94-4a5e-96eb-af6c3783faf9', 'ACCEPTED', 4, 792, '2026-08-04 06:31:15.899956+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (12148, 518, 78, '7422af81-b1f2-43d0-864b-8e6703cc8669', 'ACCEPTED', 4, 792, '2026-08-04 06:31:15.899958+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (12147, 518, 77, '51a021ae-6917-4fd4-9619-e71b3033cfa9', 'ACCEPTED', 6, 860, '2026-08-04 06:31:15.899957+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (12149, 518, 79, '1c54aacf-2a42-43f3-8747-52e6c3201d3e', 'ACCEPTED', 4, 860, '2026-08-04 06:31:15.899959+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (12150, 518, 80, '1a59c535-f58c-48cc-b250-dbc1f712fd53', 'ACCEPTED', 5, 796, '2026-08-04 06:31:15.89996+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (12151, 518, 81, '8713e600-99c9-4429-9b48-e95b09f305fe', 'ACCEPTED', 4, 796, '2026-08-04 06:31:15.899961+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (12152, 518, 82, '31c08b0c-ad1a-4931-9224-88f2954c3740', 'ACCEPTED', 4, 852, '2026-08-04 06:31:15.899962+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (12154, 518, 84, '8e586551-7d99-4548-a4bc-72db0da0582e', 'ACCEPTED', 4, 816, '2026-08-04 06:31:15.899965+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (12155, 518, 85, '93b66e7f-3f5a-46e8-9089-fa3bcf86a529', 'ACCEPTED', 4, 840, '2026-08-04 06:31:15.899966+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (12156, 518, 86, 'c15d8bf5-3de3-4b52-81fe-3e309cecc864', 'ACCEPTED', 4, 792, '2026-08-04 06:31:15.899967+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (12157, 518, 87, '18b97076-1d79-4d72-8999-bae2cb5e3b1d', 'ACCEPTED', 4, 896, '2026-08-04 06:31:15.899968+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (12159, 518, 89, '5703189e-0af1-475e-a11e-f2b89cca6b62', 'ACCEPTED', 5, 880, '2026-08-04 06:31:15.899971+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (12160, 518, 90, 'e901a045-e004-4854-b0d5-cec9a08564de', 'ACCEPTED', 6, 884, '2026-08-04 06:31:15.899971+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (12162, 518, 92, '2685cd6c-344b-473b-9b06-050395c4f358', 'ACCEPTED', 6, 888, '2026-08-04 06:31:15.899973+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (12161, 518, 91, '1d99a3a8-e72a-49c5-a8fc-477f7a02a97d', 'ACCEPTED', 4, 892, '2026-08-04 06:31:15.899972+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (12164, 518, 94, 'd2d0b6e1-e1eb-465d-bc90-cb7566cea3db', 'ACCEPTED', 4, 788, '2026-08-04 06:31:15.899975+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (12166, 518, 96, '3bd87540-e8a8-487a-bb01-cde8c799277f', 'ACCEPTED', 4, 848, '2026-08-04 06:31:15.899978+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (12165, 518, 95, '41fde8dd-4ddc-450a-908e-18fa1d007595', 'ACCEPTED', 4, 796, '2026-08-04 06:31:15.899976+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (12167, 518, 97, 'b5071595-523e-496b-ab80-e8cad3bc7c10', 'ACCEPTED', 4, 896, '2026-08-04 06:31:15.899979+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (12168, 518, 98, '0c5e0564-39de-4561-8be6-739608d2f2ec', 'ACCEPTED', 4, 868, '2026-08-04 06:31:15.89998+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (12170, 518, 100, 'c63ed92d-af31-4d5a-b2ac-f08944f57d2e', 'ACCEPTED', 5, 792, '2026-08-04 06:31:15.899982+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (12172, 518, 102, 'd24d8973-231e-4da1-bc90-ec222f15f326', 'ACCEPTED', 5, 796, '2026-08-04 06:31:15.899983+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (12171, 518, 101, '90f76e5c-c288-4193-9c2b-5fa02f6781b3', 'ACCEPTED', 4, 796, '2026-08-04 06:31:15.899983+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (12173, 518, 103, '40cdbff0-46f1-4eb2-b25f-7450de2b04b8', 'ACCEPTED', 6, 884, '2026-08-04 06:31:15.899987+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (12174, 518, 104, 'a8ad75fa-6959-4f29-8756-55515f3d1a42', 'ACCEPTED', 4, 792, '2026-08-04 06:31:15.899988+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (12175, 518, 105, '400e7f8d-f757-4456-8d6d-b1ece2e4aae2', 'ACCEPTED', 5, 832, '2026-08-04 06:31:15.899989+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (12178, 518, 108, '11bcf380-3aa3-4475-b249-371ba784d215', 'ACCEPTED', 4, 852, '2026-08-04 06:31:15.899992+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (12177, 518, 107, 'e96ad313-6bb8-4ba8-b2fa-2288ea6ecdea', 'ACCEPTED', 4, 796, '2026-08-04 06:31:15.89999+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (12179, 518, 109, '79ed73f6-ea42-4495-99fa-84a4e55d3616', 'ACCEPTED', 4, 828, '2026-08-04 06:31:15.899993+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (12180, 518, 110, 'ab532c7d-33c2-465f-9a5a-87a73fa0cdfd', 'ACCEPTED', 4, 860, '2026-08-04 06:31:15.899994+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (12181, 518, 111, '2099a5a5-8dfa-4480-b27a-3655d731ba56', 'ACCEPTED', 4, 796, '2026-08-04 06:31:15.899995+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (12183, 518, 113, '77592e55-f67f-4348-b5e0-e8deda07c80f', 'ACCEPTED', 4, 808, '2026-08-04 06:31:15.899997+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (12184, 518, 114, 'c6df997e-cee9-4e2d-9aea-21c3435cc5b8', 'ACCEPTED', 6, 832, '2026-08-04 06:31:15.899998+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (12185, 518, 115, 'a6e9cc95-177f-4046-a83d-9ced62ef475e', 'ACCEPTED', 4, 860, '2026-08-04 06:31:15.899998+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (12186, 518, 116, 'eae54cd8-aaeb-4fec-884c-edd7405a4f38', 'ACCEPTED', 6, 884, '2026-08-04 06:31:15.899999+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (12114, 518, 26, '2a4ea664-0af8-4c6c-af99-883418cd295c', 'ACCEPTED', 5, 1252, '2026-08-04 06:31:15.899908+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (12118, 518, 30, 'd5633988-09c5-44a7-946f-f55b61c8af3d', 'ACCEPTED', 4, 892, '2026-08-04 06:31:15.899927+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12120, 518, 32, 'f2724048-a8cf-4a2d-b983-190430bffb71', 'ACCEPTED', 4, 796, '2026-08-04 06:31:15.899929+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12127, 518, 57, '1e55b5f4-7a77-4cc3-bc03-2300909e39eb', 'ACCEPTED', 4, 848, '2026-08-04 06:31:15.899937+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (12140, 518, 70, '31b9c872-7443-4db3-8606-ceb346e6056f', 'ACCEPTED', 4, 856, '2026-08-04 06:31:15.89995+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (12146, 518, 76, '8e4f26a9-34bc-49ac-a9d2-3db8d223d0f3', 'ACCEPTED', 4, 796, '2026-08-04 06:31:15.899956+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (12153, 518, 83, '126e8c26-e86f-43f5-a9bd-268377c197b8', 'ACCEPTED', 4, 900, '2026-08-04 06:31:15.899964+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (12158, 518, 88, '0677ae3b-7260-413e-8dc8-d9c99a617ac3', 'ACCEPTED', 4, 908, '2026-08-04 06:31:15.899969+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (12163, 518, 93, '299cdb25-a1b1-4343-bca0-41e1da7f2aeb', 'ACCEPTED', 5, 860, '2026-08-04 06:31:15.899974+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (12169, 518, 99, '64d09dce-95e6-40e5-8b86-5b27fbce7f66', 'ACCEPTED', 5, 860, '2026-08-04 06:31:15.899981+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (12176, 518, 106, 'fbe24829-f04b-4da8-906e-ce1cf3d75726', 'ACCEPTED', 4, 820, '2026-08-04 06:31:15.89999+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (12182, 518, 112, '7af26db0-33cf-4a5f-a3e5-8af9a337bce2', 'ACCEPTED', 5, 768, '2026-08-04 06:31:15.899996+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (12187, 518, 117, '02b3c49b-8478-41fa-a629-604e4c57408b', 'ACCEPTED', 4, 872, '2026-08-04 06:31:15.9+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (12188, 518, 118, 'bc5bccc4-161a-4143-b682-5e4f91c4dbcd', 'ACCEPTED', 5, 812, '2026-08-04 06:31:15.900002+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (12189, 518, 119, 'd0952a7f-ba8c-476e-90c5-93e677af7816', 'ACCEPTED', 4, 860, '2026-08-04 06:31:15.900003+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (12190, 518, 120, 'c32649c6-1a68-4fb4-ad7d-94d5e42289e4', 'ACCEPTED', 4, 780, '2026-08-04 06:31:15.900004+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (12191, 518, 121, '9811059c-ab3a-4b0d-8fad-941195f36ff0', 'ACCEPTED', 5, 796, '2026-08-04 06:31:15.900005+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (12192, 518, 122, 'd9e6fe23-4a1f-43ef-84d4-438e9e712f49', 'ACCEPTED', 5, 804, '2026-08-04 06:31:15.900006+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (12193, 518, 123, 'bc1ef501-1cb9-4c06-9c11-1ee50297300e', 'ACCEPTED', 4, 856, '2026-08-04 06:31:15.900006+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (12194, 518, 124, 'd2dd8e20-1a64-4f5d-8c4e-098c50cd375a', 'ACCEPTED', 5, 856, '2026-08-04 06:31:15.900007+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (12196, 518, 126, '5f0cf0cd-233e-49ab-b8aa-75a061ada308', 'ACCEPTED', 5, 788, '2026-08-04 06:31:15.900009+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (12195, 518, 125, '8bd5dab8-39d8-4dda-bf66-aebc7f9027c2', 'ACCEPTED', 4, 892, '2026-08-04 06:31:15.900008+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (12198, 518, 128, 'e489c4e1-4528-466f-b205-f08c336fe011', 'ACCEPTED', 5, 796, '2026-08-04 06:31:15.900011+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (12197, 518, 127, 'fc99b57a-371b-4b1d-8e5a-8b03f7fd1bfd', 'ACCEPTED', 5, 872, '2026-08-04 06:31:15.90001+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12199, 518, 129, '6bfb02c7-f022-430d-a61e-b8d5964216fb', 'ACCEPTED', 5, 808, '2026-08-04 06:31:15.900012+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (12200, 518, 130, 'e7a59c98-0163-4faf-beee-6d0fbcd30562', 'ACCEPTED', 5, 892, '2026-08-04 06:31:15.900013+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (12202, 518, 132, '8e709ef7-5aac-4370-b250-9d4aa1fcdab2', 'ACCEPTED', 4, 816, '2026-08-04 06:31:15.900015+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (12201, 518, 131, '8fd89c32-1a3c-4e5e-875f-11b70262618f', 'ACCEPTED', 4, 892, '2026-08-04 06:31:15.900014+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (12203, 518, 133, '20c156a9-f722-4ba0-8f80-4f07c993e2f5', 'ACCEPTED', 4, 832, '2026-08-04 06:31:15.900016+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (12205, 518, 135, '7f1515fc-d417-464a-aee8-a8b326d1d4dd', 'ACCEPTED', 5, 808, '2026-08-04 06:31:15.900018+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12204, 518, 134, 'cbb8af3c-38fc-413a-9e36-5029162e5f4b', 'ACCEPTED', 5, 876, '2026-08-04 06:31:15.900017+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (12208, 518, 138, '6ef19fe2-a08f-4549-aa82-234d5141569d', 'ACCEPTED', 4, 844, '2026-08-04 06:31:15.900021+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (12206, 518, 136, '635c1b80-4251-44e7-8c5b-af40f7afaf23', 'ACCEPTED', 5, 868, '2026-08-04 06:31:15.900019+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (12207, 518, 137, 'ebc1cab0-25fc-4df7-b79a-9b196352e9cf', 'ACCEPTED', 4, 980, '2026-08-04 06:31:15.90002+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (13216, 537, 461, '3ada3f42-809f-4676-b10d-9c25a986098e', 'ACCEPTED', 5, 28192, '2026-08-09 09:59:46.555723+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13215, 537, 460, 'c74eb2a1-84e9-42e5-b971-5b91eecd7896', 'ACCEPTED', 4, 3164, '2026-08-09 09:59:46.555722+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13219, 537, 464, 'f7b9b1b6-c2da-4dad-8465-deeb629bc041', 'ACCEPTED', 4, 892, '2026-08-09 09:59:46.555726+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13217, 537, 462, '69a30857-49ec-44ab-b79a-7f59b0affc90', 'ACCEPTED', 4, 804, '2026-08-09 09:59:46.555724+00', NULL, NULL, '2
');
INSERT INTO public.online_judge_submission_details VALUES (13218, 537, 463, '2da3b336-2c1a-4dcf-acbb-4b8e9320d36d', 'ACCEPTED', 5, 808, '2026-08-09 09:59:46.555725+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (13220, 537, 465, '62bbc577-6f24-46b7-8141-302d1fef07c7', 'ACCEPTED', 4, 792, '2026-08-09 09:59:46.555726+00', NULL, NULL, '8
');
INSERT INTO public.online_judge_submission_details VALUES (13222, 537, 467, '7a0f7595-51ae-4886-832e-d66a70fd0a6d', 'ACCEPTED', 4, 844, '2026-08-09 09:59:46.556062+00', NULL, NULL, '6765
');
INSERT INTO public.online_judge_submission_details VALUES (13221, 537, 466, 'b9119631-4e34-40eb-9c03-f88b4a91ecad', 'ACCEPTED', 4, 880, '2026-08-09 09:59:46.555727+00', NULL, NULL, '55
');
INSERT INTO public.online_judge_submission_details VALUES (13223, 537, 468, '372e1399-c8f9-4cd2-a523-044f1e23000d', 'ACCEPTED', 12, 924, '2026-08-09 09:59:46.556063+00', NULL, NULL, '832040
');
INSERT INTO public.online_judge_submission_details VALUES (12129, 518, 59, '35afbb30-b53c-4ae4-95fd-98dba95464ba', 'ACCEPTED', 4, 868, '2026-08-04 06:31:15.899939+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (13214, 537, 459, 'f25fd00b-25bb-4c07-93ba-cfbc2fe17c8b', 'ACCEPTED', 4, 888, '2026-08-09 09:59:46.555717+00', NULL, NULL, '0
');
INSERT INTO public.online_judge_submission_details VALUES (12209, 519, 21, '29b8feb8-512b-4fe9-a7c1-919b125129c6', 'WRONG_ANSWER', 69, 25288, '2026-08-05 20:19:35.053832+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12212, 519, 24, '258e1170-3453-4d73-ace1-adecea1422c2', 'WRONG_ANSWER', 67, 12808, '2026-08-05 20:19:35.05384+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12211, 519, 23, '4769076b-1ee1-413a-b431-21905b501d78', 'WRONG_ANSWER', 63, 10212, '2026-08-05 20:19:35.053839+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12219, 519, 31, '3b97fa43-73ba-4611-8eb7-e22a5e3f6654', 'WRONG_ANSWER', 70, 10476, '2026-08-05 20:19:35.053846+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12218, 519, 30, 'bb5d12e8-c6f0-457a-99d4-00f83321d505', 'WRONG_ANSWER', 76, 10144, '2026-08-05 20:19:35.053846+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12215, 519, 27, 'abf027cf-78b7-4480-8bca-cbab1e4c25ff', 'WRONG_ANSWER', 76, 10108, '2026-08-05 20:19:35.053843+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12216, 519, 28, 'b932d0bf-7c96-4208-8e85-36408b976b22', 'WRONG_ANSWER', 74, 10092, '2026-08-05 20:19:35.053844+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12217, 519, 29, 'e09f88a2-e011-4ab9-85df-002ea6b1bdc6', 'WRONG_ANSWER', 70, 10356, '2026-08-05 20:19:35.053845+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12220, 519, 32, '9822ec42-cc9d-4d70-8030-135d6c64769b', 'WRONG_ANSWER', 70, 10240, '2026-08-05 20:19:35.053847+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12223, 519, 35, 'd0e9221a-1b2d-43dc-8990-ae2f453a9daa', 'WRONG_ANSWER', 73, 10124, '2026-08-05 20:19:35.05385+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12222, 519, 34, '4a4eff87-f615-44a9-bffc-bd52412353c3', 'WRONG_ANSWER', 75, 10172, '2026-08-05 20:19:35.053849+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12224, 519, 36, '7753a223-d8ea-433c-bbdf-bfe0813c38f8', 'WRONG_ANSWER', 75, 10284, '2026-08-05 20:19:35.05385+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12225, 519, 37, '3e7bb140-11fb-4ea7-b06b-e8713bc1523b', 'WRONG_ANSWER', 77, 10336, '2026-08-05 20:19:35.053851+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12228, 519, 58, 'f54a1648-6c15-4cac-b79d-67c066a5ead0', 'WRONG_ANSWER', 72, 10100, '2026-08-05 20:19:35.053854+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12227, 519, 57, 'e0e82e45-f82a-4736-bfb4-8b7a2e785361', 'WRONG_ANSWER', 69, 10128, '2026-08-05 20:19:35.053853+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12230, 519, 60, '800cf38d-e4b3-4854-98b0-06175bde2946', 'WRONG_ANSWER', 70, 10156, '2026-08-05 20:19:35.053859+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12229, 519, 59, '4c92b287-109c-41ef-9df3-0f59c1eecea1', 'WRONG_ANSWER', 75, 10096, '2026-08-05 20:19:35.053858+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12232, 519, 62, 'f723fc89-20c4-438d-87f6-f981e1930c56', 'WRONG_ANSWER', 65, 10168, '2026-08-05 20:19:35.053882+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12233, 519, 63, '72cbad64-b8f2-4cc4-a0e5-68cf46b51863', 'WRONG_ANSWER', 68, 10164, '2026-08-05 20:19:35.053883+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12234, 519, 64, '853b933a-5f6d-4f84-857f-7a33aa7d5c97', 'WRONG_ANSWER', 77, 10276, '2026-08-05 20:19:35.053884+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12235, 519, 65, '65398fce-1d79-4f1b-bf77-0a374344c98f', 'WRONG_ANSWER', 71, 10084, '2026-08-05 20:19:35.053885+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12237, 519, 67, '1d0d089e-cb0d-43d3-8ac1-f2b76238be42', 'WRONG_ANSWER', 79, 10176, '2026-08-05 20:19:35.053886+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12238, 519, 68, 'cbb7bd91-b852-4309-8f33-77aa7154fe4e', 'WRONG_ANSWER', 71, 10264, '2026-08-05 20:19:35.053887+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12240, 519, 70, '6fe4754a-d0bb-40ee-a522-8b62b782a94d', 'WRONG_ANSWER', 82, 10460, '2026-08-05 20:19:35.053889+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12239, 519, 69, '13bd86ef-f7f9-4113-9bd0-c59c8c460642', 'WRONG_ANSWER', 72, 10108, '2026-08-05 20:19:35.053888+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12243, 519, 73, '1a4c4620-4b20-430c-b3d4-280766f40746', 'WRONG_ANSWER', 75, 10232, '2026-08-05 20:19:35.053914+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12242, 519, 72, '365f9810-73f5-485b-bfff-16b8a8a434e8', 'WRONG_ANSWER', 80, 10236, '2026-08-05 20:19:35.053891+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12244, 519, 74, '8d7b79a8-834e-4d73-8382-9330f1321adb', 'WRONG_ANSWER', 65, 10332, '2026-08-05 20:19:35.053918+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12247, 519, 77, 'a995de3f-fc85-458f-87a8-b48c15ac8727', 'WRONG_ANSWER', 67, 10132, '2026-08-05 20:19:35.053928+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12245, 519, 75, '4955d5bf-691c-40ca-813c-17f7d0b9df20', 'WRONG_ANSWER', 67, 10112, '2026-08-05 20:19:35.053921+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12248, 519, 78, '71054356-bf7c-4c65-af53-b61135dc5d89', 'WRONG_ANSWER', 70, 10148, '2026-08-05 20:19:35.053929+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12249, 519, 79, '611905d1-e75a-498f-9065-f8b5851106d1', 'WRONG_ANSWER', 69, 10100, '2026-08-05 20:19:35.05393+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12250, 519, 80, 'b1e824ec-a13c-4bbf-9563-d4e6d36c8d56', 'WRONG_ANSWER', 75, 10128, '2026-08-05 20:19:35.05393+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12251, 519, 81, '368782d0-400c-4dd1-80fd-f5a3b55ac113', 'WRONG_ANSWER', 67, 10180, '2026-08-05 20:19:35.053931+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12253, 519, 83, '1b8c883e-a5db-4636-9011-243174130218', 'WRONG_ANSWER', 60, 10020, '2026-08-05 20:19:35.053934+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12255, 519, 85, '1ad0f030-114a-431a-9acd-a061db71c148', 'WRONG_ANSWER', 66, 10320, '2026-08-05 20:19:35.053935+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12254, 519, 84, '0d8d860a-75b0-40a1-9372-b4e78e5f338a', 'WRONG_ANSWER', 74, 10112, '2026-08-05 20:19:35.053935+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12259, 519, 89, '9c18b53a-3a5b-471d-b996-2776755f707f', 'WRONG_ANSWER', 68, 10324, '2026-08-05 20:19:35.053939+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12257, 519, 87, '2f6669f0-b46d-4c23-840e-ca02d97e4080', 'WRONG_ANSWER', 69, 10036, '2026-08-05 20:19:35.053937+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12258, 519, 88, 'c1bac764-34d1-42fd-b331-ee66d17ad279', 'WRONG_ANSWER', 66, 10252, '2026-08-05 20:19:35.053938+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12260, 519, 90, '21365ca7-7328-40fd-bb32-cd1efd33c118', 'WRONG_ANSWER', 71, 10104, '2026-08-05 20:19:35.05394+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12261, 519, 91, '17f179db-e24e-408f-af4b-30725d93034b', 'WRONG_ANSWER', 71, 10100, '2026-08-05 20:19:35.053941+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12265, 519, 95, 'eeef91cb-bffb-4ada-8d7e-e363ba85cff4', 'WRONG_ANSWER', 73, 10092, '2026-08-05 20:19:35.053944+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12263, 519, 93, '750102ae-0430-4bc0-a3b6-6cf6fe275a3c', 'WRONG_ANSWER', 76, 10148, '2026-08-05 20:19:35.053942+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12264, 519, 94, '4ace3902-d9f1-414c-be13-0dcfc6e02f2b', 'WRONG_ANSWER', 75, 10208, '2026-08-05 20:19:35.053943+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12267, 519, 97, '5ffc0689-54e9-4798-bf86-2f0dc140c966', 'WRONG_ANSWER', 70, 10084, '2026-08-05 20:19:35.053946+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12268, 519, 98, '5f78be09-64a7-4543-a0e8-d6a6306fc1db', 'WRONG_ANSWER', 66, 10124, '2026-08-05 20:19:35.053947+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12271, 519, 101, '48f4be8f-b76e-4247-bdc7-321537782555', 'WRONG_ANSWER', 65, 10216, '2026-08-05 20:19:35.053952+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12270, 519, 100, '8d5c2343-b6c8-4361-b7a6-0327fb895065', 'WRONG_ANSWER', 75, 10308, '2026-08-05 20:19:35.053951+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12272, 519, 102, '47c39e87-6f4b-48cc-802e-b24aff74f6ad', 'WRONG_ANSWER', 66, 10036, '2026-08-05 20:19:35.053953+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12273, 519, 103, '0402a501-df6d-4483-b2b5-57b9c43a8806', 'WRONG_ANSWER', 68, 10184, '2026-08-05 20:19:35.053954+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12274, 519, 104, '6fe25aca-d2e3-4bad-97af-cf8da04001b1', 'WRONG_ANSWER', 73, 10220, '2026-08-05 20:19:35.053954+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12275, 519, 105, '7ab34cd9-7c04-4963-a143-09a168fcf8d1', 'WRONG_ANSWER', 83, 10112, '2026-08-05 20:19:35.053956+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12277, 519, 107, 'e3ddfe53-0757-477f-bdb9-a8ba6f6b9308', 'WRONG_ANSWER', 71, 10224, '2026-08-05 20:19:35.053958+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12278, 519, 108, 'f3ea86eb-6d88-4b4e-92e6-5778181c60a3', 'WRONG_ANSWER', 71, 10220, '2026-08-05 20:19:35.053959+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12213, 519, 25, 'bf884234-efb8-46cd-b734-78ca1c9e57f3', 'WRONG_ANSWER', 75, 31096, '2026-08-05 20:19:35.053841+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12210, 519, 22, 'ac30c146-2deb-41fe-8871-c6b0f68f6efa', 'WRONG_ANSWER', 77, 12156, '2026-08-05 20:19:35.053837+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12221, 519, 33, '1470b8ac-5659-4355-ae83-4b5e936cdf53', 'WRONG_ANSWER', 76, 10208, '2026-08-05 20:19:35.053848+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12226, 519, 38, '773bec19-1484-46fd-87c1-40c3ca87d1fa', 'WRONG_ANSWER', 74, 10080, '2026-08-05 20:19:35.053852+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12231, 519, 61, 'c6a2d652-7c69-4d3d-958d-d3086efc6c0a', 'WRONG_ANSWER', 70, 10336, '2026-08-05 20:19:35.05388+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12236, 519, 66, '581cad01-eb51-49b2-b170-39b9069e19c8', 'WRONG_ANSWER', 74, 10116, '2026-08-05 20:19:35.053885+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12241, 519, 71, '0259492c-e289-4de9-b25b-0a51562c873b', 'WRONG_ANSWER', 61, 10028, '2026-08-05 20:19:35.05389+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12246, 519, 76, '85099323-a2d5-4b2b-8551-eb7337893479', 'WRONG_ANSWER', 74, 10140, '2026-08-05 20:19:35.053927+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12252, 519, 82, 'c4db340a-ee6d-4426-bb0d-042e11c18d7b', 'WRONG_ANSWER', 61, 10112, '2026-08-05 20:19:35.053933+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12256, 519, 86, 'f4132ec3-48f4-48b7-9d37-205415e7b78a', 'WRONG_ANSWER', 70, 10076, '2026-08-05 20:19:35.053936+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12262, 519, 92, '0d3d9a4d-ce0a-4c6f-9a4a-ba863c30f15d', 'WRONG_ANSWER', 76, 10104, '2026-08-05 20:19:35.053941+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12266, 519, 96, 'bf92e63e-4d0d-445e-94ac-6be679977a2f', 'WRONG_ANSWER', 87, 10124, '2026-08-05 20:19:35.053945+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12269, 519, 99, '4fdb3831-cf86-4c06-b855-a490b451d0cb', 'WRONG_ANSWER', 72, 10256, '2026-08-05 20:19:35.05395+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12276, 519, 106, '8e6c8772-f322-4970-a7fd-a503fded5d76', 'WRONG_ANSWER', 75, 10324, '2026-08-05 20:19:35.053957+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12279, 519, 109, '1d72ac46-bb56-4c38-b8c0-8493558a5b18', 'WRONG_ANSWER', 67, 10152, '2026-08-05 20:19:35.05396+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12280, 519, 110, 'ee194994-2e2d-4e9e-b3ac-c8369b90f933', 'WRONG_ANSWER', 70, 10160, '2026-08-05 20:19:35.053961+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12281, 519, 111, '825dc5d3-78b3-4731-87b6-11304ce170c9', 'WRONG_ANSWER', 61, 10232, '2026-08-05 20:19:35.053961+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12283, 519, 113, '8eb56e66-90f0-4c7c-b974-952ea5c30f89', 'WRONG_ANSWER', 68, 10236, '2026-08-05 20:19:35.053963+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12282, 519, 112, '62b32d8e-562b-4681-a6c5-dd5f12d8406d', 'WRONG_ANSWER', 74, 10100, '2026-08-05 20:19:35.053962+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12285, 519, 115, '68c2246c-54d4-444a-ac84-1b0a3a0bb0db', 'WRONG_ANSWER', 72, 10108, '2026-08-05 20:19:35.053965+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12284, 519, 114, '6321cef6-4a9c-4bce-afb3-64d22589834c', 'WRONG_ANSWER', 76, 10100, '2026-08-05 20:19:35.053964+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12286, 519, 116, 'c90eb35e-cddf-46d4-b11d-18b11279161b', 'WRONG_ANSWER', 74, 10116, '2026-08-05 20:19:35.053965+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12287, 519, 117, '7639d36c-acfe-4d8a-8d8e-d784919ed867', 'WRONG_ANSWER', 63, 10160, '2026-08-05 20:19:35.053967+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12288, 519, 118, '94129219-8b41-4b0d-826b-0fd4a122f421', 'WRONG_ANSWER', 71, 10076, '2026-08-05 20:19:35.053967+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12290, 519, 120, '720bafef-814e-4b1c-8bf0-79bc35f6c6f8', 'WRONG_ANSWER', 73, 10272, '2026-08-05 20:19:35.053969+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12291, 519, 121, 'c44ae84b-0cc4-4cf2-8f34-1bbfe73d8e96', 'WRONG_ANSWER', 84, 10088, '2026-08-05 20:19:35.05397+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12289, 519, 119, '01c01f49-6c31-4d72-92f6-46efbb44c848', 'WRONG_ANSWER', 89, 10356, '2026-08-05 20:19:35.053968+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12292, 519, 122, '405e675a-55b2-4c9a-a1e0-9b10fc06a087', 'WRONG_ANSWER', 73, 10120, '2026-08-05 20:19:35.053971+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12294, 519, 124, 'af9ae28e-43c8-476e-8493-4f72d5ac3919', 'WRONG_ANSWER', 72, 10224, '2026-08-05 20:19:35.053972+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12293, 519, 123, 'f3155998-5738-4f78-b1ea-573ab5b43754', 'WRONG_ANSWER', 76, 10156, '2026-08-05 20:19:35.053971+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12295, 519, 125, '4f6a4d36-200b-41d2-a14e-08479ffb1495', 'WRONG_ANSWER', 73, 10184, '2026-08-05 20:19:35.053973+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12297, 519, 127, '25e52bf6-0066-47be-884e-8421b2c396c3', 'WRONG_ANSWER', 70, 10308, '2026-08-05 20:19:35.053975+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12296, 519, 126, 'e27984c1-c95d-478d-a0fc-d544fac0becc', 'WRONG_ANSWER', 70, 10344, '2026-08-05 20:19:35.053974+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12298, 519, 128, '5a1974a2-24fc-423c-ac9f-2f40c86a86e4', 'WRONG_ANSWER', 77, 10132, '2026-08-05 20:19:35.053975+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12299, 519, 129, '93d6c125-3083-4803-ae0f-392c91002677', 'WRONG_ANSWER', 67, 10272, '2026-08-05 20:19:35.053976+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12300, 519, 130, '8291d420-cce3-4200-8a71-2723352b4950', 'WRONG_ANSWER', 71, 10140, '2026-08-05 20:19:35.053977+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12302, 519, 132, '30c87e19-c81e-49b6-9386-89979f5d2297', 'WRONG_ANSWER', 70, 10208, '2026-08-05 20:19:35.053979+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12301, 519, 131, '98d5782a-436b-4942-8e06-c42b4bb52f0b', 'WRONG_ANSWER', 72, 10212, '2026-08-05 20:19:35.053978+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12303, 519, 133, 'a92fd6de-0855-4588-87c1-74b8417a27de', 'WRONG_ANSWER', 69, 10180, '2026-08-05 20:19:35.05398+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12304, 519, 134, 'c9d4de42-492e-4cd4-a5c4-5567f1d52bea', 'WRONG_ANSWER', 65, 10116, '2026-08-05 20:19:35.05398+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12305, 519, 135, 'b4857a3c-f127-4f15-b16c-3f4138b4cb78', 'WRONG_ANSWER', 73, 10420, '2026-08-05 20:19:35.053981+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12307, 519, 137, 'aae87bcc-a1c6-459b-be4a-375b7ddd62da', 'WRONG_ANSWER', 62, 9968, '2026-08-05 20:19:35.053983+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12306, 519, 136, '78c0c86d-4df2-4969-92d0-9adb58cff2d5', 'WRONG_ANSWER', 65, 10120, '2026-08-05 20:19:35.053982+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12308, 519, 138, '2dd25329-b695-4adc-9c6f-c9c4cabcaaab', 'WRONG_ANSWER', 78, 10276, '2026-08-05 20:19:35.053983+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (13229, 538, 454, '8b8aedec-e284-49af-b55f-147f777452fd', 'ACCEPTED', 131, 13136, '2026-08-09 10:03:32.765248+00', NULL, NULL, '50
');
INSERT INTO public.online_judge_submission_details VALUES (13225, 538, 450, '10359d61-47ff-4301-aad2-5a83129ea49a', 'ACCEPTED', 141, 12732, '2026-08-09 10:03:32.765227+00', NULL, NULL, '4
');
INSERT INTO public.online_judge_submission_details VALUES (13224, 538, 449, 'eb5b128d-648c-4c8c-8f37-56ebd911db54', 'ACCEPTED', 137, 12824, '2026-08-09 10:03:32.765194+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13227, 538, 452, '88bb9980-c831-4e74-af57-baffe5e97204', 'ACCEPTED', 131, 12744, '2026-08-09 10:03:32.765244+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13226, 538, 451, 'd833d40b-ec86-4a88-881d-0c8ee3be2c4a', 'ACCEPTED', 142, 12788, '2026-08-09 10:03:32.765241+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13228, 538, 453, 'aacd6cdd-fb5f-4960-b035-eb383e780761', 'ACCEPTED', 147, 12940, '2026-08-09 10:03:32.765246+00', NULL, NULL, '-3
');
INSERT INTO public.online_judge_submission_details VALUES (13231, 538, 456, 'ab0510ce-21a6-4d9c-9cfc-110787203558', 'ACCEPTED', 152, 12624, '2026-08-09 10:03:32.765251+00', NULL, NULL, '4
');
INSERT INTO public.online_judge_submission_details VALUES (13230, 538, 455, '649c0cb9-b61d-4740-9d19-ff29fc3aa025', 'ACCEPTED', 155, 12592, '2026-08-09 10:03:32.765249+00', NULL, NULL, '100
');
INSERT INTO public.online_judge_submission_details VALUES (13232, 538, 457, 'f9d592df-1002-4778-9b08-adeff2834430', 'ACCEPTED', 133, 12680, '2026-08-09 10:03:32.765253+00', NULL, NULL, '50
');
INSERT INTO public.online_judge_submission_details VALUES (13233, 538, 458, '4c76b3ca-3179-4a3a-b8ce-8a3f59563679', 'ACCEPTED', 133, 12604, '2026-08-09 10:03:32.765262+00', NULL, NULL, '6
');
INSERT INTO public.online_judge_submission_details VALUES (12214, 519, 26, 'ea7fda46-a814-4fb9-b9ab-a6e73c3baf06', 'WRONG_ANSWER', 63, 10220, '2026-08-05 20:19:35.053842+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (13234, 539, 399, '38ac49c2-0eba-4914-888a-c7860cf642bb', 'ACCEPTED', 152, 16840, '2026-08-10 17:50:08.438339+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13238, 539, 403, 'aba190de-47d1-4273-bfa1-97bf81acf9f4', 'ACCEPTED', 156, 13896, '2026-08-10 17:50:08.438355+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13235, 539, 400, '0327a8e0-a26f-499e-ad7d-f5e60bf0ff5e', 'ACCEPTED', 146, 13992, '2026-08-10 17:50:08.438353+00', NULL, NULL, '4
');
INSERT INTO public.online_judge_submission_details VALUES (13237, 539, 402, 'afb3d61c-fb58-414c-af6a-6b8bd659fdba', 'ACCEPTED', 147, 13652, '2026-08-10 17:50:08.438354+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13239, 539, 404, '7a83683a-6870-4b23-a726-48e07dfbdc4a', 'ACCEPTED', 138, 13000, '2026-08-10 17:50:08.438355+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13236, 539, 401, 'ae6dd054-5053-4f01-9294-d4210724a181', 'ACCEPTED', 140, 13196, '2026-08-10 17:50:08.438353+00', NULL, NULL, '6
');
INSERT INTO public.online_judge_submission_details VALUES (13242, 539, 407, 'c13d3b98-e6b9-44e2-a662-c444061f3a59', 'ACCEPTED', 142, 14240, '2026-08-10 17:50:08.438357+00', NULL, NULL, '6
');
INSERT INTO public.online_judge_submission_details VALUES (13240, 539, 405, 'cbede115-ad2b-4156-8f0a-cbca9506de61', 'ACCEPTED', 142, 12804, '2026-08-10 17:50:08.438356+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (13243, 539, 408, '106d1662-f66d-47fd-ad23-e6e95466af1c', 'ACCEPTED', 147, 12704, '2026-08-10 17:50:08.438358+00', NULL, NULL, '12
');
INSERT INTO public.online_judge_submission_details VALUES (13241, 539, 406, '99e28042-479c-4847-8221-67bc27126050', 'ACCEPTED', 135, 12516, '2026-08-10 17:50:08.438356+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (12314, 520, 26, 'a0d60ef9-4217-4b56-9451-029a3263624c', 'ACCEPTED', 6, 892, '2026-08-06 05:20:38.233699+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (12310, 520, 22, '9e46d11d-8a9b-4f60-a018-532dbb83185b', 'ACCEPTED', 5, 15140, '2026-08-06 05:20:38.233689+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (12316, 520, 28, 'c04c56c0-3782-4a2c-b67f-082da3b3aa3e', 'ACCEPTED', 5, 912, '2026-08-06 05:20:38.233703+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (12315, 520, 27, 'c0a7db90-0350-4de3-ab47-ebe0dc1c939f', 'ACCEPTED', 5, 968, '2026-08-06 05:20:38.233701+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12309, 520, 21, '81a49fba-479c-4745-b6c9-4257c34cbec8', 'ACCEPTED', 5, 3888, '2026-08-06 05:20:38.233672+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12313, 520, 25, 'ec510b5e-95f8-4de0-af05-66908fb5eab3', 'ACCEPTED', 4, 932, '2026-08-06 05:20:38.233697+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (12317, 520, 29, '371b8a65-7db8-49a1-8b30-2121e20b7f19', 'ACCEPTED', 5, 896, '2026-08-06 05:20:38.233705+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (12318, 520, 30, '83628725-4e87-41dc-ba66-5a9d10e66334', 'ACCEPTED', 5, 816, '2026-08-06 05:20:38.233707+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12320, 520, 32, 'd3da965c-cf0a-48ef-8e60-b06a8d28f1d1', 'ACCEPTED', 4, 1060, '2026-08-06 05:20:38.233711+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12322, 520, 34, '5bcf1984-1024-407b-83d2-4e06b2f46930', 'ACCEPTED', 4, 892, '2026-08-06 05:20:38.233715+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (12324, 520, 36, '03e74ea5-f55e-4b76-85a0-e928ab86597d', 'ACCEPTED', 4, 1604, '2026-08-06 05:20:38.233718+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (12325, 520, 37, '69ce456e-ea2e-4b81-ab10-d2a0f4111cf2', 'ACCEPTED', 4, 796, '2026-08-06 05:20:38.23372+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12321, 520, 33, '76a77166-79ec-4930-a88c-29c04441772d', 'ACCEPTED', 4, 872, '2026-08-06 05:20:38.233713+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (12326, 520, 38, '2249061c-3525-4f29-8f37-7cbc46e1f10e', 'ACCEPTED', 5, 812, '2026-08-06 05:20:38.233723+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (12327, 520, 57, 'c556d7b2-8672-47ae-a5de-7354bc58002f', 'ACCEPTED', 5, 792, '2026-08-06 05:20:38.233725+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (12328, 520, 58, 'f484c67b-6d00-46bb-9f6a-83d82f2c49fc', 'ACCEPTED', 4, 904, '2026-08-06 05:20:38.233726+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (12329, 520, 59, 'd1719d05-e508-4e03-8ba1-347e283eb900', 'ACCEPTED', 4, 868, '2026-08-06 05:20:38.233746+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (12330, 520, 60, '81cd4519-fb3e-4dcf-b193-d99ef294fad4', 'ACCEPTED', 5, 812, '2026-08-06 05:20:38.233749+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (12332, 520, 62, 'ffd3f4dd-cd96-426d-a410-9dbbe95dc12e', 'ACCEPTED', 4, 812, '2026-08-06 05:20:38.233753+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (12334, 520, 64, 'e9ed63bd-b2bd-4305-99fa-9ff0ab84f4bc', 'ACCEPTED', 4, 832, '2026-08-06 05:20:38.233756+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (12333, 520, 63, '3ab3ecbf-335a-4788-ba1c-52153b65d856', 'ACCEPTED', 5, 872, '2026-08-06 05:20:38.233755+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (12335, 520, 65, '749e4325-cd77-4dd7-873e-f13b6a3adc05', 'ACCEPTED', 5, 892, '2026-08-06 05:20:38.233759+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (12338, 520, 68, '9498d52d-9764-4482-a847-8172d59eeb48', 'ACCEPTED', 5, 804, '2026-08-06 05:20:38.23378+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (12336, 520, 66, 'cdadff55-67e8-4e0a-a878-b64ea0c931e9', 'ACCEPTED', 5, 792, '2026-08-06 05:20:38.233765+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (12340, 520, 70, '7da8b0b4-7daf-42be-a434-a58f425e6b2a', 'ACCEPTED', 4, 804, '2026-08-06 05:20:38.23379+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (12339, 520, 69, 'b3905039-f64d-4f31-ac0a-2433ddbde346', 'ACCEPTED', 4, 904, '2026-08-06 05:20:38.233786+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (12341, 520, 71, 'a0eaa855-0e1d-4783-a69b-5827c188e9e1', 'ACCEPTED', 4, 812, '2026-08-06 05:20:38.233799+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (12343, 520, 73, '6b189082-e109-4a48-9a2d-52abb39aef8f', 'ACCEPTED', 5, 896, '2026-08-06 05:20:38.233889+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (12342, 520, 72, '8b8278df-9872-47f5-9ccb-8d0452fc70cc', 'ACCEPTED', 4, 824, '2026-08-06 05:20:38.233804+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (12344, 520, 74, 'd201c88a-6294-4824-8c79-4569e6d91ef3', 'ACCEPTED', 4, 804, '2026-08-06 05:20:38.233894+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (12345, 520, 75, '10873a75-a102-4256-86c7-3b23d0dc8f6f', 'ACCEPTED', 5, 860, '2026-08-06 05:20:38.233896+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (12347, 520, 77, '1dfffbd0-f329-443f-9474-e903cfd8bc79', 'ACCEPTED', 5, 804, '2026-08-06 05:20:38.233901+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (12348, 520, 78, '2cd60d0f-8b88-4f28-8f3f-c7043320b012', 'ACCEPTED', 4, 872, '2026-08-06 05:20:38.234052+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (12349, 520, 79, 'a8a4b1e9-7dda-4dc7-8da6-b1441aad36f5', 'ACCEPTED', 4, 804, '2026-08-06 05:20:38.234067+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (12350, 520, 80, 'cfa4a748-2846-4442-9165-31cc4bae357a', 'ACCEPTED', 4, 888, '2026-08-06 05:20:38.234069+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (12352, 520, 82, '5798bc09-dc75-4889-bf61-b26ed8e77eed', 'ACCEPTED', 5, 788, '2026-08-06 05:20:38.234073+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (12353, 520, 83, '5d246222-1eab-46fd-a23a-2c795f828f86', 'ACCEPTED', 4, 808, '2026-08-06 05:20:38.234074+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (12355, 520, 85, '7a68f7eb-f0be-4647-85a9-f76936c1caa3', 'ACCEPTED', 4, 792, '2026-08-06 05:20:38.23408+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (12356, 520, 86, 'bd62ee02-bd95-4b19-9bff-0d6273de7bd4', 'ACCEPTED', 4, 872, '2026-08-06 05:20:38.234082+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (12357, 520, 87, '4ac294d2-b4f3-4e11-8352-d0406d04179a', 'ACCEPTED', 6, 788, '2026-08-06 05:20:38.234084+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (12358, 520, 88, '6583a3dc-74ba-4a8e-8c5e-cf2b11d24f22', 'ACCEPTED', 4, 840, '2026-08-06 05:20:38.234086+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (12359, 520, 89, '603fbfc6-3ac6-4527-bddd-3e97586779d8', 'ACCEPTED', 5, 788, '2026-08-06 05:20:38.234088+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (12360, 520, 90, '52b7b9ef-3156-4904-8554-e6197b67f5d0', 'ACCEPTED', 5, 868, '2026-08-06 05:20:38.23409+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (12361, 520, 91, '7a56912f-6e3f-428e-9bd2-7cc79029233d', 'ACCEPTED', 5, 864, '2026-08-06 05:20:38.234092+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (12363, 520, 93, 'c0dca8a5-49b6-4147-a667-29a1d86ad878', 'ACCEPTED', 4, 812, '2026-08-06 05:20:38.234096+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (12364, 520, 94, 'd113aa1c-c00c-4cfd-a886-aa2087192f38', 'ACCEPTED', 6, 800, '2026-08-06 05:20:38.234098+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (12365, 520, 95, '34badac3-cf75-45ee-b19d-4b0db9f17f63', 'ACCEPTED', 4, 824, '2026-08-06 05:20:38.234099+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (12366, 520, 96, 'f87ccd51-24d2-49c8-8b5e-0be28c98ced2', 'ACCEPTED', 4, 828, '2026-08-06 05:20:38.234102+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (12368, 520, 98, '39bf1afb-3df4-4a8f-ac2c-7ef26b5a1ef8', 'ACCEPTED', 4, 836, '2026-08-06 05:20:38.234106+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (12369, 520, 99, '2716ffab-49de-4ccc-a275-fa09ff41014d', 'ACCEPTED', 4, 896, '2026-08-06 05:20:38.234108+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (12370, 520, 100, 'a903066e-cec4-4de6-9424-95a328a8682c', 'ACCEPTED', 5, 788, '2026-08-06 05:20:38.235127+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (12371, 520, 101, 'e81c82fb-2cd4-4027-95d6-e968c17536ee', 'ACCEPTED', 5, 880, '2026-08-06 05:20:38.235144+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (12372, 520, 102, '7a7e8b70-77d3-4eb1-b359-62239502120d', 'ACCEPTED', 4, 848, '2026-08-06 05:20:38.235147+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (12373, 520, 103, '7df36a56-164e-478c-a3c5-36e7678f5504', 'ACCEPTED', 4, 796, '2026-08-06 05:20:38.23515+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (12375, 520, 105, '66ad843f-8c33-4298-90d3-54252739f3cf', 'ACCEPTED', 4, 884, '2026-08-06 05:20:38.235154+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (12376, 520, 106, 'fb310b48-2afb-4d1b-b5c0-98fd9804d83e', 'ACCEPTED', 4, 872, '2026-08-06 05:20:38.235156+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (12377, 520, 107, '0a304b80-4fa6-47b8-a4cd-2deff6d542f6', 'ACCEPTED', 5, 904, '2026-08-06 05:20:38.235157+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (12378, 520, 108, '41c6f6f9-4c47-4dca-a64f-c129f4330b95', 'ACCEPTED', 4, 860, '2026-08-06 05:20:38.235159+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (12311, 520, 23, 'ca0df2ed-c23b-4515-9a8e-c515041668f4', 'ACCEPTED', 4, 7792, '2026-08-06 05:20:38.233692+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12312, 520, 24, 'f9fa611f-9b80-41c0-a6fd-544375c7039f', 'ACCEPTED', 4, 7096, '2026-08-06 05:20:38.233695+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12319, 520, 31, '2921b617-2815-450b-ba66-38bd707e637b', 'ACCEPTED', 4, 876, '2026-08-06 05:20:38.233709+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (12331, 520, 61, '919375fc-634a-4cd1-be4d-3b2679e94697', 'ACCEPTED', 4, 892, '2026-08-06 05:20:38.233751+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (12337, 520, 67, 'e9f93dad-998f-40a8-8857-31d46cc60e66', 'ACCEPTED', 5, 820, '2026-08-06 05:20:38.233771+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (12379, 520, 109, '31790c04-665d-4aca-87c2-6c8eae004e04', 'ACCEPTED', 5, 848, '2026-08-06 05:20:38.235161+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (12380, 520, 110, 'd86e5e7f-57b4-480d-a817-490bed3f46bd', 'ACCEPTED', 5, 848, '2026-08-06 05:20:38.235162+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (12381, 520, 111, '47a7156f-4085-4bd5-bfeb-69f900b1fe79', 'ACCEPTED', 5, 812, '2026-08-06 05:20:38.235164+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (12382, 520, 112, 'cafc841f-c819-40fe-83c6-232c3e014244', 'ACCEPTED', 4, 792, '2026-08-06 05:20:38.235166+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (12383, 520, 113, 'a512b961-dd97-4773-a321-9a8b68918cda', 'ACCEPTED', 4, 792, '2026-08-06 05:20:38.235168+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (12384, 520, 114, 'fe80bbf7-141f-474c-a777-ad52875016f2', 'ACCEPTED', 5, 840, '2026-08-06 05:20:38.235171+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (12385, 520, 115, '35f87e29-b714-409f-919c-f1a82e4aa266', 'ACCEPTED', 5, 792, '2026-08-06 05:20:38.235172+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (12386, 520, 116, '7d666a34-f92a-4861-8ef4-024295cdba17', 'ACCEPTED', 5, 868, '2026-08-06 05:20:38.235174+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (12388, 520, 118, 'fbf8aae5-7f4c-44c3-aeb3-0db67563c716', 'ACCEPTED', 5, 788, '2026-08-06 05:20:38.235178+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (12387, 520, 117, 'ec71a8c7-df46-45a4-9692-0f3e34e16aa3', 'ACCEPTED', 6, 796, '2026-08-06 05:20:38.235176+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (12389, 520, 119, 'c278558d-2555-4a83-ac11-6c77a6b95e81', 'ACCEPTED', 5, 792, '2026-08-06 05:20:38.23518+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (12390, 520, 120, '9e204a0a-f09b-47db-931c-faed124e4c59', 'ACCEPTED', 5, 844, '2026-08-06 05:20:38.235181+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (12391, 520, 121, 'd8db4fa1-b834-4c24-984c-f37d6ec19f80', 'ACCEPTED', 5, 808, '2026-08-06 05:20:38.235183+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (12392, 520, 122, '1975fa96-e54b-4551-8cb7-5807841d6fcc', 'ACCEPTED', 6, 872, '2026-08-06 05:20:38.235187+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (12394, 520, 124, '8242ec05-dd96-434f-902f-93db3ba02f57', 'ACCEPTED', 4, 944, '2026-08-06 05:20:38.235191+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (12393, 520, 123, '8b9d19c8-ebed-4332-b420-f925b580fa01', 'ACCEPTED', 4, 1616, '2026-08-06 05:20:38.235189+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (12397, 520, 127, '7191cf31-91ab-4ed1-aa8f-ab28d3ace584', 'ACCEPTED', 5, 840, '2026-08-06 05:20:38.235196+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12395, 520, 125, 'e9e37253-66e4-464b-8714-e05e6ea6da4e', 'ACCEPTED', 5, 2536, '2026-08-06 05:20:38.235192+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (12396, 520, 126, 'fe5b9770-a161-41c0-982e-9b4bf96beb2b', 'ACCEPTED', 5, 812, '2026-08-06 05:20:38.235195+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (12398, 520, 128, 'fe4305b2-74df-4a83-9393-3a15d110d522', 'ACCEPTED', 5, 1216, '2026-08-06 05:20:38.235198+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (12401, 520, 131, 'ff7fb601-7db6-4389-84f9-f8ea20d9ee55', 'ACCEPTED', 6, 972, '2026-08-06 05:20:38.235219+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (12399, 520, 129, '12a8edd0-bbfc-4dc9-b2bb-1a39abd1cd64', 'ACCEPTED', 4, 792, '2026-08-06 05:20:38.235215+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (12403, 520, 133, '69966826-c5f5-46eb-982f-68f5f43aad4c', 'ACCEPTED', 5, 848, '2026-08-06 05:20:38.235222+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (12400, 520, 130, '6abb4fde-f367-4fff-8300-ba1a09399705', 'ACCEPTED', 5, 864, '2026-08-06 05:20:38.235217+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (12402, 520, 132, 'aa87e399-1a39-4851-a590-1f1c30cd35a5', 'ACCEPTED', 4, 808, '2026-08-06 05:20:38.23522+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (12404, 520, 134, '7f190754-4100-435b-a093-ad21bb1a3a34', 'ACCEPTED', 5, 844, '2026-08-06 05:20:38.235224+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (12405, 520, 135, 'dcd316e3-298f-4431-98c5-2fb0e38aa4d6', 'ACCEPTED', 5, 888, '2026-08-06 05:20:38.235226+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12406, 520, 136, 'a4c79155-1c95-4bf3-8769-ddaa544e32f0', 'ACCEPTED', 4, 820, '2026-08-06 05:20:38.235228+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (12408, 520, 138, '75abc200-090d-42b3-8561-4206fda2b459', 'ACCEPTED', 5, 820, '2026-08-06 05:20:38.235232+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (12407, 520, 137, 'a78cb802-fead-4e0e-a42b-0eccc4b14468', 'ACCEPTED', 4, 924, '2026-08-06 05:20:38.235229+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (13249, 540, 424, '8b06e053-8cd3-4df7-a66a-dac0c916b579', 'ACCEPTED', 5, 3792, '2026-08-14 06:28:57.938829+00', NULL, NULL, '13
');
INSERT INTO public.online_judge_submission_details VALUES (13246, 540, 421, '5c8ce324-9c84-4665-8f0a-d02c1c1de3e5', 'ACCEPTED', 4, 876, '2026-08-14 06:28:57.938799+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (13245, 540, 420, '476d78cf-17b8-46e3-ab5f-9aae80c1f025', 'ACCEPTED', 4, 1008, '2026-08-14 06:28:57.938766+00', NULL, NULL, '2
');
INSERT INTO public.online_judge_submission_details VALUES (13247, 540, 422, '6e1ff736-3d21-4bbf-b8a0-e37b46a683a9', 'ACCEPTED', 4, 880, '2026-08-14 06:28:57.938802+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13244, 540, 419, 'fae9b889-262e-455c-847e-c777b7ef2f69', 'ACCEPTED', 4, 9012, '2026-08-14 06:28:57.938749+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13248, 540, 423, 'fe8f072b-80e9-4201-8d24-f91f32b2d2ea', 'ACCEPTED', 5, 864, '2026-08-14 06:28:57.938803+00', NULL, NULL, '8
');
INSERT INTO public.online_judge_submission_details VALUES (13250, 540, 425, '78dcd35c-88c2-4f92-97c0-819e9c968dee', 'ACCEPTED', 4, 800, '2026-08-14 06:28:57.938843+00', NULL, NULL, '89
');
INSERT INTO public.online_judge_submission_details VALUES (13251, 540, 426, '1fd00904-70a3-4b6f-95b6-d1215559681e', 'ACCEPTED', 4, 800, '2026-08-14 06:28:57.938845+00', NULL, NULL, '987
');
INSERT INTO public.online_judge_submission_details VALUES (13252, 540, 427, '566301ea-d2bf-4978-89b4-ff8d067cc385', 'ACCEPTED', 5, 848, '2026-08-14 06:28:57.938848+00', NULL, NULL, '10946
');
INSERT INTO public.online_judge_submission_details VALUES (13253, 540, 428, '3c474907-a967-43b6-93b6-3dc0aaba4013', 'ACCEPTED', 5, 892, '2026-08-14 06:28:57.938849+00', NULL, NULL, '1346269
');
INSERT INTO public.online_judge_submission_details VALUES (12323, 520, 35, '9cbbc14f-e65d-443d-9094-40708c15f8bb', 'ACCEPTED', 4, 828, '2026-08-06 05:20:38.233716+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (13255, 541, 6, '10eb784c-9e8c-4d1a-b0cc-203db4a3d7f7', 'ACCEPTED', 112, 34052, '2026-08-14 17:04:34.561454+00', NULL, NULL, 'NO
');
INSERT INTO public.online_judge_submission_details VALUES (13254, 541, 5, '2d132743-cf7d-4bc8-af7e-5352d61eb91b', 'ACCEPTED', 124, 32748, '2026-08-14 17:04:34.561439+00', NULL, NULL, 'YES
');
INSERT INTO public.online_judge_submission_details VALUES (13261, 542, 404, '2886fe3b-9dbf-4b29-8eb6-a5d04d8ab373', 'ACCEPTED', 129, 12976, '2026-08-14 17:04:44.261267+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13259, 542, 402, '2e0f3d90-bd86-4f1e-89b6-cacaf405dd67', 'ACCEPTED', 130, 12668, '2026-08-14 17:04:44.261263+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13260, 542, 403, '7e1f7e05-0acd-442b-8253-4a75e47c1f54', 'ACCEPTED', 136, 12668, '2026-08-14 17:04:44.261265+00', NULL, NULL, '1
');
INSERT INTO public.online_judge_submission_details VALUES (13257, 542, 400, 'ead09281-e670-4176-b67f-dc8673831767', 'ACCEPTED', 119, 12664, '2026-08-14 17:04:44.261259+00', NULL, NULL, '4
');
INSERT INTO public.online_judge_submission_details VALUES (13256, 542, 399, 'fe4a18c5-20a3-4e10-b5b0-275b2fa34bb7', 'ACCEPTED', 122, 12592, '2026-08-14 17:04:44.261253+00', NULL, NULL, '5
');
INSERT INTO public.online_judge_submission_details VALUES (13258, 542, 401, 'e3099513-5db4-433a-8d91-2e5b06de37b1', 'ACCEPTED', 118, 12456, '2026-08-14 17:04:44.261261+00', NULL, NULL, '6
');
INSERT INTO public.online_judge_submission_details VALUES (13263, 542, 406, '4ab9a7f8-6513-4317-8b31-269bd77af2cb', 'ACCEPTED', 123, 12576, '2026-08-14 17:04:44.261271+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (13262, 542, 405, 'fa4daf25-4327-4806-bc7f-5068734aca2b', 'ACCEPTED', 127, 12852, '2026-08-14 17:04:44.261269+00', NULL, NULL, '3
');
INSERT INTO public.online_judge_submission_details VALUES (13265, 542, 408, 'a911e84d-8d8f-4781-a28c-3f3dddfa776c', 'ACCEPTED', 126, 12540, '2026-08-14 17:04:44.261274+00', NULL, NULL, '12
');
INSERT INTO public.online_judge_submission_details VALUES (13264, 542, 407, '10e0ef05-1577-4038-892b-aa443c0f9c45', 'ACCEPTED', 121, 12564, '2026-08-14 17:04:44.261273+00', NULL, NULL, '6
');
INSERT INTO public.online_judge_submission_details VALUES (12346, 520, 76, '2cb9d622-5a80-43e9-8198-f59e248116f8', 'ACCEPTED', 4, 844, '2026-08-06 05:20:38.233899+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (12351, 520, 81, 'ba57c08c-cd9e-448f-92ff-34ca203a00a4', 'ACCEPTED', 5, 832, '2026-08-06 05:20:38.234071+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (12354, 520, 84, 'da2a7071-bb88-4190-bfbe-49099b80a492', 'ACCEPTED', 4, 828, '2026-08-06 05:20:38.234076+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (12362, 520, 92, '5c762c8f-7cee-4431-9f52-1107057b387c', 'ACCEPTED', 5, 812, '2026-08-06 05:20:38.234094+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (12367, 520, 97, 'e418405c-7589-4460-8d53-0521c9b3439a', 'ACCEPTED', 5, 800, '2026-08-06 05:20:38.234104+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (12374, 520, 104, '5187e2ab-fdfc-4212-b260-c59be38abaaf', 'ACCEPTED', 4, 792, '2026-08-06 05:20:38.235152+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (12410, 521, 22, 'f688e6ba-c56b-4c1e-a7ae-0c09e507b551', 'ACCEPTED', 4, 816, '2026-08-06 05:21:46.421236+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (12412, 521, 24, '91790628-6d92-44a9-a5a9-d837e3e44b2e', 'ACCEPTED', 4, 1328, '2026-08-06 05:21:46.42124+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12411, 521, 23, '291ab03e-1525-49c6-adf1-520e963f6595', 'ACCEPTED', 4, 944, '2026-08-06 05:21:46.421238+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12413, 521, 25, '596a63ce-f2fd-44e0-bd47-60ced3323a70', 'ACCEPTED', 4, 840, '2026-08-06 05:21:46.421241+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (12418, 521, 30, '420f0da1-cd90-4a35-a337-2801518549ec', 'ACCEPTED', 4, 3392, '2026-08-06 05:21:46.421249+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12417, 521, 29, '18734051-8f18-4b8b-8e99-8a700cb8cc01', 'ACCEPTED', 4, 796, '2026-08-06 05:21:46.421247+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (12416, 521, 28, 'ceaa9c71-b0e2-43b9-9731-ef8acb6a876c', 'ACCEPTED', 4, 1084, '2026-08-06 05:21:46.421246+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (12419, 521, 31, 'e8427fef-e467-4077-a858-bbbfa67216e9', 'ACCEPTED', 4, 1240, '2026-08-06 05:21:46.421252+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (12420, 521, 32, 'd655328a-6d82-49a2-a9da-2ce1a4d50710', 'ACCEPTED', 5, 940, '2026-08-06 05:21:46.421254+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12422, 521, 34, '38b3d7ac-cec7-43bf-89f1-ba3b4bcfd45f', 'ACCEPTED', 5, 1744, '2026-08-06 05:21:46.421256+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (12423, 521, 35, '543376b7-6970-496a-a6d1-96ecbc5427dc', 'ACCEPTED', 4, 896, '2026-08-06 05:21:46.421261+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (12421, 521, 33, '71854663-39c6-45ae-8b7d-ae391a3282b4', 'ACCEPTED', 4, 856, '2026-08-06 05:21:46.421255+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (12425, 521, 37, 'eb23d5af-ef3f-4ec4-887f-5a3990331bdc', 'ACCEPTED', 5, 828, '2026-08-06 05:21:46.421265+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12426, 521, 38, '50a4e351-6d6b-4993-ba9a-b82fc03de240', 'ACCEPTED', 5, 860, '2026-08-06 05:21:46.421298+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (12428, 521, 58, '406521f3-e27b-47f3-a233-b5bf5d4b5251', 'ACCEPTED', 5, 868, '2026-08-06 05:21:46.421307+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (12429, 521, 59, '847e6945-46c0-4583-abc8-5e22d437c55e', 'ACCEPTED', 4, 880, '2026-08-06 05:21:46.421309+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (12427, 521, 57, '567d1a51-65b9-458b-a98e-fcf2576988cb', 'ACCEPTED', 4, 872, '2026-08-06 05:21:46.421302+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (12432, 521, 62, '574dd6b2-4209-499d-bc70-e78d3c29d190', 'ACCEPTED', 4, 888, '2026-08-06 05:21:46.421319+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (12430, 521, 60, '459a489f-d554-4045-8c1e-2772fa2ef79b', 'ACCEPTED', 5, 776, '2026-08-06 05:21:46.42131+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (12431, 521, 61, '3791bf8d-e5fc-4b57-afd8-8c2a09275839', 'ACCEPTED', 5, 796, '2026-08-06 05:21:46.421315+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (12436, 521, 66, 'ef3cdf4c-01b5-4568-9761-932a194399a1', 'ACCEPTED', 5, 784, '2026-08-06 05:21:46.421334+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (12435, 521, 65, 'bc7bc308-cde0-4f9a-8ea5-8dc2ef8a60e4', 'ACCEPTED', 5, 816, '2026-08-06 05:21:46.421323+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (12434, 521, 64, 'b4becbba-2145-4b25-bc70-58bb25ac7ec0', 'ACCEPTED', 4, 872, '2026-08-06 05:21:46.421322+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (12437, 521, 67, '7c561d04-ca61-4d3f-b9ef-41c7d95cb4fd', 'ACCEPTED', 4, 852, '2026-08-06 05:21:46.421338+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (12438, 521, 68, '36518fbd-c991-4918-8244-bd9a4e117b42', 'ACCEPTED', 5, 836, '2026-08-06 05:21:46.42134+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (12441, 521, 71, '69961ee4-6691-4cd3-bc41-ea88cd56273d', 'ACCEPTED', 4, 804, '2026-08-06 05:21:46.421347+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (12440, 521, 70, '5b216129-5d66-4303-b46e-8e256b8042ec', 'ACCEPTED', 4, 840, '2026-08-06 05:21:46.421346+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (12444, 521, 74, '4c1e1342-a219-44e2-801e-fdfe591b551e', 'ACCEPTED', 5, 792, '2026-08-06 05:21:46.421352+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (12443, 521, 73, '37d953f2-0eea-4c55-91db-ffb6f2985004', 'ACCEPTED', 5, 848, '2026-08-06 05:21:46.42135+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (12442, 521, 72, 'd082af26-2293-4a85-811d-902e72bd878a', 'ACCEPTED', 5, 852, '2026-08-06 05:21:46.421348+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (12445, 521, 75, '8d97d3d3-23b8-456f-a327-061228173841', 'ACCEPTED', 6, 804, '2026-08-06 05:21:46.421378+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (12447, 521, 77, '6525b1d2-d5dd-4a5e-9429-c84dc21abbb5', 'ACCEPTED', 5, 796, '2026-08-06 05:21:46.421384+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (12448, 521, 78, '70bffd8f-ac65-4b46-a23d-9ff6141c596e', 'ACCEPTED', 4, 796, '2026-08-06 05:21:46.421385+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (12450, 521, 80, '76b11b31-58b0-4aed-87dc-4cb8335070f1', 'ACCEPTED', 4, 856, '2026-08-06 05:21:46.421389+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (12449, 521, 79, '25a62661-6b1b-419c-99a6-7a1d26ea8828', 'ACCEPTED', 4, 856, '2026-08-06 05:21:46.421387+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (12451, 521, 81, '2fc7d205-1c62-44cc-87ad-64d23795e367', 'ACCEPTED', 4, 884, '2026-08-06 05:21:46.42139+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (12456, 521, 86, '87159b3c-7ff4-4f1d-9783-ac63c40ec153', 'ACCEPTED', 4, 788, '2026-08-06 05:21:46.421399+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (12453, 521, 83, 'c345c3d5-d241-4af3-a7a7-f116e957a2cf', 'ACCEPTED', 4, 876, '2026-08-06 05:21:46.421393+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (12454, 521, 84, '46494d3d-ea8b-4d92-b494-1194764c2b98', 'ACCEPTED', 4, 880, '2026-08-06 05:21:46.421395+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (12455, 521, 85, '6ca46e85-89b3-4d19-906a-271e9a3a9d15', 'ACCEPTED', 5, 820, '2026-08-06 05:21:46.421397+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (12458, 521, 88, 'e1a44c32-78a6-414a-8940-e6a2dbc00e10', 'ACCEPTED', 5, 848, '2026-08-06 05:21:46.421403+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (12460, 521, 90, '2f116c84-dfa7-465d-8332-5401511bcd1b', 'ACCEPTED', 4, 796, '2026-08-06 05:21:46.421415+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (12459, 521, 89, 'acf177ca-bc7e-4561-87b0-3f00c18a7949', 'ACCEPTED', 4, 816, '2026-08-06 05:21:46.421413+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (12461, 521, 91, 'eefb280e-120d-4ec4-8dda-4988f4e68730', 'ACCEPTED', 4, 876, '2026-08-06 05:21:46.421417+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (12462, 521, 92, '3a0af19e-274e-4dc9-872a-f2d59f3c7ec5', 'ACCEPTED', 4, 792, '2026-08-06 05:21:46.42142+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (12464, 521, 94, '2e08324d-befa-4880-b061-393eae620791', 'ACCEPTED', 4, 812, '2026-08-06 05:21:46.421423+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (12465, 521, 95, 'a7987ef2-ae62-4691-a476-dc66a66e77da', 'ACCEPTED', 4, 888, '2026-08-06 05:21:46.421425+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (12466, 521, 96, '3f2527da-6548-40e9-8a0a-ebf8183a817f', 'ACCEPTED', 5, 856, '2026-08-06 05:21:46.421426+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (12467, 521, 97, '36a51e6a-9fc0-4fcb-ade8-518c8f977db2', 'ACCEPTED', 4, 796, '2026-08-06 05:21:46.421428+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (12469, 521, 99, '2afbe063-31d3-481f-b5f4-c3ca49ad2684', 'ACCEPTED', 5, 836, '2026-08-06 05:21:46.421446+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (12470, 521, 100, 'c9317a40-b4f5-45a7-b00f-e18207e7e11e', 'ACCEPTED', 6, 820, '2026-08-06 05:21:46.421448+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (12471, 521, 101, 'e17f2632-5820-4d5f-9297-8f73b42454b5', 'ACCEPTED', 5, 856, '2026-08-06 05:21:46.42145+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (12414, 521, 26, 'e9afc20c-682a-4b17-8b6e-86a63112d755', 'ACCEPTED', 4, 1060, '2026-08-06 05:21:46.421243+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (12415, 521, 27, '0c309f2a-ab33-4aed-b446-c3bf38f7225e', 'ACCEPTED', 4, 1036, '2026-08-06 05:21:46.421245+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12424, 521, 36, '52c6adfc-4911-45b4-82d1-cfe9de62cf1c', 'ACCEPTED', 4, 800, '2026-08-06 05:21:46.421263+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (12433, 521, 63, 'effcf477-e0a6-4a5a-bb77-6c68dbf30954', 'ACCEPTED', 5, 872, '2026-08-06 05:21:46.421321+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (12439, 521, 69, 'c4e60dd2-4932-44ff-aa87-cf266f03a222', 'ACCEPTED', 4, 828, '2026-08-06 05:21:46.421341+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (12446, 521, 76, 'dfc71151-dcdb-4aa6-93b9-561a8aa0929e', 'ACCEPTED', 4, 812, '2026-08-06 05:21:46.421383+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (12452, 521, 82, 'a37f1839-508d-4244-8c8f-41e7225e7d57', 'ACCEPTED', 4, 800, '2026-08-06 05:21:46.421392+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (12457, 521, 87, '92ce2910-3f76-43c3-8e0d-20e68b326080', 'ACCEPTED', 5, 828, '2026-08-06 05:21:46.4214+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (12463, 521, 93, '274ec36c-dcad-42f0-bcd1-da553a6140e1', 'ACCEPTED', 4, 792, '2026-08-06 05:21:46.421422+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (12468, 521, 98, 'a7b86e3d-af35-4c3c-a28d-9635a29c82a5', 'ACCEPTED', 5, 796, '2026-08-06 05:21:46.421429+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (12473, 521, 103, '7a8544c4-7f21-4460-8d14-373c411576af', 'ACCEPTED', 4, 860, '2026-08-06 05:21:46.421453+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (12472, 521, 102, '394528ad-d9e0-483e-bfb7-ee241e1bb3dd', 'ACCEPTED', 4, 784, '2026-08-06 05:21:46.421451+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (12474, 521, 104, '065bc5cd-8878-45aa-85dd-94f97e8c8aa3', 'ACCEPTED', 5, 796, '2026-08-06 05:21:46.421454+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (12476, 521, 106, '5fca1a77-bf05-4f5e-b46e-30f2fc88511f', 'ACCEPTED', 6, 848, '2026-08-06 05:21:46.421457+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (12475, 521, 105, 'd2c78615-b3f4-4d18-a55c-fb6b076e7136', 'ACCEPTED', 5, 804, '2026-08-06 05:21:46.421456+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (12477, 521, 107, '6fcb5cfc-3357-4f71-9ab0-dfb2b3517db5', 'ACCEPTED', 5, 884, '2026-08-06 05:21:46.421458+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (12479, 521, 109, '836e8e19-804d-47d7-9ad5-759f5023b2d8', 'ACCEPTED', 5, 888, '2026-08-06 05:21:46.421461+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (12478, 521, 108, 'c126a48c-1dfa-459a-97b8-a96351f29b46', 'ACCEPTED', 4, 820, '2026-08-06 05:21:46.42146+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (12480, 521, 110, '5e293538-012d-478b-bfea-26e41ef49308', 'ACCEPTED', 5, 868, '2026-08-06 05:21:46.421462+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (12482, 521, 112, '53f55de4-889c-4293-9d94-28f03751b840', 'ACCEPTED', 6, 868, '2026-08-06 05:21:46.421465+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (12481, 521, 111, 'b57ca334-00b6-4f01-af51-9ef877717d8c', 'ACCEPTED', 6, 804, '2026-08-06 05:21:46.421464+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (12484, 521, 114, '565fd8a6-a5f9-4567-a599-371bce81679b', 'ACCEPTED', 5, 852, '2026-08-06 05:21:46.421469+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (12485, 521, 115, 'eeee62f9-9c52-480c-b5cb-f2381ce841b2', 'ACCEPTED', 4, 804, '2026-08-06 05:21:46.42147+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (12486, 521, 116, '506ba3af-c9f7-479f-8a47-e58d54d210c3', 'ACCEPTED', 4, 808, '2026-08-06 05:21:46.421472+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (12483, 521, 113, '08248d16-2c4f-4adb-9b95-f4faec84f004', 'ACCEPTED', 5, 860, '2026-08-06 05:21:46.421467+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (12487, 521, 117, '89eb1055-92b8-4402-8b2f-a59868f55960', 'ACCEPTED', 4, 856, '2026-08-06 05:21:46.421473+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (12488, 521, 118, '22b95c1a-71f9-4e10-a8c5-51833f16eb79', 'ACCEPTED', 4, 868, '2026-08-06 05:21:46.421475+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (12489, 521, 119, 'c4598a22-575f-4388-a3d7-e04d4fbcba16', 'ACCEPTED', 4, 856, '2026-08-06 05:21:46.421476+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (12490, 521, 120, '3d552198-7e30-4343-9e28-03c67672d168', 'ACCEPTED', 4, 792, '2026-08-06 05:21:46.421477+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (12491, 521, 121, '1a764226-8e9c-443c-b6b4-1e02452081c9', 'ACCEPTED', 4, 840, '2026-08-06 05:21:46.421479+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (12492, 521, 122, '368964be-9f42-42b3-ba22-db0d658d3b08', 'ACCEPTED', 4, 804, '2026-08-06 05:21:46.42148+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (12493, 521, 123, 'a6b8ffdf-c9a6-4797-aaf6-3d9669edfe7c', 'ACCEPTED', 6, 840, '2026-08-06 05:21:46.421481+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (12494, 521, 124, '27d7dfe7-b313-4763-a9d2-cd81105999a2', 'ACCEPTED', 4, 832, '2026-08-06 05:21:46.421483+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (12495, 521, 125, '8d8b42b5-61be-4991-835f-d91b535a7a04', 'ACCEPTED', 5, 892, '2026-08-06 05:21:46.421485+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (12496, 521, 126, 'b6ef2084-3cbf-48bb-bdfc-2e907ec4bea1', 'ACCEPTED', 5, 796, '2026-08-06 05:21:46.421486+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (12498, 521, 128, '533186a0-8ac0-4048-880c-35f0a95a1023', 'ACCEPTED', 6, 888, '2026-08-06 05:21:46.421489+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (12497, 521, 127, 'db8906cd-429b-41ee-872a-5f8ad0f75724', 'ACCEPTED', 5, 896, '2026-08-06 05:21:46.421488+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12499, 521, 129, '0dd2f6bb-8273-468a-9109-603ed9886bc8', 'ACCEPTED', 5, 852, '2026-08-06 05:21:46.421512+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (12500, 521, 130, '737b391d-b16e-4969-a2e8-334a4b725364', 'ACCEPTED', 5, 796, '2026-08-06 05:21:46.421515+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (12501, 521, 131, 'aa7b23ab-4a5b-47ed-9247-d248f08cc300', 'ACCEPTED', 5, 852, '2026-08-06 05:21:46.421516+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (12502, 521, 132, '9e95f1a7-8dea-46a1-83ca-f7db627ace7f', 'ACCEPTED', 4, 804, '2026-08-06 05:21:46.421521+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (12503, 521, 133, '5a8a106b-e0b8-48b1-862b-129c40a12350', 'ACCEPTED', 5, 876, '2026-08-06 05:21:46.421525+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (12504, 521, 134, '7a14f696-1353-4698-9d56-60a649c86e92', 'ACCEPTED', 5, 796, '2026-08-06 05:21:46.421526+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (12505, 521, 135, '3257c969-f804-48e8-bb56-c3ec5147c344', 'ACCEPTED', 4, 792, '2026-08-06 05:21:46.421528+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12506, 521, 136, '68b4a1bb-ee32-4b1d-a49b-92f02092cac9', 'ACCEPTED', 4, 836, '2026-08-06 05:21:46.421533+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (12507, 521, 137, 'cecf542f-391a-48a6-ae82-3ebf61e3c1bc', 'ACCEPTED', 5, 980, '2026-08-06 05:21:46.421538+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (12508, 521, 138, '1f11bf5d-48bf-4d22-a183-6cd367143001', 'ACCEPTED', 6, 924, '2026-08-06 05:21:46.42154+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (12409, 521, 21, 'ead3a88e-04b4-4828-9738-ae862ec2a571', 'ACCEPTED', 4, 1680, '2026-08-06 05:21:46.421229+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12511, 522, 23, '8782e167-6f5b-49be-851a-4678776771b4', 'ACCEPTED', 5, 836, '2026-08-06 09:01:16.102716+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12513, 522, 25, 'a0391809-e8f5-4764-81a4-efffcf9ecd52', 'ACCEPTED', 4, 816, '2026-08-06 09:01:16.102721+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (12510, 522, 22, 'f694f571-c135-4499-8909-a8e4f96d6e88', 'ACCEPTED', 4, 848, '2026-08-06 09:01:16.102712+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (12514, 522, 26, '227291e6-eddf-4383-9466-f2390f733098', 'ACCEPTED', 4, 804, '2026-08-06 09:01:16.102723+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (12517, 522, 29, '29aa72a2-3da2-4e76-a3f0-8d3047837eab', 'ACCEPTED', 4, 880, '2026-08-06 09:01:16.10273+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (12515, 522, 27, '6bfc7eb6-b468-470c-80e0-3a361354f425', 'ACCEPTED', 4, 828, '2026-08-06 09:01:16.102726+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12518, 522, 30, '7cae412f-154a-4b3e-84db-5e931ab202e1', 'ACCEPTED', 5, 808, '2026-08-06 09:01:16.102732+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12516, 522, 28, '69a59462-03cb-48a6-b053-476fa76dfa30', 'ACCEPTED', 5, 876, '2026-08-06 09:01:16.102728+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (12520, 522, 32, 'c5faec11-8db1-49a3-98d0-629400f68d8f', 'ACCEPTED', 4, 912, '2026-08-06 09:01:16.102737+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12523, 522, 35, '62d7f76e-8826-4ff5-b02e-70f355b9fd9a', 'ACCEPTED', 5, 848, '2026-08-06 09:01:16.102743+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (12521, 522, 33, '58b6e2be-45b9-47ca-8d58-4fd2f63e7da3', 'ACCEPTED', 4, 796, '2026-08-06 09:01:16.102739+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (12522, 522, 34, 'cf958f5c-140c-4b08-a75e-ae8e27deeede', 'ACCEPTED', 4, 880, '2026-08-06 09:01:16.102741+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (12524, 522, 36, 'ef71e6ab-6ca2-4d71-82c7-ca1cd4d952d0', 'ACCEPTED', 4, 860, '2026-08-06 09:01:16.102745+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (12526, 522, 38, '65040231-5a6a-4083-a861-33770839da15', 'ACCEPTED', 6, 836, '2026-08-06 09:01:16.10275+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (12527, 522, 57, '8204f6a5-fa09-4643-8e0f-94ed7f374a7a', 'ACCEPTED', 4, 860, '2026-08-06 09:01:16.102752+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (12529, 522, 59, 'cea6b3eb-d66a-47ea-87c2-4d5eac16cd9b', 'ACCEPTED', 4, 880, '2026-08-06 09:01:16.102756+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (12528, 522, 58, '45d9567f-8aed-4999-8533-83d7587daa14', 'ACCEPTED', 4, 804, '2026-08-06 09:01:16.102754+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (12530, 522, 60, 'bbec71a7-45e0-46dc-9a18-282182e2d5d5', 'ACCEPTED', 4, 852, '2026-08-06 09:01:16.102758+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (12531, 522, 61, '867ff5b1-3a37-4347-837a-5132feabfaa6', 'ACCEPTED', 4, 872, '2026-08-06 09:01:16.10276+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (12533, 522, 63, 'c8139a10-69c6-4e5f-9f0a-83ae685f7e0a', 'ACCEPTED', 5, 868, '2026-08-06 09:01:16.102764+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (12534, 522, 64, 'b778fe1f-b5dd-4e69-8966-a58c6a907867', 'ACCEPTED', 5, 788, '2026-08-06 09:01:16.102766+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (12535, 522, 65, '93ad192b-3a78-4836-881c-1514656aec48', 'ACCEPTED', 5, 880, '2026-08-06 09:01:16.102768+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (12536, 522, 66, 'e406912c-3983-4649-95ce-d7cffd1a30f3', 'ACCEPTED', 4, 864, '2026-08-06 09:01:16.10277+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (12537, 522, 67, '00e040ac-849e-4fd3-af85-f2cf3cfa5b3b', 'ACCEPTED', 4, 900, '2026-08-06 09:01:16.102773+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (12541, 522, 71, 'f130b178-3792-4733-ac49-7176d82e8cd3', 'ACCEPTED', 5, 796, '2026-08-06 09:01:16.102783+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (12539, 522, 69, '9316d95a-a571-4188-ba2f-a423dc5ef132', 'ACCEPTED', 5, 864, '2026-08-06 09:01:16.102779+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (12540, 522, 70, '7f6b9f0f-c64f-4619-a3ec-6ad91258b47b', 'ACCEPTED', 5, 900, '2026-08-06 09:01:16.102781+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (12543, 522, 73, 'efa943c5-e9d0-4080-b2fa-aa00a769b5ae', 'ACCEPTED', 4, 896, '2026-08-06 09:01:16.102788+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (12542, 522, 72, 'c18fe01f-ceef-4806-94b4-fd3934352734', 'ACCEPTED', 6, 900, '2026-08-06 09:01:16.102786+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (12544, 522, 74, 'a2fa9b4e-f7d5-46e1-af17-096ac13171de', 'ACCEPTED', 4, 848, '2026-08-06 09:01:16.10279+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (12545, 522, 75, '8c118915-965f-4f33-80fe-11c54c42a8b5', 'ACCEPTED', 5, 820, '2026-08-06 09:01:16.102792+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (12547, 522, 77, '90b0e79f-bd2e-4b1f-9d15-40f4d60821f5', 'ACCEPTED', 5, 820, '2026-08-06 09:01:16.102796+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (12548, 522, 78, '56f3f3f4-3b3a-41ef-aaae-aa5362bd1113', 'ACCEPTED', 5, 844, '2026-08-06 09:01:16.102799+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (12549, 522, 79, 'cb8f81cf-a14c-4073-b31c-58c847ce818e', 'ACCEPTED', 5, 840, '2026-08-06 09:01:16.102801+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (12550, 522, 80, 'bc1919de-91c4-499a-8f51-4c324a29f88f', 'ACCEPTED', 5, 796, '2026-08-06 09:01:16.102803+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (12552, 522, 82, '2599bf5b-152f-4c74-b13d-554efb6a9be9', 'ACCEPTED', 5, 852, '2026-08-06 09:01:16.102807+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (12553, 522, 83, '8f1e8807-bb24-45d3-8cb1-51267e0d87c5', 'ACCEPTED', 4, 792, '2026-08-06 09:01:16.102809+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (12554, 522, 84, 'ee81b6c3-3988-47c2-8d36-136f73e449a3', 'ACCEPTED', 4, 900, '2026-08-06 09:01:16.102811+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (12556, 522, 86, 'c208ab57-2899-4693-bc51-d74f904e8779', 'ACCEPTED', 5, 812, '2026-08-06 09:01:16.102815+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (12558, 522, 88, 'deda543c-12af-4220-84f0-752568f1eff5', 'ACCEPTED', 5, 896, '2026-08-06 09:01:16.102819+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (12557, 522, 87, '0338f310-2139-4c2b-b251-b5965d4502d5', 'ACCEPTED', 4, 812, '2026-08-06 09:01:16.102817+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (12559, 522, 89, 'e5773428-288a-4f6e-9892-029167cafc11', 'ACCEPTED', 5, 804, '2026-08-06 09:01:16.102821+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (12560, 522, 90, '69b2cdba-b526-42dc-bd43-f13d702fb48b', 'ACCEPTED', 4, 784, '2026-08-06 09:01:16.102828+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (12561, 522, 91, '45cd2f64-8527-4a6b-97b6-1ad3ea339bfb', 'ACCEPTED', 5, 912, '2026-08-06 09:01:16.10283+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (12564, 522, 94, '7684e579-423e-4cd9-98be-3c32119854e3', 'ACCEPTED', 4, 848, '2026-08-06 09:01:16.102837+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (12563, 522, 93, '0c928cd1-798f-4774-a7b6-21242b7e2cfc', 'ACCEPTED', 5, 764, '2026-08-06 09:01:16.102834+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (12566, 522, 96, '8ee9cb1f-f021-4e6f-a3fc-8430ccd227e7', 'ACCEPTED', 4, 796, '2026-08-06 09:01:16.102842+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (12565, 522, 95, '3e879696-a3f0-46c6-a21e-22042d64792a', 'ACCEPTED', 4, 884, '2026-08-06 09:01:16.10284+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (12567, 522, 97, '862fe38c-37a9-4502-87c7-73ed0077ca11', 'ACCEPTED', 4, 868, '2026-08-06 09:01:16.102844+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (12568, 522, 98, '716d6353-d84c-4a22-95b9-26e0d2e1e4c7', 'ACCEPTED', 5, 844, '2026-08-06 09:01:16.102846+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (12570, 522, 100, '94101a56-16fc-4436-88f6-b031f154a556', 'ACCEPTED', 5, 820, '2026-08-06 09:01:16.10285+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (12571, 522, 101, '968750f6-c8ee-44fb-9090-00ec30cfb716', 'ACCEPTED', 5, 856, '2026-08-06 09:01:16.102852+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (12574, 522, 104, '3d2680c7-6a7d-41e6-8a1a-ccdd460f829a', 'ACCEPTED', 4, 796, '2026-08-06 09:01:16.102859+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (12573, 522, 103, '0fed6ba3-7595-474e-a753-4013c12707dd', 'ACCEPTED', 4, 896, '2026-08-06 09:01:16.102857+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (12575, 522, 105, '33c57a37-a5e6-4efa-bef5-b0cb2d5c6067', 'ACCEPTED', 4, 844, '2026-08-06 09:01:16.102861+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (12576, 522, 106, 'a74ec9b8-13c2-4f99-99bd-f9b15cf54fb8', 'ACCEPTED', 4, 840, '2026-08-06 09:01:16.102863+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (12577, 522, 107, '0c325346-b717-4dfb-8490-ef314ae0cfd4', 'ACCEPTED', 4, 848, '2026-08-06 09:01:16.102865+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (12578, 522, 108, '7d0be4b8-14c9-4ce3-91ff-d2adea16b056', 'ACCEPTED', 4, 892, '2026-08-06 09:01:16.102867+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (12512, 522, 24, '8163446f-b049-4ea8-905c-d306e5d9f193', 'ACCEPTED', 6, 30612, '2026-08-06 09:01:16.102718+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12519, 522, 31, '79ed281b-fc78-47ac-8be0-c30a377f36ad', 'ACCEPTED', 4, 904, '2026-08-06 09:01:16.102734+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (12525, 522, 37, 'c19daf72-4c1b-4369-bd76-9d5795a751f1', 'ACCEPTED', 6, 804, '2026-08-06 09:01:16.102748+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12532, 522, 62, '8b074efa-c33a-4f37-a080-87d44b180d24', 'ACCEPTED', 4, 820, '2026-08-06 09:01:16.102762+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (12538, 522, 68, '7abfa003-4fb4-4dca-bb10-a2efa65fdc98', 'ACCEPTED', 4, 804, '2026-08-06 09:01:16.102775+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (12546, 522, 76, 'e2e9ec76-1b12-4247-8b76-3bf5afd1cea4', 'ACCEPTED', 4, 796, '2026-08-06 09:01:16.102794+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (12551, 522, 81, 'b4723969-4225-42f0-b2fd-0907b32a6b49', 'ACCEPTED', 6, 796, '2026-08-06 09:01:16.102805+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (12555, 522, 85, 'ac80c2d1-2400-44f5-9619-ff441dccbc01', 'ACCEPTED', 4, 792, '2026-08-06 09:01:16.102813+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (12562, 522, 92, '7bae7d53-5a39-4952-a241-3f0c3b8c4735', 'ACCEPTED', 5, 800, '2026-08-06 09:01:16.102832+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (12569, 522, 99, '9d31fedb-31f1-4254-9586-0e3c977bcc60', 'ACCEPTED', 5, 828, '2026-08-06 09:01:16.102848+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (12579, 522, 109, '292abc2a-0610-4427-817f-6b34668a77c4', 'ACCEPTED', 4, 876, '2026-08-06 09:01:16.10287+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (12580, 522, 110, '7c9a5d26-1b07-4948-ad10-4d5f3d93cc23', 'ACCEPTED', 6, 812, '2026-08-06 09:01:16.102872+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (12582, 522, 112, '60aa4ea5-fd28-48d1-b060-d10a17a0a758', 'ACCEPTED', 5, 812, '2026-08-06 09:01:16.102876+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (12583, 522, 113, 'fa111329-7ab7-4d86-a53a-ec652ef89ff1', 'ACCEPTED', 5, 784, '2026-08-06 09:01:16.102878+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (12581, 522, 111, '4f0b2079-c1f8-46d3-bae7-2dee86481ba5', 'ACCEPTED', 4, 864, '2026-08-06 09:01:16.102874+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (12584, 522, 114, '2baa91cb-9adf-4af7-be9f-ecc97ec217fd', 'ACCEPTED', 4, 796, '2026-08-06 09:01:16.10288+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (12585, 522, 115, '59609024-d723-46de-8898-3826f6b36ab9', 'ACCEPTED', 5, 796, '2026-08-06 09:01:16.102882+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (12586, 522, 116, 'c3457851-a877-4a7c-8e6f-c2446c5b3c54', 'ACCEPTED', 5, 892, '2026-08-06 09:01:16.102884+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (12587, 522, 117, '41ab4427-fc82-4a6b-ae58-ee19ef378437', 'ACCEPTED', 4, 888, '2026-08-06 09:01:16.102886+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (12589, 522, 119, 'af4275d0-3448-4dc6-a1e2-a83e21eab999', 'ACCEPTED', 4, 832, '2026-08-06 09:01:16.102891+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (12588, 522, 118, '0e5cddf3-01e9-44ed-8082-02fd1794dd9e', 'ACCEPTED', 4, 872, '2026-08-06 09:01:16.102888+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (12590, 522, 120, '1bdb082b-8d42-4985-ac6c-043d778d51f5', 'ACCEPTED', 5, 888, '2026-08-06 09:01:16.102893+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (12591, 522, 121, '97b8368b-1dfe-4d94-8e42-df5641ea8109', 'ACCEPTED', 5, 860, '2026-08-06 09:01:16.102895+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (12592, 522, 122, 'e711a753-eb23-4065-99a4-a8bdb2ab962f', 'ACCEPTED', 5, 788, '2026-08-06 09:01:16.102897+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (12593, 522, 123, '11090081-67e8-4275-8e0b-545a48dbcc93', 'ACCEPTED', 4, 808, '2026-08-06 09:01:16.1029+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (12595, 522, 125, '9932b4e5-5811-40b7-a356-fe506f6e135d', 'ACCEPTED', 4, 884, '2026-08-06 09:01:16.102904+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (12594, 522, 124, 'efae0b3d-6314-46f5-a5ca-54d4abd7cff8', 'ACCEPTED', 4, 792, '2026-08-06 09:01:16.102902+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (12598, 522, 128, 'c54be342-b213-478f-9b4a-cb8a649fe774', 'ACCEPTED', 5, 792, '2026-08-06 09:01:16.10291+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (12597, 522, 127, '0136de27-bbfd-4c02-97f6-fc53dbc245bc', 'ACCEPTED', 5, 880, '2026-08-06 09:01:16.102908+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12599, 522, 129, 'b5f8db6b-743d-4866-a9cf-7d1d78b1d430', 'ACCEPTED', 4, 892, '2026-08-06 09:01:16.102912+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (12601, 522, 131, 'fa901843-d902-40a4-a67c-3a1933035300', 'ACCEPTED', 5, 804, '2026-08-06 09:01:16.102916+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (12602, 522, 132, 'd2b57064-3d7d-46af-9a3b-731dcde34ef9', 'ACCEPTED', 4, 844, '2026-08-06 09:01:16.102918+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (12604, 522, 134, '3743df49-2d3e-41d0-9aa4-700503ae34c2', 'ACCEPTED', 4, 840, '2026-08-06 09:01:16.102922+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (12596, 522, 126, 'fe2b9dc8-d5de-4902-b27b-5edc71f67822', 'ACCEPTED', 4, 796, '2026-08-06 09:01:16.102906+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (12605, 522, 135, 'd325f756-87e6-4135-b9f6-a49df1e21509', 'ACCEPTED', 4, 888, '2026-08-06 09:01:16.102924+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12606, 522, 136, 'ae0fb6a7-af40-4b68-802d-761ef90d7562', 'ACCEPTED', 4, 860, '2026-08-06 09:01:16.102926+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (12603, 522, 133, '73413530-1c73-4ed7-baa1-35716a24355e', 'ACCEPTED', 5, 892, '2026-08-06 09:01:16.10292+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (12607, 522, 137, '591a9b28-e6c3-4929-aa91-6dcca4c8a770', 'ACCEPTED', 4, 924, '2026-08-06 09:01:16.102929+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (12608, 522, 138, '56dafff2-97cb-4247-bbe2-0318b17888b3', 'ACCEPTED', 5, 892, '2026-08-06 09:01:16.102931+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (12600, 522, 130, 'e574e70f-297b-4eb7-84f8-52ce64e4d2f2', 'ACCEPTED', 5, 804, '2026-08-06 09:01:16.102914+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (12509, 522, 21, '6f7df72b-dd0e-4269-a14b-787b2f3d0751', 'ACCEPTED', 5, 1600, '2026-08-06 09:01:16.102692+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12572, 522, 102, '58aca96f-20f0-4ed1-80b8-cf17b7283dbb', 'ACCEPTED', 4, 824, '2026-08-06 09:01:16.102855+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (12611, 523, 431, '2b994d9e-42c8-4ce0-9b62-c21dbf419a7f', 'WRONG_ANSWER', 27, 3196, '2026-08-08 05:26:58.100424+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12612, 523, 432, '1880257f-63f7-4dac-9def-540101b69012', 'WRONG_ANSWER', 32, 6928, '2026-08-08 05:26:58.100426+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12614, 523, 434, 'b220c014-836e-4765-abe3-a50510fc5e76', 'WRONG_ANSWER', 21, 3136, '2026-08-08 05:26:58.100429+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12610, 523, 430, 'cad54140-662c-4d26-894b-e88f63b3e0dc', 'WRONG_ANSWER', 25, 3144, '2026-08-08 05:26:58.100416+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12609, 523, 429, 'ffcc6049-2308-4164-bedd-ab70e7be800c', 'WRONG_ANSWER', 29, 3196, '2026-08-08 05:26:58.1004+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12613, 523, 433, 'eb0d337d-9800-41dc-994a-d0f332f0eb7c', 'WRONG_ANSWER', 24, 3300, '2026-08-08 05:26:58.100427+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12617, 523, 437, '5503a97f-c02d-44e7-944a-5759850f2c06', 'WRONG_ANSWER', 22, 3708, '2026-08-08 05:26:58.100434+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12618, 523, 438, '7843261d-f234-4b77-afd1-28e03cfc84cd', 'WRONG_ANSWER', 18, 3120, '2026-08-08 05:26:58.100435+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12615, 523, 435, 'a3b09f77-ca25-4e6d-b5f9-4fc1890fd402', 'WRONG_ANSWER', 20, 3172, '2026-08-08 05:26:58.100431+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12616, 523, 436, 'fdad883f-0d77-4a9a-be36-c28ee981c371', 'WRONG_ANSWER', 19, 3268, '2026-08-08 05:26:58.100432+00', NULL, NULL, 'Hello World
');
INSERT INTO public.online_judge_submission_details VALUES (12624, 524, 344, '9f99a3bb-a7a7-48b9-83bb-3cdd04639876', 'ACCEPTED', 6, 12640, '2026-08-08 15:22:30.302456+00', NULL, NULL, '3 4
');
INSERT INTO public.online_judge_submission_details VALUES (12619, 524, 339, 'b6a60a46-b65c-410c-aba4-ab24d41c27e1', 'ACCEPTED', 4, 1376, '2026-08-08 15:22:30.302407+00', NULL, NULL, '0 1
');
INSERT INTO public.online_judge_submission_details VALUES (12622, 524, 342, 'd16e71fe-42d7-47dc-8ca1-960190d3a630', 'ACCEPTED', 6, 1548, '2026-08-08 15:22:30.302443+00', NULL, NULL, '1 3
');
INSERT INTO public.online_judge_submission_details VALUES (12621, 524, 341, '82162ecc-2da5-40dc-9d04-0c98a5424618', 'ACCEPTED', 4, 5020, '2026-08-08 15:22:30.302434+00', NULL, NULL, '0 1
');
INSERT INTO public.online_judge_submission_details VALUES (12620, 524, 340, '9a3f7684-2d3f-42a0-856a-df6c315f938d', 'ACCEPTED', 6, 13740, '2026-08-08 15:22:30.302427+00', NULL, NULL, '1 2
');
INSERT INTO public.online_judge_submission_details VALUES (12623, 524, 343, '1ea43c21-8e6d-46f0-9b95-a92d4961bb35', 'ACCEPTED', 5, 1736, '2026-08-08 15:22:30.302448+00', NULL, NULL, '2 4
');
INSERT INTO public.online_judge_submission_details VALUES (12626, 524, 346, '4e27e00e-c8ba-4212-b4d5-0d37cd84da0d', 'ACCEPTED', 6, 920, '2026-08-08 15:22:30.302467+00', NULL, NULL, '0 1
');
INSERT INTO public.online_judge_submission_details VALUES (12625, 524, 345, 'ad084619-d5c1-42a9-9b40-2e65e04551de', 'ACCEPTED', 5, 880, '2026-08-08 15:22:30.302461+00', NULL, NULL, '3 6
');
INSERT INTO public.online_judge_submission_details VALUES (12627, 524, 347, '1dac411d-af4e-4659-8371-d0cfe0a6aaec', 'WRONG_ANSWER', 4, 952, '2026-08-08 15:22:30.302482+00', NULL, NULL, '2 4
');
INSERT INTO public.online_judge_submission_details VALUES (12628, 524, 348, '9b8a8a21-7b0a-4f4a-9235-8bb3dc5bfdf5', 'WRONG_ANSWER', 5, 908, '2026-08-08 15:22:30.302489+00', NULL, NULL, '3 5
');
INSERT INTO public.online_judge_submission_details VALUES (12630, 525, 340, 'd0ae1abf-a076-44bd-b816-d83b543cfc52', 'ACCEPTED', 5, 3588, '2026-08-08 15:25:02.647539+00', NULL, NULL, '1 2
');
INSERT INTO public.online_judge_submission_details VALUES (12631, 525, 341, '0b997dc5-df26-4f0e-8d3d-3fc350593a0e', 'ACCEPTED', 4, 1104, '2026-08-08 15:25:02.647541+00', NULL, NULL, '0 1
');
INSERT INTO public.online_judge_submission_details VALUES (12633, 525, 343, '61bd7ec1-d7e0-446b-9686-78674a3a2bac', 'ACCEPTED', 4, 3736, '2026-08-08 15:25:02.647545+00', NULL, NULL, '2 4
');
INSERT INTO public.online_judge_submission_details VALUES (12629, 525, 339, 'ddd03da5-c44b-47bc-a65c-a4c79c73ddf6', 'ACCEPTED', 5, 1056, '2026-08-08 15:25:02.64752+00', NULL, NULL, '0 1
');
INSERT INTO public.online_judge_submission_details VALUES (12632, 525, 342, '786ed3f9-2ca0-407a-a4ba-8e904f863567', 'ACCEPTED', 4, 3688, '2026-08-08 15:25:02.647543+00', NULL, NULL, '1 3
');
INSERT INTO public.online_judge_submission_details VALUES (12634, 525, 344, 'e4da8846-9d70-4cc9-9070-7cc824f2c584', 'ACCEPTED', 5, 1432, '2026-08-08 15:25:02.647546+00', NULL, NULL, '3 4
');
INSERT INTO public.online_judge_submission_details VALUES (12636, 525, 346, '27c6398b-563c-4184-83b5-22c27d439ebe', 'ACCEPTED', 6, 1012, '2026-08-08 15:25:02.647563+00', NULL, NULL, '0 1
');
INSERT INTO public.online_judge_submission_details VALUES (12635, 525, 345, 'cea90856-6379-442a-9835-3385a4cabd97', 'ACCEPTED', 4, 924, '2026-08-08 15:25:02.647561+00', NULL, NULL, '3 6
');
INSERT INTO public.online_judge_submission_details VALUES (12637, 525, 347, '5f04f4b0-285f-40fd-8cb4-90546267aabb', 'ACCEPTED', 5, 2260, '2026-08-08 15:25:02.647565+00', NULL, NULL, '2 4
');
INSERT INTO public.online_judge_submission_details VALUES (12638, 525, 348, '208325fb-d133-4c64-a501-0d1c4701507c', 'ACCEPTED', 6, 828, '2026-08-08 15:25:02.647566+00', NULL, NULL, '3 5
');
INSERT INTO public.online_judge_submission_details VALUES (12641, 526, 541, 'ad2c0443-ce50-4cb7-9d10-60c570733a2e', 'ACCEPTED', 30, 6912, '2026-08-08 15:25:56.793762+00', NULL, NULL, 'HELlo worLd
');
INSERT INTO public.online_judge_submission_details VALUES (12643, 526, 543, 'e5bea467-0f31-45fe-99ed-edd12eab16f1', 'ACCEPTED', 22, 3132, '2026-08-08 15:25:56.793765+00', NULL, NULL, 'hEllo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12640, 526, 540, 'bbdac6ed-467e-43c0-908a-acf2336a515e', 'ACCEPTED', 25, 3120, '2026-08-08 15:25:56.793757+00', NULL, NULL, 'HeLlO WoRLD
');
INSERT INTO public.online_judge_submission_details VALUES (12639, 526, 539, 'f13e1db7-f096-446c-bcaf-d013a95c4915', 'ACCEPTED', 23, 3100, '2026-08-08 15:25:56.793708+00', NULL, NULL, 'Hello wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12644, 526, 544, '334272d9-5b40-4540-831d-58181f62441f', 'ACCEPTED', 19, 3116, '2026-08-08 15:25:56.793767+00', NULL, NULL, 'heLlo worlD
');
INSERT INTO public.online_judge_submission_details VALUES (12642, 526, 542, 'a1c6990d-3d2c-41cd-bdb7-a9181e24a243', 'ACCEPTED', 19, 3104, '2026-08-08 15:25:56.793764+00', NULL, NULL, 'hELlO WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (12646, 526, 546, '334065dd-2333-4c65-8d39-f69d3880b5a8', 'ACCEPTED', 21, 3156, '2026-08-08 15:25:56.793769+00', NULL, NULL, 'HeLlO wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12647, 526, 547, 'a56134ad-488a-485e-84df-c70f66def841', 'ACCEPTED', 18, 3188, '2026-08-08 15:25:56.793778+00', NULL, NULL, 'HelLo wORLD
');
INSERT INTO public.online_judge_submission_details VALUES (12650, 526, 550, '7153b147-5a16-456d-9b9d-23b678d85bc7', 'ACCEPTED', 21, 3284, '2026-08-08 15:25:56.793783+00', NULL, NULL, 'HeLlo woRLD
');
INSERT INTO public.online_judge_submission_details VALUES (12645, 526, 545, '00d95856-e57d-44f5-ad32-497839de9778', 'ACCEPTED', 20, 3128, '2026-08-08 15:25:56.793768+00', NULL, NULL, 'HellO WoRLD
');
INSERT INTO public.online_judge_submission_details VALUES (12648, 526, 548, '3a05398c-a116-4d8b-8826-7df82ba7f38b', 'ACCEPTED', 20, 3156, '2026-08-08 15:25:56.79378+00', NULL, NULL, 'heLlO World
');
INSERT INTO public.online_judge_submission_details VALUES (12649, 526, 549, '24a5d97b-ccb7-41f8-9cc5-34bb822c6328', 'ACCEPTED', 27, 3140, '2026-08-08 15:25:56.793781+00', NULL, NULL, 'HelLo WorLd
');
INSERT INTO public.online_judge_submission_details VALUES (12651, 526, 551, '35dced74-b71b-49bd-8a45-89e0ab121668', 'ACCEPTED', 22, 3120, '2026-08-08 15:25:56.793784+00', NULL, NULL, 'HeLlO World
');
INSERT INTO public.online_judge_submission_details VALUES (12652, 526, 552, 'cdca2dbe-3431-4b8d-a8b4-b6cd2b7436dc', 'ACCEPTED', 21, 3188, '2026-08-08 15:25:56.793798+00', NULL, NULL, 'HelLO wOrlD
');
INSERT INTO public.online_judge_submission_details VALUES (12653, 526, 553, '01870375-1c9f-47a9-9b05-d2423642ffcc', 'ACCEPTED', 19, 3244, '2026-08-08 15:25:56.793799+00', NULL, NULL, 'HElLo WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (12656, 526, 556, '2a54c9e1-aeb4-479b-a362-ee0c437135b8', 'ACCEPTED', 25, 3204, '2026-08-08 15:25:56.793823+00', NULL, NULL, 'HeLlO wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (12654, 526, 554, '4decbc5c-eb90-4d60-a7ac-9b031454a389', 'ACCEPTED', 19, 3124, '2026-08-08 15:25:56.7938+00', NULL, NULL, 'helLo WOrld
');
INSERT INTO public.online_judge_submission_details VALUES (12655, 526, 555, '9635ab20-67c4-4677-9b02-b6996a054e5d', 'ACCEPTED', 26, 3172, '2026-08-08 15:25:56.793821+00', NULL, NULL, 'HELlo wORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12657, 526, 557, 'e3677694-bb89-4a04-afc4-050cf342bf7d', 'ACCEPTED', 22, 3224, '2026-08-08 15:25:56.793825+00', NULL, NULL, 'HElLo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12659, 526, 559, 'c08351b8-fbf0-4346-9dbd-413b26bb05ab', 'ACCEPTED', 20, 3160, '2026-08-08 15:25:56.793834+00', NULL, NULL, 'HeLlo woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (12658, 526, 558, 'bef3f75f-303d-4cc2-81bf-8e608414aab3', 'ACCEPTED', 23, 3184, '2026-08-08 15:25:56.793832+00', NULL, NULL, 'Hello woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (12660, 526, 560, 'cf87073c-394b-4ebb-95e3-3cb978ef9b9f', 'ACCEPTED', 25, 3208, '2026-08-08 15:25:56.793835+00', NULL, NULL, 'HeLlO wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (12661, 526, 561, '3cd943cf-2730-4fc2-8254-dafb1c11eab8', 'ACCEPTED', 24, 3112, '2026-08-08 15:25:56.793837+00', NULL, NULL, 'heLlo WorlD
');
INSERT INTO public.online_judge_submission_details VALUES (12662, 526, 562, '05855389-af11-4316-b224-c435ee4b9366', 'ACCEPTED', 27, 3204, '2026-08-08 15:25:56.793841+00', NULL, NULL, 'HeLLO world
');
INSERT INTO public.online_judge_submission_details VALUES (12663, 526, 563, '37651f8d-bd6e-41f0-855d-4f8b55dba519', 'ACCEPTED', 20, 3132, '2026-08-08 15:25:56.793842+00', NULL, NULL, 'HElLO wOrld
');
INSERT INTO public.online_judge_submission_details VALUES (12664, 526, 564, '992e0707-bbb0-4ef3-9766-df48f31404b6', 'ACCEPTED', 23, 3144, '2026-08-08 15:25:56.793843+00', NULL, NULL, 'HEllo wOrlD
');
INSERT INTO public.online_judge_submission_details VALUES (12665, 526, 565, 'e405877e-8720-4212-95de-7bf621f7318b', 'ACCEPTED', 19, 3120, '2026-08-08 15:25:56.793845+00', NULL, NULL, 'HELLo WORlD
');
INSERT INTO public.online_judge_submission_details VALUES (12666, 526, 566, '37cc4201-3707-44f3-914b-ee22619f17ba', 'ACCEPTED', 20, 3124, '2026-08-08 15:25:56.793846+00', NULL, NULL, 'HEllo wORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12668, 526, 568, 'e27d08dd-cf05-4c85-bb8a-883a1404683b', 'ACCEPTED', 22, 3104, '2026-08-08 15:25:56.793849+00', NULL, NULL, 'heLLO WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (12667, 526, 567, '9e93e9e1-c5fd-4c9e-abf7-fab9a040fa54', 'ACCEPTED', 21, 3136, '2026-08-08 15:25:56.793847+00', NULL, NULL, 'hello wORlD
');
INSERT INTO public.online_judge_submission_details VALUES (12669, 526, 569, '0c89eeed-24a7-41b6-bab6-dfed5e2b77be', 'ACCEPTED', 21, 3104, '2026-08-08 15:25:56.79385+00', NULL, NULL, 'hEllo WORLd
');
INSERT INTO public.online_judge_submission_details VALUES (12670, 526, 570, '8780fd2a-2be8-453b-a7b2-099ce9a15f12', 'ACCEPTED', 29, 3220, '2026-08-08 15:25:56.793855+00', NULL, NULL, 'hEllo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12671, 526, 571, '886ed620-8ccb-4a5b-b21d-89adde6d31f8', 'ACCEPTED', 20, 3224, '2026-08-08 15:25:56.793857+00', NULL, NULL, 'HEllO WoRlD
');
INSERT INTO public.online_judge_submission_details VALUES (12672, 526, 572, 'd78bdb0a-2540-4786-8389-74d01370c38f', 'ACCEPTED', 30, 3128, '2026-08-08 15:25:56.793859+00', NULL, NULL, 'helLO WOrLD
');
INSERT INTO public.online_judge_submission_details VALUES (12674, 526, 574, '87e1f2b5-ba02-4b21-af58-d380a5f572ec', 'ACCEPTED', 24, 3208, '2026-08-08 15:25:56.793862+00', NULL, NULL, 'heLLo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12673, 526, 573, '3b24e453-ce5e-459a-90ea-68be67477095', 'ACCEPTED', 27, 3160, '2026-08-08 15:25:56.79386+00', NULL, NULL, 'HeLLO wOrld
');
INSERT INTO public.online_judge_submission_details VALUES (12675, 526, 575, '95b66317-b62a-466a-84c5-abf1e9b1e4c5', 'ACCEPTED', 22, 3120, '2026-08-08 15:25:56.793863+00', NULL, NULL, 'HelLo WorLD
');
INSERT INTO public.online_judge_submission_details VALUES (12677, 526, 577, '13205e79-6c29-4c43-a5c6-88ca089c4c9c', 'ACCEPTED', 20, 3124, '2026-08-08 15:25:56.793865+00', NULL, NULL, 'hELlo WoRld
');
INSERT INTO public.online_judge_submission_details VALUES (12678, 526, 578, 'bf23d4a9-2dc8-416d-a824-4579fc56ce65', 'ACCEPTED', 20, 3208, '2026-08-08 15:25:56.793868+00', NULL, NULL, 'Hello WORLD
');
INSERT INTO public.online_judge_submission_details VALUES (12676, 526, 576, 'f3d0c630-16e0-49ce-b277-94516d1a8b08', 'ACCEPTED', 19, 3212, '2026-08-08 15:25:56.793864+00', NULL, NULL, 'HeLlo WoRLd
');
INSERT INTO public.online_judge_submission_details VALUES (12680, 526, 580, '8fbe1e41-e20e-40ec-9e32-b83938439a42', 'ACCEPTED', 19, 3176, '2026-08-08 15:25:56.793872+00', NULL, NULL, 'HellO WorlD
');
INSERT INTO public.online_judge_submission_details VALUES (12679, 526, 579, '9719fea0-9ddd-444a-aeb6-4c6ab13112a8', 'ACCEPTED', 20, 3204, '2026-08-08 15:25:56.79387+00', NULL, NULL, 'hElLO WOrLD
');
INSERT INTO public.online_judge_submission_details VALUES (12681, 526, 581, '289672d3-69bf-484b-8e66-7d3dcc7230e7', 'ACCEPTED', 24, 3112, '2026-08-08 15:25:56.793873+00', NULL, NULL, 'HeLLO WORld
');
INSERT INTO public.online_judge_submission_details VALUES (12682, 526, 582, 'daf2afad-d735-435d-bd56-35827ce30516', 'ACCEPTED', 22, 3200, '2026-08-08 15:25:56.793886+00', NULL, NULL, 'hellO woRld
');
INSERT INTO public.online_judge_submission_details VALUES (12683, 526, 583, 'c4794463-8add-4500-9acc-e36fcd180fa2', 'ACCEPTED', 18, 3136, '2026-08-08 15:25:56.793892+00', NULL, NULL, 'helLO World
');
INSERT INTO public.online_judge_submission_details VALUES (12685, 526, 585, 'ad13af71-54f3-4002-bd32-59cd6b843211', 'ACCEPTED', 20, 3180, '2026-08-08 15:25:56.7939+00', NULL, NULL, 'hELLo wORld
');
INSERT INTO public.online_judge_submission_details VALUES (12686, 526, 586, '7e727fe6-6995-4b54-8372-aa44aaa93d8f', 'ACCEPTED', 20, 3128, '2026-08-08 15:25:56.793902+00', NULL, NULL, 'HELLo world
');
INSERT INTO public.online_judge_submission_details VALUES (12684, 526, 584, '16a5062e-d0de-47d0-a2cb-8f999a64effb', 'ACCEPTED', 20, 3176, '2026-08-08 15:25:56.793898+00', NULL, NULL, 'HELLO world
');
INSERT INTO public.online_judge_submission_details VALUES (12687, 526, 587, '95ab7bfa-f15f-4cb7-b00c-34217ad737b0', 'ACCEPTED', 22, 3208, '2026-08-08 15:25:56.793907+00', NULL, NULL, 'HeLlO woRlD
');
INSERT INTO public.online_judge_submission_details VALUES (12691, 527, 24, '9ff6df58-021c-4a69-badc-d4fd8ada8de1', 'ACCEPTED', 4, 796, '2026-08-08 15:27:06.325632+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12693, 527, 26, '9276b7e9-bed7-479e-b4ae-58d35f3aa6fa', 'ACCEPTED', 4, 896, '2026-08-08 15:27:06.325635+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (12688, 527, 21, 'b75e1495-86d5-443e-ab6c-acb6510c49e8', 'ACCEPTED', 5, 884, '2026-08-08 15:27:06.325623+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12689, 527, 22, '93c228cc-d326-4ab8-8796-6803d9bf7211', 'ACCEPTED', 4, 836, '2026-08-08 15:27:06.325629+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (12690, 527, 23, 'bc8b13f1-aca6-44eb-80b8-b3ee84198b20', 'ACCEPTED', 4, 884, '2026-08-08 15:27:06.325631+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12694, 527, 27, '1e4219c1-b7df-436f-b1f4-3e7c83cc6137', 'ACCEPTED', 5, 792, '2026-08-08 15:27:06.325751+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12695, 527, 28, '2c9768c8-f2f2-4d66-b4b8-f426592e3b7c', 'ACCEPTED', 6, 856, '2026-08-08 15:27:06.325754+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (12706, 527, 57, 'a3866497-904a-4296-8e92-5a6252f24b6d', 'ACCEPTED', 5, 888, '2026-08-08 15:27:06.325775+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (12708, 527, 59, '4422b293-20f4-4ce6-8d9e-d8e518b35833', 'ACCEPTED', 5, 788, '2026-08-08 15:27:06.325781+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (12698, 527, 31, '425dfe01-fcf0-4d58-8cd5-0bcdeb69528c', 'ACCEPTED', 4, 860, '2026-08-08 15:27:06.325764+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (12699, 527, 32, 'c2517f10-4673-4558-9b33-b28faacf722a', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.325766+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12700, 527, 33, 'bcc442b2-07a7-4e70-a11a-850b0a1706fd', 'ACCEPTED', 4, 800, '2026-08-08 15:27:06.325767+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (12701, 527, 34, '3e83db32-e6e1-4764-9df9-f3457aa962bb', 'ACCEPTED', 5, 808, '2026-08-08 15:27:06.325769+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (12702, 527, 35, '4c825696-c232-43ce-ba33-06ed82386ddf', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.32577+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (12704, 527, 37, 'd8997f35-3368-4952-aa5c-b50d138e89b5', 'ACCEPTED', 5, 896, '2026-08-08 15:27:06.325773+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (12703, 527, 36, '3f03bb1f-3a7d-462c-9a7f-17b76cbc2df8', 'ACCEPTED', 5, 856, '2026-08-08 15:27:06.325771+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (12705, 527, 38, 'd581e776-3417-44b8-8ade-d018f37bb31c', 'ACCEPTED', 5, 836, '2026-08-08 15:27:06.325774+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (12709, 527, 60, '5f69a1e8-d4ec-47bb-b61d-96adbf38c403', 'ACCEPTED', 5, 784, '2026-08-08 15:27:06.325783+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (12710, 527, 61, 'bad3122d-1e3c-4573-8b4b-3103544eb701', 'ACCEPTED', 5, 884, '2026-08-08 15:27:06.325784+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (12711, 527, 62, '0defff31-4c66-494b-9f08-b6f212e657a3', 'ACCEPTED', 5, 876, '2026-08-08 15:27:06.325786+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (12712, 527, 63, '56d27966-d53d-4b07-b925-1bc0827cd9e3', 'ACCEPTED', 7, 828, '2026-08-08 15:27:06.325787+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (12716, 527, 67, 'f5eaa63a-22a0-426f-9a4b-ce1c7a8497a9', 'ACCEPTED', 4, 804, '2026-08-08 15:27:06.325792+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (12714, 527, 65, '3c521bd4-a670-4715-bf86-c3d90b9d9c2e', 'ACCEPTED', 4, 800, '2026-08-08 15:27:06.325789+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (12715, 527, 66, 'bc57ae35-a6bb-4a10-bc1b-09750335b872', 'ACCEPTED', 5, 812, '2026-08-08 15:27:06.325791+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (12717, 527, 68, 'eebd1ca5-a3fd-4542-9224-729fbbfeafe2', 'ACCEPTED', 5, 852, '2026-08-08 15:27:06.325793+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (12718, 527, 69, 'e464bbd4-a0d8-486f-8931-248ab2c8e21e', 'ACCEPTED', 5, 840, '2026-08-08 15:27:06.325795+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (12720, 527, 71, '2e4b7315-d895-4d51-b0a2-588e0132922b', 'ACCEPTED', 7, 864, '2026-08-08 15:27:06.325802+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (12722, 527, 73, '31a80da1-3d8a-4a0e-82c4-d9ccbaf8b688', 'ACCEPTED', 5, 796, '2026-08-08 15:27:06.325805+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (12721, 527, 72, '15fdc6b1-2a37-4e2d-acb3-18cdb764a403', 'ACCEPTED', 5, 856, '2026-08-08 15:27:06.325803+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (12723, 527, 74, 'e3ae04af-9a74-4fcf-af89-38229369a793', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.325806+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (12724, 527, 75, 'df954b0a-2ef0-4428-a084-61d73b3d10fa', 'ACCEPTED', 5, 856, '2026-08-08 15:27:06.325808+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (12725, 527, 76, 'e2c0eb18-b7eb-4c20-ad25-aedb85625032', 'ACCEPTED', 4, 860, '2026-08-08 15:27:06.325809+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (12727, 527, 78, '2bfae741-2a3c-4826-af88-611a7a259523', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.325812+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (12728, 527, 79, '2a1543f7-079a-4d69-9f2a-fe6d4e5bf686', 'ACCEPTED', 4, 800, '2026-08-08 15:27:06.325813+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (12729, 527, 80, 'ff522509-01fd-4be2-8af1-1019377ac9e0', 'ACCEPTED', 5, 864, '2026-08-08 15:27:06.325814+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (12730, 527, 81, '133019fe-441d-48fa-a93a-bc01eee4c187', 'ACCEPTED', 4, 820, '2026-08-08 15:27:06.325816+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (12732, 527, 83, 'a630b9b6-8c29-44a8-b7ff-e2a8ea5f8a06', 'ACCEPTED', 4, 796, '2026-08-08 15:27:06.325823+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (12733, 527, 84, '773bb24a-bf78-42b9-bb8c-b5dc2d756249', 'ACCEPTED', 5, 796, '2026-08-08 15:27:06.325828+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (12734, 527, 85, 'fc1b8fc8-5856-4b2d-94da-96f106363599', 'ACCEPTED', 6, 788, '2026-08-08 15:27:06.325832+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (12735, 527, 86, 'd26850a3-455a-4287-af1b-2e97caee04fc', 'ACCEPTED', 4, 888, '2026-08-08 15:27:06.325837+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (12737, 527, 88, '271910a5-f1c7-4276-a09a-0990546d33aa', 'ACCEPTED', 4, 852, '2026-08-08 15:27:06.325851+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (12738, 527, 89, '6805f99e-1733-48ad-a401-8085f1b8c0af', 'ACCEPTED', 4, 796, '2026-08-08 15:27:06.325854+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (12739, 527, 90, '0c968a90-ad40-4450-a680-a903bf4664c5', 'ACCEPTED', 5, 848, '2026-08-08 15:27:06.325855+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (12740, 527, 91, '63ff98b3-27f8-49b8-8bed-99967a507323', 'ACCEPTED', 5, 892, '2026-08-08 15:27:06.325867+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (12741, 527, 92, '738ad36f-ceb3-47bd-af56-5b4cb248ac08', 'ACCEPTED', 4, 860, '2026-08-08 15:27:06.325868+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (12742, 527, 93, '24d3054d-9762-43e1-9f14-548d4e4e5198', 'ACCEPTED', 6, 860, '2026-08-08 15:27:06.325875+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (12744, 527, 95, 'b6356c1c-b3b9-4206-9583-256190947887', 'ACCEPTED', 4, 788, '2026-08-08 15:27:06.325878+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (12745, 527, 96, '365d77d7-661c-41fe-a4f3-2a37c7330a76', 'ACCEPTED', 4, 896, '2026-08-08 15:27:06.325879+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (12747, 527, 98, 'c67d00e1-8617-4233-8f40-05c3305d5525', 'ACCEPTED', 6, 800, '2026-08-08 15:27:06.325888+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (12746, 527, 97, 'f8aa84c6-7b82-4521-9fd2-a15f2d63bd8c', 'ACCEPTED', 4, 860, '2026-08-08 15:27:06.325887+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (12748, 527, 99, 'd4c93e73-1f0a-4954-b7c7-10b81f919aac', 'ACCEPTED', 4, 828, '2026-08-08 15:27:06.32589+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (12750, 527, 101, 'de8a8c83-8d2a-466d-9d14-73f25fed455a', 'ACCEPTED', 5, 824, '2026-08-08 15:27:06.325892+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (12751, 527, 102, '6c88fb01-5293-4fa5-927f-a73002557878', 'ACCEPTED', 5, 848, '2026-08-08 15:27:06.325894+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (12752, 527, 103, 'fb953465-304c-40c6-9613-b0714c25ffb5', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.325895+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (12753, 527, 104, '97157045-1dc7-422b-ae0c-f2ddbcc46069', 'ACCEPTED', 5, 864, '2026-08-08 15:27:06.325897+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (12754, 527, 105, '8a7c896b-4aec-431e-a5c6-f9923402f627', 'ACCEPTED', 5, 840, '2026-08-08 15:27:06.325902+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (12756, 527, 107, 'ff479200-9deb-4f5c-abd0-635a7f6f00e2', 'ACCEPTED', 4, 808, '2026-08-08 15:27:06.325911+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (12757, 527, 108, 'cff367ea-b535-48c9-8566-80ffad004347', 'ACCEPTED', 5, 860, '2026-08-08 15:27:06.325915+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (12758, 527, 109, '438b4d9b-810b-49ac-a1b5-594005213496', 'ACCEPTED', 5, 884, '2026-08-08 15:27:06.325919+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (12759, 527, 110, '0f76caa0-b32d-4ccc-8ae9-3643d94c8ee3', 'ACCEPTED', 6, 848, '2026-08-08 15:27:06.325926+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (12760, 527, 111, 'c4a27122-1ab7-4b54-8309-dc85e8bfd8a9', 'ACCEPTED', 5, 804, '2026-08-08 15:27:06.32593+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (12763, 527, 114, 'ab4c2e80-9be8-45a2-b935-c1f620604113', 'ACCEPTED', 7, 844, '2026-08-08 15:27:06.325949+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (12761, 527, 112, 'c2c5274c-0cb5-40b1-9dc3-6769adcf1c5b', 'ACCEPTED', 7, 792, '2026-08-08 15:27:06.325934+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (12765, 527, 116, '62a7cefd-8957-4466-8be9-9dc694eb5fbb', 'ACCEPTED', 5, 856, '2026-08-08 15:27:06.32597+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (12764, 527, 115, '1b48048f-ade9-4ad8-ace1-23a47559f600', 'ACCEPTED', 4, 784, '2026-08-08 15:27:06.325955+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (12692, 527, 25, '320de554-78a2-4699-aec8-55b5472a874e', 'ACCEPTED', 4, 824, '2026-08-08 15:27:06.325634+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (12697, 527, 30, '1329cfbe-0fd3-494a-b9f2-cc1f4b82aaef', 'ACCEPTED', 5, 844, '2026-08-08 15:27:06.325763+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12696, 527, 29, '664cbb45-86cd-4048-bcc8-8a44a0561a40', 'ACCEPTED', 4, 876, '2026-08-08 15:27:06.325761+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (12767, 527, 118, '96357f6b-9889-4e8c-b15a-d6a209e6cd10', 'ACCEPTED', 5, 880, '2026-08-08 15:27:06.325984+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (12766, 527, 117, '8b4f24eb-ac7d-49e6-a4f0-e202087c76a9', 'ACCEPTED', 5, 888, '2026-08-08 15:27:06.325978+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (12768, 527, 119, 'e9b9ca59-2e91-45e5-a75a-63fe31edd8c7', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.32599+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (12769, 527, 120, '0c775174-170e-4212-8380-cbbec1a4cfc1', 'ACCEPTED', 4, 816, '2026-08-08 15:27:06.325995+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (12771, 527, 122, 'db226716-65ca-4df0-b60d-1dc428559455', 'ACCEPTED', 4, 796, '2026-08-08 15:27:06.326002+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (12770, 527, 121, 'cafb5174-0bed-4e40-b1a8-fd4962f5807e', 'ACCEPTED', 4, 852, '2026-08-08 15:27:06.326+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (12772, 527, 123, 'c53cbcc6-eba3-4e21-a61e-c981574e4729', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.326004+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (12773, 527, 124, '301e265f-99ac-46d7-a447-2928a6d1e286', 'ACCEPTED', 5, 828, '2026-08-08 15:27:06.326005+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (12774, 527, 125, '366e9b0e-ff3d-4071-9106-c21856d7cf3f', 'ACCEPTED', 5, 768, '2026-08-08 15:27:06.326007+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (12775, 527, 126, '5f604c69-4420-4457-8106-92a5ec89249d', 'ACCEPTED', 4, 844, '2026-08-08 15:27:06.326008+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (12777, 527, 128, '963fa0b4-4d23-482c-b237-263bdbc7c221', 'ACCEPTED', 5, 836, '2026-08-08 15:27:06.326016+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (12776, 527, 127, '96075399-7ea3-4597-8ca3-a5f451c05974', 'ACCEPTED', 5, 780, '2026-08-08 15:27:06.326009+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (12778, 527, 129, 'f5360a72-bc30-42b4-8c15-90929dbbbf63', 'ACCEPTED', 4, 816, '2026-08-08 15:27:06.326017+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (12780, 527, 131, 'ffb9d1fe-97ac-4661-b0d2-4727fb8015a6', 'ACCEPTED', 5, 792, '2026-08-08 15:27:06.32602+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (12779, 527, 130, 'afcc936f-5e45-4603-b498-55e96c9255d0', 'ACCEPTED', 5, 808, '2026-08-08 15:27:06.326019+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (12781, 527, 132, '0e9a305d-c31c-48d7-9792-ad8b73321ffd', 'ACCEPTED', 6, 788, '2026-08-08 15:27:06.326021+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (12782, 527, 133, 'a5566065-e4c4-4cf0-9c95-bf1bc735d856', 'ACCEPTED', 5, 840, '2026-08-08 15:27:06.326022+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (12783, 527, 134, 'c2dfab5f-aba0-48f3-9eb4-d701dcde4292', 'ACCEPTED', 4, 792, '2026-08-08 15:27:06.326023+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (12784, 527, 135, 'df43748b-c35f-485e-8fd4-a1eb9890e1b9', 'ACCEPTED', 5, 892, '2026-08-08 15:27:06.326025+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (12785, 527, 136, 'dd5ec926-028a-4101-9f75-77fe7482a680', 'ACCEPTED', 5, 824, '2026-08-08 15:27:06.326026+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (12786, 527, 137, 'b45110c0-ec0c-4d53-9906-b37a0e6e1ece', 'ACCEPTED', 6, 944, '2026-08-08 15:27:06.326027+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (12787, 527, 138, 'ca286e91-094e-43db-b542-456b2c9179ec', 'ACCEPTED', 5, 924, '2026-08-08 15:27:06.326028+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (9570, 470, 240, 'dcb06da2-56f5-41d9-9177-1a33dee32a91', 'ACCEPTED', 7, 872, '2026-06-21 10:31:42.195931+00', NULL, NULL, '-401027028');
INSERT INTO public.online_judge_submission_details VALUES (9571, 470, 241, 'c2c47682-b369-4241-a6c2-5157fe3d1bd7', 'ACCEPTED', 11, 952, '2026-06-21 10:31:42.195954+00', NULL, NULL, '-203314843');
INSERT INTO public.online_judge_submission_details VALUES (9569, 470, 239, 'ea31432b-75f7-4a2f-b2e7-ad055d20873c', 'ACCEPTED', 5, 1096, '2026-06-21 10:31:42.195881+00', NULL, NULL, '273849385');
INSERT INTO public.online_judge_submission_details VALUES (9572, 470, 242, 'f50d60b2-d9db-44d5-8ea0-7e02c56e2502', 'ACCEPTED', 7, 1028, '2026-06-21 10:31:42.195957+00', NULL, NULL, '283641974');
INSERT INTO public.online_judge_submission_details VALUES (9574, 470, 244, 'e6b9944a-11ef-435d-9cb4-e71442100f02', 'ACCEPTED', 6, 1092, '2026-06-21 10:31:42.195961+00', NULL, NULL, '-1431541138');
INSERT INTO public.online_judge_submission_details VALUES (9584, 470, 254, 'b4ea7131-f8bf-452b-a811-fa3a3e7e72fd', 'ACCEPTED', 8, 996, '2026-06-21 10:31:42.195984+00', NULL, NULL, '212429559');
INSERT INTO public.online_judge_submission_details VALUES (9575, 470, 245, '1284e4b6-0ad7-4ec7-8016-0f12ebcf651d', 'ACCEPTED', 12, 1068, '2026-06-21 10:31:42.195964+00', NULL, NULL, '-700642287');
INSERT INTO public.online_judge_submission_details VALUES (9578, 470, 248, 'e6330b6c-473c-4c5d-b284-73ed3675d6e3', 'ACCEPTED', 7, 872, '2026-06-21 10:31:42.19597+00', NULL, NULL, '-198032063');
INSERT INTO public.online_judge_submission_details VALUES (9586, 470, 256, '061edbdd-d95a-4864-ace5-30eb5a390650', 'ACCEPTED', 7, 996, '2026-06-21 10:31:42.195989+00', NULL, NULL, '497623033');
INSERT INTO public.online_judge_submission_details VALUES (9592, 470, 262, '6a78bd16-29a6-4f8b-ad95-de040b065586', 'ACCEPTED', 7, 1028, '2026-06-21 10:31:42.196003+00', NULL, NULL, '1666442378');
INSERT INTO public.online_judge_submission_details VALUES (9587, 470, 257, '1d419317-cfb3-4fa9-aa52-03fb97475e1e', 'ACCEPTED', 6, 864, '2026-06-21 10:31:42.195991+00', NULL, NULL, '422550355');
INSERT INTO public.online_judge_submission_details VALUES (9579, 470, 249, 'ef0ac286-02bd-48e8-933e-6499fa9f59f2', 'ACCEPTED', 5, 992, '2026-06-21 10:31:42.195973+00', NULL, NULL, '-211607636');
INSERT INTO public.online_judge_submission_details VALUES (9589, 470, 259, 'bc750f15-288e-440e-bb6c-2c77769a9fdd', 'ACCEPTED', 10, 868, '2026-06-21 10:31:42.195996+00', NULL, NULL, '579395528');
INSERT INTO public.online_judge_submission_details VALUES (9582, 470, 252, '57620493-1075-4816-bb78-8121fb0b610b', 'ACCEPTED', 6, 1012, '2026-06-21 10:31:42.19598+00', NULL, NULL, '483695203');
INSERT INTO public.online_judge_submission_details VALUES (9576, 470, 246, '332984de-a600-422a-8712-ad46a92f22a9', 'ACCEPTED', 5, 964, '2026-06-21 10:31:42.195966+00', NULL, NULL, '1266890788');
INSERT INTO public.online_judge_submission_details VALUES (9585, 470, 255, '3b834362-b583-42be-9774-97c3245850f1', 'ACCEPTED', 5, 1028, '2026-06-21 10:31:42.195987+00', NULL, NULL, '1706352153');
INSERT INTO public.online_judge_submission_details VALUES (9588, 470, 258, '3e3392d0-1076-4b6e-81dc-6b0d963aabd9', 'ACCEPTED', 5, 868, '2026-06-21 10:31:42.195994+00', NULL, NULL, '545030965');
INSERT INTO public.online_judge_submission_details VALUES (9591, 470, 261, '92411a6d-3db7-46ff-a0aa-4745cfac8f74', 'ACCEPTED', 5, 872, '2026-06-21 10:31:42.196001+00', NULL, NULL, '206560568');
INSERT INTO public.online_judge_submission_details VALUES (9590, 470, 260, '5c201b27-014e-4853-9580-b39d4f4c34ab', 'ACCEPTED', 5, 876, '2026-06-21 10:31:42.195998+00', NULL, NULL, '2588280959');
INSERT INTO public.online_judge_submission_details VALUES (9598, 470, 268, '1d106b1c-f337-4f02-8b3f-bdd2b70e8386', 'ACCEPTED', 6, 1024, '2026-06-21 10:31:42.196037+00', NULL, NULL, '-1014353723');
INSERT INTO public.online_judge_submission_details VALUES (9594, 470, 264, 'ba5fbf06-c27e-4f85-b16e-4ba825c4ef12', 'ACCEPTED', 4, 1032, '2026-06-21 10:31:42.196008+00', NULL, NULL, '917783106');
INSERT INTO public.online_judge_submission_details VALUES (9597, 470, 267, '2aaec15c-8dc2-4791-bcfc-f5c729a5ee0d', 'ACCEPTED', 4, 892, '2026-06-21 10:31:42.196034+00', NULL, NULL, '115400280');
INSERT INTO public.online_judge_submission_details VALUES (9595, 470, 265, 'd0e08f3c-7b6b-4015-b699-33277b5ea7e8', 'ACCEPTED', 5, 1024, '2026-06-21 10:31:42.19601+00', NULL, NULL, '1050493913');
INSERT INTO public.online_judge_submission_details VALUES (9603, 470, 273, '157fe90e-3eef-4346-b983-bb5084248aa1', 'ACCEPTED', 5, 1092, '2026-06-21 10:31:42.196048+00', NULL, NULL, '1049691599');
INSERT INTO public.online_judge_submission_details VALUES (9599, 470, 269, '85eb86b7-701a-4b0d-8a9b-758263854dd1', 'ACCEPTED', 7, 1032, '2026-06-21 10:31:42.196039+00', NULL, NULL, '-2147559414');
INSERT INTO public.online_judge_submission_details VALUES (9600, 470, 270, 'e2102da8-af3f-4415-881c-c50e26fdfcc7', 'ACCEPTED', 6, 1028, '2026-06-21 10:31:42.196041+00', NULL, NULL, '-1007456528');
INSERT INTO public.online_judge_submission_details VALUES (9607, 470, 277, '835f3a11-a4b0-4c31-a2bb-fd8565f58c5d', 'ACCEPTED', 5, 1020, '2026-06-21 10:31:42.196057+00', NULL, NULL, '-1256582043');
INSERT INTO public.online_judge_submission_details VALUES (9596, 470, 266, '8ab2db0e-a16a-4118-b69e-9083c57e62e9', 'ACCEPTED', 5, 1036, '2026-06-21 10:31:42.196032+00', NULL, NULL, '-597076279');
INSERT INTO public.online_judge_submission_details VALUES (9611, 470, 281, '835c910f-6edf-4b3c-9e7e-b076a5e633cb', 'ACCEPTED', 4, 1020, '2026-06-21 10:31:42.196066+00', NULL, NULL, '-1948669318');
INSERT INTO public.online_judge_submission_details VALUES (9601, 470, 271, '49296c8d-0c81-4cc7-ba0a-dbd3677cfe2b', 'ACCEPTED', 9, 1000, '2026-06-21 10:31:42.196043+00', NULL, NULL, '-556363809');
INSERT INTO public.online_judge_submission_details VALUES (9606, 470, 276, '4156f8d7-1822-45df-99e4-21a0ba7d0ac5', 'ACCEPTED', 7, 1040, '2026-06-21 10:31:42.196055+00', NULL, NULL, '-112175442');
INSERT INTO public.online_judge_submission_details VALUES (9610, 470, 280, '0e8fd110-7197-4b70-b7d7-b5a6f455df9c', 'ACCEPTED', 5, 1080, '2026-06-21 10:31:42.196064+00', NULL, NULL, '-1388090652');
INSERT INTO public.online_judge_submission_details VALUES (9608, 470, 278, '93d7f3d7-f5e1-4537-ab79-fb643eb05ac0', 'ACCEPTED', 4, 1084, '2026-06-21 10:31:42.196059+00', NULL, NULL, '665324595');
INSERT INTO public.online_judge_submission_details VALUES (9615, 470, 285, '371b7071-bd31-48c2-ab32-68a280d58162', 'ACCEPTED', 4, 1020, '2026-06-21 10:31:42.196077+00', NULL, NULL, '-1003208150');
INSERT INTO public.online_judge_submission_details VALUES (9609, 470, 279, 'abbf6db9-31a4-4d12-844e-ff09f4481152', 'ACCEPTED', 5, 1028, '2026-06-21 10:31:42.196061+00', NULL, NULL, '-283131955');
INSERT INTO public.online_judge_submission_details VALUES (9612, 470, 282, '9c03b623-1133-4603-99d9-69f463be0105', 'ACCEPTED', 6, 880, '2026-06-21 10:31:42.196068+00', NULL, NULL, '2225666200');
INSERT INTO public.online_judge_submission_details VALUES (9613, 470, 283, '420cf93e-a421-4f47-9f96-d8fafcb4bbea', 'ACCEPTED', 4, 1020, '2026-06-21 10:31:42.19607+00', NULL, NULL, '1082551175');
INSERT INTO public.online_judge_submission_details VALUES (9616, 470, 286, '505756ce-4048-4150-a3d1-4e4148187769', 'ACCEPTED', 4, 1020, '2026-06-21 10:31:42.196079+00', NULL, NULL, '-428385006');
INSERT INTO public.online_judge_submission_details VALUES (9621, 470, 291, '4490ffb6-845a-443c-8645-32dd5f0c4376', 'ACCEPTED', 6, 992, '2026-06-21 10:31:42.196091+00', NULL, NULL, '-546435835');
INSERT INTO public.online_judge_submission_details VALUES (9620, 470, 290, '0007a85c-ae5e-4da3-98cc-f051f866714a', 'ACCEPTED', 5, 1012, '2026-06-21 10:31:42.196089+00', NULL, NULL, '-756103384');
INSERT INTO public.online_judge_submission_details VALUES (9617, 470, 287, '1516683f-9433-49d5-9397-5804d76b7c41', 'ACCEPTED', 6, 1024, '2026-06-21 10:31:42.196082+00', NULL, NULL, '310533072');
INSERT INTO public.online_judge_submission_details VALUES (9623, 470, 293, '27f6b692-0a43-4c35-9031-fdd24df220d9', 'ACCEPTED', 5, 1024, '2026-06-21 10:31:42.196096+00', NULL, NULL, '-642496329');
INSERT INTO public.online_judge_submission_details VALUES (9626, 470, 296, 'd48cd7e6-3d78-43e5-a65a-9c6348429536', 'ACCEPTED', 8, 1092, '2026-06-21 10:31:42.196102+00', NULL, NULL, '-423710341');
INSERT INTO public.online_judge_submission_details VALUES (9622, 470, 292, 'd1787e59-7d4b-4d0d-a3c0-e931d04fdb1d', 'ACCEPTED', 9, 844, '2026-06-21 10:31:42.196093+00', NULL, NULL, '1267225372');
INSERT INTO public.online_judge_submission_details VALUES (9619, 470, 289, 'aff5d6a9-bfde-4228-90a1-78b820fa008b', 'ACCEPTED', 7, 1092, '2026-06-21 10:31:42.196087+00', NULL, NULL, '-325602117');
INSERT INTO public.online_judge_submission_details VALUES (9632, 470, 302, '4d22a8e7-88c0-48ac-9173-7c11718b9734', 'ACCEPTED', 4, 908, '2026-06-21 10:31:42.196116+00', NULL, NULL, '593436146');
INSERT INTO public.online_judge_submission_details VALUES (9625, 470, 295, '05a49cd8-7f31-476a-81ea-5facfd76ae20', 'ACCEPTED', 5, 868, '2026-06-21 10:31:42.1961+00', NULL, NULL, '-794284974');
INSERT INTO public.online_judge_submission_details VALUES (9631, 470, 301, 'a2a7fe68-d42c-4014-b232-d1cfdc89264c', 'ACCEPTED', 5, 1020, '2026-06-21 10:31:42.196113+00', NULL, NULL, '197287472');
INSERT INTO public.online_judge_submission_details VALUES (9627, 470, 297, 'fb8b5217-6031-4049-9eb3-f5380b3c76ef', 'ACCEPTED', 4, 1032, '2026-06-21 10:31:42.196104+00', NULL, NULL, '-874164890');
INSERT INTO public.online_judge_submission_details VALUES (9628, 470, 298, '83e5b943-ba6b-4e28-83e7-bc6bbd78ef98', 'ACCEPTED', 4, 1032, '2026-06-21 10:31:42.196107+00', NULL, NULL, '857940895');
INSERT INTO public.online_judge_submission_details VALUES (9635, 470, 305, '7f0fba4c-f66d-44f5-afd0-833d86544791', 'ACCEPTED', 4, 820, '2026-06-21 10:31:42.196124+00', NULL, NULL, '-193325116');
INSERT INTO public.online_judge_submission_details VALUES (9633, 470, 303, '290f26f5-d2d4-4bb3-ba61-4937c1d483e6', 'ACCEPTED', 4, 1096, '2026-06-21 10:31:42.196118+00', NULL, NULL, '-247107212');
INSERT INTO public.online_judge_submission_details VALUES (9638, 470, 308, 'e470a385-fcbe-4581-a23b-3805be359651', 'ACCEPTED', 4, 1004, '2026-06-21 10:31:42.19613+00', NULL, NULL, '-809478706');
INSERT INTO public.online_judge_submission_details VALUES (9630, 470, 300, '7a0a8cfd-8fa7-4c7c-85f2-4d30f3f32483', 'ACCEPTED', 5, 1008, '2026-06-21 10:31:42.196111+00', NULL, NULL, '1064057979');
INSERT INTO public.online_judge_submission_details VALUES (9634, 470, 304, 'b4dfbaf1-94f4-45d0-8330-b19e3ea746cc', 'ACCEPTED', 5, 1032, '2026-06-21 10:31:42.19612+00', NULL, NULL, '1428015247');
INSERT INTO public.online_judge_submission_details VALUES (9636, 470, 306, '60e7e880-1856-4d45-8a47-e80354558c31', 'ACCEPTED', 4, 1012, '2026-06-21 10:31:42.196126+00', NULL, NULL, '-869363187');
INSERT INTO public.online_judge_submission_details VALUES (9640, 470, 310, '01f6d54c-0c4e-475b-95f5-cd3a78ad05f4', 'ACCEPTED', 5, 1016, '2026-06-21 10:31:42.196135+00', NULL, NULL, '233362019');
INSERT INTO public.online_judge_submission_details VALUES (9641, 470, 311, '6cb01cb9-7b6c-4d1a-953a-37191f84318b', 'ACCEPTED', 7, 980, '2026-06-21 10:31:42.196137+00', NULL, NULL, '-366264446');
INSERT INTO public.online_judge_submission_details VALUES (9573, 470, 243, '15a7bc7e-ccaa-4bce-af6f-c20320533eab', 'ACCEPTED', 7, 844, '2026-06-21 10:31:42.195959+00', NULL, NULL, '-1959672151');
INSERT INTO public.online_judge_submission_details VALUES (9577, 470, 247, '0de5f3df-00e0-45ae-9539-734fcdf45e17', 'ACCEPTED', 9, 916, '2026-06-21 10:31:42.195968+00', NULL, NULL, '84391960');
INSERT INTO public.online_judge_submission_details VALUES (9581, 470, 251, '8b0bc343-47a6-42f8-87fa-ec3b1d38cc72', 'ACCEPTED', 7, 868, '2026-06-21 10:31:42.195978+00', NULL, NULL, '1942154673');
INSERT INTO public.online_judge_submission_details VALUES (9583, 470, 253, '963796a8-4fbe-4185-8048-8925d7f3ecc6', 'ACCEPTED', 5, 868, '2026-06-21 10:31:42.195982+00', NULL, NULL, '-887968648');
INSERT INTO public.online_judge_submission_details VALUES (9580, 470, 250, '57ec0013-6713-41f0-bc88-e9bdde6d24fd', 'ACCEPTED', 5, 1024, '2026-06-21 10:31:42.195975+00', NULL, NULL, '-751677862');
INSERT INTO public.online_judge_submission_details VALUES (9593, 470, 263, 'b6dfff7c-1602-4a0b-ae01-42e8bf03159a', 'ACCEPTED', 6, 872, '2026-06-21 10:31:42.196005+00', NULL, NULL, '580117325');
INSERT INTO public.online_judge_submission_details VALUES (9602, 470, 272, '4e3e31d0-8b3e-44eb-9e5e-87d9f32fe6e7', 'ACCEPTED', 5, 1012, '2026-06-21 10:31:42.196045+00', NULL, NULL, '-993490969');
INSERT INTO public.online_judge_submission_details VALUES (9605, 470, 275, 'aab66fc2-0892-40a5-9b07-7b301761bb6a', 'ACCEPTED', 5, 836, '2026-06-21 10:31:42.196052+00', NULL, NULL, '1840864532');
INSERT INTO public.online_judge_submission_details VALUES (9604, 470, 274, 'ac114b40-7ee1-4efc-a5e2-aafb41a07b71', 'ACCEPTED', 5, 836, '2026-06-21 10:31:42.19605+00', NULL, NULL, '719715075');
INSERT INTO public.online_judge_submission_details VALUES (9614, 470, 284, 'dca4c70f-4717-4b19-b5a2-3fedfa3bfb5b', 'ACCEPTED', 7, 868, '2026-06-21 10:31:42.196075+00', NULL, NULL, '-813982319');
INSERT INTO public.online_judge_submission_details VALUES (9618, 470, 288, '65fe604f-cd9b-467d-b77f-438b4a0d45ca', 'ACCEPTED', 5, 1012, '2026-06-21 10:31:42.196084+00', NULL, NULL, '-550640949');
INSERT INTO public.online_judge_submission_details VALUES (9624, 470, 294, 'a0265da7-22ef-4b1f-8b25-00fd3d3d3bfc', 'ACCEPTED', 8, 980, '2026-06-21 10:31:42.196098+00', NULL, NULL, '65733300');
INSERT INTO public.online_judge_submission_details VALUES (9629, 470, 299, '4087d64e-9195-4fb1-b0a2-a186e13b8e98', 'ACCEPTED', 5, 892, '2026-06-21 10:31:42.196109+00', NULL, NULL, '1008635290');
INSERT INTO public.online_judge_submission_details VALUES (9637, 470, 307, 'a8f51699-bc81-454b-ae11-2559a164b81e', 'ACCEPTED', 5, 1084, '2026-06-21 10:31:42.196128+00', NULL, NULL, '65578214');
INSERT INTO public.online_judge_submission_details VALUES (9639, 470, 309, '0d29f5ed-9ceb-40de-8a58-325d57e53d9d', 'ACCEPTED', 6, 1120, '2026-06-21 10:31:42.196132+00', NULL, NULL, '-345497442');
INSERT INTO public.online_judge_submission_details VALUES (9644, 470, 314, 'ddefb628-d1f5-417c-89e0-7c6920e10022', 'ACCEPTED', 6, 836, '2026-06-21 10:31:42.196144+00', NULL, NULL, '-735269831');
INSERT INTO public.online_judge_submission_details VALUES (9643, 470, 313, '11d6e005-f384-4c91-adaf-4acba4276665', 'ACCEPTED', 6, 1024, '2026-06-21 10:31:42.196142+00', NULL, NULL, '-731432829');
INSERT INTO public.online_judge_submission_details VALUES (9648, 470, 318, 'ec34f02f-1604-4a7f-b4e8-74cbab4b9126', 'ACCEPTED', 5, 1024, '2026-06-21 10:31:42.196158+00', NULL, NULL, '968934157');
INSERT INTO public.online_judge_submission_details VALUES (9646, 470, 316, '7da7472d-1dc9-4575-be9c-993b2950d5a4', 'ACCEPTED', 4, 1016, '2026-06-21 10:31:42.196154+00', NULL, NULL, '-620185796');
INSERT INTO public.online_judge_submission_details VALUES (9647, 470, 317, 'f629d029-81e3-4772-b4bf-02d324ac2311', 'ACCEPTED', 4, 884, '2026-06-21 10:31:42.196156+00', NULL, NULL, '-1637003401');
INSERT INTO public.online_judge_submission_details VALUES (9642, 470, 312, '1e7c73eb-86d7-4142-8447-87d762364e3e', 'ACCEPTED', 6, 1032, '2026-06-21 10:31:42.196139+00', NULL, NULL, '-541492457');
INSERT INTO public.online_judge_submission_details VALUES (9651, 470, 321, '0e19864d-8257-4747-8fa2-1c94b527b711', 'ACCEPTED', 6, 1028, '2026-06-21 10:31:42.19617+00', NULL, NULL, '-581679214');
INSERT INTO public.online_judge_submission_details VALUES (9653, 470, 323, 'd4934141-4267-41cc-9177-ba9c93fe58ae', 'ACCEPTED', 4, 876, '2026-06-21 10:31:42.196174+00', NULL, NULL, '1097793035');
INSERT INTO public.online_judge_submission_details VALUES (9657, 470, 327, '5cb8d0d9-62b4-43f2-91dd-e50ced03d0f3', 'ACCEPTED', 5, 880, '2026-06-21 10:31:42.196183+00', NULL, NULL, '-822643951');
INSERT INTO public.online_judge_submission_details VALUES (9645, 470, 315, 'ccf31784-474f-4996-8ee8-11d396bfcb35', 'ACCEPTED', 6, 864, '2026-06-21 10:31:42.196151+00', NULL, NULL, '452408128');
INSERT INTO public.online_judge_submission_details VALUES (9652, 470, 322, 'dfe27e9f-9872-4001-9ce4-e433b05f76d5', 'ACCEPTED', 7, 1000, '2026-06-21 10:31:42.196172+00', NULL, NULL, '276496313');
INSERT INTO public.online_judge_submission_details VALUES (9649, 470, 319, 'b3afa286-4139-4bfe-a68f-8802c9cff3a8', 'ACCEPTED', 5, 1092, '2026-06-21 10:31:42.19616+00', NULL, NULL, '-902593901');
INSERT INTO public.online_judge_submission_details VALUES (9660, 470, 330, '603062c7-71a6-4951-8414-931deb2c0cbf', 'ACCEPTED', 5, 1032, '2026-06-21 10:31:42.19619+00', NULL, NULL, '-786602146');
INSERT INTO public.online_judge_submission_details VALUES (9655, 470, 325, '24dcfa06-0ad6-464e-8060-6aa557c70b13', 'ACCEPTED', 5, 1024, '2026-06-21 10:31:42.196179+00', NULL, NULL, '1643460398');
INSERT INTO public.online_judge_submission_details VALUES (9650, 470, 320, '7aac3159-8030-4028-9f3d-f48f461cf928', 'ACCEPTED', 5, 1012, '2026-06-21 10:31:42.196168+00', NULL, NULL, '-630572956');
INSERT INTO public.online_judge_submission_details VALUES (9659, 470, 329, 'b02cc23a-953d-4028-ab7b-a75e5feadb91', 'ACCEPTED', 5, 1040, '2026-06-21 10:31:42.196188+00', NULL, NULL, '-186053771');
INSERT INTO public.online_judge_submission_details VALUES (9658, 470, 328, 'b18ca43c-596f-4999-86eb-c4295aa2ea3f', 'ACCEPTED', 5, 1024, '2026-06-21 10:31:42.196185+00', NULL, NULL, '-253147592');
INSERT INTO public.online_judge_submission_details VALUES (9656, 470, 326, '2a7b1512-040f-4fce-9251-cbcad1cecb28', 'ACCEPTED', 5, 1028, '2026-06-21 10:31:42.196181+00', NULL, NULL, '-879751615');
INSERT INTO public.online_judge_submission_details VALUES (9661, 470, 331, '67f4f31d-1932-4d48-bfbf-a7a9ed6b763e', 'ACCEPTED', 6, 984, '2026-06-21 10:31:42.196192+00', NULL, NULL, '647440956');
INSERT INTO public.online_judge_submission_details VALUES (9662, 470, 332, '558842a6-3a2d-4a35-bc47-3b7716ea343c', 'ACCEPTED', 7, 908, '2026-06-21 10:31:42.196195+00', NULL, NULL, '-1847625062');
INSERT INTO public.online_judge_submission_details VALUES (9654, 470, 324, 'af2d6283-5699-469d-ac9c-940a566b21a9', 'ACCEPTED', 7, 880, '2026-06-21 10:31:42.196177+00', NULL, NULL, '1297326160');
INSERT INTO public.online_judge_submission_details VALUES (9663, 470, 333, '49423aae-a777-41ea-ad47-eaebeada98f3', 'ACCEPTED', 3, 1068, '2026-06-21 10:31:42.196197+00', NULL, NULL, '60626420');
INSERT INTO public.online_judge_submission_details VALUES (9664, 470, 334, '0e084e07-8d73-4f86-8299-b32811235eaf', 'ACCEPTED', 5, 1056, '2026-06-21 10:31:42.196199+00', NULL, NULL, '-511442434');
INSERT INTO public.online_judge_submission_details VALUES (9666, 470, 336, 'a4775a79-55ad-4fee-be99-bd9f97536f21', 'ACCEPTED', 3, 1028, '2026-06-21 10:31:42.196204+00', NULL, NULL, '-635336328');
INSERT INTO public.online_judge_submission_details VALUES (9668, 470, 338, 'f0b09d6b-ee64-4bd7-beda-060d7e0d6b42', 'ACCEPTED', 3, 1056, '2026-06-21 10:31:42.196209+00', NULL, NULL, '-685897372');
INSERT INTO public.online_judge_submission_details VALUES (9667, 470, 337, 'e21dbcee-f1cb-482b-ba3d-e500d6cb6906', 'ACCEPTED', 2, 1132, '2026-06-21 10:31:42.196207+00', NULL, NULL, '508540796');
INSERT INTO public.online_judge_submission_details VALUES (9665, 470, 335, 'b028855b-e71e-4cbc-91e0-da31477eae03', 'ACCEPTED', 2, 1056, '2026-06-21 10:31:42.196201+00', NULL, NULL, '-112641021');
INSERT INTO public.online_judge_submission_details VALUES (10576, 489, 28, 'bc28b438-b104-4cb2-bdfd-8968caf37491', 'ACCEPTED', 10, 872, '2026-06-26 06:40:22.943728+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (10574, 489, 26, 'fd0ba314-162c-4829-ba59-641ac75d8408', 'ACCEPTED', 6, 1092, '2026-06-26 06:40:22.943721+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (10578, 489, 30, '4a9f3f25-0d32-49cd-98d5-40af503f90d7', 'ACCEPTED', 7, 1032, '2026-06-26 06:40:22.943732+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10571, 489, 23, '4db3b7e9-8012-42f8-acfe-15d6cbacd052', 'ACCEPTED', 9, 868, '2026-06-26 06:40:22.943715+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10582, 489, 34, '95e9e17d-4c73-46d4-89e9-06d569821cb9', 'ACCEPTED', 5, 1076, '2026-06-26 06:40:22.94374+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (10575, 489, 27, '00a1cf0d-820b-482b-8305-043444883f1d', 'ACCEPTED', 7, 1016, '2026-06-26 06:40:22.943723+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10577, 489, 29, '5924428f-ece6-44e7-aff4-b4c8a1ab62dc', 'ACCEPTED', 5, 1096, '2026-06-26 06:40:22.94373+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (10570, 489, 22, '428e69ea-ff5d-406a-a12b-6319933f2933', 'ACCEPTED', 20, 1008, '2026-06-26 06:40:22.943712+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (10573, 489, 25, '70eaf641-2467-415b-bd48-860e0711838f', 'ACCEPTED', 7, 876, '2026-06-26 06:40:22.943719+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (10584, 489, 36, '161b7c5d-3740-48d2-b0d3-5b21fb72ce97', 'ACCEPTED', 5, 868, '2026-06-26 06:40:22.943744+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (10572, 489, 24, 'bc2c9aca-7ec9-45dc-9223-7b2d06453250', 'ACCEPTED', 8, 1012, '2026-06-26 06:40:22.943717+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10569, 489, 21, '3844308b-0a89-4638-9543-0ae964e51172', 'ACCEPTED', 8, 984, '2026-06-26 06:40:22.943702+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (10586, 489, 38, '32a9be52-0288-4f33-8708-834a39a7f503', 'ACCEPTED', 6, 876, '2026-06-26 06:40:22.943748+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (10591, 489, 61, '821531a1-e5fe-492a-968c-49547b55e011', 'ACCEPTED', 5, 868, '2026-06-26 06:40:22.94376+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (10580, 489, 32, '11270417-0415-4942-9112-b4cc73ecfd31', 'ACCEPTED', 4, 864, '2026-06-26 06:40:22.943736+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10585, 489, 37, '1193123e-61ab-48be-b98b-6f00a1422b92', 'ACCEPTED', 5, 1012, '2026-06-26 06:40:22.943746+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10588, 489, 58, '78b29147-518f-46be-b1be-659b1f3fc391', 'ACCEPTED', 6, 992, '2026-06-26 06:40:22.943752+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (10583, 489, 35, '432b4515-91f0-4384-8036-7b8e8e6dd211', 'ACCEPTED', 5, 1120, '2026-06-26 06:40:22.943742+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (10590, 489, 60, 'b6c3736b-31eb-4794-9806-908caf9c9b23', 'ACCEPTED', 6, 892, '2026-06-26 06:40:22.943757+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (10587, 489, 57, 'ed7e0bcd-9c22-4aba-8c2c-19d035f57601', 'ACCEPTED', 6, 1024, '2026-06-26 06:40:22.94375+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (10589, 489, 59, 'a62a13de-103c-4459-bc66-7003107d24ed', 'ACCEPTED', 7, 1028, '2026-06-26 06:40:22.943754+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (10579, 489, 31, 'ae08cdbc-428d-4076-9d20-b32819cbeb7e', 'ACCEPTED', 5, 1028, '2026-06-26 06:40:22.943734+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (10581, 489, 33, 'c4ffe90f-d42e-43b3-9016-9ad17763fc78', 'ACCEPTED', 6, 884, '2026-06-26 06:40:22.943738+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (10597, 489, 67, '38feab88-739c-4654-b0f9-33f4e257c09d', 'ACCEPTED', 7, 876, '2026-06-26 06:40:22.943772+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (10596, 489, 66, 'fd15e247-91bb-4def-a6b9-f4400440beea', 'ACCEPTED', 4, 864, '2026-06-26 06:40:22.94377+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (10594, 489, 64, '1fc3a367-8b1f-4d0e-b698-488055c810b5', 'ACCEPTED', 4, 1124, '2026-06-26 06:40:22.943766+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (10601, 489, 71, '894b1652-496e-4b52-9f60-43736740d3d1', 'ACCEPTED', 4, 1116, '2026-06-26 06:40:22.943779+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (10599, 489, 69, '0289c400-c446-4979-b263-f3f3e21b4913', 'ACCEPTED', 7, 928, '2026-06-26 06:40:22.943775+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (10609, 489, 79, '422c17f4-1ce6-4dfc-8c83-b1dd7c5daf5a', 'ACCEPTED', 4, 988, '2026-06-26 06:40:22.943796+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (10612, 489, 82, '14c226d6-fc3b-4aca-830c-fc3cf5a9d3ef', 'ACCEPTED', 4, 864, '2026-06-26 06:40:22.943802+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (10593, 489, 63, '08d0fb93-cb9c-4bfe-926d-97b3037e2b85', 'ACCEPTED', 5, 992, '2026-06-26 06:40:22.943764+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (10606, 489, 76, 'a081e36a-0fa0-4a3c-8450-f2a536821e5e', 'ACCEPTED', 5, 1032, '2026-06-26 06:40:22.94379+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (10598, 489, 68, '3a1a6c18-4a68-4ca0-87aa-a006b1e4819e', 'ACCEPTED', 5, 848, '2026-06-26 06:40:22.943774+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (10600, 489, 70, '8e4d0854-80e5-42da-8c2c-77da2c58d92b', 'ACCEPTED', 5, 876, '2026-06-26 06:40:22.943777+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (10616, 489, 86, '45d2d9b4-c452-4636-8fd4-3d247ad51582', 'ACCEPTED', 5, 1088, '2026-06-26 06:40:22.943809+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (10604, 489, 74, 'aba485b7-78c3-4308-a1e6-68b6242832ab', 'ACCEPTED', 9, 880, '2026-06-26 06:40:22.943785+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (10623, 489, 93, 'b9411217-8237-45e2-acd5-eed452ed468d', 'ACCEPTED', 5, 1076, '2026-06-26 06:40:22.943828+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (10622, 489, 92, '37bb9ece-cf8e-4dfe-bf1e-b28c39d7b41f', 'ACCEPTED', 4, 1056, '2026-06-26 06:40:22.943826+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (10602, 489, 72, 'f0b09f14-4686-4762-949e-accae0bb1c72', 'ACCEPTED', 5, 1036, '2026-06-26 06:40:22.943781+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (10611, 489, 81, 'd85770bd-e055-42b8-8aa2-329918d6a211', 'ACCEPTED', 4, 1084, '2026-06-26 06:40:22.9438+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (10624, 489, 94, '6506db9a-ae5f-4d00-a5af-591aca952474', 'ACCEPTED', 5, 1020, '2026-06-26 06:40:22.94383+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (10621, 489, 91, '761e7acc-6646-493e-a562-c290278c311e', 'ACCEPTED', 4, 1024, '2026-06-26 06:40:22.943824+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (10605, 489, 75, '166492a8-1545-4022-b612-59cba272e2c4', 'ACCEPTED', 5, 876, '2026-06-26 06:40:22.943787+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (10617, 489, 87, 'b7f4f516-2c9d-4aae-9eab-9200b5e2e998', 'ACCEPTED', 3, 864, '2026-06-26 06:40:22.943811+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (10626, 489, 96, '664855f8-bed6-480f-9694-d3e5a0f28821', 'ACCEPTED', 3, 1056, '2026-06-26 06:40:22.943834+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (10628, 489, 98, '9ce8833c-40e5-410b-b899-25112c2a6104', 'ACCEPTED', 2, 1028, '2026-06-26 06:40:22.943838+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (10627, 489, 97, '00876fa6-4750-4d0f-af43-25b72ed201c2', 'ACCEPTED', 3, 1056, '2026-06-26 06:40:22.943836+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (10629, 489, 99, 'b6d42d31-756a-4b85-a088-1202d614c764', 'ACCEPTED', 2, 1264, '2026-06-26 06:40:22.94384+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (10619, 489, 89, 'c2857efe-be6b-45d2-9450-a3b95a3a7e2b', 'ACCEPTED', 4, 1016, '2026-06-26 06:40:22.94382+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (10639, 489, 109, '228c607a-9984-422e-aac4-86f545b4b371', 'ACCEPTED', 7, 856, '2026-06-26 06:40:22.943861+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (10633, 489, 103, '0c524dce-3edd-4140-bfe1-f2e8ecb2ae4c', 'ACCEPTED', 5, 1020, '2026-06-26 06:40:22.943848+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (10646, 489, 116, 'ec5f3925-a4f3-446e-8a0a-57faca7e9b85', 'ACCEPTED', 6, 900, '2026-06-26 06:40:22.943875+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (10649, 489, 119, 'b7b7c069-10a2-4863-9388-64f13d8de422', 'ACCEPTED', 4, 1076, '2026-06-26 06:40:22.943881+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (10632, 489, 102, '5101c0e6-3a73-4d42-b300-bbe584705a3b', 'ACCEPTED', 6, 1024, '2026-06-26 06:40:22.943846+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (10634, 489, 104, 'a06cc952-7745-4964-9884-0b1a2bfa01c4', 'ACCEPTED', 6, 1020, '2026-06-26 06:40:22.94385+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (10635, 489, 105, 'e7a9001d-bac4-4ff1-bf16-37d3ffb9b48f', 'ACCEPTED', 5, 1020, '2026-06-26 06:40:22.943853+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (10651, 489, 121, '6e653563-5dbc-4d35-965a-6b54c59e71c2', 'ACCEPTED', 4, 984, '2026-06-26 06:40:22.943885+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (10647, 489, 117, '4c79ac3a-da50-4757-a123-33b9f8246fb6', 'ACCEPTED', 4, 868, '2026-06-26 06:40:22.943878+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (10645, 489, 115, '6e3ed0b3-8415-4222-b3c4-fad93d9daeaa', 'ACCEPTED', 5, 872, '2026-06-26 06:40:22.943874+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (10642, 489, 112, 'a60a7e97-23e2-4126-93e5-be4e9f876c0a', 'ACCEPTED', 5, 864, '2026-06-26 06:40:22.943868+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (10638, 489, 108, '614a87bb-e917-4d99-bf5b-d89c10d03f26', 'ACCEPTED', 6, 1092, '2026-06-26 06:40:22.943859+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (10637, 489, 107, 'fbd867cc-6678-458d-967b-4bfc6c19a124', 'ACCEPTED', 6, 980, '2026-06-26 06:40:22.943857+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (10636, 489, 106, '82630679-0a81-4eb6-b17d-4cc012cade08', 'ACCEPTED', 5, 868, '2026-06-26 06:40:22.943855+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (10641, 489, 111, '18e28a16-75c2-4d8a-8157-57ca039fa681', 'ACCEPTED', 9, 1024, '2026-06-26 06:40:22.943865+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (10648, 489, 118, '523807aa-bf6e-45bf-9b58-c1f0a24be243', 'ACCEPTED', 4, 1016, '2026-06-26 06:40:22.943879+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (10631, 489, 101, '99efeacd-74c3-435b-bcfc-c88ba29ba0a2', 'ACCEPTED', 4, 828, '2026-06-26 06:40:22.943844+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (10630, 489, 100, 'f18b82fe-08a5-4082-9aca-436ba68767d3', 'ACCEPTED', 4, 872, '2026-06-26 06:40:22.943842+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (10650, 489, 120, 'b367fbcd-78bb-46d4-bdec-6fc26eeb2286', 'ACCEPTED', 4, 1096, '2026-06-26 06:40:22.943883+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (10643, 489, 113, '0b5df781-6151-4325-82a3-099b7012b6ee', 'ACCEPTED', 5, 1012, '2026-06-26 06:40:22.94387+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (10653, 489, 123, '83e2f4c5-baa1-4dd4-8afe-ecb7b1a2f88b', 'ACCEPTED', 5, 864, '2026-06-26 06:40:22.943889+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (10644, 489, 114, '8760b593-efac-48d8-be73-9aa1e0e08254', 'ACCEPTED', 6, 1068, '2026-06-26 06:40:22.943872+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (10652, 489, 122, 'aceff6f6-c915-41aa-a9ce-929b2cf71a3f', 'ACCEPTED', 4, 1104, '2026-06-26 06:40:22.943887+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (10640, 489, 110, 'b286259b-d4cf-49d9-a3c9-890977b9df65', 'ACCEPTED', 4, 972, '2026-06-26 06:40:22.943863+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (10654, 489, 124, '912a2573-37ed-4805-b07c-2f8643f30013', 'ACCEPTED', 4, 1088, '2026-06-26 06:40:22.943891+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (10655, 489, 125, '3192d753-e137-4141-a955-c2951ae6edc2', 'ACCEPTED', 5, 1020, '2026-06-26 06:40:22.943892+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (10659, 489, 129, '0e865341-0e2f-44a4-9bc3-6acc018e0812', 'ACCEPTED', 5, 864, '2026-06-26 06:40:22.9439+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (10658, 489, 128, '02dc0b4f-b8b8-491f-a4d8-4b6123c775ce', 'ACCEPTED', 5, 1092, '2026-06-26 06:40:22.943899+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (10656, 489, 126, '79f97c59-c718-4ed6-8457-efa475ac0596', 'ACCEPTED', 5, 988, '2026-06-26 06:40:22.943894+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (10657, 489, 127, '5f2ee1d2-00b2-48b8-be87-dfd39cc42c70', 'ACCEPTED', 4, 1044, '2026-06-26 06:40:22.943896+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10660, 489, 130, '0d9b8301-c3d8-4dec-8dd2-dc24b4d126b5', 'ACCEPTED', 5, 1024, '2026-06-26 06:40:22.943902+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (10592, 489, 62, '5095f4d0-52e9-4e2e-8122-625931e6ba87', 'ACCEPTED', 4, 888, '2026-06-26 06:40:22.943762+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (10595, 489, 65, '9e25b956-c4bf-4670-b8de-803931cbc88e', 'ACCEPTED', 5, 1084, '2026-06-26 06:40:22.943768+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (10610, 489, 80, '462ef62c-fd5a-47e7-8f76-ac387afecacd', 'ACCEPTED', 6, 880, '2026-06-26 06:40:22.943798+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (10603, 489, 73, '3554a38f-980e-4e81-ae5b-ad2f9ba77c9f', 'ACCEPTED', 5, 1068, '2026-06-26 06:40:22.943783+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (10618, 489, 88, '87a0e461-1aa9-484c-af14-34fe70a988ca', 'ACCEPTED', 4, 892, '2026-06-26 06:40:22.943813+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (10613, 489, 83, '8fd3aaf2-8acc-4572-acbb-36eb0636293a', 'ACCEPTED', 7, 1024, '2026-06-26 06:40:22.943803+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (10608, 489, 78, 'ce4cd094-a3e8-41c8-9985-01ac358109a9', 'ACCEPTED', 4, 996, '2026-06-26 06:40:22.943794+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (10607, 489, 77, '550aebdb-47d5-471b-b9a0-0ae717cc1709', 'ACCEPTED', 6, 984, '2026-06-26 06:40:22.943792+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (10620, 489, 90, '9cd680c3-bd5e-424e-a848-6504129c2626', 'ACCEPTED', 4, 904, '2026-06-26 06:40:22.943822+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (10615, 489, 85, 'd7523272-ad5a-4872-bbc7-23747fe4f8b1', 'ACCEPTED', 4, 864, '2026-06-26 06:40:22.943807+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (10614, 489, 84, 'af418d1c-07c3-40a2-a9b1-71e8f416f2f1', 'ACCEPTED', 7, 836, '2026-06-26 06:40:22.943805+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (10625, 489, 95, '3efdadb3-1baf-4c8f-bc44-84e1abda2c6b', 'ACCEPTED', 3, 1056, '2026-06-26 06:40:22.943832+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (10662, 489, 132, '64ae9c33-ed2e-4e34-ab82-48a0f985d3d0', 'ACCEPTED', 6, 1020, '2026-06-26 06:40:22.943906+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (10661, 489, 131, 'bae2c250-b239-41a9-add0-9b5cfb8bbc89', 'ACCEPTED', 4, 1020, '2026-06-26 06:40:22.943904+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (10663, 489, 133, '4da6885c-4575-4bcd-a173-cac54e13cd4a', 'ACCEPTED', 4, 1012, '2026-06-26 06:40:22.943908+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (10666, 489, 136, '02fef4ab-446f-4327-b233-5b4ed9c24516', 'ACCEPTED', 4, 1020, '2026-06-26 06:40:22.943914+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (10664, 489, 134, '392eadfc-4ae2-4d2c-a224-1b7805968e2f', 'ACCEPTED', 4, 988, '2026-06-26 06:40:22.94391+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (10665, 489, 135, '9ce2f1dc-8c9b-4543-97f1-18dd9171a79d', 'ACCEPTED', 4, 984, '2026-06-26 06:40:22.943912+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (10667, 489, 137, '6211aee5-34aa-4d51-a2aa-719cb00b4d3f', 'ACCEPTED', 3, 1052, '2026-06-26 06:40:22.943915+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (10668, 489, 138, 'd81b9300-e736-4974-9fff-344b4a58a787', 'ACCEPTED', 2, 1052, '2026-06-26 06:40:22.943917+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (10705, 490, 75, '368683c5-eb0c-487f-9592-c4591a447cda', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399341+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10706, 490, 76, '651128ce-7d6b-4463-a295-e5fa5a2e2250', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399342+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10708, 490, 78, 'c1626652-9ea2-4249-b605-d93462e087ad', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399344+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10670, 490, 22, '80b8ef62-24b8-4b7c-bc7c-06ff995eeee8', 'ACCEPTED', 5, 868, '2026-06-26 06:41:23.399281+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (10669, 490, 21, '396dae93-76ac-4794-99b5-1a777a270f76', 'ACCEPTED', 5, 1028, '2026-06-26 06:41:23.399278+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (10680, 490, 32, 'fc418a11-a4c0-4aaa-b1d8-cd8bf90e21c0', 'ACCEPTED', 5, 824, '2026-06-26 06:41:23.399301+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10688, 490, 58, 'd35dddc0-271a-4f7f-839d-54788a8b749a', 'ACCEPTED', 5, 1048, '2026-06-26 06:41:23.399311+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (10677, 490, 29, 'a9f4400b-e956-410f-9126-eec2b1404dc4', 'ACCEPTED', 4, 1020, '2026-06-26 06:41:23.399291+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (10671, 490, 23, 'cca83c1d-290c-4c90-b4e0-89c741fbdbce', 'ACCEPTED', 4, 1024, '2026-06-26 06:41:23.399282+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10679, 490, 31, 'd10d220c-21e3-4b31-9ae0-c069d30efc4a', 'ACCEPTED', 10, 868, '2026-06-26 06:41:23.399299+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (10674, 490, 26, 'd59a4d57-202c-475f-a54a-36ec9e0748e4', 'ACCEPTED', 8, 1016, '2026-06-26 06:41:23.399287+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (10686, 490, 38, '7568541e-2901-4bba-b0d6-73ad4724918a', 'ACCEPTED', 6, 876, '2026-06-26 06:41:23.399308+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (10675, 490, 27, '33b16169-991d-4665-ae29-9e13f6aa8e8c', 'ACCEPTED', 6, 864, '2026-06-26 06:41:23.399288+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10691, 490, 61, '1799457b-c8c4-45a8-b25f-360c94c44256', 'ACCEPTED', 5, 1084, '2026-06-26 06:41:23.399314+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (10692, 490, 62, 'a0f9780c-ba4e-41eb-887d-86cd8dae182d', 'ACCEPTED', 6, 844, '2026-06-26 06:41:23.399316+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (10678, 490, 30, 'baf14ef4-01e4-417d-b7ab-983dd01113d4', 'ACCEPTED', 5, 872, '2026-06-26 06:41:23.399292+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10676, 490, 28, '05c9f4e9-f8da-44ee-a006-e806970fff6d', 'ACCEPTED', 5, 1036, '2026-06-26 06:41:23.39929+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (10689, 490, 59, 'fe2a176b-db49-4632-8fab-5e20a1cd0a14', 'ACCEPTED', 5, 872, '2026-06-26 06:41:23.399312+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (10672, 490, 24, 'f597b8c5-9131-40d2-87ec-99f334a1091f', 'ACCEPTED', 5, 864, '2026-06-26 06:41:23.399284+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10690, 490, 60, '86d05601-78a1-4c44-bf6a-118aab48514a', 'ACCEPTED', 4, 940, '2026-06-26 06:41:23.399313+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (10683, 490, 35, '6d572da9-e601-4920-9ac8-1bda3c2e6381', 'ACCEPTED', 4, 1028, '2026-06-26 06:41:23.399305+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (10684, 490, 36, 'be9898fe-9b69-4b95-ac1c-578b2f1a32e5', 'ACCEPTED', 4, 1084, '2026-06-26 06:41:23.399306+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (10682, 490, 34, '267a758b-1ce7-4f38-88db-dca4c5173ceb', 'ACCEPTED', 5, 1020, '2026-06-26 06:41:23.399303+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (10673, 490, 25, '1541aece-2aad-41a8-967f-b5e1bf49bd9e', 'ACCEPTED', 4, 1028, '2026-06-26 06:41:23.399286+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (10681, 490, 33, '5f92bad0-5237-4c2b-830d-dd3d386ac6c2', 'ACCEPTED', 6, 1016, '2026-06-26 06:41:23.399302+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (10685, 490, 37, 'fcbee987-b772-422d-b5dc-7bebec8d2ca2', 'ACCEPTED', 5, 1072, '2026-06-26 06:41:23.399307+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10687, 490, 57, '08444095-84a6-4c92-810e-f16d37391b02', 'ACCEPTED', 7, 1016, '2026-06-26 06:41:23.399309+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (10693, 490, 63, 'd8a405c1-8dba-4dfa-97e3-4f5d03e32d83', 'ACCEPTED', 4, 824, '2026-06-26 06:41:23.399317+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (10694, 490, 64, 'a7629362-49db-4ebf-810f-c74997956522', 'ACCEPTED', 5, 864, '2026-06-26 06:41:23.399319+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (10699, 490, 69, '3f3433f3-6b6b-4e35-a6bc-47444b0b63b3', 'ACCEPTED', 4, 868, '2026-06-26 06:41:23.399333+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (10696, 490, 66, '17997f24-fa38-44c7-ba73-f6496222c0f9', 'ACCEPTED', 4, 872, '2026-06-26 06:41:23.399329+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (10695, 490, 65, '6106d8ea-0e25-44b4-9c11-af4982dda9cd', 'ACCEPTED', 4, 1024, '2026-06-26 06:41:23.39932+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (10700, 490, 70, '14e975b2-12a7-4b33-bc2c-2b527ea76adc', 'ACCEPTED', 5, 984, '2026-06-26 06:41:23.399334+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (10703, 490, 73, 'dc2fdcb0-1214-45e5-b62c-46a1467e9f5b', 'ACCEPTED', 6, 1016, '2026-06-26 06:41:23.399338+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (10698, 490, 68, '60ad2de9-31f1-4541-8d70-4b131d37e872', 'ACCEPTED', 4, 1024, '2026-06-26 06:41:23.399332+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (10707, 490, 77, '693d5202-4f10-42b3-8dfb-824d9a299352', 'ACCEPTED', 4, 1088, '2026-06-26 06:41:23.399343+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (10697, 490, 67, '9a47d6cd-ae31-4fe8-a359-877d8bf1eb40', 'ACCEPTED', 4, 864, '2026-06-26 06:41:23.39933+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (10701, 490, 71, 'efda570b-1d10-4a5d-809a-6993ef12e80b', 'ACCEPTED', 5, 860, '2026-06-26 06:41:23.399336+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (10702, 490, 72, '19820c54-4275-4dfa-a137-bea830372f82', 'ACCEPTED', 4, 1024, '2026-06-26 06:41:23.399337+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (10709, 490, 79, 'd6017809-a192-4064-beb8-92d9292dd7c8', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399345+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10710, 490, 80, '0580075f-fd71-417a-897e-5a10e95130bd', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399347+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10711, 490, 81, '5c7e6397-c1b9-4995-a932-a8224963fe63', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399348+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10712, 490, 82, '7a3939a3-9998-4afe-8aaf-9088c762af94', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399349+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10714, 490, 84, '3a50dc0d-2af6-4e90-8878-c930e0da47af', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399351+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10715, 490, 85, '29e43fbf-be63-43dd-8fce-cc8a0f150370', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399353+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10716, 490, 86, '951f8324-7985-4dfb-a0f7-fee60cbee637', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399354+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10717, 490, 87, 'bec5c2a2-6dba-4afe-b4f3-fbf19478f7fd', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399355+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10718, 490, 88, '5a0a557d-b18e-4f29-9acb-637707bffebc', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399356+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10719, 490, 89, '9c7882d3-1ada-4cc4-8c7f-4cb08f79b7fb', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399358+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10720, 490, 90, '185fb1d3-b140-4fc4-80a9-5ec09a001faa', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399359+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10721, 490, 91, '090386f8-331d-4cc9-bd4d-f1e1a40f6cbf', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399361+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10722, 490, 92, 'ac975f21-7b33-4c0c-9256-3c81024c5658', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399362+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10723, 490, 93, '59500175-3e9e-43c6-ab53-69e00296e075', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399364+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10724, 490, 94, '8acf2224-10e5-4727-818c-af1f255a3cb1', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399366+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10725, 490, 95, 'ffd540ef-6125-4a44-81d9-7929e0d349b8', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399367+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10726, 490, 96, '2c28646d-cfaf-4c66-92ee-9059de74b41b', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399368+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10727, 490, 97, '9ea2fbd0-2bd2-47be-a8ea-c5fa04126822', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399369+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10728, 490, 98, '164ab10d-59e5-4cec-9525-69356f4b14ab', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.39937+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10729, 490, 99, 'd4a74b52-3b85-44f2-b324-40899cc1544d', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399371+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10730, 490, 100, 'ee461e84-776c-43fd-af57-a9348b7cca56', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399373+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10731, 490, 101, 'b2072826-05cc-4018-8235-3e3000171307', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399374+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10732, 490, 102, 'a5797bcc-f783-433c-8ad0-7c6b8b3735de', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399375+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10733, 490, 103, '54a7d435-e6d8-4733-8a7a-e8e9e8acf18d', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399376+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10734, 490, 104, 'fc8d083f-7338-4fc7-9201-381ae81db91e', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399377+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10735, 490, 105, '584a26e8-5c61-4073-90aa-80a00a4c4963', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399378+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10736, 490, 106, '5ca85f14-f4d1-4543-adb2-dfa2d15a527e', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.39938+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10737, 490, 107, 'f6c58a32-173c-4598-af48-72f0dd2866c7', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399381+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10738, 490, 108, 'b211f227-2db4-4dcf-8422-15bd34f28073', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399382+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10739, 490, 109, '6f2f4e6d-a882-4dfb-b8d7-b436990fbcd2', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399384+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10740, 490, 110, '62300b1c-2459-4b8e-ac30-032764cc95b3', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399385+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10741, 490, 111, 'a04c8a5e-86a0-423c-81af-64d3932eaa0b', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399386+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10742, 490, 112, 'c133299d-1701-49a9-bbe9-7b2be19f8f8a', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399388+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10743, 490, 113, 'f2638d35-7025-4db5-846a-d09ffa66735b', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.39939+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10744, 490, 114, '092a2dff-bdea-47cc-926d-424a0cc0b02b', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399391+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10745, 490, 115, '3f51969c-83df-46db-9e25-57a0c958b54e', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399392+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10746, 490, 116, '8e9b28f2-1c39-4941-bb9d-c2b5bdd409d1', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399393+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10747, 490, 117, 'abee6c0e-0305-419a-996e-6197009b49a8', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399395+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10748, 490, 118, 'ecfcbc7d-aa75-4f16-96db-5c03c47388de', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399396+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10749, 490, 119, 'a68e9e8c-d685-4ea1-98b6-10a787f155da', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399397+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10750, 490, 120, '7cf767d1-4b78-4854-86f0-d9db8ede9497', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399399+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10751, 490, 121, 'd780c984-08d9-4101-89f5-916c587fcf73', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.3994+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10752, 490, 122, '552daf5e-0568-4be6-8d3c-5e1423c24b7a', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399401+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10753, 490, 123, 'cc75a92c-460c-46bc-9993-f712adc445aa', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399402+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10754, 490, 124, 'bc7258bd-ea46-41fe-a28d-17a17dd39751', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399403+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10755, 490, 125, '76238dec-bcfe-4ef7-891a-114a2247b5fe', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399404+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10756, 490, 126, '1d218f38-9394-46b1-8f19-19d788983650', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399406+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10757, 490, 127, '32c102f1-541d-4cd8-a1ab-61d4a4790190', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399407+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10758, 490, 128, '856674f7-d116-48d1-a80e-1c319e6fbe39', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399408+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10759, 490, 129, '49f37b49-d4b1-4942-ad52-c89e66a9cbbc', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399409+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10760, 490, 130, '3b12220f-bc78-48b5-8a68-ccb38d29374e', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.39941+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10761, 490, 131, '5b1c3473-2ce6-4095-88ba-ed052af9db30', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399412+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10762, 490, 132, 'a4718c64-84c2-463d-a60f-71474440727f', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399413+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10763, 490, 133, '883f7b96-5749-4623-aba9-9c721a726e3c', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399414+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10764, 490, 134, '9bf5d2ff-75b4-4c5a-ad73-969e3eaa3054', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399415+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10765, 490, 135, 'd2e2404e-7126-4494-b7f7-50f31dc91cd9', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399416+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10766, 490, 136, '37f20ede-015d-4d0e-b2ff-f2e29bdceab8', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399417+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10767, 490, 137, 'd08f8341-d7ac-4fb9-a977-222de3dc4e93', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.399419+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10768, 490, 138, '715d43cd-ca45-4e52-a449-317dc98fdb63', 'PENDING', NULL, NULL, '2026-06-26 06:41:23.39942+00', NULL, NULL, NULL);
INSERT INTO public.online_judge_submission_details VALUES (10704, 490, 74, 'f7e80acf-a41c-4037-a431-5d6654756ed6', 'ACCEPTED', 5, 1024, '2026-06-26 06:41:23.399339+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (10713, 490, 83, '3e2a8b48-96d0-4c83-bcb0-13cddca8e5e9', 'ACCEPTED', 6, 1012, '2026-06-26 06:41:23.39935+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (10774, 491, 26, '0b87b029-be36-4b67-8490-1b97cdd37cea', 'ACCEPTED', 5, 1028, '2026-06-26 06:42:55.567848+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (10776, 491, 28, 'abeeda45-76a9-4bde-8d24-78bd32398b45', 'ACCEPTED', 5, 1028, '2026-06-26 06:42:55.56785+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (10769, 491, 21, '4de7244a-1c36-414e-944d-2598631f67cd', 'ACCEPTED', 7, 884, '2026-06-26 06:42:55.56784+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (10772, 491, 24, 'b3cafa31-04ac-4036-bddd-251c769185ae', 'ACCEPTED', 5, 860, '2026-06-26 06:42:55.567846+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10773, 491, 25, '62ee6cc3-2411-4e08-b3e0-14900c1ef3b9', 'ACCEPTED', 5, 876, '2026-06-26 06:42:55.567847+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (10770, 491, 22, '23f39470-19d0-499b-953e-5430a2bc324e', 'ACCEPTED', 8, 932, '2026-06-26 06:42:55.567844+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (10778, 491, 30, 'd8c4db74-27ca-45a3-ac04-92550958e4a6', 'ACCEPTED', 6, 1028, '2026-06-26 06:42:55.567851+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10777, 491, 29, '3f3a2c43-198b-4b16-ab61-b3b5d16f9936', 'ACCEPTED', 5, 1032, '2026-06-26 06:42:55.567851+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (10783, 491, 35, 'c40ea167-fd17-4bbb-962c-318fa85c4da6', 'ACCEPTED', 5, 824, '2026-06-26 06:42:55.567857+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (10789, 491, 59, '176e1f85-6b29-43da-89cf-9f76486c21da', 'ACCEPTED', 9, 932, '2026-06-26 06:42:55.567862+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (10788, 491, 58, '50c6d98b-7071-4083-a72c-b466ee6f7fc1', 'ACCEPTED', 7, 864, '2026-06-26 06:42:55.567861+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (10782, 491, 34, '1a68ac83-6169-4aa5-b2a5-684e27b78efb', 'ACCEPTED', 5, 876, '2026-06-26 06:42:55.567856+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (10781, 491, 33, 'd946e0a8-ec84-453b-a88a-b2f16b460d3a', 'ACCEPTED', 4, 1012, '2026-06-26 06:42:55.567855+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (10790, 491, 60, '61aeff2a-a6cd-4562-8514-cf344557cdb6', 'ACCEPTED', 4, 1020, '2026-06-26 06:42:55.567863+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (10780, 491, 32, '53b81d9f-b42a-46df-acd2-aeeab233c502', 'ACCEPTED', 4, 864, '2026-06-26 06:42:55.567854+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10792, 491, 62, 'c8648db0-8256-4a12-a178-ac6e8206f3a7', 'ACCEPTED', 5, 1016, '2026-06-26 06:42:55.567865+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (10791, 491, 61, '6c063040-1df7-4414-b35e-f84432a756d6', 'ACCEPTED', 15, 1020, '2026-06-26 06:42:55.567864+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (10787, 491, 57, 'd6d4ae56-f85f-4615-a087-1fa723cd7c8e', 'ACCEPTED', 5, 836, '2026-06-26 06:42:55.56786+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (10793, 491, 63, '00310c9d-a857-4dbd-95f1-895f657e68e1', 'ACCEPTED', 4, 1092, '2026-06-26 06:42:55.567866+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (10794, 491, 64, 'a10350aa-fab4-4b28-8562-2c7c5b56e7a9', 'ACCEPTED', 5, 1088, '2026-06-26 06:42:55.567867+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (10799, 491, 69, '709cd100-b53c-4dd1-8257-4209daf47809', 'ACCEPTED', 5, 1084, '2026-06-26 06:42:55.567872+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (10795, 491, 65, '6dfe93ec-c7ee-44e9-97d0-19f3eab2e05d', 'ACCEPTED', 5, 848, '2026-06-26 06:42:55.567868+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (10802, 491, 72, '79e06812-2e0d-419e-9326-3c7e0bca1d74', 'ACCEPTED', 5, 872, '2026-06-26 06:42:55.567875+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (10797, 491, 67, '8cc6eb76-5a28-4abd-afd8-81daf680b5f6', 'ACCEPTED', 7, 1028, '2026-06-26 06:42:55.56787+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (10808, 491, 78, '7680c5f1-d9c8-43a4-bf5b-c52d98b12497', 'ACCEPTED', 7, 1020, '2026-06-26 06:42:55.567881+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (10800, 491, 70, '0fb0116c-01bd-4b4c-91b7-d72ca0f7b84b', 'ACCEPTED', 5, 1092, '2026-06-26 06:42:55.567873+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (10806, 491, 76, '302447d1-074e-46aa-8a80-aa682df48f10', 'ACCEPTED', 5, 904, '2026-06-26 06:42:55.567879+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (10801, 491, 71, '340794fe-7b8e-41f6-b39b-4147a0b4a03b', 'ACCEPTED', 4, 1024, '2026-06-26 06:42:55.567874+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (10810, 491, 80, '44bff030-e62f-400f-b65b-23d02b639596', 'ACCEPTED', 7, 1016, '2026-06-26 06:42:55.567883+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (10811, 491, 81, '35abd769-0a3b-47bc-8983-26ce7351390c', 'ACCEPTED', 5, 936, '2026-06-26 06:42:55.567884+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (10805, 491, 75, 'b7c770b6-bbd5-4179-a4ca-f0eec3011b64', 'ACCEPTED', 5, 1012, '2026-06-26 06:42:55.567878+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (10803, 491, 73, 'e2befd39-0637-4c6f-9cc6-17b2963efb6a', 'ACCEPTED', 5, 1052, '2026-06-26 06:42:55.567876+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (10812, 491, 82, '876e9d6e-b25c-4c37-80c2-fe0c2dc87b3c', 'ACCEPTED', 6, 1036, '2026-06-26 06:42:55.56789+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (10815, 491, 85, '2637a294-3145-43df-a5b2-c4dbcdb94225', 'ACCEPTED', 5, 1036, '2026-06-26 06:42:55.567894+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (10816, 491, 86, '79803e75-8a93-4c98-8cea-a9beb63ed937', 'ACCEPTED', 5, 876, '2026-06-26 06:42:55.567895+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (10807, 491, 77, '2b7a8724-def2-438e-ae60-b6cc2a7af025', 'ACCEPTED', 13, 832, '2026-06-26 06:42:55.56788+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (10798, 491, 68, 'fe1d412b-eaf7-46ed-9d99-159fca206820', 'ACCEPTED', 5, 1012, '2026-06-26 06:42:55.567871+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (10809, 491, 79, '0261c6c5-676b-4e22-af10-5a4f4a26adcb', 'ACCEPTED', 5, 1024, '2026-06-26 06:42:55.567882+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (10817, 491, 87, '8079238f-6778-4490-8e88-d46b0d635543', 'ACCEPTED', 5, 1076, '2026-06-26 06:42:55.567897+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (10819, 491, 89, '96bc43a3-b927-44a8-b806-ced03ceae6b4', 'ACCEPTED', 5, 1076, '2026-06-26 06:42:55.567899+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (10824, 491, 94, '4d760a6e-8fd7-4f4e-bbf8-a397f2dbd921', 'ACCEPTED', 5, 1016, '2026-06-26 06:42:55.567905+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (10818, 491, 88, '31b261c4-1b7a-4365-bf31-1ee9b220abf0', 'ACCEPTED', 5, 880, '2026-06-26 06:42:55.567898+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (10825, 491, 95, '7cd84c64-59fa-4f92-8fa4-b0b70e056d21', 'ACCEPTED', 4, 824, '2026-06-26 06:42:55.567906+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (10826, 491, 96, 'c0e1d83a-d253-42f4-a5ce-5798deca84e4', 'ACCEPTED', 6, 872, '2026-06-26 06:42:55.567907+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (10822, 491, 92, 'd96b8c76-8390-49dc-ad53-c9bb04bda24f', 'ACCEPTED', 5, 1092, '2026-06-26 06:42:55.567902+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (10828, 491, 98, '3cb189ac-f44e-474d-8c85-a9e9754282be', 'ACCEPTED', 4, 884, '2026-06-26 06:42:55.567909+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (10821, 491, 91, 'b8a19044-82c8-41da-957e-43732d7d3af1', 'ACCEPTED', 9, 872, '2026-06-26 06:42:55.567901+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (10830, 491, 100, '6ae98c59-6018-46dc-bb46-d7790732e035', 'ACCEPTED', 5, 1028, '2026-06-26 06:42:55.567917+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (10820, 491, 90, '73978b72-a2dc-4c20-8c88-d9676539ecc2', 'ACCEPTED', 7, 1040, '2026-06-26 06:42:55.5679+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (10832, 491, 102, 'e2f802b9-33b0-48e9-8521-44a0ea7ba1da', 'ACCEPTED', 5, 1020, '2026-06-26 06:42:55.56792+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (10834, 491, 104, '62e5e72f-d68a-44d0-8ee2-35ead5e5c693', 'ACCEPTED', 4, 1020, '2026-06-26 06:42:55.567922+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (10829, 491, 99, '139e789c-2f23-4c62-acc5-23f08aef35f9', 'ACCEPTED', 4, 860, '2026-06-26 06:42:55.56791+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (10839, 491, 109, '473bb028-e2b7-43bf-ac80-b1dcebbe1e1d', 'ACCEPTED', 6, 976, '2026-06-26 06:42:55.567932+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (10840, 491, 110, '6f048426-3d36-40cb-8e4e-16c4e81a7510', 'ACCEPTED', 5, 1032, '2026-06-26 06:42:55.567933+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (10833, 491, 103, '799a3e64-b9ae-49a0-b0fa-58932c03a25b', 'ACCEPTED', 4, 1100, '2026-06-26 06:42:55.567921+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (10837, 491, 107, '21a7a1f4-3c19-4961-a88e-b32bb8b7d4de', 'ACCEPTED', 4, 1084, '2026-06-26 06:42:55.56793+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (10838, 491, 108, '32bdc917-b9c4-431f-8a78-0e9e919577d4', 'ACCEPTED', 5, 1020, '2026-06-26 06:42:55.567931+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (10835, 491, 105, '1f0ea73f-7a3d-4ed5-9cd9-79f5e0241181', 'ACCEPTED', 4, 1092, '2026-06-26 06:42:55.567928+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (10841, 491, 111, 'a68d4e4d-2a2b-4471-bbb4-46ec035bf2c2', 'ACCEPTED', 5, 1048, '2026-06-26 06:42:55.567934+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (10842, 491, 112, 'e99ffd1c-8dcf-41d4-942f-2c00368e2d46', 'ACCEPTED', 5, 1020, '2026-06-26 06:42:55.567935+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (10843, 491, 113, '76aa2c0c-d855-4bca-b1d1-814991fa0bb5', 'ACCEPTED', 5, 864, '2026-06-26 06:42:55.567936+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (10844, 491, 114, 'b6edfe51-6c86-4bad-a504-db5943bbc3ad', 'ACCEPTED', 4, 1000, '2026-06-26 06:42:55.567937+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (10845, 491, 115, 'd9d661b6-1a90-42d3-a59b-d4c0b6ddfb70', 'ACCEPTED', 5, 876, '2026-06-26 06:42:55.567938+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (10846, 491, 116, '1d8d5ae3-5370-4224-a03b-a846ce87a36c', 'ACCEPTED', 5, 892, '2026-06-26 06:42:55.567939+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (10771, 491, 23, 'e98d1858-de77-4c58-9c91-09a1f416f5a5', 'ACCEPTED', 5, 1028, '2026-06-26 06:42:55.567845+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10779, 491, 31, 'd48e6a55-6647-4fb6-abb0-d6736c401a40', 'ACCEPTED', 5, 1016, '2026-06-26 06:42:55.567852+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (10786, 491, 38, '97ad9f65-59d2-4589-868d-6c9073ca4b8f', 'ACCEPTED', 5, 868, '2026-06-26 06:42:55.567859+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (10814, 491, 84, '889c2fb8-89bc-4698-a092-faeeffdfa987', 'ACCEPTED', 5, 824, '2026-06-26 06:42:55.567893+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (10827, 491, 97, '568d402f-4938-43e6-be14-93c315a85209', 'ACCEPTED', 4, 1024, '2026-06-26 06:42:55.567908+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (10823, 491, 93, '86328aed-be87-43ef-a365-988b4b5d6e9d', 'ACCEPTED', 13, 860, '2026-06-26 06:42:55.567903+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (10836, 491, 106, 'f7ff46c0-4376-4506-bea3-fffa489d7a45', 'ACCEPTED', 4, 1084, '2026-06-26 06:42:55.567929+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (10831, 491, 101, 'c86665d0-2395-4a48-ad0d-0c9861734a2f', 'ACCEPTED', 6, 988, '2026-06-26 06:42:55.567919+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (10852, 491, 122, '612a5605-ebea-40c1-bd14-8acaf36bf215', 'ACCEPTED', 5, 1096, '2026-06-26 06:42:55.567945+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (10851, 491, 121, 'b1aba44a-3cba-402b-8236-d044be50974b', 'ACCEPTED', 4, 1024, '2026-06-26 06:42:55.567944+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (10848, 491, 118, 'd3d3442d-20de-4e41-b22b-d9078a43654a', 'ACCEPTED', 5, 1096, '2026-06-26 06:42:55.567941+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (10850, 491, 120, '7af5e31f-f31d-4541-8bca-12500588cdc3', 'ACCEPTED', 4, 800, '2026-06-26 06:42:55.567943+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (10847, 491, 117, 'fac5cd4e-6eff-4e17-818d-a71314419293', 'ACCEPTED', 5, 1040, '2026-06-26 06:42:55.56794+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (10854, 491, 124, '07600e2e-6f73-478e-b827-b7b86ae82780', 'ACCEPTED', 5, 1020, '2026-06-26 06:42:55.567947+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (10849, 491, 119, '77984d81-7dd7-427e-bfa7-70a273df6bae', 'ACCEPTED', 5, 1036, '2026-06-26 06:42:55.567942+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (10853, 491, 123, '4d79cff7-ea56-4d45-bcd4-bf0b7cdb5a1f', 'ACCEPTED', 5, 916, '2026-06-26 06:42:55.567946+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (10859, 491, 129, '73435859-e315-4422-a381-396fe1cb05d4', 'ACCEPTED', 4, 1100, '2026-06-26 06:42:55.567952+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (10856, 491, 126, '55db7146-de7a-43b6-bdde-7a8e063b4a7b', 'ACCEPTED', 5, 1044, '2026-06-26 06:42:55.567949+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (10858, 491, 128, '1cf85598-1bdb-4747-bce6-e5d92ea825e4', 'ACCEPTED', 6, 992, '2026-06-26 06:42:55.567951+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (10861, 491, 131, 'b8047223-6788-4007-849b-3a9643eaf639', 'ACCEPTED', 4, 1008, '2026-06-26 06:42:55.567954+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (10863, 491, 133, '0a4ea4c2-cbd9-431b-aff3-3bd169594191', 'ACCEPTED', 5, 984, '2026-06-26 06:42:55.567956+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (10857, 491, 127, '994f33ca-3f93-4b18-981c-04bf30559194', 'ACCEPTED', 5, 796, '2026-06-26 06:42:55.56795+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10855, 491, 125, '1dff26a0-eba7-4ef5-8f76-bd37efcec964', 'ACCEPTED', 4, 1052, '2026-06-26 06:42:55.567948+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (10862, 491, 132, 'cb8cf774-22bc-420c-94ff-90e7a117fff9', 'ACCEPTED', 4, 1020, '2026-06-26 06:42:55.567955+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (10860, 491, 130, '8962d7af-33cc-48b5-9bdd-2ff225e9a501', 'ACCEPTED', 5, 1052, '2026-06-26 06:42:55.567953+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (10864, 491, 134, '137b8004-9be9-4aee-9b5c-a3d0ac533898', 'ACCEPTED', 5, 1020, '2026-06-26 06:42:55.567957+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (10865, 491, 135, '062ef880-0183-49e5-89e3-d3bdd3d9fee3', 'ACCEPTED', 4, 988, '2026-06-26 06:42:55.567958+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (10866, 491, 136, '3248dba5-afc8-4824-be26-f7d088ec065f', 'ACCEPTED', 4, 1000, '2026-06-26 06:42:55.567959+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (10868, 491, 138, '1e949117-165d-4242-8e78-bfa8117a0f5a', 'ACCEPTED', 2, 1020, '2026-06-26 06:42:55.567961+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (10867, 491, 137, '417c48fd-868e-4cdd-a5e9-acaedf8cf2c3', 'ACCEPTED', 2, 1056, '2026-06-26 06:42:55.56796+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (10775, 491, 27, '84964a38-b6d5-4306-8d5e-64dbc53f59d4', 'ACCEPTED', 5, 840, '2026-06-26 06:42:55.567849+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10784, 491, 36, '83c29d2b-e8eb-4273-951a-080fc5f7f528', 'ACCEPTED', 5, 1028, '2026-06-26 06:42:55.567858+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (10785, 491, 37, '371e364c-1e0a-4c2b-8a74-9b72ff8de355', 'ACCEPTED', 5, 868, '2026-06-26 06:42:55.567859+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10796, 491, 66, 'bd180a7f-f229-479b-80cd-c24a8997b5ff', 'ACCEPTED', 4, 1036, '2026-06-26 06:42:55.567869+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (10804, 491, 74, '0ebe1fd7-eed1-4fc3-8148-d360a691eb48', 'ACCEPTED', 4, 1028, '2026-06-26 06:42:55.567877+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (10813, 491, 83, '18bdb93d-59c3-4a5c-ae7f-307b3a1ebd86', 'ACCEPTED', 7, 888, '2026-06-26 06:42:55.567892+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (10873, 492, 25, '2275c856-4284-4825-b90d-75bba19df6d6', 'ACCEPTED', 5, 14048, '2026-06-26 07:28:58.922352+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (10869, 492, 21, '5c6348a6-e9e9-4c49-a6b6-6908bec50cd8', 'ACCEPTED', 18, 4104, '2026-06-26 07:28:58.922342+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (10874, 492, 26, 'b46bd482-74b2-4840-9041-96992ac00c79', 'ACCEPTED', 5, 1384, '2026-06-26 07:28:58.922354+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (10889, 492, 59, 'f86273ee-439f-4eca-a356-b9e413d56176', 'ACCEPTED', 6, 1096, '2026-06-26 07:28:58.922378+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (10876, 492, 28, '60482691-6d05-4d2a-8842-fea3374f7f5e', 'ACCEPTED', 6, 1096, '2026-06-26 07:28:58.922357+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (10884, 492, 36, '728c422f-9d8a-4aef-a223-4fd0eece5103', 'ACCEPTED', 7, 1044, '2026-06-26 07:28:58.92237+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (10880, 492, 32, 'ea26599a-63a1-4ce5-bed9-6c97bf9f048d', 'ACCEPTED', 7, 996, '2026-06-26 07:28:58.922363+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10870, 492, 22, 'd3b45aa7-ab42-4750-8e95-c01eb27de962', 'ACCEPTED', 6, 1956, '2026-06-26 07:28:58.922347+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (10878, 492, 30, '849ef141-d0ce-40fb-856c-e096cd3f665a', 'ACCEPTED', 5, 1032, '2026-06-26 07:28:58.92236+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10885, 492, 37, 'baa338b3-b297-42d4-8290-9e70347f2521', 'ACCEPTED', 7, 1836, '2026-06-26 07:28:58.922371+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10872, 492, 24, '785c786a-08a5-4608-8b5c-38876c2a873e', 'ACCEPTED', 8, 1040, '2026-06-26 07:28:58.922351+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10892, 492, 62, 'f7956b00-de43-4cc7-b3d2-e0e777af2319', 'ACCEPTED', 6, 1040, '2026-06-26 07:28:58.922382+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (10881, 492, 33, 'f4399afb-06bd-40e4-9799-f6ccdfa5f939', 'ACCEPTED', 6, 1072, '2026-06-26 07:28:58.922365+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (10890, 492, 60, '8d17efe0-c63d-48e1-9cfd-3e13442d87d4', 'ACCEPTED', 6, 1028, '2026-06-26 07:28:58.922379+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (10877, 492, 29, 'cc12a536-955c-4b98-8328-aed842d2df35', 'ACCEPTED', 6, 876, '2026-06-26 07:28:58.922359+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (10871, 492, 23, 'bb8da0b8-968f-41d0-a70f-e2fce89f49a6', 'ACCEPTED', 5, 1104, '2026-06-26 07:28:58.922349+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10893, 492, 63, '17a8f784-18a7-4ed7-9f45-d7e8f2e98061', 'ACCEPTED', 5, 1088, '2026-06-26 07:28:58.922384+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (10894, 492, 64, '0bae973e-dfcf-4ae1-b282-bafc9ced362a', 'ACCEPTED', 5, 1052, '2026-06-26 07:28:58.922386+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (10903, 492, 73, '11619b45-6168-4370-b5df-8f95d3f8ef35', 'ACCEPTED', 5, 1088, '2026-06-26 07:28:58.9224+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (10895, 492, 65, 'e5c57f9f-a19d-4f48-a0d3-a5aa5784c1f9', 'ACCEPTED', 5, 1016, '2026-06-26 07:28:58.922387+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (10896, 492, 66, 'dfac63e2-974f-4e16-bea7-bf4c50126dcd', 'ACCEPTED', 6, 1028, '2026-06-26 07:28:58.922389+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (10904, 492, 74, 'ece57efa-99a8-4e6c-be47-55fffd37078c', 'ACCEPTED', 8, 864, '2026-06-26 07:28:58.922402+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (10902, 492, 72, '106e4b5e-a989-4d5f-bddd-9b9ea56d1596', 'ACCEPTED', 6, 1024, '2026-06-26 07:28:58.922399+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (10898, 492, 68, 'f406b930-7ee5-41a0-b525-fa121fb68213', 'ACCEPTED', 9, 872, '2026-06-26 07:28:58.922392+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (10900, 492, 70, 'e56730f3-4cb9-4c9c-bdec-fa1c1119649b', 'ACCEPTED', 5, 1024, '2026-06-26 07:28:58.922395+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (10913, 492, 83, '1e04d8a1-365f-4a8f-a8fa-b70151790f7c', 'ACCEPTED', 5, 1040, '2026-06-26 07:28:58.922423+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (10905, 492, 75, '2fadfab1-e04e-4ba2-b900-4475a0747523', 'ACCEPTED', 5, 1024, '2026-06-26 07:28:58.922404+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (10910, 492, 80, '74a29e63-8927-48f8-bf2c-bf3dc73f733c', 'ACCEPTED', 9, 996, '2026-06-26 07:28:58.922419+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (10911, 492, 81, '1693fde4-4b13-4b5d-bf6f-4f904016b22f', 'ACCEPTED', 18, 844, '2026-06-26 07:28:58.92242+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (10897, 492, 67, '7f12d530-7178-47e1-97b5-4a49e3da6c6d', 'ACCEPTED', 6, 984, '2026-06-26 07:28:58.92239+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (10915, 492, 85, '0cce1534-7432-4187-9457-f8f49edeb67f', 'ACCEPTED', 5, 876, '2026-06-26 07:28:58.922427+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (10909, 492, 79, '123bc047-53ee-4c95-92fe-6ed2e7441e1a', 'ACCEPTED', 6, 868, '2026-06-26 07:28:58.922417+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (10907, 492, 77, '01141651-88ac-4846-a3f0-81ec7ae891f6', 'ACCEPTED', 6, 1100, '2026-06-26 07:28:58.922407+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (10899, 492, 69, '44b4f60e-0450-4b4b-aca3-3df3d544d1a3', 'ACCEPTED', 7, 844, '2026-06-26 07:28:58.922394+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (10916, 492, 86, 'b2fecf40-41b4-4ea7-956e-b172312562ea', 'ACCEPTED', 7, 1024, '2026-06-26 07:28:58.922428+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (10908, 492, 78, '9188f2e3-f9ec-4800-be53-449672b9516a', 'ACCEPTED', 8, 908, '2026-06-26 07:28:58.922416+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (10914, 492, 84, '41cc42d4-02a9-4a8c-aa7a-8442b0292467', 'ACCEPTED', 6, 1020, '2026-06-26 07:28:58.922425+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (10906, 492, 76, 'ff19685f-a235-477d-8322-1335207c20fd', 'ACCEPTED', 6, 1020, '2026-06-26 07:28:58.922405+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (10901, 492, 71, 'd72e1380-70af-49c3-aa0f-a8c39bea4c27', 'ACCEPTED', 7, 860, '2026-06-26 07:28:58.922397+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (10912, 492, 82, 'e04a1d2f-d214-4ee9-bfa4-9e83d7f815cd', 'ACCEPTED', 6, 972, '2026-06-26 07:28:58.922422+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (10922, 492, 92, 'a85a4dc9-4ba4-42e8-ba70-33fb635f1a06', 'ACCEPTED', 6, 1032, '2026-06-26 07:28:58.922437+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (10917, 492, 87, '820ac1bd-a2b1-4524-926a-a9c5b009856f', 'ACCEPTED', 17, 1044, '2026-06-26 07:28:58.92243+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (10931, 492, 101, 'b0c3e2b8-fc76-4de4-a992-f0a1f27b69e9', 'ACCEPTED', 7, 1040, '2026-06-26 07:28:58.922451+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (10920, 492, 90, '3941a39b-df29-4061-a1b3-14d63f520d83', 'ACCEPTED', 16, 992, '2026-06-26 07:28:58.922434+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (10928, 492, 98, 'bcb6f56d-167a-4d7e-a65d-67db1cad2b05', 'ACCEPTED', 6, 880, '2026-06-26 07:28:58.922447+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (10924, 492, 94, 'c64e249e-b32c-446b-b45c-ac89c4c7909e', 'ACCEPTED', 5, 1096, '2026-06-26 07:28:58.922441+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (10927, 492, 97, '52de3c98-c12a-4c89-8ddc-4f2e9a709fb6', 'ACCEPTED', 6, 888, '2026-06-26 07:28:58.922445+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (10930, 492, 100, '40f5d498-0dba-4390-9ca0-0dd96e908629', 'ACCEPTED', 5, 1032, '2026-06-26 07:28:58.92245+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (10929, 492, 99, '15224478-c95f-42ac-b28e-13a5ff06e20a', 'ACCEPTED', 5, 880, '2026-06-26 07:28:58.922448+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (10923, 492, 93, '32f81164-5e8c-43c1-b081-8266956a3691', 'ACCEPTED', 5, 1032, '2026-06-26 07:28:58.922439+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (10925, 492, 95, '84f6443f-9f09-4224-ade2-3220494d228d', 'ACCEPTED', 6, 1036, '2026-06-26 07:28:58.922442+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (10919, 492, 89, '4571116e-1f6f-4170-b14b-108f289dacf3', 'ACCEPTED', 8, 948, '2026-06-26 07:28:58.922433+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (10882, 492, 34, 'f358d2a3-560c-40ab-b8d8-0cc601a0b66d', 'ACCEPTED', 6, 1400, '2026-06-26 07:28:58.922367+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (10888, 492, 58, 'dcfac342-c63e-4fd5-a146-1faf8c2166fd', 'ACCEPTED', 6, 1104, '2026-06-26 07:28:58.922376+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (10887, 492, 57, 'da02e711-95a8-4077-895e-d7def1fe8bd6', 'ACCEPTED', 6, 4016, '2026-06-26 07:28:58.922375+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (10886, 492, 38, 'c76b0406-d419-40df-b2cb-ec811f07b321', 'ACCEPTED', 6, 9848, '2026-06-26 07:28:58.922373+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (10891, 492, 61, '72a8a8b9-4b85-49e8-92e4-04610a7ed2c9', 'ACCEPTED', 5, 3088, '2026-06-26 07:28:58.922381+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (10879, 492, 31, 'c9d12518-16b0-4887-be22-40f1a915b68e', 'ACCEPTED', 5, 980, '2026-06-26 07:28:58.922362+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (10875, 492, 27, '7dbc9aa9-1675-4e76-b143-ab0cf5249491', 'ACCEPTED', 7, 1156, '2026-06-26 07:28:58.922355+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10883, 492, 35, '266b3bd6-e077-42a4-b5d0-b1cc443329a8', 'ACCEPTED', 6, 880, '2026-06-26 07:28:58.922368+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (10918, 492, 88, '1a4d20d2-30b0-4284-b4e0-5de57ec3e441', 'ACCEPTED', 6, 1032, '2026-06-26 07:28:58.922431+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (10926, 492, 96, '4fd5d53e-2b69-4298-a983-861266c617e4', 'ACCEPTED', 14, 1036, '2026-06-26 07:28:58.922444+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (10921, 492, 91, 'cff1f37c-3e92-4137-a291-0ba4c7a2e404', 'ACCEPTED', 5, 1004, '2026-06-26 07:28:58.922436+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (10933, 492, 103, '828f1d20-55f0-4c2b-ae71-edb1fd80b815', 'ACCEPTED', 16, 936, '2026-06-26 07:28:58.922454+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (10937, 492, 107, 'd9de350f-41ca-4a5b-91f3-dc0ad3468be8', 'ACCEPTED', 8, 860, '2026-06-26 07:28:58.92246+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (10934, 492, 104, '60b7ec02-9feb-4364-8868-f6c8a8ebda16', 'ACCEPTED', 6, 1104, '2026-06-26 07:28:58.922456+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (10932, 492, 102, '0e90c092-13e2-40c5-a18f-3fbca7d27790', 'ACCEPTED', 9, 1004, '2026-06-26 07:28:58.922453+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (10938, 492, 108, '704f299d-59f8-4f09-a002-bdfff96f26f9', 'ACCEPTED', 6, 1036, '2026-06-26 07:28:58.922462+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (10935, 492, 105, '31187015-1712-4ce3-b21f-320be1ce2269', 'ACCEPTED', 10, 1028, '2026-06-26 07:28:58.922457+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (10939, 492, 109, 'fd88880d-d108-4450-b20a-29193b94bcfb', 'ACCEPTED', 10, 984, '2026-06-26 07:28:58.922464+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (10940, 492, 110, '62747405-9847-480d-ad11-5dbd501921d8', 'ACCEPTED', 10, 1088, '2026-06-26 07:28:58.922465+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (10936, 492, 106, '3a127830-9ce3-4827-8df9-7f526795ccf2', 'ACCEPTED', 5, 1028, '2026-06-26 07:28:58.922459+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (10941, 492, 111, 'ce4fbc5b-5551-4b0f-abc1-c0f9d33cd558', 'ACCEPTED', 5, 1120, '2026-06-26 07:28:58.922467+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (10942, 492, 112, 'b738aece-dc38-413e-8348-73ffafd510d3', 'ACCEPTED', 6, 872, '2026-06-26 07:28:58.922468+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (10944, 492, 114, '059a1d7c-baba-4a0e-bed6-127fdeda4fa1', 'ACCEPTED', 6, 1028, '2026-06-26 07:28:58.922471+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (10945, 492, 115, 'a779bb83-07ff-43a0-9954-2486e58579d2', 'ACCEPTED', 9, 980, '2026-06-26 07:28:58.922473+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (10949, 492, 119, '2beba6e5-94c5-4437-aaf8-52033b74b77e', 'ACCEPTED', 7, 1000, '2026-06-26 07:28:58.922479+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (10955, 492, 125, '323406eb-5956-4763-b058-5a3d60d8f2b5', 'ACCEPTED', 5, 1028, '2026-06-26 07:28:58.922515+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (10943, 492, 113, '166f8d77-3e37-4744-8d36-7aa05f7d601a', 'ACCEPTED', 9, 868, '2026-06-26 07:28:58.92247+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (10947, 492, 117, 'faa98be4-1e96-446b-a048-1107f22aac65', 'ACCEPTED', 6, 872, '2026-06-26 07:28:58.922476+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (10948, 492, 118, '8b59d638-3cde-43f2-9a38-5b2913187f8a', 'ACCEPTED', 7, 1036, '2026-06-26 07:28:58.922478+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (10951, 492, 121, '82ff1df8-3476-434e-8db9-bfd67c51baac', 'ACCEPTED', 8, 868, '2026-06-26 07:28:58.922482+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (10946, 492, 116, '46358582-890e-4d0e-94bb-c9429188cee9', 'ACCEPTED', 5, 980, '2026-06-26 07:28:58.922474+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (10958, 492, 128, '4c29ffc2-3299-4e0d-9134-2a25e4754cc4', 'ACCEPTED', 7, 872, '2026-06-26 07:28:58.92252+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (10954, 492, 124, '8153ab4c-635a-4e90-8f2b-8711d72813d0', 'ACCEPTED', 9, 912, '2026-06-26 07:28:58.922514+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (10959, 492, 129, '8392277a-89a7-4857-b463-a96737493b56', 'ACCEPTED', 9, 1060, '2026-06-26 07:28:58.922522+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (10950, 492, 120, 'dbacc6ac-50af-4fe7-8538-6f1b4d9e504e', 'ACCEPTED', 7, 880, '2026-06-26 07:28:58.922481+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (10953, 492, 123, 'f682418c-1e11-4ed7-9568-d0284e4e8dde', 'ACCEPTED', 7, 976, '2026-06-26 07:28:58.922507+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (10952, 492, 122, 'a1df1f42-a2c9-4dca-9292-f2185b3f0001', 'ACCEPTED', 7, 996, '2026-06-26 07:28:58.922504+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (10961, 492, 131, '422c6a5c-a335-49da-8330-e565c957556f', 'ACCEPTED', 6, 1020, '2026-06-26 07:28:58.922525+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (10957, 492, 127, 'eec7210e-f575-42bb-9c0d-9f97b20b57e5', 'ACCEPTED', 13, 920, '2026-06-26 07:28:58.922519+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10962, 492, 132, '83207ba3-44ed-4b97-8c89-982c6edde218', 'ACCEPTED', 5, 812, '2026-06-26 07:28:58.922536+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (10956, 492, 126, 'c650c535-7297-42ba-9870-5a90ecfc8376', 'ACCEPTED', 5, 864, '2026-06-26 07:28:58.922517+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (10960, 492, 130, '9dc5b74f-f14f-42f1-947e-a03b10d24bf0', 'ACCEPTED', 7, 1028, '2026-06-26 07:28:58.922523+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (10963, 492, 133, '11633169-06d4-4764-93c1-b5457eb095a1', 'ACCEPTED', 8, 1024, '2026-06-26 07:28:58.922538+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (10964, 492, 134, 'f6719957-0173-4d82-994e-e2f0f2898880', 'ACCEPTED', 6, 1072, '2026-06-26 07:28:58.922539+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (10967, 492, 137, 'a6307ed0-8eca-4950-b285-552727e38820', 'ACCEPTED', 4, 1052, '2026-06-26 07:28:58.922544+00', NULL, NULL, '64');
INSERT INTO public.online_judge_submission_details VALUES (10965, 492, 135, '49d2c593-483a-49bb-abb9-deb84b72d87f', 'ACCEPTED', 4, 1056, '2026-06-26 07:28:58.922541+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (10966, 492, 136, 'cc104eb2-7985-4c84-a36f-7710f76ce9a4', 'ACCEPTED', 4, 1040, '2026-06-26 07:28:58.922543+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (10968, 492, 138, '0d54f4e4-6287-4264-82db-76308a5464ab', 'ACCEPTED', 4, 1120, '2026-06-26 07:28:58.922546+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (10973, 493, 25, '3b7c2b16-b579-4447-a7d4-0cc3bbad4219', 'ACCEPTED', 4, 1092, '2026-06-26 07:34:36.212936+00', NULL, NULL, '300');
INSERT INTO public.online_judge_submission_details VALUES (10969, 493, 21, '1121140a-1a4f-4321-8505-6bb82deb8706', 'ACCEPTED', 5, 988, '2026-06-26 07:34:36.212929+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (10970, 493, 22, '56d74d84-a8e7-4025-900e-b884a1b091d2', 'ACCEPTED', 5, 1124, '2026-06-26 07:34:36.212934+00', NULL, NULL, '30');
INSERT INTO public.online_judge_submission_details VALUES (10974, 493, 26, '6f2c6e63-0b03-43a5-94f8-ca5865d21a34', 'ACCEPTED', 5, 1020, '2026-06-26 07:34:36.212937+00', NULL, NULL, '-30');
INSERT INTO public.online_judge_submission_details VALUES (10972, 493, 24, 'fd22f77c-d898-43bc-8377-969806eaf62b', 'ACCEPTED', 5, 1016, '2026-06-26 07:34:36.212936+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10971, 493, 23, 'cc70c9cf-f718-4f76-bac5-a2d5b82854d8', 'ACCEPTED', 4, 888, '2026-06-26 07:34:36.212935+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10975, 493, 27, '2a527b78-bfb5-43b0-bb6c-e4e2429ad1b4', 'ACCEPTED', 5, 864, '2026-06-26 07:34:36.212938+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10983, 493, 35, '98b74782-a344-451e-ad76-bacd6904f05f', 'ACCEPTED', 4, 868, '2026-06-26 07:34:36.212944+00', NULL, NULL, '-2');
INSERT INTO public.online_judge_submission_details VALUES (10985, 493, 37, '08a7cbf7-bd5a-42a5-9a61-354218acd369', 'ACCEPTED', 8, 1000, '2026-06-26 07:34:36.212945+00', NULL, NULL, '1000');
INSERT INTO public.online_judge_submission_details VALUES (10991, 493, 61, '0c3040e0-b1ea-441b-944a-0f18ba26e99c', 'ACCEPTED', 5, 876, '2026-06-26 07:34:36.212958+00', NULL, NULL, '879721');
INSERT INTO public.online_judge_submission_details VALUES (10978, 493, 30, '2ac83fbe-fa25-4987-9330-c82489d0d747', 'ACCEPTED', 5, 1020, '2026-06-26 07:34:36.212939+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10987, 493, 57, '137f591a-3558-47e3-9813-76a8ca39ac50', 'ACCEPTED', 5, 1032, '2026-06-26 07:34:36.212946+00', NULL, NULL, '787228');
INSERT INTO public.online_judge_submission_details VALUES (10980, 493, 32, '6601bec2-d7b3-4010-b552-a71ff1a2f456', 'ACCEPTED', 8, 1036, '2026-06-26 07:34:36.212941+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (10979, 493, 31, '0b6ccaac-c380-4f24-8860-b2377696d7ba', 'ACCEPTED', 6, 840, '2026-06-26 07:34:36.21294+00', NULL, NULL, '30000');
INSERT INTO public.online_judge_submission_details VALUES (10992, 493, 62, 'b9412a07-c269-418d-923a-792e71137978', 'ACCEPTED', 6, 992, '2026-06-26 07:34:36.212958+00', NULL, NULL, '1486218');
INSERT INTO public.online_judge_submission_details VALUES (10984, 493, 36, '30b075d6-7d73-4136-9459-f48bedd4686a', 'ACCEPTED', 4, 996, '2026-06-26 07:34:36.212944+00', NULL, NULL, '801');
INSERT INTO public.online_judge_submission_details VALUES (10988, 493, 58, '0273dc61-574d-46c9-8a26-3c23271c27ea', 'ACCEPTED', 4, 876, '2026-06-26 07:34:36.212955+00', NULL, NULL, '803799');
INSERT INTO public.online_judge_submission_details VALUES (10990, 493, 60, 'f3cfc6ad-37ba-4ddf-aba5-33640a7e7627', 'ACCEPTED', 5, 1024, '2026-06-26 07:34:36.212957+00', NULL, NULL, '380371');
INSERT INTO public.online_judge_submission_details VALUES (10982, 493, 34, '5c0dd45a-292f-4c68-a979-b30dc882bb36', 'ACCEPTED', 4, 1088, '2026-06-26 07:34:36.212943+00', NULL, NULL, '15');
INSERT INTO public.online_judge_submission_details VALUES (10981, 493, 33, '4037e89c-f2d2-4e71-82b6-ebaa55e3fb9e', 'ACCEPTED', 5, 1024, '2026-06-26 07:34:36.212942+00', NULL, NULL, '84');
INSERT INTO public.online_judge_submission_details VALUES (11005, 493, 75, '8f7f2561-2dde-41c2-9bc8-287e84ee7c34', 'ACCEPTED', 6, 876, '2026-06-26 07:34:36.21297+00', NULL, NULL, '1760278');
INSERT INTO public.online_judge_submission_details VALUES (10998, 493, 68, '63e88f96-fd6c-4563-9da0-35abc8b23b29', 'ACCEPTED', 5, 1020, '2026-06-26 07:34:36.212963+00', NULL, NULL, '1161167');
INSERT INTO public.online_judge_submission_details VALUES (10993, 493, 63, '3f9adc0b-0754-4f48-b570-0400d35ff17f', 'ACCEPTED', 4, 864, '2026-06-26 07:34:36.212959+00', NULL, NULL, '1507378');
INSERT INTO public.online_judge_submission_details VALUES (10997, 493, 67, '00c710c3-166b-4920-a6f4-b185a3f42f07', 'ACCEPTED', 5, 1024, '2026-06-26 07:34:36.212962+00', NULL, NULL, '473222');
INSERT INTO public.online_judge_submission_details VALUES (10994, 493, 64, '4b3ac453-9c58-42c8-ab2e-d82717b27006', 'ACCEPTED', 5, 868, '2026-06-26 07:34:36.21296+00', NULL, NULL, '710339');
INSERT INTO public.online_judge_submission_details VALUES (10995, 493, 65, '1f68482d-53a1-4e50-8ab1-924d94b71590', 'ACCEPTED', 4, 1036, '2026-06-26 07:34:36.212961+00', NULL, NULL, '475745');
INSERT INTO public.online_judge_submission_details VALUES (11002, 493, 72, '17e3a018-6eda-43ed-8e9f-f6e34a85cdf7', 'ACCEPTED', 5, 1024, '2026-06-26 07:34:36.212968+00', NULL, NULL, '1011312');
INSERT INTO public.online_judge_submission_details VALUES (11009, 493, 79, '9869bdae-529c-46a3-8807-b9068362ae22', 'ACCEPTED', 5, 1020, '2026-06-26 07:34:36.212973+00', NULL, NULL, '-1351853');
INSERT INTO public.online_judge_submission_details VALUES (11000, 493, 70, '295b85fb-d010-4cab-9b1f-ba92ea4ad18b', 'ACCEPTED', 6, 880, '2026-06-26 07:34:36.212967+00', NULL, NULL, '959298');
INSERT INTO public.online_judge_submission_details VALUES (11006, 493, 76, 'cffe933d-9637-45f6-8779-3d20bfc80207', 'ACCEPTED', 5, 1020, '2026-06-26 07:34:36.212971+00', NULL, NULL, '802483');
INSERT INTO public.online_judge_submission_details VALUES (11004, 493, 74, '6d966050-aa3c-40a1-8d80-032fdc0da0a2', 'ACCEPTED', 6, 892, '2026-06-26 07:34:36.21297+00', NULL, NULL, '909595');
INSERT INTO public.online_judge_submission_details VALUES (11001, 493, 71, 'f8688e15-233a-41e2-b085-162a494c99ef', 'ACCEPTED', 5, 1008, '2026-06-26 07:34:36.212968+00', NULL, NULL, '1416847');
INSERT INTO public.online_judge_submission_details VALUES (11007, 493, 77, 'f285b25a-3e35-49b5-8ef4-862f3fde36f7', 'ACCEPTED', 5, 1028, '2026-06-26 07:34:36.212971+00', NULL, NULL, '-987624');
INSERT INTO public.online_judge_submission_details VALUES (11012, 493, 82, '0ea08dca-5fb2-495b-a688-3ea42ae66cd9', 'ACCEPTED', 6, 864, '2026-06-26 07:34:36.212975+00', NULL, NULL, '-1795574');
INSERT INTO public.online_judge_submission_details VALUES (11010, 493, 80, '24d845f2-3ebd-4de5-a14e-493936bf716b', 'ACCEPTED', 6, 988, '2026-06-26 07:34:36.212973+00', NULL, NULL, '-1611196');
INSERT INTO public.online_judge_submission_details VALUES (11008, 493, 78, 'f6c08d99-aec4-4efd-b25f-1fc599702dc9', 'ACCEPTED', 5, 1080, '2026-06-26 07:34:36.212972+00', NULL, NULL, '-824805');
INSERT INTO public.online_judge_submission_details VALUES (11015, 493, 85, '87b531bd-8107-4306-8f18-90ca6365e5a8', 'ACCEPTED', 6, 1052, '2026-06-26 07:34:36.212977+00', NULL, NULL, '-1006285');
INSERT INTO public.online_judge_submission_details VALUES (11014, 493, 84, '770220fd-5162-4d24-9f3e-ce30a63496e9', 'ACCEPTED', 5, 1092, '2026-06-26 07:34:36.212976+00', NULL, NULL, '-734921');
INSERT INTO public.online_judge_submission_details VALUES (11016, 493, 86, 'f12a548e-547b-4a96-b996-f51165024018', 'ACCEPTED', 5, 1100, '2026-06-26 07:34:36.212978+00', NULL, NULL, '-876295');
INSERT INTO public.online_judge_submission_details VALUES (11013, 493, 83, 'a447e8df-9e97-4ccb-bd25-b7c3b509fb87', 'ACCEPTED', 5, 1028, '2026-06-26 07:34:36.212976+00', NULL, NULL, '-1500204');
INSERT INTO public.online_judge_submission_details VALUES (11018, 493, 88, '7b6d42d6-9ecd-4a39-b40b-e30cf1decd3a', 'ACCEPTED', 6, 1104, '2026-06-26 07:34:36.212979+00', NULL, NULL, '-955984');
INSERT INTO public.online_judge_submission_details VALUES (11017, 493, 87, '707a6065-d99e-4ebc-8bc0-3905bde14120', 'ACCEPTED', 11, 1032, '2026-06-26 07:34:36.212978+00', NULL, NULL, '-1189260');
INSERT INTO public.online_judge_submission_details VALUES (11020, 493, 90, 'e66abb68-04e7-4c16-9bbe-2d0d7ab32667', 'ACCEPTED', 15, 1024, '2026-06-26 07:34:36.21298+00', NULL, NULL, '-1520451');
INSERT INTO public.online_judge_submission_details VALUES (11019, 493, 89, 'dcb5b5aa-52b9-4e98-89b0-6a2d9d864882', 'ACCEPTED', 5, 860, '2026-06-26 07:34:36.21298+00', NULL, NULL, '-902015');
INSERT INTO public.online_judge_submission_details VALUES (11026, 493, 96, 'ea2f468a-5ca9-46ea-bfdf-0b358496bb5b', 'ACCEPTED', 8, 864, '2026-06-26 07:34:36.212984+00', NULL, NULL, '-1188270');
INSERT INTO public.online_judge_submission_details VALUES (11031, 493, 101, 'd6e199f8-300a-4dcd-ae1d-03ab2a1cf403', 'ACCEPTED', 6, 1012, '2026-06-26 07:34:36.212988+00', NULL, NULL, '28962');
INSERT INTO public.online_judge_submission_details VALUES (11021, 493, 91, '36e608b3-c349-4425-87a9-2ae68bc3e39a', 'ACCEPTED', 9, 1036, '2026-06-26 07:34:36.212981+00', NULL, NULL, '-1113725');
INSERT INTO public.online_judge_submission_details VALUES (11033, 493, 103, '9918b7ba-88c7-4a3d-bf5c-e3d504387338', 'ACCEPTED', 5, 868, '2026-06-26 07:34:36.212989+00', NULL, NULL, '283996');
INSERT INTO public.online_judge_submission_details VALUES (11030, 493, 100, 'f67b236d-792e-4e95-8969-f668013a2a10', 'ACCEPTED', 5, 944, '2026-06-26 07:34:36.212987+00', NULL, NULL, '281928');
INSERT INTO public.online_judge_submission_details VALUES (11023, 493, 93, '3d473f93-1eb7-48dc-9989-d5298eb93705', 'ACCEPTED', 10, 1024, '2026-06-26 07:34:36.212982+00', NULL, NULL, '-422973');
INSERT INTO public.online_judge_submission_details VALUES (11025, 493, 95, '3c6876f8-cea3-4034-9b58-03b006c01876', 'ACCEPTED', 6, 872, '2026-06-26 07:34:36.212984+00', NULL, NULL, '-1192974');
INSERT INTO public.online_judge_submission_details VALUES (11035, 493, 105, '85e2f962-fefa-4fe2-b75b-918680099d07', 'ACCEPTED', 11, 1032, '2026-06-26 07:34:36.212993+00', NULL, NULL, '-882565');
INSERT INTO public.online_judge_submission_details VALUES (11032, 493, 102, '91dc2cd3-9e00-4260-881d-655308ad3cbe', 'ACCEPTED', 6, 1100, '2026-06-26 07:34:36.212989+00', NULL, NULL, '-619866');
INSERT INTO public.online_judge_submission_details VALUES (11028, 493, 98, '2f0df065-24e8-4b95-bb30-b6d23e6447a2', 'ACCEPTED', 6, 996, '2026-06-26 07:34:36.212986+00', NULL, NULL, '99178');
INSERT INTO public.online_judge_submission_details VALUES (11037, 493, 107, 'f4d767d0-a0ee-4b3a-aab7-ac248ab365a8', 'ACCEPTED', 17, 980, '2026-06-26 07:34:36.212995+00', NULL, NULL, '-34648');
INSERT INTO public.online_judge_submission_details VALUES (11034, 493, 104, '119e7a52-8d5b-4770-bf8c-99508948a6ec', 'ACCEPTED', 7, 876, '2026-06-26 07:34:36.21299+00', NULL, NULL, '514364');
INSERT INTO public.online_judge_submission_details VALUES (11036, 493, 106, '7f99e813-0afb-4400-8e62-9cb03419b2df', 'ACCEPTED', 6, 1016, '2026-06-26 07:34:36.212994+00', NULL, NULL, '-815576');
INSERT INTO public.online_judge_submission_details VALUES (11039, 493, 109, '869c4afc-3cd6-46e1-89a5-258104801014', 'ACCEPTED', 6, 1020, '2026-06-26 07:34:36.212996+00', NULL, NULL, '792531');
INSERT INTO public.online_judge_submission_details VALUES (11040, 493, 110, 'a728ea3b-d598-4911-ac65-31fe86b2aaf6', 'ACCEPTED', 11, 876, '2026-06-26 07:34:36.212997+00', NULL, NULL, '-572819');
INSERT INTO public.online_judge_submission_details VALUES (11038, 493, 108, '43c8851c-7fd7-4c02-bafb-9d72a798357e', 'ACCEPTED', 6, 1120, '2026-06-26 07:34:36.212995+00', NULL, NULL, '1436130');
INSERT INTO public.online_judge_submission_details VALUES (11042, 493, 112, 'bc9b14ed-32fd-453d-a346-02116684d0c6', 'ACCEPTED', 6, 916, '2026-06-26 07:34:36.212998+00', NULL, NULL, '649261');
INSERT INTO public.online_judge_submission_details VALUES (11041, 493, 111, '833de60a-dd61-4da0-918f-f8816d05332a', 'ACCEPTED', 4, 1024, '2026-06-26 07:34:36.212998+00', NULL, NULL, '-309452');
INSERT INTO public.online_judge_submission_details VALUES (11044, 493, 114, '2aa17ea2-b6d1-4099-9f53-00f089f9d3e4', 'ACCEPTED', 4, 1032, '2026-06-26 07:34:36.213+00', NULL, NULL, '-234796');
INSERT INTO public.online_judge_submission_details VALUES (11043, 493, 113, '644ed16b-ec5d-4392-8b9c-a87a09b41a22', 'ACCEPTED', 5, 868, '2026-06-26 07:34:36.212999+00', NULL, NULL, '-1143916');
INSERT INTO public.online_judge_submission_details VALUES (11045, 493, 115, 'e33cbbe2-bc17-40ee-8e3d-8f689e6da49a', 'ACCEPTED', 18, 872, '2026-06-26 07:34:36.213+00', NULL, NULL, '506806');
INSERT INTO public.online_judge_submission_details VALUES (10976, 493, 28, '708e1ef8-cd11-407f-a516-5d6b3791f919', 'ACCEPTED', 5, 864, '2026-06-26 07:34:36.212938+00', NULL, NULL, '579');
INSERT INTO public.online_judge_submission_details VALUES (10977, 493, 29, 'cb466c16-06c4-453b-a54c-3b69aa60296a', 'ACCEPTED', 4, 880, '2026-06-26 07:34:36.212939+00', NULL, NULL, '99');
INSERT INTO public.online_judge_submission_details VALUES (10989, 493, 59, '12b05556-d21c-4262-b8cb-f29cc8642349', 'ACCEPTED', 6, 880, '2026-06-26 07:34:36.212956+00', NULL, NULL, '545178');
INSERT INTO public.online_judge_submission_details VALUES (10986, 493, 38, 'eab55543-9e56-4000-8fa1-681f776208fd', 'ACCEPTED', 4, 840, '2026-06-26 07:34:36.212946+00', NULL, NULL, '3000000');
INSERT INTO public.online_judge_submission_details VALUES (10996, 493, 66, 'ca4c9090-6f6f-4063-8999-eb69fb08b168', 'ACCEPTED', 5, 1088, '2026-06-26 07:34:36.212961+00', NULL, NULL, '129492');
INSERT INTO public.online_judge_submission_details VALUES (10999, 493, 69, '8e516ef5-8c29-4671-981a-9f9490a64665', 'ACCEPTED', 5, 868, '2026-06-26 07:34:36.212964+00', NULL, NULL, '616334');
INSERT INTO public.online_judge_submission_details VALUES (11003, 493, 73, '6a956af3-4387-4f84-b879-a0076203f9c2', 'ACCEPTED', 5, 1028, '2026-06-26 07:34:36.212969+00', NULL, NULL, '702179');
INSERT INTO public.online_judge_submission_details VALUES (11011, 493, 81, '05f2e776-faa6-4ccf-bd73-3366925de8e1', 'ACCEPTED', 6, 1020, '2026-06-26 07:34:36.212974+00', NULL, NULL, '-846475');
INSERT INTO public.online_judge_submission_details VALUES (11024, 493, 94, 'c9558b1d-1f2f-45bb-9c91-4e05fa9c4e68', 'ACCEPTED', 8, 1024, '2026-06-26 07:34:36.212983+00', NULL, NULL, '-717234');
INSERT INTO public.online_judge_submission_details VALUES (11022, 493, 92, '9d0e4736-736e-4285-a675-56fffaf0ca75', 'ACCEPTED', 5, 1016, '2026-06-26 07:34:36.212982+00', NULL, NULL, '-471131');
INSERT INTO public.online_judge_submission_details VALUES (11029, 493, 99, '8c8a24dd-19ca-4db7-94c9-04de7353951a', 'ACCEPTED', 5, 1016, '2026-06-26 07:34:36.212987+00', NULL, NULL, '-1225775');
INSERT INTO public.online_judge_submission_details VALUES (11027, 493, 97, '03927689-1467-4b08-b45a-9d713ce365af', 'ACCEPTED', 4, 884, '2026-06-26 07:34:36.212985+00', NULL, NULL, '-517131');
INSERT INTO public.online_judge_submission_details VALUES (11046, 493, 116, 'dde238d5-1987-4260-8c26-344a09e752a2', 'ACCEPTED', 5, 1020, '2026-06-26 07:34:36.213001+00', NULL, NULL, '785356');
INSERT INTO public.online_judge_submission_details VALUES (11048, 493, 118, '5bcaac08-19d7-495a-982f-a9ef68c1f76a', 'ACCEPTED', 5, 864, '2026-06-26 07:34:36.213002+00', NULL, NULL, '636465324');
INSERT INTO public.online_judge_submission_details VALUES (11050, 493, 120, '5386efbe-208f-409d-a44d-a52dbe90ed78', 'ACCEPTED', 5, 800, '2026-06-26 07:34:36.213004+00', NULL, NULL, '371467497');
INSERT INTO public.online_judge_submission_details VALUES (11062, 493, 132, 'e086a109-a114-4a0c-b3b1-ff4630cdf24b', 'ACCEPTED', 8, 1104, '2026-06-26 07:34:36.213011+00', NULL, NULL, '-1');
INSERT INTO public.online_judge_submission_details VALUES (11055, 493, 125, '1032b6ec-f59a-4534-8f5f-ce7816b8f67e', 'ACCEPTED', 10, 864, '2026-06-26 07:34:36.213007+00', NULL, NULL, '86961293');
INSERT INTO public.online_judge_submission_details VALUES (11051, 493, 121, '984c5205-dfe2-4e74-9ea3-2d63af050b6b', 'ACCEPTED', 8, 872, '2026-06-26 07:34:36.213004+00', NULL, NULL, '1259817393');
INSERT INTO public.online_judge_submission_details VALUES (11047, 493, 117, '87eba457-85c4-4e8b-8b6b-9b21a9f8d923', 'ACCEPTED', 5, 1020, '2026-06-26 07:34:36.213002+00', NULL, NULL, '362210245');
INSERT INTO public.online_judge_submission_details VALUES (11059, 493, 129, '58e4e377-c5b0-4191-9d37-8e05a9a90ba4', 'ACCEPTED', 4, 1088, '2026-06-26 07:34:36.213009+00', NULL, NULL, '-32');
INSERT INTO public.online_judge_submission_details VALUES (11053, 493, 123, '0d704b2a-2f2b-486c-bbb8-33e8cbcf607e', 'ACCEPTED', 7, 1016, '2026-06-26 07:34:36.213005+00', NULL, NULL, '1422690276');
INSERT INTO public.online_judge_submission_details VALUES (11057, 493, 127, 'f509413b-e119-444c-a064-6b02c1f1cde6', 'ACCEPTED', 4, 1096, '2026-06-26 07:34:36.213008+00', NULL, NULL, '0');
INSERT INTO public.online_judge_submission_details VALUES (11060, 493, 130, '43f51a7f-849c-4771-bff9-3846f4a8ab7d', 'ACCEPTED', 6, 1008, '2026-06-26 07:34:36.21301+00', NULL, NULL, '-5');
INSERT INTO public.online_judge_submission_details VALUES (11061, 493, 131, '7dddfdca-159c-457a-afe4-d87d92ba0949', 'ACCEPTED', 6, 868, '2026-06-26 07:34:36.213011+00', NULL, NULL, '71');
INSERT INTO public.online_judge_submission_details VALUES (11052, 493, 122, '84ec9e66-28ae-4e40-94aa-b79ae02159dd', 'ACCEPTED', 7, 880, '2026-06-26 07:34:36.213005+00', NULL, NULL, '-457820119');
INSERT INTO public.online_judge_submission_details VALUES (11063, 493, 133, '81265ac7-8c07-4fb9-9c74-1bd789c3e37d', 'ACCEPTED', 4, 1028, '2026-06-26 07:34:36.213012+00', NULL, NULL, '-57');
INSERT INTO public.online_judge_submission_details VALUES (11056, 493, 126, 'cbfd81bb-5cae-4d31-a249-c0c524fad4ef', 'ACCEPTED', 6, 1004, '2026-06-26 07:34:36.213007+00', NULL, NULL, '-882105735');
INSERT INTO public.online_judge_submission_details VALUES (11054, 493, 124, '68879e82-5e90-42b1-ba2e-0f56c53ee3f0', 'ACCEPTED', 5, 1020, '2026-06-26 07:34:36.213006+00', NULL, NULL, '1610593689');
INSERT INTO public.online_judge_submission_details VALUES (11058, 493, 128, 'bc3f295f-31e1-4682-af62-37977710e7f4', 'ACCEPTED', 6, 808, '2026-06-26 07:34:36.213009+00', NULL, NULL, '82');
INSERT INTO public.online_judge_submission_details VALUES (11049, 493, 119, 'baecdc05-25ed-4555-a7d9-5f5ac8158094', 'ACCEPTED', 4, 1068, '2026-06-26 07:34:36.213003+00', NULL, NULL, '-738231997');
INSERT INTO public.online_judge_submission_details VALUES (11064, 493, 134, '6583360c-585a-4793-a79d-2a9b9e815a0d', 'ACCEPTED', 4, 1040, '2026-06-26 07:34:36.213012+00', NULL, NULL, '158');
INSERT INTO public.online_judge_submission_details VALUES (11065, 493, 135, 'cfdbbb12-5533-4d1e-a4c2-65e3d1a84250', 'ACCEPTED', 5, 1024, '2026-06-26 07:34:36.213013+00', NULL, NULL, '3');
INSERT INTO public.online_judge_submission_details VALUES (11068, 493, 138, 'c59db8cf-57a5-4f55-a41d-8bc1330197eb', 'ACCEPTED', 3, 1256, '2026-06-26 07:34:36.213015+00', NULL, NULL, '51');
INSERT INTO public.online_judge_submission_details VALUES (11066, 493, 136, '13942a0d-1576-4685-8008-1ac937b3b87c', 'ACCEPTED', 3, 1144, '2026-06-26 07:34:36.213014+00', NULL, NULL, '129');
INSERT INTO public.online_judge_submission_details VALUES (11067, 493, 137, '422753be-e67c-4c2c-9ab5-3caa10c11a02', 'ACCEPTED', 3, 1072, '2026-06-26 07:34:36.213014+00', NULL, NULL, '64');


--
-- TOC entry 4307 (class 0 OID 16904)
-- Dependencies: 255
-- Data for Name: online_judge_submissions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.online_judge_submissions VALUES (494, 14, 4, NULL, NULL, 71, 'import sys

def solve():
    # Read data from stdin
    # line = sys.stdin.readline()
    print("Hello World")

if __name__ == "__main__":
    solve()', 26, 7048, NULL, '2026-07-27 12:21:45.422087+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (495, 14, 4, NULL, NULL, 71, 'import sys

def solve():
    # Read data from stdin
    # line = sys.stdin.readline()
    print("Hello World")

if __name__ == "__main__":
    solve()', 18, 3308, NULL, '2026-07-27 12:24:02.346208+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (496, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 5, 1092, NULL, '2026-07-27 12:24:08.77882+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (505, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StringBuilder stringReverse = sb.reverse();

        if(s.equals(stringReverse.toString())){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 116, 16392, NULL, '2026-07-29 00:20:02.443022+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (506, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 5, 15260, NULL, '2026-07-29 00:20:12.164919+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (515, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 6, 9756, NULL, '2026-08-03 04:12:21.109223+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (520, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 6, 15140, NULL, '2026-08-06 05:20:38.246223+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (521, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 6, 3392, NULL, '2026-08-06 05:21:46.422165+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (524, 14, 14, NULL, NULL, 54, '#include <iostream>
#include <vector>
#include <unordered_map>

using namespace std;

int main() {
    // Tối ưu hóa I/O trong C++
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    int n;
    long long target;
    if (!(cin >> n >> target)) return 0;

    vector<long long> nums(n);
    for (int i = 0; i < n; ++i) {
        cin >> nums[i];
    }

    // Hash map lưu cặp giá trị: {giá trị phần tử -> chỉ số (index)}
    unordered_map<long long, int> complement_map;

    for (int i = 0; i < n; ++i) {
        long long complement = target - nums[i];

        // Nếu đã xuất hiện giá trị bù tương ứng trong map
        if (complement_map.find(complement) != complement_map.end()) {
            int prev_index = complement_map[complement];
            // Vì i tăng dần nên prev_index chắc chắn nhỏ hơn i
            cout << prev_index << " " << i << "\n";
            return 0;
        }

        // Lưu chỉ số của giá trị hiện tại
        complement_map[nums[i]] = i;
    }

    return 0;
}', 6, 13740, NULL, '2026-08-08 15:22:30.305777+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (541, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StringBuilder stringReverse = sb.reverse();

        if(s.equals(stringReverse.toString())){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 124, 34052, NULL, '2026-08-14 17:04:34.56293+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (542, 14, 20, NULL, NULL, 62, 'import java.util.Scanner;
import java.util.ArrayList;
import java.util.List;

public class Main {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();
        String[] array = s.split(" ");
        int result = array[array.length - 1].length();
        System.out.println(result);
        sc.close();
    }
}', 136, 12976, NULL, '2026-08-14 17:04:44.261779+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (497, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 6, 920, NULL, '2026-07-27 12:43:04.108017+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (507, 29, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    // Read data from stdin
    int n, m;
    cin >> n >> m;
    cout << n+m;
    return 0;
}', 6, 10688, NULL, '2026-07-29 03:56:27.832942+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (516, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 6, 16364, NULL, '2026-08-03 11:34:26.72749+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (522, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 6, 30612, NULL, '2026-08-06 09:01:16.106352+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (525, 14, 14, NULL, NULL, 54, '#include <iostream>
#include <vector>
#include <unordered_map>

using namespace std;

int main() {
    // Tối ưu hóa I/O trong C++
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    int n;
    long long target;
    if (!(cin >> n >> target)) return 0;

    vector<long long> nums(n);
    for (int i = 0; i < n; ++i) {
        cin >> nums[i];
    }

    // Hash map lưu cặp giá trị: {giá trị phần tử -> chỉ số (index)}
    unordered_map<long long, int> complement_map;

    for (int i = 0; i < n; ++i) {
        long long complement = target - nums[i];

        // Nếu đã xuất hiện giá trị bù tương ứng trong map
        if (complement_map.find(complement) != complement_map.end()) {
            int prev_index = complement_map[complement];
            // Vì i tăng dần nên prev_index chắc chắn nhỏ hơn i
            cout << prev_index << " " << i << "\n";
            return 0;
        }

        // Lưu chỉ số của giá trị hiện tại
        complement_map[nums[i]] = i;
    }

    return 0;
}', 6, 3736, NULL, '2026-08-08 15:25:02.648144+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (526, 14, 34, NULL, NULL, 71, 'import sys

def solve():
    # Đọc toàn bộ dữ liệu từ stdin
    input_data = sys.stdin.read()
    # In chính xác dữ liệu đầu vào (dùng sys.stdout.write để tránh print tự cộng thêm \n nếu không muốn)
    sys.stdout.write(input_data)

if __name__ == "__main__":
    solve()', 30, 6912, NULL, '2026-08-08 15:25:56.79431+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (527, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 7, 944, NULL, '2026-08-08 15:27:06.326426+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (498, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner scanner = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StrinbBuilder stringReverse = sb.reverse();

        if(sb.equals(stringReverse)){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 0, NULL, NULL, '2026-07-28 08:25:41.88928+00', 'COMPILATION_ERROR');
INSERT INTO public.online_judge_submissions VALUES (499, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StrinbBuilder stringReverse = sb.reverse();

        if(sb.equals(stringReverse)){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 0, NULL, NULL, '2026-07-28 08:25:47.322947+00', 'COMPILATION_ERROR');
INSERT INTO public.online_judge_submissions VALUES (500, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StringBuilder stringReverse = sb.reverse();

        if(sb.equals(stringReverse)){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 124, 12644, NULL, '2026-07-28 08:26:17.774487+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (501, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StringBuilder stringReverse = sb.reverse();

        if(sb.toString().equals(stringReverse.toString())){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 118, 12876, NULL, '2026-07-28 08:27:06.628505+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (502, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StringBuilder stringReverse = sb.reverse();

        if(s.equals(stringReverse.toString())){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 114, 12628, NULL, '2026-07-28 08:27:50.812855+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (508, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 5, 936, NULL, '2026-07-29 04:14:48.863605+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (509, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StringBuilder stringReverse = sb.reverse();

        if(s.equals(stringReverse.toString())){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 120, 39416, NULL, '2026-07-29 04:15:53.117533+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (517, 14, 34, NULL, NULL, 71, 'import sys

def solve():
    # Đọc toàn bộ dữ liệu từ stdin
    input_data = sys.stdin.read()
    # In chính xác dữ liệu đầu vào (dùng sys.stdout.write để tránh print tự cộng thêm \n nếu không muốn)
    sys.stdout.write(input_data)

if __name__ == "__main__":
    solve()', 32, 7064, NULL, '2026-08-04 06:30:51.35102+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (518, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 7, 8408, NULL, '2026-08-04 06:31:15.900345+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (523, 14, 23, NULL, NULL, 71, 'import sys

def solve():
    # Read data from stdin
    # line = sys.stdin.readline()
    print("Hello World")

if __name__ == "__main__":
    solve()', 32, 6928, NULL, '2026-08-08 05:26:58.103396+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (528, 14, 3, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        int[] array = new int[n];
        for(int i = 0; i < n; i++){
            array[i] = sc.nextInt();
        }

        int max = -1000000;
        for(int i = 0; i < n; i++){
            if(array[i] > max){
                max = array[i];
            }
        }
        return max;
    }
}', 0, NULL, NULL, '2026-08-09 05:46:16.892789+00', 'COMPILATION_ERROR');
INSERT INTO public.online_judge_submissions VALUES (529, 14, 3, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        int[] array = new int[n];
        for(int i = 0; i < n; i++){
            array[i] = sc.nextInt();
        }

        int max = -1000000;
        for(int i = 0; i < n; i++){
            if(array[i] > max){
                max = array[i];
            }
        }
        System.in.println(max);
        sc.close();
    }
}', 0, NULL, NULL, '2026-08-09 05:46:44.13281+00', 'COMPILATION_ERROR');
INSERT INTO public.online_judge_submissions VALUES (530, 14, 3, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        int[] array = new int[n];
        for(int i = 0; i < n; i++){
            array[i] = sc.nextInt();
        }

        int max = -1000000;
        for(int i = 0; i < n; i++){
            if(array[i] > max){
                max = array[i];
            }
        }
        System.out.println(max);
        sc.close();
    }
}', 140, 13180, NULL, '2026-08-09 05:47:00.784796+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (503, 14, 7, NULL, 23, 54, '#include <iostream>
#include <vector>
#include <algorithm>

using namespace std;

int main() {
    // Tối ưu hóa nhập xuất trong C++
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    int n;
    if (!(cin >> n)) return 0;

    vector<int> a(n);
    for (int i = 0; i < n; i++) {
        cin >> a[i];
    }

    // dp[i] lưu độ dài dãy con tăng dài nhất kết thúc tại a[i]
    vector<int> dp(n, 1);
    int max_len = 1;

    for (int i = 0; i < n; i++) {
        for (int j = 0; j < i; j++) {
            if (a[j] < a[i]) {
                dp[i] = max(dp[i], dp[j] + 1);
            }
        }
        max_len = max(max_len, dp[i]);
    }

    cout << max_len << "\n";

    return 0;
}', 4, 968, NULL, '2026-07-28 23:06:29.947553+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (510, 14, 22, NULL, NULL, 54, '#include <iostream>

using namespace std;

int main() {
    // Tối ưu hóa I/O trong C++
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    int n;
    if (!(cin >> n)) return 0;

    // Trường hợp đặc biệt khi N = 1 hoặc N = 2
    if (n == 1) {
        cout << 1 << "\n";
        return 0;
    }
    if (n == 2) {
        cout << 2 << "\n";
        return 0;
    }

    // Tối ưu bộ nhớ: Chỉ sử dụng 2 biến lưu trạng thái trước đó
    long long prev2 = 1; // Số cách tới bậc 1
    long long prev1 = 2; // Số cách tới bậc 2
    long long current = 0;

    for (int i = 3; i <= n; ++i) {
        current = prev1 + prev2;
        prev2 = prev1;
        prev1 = current;
    }

    cout << current << "\n";

    return 0;
}', 5, 1132, NULL, '2026-07-29 07:45:37.591604+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (519, 48, 2, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        // Scanner scanner = new Scanner(System.in);
        System.out.println("Hello World");
    }
}', 89, 31096, NULL, '2026-08-05 20:19:35.055358+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (531, 14, 13, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    // Read data from stdin
    int a, b ,c;
    cin >> a, b, c;
    cout << a + b + c << endl;
    return 0;
}', 6, 1524, NULL, '2026-08-09 05:47:45.057129+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (532, 14, 13, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    // Read data from stdin
    int a, b ,c;
    cin >> a, b, c;
    cout << a + b + c << endl;
    return 0;
}', 6, 2784, NULL, '2026-08-09 05:49:06.901624+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (533, 14, 13, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    // Read data from stdin
    int a, b ,c;
    cin >> a;
    cin >> b;
    cin >> c;
    cout << a + b + c << endl;
    return 0;
}', 13, 928, NULL, '2026-08-09 05:49:22.429399+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (504, 14, 34, NULL, NULL, 71, 'import sys

def solve():
    # Đọc toàn bộ dữ liệu từ stdin
    input_data = sys.stdin.read()
    # In chính xác dữ liệu đầu vào (dùng sys.stdout.write để tránh print tự cộng thêm \n nếu không muốn)
    sys.stdout.write(input_data)

if __name__ == "__main__":
    solve()', 26, 3300, NULL, '2026-07-28 23:22:21.089122+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (492, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 18, 14048, NULL, '2026-06-26 07:28:58.923517+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (511, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 7, 980, NULL, '2026-07-29 18:17:34.666073+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (534, 14, 13, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    // Read data from stdin
    long long a, b ,c;
    cin >> a;
    cin >> b;
    cin >> c;
    cout << a + b + c << endl;
    return 0;
}', 6, 960, NULL, '2026-08-09 05:53:37.102275+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (512, 27, 2, NULL, NULL, 71, 'import sys

def solve():
    # Read data from stdin
    # line = sys.stdin.readline()
    print("Hello World")

if __name__ == "__main__":
    solve()', 24, 5152, NULL, '2026-07-30 05:08:59.700232+00', 'WRONG_ANSWER');
INSERT INTO public.online_judge_submissions VALUES (535, 14, 20, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();
        String[] array = s.split(" ");
        int result = array[array.length() - 1].length();
        System.out.println(result);
        sc.close();
    }
}', 0, NULL, NULL, '2026-08-09 09:51:04.721613+00', 'COMPILATION_ERROR');
INSERT INTO public.online_judge_submissions VALUES (493, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 18, 1256, NULL, '2026-06-26 07:34:36.213469+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (513, 14, 4, NULL, NULL, 62, 'import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        // Read data from stdin
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();

        StringBuilder sb = new StringBuilder(s);
        StringBuilder stringReverse = sb.reverse();

        if(s.equals(stringReverse.toString())){
            System.out.println("YES");
        }else{
            System.out.println("NO");
        }
    }
}', 119, 30900, NULL, '2026-07-31 05:33:14.932359+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (536, 14, 20, NULL, NULL, 62, 'import java.util.Scanner;
import java.util.ArrayList;
import java.util.List;

public class Main {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();
        String[] array = s.split(" ");
        int result = array[array.length - 1].length();
        System.out.println(result);
        sc.close();
    }
}', 155, 13476, NULL, '2026-08-09 09:53:38.996192+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (514, 14, 22, NULL, NULL, 54, '#include <iostream>

using namespace std;

int main() {
    // Tối ưu hóa I/O trong C++
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    int n;
    if (!(cin >> n)) return 0;

    // Trường hợp đặc biệt khi N = 1 hoặc N = 2
    if (n == 1) {
        cout << 1 << "\n";
        return 0;
    }
    if (n == 2) {
        cout << 2 << "\n";
        return 0;
    }

    // Tối ưu bộ nhớ: Chỉ sử dụng 2 biến lưu trạng thái trước đó
    long long prev2 = 1; // Số cách tới bậc 1
    long long prev1 = 2; // Số cách tới bậc 2
    long long current = 0;

    for (int i = 3; i <= n; ++i) {
        current = prev1 + prev2;
        prev2 = prev1;
        prev1 = current;
    }

    cout << current << "\n";

    return 0;
}', 6, 912, NULL, '2026-07-31 15:01:29.483997+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (537, 14, 26, NULL, NULL, 54, '#include <iostream>
using namespace std;

int fb(int n){
    if(n == 0 || n == 1) return n;
    return fb(n - 1) + fb(n - 2);
}

int main() {
    // Read data from stdin
    int n;
    cin >> n;
    cout << fb(n) << endl;
    return 0;
}', 12, 28192, NULL, '2026-08-09 09:59:46.556645+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (538, 14, 25, NULL, NULL, 62, 'import java.util.*;

public class Main {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        Map<Integer, Integer> map = new HashMap<>();
        for(int i = 0; i < n; i++){
            int k = sc.nextInt();
            map.put(k, map.getOrDefault(k, 0) + 1);
        }

        for(Map.Entry<Integer, Integer> mapEntry : map.entrySet()){
            if(mapEntry.getValue() == 1) System.out.println(mapEntry.getKey());
        }

        sc.close();
    }
}', 155, 13136, NULL, '2026-08-09 10:03:32.765694+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (539, 14, 20, NULL, NULL, 62, 'import java.util.Scanner;
import java.util.ArrayList;
import java.util.List;

public class Main {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();
        String[] array = s.split(" ");
        int result = array[array.length - 1].length();
        System.out.println(result);
        sc.close();
    }
}', 156, 16840, NULL, '2026-08-10 17:50:08.438747+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (469, 1, 13, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    long a,b,c;
    cin >> a;
    cin >> b;
    cin >> c;
    cout << a + b + c;
    return 0;
}', 6, 1232, NULL, '2026-06-21 10:23:52.666411+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (540, 14, 22, NULL, NULL, 54, '#include <iostream>

using namespace std;

int main() {
    // Tối ưu hóa I/O trong C++
    ios_base::sync_with_stdio(false);
    cin.tie(NULL);

    int n;
    if (!(cin >> n)) return 0;

    // Trường hợp đặc biệt khi N = 1 hoặc N = 2
    if (n == 1) {
        cout << 1 << "\n";
        return 0;
    }
    if (n == 2) {
        cout << 2 << "\n";
        return 0;
    }

    // Tối ưu bộ nhớ: Chỉ sử dụng 2 biến lưu trạng thái trước đó
    long long prev2 = 1; // Số cách tới bậc 1
    long long prev1 = 2; // Số cách tới bậc 2
    long long current = 0;

    for (int i = 3; i <= n; ++i) {
        current = prev1 + prev2;
        prev2 = prev1;
        prev1 = current;
    }

    cout << current << "\n";

    return 0;
}', 5, 9012, NULL, '2026-08-14 06:28:57.939458+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (470, 1, 13, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    long a,b,c;
    cin >> a;
    cin >> b;
    cin >> c;
    cout << a + b + c;
    return 0;
}', 12, 1132, NULL, '2026-06-21 10:31:42.197865+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (489, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 20, 1264, NULL, '2026-06-26 06:40:22.945427+00', 'ACCEPTED');
INSERT INTO public.online_judge_submissions VALUES (490, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', NULL, NULL, NULL, '2026-06-26 06:41:23.399944+00', 'PENDING');
INSERT INTO public.online_judge_submissions VALUES (491, 14, 2, NULL, NULL, 54, '#include <iostream>
using namespace std;

int main() {
    int a, b;
    cin >> a;
    cin >> b;
    cout << a + b;
    return 0;
}', 15, 1100, NULL, '2026-06-26 06:42:55.568212+00', 'ACCEPTED');


--
-- TOC entry 4309 (class 0 OID 16916)
-- Dependencies: 257
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4311 (class 0 OID 16921)
-- Dependencies: 259
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4313 (class 0 OID 16929)
-- Dependencies: 261
-- Data for Name: payment_transactions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.payment_transactions VALUES (17, 9, '1785078256194', 50000.00, 'DEPOSIT', 'SUCCESS', 'Nạp xu vào ví', '2026-07-26 15:04:16.195268+00', '2026-07-26 15:04:39.654132+00');
INSERT INTO public.payment_transactions VALUES (18, 20, '1785078368068', 50000.00, 'DEPOSIT', 'SUCCESS', 'Nạp xu vào ví', '2026-07-26 15:06:08.068371+00', '2026-07-26 15:06:26.755833+00');
INSERT INTO public.payment_transactions VALUES (22, 9, '1785730580310', 20000.00, 'DEPOSIT', 'SUCCESS', 'Nạp xu vào ví', '2026-08-03 04:16:20.311048+00', '2026-08-03 04:16:35.661739+00');
INSERT INTO public.payment_transactions VALUES (15, 9, '1784804960462', 20000.00, 'DEPOSIT', 'CANCELLED', 'Nạp xu vào ví', '2026-07-23 11:09:20.464498+00', '2026-08-06 15:56:06.222918+00');
INSERT INTO public.payment_transactions VALUES (16, 11, '1784916642270', 20000.00, 'DEPOSIT', 'CANCELLED', 'Nạp xu vào ví', '2026-07-24 18:10:42.271251+00', '2026-08-06 15:56:06.222918+00');
INSERT INTO public.payment_transactions VALUES (19, 19, '1785159884509', 50000.00, 'DEPOSIT', 'CANCELLED', 'Nạp xu vào ví', '2026-07-27 13:44:44.515253+00', '2026-08-06 15:56:06.222918+00');
INSERT INTO public.payment_transactions VALUES (20, 27, '1785303731937', 50000.00, 'DEPOSIT', 'CANCELLED', 'Nạp xu vào ví', '2026-07-29 05:42:11.939793+00', '2026-08-06 15:56:06.222918+00');
INSERT INTO public.payment_transactions VALUES (21, 9, '1785730553541', 50000.00, 'DEPOSIT', 'CANCELLED', 'Nạp xu vào ví', '2026-08-03 04:15:53.542596+00', '2026-08-06 15:56:06.222918+00');
INSERT INTO public.payment_transactions VALUES (23, 9, '1786024936975', 50000.00, 'DEPOSIT', 'CANCELLED', 'Nạp xu vào ví', '2026-08-06 14:02:16.976521+00', '2026-08-06 15:56:06.222918+00');
INSERT INTO public.payment_transactions VALUES (24, 9, '1786032043233', 50000.00, 'DEPOSIT', 'CANCELLED', 'Nạp xu vào ví', '2026-08-06 16:00:43.235437+00', '2026-08-06 16:18:56.860817+00');


--
-- TOC entry 4315 (class 0 OID 16938)
-- Dependencies: 263
-- Data for Name: permissions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.permissions VALUES (53, 'CONTEST_CREATE');
INSERT INTO public.permissions VALUES (54, 'CONTEST_UPDATE_OWN');
INSERT INTO public.permissions VALUES (55, 'CONTEST_PROBLEM_ADD_OWN');
INSERT INTO public.permissions VALUES (56, 'CONTEST_PROBLEM_REMOVE_OWN');
INSERT INTO public.permissions VALUES (57, 'CHAPTER_CREATE');
INSERT INTO public.permissions VALUES (58, 'CHAPTER_UPDATE');
INSERT INTO public.permissions VALUES (59, 'CHAPTER_DELETE');
INSERT INTO public.permissions VALUES (60, 'COURSE_CREATE');
INSERT INTO public.permissions VALUES (61, 'QUIZ_VIEW');
INSERT INTO public.permissions VALUES (62, 'COMMENT_VIEW');
INSERT INTO public.permissions VALUES (63, 'COMMENT_CREATE');
INSERT INTO public.permissions VALUES (64, 'LESSON_COMPLETE');
INSERT INTO public.permissions VALUES (65, 'LESSON_CREATE');
INSERT INTO public.permissions VALUES (66, 'LESSON_UPDATE');
INSERT INTO public.permissions VALUES (67, 'LESSON_DELETE');
INSERT INTO public.permissions VALUES (68, 'QUIZ_SUBMIT');
INSERT INTO public.permissions VALUES (69, 'QUIZ_CREATE_ASSIGNED_COURSE');
INSERT INTO public.permissions VALUES (70, 'QUIZ_UPDATE_ASSIGNED_COURSE');
INSERT INTO public.permissions VALUES (71, 'QUIZ_DELETE_ASSIGNED_COURSE');
INSERT INTO public.permissions VALUES (72, 'OJ_PROBLEM_VIEW');
INSERT INTO public.permissions VALUES (73, 'OJ_PROBLEM_SUBMIT');
INSERT INTO public.permissions VALUES (74, 'PROBLEM_UPDATE');
INSERT INTO public.permissions VALUES (75, 'OJ_PROBLEM_CREATE');
INSERT INTO public.permissions VALUES (76, 'USER_VIEW');
INSERT INTO public.permissions VALUES (77, 'USER_UPDATE');
INSERT INTO public.permissions VALUES (78, 'LEARNING_PROGRESS_VIEW_OWN');
INSERT INTO public.permissions VALUES (79, 'OJ_PROBLEM_ADMIN');
INSERT INTO public.permissions VALUES (80, 'USER_ADMIN_VIEW');
INSERT INTO public.permissions VALUES (81, 'PAYMENT_ADMIN_VIEW');
INSERT INTO public.permissions VALUES (82, 'ADMIN_EMAIL_VIEW');
INSERT INTO public.permissions VALUES (83, 'ADMIN_EMAIL_SEND');


--
-- TOC entry 4317 (class 0 OID 16943)
-- Dependencies: 265
-- Data for Name: problem_tag_mappings; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.problem_tag_mappings VALUES (1, 2, 10);
INSERT INTO public.problem_tag_mappings VALUES (2, 2, 7);
INSERT INTO public.problem_tag_mappings VALUES (3, 3, 8);
INSERT INTO public.problem_tag_mappings VALUES (4, 4, 9);
INSERT INTO public.problem_tag_mappings VALUES (5, 5, 10);
INSERT INTO public.problem_tag_mappings VALUES (6, 6, 10);
INSERT INTO public.problem_tag_mappings VALUES (7, 7, 11);
INSERT INTO public.problem_tag_mappings VALUES (8, 7, 12);
INSERT INTO public.problem_tag_mappings VALUES (9, 8, 9);
INSERT INTO public.problem_tag_mappings VALUES (10, 8, 7);
INSERT INTO public.problem_tag_mappings VALUES (11, 9, 10);
INSERT INTO public.problem_tag_mappings VALUES (12, 9, 7);
INSERT INTO public.problem_tag_mappings VALUES (13, 10, 9);
INSERT INTO public.problem_tag_mappings VALUES (14, 11, 11);
INSERT INTO public.problem_tag_mappings VALUES (15, 11, 8);
INSERT INTO public.problem_tag_mappings VALUES (16, 14, 8);
INSERT INTO public.problem_tag_mappings VALUES (17, 14, 13);
INSERT INTO public.problem_tag_mappings VALUES (18, 15, 10);
INSERT INTO public.problem_tag_mappings VALUES (19, 16, 9);
INSERT INTO public.problem_tag_mappings VALUES (20, 16, 14);
INSERT INTO public.problem_tag_mappings VALUES (21, 17, 8);
INSERT INTO public.problem_tag_mappings VALUES (22, 17, 11);
INSERT INTO public.problem_tag_mappings VALUES (23, 18, 8);
INSERT INTO public.problem_tag_mappings VALUES (24, 18, 15);
INSERT INTO public.problem_tag_mappings VALUES (25, 19, 8);
INSERT INTO public.problem_tag_mappings VALUES (26, 19, 12);
INSERT INTO public.problem_tag_mappings VALUES (27, 20, 9);
INSERT INTO public.problem_tag_mappings VALUES (28, 21, 8);
INSERT INTO public.problem_tag_mappings VALUES (29, 21, 10);
INSERT INTO public.problem_tag_mappings VALUES (30, 22, 10);
INSERT INTO public.problem_tag_mappings VALUES (31, 22, 12);
INSERT INTO public.problem_tag_mappings VALUES (32, 23, 8);
INSERT INTO public.problem_tag_mappings VALUES (33, 23, 12);
INSERT INTO public.problem_tag_mappings VALUES (34, 24, 9);
INSERT INTO public.problem_tag_mappings VALUES (35, 24, 16);
INSERT INTO public.problem_tag_mappings VALUES (36, 25, 8);
INSERT INTO public.problem_tag_mappings VALUES (37, 25, 17);
INSERT INTO public.problem_tag_mappings VALUES (38, 26, 10);
INSERT INTO public.problem_tag_mappings VALUES (39, 27, 9);
INSERT INTO public.problem_tag_mappings VALUES (40, 27, 10);
INSERT INTO public.problem_tag_mappings VALUES (41, 28, 10);
INSERT INTO public.problem_tag_mappings VALUES (42, 29, 8);
INSERT INTO public.problem_tag_mappings VALUES (43, 29, 16);
INSERT INTO public.problem_tag_mappings VALUES (44, 30, 8);
INSERT INTO public.problem_tag_mappings VALUES (45, 30, 11);
INSERT INTO public.problem_tag_mappings VALUES (46, 30, 16);
INSERT INTO public.problem_tag_mappings VALUES (47, 31, 9);
INSERT INTO public.problem_tag_mappings VALUES (48, 31, 13);
INSERT INTO public.problem_tag_mappings VALUES (49, 31, 16);
INSERT INTO public.problem_tag_mappings VALUES (50, 32, 8);
INSERT INTO public.problem_tag_mappings VALUES (51, 32, 13);
INSERT INTO public.problem_tag_mappings VALUES (52, 33, 12);


--
-- TOC entry 4319 (class 0 OID 16947)
-- Dependencies: 267
-- Data for Name: problem_tags; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.problem_tags VALUES (7, 'Basic', 'basic', '2026-06-13 16:31:04.618521+00', '2026-06-13 16:31:04.618531+00');
INSERT INTO public.problem_tags VALUES (8, 'Array', 'array', '2026-06-13 16:31:04.619941+00', '2026-06-13 16:31:04.61995+00');
INSERT INTO public.problem_tags VALUES (9, 'String', 'string', '2026-06-13 16:31:04.620736+00', '2026-06-13 16:31:04.620742+00');
INSERT INTO public.problem_tags VALUES (10, 'Math', 'math', '2026-06-13 16:31:04.62141+00', '2026-06-13 16:31:04.621415+00');
INSERT INTO public.problem_tags VALUES (11, 'Sorting', 'sorting', '2026-06-13 16:31:04.622145+00', '2026-06-13 16:31:04.622153+00');
INSERT INTO public.problem_tags VALUES (12, 'Dynamic Programming', 'dynamic-programming', '2026-06-13 16:31:04.623082+00', '2026-06-13 16:31:04.623093+00');
INSERT INTO public.problem_tags VALUES (13, 'Hash Table', 'hash-table', '2026-06-21 12:07:34.779523+00', '2026-06-21 12:07:34.779523+00');
INSERT INTO public.problem_tags VALUES (14, 'Stack', 'stack', '2026-06-21 12:07:34.779523+00', '2026-06-21 12:07:34.779523+00');
INSERT INTO public.problem_tags VALUES (15, 'Binary Search', 'binary-search', '2026-06-21 12:07:34.779523+00', '2026-06-21 12:07:34.779523+00');
INSERT INTO public.problem_tags VALUES (16, 'Two Pointers', 'two-pointers', '2026-06-21 12:07:34.779523+00', '2026-06-21 12:07:34.779523+00');
INSERT INTO public.problem_tags VALUES (17, 'Bit Manipulation', 'bit-manipulation', '2026-06-21 12:07:34.779523+00', '2026-06-21 12:07:34.779523+00');


--
-- TOC entry 4321 (class 0 OID 16957)
-- Dependencies: 269
-- Data for Name: problem_testcases; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.problem_testcases VALUES (339, 14, '4 9
2 7 11 15', '0 1', false, 1, '5b0ead95-616c-4212-89a7-ccd36025a80b');
INSERT INTO public.problem_testcases VALUES (340, 14, '3 6
3 2 4', '1 2', false, 2, 'b09d594b-17bf-4c37-8450-37105649a109');
INSERT INTO public.problem_testcases VALUES (3, 3, '5
1 5 3 9 2
', '9
', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (4, 3, '3
-5 -1 -10
', '-1
', true, 2, NULL);
INSERT INTO public.problem_testcases VALUES (5, 4, 'radar
', 'YES
', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (6, 4, 'hello
', 'NO
', true, 2, NULL);
INSERT INTO public.problem_testcases VALUES (9, 6, '12 18
', '6
', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (10, 6, '35 49
', '7
', true, 2, NULL);
INSERT INTO public.problem_testcases VALUES (11, 7, '5
1 3 2 4 5
', '4
', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (12, 7, '6
10 22 9 33 21 50
', '4
', true, 2, NULL);
INSERT INTO public.problem_testcases VALUES (13, 8, 'Thanh
', 'Hello Thanh
', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (14, 8, 'Ngoc
', 'Hello Ngoc
', true, 2, NULL);
INSERT INTO public.problem_testcases VALUES (15, 9, '5
', '120
', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (16, 9, '3
', '6
', true, 2, NULL);
INSERT INTO public.problem_testcases VALUES (17, 10, 'java
', 'avaj
', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (18, 10, 'hello
', 'olleh
', true, 2, NULL);
INSERT INTO public.problem_testcases VALUES (19, 11, '5
4 2 5 1 3
', '1 2 3 4 5
', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (20, 11, '3
10 -5 2
', '-5 2 10
', true, 2, NULL);
INSERT INTO public.problem_testcases VALUES (21, 2, '1 2', '3', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (22, 2, '10 20', '30', false, 2, NULL);
INSERT INTO public.problem_testcases VALUES (23, 2, '0 0', '0', true, 3, NULL);
INSERT INTO public.problem_testcases VALUES (24, 2, '-5 5', '0', true, 4, NULL);
INSERT INTO public.problem_testcases VALUES (25, 2, '100 200', '300', true, 5, NULL);
INSERT INTO public.problem_testcases VALUES (26, 2, '-10 -20', '-30', true, 6, NULL);
INSERT INTO public.problem_testcases VALUES (27, 2, '999 1', '1000', true, 7, NULL);
INSERT INTO public.problem_testcases VALUES (28, 2, '123 456', '579', true, 8, NULL);
INSERT INTO public.problem_testcases VALUES (29, 2, '0 99', '99', true, 9, NULL);
INSERT INTO public.problem_testcases VALUES (30, 2, '50 -50', '0', true, 10, NULL);
INSERT INTO public.problem_testcases VALUES (31, 2, '10000 20000', '30000', true, 11, NULL);
INSERT INTO public.problem_testcases VALUES (32, 2, '-999 999', '0', true, 12, NULL);
INSERT INTO public.problem_testcases VALUES (33, 2, '42 42', '84', true, 13, NULL);
INSERT INTO public.problem_testcases VALUES (34, 2, '7 8', '15', true, 14, NULL);
INSERT INTO public.problem_testcases VALUES (35, 2, '-1 -1', '-2', true, 15, NULL);
INSERT INTO public.problem_testcases VALUES (36, 2, '234 567', '801', true, 16, NULL);
INSERT INTO public.problem_testcases VALUES (37, 2, '888 112', '1000', true, 17, NULL);
INSERT INTO public.problem_testcases VALUES (38, 2, '1000000 2000000', '3000000', true, 18, NULL);
INSERT INTO public.problem_testcases VALUES (39, 5, '14', '17', false, 1, NULL);
INSERT INTO public.problem_testcases VALUES (40, 5, '1', '2', false, 2, NULL);
INSERT INTO public.problem_testcases VALUES (41, 5, '2', '3', true, 3, NULL);
INSERT INTO public.problem_testcases VALUES (42, 5, '3', '5', true, 4, NULL);
INSERT INTO public.problem_testcases VALUES (43, 5, '4', '5', true, 5, NULL);
INSERT INTO public.problem_testcases VALUES (44, 5, '8', '11', true, 6, NULL);
INSERT INTO public.problem_testcases VALUES (45, 5, '10', '11', true, 7, NULL);
INSERT INTO public.problem_testcases VALUES (46, 5, '20', '23', true, 8, NULL);
INSERT INTO public.problem_testcases VALUES (47, 5, '99', '101', true, 9, NULL);
INSERT INTO public.problem_testcases VALUES (48, 5, '100', '101', true, 10, NULL);
INSERT INTO public.problem_testcases VALUES (49, 5, '999', '1009', true, 11, NULL);
INSERT INTO public.problem_testcases VALUES (50, 5, '1000', '1009', true, 12, NULL);
INSERT INTO public.problem_testcases VALUES (51, 5, '10000', '10007', true, 13, NULL);
INSERT INTO public.problem_testcases VALUES (52, 5, '99999', '100003', true, 14, NULL);
INSERT INTO public.problem_testcases VALUES (53, 5, '100000', '100003', true, 15, NULL);
INSERT INTO public.problem_testcases VALUES (54, 5, '500000', '500009', true, 16, NULL);
INSERT INTO public.problem_testcases VALUES (55, 5, '999983', '1000003', true, 17, NULL);
INSERT INTO public.problem_testcases VALUES (56, 5, '1000000', '1000003', true, 18, NULL);
INSERT INTO public.problem_testcases VALUES (57, 2, '670488 116740', '787228', true, 19, NULL);
INSERT INTO public.problem_testcases VALUES (58, 2, '26226 777573', '803799', true, 20, NULL);
INSERT INTO public.problem_testcases VALUES (59, 2, '288390 256788', '545178', true, 21, NULL);
INSERT INTO public.problem_testcases VALUES (60, 2, '234054 146317', '380371', true, 22, NULL);
INSERT INTO public.problem_testcases VALUES (61, 2, '772247 107474', '879721', true, 23, NULL);
INSERT INTO public.problem_testcases VALUES (62, 2, '709571 776647', '1486218', true, 24, NULL);
INSERT INTO public.problem_testcases VALUES (63, 2, '935519 571859', '1507378', true, 25, NULL);
INSERT INTO public.problem_testcases VALUES (64, 2, '91162 619177', '710339', true, 26, NULL);
INSERT INTO public.problem_testcases VALUES (65, 2, '442418 33327', '475745', true, 27, NULL);
INSERT INTO public.problem_testcases VALUES (66, 2, '31245 98247', '129492', true, 28, NULL);
INSERT INTO public.problem_testcases VALUES (67, 2, '229259 243963', '473222', true, 29, NULL);
INSERT INTO public.problem_testcases VALUES (68, 2, '529904 631263', '1161167', true, 30, NULL);
INSERT INTO public.problem_testcases VALUES (69, 2, '27825 588509', '616334', true, 31, NULL);
INSERT INTO public.problem_testcases VALUES (70, 2, '208497 750801', '959298', true, 32, NULL);
INSERT INTO public.problem_testcases VALUES (71, 2, '681454 735393', '1416847', true, 33, NULL);
INSERT INTO public.problem_testcases VALUES (72, 2, '571413 439899', '1011312', true, 34, NULL);
INSERT INTO public.problem_testcases VALUES (73, 2, '231149 471030', '702179', true, 35, NULL);
INSERT INTO public.problem_testcases VALUES (74, 2, '617890 291705', '909595', true, 36, NULL);
INSERT INTO public.problem_testcases VALUES (75, 2, '848750 911528', '1760278', true, 37, NULL);
INSERT INTO public.problem_testcases VALUES (76, 2, '6815 795668', '802483', true, 38, NULL);
INSERT INTO public.problem_testcases VALUES (77, 2, '-155038 -832586', '-987624', true, 39, NULL);
INSERT INTO public.problem_testcases VALUES (78, 2, '-267948 -556857', '-824805', true, 40, NULL);
INSERT INTO public.problem_testcases VALUES (79, 2, '-643222 -708631', '-1351853', true, 41, NULL);
INSERT INTO public.problem_testcases VALUES (80, 2, '-836968 -774228', '-1611196', true, 42, NULL);
INSERT INTO public.problem_testcases VALUES (81, 2, '-199419 -647056', '-846475', true, 43, NULL);
INSERT INTO public.problem_testcases VALUES (82, 2, '-892825 -902749', '-1795574', true, 44, NULL);
INSERT INTO public.problem_testcases VALUES (83, 2, '-601618 -898586', '-1500204', true, 45, NULL);
INSERT INTO public.problem_testcases VALUES (84, 2, '-623583 -111338', '-734921', true, 46, NULL);
INSERT INTO public.problem_testcases VALUES (85, 2, '-639337 -366948', '-1006285', true, 47, NULL);
INSERT INTO public.problem_testcases VALUES (86, 2, '-722630 -153665', '-876295', true, 48, NULL);
INSERT INTO public.problem_testcases VALUES (87, 2, '-954439 -234821', '-1189260', true, 49, NULL);
INSERT INTO public.problem_testcases VALUES (88, 2, '-518259 -437725', '-955984', true, 50, NULL);
INSERT INTO public.problem_testcases VALUES (89, 2, '-869111 -32904', '-902015', true, 51, NULL);
INSERT INTO public.problem_testcases VALUES (90, 2, '-603078 -917373', '-1520451', true, 52, NULL);
INSERT INTO public.problem_testcases VALUES (91, 2, '-421144 -692581', '-1113725', true, 53, NULL);
INSERT INTO public.problem_testcases VALUES (92, 2, '-130307 -340824', '-471131', true, 54, NULL);
INSERT INTO public.problem_testcases VALUES (93, 2, '-351436 -71537', '-422973', true, 55, NULL);
INSERT INTO public.problem_testcases VALUES (94, 2, '-96435 -620799', '-717234', true, 56, NULL);
INSERT INTO public.problem_testcases VALUES (95, 2, '-394603 -798371', '-1192974', true, 57, NULL);
INSERT INTO public.problem_testcases VALUES (96, 2, '-261203 -927067', '-1188270', true, 58, NULL);
INSERT INTO public.problem_testcases VALUES (97, 2, '-903900 386769', '-517131', true, 59, NULL);
INSERT INTO public.problem_testcases VALUES (98, 2, '-522063 621241', '99178', true, 60, NULL);
INSERT INTO public.problem_testcases VALUES (99, 2, '-393110 -832665', '-1225775', true, 61, NULL);
INSERT INTO public.problem_testcases VALUES (100, 2, '793731 -511803', '281928', true, 62, NULL);
INSERT INTO public.problem_testcases VALUES (101, 2, '817147 -788185', '28962', true, 63, NULL);
INSERT INTO public.problem_testcases VALUES (102, 2, '-202818 -417048', '-619866', true, 64, NULL);
INSERT INTO public.problem_testcases VALUES (103, 2, '-49130 333126', '283996', true, 65, NULL);
INSERT INTO public.problem_testcases VALUES (104, 2, '749256 -234892', '514364', true, 66, NULL);
INSERT INTO public.problem_testcases VALUES (105, 2, '-658890 -223675', '-882565', true, 67, NULL);
INSERT INTO public.problem_testcases VALUES (106, 2, '-254944 -560632', '-815576', true, 68, NULL);
INSERT INTO public.problem_testcases VALUES (107, 2, '405459 -440107', '-34648', true, 69, NULL);
INSERT INTO public.problem_testcases VALUES (108, 2, '471823 964307', '1436130', true, 70, NULL);
INSERT INTO public.problem_testcases VALUES (109, 2, '433503 359028', '792531', true, 71, NULL);
INSERT INTO public.problem_testcases VALUES (110, 2, '-850259 277440', '-572819', true, 72, NULL);
INSERT INTO public.problem_testcases VALUES (111, 2, '331645 -641097', '-309452', true, 73, NULL);
INSERT INTO public.problem_testcases VALUES (112, 2, '120172 529089', '649261', true, 74, NULL);
INSERT INTO public.problem_testcases VALUES (113, 2, '-486595 -657321', '-1143916', true, 75, NULL);
INSERT INTO public.problem_testcases VALUES (114, 2, '-30571 -204225', '-234796', true, 76, NULL);
INSERT INTO public.problem_testcases VALUES (115, 2, '-433879 940685', '506806', true, 77, NULL);
INSERT INTO public.problem_testcases VALUES (116, 2, '342176 443180', '785356', true, 78, NULL);
INSERT INTO public.problem_testcases VALUES (117, 2, '608020238 -245809993', '362210245', true, 79, NULL);
INSERT INTO public.problem_testcases VALUES (118, 2, '-255938494 892403818', '636465324', true, 80, NULL);
INSERT INTO public.problem_testcases VALUES (119, 2, '-440747414 -297484583', '-738231997', true, 81, NULL);
INSERT INTO public.problem_testcases VALUES (120, 2, '990472440 -619004943', '371467497', true, 82, NULL);
INSERT INTO public.problem_testcases VALUES (121, 2, '713771909 546045484', '1259817393', true, 83, NULL);
INSERT INTO public.problem_testcases VALUES (122, 2, '-163407200 -294412919', '-457820119', true, 84, NULL);
INSERT INTO public.problem_testcases VALUES (123, 2, '809925830 612764446', '1422690276', true, 85, NULL);
INSERT INTO public.problem_testcases VALUES (124, 2, '974029981 636563708', '1610593689', true, 86, NULL);
INSERT INTO public.problem_testcases VALUES (125, 2, '245493870 -158532577', '86961293', true, 87, NULL);
INSERT INTO public.problem_testcases VALUES (126, 2, '-821514914 -60590821', '-882105735', true, 88, NULL);
INSERT INTO public.problem_testcases VALUES (127, 2, '60 -60', '0', true, 89, NULL);
INSERT INTO public.problem_testcases VALUES (128, 2, '74 8', '82', true, 90, NULL);
INSERT INTO public.problem_testcases VALUES (129, 2, '52 -84', '-32', true, 91, NULL);
INSERT INTO public.problem_testcases VALUES (130, 2, '-2 -3', '-5', true, 92, NULL);
INSERT INTO public.problem_testcases VALUES (131, 2, '52 19', '71', true, 93, NULL);
INSERT INTO public.problem_testcases VALUES (132, 2, '35 -36', '-1', true, 94, NULL);
INSERT INTO public.problem_testcases VALUES (133, 2, '41 -98', '-57', true, 95, NULL);
INSERT INTO public.problem_testcases VALUES (134, 2, '74 84', '158', true, 96, NULL);
INSERT INTO public.problem_testcases VALUES (135, 2, '-71 74', '3', true, 97, NULL);
INSERT INTO public.problem_testcases VALUES (136, 2, '37 92', '129', true, 98, NULL);
INSERT INTO public.problem_testcases VALUES (137, 2, '-32 96', '64', true, 99, NULL);
INSERT INTO public.problem_testcases VALUES (138, 2, '64 -13', '51', true, 100, NULL);
INSERT INTO public.problem_testcases VALUES (341, 14, '2 6
3 3', '0 1', false, 3, '791868f9-79b2-43bf-a8f8-e59e7ff9ccc1');
INSERT INTO public.problem_testcases VALUES (342, 14, '5 10
1 3 5 7 9', '1 3', true, 4, '97d8ccb1-b8c9-4fb9-9ac3-d72c3c7697e6');
INSERT INTO public.problem_testcases VALUES (343, 14, '6 15
2 3 5 8 10 12', '2 4', true, 5, '6a259451-f199-43c6-986c-c8c6c7a586d5');
INSERT INTO public.problem_testcases VALUES (344, 14, '6 22
1 5 8 10 12 15', '3 4', true, 6, '79f6afae-b03b-4b31-82ac-63c23ddd27ec');
INSERT INTO public.problem_testcases VALUES (345, 14, '7 100
5 10 15 20 25 30 80', '3 6', true, 7, '9e4e17e5-d956-44a2-8cc3-c5908fd96c48');
INSERT INTO public.problem_testcases VALUES (346, 14, '2 -2
-1 -1', '0 1', true, 8, '5fdc5a9f-8d06-43b8-aba6-0258c7316ddd');
INSERT INTO public.problem_testcases VALUES (349, 15, '121', 'true', false, 1, '318e38aa-cc2f-4f9d-87aa-bb5285670555');
INSERT INTO public.problem_testcases VALUES (350, 15, '-121', 'false', false, 2, '3d205fb1-7177-4262-bbbe-b9d12cb4a0ef');
INSERT INTO public.problem_testcases VALUES (351, 15, '10', 'false', false, 3, '35476dda-2a27-4d6d-96fe-6b430e8bf0ea');
INSERT INTO public.problem_testcases VALUES (352, 15, '0', 'true', true, 4, '6050c1e2-60ba-4212-a625-f4215a6bb49e');
INSERT INTO public.problem_testcases VALUES (353, 15, '12321', 'true', true, 5, '2d917892-dd54-4f59-84d7-5b76174d87aa');
INSERT INTO public.problem_testcases VALUES (354, 15, '1234321', 'true', true, 6, '32f70d5f-3115-4546-a543-031e261f7c8e');
INSERT INTO public.problem_testcases VALUES (355, 15, '12345', 'false', true, 7, '98d2a083-2c7a-436a-975e-87f05eb53047');
INSERT INTO public.problem_testcases VALUES (356, 15, '2222', 'true', true, 8, 'aba827b4-871a-46ac-8a43-ea12ca27615d');
INSERT INTO public.problem_testcases VALUES (357, 15, '9', 'true', true, 9, 'cdd46f94-880d-4204-88a3-b4e9ff5d1b50');
INSERT INTO public.problem_testcases VALUES (358, 15, '1000000001', 'true', true, 10, '6fd9f3ed-552b-4ea9-bcc8-96b219501a86');
INSERT INTO public.problem_testcases VALUES (359, 16, '()', 'true', false, 1, '07950e75-2514-4ba1-9e5f-80f879054f4b');
INSERT INTO public.problem_testcases VALUES (360, 16, '()[]{}', 'true', false, 2, 'fa174eaf-3001-48b2-8e95-ebc2bf426be6');
INSERT INTO public.problem_testcases VALUES (361, 16, '(]', 'false', false, 3, '1fac0051-4ea0-4ddb-9c53-e1149a4abf3e');
INSERT INTO public.problem_testcases VALUES (362, 16, '([)]', 'false', true, 4, '44216d1a-ea35-4cb8-9141-e03bc0dbdc45');
INSERT INTO public.problem_testcases VALUES (363, 16, '{[]}', 'true', true, 5, 'b0e4e51c-6308-4729-af3d-2dce4dcd7de8');
INSERT INTO public.problem_testcases VALUES (364, 16, '((((()))))', 'true', true, 6, 'e0e2e8bd-4770-4d5b-a2fc-07c7095af3b3');
INSERT INTO public.problem_testcases VALUES (365, 16, '(', 'false', true, 7, '26ce1ea6-ca61-43d1-9605-b4739b788b85');
INSERT INTO public.problem_testcases VALUES (366, 16, ')', 'false', true, 8, 'a596261d-3793-4d49-8504-d24efcf74127');
INSERT INTO public.problem_testcases VALUES (367, 16, '[{()}]', 'true', true, 9, 'cd412519-2558-412a-9327-0a8234da6276');
INSERT INTO public.problem_testcases VALUES (368, 16, '[]', 'true', true, 10, '244053eb-0581-4f9c-8017-036f3cbc144f');
INSERT INTO public.problem_testcases VALUES (369, 17, '3 3
1 3 5
2 4 6', '1 2 3 4 5 6', false, 1, 'f993d244-eaad-43b4-9fd5-2dfcc7e04321');
INSERT INTO public.problem_testcases VALUES (370, 17, '1 1
1
2', '1 2', false, 2, 'c2d47458-99b2-45b0-bdb3-54ad5a2abeb0');
INSERT INTO public.problem_testcases VALUES (371, 17, '2 2
1 2
3 4', '1 2 3 4', false, 3, 'f7e6348e-02ee-405c-9367-46c4c3983332');
INSERT INTO public.problem_testcases VALUES (372, 17, '3 1
1 2 5
3', '1 2 3 5', true, 4, 'b45f7b03-0618-4790-8cf0-2ceeab7c0cf0');
INSERT INTO public.problem_testcases VALUES (373, 17, '4 4
2 4 6 8
1 3 5 7', '1 2 3 4 5 6 7 8', true, 5, '04e92080-7ea6-4963-9d79-018a00d0bb44');
INSERT INTO public.problem_testcases VALUES (374, 17, '5 2
1 5 10 15 20
2 3', '1 2 3 5 10 15 20', true, 6, '7ec4e976-95a2-46e8-892a-6211349e3c86');
INSERT INTO public.problem_testcases VALUES (375, 17, '1 5
10
1 2 3 4 5', '1 2 3 4 5 10', true, 7, '09c7690d-6897-4369-9ece-89ae76109226');
INSERT INTO public.problem_testcases VALUES (376, 17, '3 3
-5 -2 0
-3 -1 4', '-5 -3 -2 -1 0 4', true, 8, 'fbb0ea46-8935-4d44-9c60-6a2f05e8bd44');
INSERT INTO public.problem_testcases VALUES (377, 17, '2 3
10 20
5 15 25', '5 10 15 20 25', true, 9, 'cf5ea7ca-e336-43b5-93fd-0d66df7c5f06');
INSERT INTO public.problem_testcases VALUES (378, 17, '6 6
1 1 1 2 2 2
1 1 1 2 2 2', '1 1 1 1 1 1 2 2 2 2 2 2', true, 10, '451731df-3817-4646-b451-d01f69406083');
INSERT INTO public.problem_testcases VALUES (241, 13, '-478967011 -117274218 392926386
', '-203314843
', true, 3, '038e178b-dd0b-49fd-897d-86c34c687fbe');
INSERT INTO public.problem_testcases VALUES (244, 13, '-701799749 -450140957 -279600432
', '-1431541138
', true, 6, 'a65e21cc-6ea5-40fa-8747-440eda53f00e');
INSERT INTO public.problem_testcases VALUES (243, 13, '-813243190 -605031304 -541397657
', '-1959672151
', true, 5, '4ee92db2-6d4d-4519-b2ae-b3f1b7dcb96b');
INSERT INTO public.problem_testcases VALUES (249, 13, '-532281182 -2218064 322891610
', '-211607636
', true, 11, 'd2aac033-0af6-4030-8191-e5d2666cd482');
INSERT INTO public.problem_testcases VALUES (251, 13, '241778344 702427817 997948512
', '1942154673
', true, 13, '4bc96bb1-6ab8-4355-8c6d-85773c9a287e');
INSERT INTO public.problem_testcases VALUES (379, 18, '4 5
1 3 5 6', '2', false, 1, '8b484afe-0ed7-46a1-a03d-afba1c84788e');
INSERT INTO public.problem_testcases VALUES (248, 13, '-850856725 -22516834 675341496
', '-198032063
', true, 10, '323a28fd-97ed-4477-ad38-1aea0fc54055');
INSERT INTO public.problem_testcases VALUES (245, 13, '-752524815 -49869415 101751943
', '-700642287
', true, 7, 'afb7e2db-2f48-4b8d-9e6f-8c26b312a7a5');
INSERT INTO public.problem_testcases VALUES (250, 13, '-930693700 -542814611 721830449
', '-751677862
', true, 12, '3be6f807-db4c-4560-8f38-b6b50cf05fdf');
INSERT INTO public.problem_testcases VALUES (246, 13, '-237445957 691819718 812517027
', '1266890788
', true, 8, 'd8459d27-46d3-4a52-9516-573b780d245e');
INSERT INTO public.problem_testcases VALUES (242, 13, '-884737619 370854559 797525034
', '283641974
', true, 4, 'd0c9a422-9b5a-4d63-a046-35d2ea626d2e');
INSERT INTO public.problem_testcases VALUES (247, 13, '-830512507 443618507 471285960
', '84391960
', true, 9, 'dec8976a-e5d7-41ac-b300-86b71a28e073');
INSERT INTO public.problem_testcases VALUES (380, 18, '4 2
1 3 5 6', '1', false, 2, '4e7ee3bf-31f9-4dbc-8010-faa912092c52');
INSERT INTO public.problem_testcases VALUES (381, 18, '4 7
1 3 5 6', '4', false, 3, 'b0f9809f-6d9b-4c99-b414-a4cd2552d3e9');
INSERT INTO public.problem_testcases VALUES (382, 18, '4 0
1 3 5 6', '0', true, 4, 'fb1f6e49-ec7e-4a1c-96c3-b55399b9c9b2');
INSERT INTO public.problem_testcases VALUES (383, 18, '1 0
1', '0', true, 5, '6c13ea21-66eb-4702-9f5e-42b8ae923ece');
INSERT INTO public.problem_testcases VALUES (384, 18, '1 2
1', '1', true, 6, '565fb6d8-9a5c-4ee1-b641-87f36f00e4e1');
INSERT INTO public.problem_testcases VALUES (385, 18, '5 3
1 3 5 6 9', '1', true, 7, 'fc131809-e1f8-4142-9aef-eeab521f449e');
INSERT INTO public.problem_testcases VALUES (386, 18, '6 8
1 3 5 6 8 9', '4', true, 8, 'f83a0eb2-4584-4caa-b2e8-d85376df63d2');
INSERT INTO public.problem_testcases VALUES (348, 14, '10 50
5 10 15 20 25 30 35 40 45 50', '3 5', true, 10, 'c01ff4c6-d736-485d-9d78-288acbf20652');
INSERT INTO public.problem_testcases VALUES (387, 18, '6 4
1 3 5 6 8 9', '2', true, 9, '5cd334d6-14b8-4952-ba86-1dadfe116ea7');
INSERT INTO public.problem_testcases VALUES (388, 18, '7 10
1 2 3 5 6 8 9', '7', true, 10, '744d8627-474e-4688-b319-9d4c3841cc73');
INSERT INTO public.problem_testcases VALUES (389, 19, '9
-2 1 -3 4 -1 2 1 -5 4', '6', false, 1, 'd7e6b0d8-eea1-4b7e-b267-557cb4397ec0');
INSERT INTO public.problem_testcases VALUES (390, 19, '1
1', '1', false, 2, '8419712b-67c0-4a94-852c-a9c87af11af0');
INSERT INTO public.problem_testcases VALUES (391, 19, '5
5 4 -1 7 8', '23', false, 3, '7136c62a-cd0e-4162-87d9-83efa0291d30');
INSERT INTO public.problem_testcases VALUES (392, 19, '3
-1 -2 -3', '-1', true, 4, '0eb4edd4-54e1-4d10-bdf1-37b2ca856034');
INSERT INTO public.problem_testcases VALUES (393, 19, '5
1 2 3 4 5', '15', true, 5, '6fd98fd1-adf5-4a83-86fe-dea6d52a1a7d');
INSERT INTO public.problem_testcases VALUES (394, 19, '6
-2 1 -3 4 -1 21', '24', true, 6, '8c58eef1-e4b2-4d21-a2c7-746a466359b8');
INSERT INTO public.problem_testcases VALUES (395, 19, '7
10 -5 10 -5 10 -5 10', '25', true, 7, 'b77a1e27-f9ea-434c-b066-86276e3d500e');
INSERT INTO public.problem_testcases VALUES (396, 19, '4
-10 -20 -30 5', '5', true, 8, 'fdc0e70a-f609-4156-837e-fca98288d28e');
INSERT INTO public.problem_testcases VALUES (397, 19, '8
1 -2 3 -4 5 -6 7 -8', '7', true, 9, '4a4011ca-4562-40e6-842a-cb38534607ef');
INSERT INTO public.problem_testcases VALUES (398, 19, '10
10 -2 3 -4 5 -1 6 -8 9 -10', '18', true, 10, '748e4604-80f8-48b0-9c61-78a937028cab');
INSERT INTO public.problem_testcases VALUES (399, 20, 'Hello World', '5', false, 1, '159813f6-c542-4619-831b-99a6768f5280');
INSERT INTO public.problem_testcases VALUES (400, 20, '   fly me   to   the moon  ', '4', false, 2, '8d080f6e-c458-4d3f-9630-36ebadc024bd');
INSERT INTO public.problem_testcases VALUES (401, 20, 'luffy is still joyboy', '6', false, 3, 'cb844e88-166f-4eb0-a961-cdc60e2d4b2d');
INSERT INTO public.problem_testcases VALUES (402, 20, 'a', '1', true, 4, '7795829b-ca85-4913-8289-ac7708fb8341');
INSERT INTO public.problem_testcases VALUES (403, 20, 'a ', '1', true, 5, '238bba84-f1ac-4a92-8015-f456893efc49');
INSERT INTO public.problem_testcases VALUES (404, 20, 'hello', '5', true, 6, '954568f6-c332-4b3f-9171-72db27034792');
INSERT INTO public.problem_testcases VALUES (405, 20, '   day  ', '3', true, 7, 'ebe95a60-2cb9-427e-a8f8-d8259ac441a8');
INSERT INTO public.problem_testcases VALUES (406, 20, 'today is a nice day', '3', true, 8, '7b744a1a-fe62-4882-ad70-055ad17973e4');
INSERT INTO public.problem_testcases VALUES (407, 20, '   multiple   spaces  ', '6', true, 9, '2d1306f6-f474-4398-bb6e-3a44697627e3');
INSERT INTO public.problem_testcases VALUES (408, 20, 'veryLongWord', '12', true, 10, 'ae46738d-97e9-447d-aa7d-cf290bd48a39');
INSERT INTO public.problem_testcases VALUES (409, 21, '3
1 2 3', '1 2 4', false, 1, 'ffc881ba-453a-4dde-a4bf-829d11d3735d');
INSERT INTO public.problem_testcases VALUES (410, 21, '4
4 3 2 1', '4 3 2 2', false, 2, 'e305b79e-b774-436e-bfc8-2066c52fd0e7');
INSERT INTO public.problem_testcases VALUES (411, 21, '1
9', '1 0', false, 3, '23aeb6c6-128a-402b-afe3-0a161a30e702');
INSERT INTO public.problem_testcases VALUES (412, 21, '2
9 9', '1 0 0', true, 4, 'a6bfe968-10f6-4f67-b670-8527836222fc');
INSERT INTO public.problem_testcases VALUES (413, 21, '3
1 0 0', '1 0 1', true, 5, 'd7c7ee54-01b8-4b84-a9a3-02448f77dc7e');
INSERT INTO public.problem_testcases VALUES (414, 21, '5
1 2 3 4 9', '1 2 3 5 0', true, 6, '3523ac8f-76f7-474c-8b39-940e6605de1e');
INSERT INTO public.problem_testcases VALUES (415, 21, '1
0', '1', true, 7, '55c5191d-0ae6-44e5-9ba5-6c0b9381586d');
INSERT INTO public.problem_testcases VALUES (416, 21, '6
9 9 9 9 9 9', '1 0 0 0 0 0 0', true, 8, 'f84028b3-8671-4a0d-9eb1-3d6142f78e33');
INSERT INTO public.problem_testcases VALUES (417, 21, '8
1 2 3 4 5 6 7 8', '1 2 3 4 5 6 7 9', true, 9, '9cef9cf5-1e8d-482f-89fd-5d85abc644f9');
INSERT INTO public.problem_testcases VALUES (418, 21, '4
8 9 9 9', '9 0 0 0', true, 10, '9fa616cb-3957-4a3f-9f27-b88a441e0e13');
INSERT INTO public.problem_testcases VALUES (419, 22, '1', '1', false, 1, 'aa91ca5a-e136-4b38-9b54-55bd57de2cf6');
INSERT INTO public.problem_testcases VALUES (420, 22, '2', '2', false, 2, '801642f5-b9da-491c-9650-214accecba78');
INSERT INTO public.problem_testcases VALUES (421, 22, '3', '3', false, 3, '44ad39fc-150e-4a79-82c9-7684c3726e3f');
INSERT INTO public.problem_testcases VALUES (422, 22, '4', '5', true, 4, 'ea9bc031-2c62-4849-82e8-50af2ff160d1');
INSERT INTO public.problem_testcases VALUES (423, 22, '5', '8', true, 5, '14a3bce3-b381-46e7-a9cc-f4116c66708a');
INSERT INTO public.problem_testcases VALUES (424, 22, '6', '13', true, 6, '761775ee-6b7a-48cd-ad8c-420b6ed078b8');
INSERT INTO public.problem_testcases VALUES (425, 22, '10', '89', true, 7, 'e05d63b3-ab8f-4dd7-9d73-8f4355eb613c');
INSERT INTO public.problem_testcases VALUES (426, 22, '15', '987', true, 8, '9acc7e79-4018-4631-91c8-a64e1f855a62');
INSERT INTO public.problem_testcases VALUES (427, 22, '20', '10946', true, 9, '65f25111-0a6f-43ac-9b80-6286c26b7e61');
INSERT INTO public.problem_testcases VALUES (428, 22, '30', '1346269', true, 10, '7c03a347-9c29-4b6e-b5a3-76d8035ef5f8');
INSERT INTO public.problem_testcases VALUES (429, 23, '6
7 1 5 3 6 4', '5', false, 1, '3958cdce-ff5b-4a6d-a662-aa64d66be1dd');
INSERT INTO public.problem_testcases VALUES (430, 23, '5
7 6 4 3 1', '0', false, 2, 'a44e5b14-3f63-4971-a18c-5a4943b88275');
INSERT INTO public.problem_testcases VALUES (431, 23, '2
1 2', '1', false, 3, '3c1b654e-bd17-4c09-9775-c965896df159');
INSERT INTO public.problem_testcases VALUES (432, 23, '3
2 4 1', '2', true, 4, '96098bb3-f0d8-46c8-9b9e-6d91a0953089');
INSERT INTO public.problem_testcases VALUES (433, 23, '4
3 2 6 5', '4', true, 5, '8ac95229-793e-4453-ae20-4dc71e2ab7c0');
INSERT INTO public.problem_testcases VALUES (434, 23, '5
1 2 3 4 5', '4', true, 6, 'dfddd8a3-b967-4504-8471-3fd33c64d1cb');
INSERT INTO public.problem_testcases VALUES (435, 23, '7
1 10 2 15 3 20 4', '19', true, 7, '877680b7-b60d-49b5-9b14-b34aa2dfe2b6');
INSERT INTO public.problem_testcases VALUES (436, 23, '6
10 10 10 10 10 10', '0', true, 8, 'c699f116-a517-4201-9917-870df73c8960');
INSERT INTO public.problem_testcases VALUES (437, 23, '8
2 1 2 1 2 1 2 10', '9', true, 9, '7063d9e8-1788-4dea-98fa-5e7d3c84e1e5');
INSERT INTO public.problem_testcases VALUES (438, 23, '5
10 9 8 7 20', '13', true, 10, '227bb3fb-8055-4f8c-8d79-742bba41a26a');
INSERT INTO public.problem_testcases VALUES (439, 24, 'A man, a plan, a canal: Panama', 'true', false, 1, '6c0ef9ad-7033-4e19-b0f6-28d752560e97');
INSERT INTO public.problem_testcases VALUES (440, 24, 'race a car', 'false', false, 2, 'dbc04dc1-0ca6-427f-a9be-66eb4f19606d');
INSERT INTO public.problem_testcases VALUES (441, 24, ' ', 'true', false, 3, 'a2b31ea8-9462-46b5-bc78-a7b65b3a4fa8');
INSERT INTO public.problem_testcases VALUES (442, 24, '0P', 'false', true, 4, 'ce860364-abbe-4c4e-86c4-497c54f80f5e');
INSERT INTO public.problem_testcases VALUES (443, 24, 'ab_a', 'true', true, 5, '5ae718b4-4620-46d9-a57e-663d77102114');
INSERT INTO public.problem_testcases VALUES (444, 24, '12321', 'true', true, 6, 'c5530e89-4d5c-400a-9016-4e6f7e7613ea');
INSERT INTO public.problem_testcases VALUES (239, 13, '-645872732 255346368 664375749
', '273849385
', false, 1, 'e878e9c1-d46b-4792-ab84-5f5362406286');
INSERT INTO public.problem_testcases VALUES (252, 13, '-199896942 -130878321 814470466
', '483695203
', true, 14, '07d0c25b-4b37-4fe7-a02d-d47983de10ef');
INSERT INTO public.problem_testcases VALUES (338, 13, '-797434856 -202058843 313596327
', '-685897372
', true, 100, '5dd8f766-211d-405e-b976-2fbf3e147688');
INSERT INTO public.problem_testcases VALUES (445, 24, '123421', 'false', true, 7, '546faabb-5f55-4f0c-b24d-c58d3b7509e0');
INSERT INTO public.problem_testcases VALUES (446, 24, 'Was it a car or a cat I saw?', 'true', true, 8, '512b29a7-ea3c-463f-8553-c0dbba8e6319');
INSERT INTO public.problem_testcases VALUES (447, 24, 'No ''x'' in ''Nixon''', 'true', true, 9, '062b430e-ecbf-4000-8279-10018a2d2436');
INSERT INTO public.problem_testcases VALUES (448, 24, 'Just a test', 'false', true, 10, 'd52e8ff5-e552-4e93-9fbe-d04f13055763');
INSERT INTO public.problem_testcases VALUES (449, 25, '3
2 2 1', '1', false, 1, '44383eda-4a9e-44b6-9930-62f86e051eb2');
INSERT INTO public.problem_testcases VALUES (450, 25, '5
4 1 2 1 2', '4', false, 2, '82b250d0-5361-41b7-8659-864cb79cd89a');
INSERT INTO public.problem_testcases VALUES (451, 25, '1
1', '1', false, 3, 'c3f5f29f-229d-49c6-b0fb-7b8f4879ac70');
INSERT INTO public.problem_testcases VALUES (452, 25, '7
3 5 3 2 2 1 1', '5', true, 4, 'e3603d06-598e-43a6-8957-78987f41606f');
INSERT INTO public.problem_testcases VALUES (453, 25, '5
-1 -1 -2 -2 -3', '-3', true, 5, '58b82337-7631-450c-a585-eb112f198d79');
INSERT INTO public.problem_testcases VALUES (454, 25, '9
10 20 30 40 50 40 30 20 10', '50', true, 6, 'f768e74d-081f-4d7c-96a7-d4d6b843ba39');
INSERT INTO public.problem_testcases VALUES (255, 13, '482881795 606833037 616637321
', '1706352153
', true, 17, '9086e0d1-bd58-4692-977c-75e6e446872f');
INSERT INTO public.problem_testcases VALUES (256, 13, '-772430065 287474278 982578820
', '497623033
', true, 18, '778989dd-87dd-4f89-b305-1b1bb480bca2');
INSERT INTO public.problem_testcases VALUES (254, 13, '-784987059 225241872 772174746
', '212429559
', true, 16, '35f54886-5949-423d-afa1-f7839a529bb0');
INSERT INTO public.problem_testcases VALUES (260, 13, '655063780 959480112 973737067
', '2588280959
', true, 22, '63a03725-4c1b-4053-9f05-f1e7325db457');
INSERT INTO public.problem_testcases VALUES (259, 13, '-677905960 494266880 763034608
', '579395528
', true, 21, 'c9d17f55-2874-4847-b24f-f9e6cc2a801e');
INSERT INTO public.problem_testcases VALUES (261, 13, '-355171311 244969260 316762619
', '206560568
', true, 23, '19c4ee04-6ce3-4cfd-8878-2cd0f14bcc1f');
INSERT INTO public.problem_testcases VALUES (257, 13, '-478964202 -3690201 905204758
', '422550355
', true, 19, '1854dba1-3283-4ede-b64f-2c6e3897d84a');
INSERT INTO public.problem_testcases VALUES (262, 13, '283625208 627249878 755567292
', '1666442378
', true, 24, '5c1f45a0-ae21-4e21-b5c9-8ad00c91cd41');
INSERT INTO public.problem_testcases VALUES (264, 13, '-92946569 272540127 738189548
', '917783106
', true, 26, 'e5e9180e-78cd-48b9-874d-016e76326c3f');
INSERT INTO public.problem_testcases VALUES (263, 13, '-45316317 -30826755 656260397
', '580117325
', true, 25, '505e7d68-0727-4523-8168-43b1185544d0');
INSERT INTO public.problem_testcases VALUES (265, 13, '-116844516 258280941 909057488
', '1050493913
', true, 27, '9bc02257-c722-4aa3-a6e8-b56ef7dc58d1');
INSERT INTO public.problem_testcases VALUES (266, 13, '-492183217 -248523365 143630303
', '-597076279
', true, 28, '08c07304-8172-46d3-a70c-0659101f0217');
INSERT INTO public.problem_testcases VALUES (268, 13, '-806269618 -191759542 -16324563
', '-1014353723
', true, 30, 'fa9f12a3-c50b-4b04-a74b-cb35051956eb');
INSERT INTO public.problem_testcases VALUES (271, 13, '-683470783 -210285548 337392522
', '-556363809
', true, 33, 'e4700683-9337-4f67-bfa6-5e1613446711');
INSERT INTO public.problem_testcases VALUES (267, 13, '-844625698 107734611 852291367
', '115400280
', true, 29, '89c25ce8-ce92-4741-a284-f526ff0499f2');
INSERT INTO public.problem_testcases VALUES (273, 13, '104706192 249315633 695669774
', '1049691599
', true, 35, '4ecb8754-cae5-4ab1-ac92-26cf1c47a77f');
INSERT INTO public.problem_testcases VALUES (270, 13, '-897572118 -588796287 478911877
', '-1007456528
', true, 32, '04084b87-5671-498c-880a-dfeb58073a2b');
INSERT INTO public.problem_testcases VALUES (280, 13, '-923284319 -325583864 -139222469
', '-1388090652
', true, 42, '001c45c6-9ffa-4776-8c38-823f94db55e3');
INSERT INTO public.problem_testcases VALUES (275, 13, '300548909 582042466 958273157
', '1840864532
', true, 37, '0e0e3279-fe34-4bbe-85a7-2f421fd79080');
INSERT INTO public.problem_testcases VALUES (274, 13, '-342671158 163804334 898581899
', '719715075
', true, 36, 'd4f2bafe-7a05-4863-99c2-af02f9d90491');
INSERT INTO public.problem_testcases VALUES (283, 13, '-45003757 562469257 565085675
', '1082551175
', true, 45, 'b36088a7-25f3-4582-9fac-3433e260c89c');
INSERT INTO public.problem_testcases VALUES (277, 13, '-994516475 -652855366 390789798
', '-1256582043
', true, 39, 'c26831b7-d139-489b-910d-d21fc82643cb');
INSERT INTO public.problem_testcases VALUES (272, 13, '-731019844 -416636543 154165418
', '-993490969
', true, 34, '4440ac38-2f8b-455a-8aa8-7a9fa4843e56');
INSERT INTO public.problem_testcases VALUES (276, 13, '-598953805 -101389478 588167841
', '-112175442
', true, 38, '5e67d783-7127-448f-bd1d-13a3b8161f2f');
INSERT INTO public.problem_testcases VALUES (282, 13, '640174427 706959821 878531952
', '2225666200
', true, 44, 'caa7fed8-cdd8-4228-a29d-dfe839945216');
INSERT INTO public.problem_testcases VALUES (281, 13, '-946745346 -525419332 -476504640
', '-1948669318
', true, 43, '0b10d500-ec68-4358-918d-3daad9418bc7');
INSERT INTO public.problem_testcases VALUES (279, 13, '-621143496 -587463001 925474542
', '-283131955
', true, 41, '8696f485-69b2-4c73-8766-28dc5317ad1b');
INSERT INTO public.problem_testcases VALUES (286, 13, '-474726669 -130987625 177329288
', '-428385006
', true, 48, 'eb47c3d4-0f6a-4fb7-b45b-b4b94a409df0');
INSERT INTO public.problem_testcases VALUES (287, 13, '-376697931 -104501833 791732836
', '310533072
', true, 49, 'd5e1fc51-ac22-42a3-979c-e6090fef01ba');
INSERT INTO public.problem_testcases VALUES (289, 13, '-397193750 -184170257 255761890
', '-325602117
', true, 51, '9d6a6caf-a8bf-4ac1-bc76-02a5a764ecff');
INSERT INTO public.problem_testcases VALUES (288, 13, '-858101099 -688478621 995938771
', '-550640949
', true, 50, 'f810ce23-3661-46f8-8790-3eb68dcf45ab');
INSERT INTO public.problem_testcases VALUES (292, 13, '100290523 320355608 846579241
', '1267225372
', true, 54, 'f728d7d2-a808-45dc-af15-7fdbb40fa11d');
INSERT INTO public.problem_testcases VALUES (290, 13, '-801100611 -727500626 772497853
', '-756103384
', true, 52, '580a885f-4c59-466f-9558-9636bed43a34');
INSERT INTO public.problem_testcases VALUES (291, 13, '-661843946 -9468754 124876865
', '-546435835
', true, 53, 'ad260ac3-2f92-48f5-905a-63a13c209f89');
INSERT INTO public.problem_testcases VALUES (305, 13, '-568913764 -126319323 501907971
', '-193325116
', true, 67, '04ee3346-a075-44c8-be03-b491153a5152');
INSERT INTO public.problem_testcases VALUES (293, 13, '-856400008 39328301 174575378
', '-642496329
', true, 55, 'e40fb247-e8cc-4d74-a260-584acd067e91');
INSERT INTO public.problem_testcases VALUES (295, 13, '-939355370 -282144039 427214435
', '-794284974
', true, 57, '5a122c79-aab4-441c-a652-df4e9fc0a404');
INSERT INTO public.problem_testcases VALUES (302, 13, '-97771437 133200076 558007507
', '593436146
', true, 64, '46c30486-2b06-4582-b21f-6618c3058fe9');
INSERT INTO public.problem_testcases VALUES (303, 13, '-189703074 -165355987 107951849
', '-247107212
', true, 65, '2affe3c9-6f49-421d-b095-570feb63137e');
INSERT INTO public.problem_testcases VALUES (306, 13, '-598707341 -370930817 100274971
', '-869363187
', true, 68, 'b547c7d3-028b-4694-b835-dc7a86307cfc');
INSERT INTO public.problem_testcases VALUES (294, 13, '-419822339 60159245 425396394
', '65733300
', true, 56, 'ba414a24-9d45-4e53-a879-696ca5fcb48b');
INSERT INTO public.problem_testcases VALUES (296, 13, '-939131658 -404575639 919996956
', '-423710341
', true, 58, '50e464af-fd12-4bfb-97df-077b8f8bbf34');
INSERT INTO public.problem_testcases VALUES (301, 13, '-508273831 80395653 625165650
', '197287472
', true, 63, '5fda18ce-2215-4c26-8d7f-97c97b9d1b20');
INSERT INTO public.problem_testcases VALUES (300, 13, '-266662298 609534996 721185281
', '1064057979
', true, 62, 'd4c9bb53-44c9-4a8a-b05f-e18f1b4a30f0');
INSERT INTO public.problem_testcases VALUES (307, 13, '-75351038 -27937617 168866869
', '65578214
', true, 69, '804b04e7-cd28-4af4-924a-31c86e49e10f');
INSERT INTO public.problem_testcases VALUES (298, 13, '-108474702 24535007 941880590
', '857940895
', true, 60, 'a10aedde-b54d-4f76-bb12-37ee06ea99fd');
INSERT INTO public.problem_testcases VALUES (308, 13, '-692666012 -383344074 266531380
', '-809478706
', true, 70, '7b94601c-d2ed-4bb9-9f57-9effbf4d2fc4');
INSERT INTO public.problem_testcases VALUES (304, 13, '287509495 405551260 734954492
', '1428015247
', true, 66, '82ae564a-4acd-40fb-bbca-7345b7d7c190');
INSERT INTO public.problem_testcases VALUES (299, 13, '-25922562 239884859 794672993
', '1008635290
', true, 61, '65d2f585-32c5-40c2-b7af-9b351fff7c2f');
INSERT INTO public.problem_testcases VALUES (309, 13, '-868982983 -318091364 841576905
', '-345497442
', true, 71, 'ac335540-68a7-4a19-b9d2-6ab65da4258c');
INSERT INTO public.problem_testcases VALUES (311, 13, '-667794497 -414756249 716286300
', '-366264446
', true, 73, '4e2ff22e-a9f2-4fa2-9cb8-3e56ef430ee2');
INSERT INTO public.problem_testcases VALUES (310, 13, '3579547 70967496 158814976
', '233362019
', true, 72, 'ce808f76-7f88-432a-aa89-a44bfa69d220');
INSERT INTO public.problem_testcases VALUES (314, 13, '-441223470 -369950817 75904456
', '-735269831
', true, 76, '4990c0f9-567b-4157-84a3-d9564e16a25a');
INSERT INTO public.problem_testcases VALUES (313, 13, '-848047212 48689983 67924400
', '-731432829
', true, 75, 'e1a87e3d-d947-408e-834b-7f5cfd7ab6bc');
INSERT INTO public.problem_testcases VALUES (315, 13, '-544714449 40149066 956973511
', '452408128
', true, 77, '98096330-a1dd-4810-9473-14a08eedf516');
INSERT INTO public.problem_testcases VALUES (317, 13, '-773478399 -498079185 -365445817
', '-1637003401
', true, 79, 'eee11834-f3bf-4bed-bdfa-9a2c87967d0e');
INSERT INTO public.problem_testcases VALUES (316, 13, '-924183543 150733500 153264247
', '-620185796
', true, 78, '2e137a56-6480-4b3b-b188-a5eee753eadf');
INSERT INTO public.problem_testcases VALUES (253, 13, '-973336175 -836512065 921879592
', '-887968648
', true, 15, 'd7010fe1-dabc-4c57-8d5f-ef9188266089');
INSERT INTO public.problem_testcases VALUES (240, 13, '-497654651 -83362904 179990527
', '-401027028
', false, 2, '491bdbf8-7018-4c74-9431-2008fd5f0fee');
INSERT INTO public.problem_testcases VALUES (258, 13, '-474513287 181508742 838035510
', '545030965
', true, 20, '645eebff-dbeb-4a72-a1b4-c2991cddbf6a');
INSERT INTO public.problem_testcases VALUES (269, 13, '-998098427 -997099949 -152361038
', '-2147559414
', true, 31, 'ca236214-3b32-4485-bb6d-b30da811fa53');
INSERT INTO public.problem_testcases VALUES (498, 29, '7
3 1 2 4 5 1 2', '12', true, 10, 'dda8ea04-8bb3-4c40-81c2-670b1095df9a');
INSERT INTO public.problem_testcases VALUES (285, 13, '-750310846 -667232917 414335613
', '-1003208150
', true, 47, 'e8c21f35-d3b3-4a6f-b6ac-7ac1a96e9426');
INSERT INTO public.problem_testcases VALUES (284, 13, '-613010501 -562765859 361794041
', '-813982319
', true, 46, '1d6a3b58-e559-4e72-b6be-da651ca61275');
INSERT INTO public.problem_testcases VALUES (278, 13, '-739449446 588035934 816738107
', '665324595
', true, 40, 'b157049f-fda3-43a6-a988-076ab7a0b5fd');
INSERT INTO public.problem_testcases VALUES (297, 13, '-990377660 -510774300 626987070
', '-874164890
', true, 59, '5bfb1ef6-6845-4495-9289-29e148c18a93');
INSERT INTO public.problem_testcases VALUES (312, 13, '-981937824 -410882633 851328000
', '-541492457
', true, 74, 'c670bba8-c40f-4222-b29e-5024386332bf');
INSERT INTO public.problem_testcases VALUES (323, 13, '-74504972 325464772 846833235
', '1097793035
', true, 85, '84615c51-2459-4223-8028-7883a2c54e95');
INSERT INTO public.problem_testcases VALUES (329, 13, '-651140687 -505050132 970137048
', '-186053771
', true, 91, '2a132708-e9ee-4387-b179-664872332d4a');
INSERT INTO public.problem_testcases VALUES (319, 13, '-971520552 -406652582 475579233
', '-902593901
', true, 81, '5ce89be1-89c7-4b58-a189-496cc66930ee');
INSERT INTO public.problem_testcases VALUES (321, 13, '-663700120 -170822633 252843539
', '-581679214
', true, 83, '82f68909-62b0-44fb-855a-61122490f3cf');
INSERT INTO public.problem_testcases VALUES (325, 13, '-48658914 777381506 914737806
', '1643460398
', true, 87, 'c856a0fa-e38f-4251-8165-5b8264e1a59c');
INSERT INTO public.problem_testcases VALUES (326, 13, '-674869721 -130939793 -73942101
', '-879751615
', true, 88, '51d666ed-3064-4bb2-afd5-b4ea2073c214');
INSERT INTO public.problem_testcases VALUES (324, 13, '200408920 523733749 573183491
', '1297326160
', true, 86, 'f6f056a8-6125-4d53-86bd-0c69a0d6dc42');
INSERT INTO public.problem_testcases VALUES (328, 13, '-246776249 -56596354 50225011
', '-253147592
', true, 90, 'ee2fac0e-fe01-4554-a6c0-687a461ac061');
INSERT INTO public.problem_testcases VALUES (332, 13, '-782336589 -692931167 -372357306
', '-1847625062
', true, 94, 'f6a128e8-b9fb-4c66-930c-af783b0cef29');
INSERT INTO public.problem_testcases VALUES (320, 13, '-472009269 -116787946 -41775741
', '-630572956
', true, 82, '28bb996b-91fe-44c7-9282-9d93b3f36b18');
INSERT INTO public.problem_testcases VALUES (327, 13, '-593465933 -198937848 -30240170
', '-822643951
', true, 89, 'b2568318-70ac-4694-99db-01fc0dbb2c25');
INSERT INTO public.problem_testcases VALUES (322, 13, '-152464498 -147943501 576904312
', '276496313
', true, 84, '8e86cee7-61cc-424a-b82b-aa40ab734144');
INSERT INTO public.problem_testcases VALUES (333, 13, '-296446360 66049705 291023075
', '60626420
', true, 95, '77e328cc-4880-490e-adbc-f729bdef8dd7');
INSERT INTO public.problem_testcases VALUES (331, 13, '-395291432 210563006 832169382
', '647440956
', true, 93, 'eae27a42-dbb3-4857-a95a-c8abd46bf6dc');
INSERT INTO public.problem_testcases VALUES (318, 13, '173324861 329303796 466305500
', '968934157
', true, 80, '7b196d6e-f7c3-4ba5-a825-396959d86eca');
INSERT INTO public.problem_testcases VALUES (330, 13, '-802598445 -496347389 512343688
', '-786602146
', true, 92, '6cf51fa0-00fb-475a-bbd7-c72ddadb4c59');
INSERT INTO public.problem_testcases VALUES (335, 13, '-686165019 -178168078 751692076
', '-112641021
', true, 97, '2f48b4e9-1e94-474a-9b21-23053e05bcb8');
INSERT INTO public.problem_testcases VALUES (334, 13, '-729426496 -448915477 666899539
', '-511442434
', true, 96, 'a4962853-8b72-4dd2-8a95-26bdadb100a3');
INSERT INTO public.problem_testcases VALUES (336, 13, '-366086638 -210002075 -59247615
', '-635336328
', true, 98, '93eb279d-0ff3-4b2a-aa08-bb64469cfe2f');
INSERT INTO public.problem_testcases VALUES (337, 13, '-746199998 379715184 875025610
', '508540796
', true, 99, '6d5ba54b-3c86-40c8-9039-cf9f862eee72');
INSERT INTO public.problem_testcases VALUES (455, 25, '3
99 100 99', '100', true, 7, 'a5b0ed32-2a5d-4b5d-817f-405d186e556b');
INSERT INTO public.problem_testcases VALUES (456, 25, '7
1 2 3 4 3 2 1', '4', true, 8, '5071ef35-b0be-4e6d-ba30-47a5080dea50');
INSERT INTO public.problem_testcases VALUES (457, 25, '5
0 0 100 100 50', '50', true, 9, 'f49c23de-88ec-4009-b23b-9c55c5ff7211');
INSERT INTO public.problem_testcases VALUES (458, 25, '11
1 2 3 4 5 6 5 4 3 2 1', '6', true, 10, '41168d14-ee96-4f6a-a445-8cc84ebe9e0a');
INSERT INTO public.problem_testcases VALUES (459, 26, '0', '0', false, 1, '0fb018f6-a01b-4071-9a34-df5ed5efb5d0');
INSERT INTO public.problem_testcases VALUES (460, 26, '1', '1', false, 2, '9237bd16-74f6-49bd-91ad-6dd75d44c9a0');
INSERT INTO public.problem_testcases VALUES (461, 26, '2', '1', false, 3, 'af83a779-9478-4db2-9acb-34f59d95f0a5');
INSERT INTO public.problem_testcases VALUES (462, 26, '3', '2', true, 4, 'e404c10f-4d2d-4076-924d-a2e3bdd97e54');
INSERT INTO public.problem_testcases VALUES (463, 26, '4', '3', true, 5, '013ec267-b12d-4904-9e85-ad7c678d042b');
INSERT INTO public.problem_testcases VALUES (464, 26, '5', '5', true, 6, 'a4aa8b5d-df6a-42c7-85a8-dbf201b4e880');
INSERT INTO public.problem_testcases VALUES (465, 26, '6', '8', true, 7, '3d93b6ef-4adc-4fea-b0b4-61acaa93f1e5');
INSERT INTO public.problem_testcases VALUES (466, 26, '10', '55', true, 8, '41cfa5ea-8da8-4e4a-9360-d81f4b682d88');
INSERT INTO public.problem_testcases VALUES (467, 26, '20', '6765', true, 9, 'a4f83473-429c-4e40-812e-7127500a06a4');
INSERT INTO public.problem_testcases VALUES (468, 26, '30', '832040', true, 10, '3c304580-2f2e-4cd0-a084-212286b44c7f');
INSERT INTO public.problem_testcases VALUES (469, 27, '1', '1', false, 1, '56fb79e7-c7fe-47b7-92cd-5fd4687ad697');
INSERT INTO public.problem_testcases VALUES (470, 27, '3', '1
2
Fizz', false, 2, '3a188b39-4da7-47c0-b550-0d328f95b96e');
INSERT INTO public.problem_testcases VALUES (471, 27, '5', '1
2
Fizz
4
Buzz', false, 3, '6fe485ee-39e5-4089-b22a-5e08e5db1fdb');
INSERT INTO public.problem_testcases VALUES (472, 27, '2', '1
2', true, 4, '20011849-4a58-44b4-8a8d-b1153989b604');
INSERT INTO public.problem_testcases VALUES (473, 27, '4', '1
2
Fizz
4', true, 5, '4ef59c61-64dc-4cac-978c-c7c5845543d4');
INSERT INTO public.problem_testcases VALUES (474, 27, '6', '1
2
Fizz
4
Buzz
Fizz', true, 6, '4f831ea0-bea4-4938-bae5-f5e5e515a8bd');
INSERT INTO public.problem_testcases VALUES (475, 27, '10', '1
2
Fizz
4
Buzz
Fizz
7
8
Fizz
Buzz', true, 7, 'f9030327-93fc-45be-a2ed-8f27ae8f54df');
INSERT INTO public.problem_testcases VALUES (476, 27, '12', '1
2
Fizz
4
Buzz
Fizz
7
8
Fizz
Buzz
11
Fizz', true, 8, '086f6c3e-be0f-4be4-bc37-148648f8f850');
INSERT INTO public.problem_testcases VALUES (477, 27, '15', '1
2
Fizz
4
Buzz
Fizz
7
8
Fizz
Buzz
11
Fizz
13
14
FizzBuzz', true, 9, '84010065-62ef-4826-8832-7feb4e794922');
INSERT INTO public.problem_testcases VALUES (478, 27, '16', '1
2
Fizz
4
Buzz
Fizz
7
8
Fizz
Buzz
11
Fizz
13
14
FizzBuzz
16', true, 10, '87770832-4f49-4c67-9fdb-7a388325b47c');
INSERT INTO public.problem_testcases VALUES (479, 28, '1', 'true', false, 1, '45d387c8-5c4a-46cd-9cc4-8d1348f319cf');
INSERT INTO public.problem_testcases VALUES (480, 28, '16', 'true', false, 2, '93415ff6-dfdc-4d04-b7a5-a772e609eaaa');
INSERT INTO public.problem_testcases VALUES (481, 28, '3', 'false', false, 3, '6c53a244-1073-4b86-b396-08bbf33b3020');
INSERT INTO public.problem_testcases VALUES (482, 28, '4', 'true', true, 4, 'afd1a172-922e-4d5d-ba9e-e1fcb32caef6');
INSERT INTO public.problem_testcases VALUES (483, 28, '5', 'false', true, 5, '078fe66c-6120-4183-8260-c40dc27142a2');
INSERT INTO public.problem_testcases VALUES (484, 28, '0', 'false', true, 6, '36535ace-485c-4cac-a90e-6a0cc9d6c186');
INSERT INTO public.problem_testcases VALUES (485, 28, '-16', 'false', true, 7, 'a9daa883-640e-410d-8c4c-efd6a340a5a2');
INSERT INTO public.problem_testcases VALUES (486, 28, '1073741824', 'true', true, 8, 'f8a02954-c508-4a01-bfe0-b4ec30004b6b');
INSERT INTO public.problem_testcases VALUES (487, 28, '1073741823', 'false', true, 9, '6ffd3ec8-967b-4fde-b47c-e4627b1487f1');
INSERT INTO public.problem_testcases VALUES (488, 28, '256', 'true', true, 10, '2b3e0d7f-64c5-4d85-8325-cae386aa9d7b');
INSERT INTO public.problem_testcases VALUES (489, 29, '9
1 8 6 2 5 4 8 3 7', '49', false, 1, '86cc9d47-97a3-4574-bfc1-49e4627eae97');
INSERT INTO public.problem_testcases VALUES (490, 29, '2
1 1', '1', false, 2, 'a31b8c32-6296-402b-8fbb-4ade3dcb18af');
INSERT INTO public.problem_testcases VALUES (491, 29, '4
4 3 2 1', '4', false, 3, '2432cbbd-cde2-4d50-9545-942ac9149a05');
INSERT INTO public.problem_testcases VALUES (492, 29, '5
1 2 1 2 1', '4', true, 4, 'b9477af1-ab56-4794-8a3a-07104d06f7a3');
INSERT INTO public.problem_testcases VALUES (493, 29, '10
1 1 1 1 1 1 1 1 1 1', '9', true, 5, 'ad7d9abd-3362-43aa-b840-c2671671e9a0');
INSERT INTO public.problem_testcases VALUES (494, 29, '8
10 9 8 7 6 5 4 3', '16', true, 6, 'a8b1ee3c-f62b-4c5c-9105-76241101bedb');
INSERT INTO public.problem_testcases VALUES (495, 29, '6
2 3 4 5 18 17', '17', true, 7, 'a6adf172-ca70-452b-8097-132c79aaa71d');
INSERT INTO public.problem_testcases VALUES (496, 29, '5
10 1 1 1 10', '40', true, 8, 'c7d561b6-689d-45db-bc63-124ddd9f35e0');
INSERT INTO public.problem_testcases VALUES (497, 29, '3
1 2 4', '2', true, 9, 'badbf752-a743-430f-bb7d-37ed470c10ec');
INSERT INTO public.problem_testcases VALUES (499, 30, '6
-1 0 1 2 -1 -4', '-1 -1 2
-1 0 1', false, 1, '14698e51-2ac7-4221-aed0-30d6b885e6f0');
INSERT INTO public.problem_testcases VALUES (500, 30, '3
0 1 1', '', false, 2, '3d48130d-66a9-430c-aa72-45a3a6de8914');
INSERT INTO public.problem_testcases VALUES (501, 30, '3
0 0 0', '0 0 0', false, 3, '80d43d89-29e2-49d9-9015-45cdca040dd7');
INSERT INTO public.problem_testcases VALUES (502, 30, '4
-1 0 1 0', '-1 0 1', true, 4, '616f2911-033c-4da8-9c37-943ae4d48d57');
INSERT INTO public.problem_testcases VALUES (503, 30, '5
-2 0 0 2 2', '-2 0 2', true, 5, '0a22289a-4fb5-46cd-a02e-9172f6437757');
INSERT INTO public.problem_testcases VALUES (504, 30, '8
-1 0 1 2 -1 -4 -2 -3', '-3 1 2
-2 0 2
-2 1 1
-1 -1 2
-1 0 1', true, 6, 'd4b69d3a-6d89-40b9-ba45-5a7ff0181aed');
INSERT INTO public.problem_testcases VALUES (505, 30, '4
-1 -1 0 2', '-1 -1 2', true, 7, '8ac5ca52-1fc2-4ef9-8313-cfa5b70c9591');
INSERT INTO public.problem_testcases VALUES (506, 30, '3
1 2 -3', '-3 1 2', true, 8, '4e02e5f2-c02a-45d5-9583-3776c40218a0');
INSERT INTO public.problem_testcases VALUES (507, 30, '5
-1 -1 -1 2 2', '-1 -1 2', true, 9, 'a9332cd4-df8f-43ac-9102-28f7d56fa102');
INSERT INTO public.problem_testcases VALUES (508, 30, '6
-4 -2 0 2 4 6', '-4 -2 6
-4 0 4
-2 0 2', true, 10, 'c537be71-32b6-4218-98dd-90a7f3018e7a');
INSERT INTO public.problem_testcases VALUES (509, 31, 'abcabcbb', '3', false, 1, 'f91c821b-028d-4f75-839a-de417572236e');
INSERT INTO public.problem_testcases VALUES (510, 31, 'bbbbb', '1', false, 2, '0d724002-798e-4489-adc6-8aaeea02bde1');
INSERT INTO public.problem_testcases VALUES (511, 31, 'pwwkew', '3', false, 3, '00609d55-8c5f-46f1-936b-257b70fd84e0');
INSERT INTO public.problem_testcases VALUES (512, 31, ' ', '1', true, 4, 'd9a0d9ee-f86c-4675-8a1b-a0947f96d310');
INSERT INTO public.problem_testcases VALUES (513, 31, 'au', '2', true, 5, '3bba7a88-23ea-4b59-b32b-6a6ce3f0aa54');
INSERT INTO public.problem_testcases VALUES (514, 31, 'dvdf', '3', true, 6, '31268689-b6b8-4102-b59d-edc07f7ea194');
INSERT INTO public.problem_testcases VALUES (515, 31, 'abcdefg', '7', true, 7, 'd6671aeb-d56b-4fba-8720-af0ab320ac12');
INSERT INTO public.problem_testcases VALUES (516, 31, 'abba', '2', true, 8, 'e0a09bda-45d5-4ceb-8c2f-ff41d02f04ab');
INSERT INTO public.problem_testcases VALUES (517, 31, 'tmmzuxt', '5', true, 9, 'e36cb7c2-7b78-457b-b630-f1d3db0850e5');
INSERT INTO public.problem_testcases VALUES (518, 31, 'a', '1', true, 10, 'de1b2513-9c12-4422-8d3b-a67c4fa58baa');
INSERT INTO public.problem_testcases VALUES (519, 32, '3 2
1 1 1', '2', false, 1, 'e26e385b-241d-4f27-ab43-db6313958395');
INSERT INTO public.problem_testcases VALUES (520, 32, '3 3
1 2 3', '2', false, 2, '435f4469-9f73-4542-a434-49923ae84dff');
INSERT INTO public.problem_testcases VALUES (521, 32, '5 0
0 0 0 0 0', '15', false, 3, 'bddbaf06-1c7e-47ec-9b23-0f3d5c90de1f');
INSERT INTO public.problem_testcases VALUES (522, 32, '4 2
1 -1 2 -2', '3', true, 4, '359a90a1-02e1-414e-8bf0-e7ef9b62ea00');
INSERT INTO public.problem_testcases VALUES (523, 32, '2 0
1 -1', '1', true, 5, '8f8185a5-e580-4d4d-8652-210e9d4c27e9');
INSERT INTO public.problem_testcases VALUES (524, 32, '6 5
1 2 3 -1 4 2', '4', true, 6, 'dd467344-e1df-4b61-ac50-e8c03765f058');
INSERT INTO public.problem_testcases VALUES (525, 32, '1 0
0', '1', true, 7, '4585867a-7231-4ed4-8b03-f493828f4d7d');
INSERT INTO public.problem_testcases VALUES (526, 32, '1 5
5', '1', true, 8, '269cee2d-3d4b-4bc4-a49e-b481aea8ca69');
INSERT INTO public.problem_testcases VALUES (527, 32, '3 5
1 2 3', '1', true, 9, 'cff6288c-43c3-4c07-82bb-b525796d38a5');
INSERT INTO public.problem_testcases VALUES (528, 32, '8 3
1 2 1 2 1 2 1 2', '7', true, 10, '0738403f-af03-4f1f-b078-0817fa9218fc');
INSERT INTO public.problem_testcases VALUES (529, 33, '4
1 2 3 1', '4', false, 1, '4e1ef136-849b-40c7-856e-ef08e7a3f0e1');
INSERT INTO public.problem_testcases VALUES (530, 33, '5
2 7 9 3 1', '12', false, 2, 'aeb32440-3a3f-4930-86c0-3adfaf6ee503');
INSERT INTO public.problem_testcases VALUES (531, 33, '1
5', '5', false, 3, 'b3c3faad-9e57-41e4-8e6f-28a367f61992');
INSERT INTO public.problem_testcases VALUES (532, 33, '2
1 3', '3', true, 4, 'f429cd62-dac2-4d79-8f31-d74985632465');
INSERT INTO public.problem_testcases VALUES (533, 33, '3
2 1 1', '3', true, 5, '1f77aeeb-6362-45fb-9c34-0f19a03bd43a');
INSERT INTO public.problem_testcases VALUES (534, 33, '6
6 3 10 8 2 12', '28', true, 6, '06c65b52-fc14-4fa2-8d04-da08743eac4d');
INSERT INTO public.problem_testcases VALUES (535, 33, '7
1 2 3 4 5 6 7', '16', true, 7, '8c473c4e-5db4-4859-a6a7-1824b20107ac');
INSERT INTO public.problem_testcases VALUES (536, 33, '5
10 1 1 10 1', '20', true, 8, '1cebf139-1321-43f4-8ec5-9ed1ef81a6d6');
INSERT INTO public.problem_testcases VALUES (537, 33, '8
2 1 1 2 1 1 2 1', '6', true, 9, '0d87c552-f92a-4d6f-adff-fcbf21a582fe');
INSERT INTO public.problem_testcases VALUES (538, 33, '10
1 2 3 4 5 6 7 8 9 10', '30', true, 10, 'b0fc029a-e54c-404f-96a9-158049bcd6df');
INSERT INTO public.problem_testcases VALUES (539, 34, 'Hello wORld
', 'Hello wORld
', false, 1, '8fa97d79-fe38-491a-a8a8-3b87405de64a');
INSERT INTO public.problem_testcases VALUES (540, 34, 'HeLlO WoRLD
', 'HeLlO WoRLD
', false, 2, '67dead27-f48f-4876-959d-0a84a11a4c6a');
INSERT INTO public.problem_testcases VALUES (544, 34, 'heLlo worlD
', 'heLlo worlD
', true, 6, '7f1e2567-fb35-4fb6-8cc4-de66b143b7dc');
INSERT INTO public.problem_testcases VALUES (547, 34, 'HelLo wORLD
', 'HelLo wORLD
', true, 9, 'e62c390f-7ada-4772-ba8a-fbab86d39b2a');
INSERT INTO public.problem_testcases VALUES (548, 34, 'heLlO World
', 'heLlO World
', true, 10, 'e06bfbb8-73ce-4093-94b8-8400aae17ba4');
INSERT INTO public.problem_testcases VALUES (550, 34, 'HeLlo woRLD
', 'HeLlo woRLD
', true, 12, '27dfce14-01bb-4782-8a8f-222ec8d9e03f');
INSERT INTO public.problem_testcases VALUES (545, 34, 'HellO WoRLD
', 'HellO WoRLD
', true, 7, '0f726ca5-0e64-44dd-a9fa-c87d98755c20');
INSERT INTO public.problem_testcases VALUES (546, 34, 'HeLlO wORld
', 'HeLlO wORld
', true, 8, '698a5fda-8c3d-4a23-a508-faeed84104ac');
INSERT INTO public.problem_testcases VALUES (543, 34, 'hEllo WORLd
', 'hEllo WORLd
', true, 5, '6e9b58c6-e8dc-42a9-a3de-3136b4d0d5ba');
INSERT INTO public.problem_testcases VALUES (542, 34, 'hELlO WoRLd
', 'hELlO WoRLd
', true, 4, '5fc360cf-13bc-49a6-ba5b-a7c4b0d1078b');
INSERT INTO public.problem_testcases VALUES (541, 34, 'HELlo worLd
', 'HELlo worLd
', true, 3, '5521c6cf-4daf-41e6-b495-ccde4326cfd9');
INSERT INTO public.problem_testcases VALUES (549, 34, 'HelLo WorLd
', 'HelLo WorLd
', true, 11, '2f1f70aa-1ed5-4f58-bbee-03926414a77f');
INSERT INTO public.problem_testcases VALUES (552, 34, 'HelLO wOrlD
', 'HelLO wOrlD
', true, 14, 'ac659302-9ed7-4d74-8271-4c53f8b62e6c');
INSERT INTO public.problem_testcases VALUES (551, 34, 'HeLlO World
', 'HeLlO World
', true, 13, 'ed9ac307-f22a-491f-9ee8-d40bf2c619f7');
INSERT INTO public.problem_testcases VALUES (554, 34, 'helLo WOrld
', 'helLo WOrld
', true, 16, 'aee35c03-bece-4c39-bbf7-f2eb1fa90552');
INSERT INTO public.problem_testcases VALUES (555, 34, 'HELlo wORLd
', 'HELlo wORLd
', true, 17, 'c4986bb1-648e-42f5-a9cb-1bf84414400b');
INSERT INTO public.problem_testcases VALUES (553, 34, 'HElLo WoRLd
', 'HElLo WoRLd
', true, 15, '3efdbccd-74c4-4301-ac28-d4a1f5212be4');
INSERT INTO public.problem_testcases VALUES (556, 34, 'HeLlO wORlD
', 'HeLlO wORlD
', true, 18, 'ce549ae9-3f2c-44d1-8227-d8ca9bed7946');
INSERT INTO public.problem_testcases VALUES (558, 34, 'Hello woRlD
', 'Hello woRlD
', true, 20, '0a56bc9f-f743-4ebe-b46b-38c7a41459ff');
INSERT INTO public.problem_testcases VALUES (557, 34, 'HElLo WORLd
', 'HElLo WORLd
', true, 19, '93dd83e3-a4da-4b05-bb2b-6bb71c211019');
INSERT INTO public.problem_testcases VALUES (559, 34, 'HeLlo woRlD
', 'HeLlo woRlD
', true, 21, '8285c013-6e3b-46d3-ab36-0c3e3515ad00');
INSERT INTO public.problem_testcases VALUES (561, 34, 'heLlo WorlD
', 'heLlo WorlD
', true, 23, '0b1209da-3205-4e21-9a09-8346bc72be77');
INSERT INTO public.problem_testcases VALUES (560, 34, 'HeLlO wORlD
', 'HeLlO wORlD
', true, 22, 'ea3b8b9d-0cb3-4780-8f26-9772188d1342');
INSERT INTO public.problem_testcases VALUES (562, 34, 'HeLLO world
', 'HeLLO world
', true, 24, 'b1a49286-6c93-4272-b87c-32f4767c3157');
INSERT INTO public.problem_testcases VALUES (563, 34, 'HElLO wOrld
', 'HElLO wOrld
', true, 25, '7cd1cd20-11c8-45eb-b5bc-4e0d142a27ba');
INSERT INTO public.problem_testcases VALUES (564, 34, 'HEllo wOrlD
', 'HEllo wOrlD
', true, 26, 'e5aadadc-f89f-428e-b2d1-0fb793e77694');
INSERT INTO public.problem_testcases VALUES (565, 34, 'HELLo WORlD
', 'HELLo WORlD
', true, 27, '8d01bef6-8202-4dae-8665-afa9e5812b87');
INSERT INTO public.problem_testcases VALUES (567, 34, 'hello wORlD
', 'hello wORlD
', true, 29, '7e580287-c872-4d0a-baeb-347aabb82fc7');
INSERT INTO public.problem_testcases VALUES (566, 34, 'HEllo wORLd
', 'HEllo wORLd
', true, 28, 'fc5db0b2-46c3-4909-b689-203e1856c2d9');
INSERT INTO public.problem_testcases VALUES (569, 34, 'hEllo WORLd
', 'hEllo WORLd
', true, 31, '152cb37c-e9af-448d-994a-3de6886698a5');
INSERT INTO public.problem_testcases VALUES (568, 34, 'heLLO WoRLd
', 'heLLO WoRLd
', true, 30, '69b65fa3-b540-4703-8bba-b58fe2b80e27');
INSERT INTO public.problem_testcases VALUES (573, 34, 'HeLLO wOrld
', 'HeLLO wOrld
', true, 35, '3a2dad68-f11d-4991-8c15-bdf99e20e348');
INSERT INTO public.problem_testcases VALUES (570, 34, 'hEllo wORld
', 'hEllo wORld
', true, 32, 'ec8f6b41-88b4-4574-b02c-bf3c635a451d');
INSERT INTO public.problem_testcases VALUES (571, 34, 'HEllO WoRlD
', 'HEllO WoRlD
', true, 33, '0a45199f-fc8b-4bb7-af1f-3843d8973ba2');
INSERT INTO public.problem_testcases VALUES (572, 34, 'helLO WOrLD
', 'helLO WOrLD
', true, 34, '5c26d235-4e62-418d-aef5-4b9d74cc431e');
INSERT INTO public.problem_testcases VALUES (575, 34, 'HelLo WorLD
', 'HelLo WorLD
', true, 37, '4c7997d3-23cb-4f84-8e62-44f9cf589b87');
INSERT INTO public.problem_testcases VALUES (574, 34, 'heLLo wORld
', 'heLLo wORld
', true, 36, 'a7324c43-bbbb-41e5-875c-e777ccc0e6f6');
INSERT INTO public.problem_testcases VALUES (576, 34, 'HeLlo WoRLd
', 'HeLlo WoRLd
', true, 38, '0d849342-ce30-46af-96ba-49807ff043a5');
INSERT INTO public.problem_testcases VALUES (577, 34, 'hELlo WoRld
', 'hELlo WoRld
', true, 39, '72d12bb7-a9e7-453e-861b-e2bbbd083425');
INSERT INTO public.problem_testcases VALUES (579, 34, 'hElLO WOrLD
', 'hElLO WOrLD
', true, 41, 'da109e04-3c1c-4974-8008-3d5571b4f2d8');
INSERT INTO public.problem_testcases VALUES (578, 34, 'Hello WORLD
', 'Hello WORLD
', true, 40, 'cc539174-96fc-489a-8eee-8af46f39fbc7');
INSERT INTO public.problem_testcases VALUES (580, 34, 'HellO WorlD
', 'HellO WorlD
', true, 42, 'efa34fe3-d61e-479c-bcb5-3a8bfb11ff47');
INSERT INTO public.problem_testcases VALUES (581, 34, 'HeLLO WORld
', 'HeLLO WORld
', true, 43, '0231e470-ddd7-4e86-8115-02abf66369f0');
INSERT INTO public.problem_testcases VALUES (582, 34, 'hellO woRld
', 'hellO woRld
', true, 44, '62a15a9b-64c7-4043-8343-ad1f3e519289');
INSERT INTO public.problem_testcases VALUES (583, 34, 'helLO World
', 'helLO World
', true, 45, 'c58c48da-df4e-423c-937c-ad43c087b117');
INSERT INTO public.problem_testcases VALUES (584, 34, 'HELLO world
', 'HELLO world
', true, 46, 'fea2d40f-4fdb-41db-b503-ea53abc597c8');
INSERT INTO public.problem_testcases VALUES (585, 34, 'hELLo wORld
', 'hELLo wORld
', true, 47, 'a6843114-c753-4201-a862-efaa1e20dc83');
INSERT INTO public.problem_testcases VALUES (586, 34, 'HELLo world
', 'HELLo world
', true, 48, 'aeacac0d-05c7-4023-b2d4-74107cedcbd6');
INSERT INTO public.problem_testcases VALUES (587, 34, 'HeLlO woRlD
', 'HeLlO woRlD
', true, 49, 'ef69d10d-f7e7-4d2d-a62c-eba8d71ec67f');
INSERT INTO public.problem_testcases VALUES (347, 14, '8 0
-5 -3 -1 0 1 3 5 8', '2 4', true, 9, 'fac217f1-7eb5-4705-a408-e3306480ff24');


--
-- TOC entry 4323 (class 0 OID 16965)
-- Dependencies: 271
-- Data for Name: quiz_attempt_answers; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4325 (class 0 OID 16969)
-- Dependencies: 273
-- Data for Name: quiz_attempts; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4327 (class 0 OID 16979)
-- Dependencies: 275
-- Data for Name: quiz_options; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4329 (class 0 OID 16988)
-- Dependencies: 277
-- Data for Name: quiz_questions; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4331 (class 0 OID 16996)
-- Dependencies: 279
-- Data for Name: quizzes; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4333 (class 0 OID 17006)
-- Dependencies: 281
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4335 (class 0 OID 17011)
-- Dependencies: 283
-- Data for Name: role_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.role_permissions VALUES (1, 69);
INSERT INTO public.role_permissions VALUES (1, 60);
INSERT INTO public.role_permissions VALUES (1, 58);
INSERT INTO public.role_permissions VALUES (1, 75);
INSERT INTO public.role_permissions VALUES (1, 71);
INSERT INTO public.role_permissions VALUES (1, 66);
INSERT INTO public.role_permissions VALUES (1, 67);
INSERT INTO public.role_permissions VALUES (1, 57);
INSERT INTO public.role_permissions VALUES (1, 55);
INSERT INTO public.role_permissions VALUES (1, 65);
INSERT INTO public.role_permissions VALUES (1, 61);
INSERT INTO public.role_permissions VALUES (1, 74);
INSERT INTO public.role_permissions VALUES (1, 62);
INSERT INTO public.role_permissions VALUES (1, 56);
INSERT INTO public.role_permissions VALUES (1, 53);
INSERT INTO public.role_permissions VALUES (1, 64);
INSERT INTO public.role_permissions VALUES (1, 77);
INSERT INTO public.role_permissions VALUES (1, 76);
INSERT INTO public.role_permissions VALUES (1, 78);
INSERT INTO public.role_permissions VALUES (1, 54);
INSERT INTO public.role_permissions VALUES (1, 63);
INSERT INTO public.role_permissions VALUES (1, 73);
INSERT INTO public.role_permissions VALUES (1, 72);
INSERT INTO public.role_permissions VALUES (1, 68);
INSERT INTO public.role_permissions VALUES (1, 70);
INSERT INTO public.role_permissions VALUES (1, 59);
INSERT INTO public.role_permissions VALUES (3, 60);
INSERT INTO public.role_permissions VALUES (3, 69);
INSERT INTO public.role_permissions VALUES (3, 58);
INSERT INTO public.role_permissions VALUES (3, 75);
INSERT INTO public.role_permissions VALUES (3, 71);
INSERT INTO public.role_permissions VALUES (3, 66);
INSERT INTO public.role_permissions VALUES (3, 67);
INSERT INTO public.role_permissions VALUES (3, 57);
INSERT INTO public.role_permissions VALUES (3, 55);
INSERT INTO public.role_permissions VALUES (3, 65);
INSERT INTO public.role_permissions VALUES (3, 61);
INSERT INTO public.role_permissions VALUES (3, 74);
INSERT INTO public.role_permissions VALUES (3, 62);
INSERT INTO public.role_permissions VALUES (3, 56);
INSERT INTO public.role_permissions VALUES (3, 53);
INSERT INTO public.role_permissions VALUES (3, 64);
INSERT INTO public.role_permissions VALUES (3, 77);
INSERT INTO public.role_permissions VALUES (3, 76);
INSERT INTO public.role_permissions VALUES (3, 78);
INSERT INTO public.role_permissions VALUES (3, 54);
INSERT INTO public.role_permissions VALUES (3, 63);
INSERT INTO public.role_permissions VALUES (3, 72);
INSERT INTO public.role_permissions VALUES (3, 73);
INSERT INTO public.role_permissions VALUES (3, 68);
INSERT INTO public.role_permissions VALUES (3, 70);
INSERT INTO public.role_permissions VALUES (3, 59);
INSERT INTO public.role_permissions VALUES (2, 72);
INSERT INTO public.role_permissions VALUES (2, 73);
INSERT INTO public.role_permissions VALUES (2, 64);
INSERT INTO public.role_permissions VALUES (2, 61);
INSERT INTO public.role_permissions VALUES (2, 68);
INSERT INTO public.role_permissions VALUES (2, 77);
INSERT INTO public.role_permissions VALUES (2, 76);
INSERT INTO public.role_permissions VALUES (2, 62);
INSERT INTO public.role_permissions VALUES (2, 78);
INSERT INTO public.role_permissions VALUES (2, 63);
INSERT INTO public.role_permissions VALUES (1, 79);
INSERT INTO public.role_permissions VALUES (1, 80);
INSERT INTO public.role_permissions VALUES (1, 81);
INSERT INTO public.role_permissions VALUES (1, 82);
INSERT INTO public.role_permissions VALUES (1, 83);


--
-- TOC entry 4336 (class 0 OID 17014)
-- Dependencies: 284
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.roles VALUES (1, 'ADMIN');
INSERT INTO public.roles VALUES (2, 'USER');
INSERT INTO public.roles VALUES (3, 'TEACHER');


--
-- TOC entry 4338 (class 0 OID 17019)
-- Dependencies: 286
-- Data for Name: teacher_course_assignments; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- TOC entry 4340 (class 0 OID 17024)
-- Dependencies: 288
-- Data for Name: teachers; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.teachers VALUES (2, 4, 'ACTIVE', '2026-06-13 16:31:04.505079+00', '2026-06-13 16:31:04.505079+00', 'Mr. Mock Teacher', NULL, NULL);
INSERT INTO public.teachers VALUES (3, 1, 'ACTIVE', '2026-06-20 20:16:42.257838+00', '2026-06-20 20:16:42.257838+00', 'Admin Teacher', NULL, NULL);
INSERT INTO public.teachers VALUES (4, 14, 'ACTIVE', '2026-07-28 23:01:58.634872+00', '2026-07-28 23:01:58.634872+00', 'Võ Ngọc Thanh', NULL, NULL);


--
-- TOC entry 4342 (class 0 OID 17033)
-- Dependencies: 290
-- Data for Name: user_oauth_accounts; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.user_oauth_accounts VALUES (1, '2026-06-24 05:02:46.31326+00', 'GOOGLE', '108546058153295560871', 14);
INSERT INTO public.user_oauth_accounts VALUES (2, '2026-06-24 05:03:09.883794+00', 'GOOGLE', '100227708664648972422', 15);
INSERT INTO public.user_oauth_accounts VALUES (3, '2026-07-24 18:00:15.97094+00', 'GOOGLE', '112464448759519330805', 16);
INSERT INTO public.user_oauth_accounts VALUES (4, '2026-07-24 18:01:47.878105+00', 'GOOGLE', '103368070455739160464', 18);
INSERT INTO public.user_oauth_accounts VALUES (5, '2026-07-24 19:34:55.919952+00', 'GOOGLE', '117873239082556709535', 19);
INSERT INTO public.user_oauth_accounts VALUES (6, '2026-07-24 20:33:18.732346+00', 'GOOGLE', '112352016953397606847', 20);
INSERT INTO public.user_oauth_accounts VALUES (7, '2026-07-25 02:03:48.035309+00', 'GOOGLE', '113942089607965238970', 21);
INSERT INTO public.user_oauth_accounts VALUES (8, '2026-07-25 09:13:11.349422+00', 'GOOGLE', '115394828851339884869', 22);
INSERT INTO public.user_oauth_accounts VALUES (9, '2026-07-25 14:11:49.019102+00', 'GOOGLE', '107740604383685643398', 23);
INSERT INTO public.user_oauth_accounts VALUES (10, '2026-07-26 14:07:06.541371+00', 'GOOGLE', '103169530951402319423', 24);
INSERT INTO public.user_oauth_accounts VALUES (11, '2026-07-26 15:05:40.853297+00', 'GOOGLE', '113825502354945534776', 25);
INSERT INTO public.user_oauth_accounts VALUES (12, '2026-07-28 07:10:51.151786+00', 'GOOGLE', '105242795487996050907', 26);
INSERT INTO public.user_oauth_accounts VALUES (13, '2026-07-28 08:05:45.636996+00', 'GOOGLE', '109273366380713250691', 27);
INSERT INTO public.user_oauth_accounts VALUES (14, '2026-07-28 17:12:33.395602+00', 'GOOGLE', '114248434028906584316', 28);
INSERT INTO public.user_oauth_accounts VALUES (15, '2026-07-29 03:54:40.178485+00', 'GOOGLE', '107066721034909260362', 29);
INSERT INTO public.user_oauth_accounts VALUES (16, '2026-07-29 04:12:05.940892+00', 'GOOGLE', '104640749849310494327', 30);
INSERT INTO public.user_oauth_accounts VALUES (17, '2026-07-29 04:19:27.32528+00', 'GOOGLE', '110926026893489260530', 31);
INSERT INTO public.user_oauth_accounts VALUES (18, '2026-07-29 04:21:25.49938+00', 'GOOGLE', '115220928856462334944', 32);
INSERT INTO public.user_oauth_accounts VALUES (19, '2026-07-29 04:28:18.011286+00', 'GOOGLE', '105720581871615034564', 33);
INSERT INTO public.user_oauth_accounts VALUES (20, '2026-07-29 04:41:58.191595+00', 'GOOGLE', '116851206779490186335', 34);
INSERT INTO public.user_oauth_accounts VALUES (21, '2026-07-29 05:18:04.218437+00', 'GOOGLE', '101592015874491936893', 35);
INSERT INTO public.user_oauth_accounts VALUES (22, '2026-07-29 06:45:21.458168+00', 'GOOGLE', '108476115413646317322', 36);
INSERT INTO public.user_oauth_accounts VALUES (23, '2026-07-29 06:50:18.376494+00', 'GOOGLE', '114365159768235302251', 37);
INSERT INTO public.user_oauth_accounts VALUES (24, '2026-07-29 07:08:59.694966+00', 'GOOGLE', '111192598311201657496', 38);
INSERT INTO public.user_oauth_accounts VALUES (25, '2026-07-29 07:29:53.462531+00', 'GOOGLE', '109537074713655542578', 39);
INSERT INTO public.user_oauth_accounts VALUES (26, '2026-07-29 09:08:31.187134+00', 'GOOGLE', '100057924399681025941', 40);
INSERT INTO public.user_oauth_accounts VALUES (27, '2026-07-29 09:56:01.105729+00', 'GOOGLE', '118237325536814392159', 41);
INSERT INTO public.user_oauth_accounts VALUES (28, '2026-07-29 15:29:21.613015+00', 'GOOGLE', '115089247443135389902', 42);
INSERT INTO public.user_oauth_accounts VALUES (29, '2026-07-30 14:47:59.372468+00', 'GOOGLE', '100797409981797451476', 43);
INSERT INTO public.user_oauth_accounts VALUES (30, '2026-07-31 04:52:45.980514+00', 'GOOGLE', '108978411102534528247', 45);
INSERT INTO public.user_oauth_accounts VALUES (31, '2026-07-31 15:50:31.102436+00', 'GOOGLE', '102311815956261912492', 46);
INSERT INTO public.user_oauth_accounts VALUES (32, '2026-07-31 17:07:02.168443+00', 'GOOGLE', '112873872392568310369', 47);
INSERT INTO public.user_oauth_accounts VALUES (33, '2026-08-05 20:19:12.365563+00', 'GOOGLE', '114087969607174293690', 48);
INSERT INTO public.user_oauth_accounts VALUES (34, '2026-08-12 12:39:29.731207+00', 'GOOGLE', '101126323937853257871', 49);
INSERT INTO public.user_oauth_accounts VALUES (35, '2026-08-13 07:53:09.609416+00', 'GOOGLE', '107455865882960177315', 50);
INSERT INTO public.user_oauth_accounts VALUES (36, '2026-08-14 03:23:10.835867+00', 'GOOGLE', '105602443296912054879', 51);
INSERT INTO public.user_oauth_accounts VALUES (37, '2026-08-14 12:32:23.934538+00', 'GOOGLE', '110342940038677424159', 52);
INSERT INTO public.user_oauth_accounts VALUES (38, '2026-08-14 16:39:49.150345+00', 'GOOGLE', '112651017243884054873', 53);
INSERT INTO public.user_oauth_accounts VALUES (39, '2026-08-15 15:05:07.620425+00', 'GOOGLE', '103533322615291759679', 54);
INSERT INTO public.user_oauth_accounts VALUES (40, '2026-08-16 02:30:45.681807+00', 'GOOGLE', '108743627663803053409', 55);


--
-- TOC entry 4344 (class 0 OID 17037)
-- Dependencies: 292
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.user_roles VALUES (1, 1);
INSERT INTO public.user_roles VALUES (4, 3);
INSERT INTO public.user_roles VALUES (15, 2);
INSERT INTO public.user_roles VALUES (14, 1);
INSERT INTO public.user_roles VALUES (16, 2);
INSERT INTO public.user_roles VALUES (17, 2);
INSERT INTO public.user_roles VALUES (18, 2);
INSERT INTO public.user_roles VALUES (19, 2);
INSERT INTO public.user_roles VALUES (20, 2);
INSERT INTO public.user_roles VALUES (21, 2);
INSERT INTO public.user_roles VALUES (22, 2);
INSERT INTO public.user_roles VALUES (23, 2);
INSERT INTO public.user_roles VALUES (24, 2);
INSERT INTO public.user_roles VALUES (25, 2);
INSERT INTO public.user_roles VALUES (26, 2);
INSERT INTO public.user_roles VALUES (27, 2);
INSERT INTO public.user_roles VALUES (28, 2);
INSERT INTO public.user_roles VALUES (29, 2);
INSERT INTO public.user_roles VALUES (30, 2);
INSERT INTO public.user_roles VALUES (31, 2);
INSERT INTO public.user_roles VALUES (32, 2);
INSERT INTO public.user_roles VALUES (33, 2);
INSERT INTO public.user_roles VALUES (34, 2);
INSERT INTO public.user_roles VALUES (35, 2);
INSERT INTO public.user_roles VALUES (36, 2);
INSERT INTO public.user_roles VALUES (37, 2);
INSERT INTO public.user_roles VALUES (38, 2);
INSERT INTO public.user_roles VALUES (39, 2);
INSERT INTO public.user_roles VALUES (40, 2);
INSERT INTO public.user_roles VALUES (41, 2);
INSERT INTO public.user_roles VALUES (42, 2);
INSERT INTO public.user_roles VALUES (43, 2);
INSERT INTO public.user_roles VALUES (44, 2);
INSERT INTO public.user_roles VALUES (45, 2);
INSERT INTO public.user_roles VALUES (46, 2);
INSERT INTO public.user_roles VALUES (47, 2);
INSERT INTO public.user_roles VALUES (48, 2);
INSERT INTO public.user_roles VALUES (49, 2);
INSERT INTO public.user_roles VALUES (50, 2);
INSERT INTO public.user_roles VALUES (51, 2);
INSERT INTO public.user_roles VALUES (52, 2);
INSERT INTO public.user_roles VALUES (53, 2);
INSERT INTO public.user_roles VALUES (54, 2);
INSERT INTO public.user_roles VALUES (55, 2);


--
-- TOC entry 4345 (class 0 OID 17040)
-- Dependencies: 293
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.users VALUES (32, 'google_115220928856462334944', 'hyanhyonxia@gmail.com', '$2a$10$tgCIWmSN0QfRDX0iy2Zf9u/jc3g7vIzGZWfesFkMhkbCemCUMKPOu', '5 Lê Quang Minh Đức', NULL, 'ACTIVE', '2026-07-29 04:21:25.497475+00', '2026-07-29 04:21:25.497475+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLkJroaCTwhqmaHuxNtgzQAe6Ib2M33u9qAqI7Vhw-pUhcqcUk=s96-c', true);
INSERT INTO public.users VALUES (16, 'google_112464448759519330805', 'nntoan261105@gmail.com', '$2a$10$ea0WJK3cdIS4G8.vatTKZOoD4PRygf9c.yMtR3Cv2skKi2KkM6JYG', 'Toàn Nguyễn Nhật', NULL, 'ACTIVE', '2026-07-24 18:00:15.961456+00', '2026-07-24 18:00:15.961456+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLUSYo_TaYGA75NIDB-r7M22bbYZOhTgkBo98U6PvpBfpFWo7s=s96-c', true);
INSERT INTO public.users VALUES (17, 'Vanhle', 'lethivananh.94tcv@gmail.com', '$2a$10$zSjXDQ8y9piUTGIAd9vlHeBMT3YkDKZqssgJZbynQ36fhPDiCHiPC', 'Vanh vippro', '0799313599', 'ACTIVE', '2026-07-24 18:01:00.290494+00', '2026-07-24 18:01:00.290494+00', NULL, 'https://www.gravatar.com/avatar/00000000000000000000000000000000?d=mp&f=y', true);
INSERT INTO public.users VALUES (18, 'google_103368070455739160464', 'sont135792022@gmail.com', '$2a$10$j99eJ.qCR/pK4Zo2lteWOeLdhp1rZbZkAHEv1olP83wTP/j3ra1oS', 'Sơn Trần', NULL, 'ACTIVE', '2026-07-24 18:01:47.876662+00', '2026-07-24 18:01:47.876662+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocJ900l9aDz4FJl1XYVRMi9bUNcVhmQy5-CVpcyVk0Rc5Mg4-w=s96-c', true);
INSERT INTO public.users VALUES (19, 'google_117873239082556709535', 'nnhut422@gmail.com', '$2a$10$PWGqAi9woJwrgCnN4aW.Oegd5W7rINiTJ42ScDM9tYYMYX4OewXTi', 'Nhựt Nguyễn Quang (DE190056)', NULL, 'ACTIVE', '2026-07-24 19:34:55.916528+00', '2026-07-24 19:34:55.916528+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKeq9HJqx0gxRLJVaulvux8l7VT_C3LtmgQRIt5H4QvzpN6lg=s96-c', true);
INSERT INTO public.users VALUES (20, 'google_112352016953397606847', 'bimdiendie2005@gmail.com', '$2a$10$fmEJcjvcHWcxWC1ZHQ/sp.KJCoDsw4.4K.mR8j1U4eepHInESIgqa', 'Minh Lê', NULL, 'ACTIVE', '2026-07-24 20:33:18.722131+00', '2026-07-24 20:33:18.722131+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLerzyg7jfCGarSCJEEs54ghSJh2FrQvfDgjjO7FCxvQeq0wQ=s96-c', true);
INSERT INTO public.users VALUES (21, 'google_113942089607965238970', 'bimdiendie@gmail.com', '$2a$10$.pB1m.ITZvjSVbYlTPNUL.A6hqN6ewLfLs1N.cv/wzW0q9ZIu8o5C', 'Quang Minh Lê', NULL, 'ACTIVE', '2026-07-25 02:03:48.031823+00', '2026-07-25 02:03:48.031823+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLUh--kKZ9Um7hA12_wxrS2cLxWa4IRlaXHRHacJ-Dap9BxMA=s96-c', true);
INSERT INTO public.users VALUES (22, 'google_115394828851339884869', 'nguyenlinh21032005@gmail.com', '$2a$10$sS1U2ZbwjaSaZ68jkw9BI./iEn/q2IJ/fcugOpuxN/1yYwYwxiODi', 'nguyễn văn linh', NULL, 'ACTIVE', '2026-07-25 09:13:11.346428+00', '2026-07-25 09:13:11.346428+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKjV5rsq0FpgwbOdbCOJOk4o90NUMgEQ3Q-TYwft8MpNIqDFNda=s96-c', true);
INSERT INTO public.users VALUES (23, 'google_107740604383685643398', 'thanhtrung.nguyen.dev@gmail.com', '$2a$10$aj5JQ288FXJvFkqMt8zpwuS/6MLrIW6bk6g93pKPemsuxBQfAR2n2', 'Trung Nguyễn', NULL, 'ACTIVE', '2026-07-25 14:11:49.016251+00', '2026-07-25 14:11:49.016251+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLi1PIJiE7xBKjXBdsLfyV6y6Aez6VYebxedlkpg96NcAwF5Q=s96-c', true);
INSERT INTO public.users VALUES (24, 'google_103169530951402319423', 'nl034993@gmail.com', '$2a$10$kNahrV66RQ9r.jArFeGBg.2iKLwx/DnMoL6vv7JZ0FXkVubEmzViW', 'Nhat Long', NULL, 'ACTIVE', '2026-07-26 14:07:06.534724+00', '2026-07-26 14:07:06.534724+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLheU0U0rCdvXL4HwH59aHzSFvHlHZuCB1HqNMSGt8gpf5acw=s96-c', true);
INSERT INTO public.users VALUES (25, 'google_113825502354945534776', 'lucfrsever3@gmail.com', '$2a$10$AJkLCerMoT3cRgEyrcde5uBSajNIZbuuEy66bHqp.TadyMXMsmsku', 'Thế Lực Đoàn', NULL, 'ACTIVE', '2026-07-26 15:05:40.851164+00', '2026-07-26 15:05:40.851164+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocIPNlra7VRzfU989CJWhHuskMRhNdm1BACk7979DVNeJkwLDjQE=s96-c', true);
INSERT INTO public.users VALUES (26, 'google_105242795487996050907', 'hoangchanelqbvn@gmail.com', '$2a$10$qDSP0gQeRgCLhDCnqnsF9O1HwQ6GXDqBNWMszOQNDQaIFwDlTcD2y', 'Mai Huy Hoàng', NULL, 'ACTIVE', '2026-07-28 07:10:51.129272+00', '2026-07-28 07:10:51.129272+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLrE49lrpi-QJE0je0lJALlO7LyKGJlzW2t-9EMB7Em6xZNAeoU=s96-c', true);
INSERT INTO public.users VALUES (27, 'google_109273366380713250691', 'phamtri488@gmail.com', '$2a$10$Jm3Gf.AlB6Xyh34oG2v8mOr45eJLqLSBuTDxcO9vI5glYUoyySW6a', 'Phạm Bá Trí (DE191029)', NULL, 'ACTIVE', '2026-07-28 08:05:45.633918+00', '2026-07-28 08:05:45.633918+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLH-mDJH17N2xTIKoZHHaZf0IhrQC5MN7lkXy5sYj4_bYE5aeE=s96-c', true);
INSERT INTO public.users VALUES (28, 'google_114248434028906584316', 'dgkkienkji@gmail.com', '$2a$10$bHWTsC6sGNb068Yoc0lu2.nOhigaZjF6h.ABtGoQez74WKMyXh1VC', 'Gia Kiên', NULL, 'ACTIVE', '2026-07-28 17:12:33.392458+00', '2026-07-28 17:12:33.392458+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKzB646RadW6lRKmaCTbom3Y20mTNgMgp8fZuYyUhXPKRnutm4=s96-c', true);
INSERT INTO public.users VALUES (15, 'google_100227708664648972422', 'thanhmila2005@gmail.com', '$2a$10$rzOsvdF5.KH/oLBYHZI4seXjEFs0X8phi8cPK4NAGBNexzl0GSxFK', 'Võ Ngọc Thanh', NULL, 'ACTIVE', '2026-06-24 05:03:09.88071+00', '2026-07-28 23:14:17.964077+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKX_8VtqbSlR4BPR5PHO63MyRDflJp3MU22-smTBezw5hfjZA=s96-c', true);
INSERT INTO public.users VALUES (14, 'google_108546058153295560871', 'vntvlogs@gmail.com', '$2a$10$MedmWeAEDVKb80zKw8c2bOWYLEmVaNuTu5UHWrEvXcdax3urDsxX6', 'Thanh MiLa', NULL, 'ACTIVE', '2026-06-24 05:02:46.295464+00', '2026-07-28 23:14:46.395278+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocIMalxoEn3bN40EgGxNLt3BN29uDTVlkqeCFd3UvjGaOp2YZRm3=s96-c', true);
INSERT INTO public.users VALUES (29, 'google_107066721034909260362', 'minhnh0806@gmail.com', '$2a$10$iFBmomSzCteh7DQ9Jq1cEeFxCNJ1G/5UeeVbWq3P6nBpW2DLc1I5O', 'Hoàng Minh Nguyễn', NULL, 'ACTIVE', '2026-07-29 03:54:40.158545+00', '2026-07-29 03:54:40.158545+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKmGYToQ0dBWLAcX7WhWNGVkD2dVQvDc1WefBSYEpZfRKpA7A=s96-c', true);
INSERT INTO public.users VALUES (30, 'google_104640749849310494327', 'n3tnw.shinigami2905@gmail.com', '$2a$10$SiOcapngMgLvKcYhOZJyNeCJgG7MocSouA3yhNar.O1v1tzHcrUnK', 'Minh Tuyên Nguyễn Hoàng (Hino Enji)', NULL, 'ACTIVE', '2026-07-29 04:12:05.93873+00', '2026-07-29 04:12:05.93873+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocJ2DTxUxDNy7_2S3IGgmdp2tlr2nq2kr9zmi4QxhBKsxIvtATIy=s96-c', true);
INSERT INTO public.users VALUES (31, 'google_110926026893489260530', 'biminbon3@gmail.com', '$2a$10$3yiCfTnJ.e2yu8XKq/XCG.soGFXd13OnmVXUlvKs8NB9/bWEQ10.O', 'Khiết Đan Nguyễn', NULL, 'ACTIVE', '2026-07-29 04:19:27.319367+00', '2026-07-29 04:19:27.319367+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocIQCXtn6chNvdSyMIsBcJxEdH3O_qzPIde91QL_ct0piMYzb3Y_=s96-c', true);
INSERT INTO public.users VALUES (33, 'google_105720581871615034564', 'hothangtung1401@gmail.com', '$2a$10$qfKSVZdwLq0sEPU.R/1AZ.AD0Oi4G645dxXqf7ww4IyFug3ecKUCO', 'Thăng Tùng Hồ', NULL, 'ACTIVE', '2026-07-29 04:28:18.009437+00', '2026-07-29 04:28:18.009437+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLCewX7G4OWhHPg_c_Bdsqw9naeBz8vlIPl-HcblQddjMbV9g=s96-c', true);
INSERT INTO public.users VALUES (34, 'google_116851206779490186335', 'tranviet.hlu@gmail.com', '$2a$10$bOfuiQ4kZEkYfWHDfmGyFuWhs5ngPBeWtNCgnSzRdZE0lS7QishwC', 'Việt Trần', NULL, 'ACTIVE', '2026-07-29 04:41:58.188823+00', '2026-07-29 04:41:58.188823+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLVQ6MRaypLcV_bOBPQOGA7Uox7oce5YTGsKIfT5xezgXySdA=s96-c', true);
INSERT INTO public.users VALUES (35, 'google_101592015874491936893', 'quang24101977@gmail.com', '$2a$10$vhtUaUwNdCI9PD2y7.tRs.3M0E/ycWYIytgKLKkDyk6zdKfBmSipy', 'Quang Nguyễn', NULL, 'ACTIVE', '2026-07-29 05:18:04.213491+00', '2026-07-29 05:18:04.213491+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKOLLIZViP4636RFNFN8bu-ACXkUo8qp1DzNa-cl0hhuT50Iw=s96-c', true);
INSERT INTO public.users VALUES (36, 'google_108476115413646317322', 'phiemhuan10@gmail.com', '$2a$10$63CYIXAssyonL3BFBKrpl.RV/buOo5qZEdpx/eU88bq3BI9kp7kp6', 'Huấn Phiễm', NULL, 'ACTIVE', '2026-07-29 06:45:21.45481+00', '2026-07-29 06:45:21.45481+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLubidz1goWI5N0fHB4xLRrjUPUBPjvwuo7sN9qSynJoPFlqg=s96-c', true);
INSERT INTO public.users VALUES (37, 'google_114365159768235302251', 'leson12072005@gmail.com', '$2a$10$24DtZqgRDIUJ4U5T0kc79OScZaeDxCbtH/pWEn8h3ZR76KepjFKAy', '29.Lê Hữu Sơn - C1', NULL, 'ACTIVE', '2026-07-29 06:50:18.37402+00', '2026-07-29 06:50:18.37402+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLvsdyAErYCJHardSBcAqMyxZ5gS_VlHG_pTZue6CvG8Q4oLTE=s96-c', true);
INSERT INTO public.users VALUES (38, 'google_111192598311201657496', 'geminiht2285@gmail.com', '$2a$10$LObieXR2JMQlqewUSVO3b.bCK1B9XgItgO12wgV7z8EYDb.nV9W.G', 'Tuân Trương', NULL, 'ACTIVE', '2026-07-29 07:08:59.691121+00', '2026-07-29 07:08:59.691121+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocIylHJknrnJvd5IoHe-4XAvX04iTw7vZQCzfKyDjH0xERvT7us=s96-c', true);
INSERT INTO public.users VALUES (4, 'teacher', 'teacher@gmail.com', '$2a$10$lsJU9gnOCpoYCM0AU.K.SepFx2DthqT/JUeZLINEZUYPQhQjMRr1W', 'Mr. Mock Teacher', '0912345678', 'ACTIVE', '2026-06-13 16:31:04.487543+00', '2026-08-08 08:58:27.820459+00', NULL, NULL, false);
INSERT INTO public.users VALUES (1, 'admin', 'admin@gmail.com', '$2a$10$ymP.EDSbJ/h7GDAvwZgIO.b0Wc66b49/eptokdZgoKQS3fFXIrT6G', 'admin', '9999999999', 'ACTIVE', '2026-06-13 16:21:51.561227+00', '2026-08-08 08:58:13.613156+00', NULL, NULL, false);
INSERT INTO public.users VALUES (39, 'google_109537074713655542578', 'phamanh20102005@gmail.com', '$2a$10$EsXSRwJJ0mG.XvruQZGiquWhPn32gRpsXlxK3ynLxXf965Lhg0GvK', 'Hà Anh Phạm Trần', NULL, 'ACTIVE', '2026-07-29 07:29:53.460211+00', '2026-07-29 07:29:53.460211+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKCAIapaBX1rIYc4rEClSXgHW8B0Zk2Mw79XbMk6cXZn_G8aA=s96-c', true);
INSERT INTO public.users VALUES (40, 'google_100057924399681025941', 'nguyenhoangtrong.10052005@gmail.com', '$2a$10$2M6FpeGno17hom.fkE6wS.YNjmk2suJTbdOoJGkxf4jHg6ybTkk3K', 'Trọng Nguyễn', NULL, 'ACTIVE', '2026-07-29 09:08:31.183871+00', '2026-07-29 09:08:31.183871+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocK1kNIjZOLQ_6HD1hypuZP196l280RkPpb2A28CDFAbl3VtJw=s96-c', true);
INSERT INTO public.users VALUES (41, 'google_118237325536814392159', 'sangtq1403.05@gmail.com', '$2a$10$O6ReskgZx0.o6mq4cBmKXeEha6.LqK/hyGSekrDdPUr7r7DDC60fW', 'Sang Tran', NULL, 'ACTIVE', '2026-07-29 09:56:01.101528+00', '2026-07-29 09:56:01.101528+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocI19bqIhF3AI8ZEqCSIUhgzZ0Gn8GTVlTybjFJDSSRq5z9pTg=s96-c', true);
INSERT INTO public.users VALUES (42, 'google_115089247443135389902', 'sanglantran0@gmail.com', '$2a$10$O55ZiCuqzRt2k2sFmJtByeppa.B6nsenSUx80YZbbw018Pe964qje', 'Sang Tran Quoc', NULL, 'ACTIVE', '2026-07-29 15:29:21.607491+00', '2026-07-29 15:29:21.607491+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocIGMr6xfP1oI4UTg4uXAVMm6Jx5jRtjQFGJwvIKJhR6euUjCg=s96-c', true);
INSERT INTO public.users VALUES (43, 'google_100797409981797451476', 'ducktest87@gmail.com', '$2a$10$YlNR8cgjA9Im/yL3MeifAeb9.s71lDKmlNUUn1Vfi74MEmYwJZn0G', 'ducktest', NULL, 'ACTIVE', '2026-07-30 14:47:59.365854+00', '2026-07-30 14:47:59.365854+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocLdavAYYndVqQp9Ahdb3w_kXfnpbtf1EpRE1qecH3k_3lA3lA=s96-c', true);
INSERT INTO public.users VALUES (44, 'thanhtu3105', 'nvtdinh123@gmail.com', '$2a$10$GLyFO2f5xRIaT6RiRfWJTOp1wqj0.VYjlZIjT86LouY6NyOpxkKRO', 'Nguyen Thanh Tu', '0945212315', 'ACTIVE', '2026-07-31 04:01:07.830299+00', '2026-07-31 04:01:07.830299+00', NULL, 'https://www.gravatar.com/avatar/00000000000000000000000000000000?d=mp&f=y', true);
INSERT INTO public.users VALUES (45, 'google_108978411102534528247', 'annpde170426@fpt.edu.vn', '$2a$10$Ynr2SZRR5cfJd3IkElOQmubnRGxQVrDAltDcAvhoVemOgQByqnnF.', 'Nguyen Phuoc An (K17 DN)', NULL, 'ACTIVE', '2026-07-31 04:52:45.977634+00', '2026-07-31 04:52:45.977634+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocL3Ahp8hMhgFvpDjUX8MW46kviOuXr8RVocelFuErfahISr5o0=s96-c', true);
INSERT INTO public.users VALUES (46, 'google_102311815956261912492', 'hxhbang@gmail.com', '$2a$10$9oG/5RibGobpAAlakcIZhO3XU.tTim4ezLLEjIr14eYk03RGrI.Qe', 'Huy Nguyễn Xuân', NULL, 'ACTIVE', '2026-07-31 15:50:31.095293+00', '2026-07-31 15:50:31.095293+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocJXlonQQZnZS1r44PtPbutp5FEZMwzI2-yjOXLXRyV05oW5eQ=s96-c', true);
INSERT INTO public.users VALUES (47, 'google_112873872392568310369', 'phamnyny78@gmail.com', '$2a$10$lYlmV.dzIFdGKcCXCcGAS.EE5vKdu5ojioFV3jPVMw16fyGvdcs.u', 'Yrja Phma', NULL, 'ACTIVE', '2026-07-31 17:07:02.166201+00', '2026-07-31 17:07:02.166201+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocIMcf3K3E6iVblppYH4rPlFupz_pIOBtKbmXqH0uyJCkcmY8g=s96-c', true);
INSERT INTO public.users VALUES (48, 'google_114087969607174293690', 'duyphuongg2410@gmail.com', '$2a$10$wOus1m3NcBIbyFWDEFwseONYuZE5PVFCoS83gXspF2fUHRHCToSYa', 'Phương Nguyễn', NULL, 'ACTIVE', '2026-08-05 20:19:12.350269+00', '2026-08-05 20:19:12.350269+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKP-atdsgZzB-rP8GESDjW1zwJ_Gik54gMdi_YVE4HL0_bFY2A=s96-c', true);
INSERT INTO public.users VALUES (49, 'google_101126323937853257871', 'hothangtung0000@gmail.com', '$2a$10$9h6jAKpqecFtmOCN.FHeNO2gZUhXM.9n5GG2FkX9Ys88k1II/KgLu', 'Tùng Hồ', NULL, 'ACTIVE', '2026-08-12 12:39:29.708816+00', '2026-08-12 12:39:29.708816+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocIBD7yKZg2H0xANM6lSPP5w5K8unFlNieCRoJOB0VD6HIMaRA=s96-c', true);
INSERT INTO public.users VALUES (50, 'google_107455865882960177315', 'ngaololl77@gmail.com', '$2a$10$N08nVxbAoeJVJHr5ZMZfwuMACCfimi4HpYUYKG0/towkc38Btg6Y2', 'Ngáo Phạm', NULL, 'ACTIVE', '2026-08-13 07:53:09.600158+00', '2026-08-13 07:53:09.600158+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocL6doxKeMGFjLxxE77vV03mrH6rgTMuUe_mXRDOfzYKHaB__g=s96-c', true);
INSERT INTO public.users VALUES (51, 'google_105602443296912054879', 'hoanghuydo07@gmail.com', '$2a$10$V0GynYOYIhbDyhgPJiToQeJfHILUaYq8yr0lmGhoDUQ0RrFnv24ne', 'Đỗ Huy Hoàng', NULL, 'ACTIVE', '2026-08-14 03:23:10.819794+00', '2026-08-14 03:23:10.819794+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKa1_luRJ4EORAK02uV9xltW5yJQ0DDvQLjkwLfZTf_KE8yHr1a=s96-c', true);
INSERT INTO public.users VALUES (52, 'google_110342940038677424159', 'vanquangqn28@gmail.com', '$2a$10$zi7hWIGHIKamQ7nhmbNmKerFBJcnoZs7ZqJQIHVUh1CT3y70Ah9du', 'Văn Quang Nguyễn', NULL, 'ACTIVE', '2026-08-14 12:32:23.925337+00', '2026-08-14 12:32:23.925337+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocIdhSoHmSrtkhWKeAVNcshM65Og42-iJU3GkyVs1GM5piXrfPA=s96-c', true);
INSERT INTO public.users VALUES (53, 'google_112651017243884054873', 'vothanhtuan121010142005@gmail.com', '$2a$10$MHRu/S7HlBtdnGfverRRI.Z3Tk6BNPYfL1xLVUXXlloAuN0xmgPUK', 'thanh tuấn', NULL, 'ACTIVE', '2026-08-14 16:39:49.141193+00', '2026-08-14 16:39:49.141193+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocI829NETWYZ4JanZYUvVeSgzgyyvUbln0j822xiudBVzmgaRh8=s96-c', true);
INSERT INTO public.users VALUES (54, 'google_103533322615291759679', 'cun03206@gmail.com', '$2a$10$gTU.Wb46tyEUDf8rZ32fdupOiwdyrxfAYjgay2Jxd8drWMbAUunR6', 'Huy Mai Hoàng', NULL, 'ACTIVE', '2026-08-15 15:05:07.602421+00', '2026-08-15 15:05:07.602421+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKQKUXjgxPPsS-67UhgRyQWyhy6SH0AKYs4QuwGnJf8fi1kVw=s96-c', true);
INSERT INTO public.users VALUES (55, 'google_108743627663803053409', 'ngolananh25021994@gmail.com', '$2a$10$kPGgR5mizIeQEOHh04cNsORjqE0NmVzgbFQG9E1xkVjYXCBPCKsOm', 'Ngô Lan Anh', NULL, 'ACTIVE', '2026-08-16 02:30:45.676256+00', '2026-08-16 02:30:45.676256+00', NULL, 'https://lh3.googleusercontent.com/a/ACg8ocKkcnzEgRPj6WW2nv05S16eNVmJH76LilwFojs5aS7TJcLe6A=s96-c', true);


--
-- TOC entry 4347 (class 0 OID 17051)
-- Dependencies: 295
-- Data for Name: wallet_transactions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.wallet_transactions VALUES (10, 9, 50000.00, 'DEPOSIT', 'SUCCESS', 17, 'Nạp tiền thật qua PayOS', '2026-07-26 15:04:39.673161+00', '2026-07-26 15:04:39.673167+00', NULL);
INSERT INTO public.wallet_transactions VALUES (11, 20, 50000.00, 'DEPOSIT', 'SUCCESS', 18, 'Nạp tiền thật qua PayOS', '2026-07-26 15:06:26.759034+00', '2026-07-26 15:06:26.75904+00', NULL);
INSERT INTO public.wallet_transactions VALUES (12, 9, 20000.00, 'DEPOSIT', 'SUCCESS', 22, 'Nạp tiền thật qua PayOS', '2026-08-03 04:16:35.678031+00', '2026-08-03 04:16:35.678042+00', NULL);


--
-- TOC entry 4349 (class 0 OID 17060)
-- Dependencies: 297
-- Data for Name: wallets; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.wallets VALUES (3, 4, 0.00, 'ACTIVE', '2026-06-13 16:31:04.511685+00', '2026-06-13 16:31:04.511699+00');
INSERT INTO public.wallets VALUES (10, 15, 0.00, 'ACTIVE', '2026-06-24 05:03:09.888263+00', '2026-06-24 05:03:09.888271+00');
INSERT INTO public.wallets VALUES (11, 16, 0.00, 'ACTIVE', '2026-07-24 18:00:15.98256+00', '2026-07-24 18:00:15.982566+00');
INSERT INTO public.wallets VALUES (12, 17, 0.00, 'ACTIVE', '2026-07-24 18:01:00.372721+00', '2026-07-24 18:01:00.372729+00');
INSERT INTO public.wallets VALUES (13, 18, 0.00, 'ACTIVE', '2026-07-24 18:01:47.881187+00', '2026-07-24 18:01:47.88119+00');
INSERT INTO public.wallets VALUES (14, 19, 0.00, 'ACTIVE', '2026-07-24 19:34:55.927223+00', '2026-07-24 19:34:55.927228+00');
INSERT INTO public.wallets VALUES (15, 20, 0.00, 'ACTIVE', '2026-07-24 20:33:18.746938+00', '2026-07-24 20:33:18.746949+00');
INSERT INTO public.wallets VALUES (16, 21, 0.00, 'ACTIVE', '2026-07-25 02:03:48.043203+00', '2026-07-25 02:03:48.043211+00');
INSERT INTO public.wallets VALUES (17, 22, 0.00, 'ACTIVE', '2026-07-25 09:13:11.356007+00', '2026-07-25 09:13:11.356011+00');
INSERT INTO public.wallets VALUES (18, 23, 0.00, 'ACTIVE', '2026-07-25 14:11:49.02496+00', '2026-07-25 14:11:49.024963+00');
INSERT INTO public.wallets VALUES (19, 24, 0.00, 'ACTIVE', '2026-07-26 14:07:06.549331+00', '2026-07-26 14:07:06.549337+00');
INSERT INTO public.wallets VALUES (20, 25, 50000.00, 'ACTIVE', '2026-07-26 15:05:40.85924+00', '2026-07-26 15:06:26.755833+00');
INSERT INTO public.wallets VALUES (21, 26, 0.00, 'ACTIVE', '2026-07-28 07:10:51.170153+00', '2026-07-28 07:10:51.170161+00');
INSERT INTO public.wallets VALUES (22, 27, 0.00, 'ACTIVE', '2026-07-28 08:05:45.643523+00', '2026-07-28 08:05:45.643529+00');
INSERT INTO public.wallets VALUES (23, 28, 0.00, 'ACTIVE', '2026-07-28 17:12:33.402857+00', '2026-07-28 17:12:33.402866+00');
INSERT INTO public.wallets VALUES (24, 29, 0.00, 'ACTIVE', '2026-07-29 03:54:40.193768+00', '2026-07-29 03:54:40.193778+00');
INSERT INTO public.wallets VALUES (25, 30, 0.00, 'ACTIVE', '2026-07-29 04:12:05.945819+00', '2026-07-29 04:12:05.945825+00');
INSERT INTO public.wallets VALUES (26, 31, 0.00, 'ACTIVE', '2026-07-29 04:19:27.331865+00', '2026-07-29 04:19:27.331886+00');
INSERT INTO public.wallets VALUES (27, 32, 0.00, 'ACTIVE', '2026-07-29 04:21:25.504802+00', '2026-07-29 04:21:25.504805+00');
INSERT INTO public.wallets VALUES (28, 33, 0.00, 'ACTIVE', '2026-07-29 04:28:18.014136+00', '2026-07-29 04:28:18.014139+00');
INSERT INTO public.wallets VALUES (29, 34, 0.00, 'ACTIVE', '2026-07-29 04:41:58.19742+00', '2026-07-29 04:41:58.197424+00');
INSERT INTO public.wallets VALUES (30, 35, 0.00, 'ACTIVE', '2026-07-29 05:18:04.224958+00', '2026-07-29 05:18:04.224961+00');
INSERT INTO public.wallets VALUES (31, 36, 0.00, 'ACTIVE', '2026-07-29 06:45:21.465486+00', '2026-07-29 06:45:21.465505+00');
INSERT INTO public.wallets VALUES (32, 37, 0.00, 'ACTIVE', '2026-07-29 06:50:18.384545+00', '2026-07-29 06:50:18.384588+00');
INSERT INTO public.wallets VALUES (33, 38, 0.00, 'ACTIVE', '2026-07-29 07:08:59.702036+00', '2026-07-29 07:08:59.702041+00');
INSERT INTO public.wallets VALUES (34, 39, 0.00, 'ACTIVE', '2026-07-29 07:29:53.466637+00', '2026-07-29 07:29:53.466642+00');
INSERT INTO public.wallets VALUES (35, 40, 0.00, 'ACTIVE', '2026-07-29 09:08:31.192342+00', '2026-07-29 09:08:31.19235+00');
INSERT INTO public.wallets VALUES (36, 41, 0.00, 'ACTIVE', '2026-07-29 09:56:01.111041+00', '2026-07-29 09:56:01.111046+00');
INSERT INTO public.wallets VALUES (37, 42, 0.00, 'ACTIVE', '2026-07-29 15:29:21.617535+00', '2026-07-29 15:29:21.61754+00');
INSERT INTO public.wallets VALUES (38, 43, 0.00, 'ACTIVE', '2026-07-30 14:47:59.380689+00', '2026-07-30 14:47:59.380695+00');
INSERT INTO public.wallets VALUES (39, 44, 0.00, 'ACTIVE', '2026-07-31 04:01:07.924851+00', '2026-07-31 04:01:07.924858+00');
INSERT INTO public.wallets VALUES (40, 45, 0.00, 'ACTIVE', '2026-07-31 04:52:45.988327+00', '2026-07-31 04:52:45.988332+00');
INSERT INTO public.wallets VALUES (41, 46, 0.00, 'ACTIVE', '2026-07-31 15:50:31.110549+00', '2026-07-31 15:50:31.110555+00');
INSERT INTO public.wallets VALUES (42, 47, 0.00, 'ACTIVE', '2026-07-31 17:07:02.171737+00', '2026-07-31 17:07:02.171741+00');
INSERT INTO public.wallets VALUES (9, 14, 70000.00, 'ACTIVE', '2026-06-24 05:02:46.344396+00', '2026-08-03 04:16:35.661739+00');
INSERT INTO public.wallets VALUES (43, 48, 0.00, 'ACTIVE', '2026-08-05 20:19:12.382365+00', '2026-08-05 20:19:12.38237+00');
INSERT INTO public.wallets VALUES (44, 49, 0.00, 'ACTIVE', '2026-08-12 12:39:29.751719+00', '2026-08-12 12:39:29.751723+00');
INSERT INTO public.wallets VALUES (45, 50, 0.00, 'ACTIVE', '2026-08-13 07:53:09.617547+00', '2026-08-13 07:53:09.617551+00');
INSERT INTO public.wallets VALUES (46, 51, 0.00, 'ACTIVE', '2026-08-14 03:23:10.850918+00', '2026-08-14 03:23:10.850922+00');
INSERT INTO public.wallets VALUES (47, 52, 0.00, 'ACTIVE', '2026-08-14 12:32:23.944147+00', '2026-08-14 12:32:23.944152+00');
INSERT INTO public.wallets VALUES (48, 53, 0.00, 'ACTIVE', '2026-08-14 16:39:49.163481+00', '2026-08-14 16:39:49.163487+00');
INSERT INTO public.wallets VALUES (49, 54, 0.00, 'ACTIVE', '2026-08-15 15:05:07.649055+00', '2026-08-15 15:05:07.64906+00');
INSERT INTO public.wallets VALUES (50, 55, 0.00, 'ACTIVE', '2026-08-16 02:30:45.689666+00', '2026-08-16 02:30:45.68967+00');


--
-- TOC entry 4400 (class 0 OID 0)
-- Dependencies: 215
-- Name: cart_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.cart_items_id_seq', 6, true);


--
-- TOC entry 4401 (class 0 OID 0)
-- Dependencies: 217
-- Name: carts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.carts_id_seq', 48, true);


--
-- TOC entry 4402 (class 0 OID 0)
-- Dependencies: 219
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categories_id_seq', 10, true);


--
-- TOC entry 4403 (class 0 OID 0)
-- Dependencies: 221
-- Name: chapters_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.chapters_id_seq', 50, true);


--
-- TOC entry 4404 (class 0 OID 0)
-- Dependencies: 223
-- Name: completed_lessons_count_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.completed_lessons_count_id_seq', 3, true);


--
-- TOC entry 4405 (class 0 OID 0)
-- Dependencies: 225
-- Name: contest_participants_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.contest_participants_id_seq', 22, true);


--
-- TOC entry 4406 (class 0 OID 0)
-- Dependencies: 227
-- Name: contest_problem_attempts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.contest_problem_attempts_id_seq', 69, true);


--
-- TOC entry 4407 (class 0 OID 0)
-- Dependencies: 229
-- Name: contest_problems_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.contest_problems_id_seq', 45, true);


--
-- TOC entry 4408 (class 0 OID 0)
-- Dependencies: 231
-- Name: contest_rankings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.contest_rankings_id_seq', 20, true);


--
-- TOC entry 4409 (class 0 OID 0)
-- Dependencies: 233
-- Name: contests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.contests_id_seq', 24, true);


--
-- TOC entry 4410 (class 0 OID 0)
-- Dependencies: 236
-- Name: course_reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.course_reviews_id_seq', 1, false);


--
-- TOC entry 4411 (class 0 OID 0)
-- Dependencies: 238
-- Name: courses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.courses_id_seq', 10, true);


--
-- TOC entry 4412 (class 0 OID 0)
-- Dependencies: 301
-- Name: email_delivery_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.email_delivery_logs_id_seq', 114, true);


--
-- TOC entry 4413 (class 0 OID 0)
-- Dependencies: 240
-- Name: enrollments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.enrollments_id_seq', 4, true);


--
-- TOC entry 4414 (class 0 OID 0)
-- Dependencies: 299
-- Name: failed_email_queues_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.failed_email_queues_id_seq', 1, false);


--
-- TOC entry 4415 (class 0 OID 0)
-- Dependencies: 242
-- Name: invalidated_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.invalidated_tokens_id_seq', 578, true);


--
-- TOC entry 4416 (class 0 OID 0)
-- Dependencies: 244
-- Name: lesson_comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lesson_comments_id_seq', 8, true);


--
-- TOC entry 4417 (class 0 OID 0)
-- Dependencies: 246
-- Name: lesson_problems_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lesson_problems_id_seq', 4, true);


--
-- TOC entry 4418 (class 0 OID 0)
-- Dependencies: 248
-- Name: lesson_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lesson_progress_id_seq', 26, true);


--
-- TOC entry 4419 (class 0 OID 0)
-- Dependencies: 250
-- Name: lessons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lessons_id_seq', 150, true);


--
-- TOC entry 4420 (class 0 OID 0)
-- Dependencies: 252
-- Name: online_judge_problems_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.online_judge_problems_id_seq', 34, true);


--
-- TOC entry 4421 (class 0 OID 0)
-- Dependencies: 254
-- Name: online_judge_submission_details_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.online_judge_submission_details_id_seq', 13265, true);


--
-- TOC entry 4422 (class 0 OID 0)
-- Dependencies: 256
-- Name: online_judge_submissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.online_judge_submissions_id_seq', 542, true);


--
-- TOC entry 4423 (class 0 OID 0)
-- Dependencies: 258
-- Name: order_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.order_items_id_seq', 1, true);


--
-- TOC entry 4424 (class 0 OID 0)
-- Dependencies: 260
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, true);


--
-- TOC entry 4425 (class 0 OID 0)
-- Dependencies: 262
-- Name: payment_transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.payment_transactions_id_seq', 24, true);


--
-- TOC entry 4426 (class 0 OID 0)
-- Dependencies: 264
-- Name: permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.permissions_id_seq', 83, true);


--
-- TOC entry 4427 (class 0 OID 0)
-- Dependencies: 266
-- Name: problem_tag_mappings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.problem_tag_mappings_id_seq', 52, true);


--
-- TOC entry 4428 (class 0 OID 0)
-- Dependencies: 268
-- Name: problem_tags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.problem_tags_id_seq', 17, true);


--
-- TOC entry 4429 (class 0 OID 0)
-- Dependencies: 270
-- Name: problem_testcases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.problem_testcases_id_seq', 591, true);


--
-- TOC entry 4430 (class 0 OID 0)
-- Dependencies: 272
-- Name: quiz_attempt_answers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.quiz_attempt_answers_id_seq', 1, false);


--
-- TOC entry 4431 (class 0 OID 0)
-- Dependencies: 274
-- Name: quiz_attempts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.quiz_attempts_id_seq', 1, false);


--
-- TOC entry 4432 (class 0 OID 0)
-- Dependencies: 276
-- Name: quiz_options_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.quiz_options_id_seq', 80, true);


--
-- TOC entry 4433 (class 0 OID 0)
-- Dependencies: 278
-- Name: quiz_questions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.quiz_questions_id_seq', 20, true);


--
-- TOC entry 4434 (class 0 OID 0)
-- Dependencies: 280
-- Name: quizzes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.quizzes_id_seq', 2, true);


--
-- TOC entry 4435 (class 0 OID 0)
-- Dependencies: 282
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.refresh_tokens_id_seq', 1, false);


--
-- TOC entry 4436 (class 0 OID 0)
-- Dependencies: 285
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_seq', 3, true);


--
-- TOC entry 4437 (class 0 OID 0)
-- Dependencies: 287
-- Name: teacher_course_assignments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.teacher_course_assignments_id_seq', 10, true);


--
-- TOC entry 4438 (class 0 OID 0)
-- Dependencies: 289
-- Name: teachers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.teachers_id_seq', 4, true);


--
-- TOC entry 4439 (class 0 OID 0)
-- Dependencies: 291
-- Name: user_oauth_accounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.user_oauth_accounts_id_seq', 40, true);


--
-- TOC entry 4440 (class 0 OID 0)
-- Dependencies: 294
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 55, true);


--
-- TOC entry 4441 (class 0 OID 0)
-- Dependencies: 296
-- Name: wallet_transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.wallet_transactions_id_seq', 12, true);


--
-- TOC entry 4442 (class 0 OID 0)
-- Dependencies: 298
-- Name: wallets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.wallets_id_seq', 50, true);


--
-- TOC entry 3828 (class 2606 OID 17108)
-- Name: cart_items cart_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT cart_items_pkey PRIMARY KEY (id);


--
-- TOC entry 3834 (class 2606 OID 17110)
-- Name: carts carts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT carts_pkey PRIMARY KEY (id);


--
-- TOC entry 3838 (class 2606 OID 17112)
-- Name: categories categories_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_key UNIQUE (name);


--
-- TOC entry 3840 (class 2606 OID 17114)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 3842 (class 2606 OID 17116)
-- Name: categories categories_slug_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_slug_key UNIQUE (slug);


--
-- TOC entry 3844 (class 2606 OID 17118)
-- Name: chapters chapters_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT chapters_pkey PRIMARY KEY (id);


--
-- TOC entry 3849 (class 2606 OID 17120)
-- Name: completed_lessons_count completed_lessons_count_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.completed_lessons_count
    ADD CONSTRAINT completed_lessons_count_pkey PRIMARY KEY (id);


--
-- TOC entry 3853 (class 2606 OID 17122)
-- Name: contest_participants contest_participants_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_participants
    ADD CONSTRAINT contest_participants_pkey PRIMARY KEY (id);


--
-- TOC entry 3858 (class 2606 OID 17124)
-- Name: contest_problem_attempts contest_problem_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problem_attempts
    ADD CONSTRAINT contest_problem_attempts_pkey PRIMARY KEY (id);


--
-- TOC entry 3863 (class 2606 OID 17126)
-- Name: contest_problems contest_problems_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problems
    ADD CONSTRAINT contest_problems_pkey PRIMARY KEY (id);


--
-- TOC entry 3870 (class 2606 OID 17128)
-- Name: contest_rankings contest_rankings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_rankings
    ADD CONSTRAINT contest_rankings_pkey PRIMARY KEY (id);


--
-- TOC entry 3875 (class 2606 OID 17130)
-- Name: contests contests_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contests
    ADD CONSTRAINT contests_pkey PRIMARY KEY (id);


--
-- TOC entry 3879 (class 2606 OID 17132)
-- Name: course_category_mappings course_category_mappings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course_category_mappings
    ADD CONSTRAINT course_category_mappings_pkey PRIMARY KEY (course_id, category_id);


--
-- TOC entry 3882 (class 2606 OID 17134)
-- Name: course_reviews course_reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course_reviews
    ADD CONSTRAINT course_reviews_pkey PRIMARY KEY (id);


--
-- TOC entry 3887 (class 2606 OID 17136)
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (id);


--
-- TOC entry 4037 (class 2606 OID 17727)
-- Name: email_delivery_logs email_delivery_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_delivery_logs
    ADD CONSTRAINT email_delivery_logs_pkey PRIMARY KEY (id);


--
-- TOC entry 3892 (class 2606 OID 17138)
-- Name: enrollments enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_pkey PRIMARY KEY (id);


--
-- TOC entry 4034 (class 2606 OID 17716)
-- Name: failed_email_queues failed_email_queues_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.failed_email_queues
    ADD CONSTRAINT failed_email_queues_pkey PRIMARY KEY (id);


--
-- TOC entry 3898 (class 2606 OID 17140)
-- Name: invalidated_tokens invalidated_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.invalidated_tokens
    ADD CONSTRAINT invalidated_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 3900 (class 2606 OID 17142)
-- Name: invalidated_tokens invalidated_tokens_token_jti_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.invalidated_tokens
    ADD CONSTRAINT invalidated_tokens_token_jti_key UNIQUE (token_jti);


--
-- TOC entry 3905 (class 2606 OID 17144)
-- Name: lesson_comments lesson_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_comments
    ADD CONSTRAINT lesson_comments_pkey PRIMARY KEY (id);


--
-- TOC entry 3907 (class 2606 OID 17146)
-- Name: lesson_problems lesson_problems_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_problems
    ADD CONSTRAINT lesson_problems_pkey PRIMARY KEY (id);


--
-- TOC entry 3915 (class 2606 OID 17148)
-- Name: lesson_progress lesson_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT lesson_progress_pkey PRIMARY KEY (id);


--
-- TOC entry 3920 (class 2606 OID 17150)
-- Name: lessons lessons_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lessons
    ADD CONSTRAINT lessons_pkey PRIMARY KEY (id);


--
-- TOC entry 3926 (class 2606 OID 17152)
-- Name: online_judge_problems online_judge_problems_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_problems
    ADD CONSTRAINT online_judge_problems_pkey PRIMARY KEY (id);


--
-- TOC entry 3929 (class 2606 OID 17154)
-- Name: online_judge_submission_details online_judge_submission_details_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submission_details
    ADD CONSTRAINT online_judge_submission_details_pkey PRIMARY KEY (id);


--
-- TOC entry 3939 (class 2606 OID 17156)
-- Name: online_judge_submissions online_judge_submissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submissions
    ADD CONSTRAINT online_judge_submissions_pkey PRIMARY KEY (id);


--
-- TOC entry 3943 (class 2606 OID 17158)
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- TOC entry 3947 (class 2606 OID 17160)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 3951 (class 2606 OID 17162)
-- Name: payment_transactions payment_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payment_transactions
    ADD CONSTRAINT payment_transactions_pkey PRIMARY KEY (id);


--
-- TOC entry 3953 (class 2606 OID 17164)
-- Name: payment_transactions payment_transactions_transaction_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payment_transactions
    ADD CONSTRAINT payment_transactions_transaction_code_key UNIQUE (transaction_code);


--
-- TOC entry 3955 (class 2606 OID 17166)
-- Name: permissions permissions_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_name_key UNIQUE (name);


--
-- TOC entry 3957 (class 2606 OID 17168)
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- TOC entry 3960 (class 2606 OID 17170)
-- Name: problem_tag_mappings problem_tag_mappings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_tag_mappings
    ADD CONSTRAINT problem_tag_mappings_pkey PRIMARY KEY (id);


--
-- TOC entry 3964 (class 2606 OID 17172)
-- Name: problem_tags problem_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_tags
    ADD CONSTRAINT problem_tags_pkey PRIMARY KEY (id);


--
-- TOC entry 3966 (class 2606 OID 17174)
-- Name: problem_tags problem_tags_slug_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_tags
    ADD CONSTRAINT problem_tags_slug_key UNIQUE (slug);


--
-- TOC entry 3969 (class 2606 OID 17176)
-- Name: problem_testcases problem_testcases_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_testcases
    ADD CONSTRAINT problem_testcases_pkey PRIMARY KEY (id);


--
-- TOC entry 3971 (class 2606 OID 17178)
-- Name: problem_testcases problem_testcases_token_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_testcases
    ADD CONSTRAINT problem_testcases_token_key UNIQUE (token);


--
-- TOC entry 3975 (class 2606 OID 17180)
-- Name: quiz_attempt_answers quiz_attempt_answers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempt_answers
    ADD CONSTRAINT quiz_attempt_answers_pkey PRIMARY KEY (id);


--
-- TOC entry 3981 (class 2606 OID 17182)
-- Name: quiz_attempts quiz_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempts
    ADD CONSTRAINT quiz_attempts_pkey PRIMARY KEY (id);


--
-- TOC entry 3984 (class 2606 OID 17184)
-- Name: quiz_options quiz_options_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_options
    ADD CONSTRAINT quiz_options_pkey PRIMARY KEY (id);


--
-- TOC entry 3987 (class 2606 OID 17186)
-- Name: quiz_questions quiz_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_questions
    ADD CONSTRAINT quiz_questions_pkey PRIMARY KEY (id);


--
-- TOC entry 3991 (class 2606 OID 17188)
-- Name: quizzes quizzes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quizzes
    ADD CONSTRAINT quizzes_pkey PRIMARY KEY (id);


--
-- TOC entry 3996 (class 2606 OID 17190)
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 3998 (class 2606 OID 17192)
-- Name: refresh_tokens refresh_tokens_token_hash_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_hash_key UNIQUE (token_hash);


--
-- TOC entry 4000 (class 2606 OID 17194)
-- Name: role_permissions role_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_pkey PRIMARY KEY (role_id, permission_id);


--
-- TOC entry 4002 (class 2606 OID 17196)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 4004 (class 2606 OID 17198)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4008 (class 2606 OID 17200)
-- Name: teacher_course_assignments teacher_course_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_course_assignments
    ADD CONSTRAINT teacher_course_assignments_pkey PRIMARY KEY (id);


--
-- TOC entry 4012 (class 2606 OID 17202)
-- Name: teachers teachers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT teachers_pkey PRIMARY KEY (id);


--
-- TOC entry 4014 (class 2606 OID 17204)
-- Name: teachers teachers_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT teachers_user_id_key UNIQUE (user_id);


--
-- TOC entry 3909 (class 2606 OID 17206)
-- Name: lesson_problems uk9iby3fg6g42d6i8bflvlaxkm1; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_problems
    ADD CONSTRAINT uk9iby3fg6g42d6i8bflvlaxkm1 UNIQUE (lesson_id, problem_id);


--
-- TOC entry 3830 (class 2606 OID 17208)
-- Name: cart_items uks9a8ke6fclgt3xcucg98psj7n; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT uks9a8ke6fclgt3xcucg98psj7n UNIQUE (cart_id, course_id);


--
-- TOC entry 3977 (class 2606 OID 17210)
-- Name: quiz_attempt_answers unique_attempt_question; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempt_answers
    ADD CONSTRAINT unique_attempt_question UNIQUE (attempt_id, question_id);


--
-- TOC entry 3832 (class 2606 OID 17212)
-- Name: cart_items uq_cart_items_cart_course; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT uq_cart_items_cart_course UNIQUE (cart_id, course_id);


--
-- TOC entry 3836 (class 2606 OID 17214)
-- Name: carts uq_carts_user; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT uq_carts_user UNIQUE (user_id);


--
-- TOC entry 3847 (class 2606 OID 17216)
-- Name: chapters uq_chapters_course_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT uq_chapters_course_order UNIQUE (course_id, order_index);


--
-- TOC entry 3851 (class 2606 OID 17218)
-- Name: completed_lessons_count uq_completed_lessons_count_user_course; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.completed_lessons_count
    ADD CONSTRAINT uq_completed_lessons_count_user_course UNIQUE (user_id, course_id);


--
-- TOC entry 3856 (class 2606 OID 17220)
-- Name: contest_participants uq_contest_participants_contest_user; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_participants
    ADD CONSTRAINT uq_contest_participants_contest_user UNIQUE (contest_id, user_id);


--
-- TOC entry 3861 (class 2606 OID 17222)
-- Name: contest_problem_attempts uq_contest_problem_attempts; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problem_attempts
    ADD CONSTRAINT uq_contest_problem_attempts UNIQUE (contest_id, user_id, problem_id);


--
-- TOC entry 3866 (class 2606 OID 17224)
-- Name: contest_problems uq_contest_problems_contest_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problems
    ADD CONSTRAINT uq_contest_problems_contest_order UNIQUE (contest_id, order_index);


--
-- TOC entry 3868 (class 2606 OID 17226)
-- Name: contest_problems uq_contest_problems_contest_problem; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problems
    ADD CONSTRAINT uq_contest_problems_contest_problem UNIQUE (contest_id, problem_id);


--
-- TOC entry 3873 (class 2606 OID 17228)
-- Name: contest_rankings uq_contest_rankings_contest_user; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_rankings
    ADD CONSTRAINT uq_contest_rankings_contest_user UNIQUE (contest_id, user_id);


--
-- TOC entry 3885 (class 2606 OID 17230)
-- Name: course_reviews uq_course_reviews_course_user; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course_reviews
    ADD CONSTRAINT uq_course_reviews_course_user UNIQUE (course_id, user_id);


--
-- TOC entry 3895 (class 2606 OID 17232)
-- Name: enrollments uq_enrollments_user_course; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT uq_enrollments_user_course UNIQUE (user_id, course_id);


--
-- TOC entry 3911 (class 2606 OID 17234)
-- Name: lesson_problems uq_lesson_problem; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_problems
    ADD CONSTRAINT uq_lesson_problem UNIQUE (lesson_id, problem_id);


--
-- TOC entry 3917 (class 2606 OID 17236)
-- Name: lesson_progress uq_lesson_progress_user_lesson; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT uq_lesson_progress_user_lesson UNIQUE (user_id, lesson_id);


--
-- TOC entry 3922 (class 2606 OID 17238)
-- Name: lessons uq_lessons_chapter_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lessons
    ADD CONSTRAINT uq_lessons_chapter_order UNIQUE (chapter_id, order_index);


--
-- TOC entry 3962 (class 2606 OID 17240)
-- Name: problem_tag_mappings uq_problem_tag_mappings_problem_tag; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_tag_mappings
    ADD CONSTRAINT uq_problem_tag_mappings_problem_tag UNIQUE (problem_id, tag_id);


--
-- TOC entry 3973 (class 2606 OID 17242)
-- Name: problem_testcases uq_problem_testcases_problem_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_testcases
    ADD CONSTRAINT uq_problem_testcases_problem_order UNIQUE (problem_id, order_index);


--
-- TOC entry 3989 (class 2606 OID 17244)
-- Name: quiz_questions uq_quiz_questions_quiz_order; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_questions
    ADD CONSTRAINT uq_quiz_questions_quiz_order UNIQUE (quiz_id, order_index) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 4010 (class 2606 OID 17247)
-- Name: teacher_course_assignments uq_teacher_course_assignments_teacher_course; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_course_assignments
    ADD CONSTRAINT uq_teacher_course_assignments_teacher_course UNIQUE (teacher_id, course_id);


--
-- TOC entry 4016 (class 2606 OID 17249)
-- Name: user_oauth_accounts user_oauth_accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_oauth_accounts
    ADD CONSTRAINT user_oauth_accounts_pkey PRIMARY KEY (id);


--
-- TOC entry 4018 (class 2606 OID 17251)
-- Name: user_roles user_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (user_id, role_id);


--
-- TOC entry 4020 (class 2606 OID 17253)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4022 (class 2606 OID 17255)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4024 (class 2606 OID 17257)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 4028 (class 2606 OID 17259)
-- Name: wallet_transactions wallet_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wallet_transactions
    ADD CONSTRAINT wallet_transactions_pkey PRIMARY KEY (id);


--
-- TOC entry 4030 (class 2606 OID 17261)
-- Name: wallets wallets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wallets
    ADD CONSTRAINT wallets_pkey PRIMARY KEY (id);


--
-- TOC entry 4032 (class 2606 OID 17263)
-- Name: wallets wallets_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wallets
    ADD CONSTRAINT wallets_user_id_key UNIQUE (user_id);


--
-- TOC entry 3845 (class 1259 OID 17264)
-- Name: idx_chapters_course_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_chapters_course_id ON public.chapters USING btree (course_id);


--
-- TOC entry 3854 (class 1259 OID 17265)
-- Name: idx_contest_participants_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_contest_participants_user_id ON public.contest_participants USING btree (user_id);


--
-- TOC entry 3859 (class 1259 OID 17266)
-- Name: idx_contest_problem_attempts_lookup; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_contest_problem_attempts_lookup ON public.contest_problem_attempts USING btree (contest_id, user_id);


--
-- TOC entry 3864 (class 1259 OID 17267)
-- Name: idx_contest_problems_problem_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_contest_problems_problem_id ON public.contest_problems USING btree (problem_id);


--
-- TOC entry 3871 (class 1259 OID 17268)
-- Name: idx_contest_rankings_contest; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_contest_rankings_contest ON public.contest_rankings USING btree (contest_id);


--
-- TOC entry 3876 (class 1259 OID 17269)
-- Name: idx_contests_created_by_teacher_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_contests_created_by_teacher_id ON public.contests USING btree (created_by_teacher_id);


--
-- TOC entry 3877 (class 1259 OID 17270)
-- Name: idx_contests_status_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_contests_status_time ON public.contests USING btree (status, start_time, end_time);


--
-- TOC entry 3880 (class 1259 OID 17271)
-- Name: idx_course_category_mapping_category_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_course_category_mapping_category_id ON public.course_category_mappings USING btree (category_id);


--
-- TOC entry 3883 (class 1259 OID 17272)
-- Name: idx_course_reviews_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_course_reviews_user_id ON public.course_reviews USING btree (user_id);


--
-- TOC entry 3888 (class 1259 OID 17273)
-- Name: idx_courses_average_rating; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_courses_average_rating ON public.courses USING btree (average_rating DESC);


--
-- TOC entry 3889 (class 1259 OID 17274)
-- Name: idx_courses_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_courses_status ON public.courses USING btree (status);


--
-- TOC entry 3890 (class 1259 OID 17275)
-- Name: idx_courses_total_enrolled; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_courses_total_enrolled ON public.courses USING btree (total_enrolled DESC);


--
-- TOC entry 4038 (class 1259 OID 17728)
-- Name: idx_email_delivery_logs_email; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_email_delivery_logs_email ON public.email_delivery_logs USING btree (email);


--
-- TOC entry 3893 (class 1259 OID 17276)
-- Name: idx_enrollments_course_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_enrollments_course_id ON public.enrollments USING btree (course_id);


--
-- TOC entry 4035 (class 1259 OID 17717)
-- Name: idx_failed_email_queues_status_retry; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_failed_email_queues_status_retry ON public.failed_email_queues USING btree (status, retry_count);


--
-- TOC entry 3896 (class 1259 OID 17277)
-- Name: idx_invalidated_tokens_expiry_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_invalidated_tokens_expiry_time ON public.invalidated_tokens USING btree (expiry_time);


--
-- TOC entry 3901 (class 1259 OID 17278)
-- Name: idx_lesson_comments_lesson_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lesson_comments_lesson_id ON public.lesson_comments USING btree (lesson_id);


--
-- TOC entry 3902 (class 1259 OID 17279)
-- Name: idx_lesson_comments_lesson_parent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lesson_comments_lesson_parent ON public.lesson_comments USING btree (lesson_id, parent_comment_id);


--
-- TOC entry 3903 (class 1259 OID 17280)
-- Name: idx_lesson_comments_parent_comment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lesson_comments_parent_comment_id ON public.lesson_comments USING btree (parent_comment_id);


--
-- TOC entry 3912 (class 1259 OID 17281)
-- Name: idx_lesson_progress_course_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lesson_progress_course_id ON public.lesson_progress USING btree (course_id);


--
-- TOC entry 3913 (class 1259 OID 17282)
-- Name: idx_lesson_progress_user_course; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lesson_progress_user_course ON public.lesson_progress USING btree (user_id, course_id);


--
-- TOC entry 3918 (class 1259 OID 17283)
-- Name: idx_lessons_chapter_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lessons_chapter_id ON public.lessons USING btree (chapter_id);


--
-- TOC entry 3923 (class 1259 OID 17284)
-- Name: idx_online_judge_problems_created_by_teacher_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_judge_problems_created_by_teacher_id ON public.online_judge_problems USING btree (created_by_teacher_id);


--
-- TOC entry 3924 (class 1259 OID 17285)
-- Name: idx_online_judge_problems_scope_difficulty; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_judge_problems_scope_difficulty ON public.online_judge_problems USING btree (problem_scope, difficulty);


--
-- TOC entry 3931 (class 1259 OID 17286)
-- Name: idx_online_judge_submissions_contest_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_judge_submissions_contest_id ON public.online_judge_submissions USING btree (contest_id);


--
-- TOC entry 3932 (class 1259 OID 17287)
-- Name: idx_online_judge_submissions_contest_user_problem; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_judge_submissions_contest_user_problem ON public.online_judge_submissions USING btree (contest_id, user_id, problem_id);


--
-- TOC entry 3933 (class 1259 OID 17288)
-- Name: idx_online_judge_submissions_lesson_user_problem; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_judge_submissions_lesson_user_problem ON public.online_judge_submissions USING btree (lesson_id, user_id, problem_id);


--
-- TOC entry 3934 (class 1259 OID 17289)
-- Name: idx_online_judge_submissions_problem_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_judge_submissions_problem_id ON public.online_judge_submissions USING btree (problem_id);


--
-- TOC entry 3935 (class 1259 OID 17290)
-- Name: idx_online_judge_submissions_submitted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_judge_submissions_submitted_at ON public.online_judge_submissions USING btree (submitted_at);


--
-- TOC entry 3936 (class 1259 OID 17291)
-- Name: idx_online_judge_submissions_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_judge_submissions_user_id ON public.online_judge_submissions USING btree (user_id);


--
-- TOC entry 3940 (class 1259 OID 17292)
-- Name: idx_order_items_course_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_order_items_course_id ON public.order_items USING btree (course_id);


--
-- TOC entry 3941 (class 1259 OID 17293)
-- Name: idx_order_items_order_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_order_items_order_id ON public.order_items USING btree (order_id);


--
-- TOC entry 3944 (class 1259 OID 17294)
-- Name: idx_orders_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_orders_status ON public.orders USING btree (status);


--
-- TOC entry 3945 (class 1259 OID 17295)
-- Name: idx_orders_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_orders_user_id ON public.orders USING btree (user_id);


--
-- TOC entry 3948 (class 1259 OID 17296)
-- Name: idx_payment_tx_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payment_tx_code ON public.payment_transactions USING btree (transaction_code);


--
-- TOC entry 3949 (class 1259 OID 17297)
-- Name: idx_payment_tx_wallet_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payment_tx_wallet_id ON public.payment_transactions USING btree (wallet_id);


--
-- TOC entry 3958 (class 1259 OID 17298)
-- Name: idx_problem_tag_mappings_tag_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_problem_tag_mappings_tag_id ON public.problem_tag_mappings USING btree (tag_id);


--
-- TOC entry 3967 (class 1259 OID 17299)
-- Name: idx_problem_testcases_problem_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_problem_testcases_problem_id ON public.problem_testcases USING btree (problem_id);


--
-- TOC entry 3978 (class 1259 OID 17300)
-- Name: idx_quiz_attempts_quiz_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_quiz_attempts_quiz_id ON public.quiz_attempts USING btree (quiz_id);


--
-- TOC entry 3979 (class 1259 OID 17301)
-- Name: idx_quiz_attempts_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_quiz_attempts_user_id ON public.quiz_attempts USING btree (user_id);


--
-- TOC entry 3982 (class 1259 OID 17302)
-- Name: idx_quiz_options_question_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_quiz_options_question_id ON public.quiz_options USING btree (question_id);


--
-- TOC entry 3985 (class 1259 OID 17303)
-- Name: idx_quiz_questions_quiz_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_quiz_questions_quiz_id ON public.quiz_questions USING btree (quiz_id);


--
-- TOC entry 3993 (class 1259 OID 17304)
-- Name: idx_refresh_tokens_expires_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_refresh_tokens_expires_at ON public.refresh_tokens USING btree (expires_at);


--
-- TOC entry 3994 (class 1259 OID 17305)
-- Name: idx_refresh_tokens_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_refresh_tokens_user_id ON public.refresh_tokens USING btree (user_id);


--
-- TOC entry 3927 (class 1259 OID 17306)
-- Name: idx_submission_details_submission_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_submission_details_submission_id ON public.online_judge_submission_details USING btree (submission_id);


--
-- TOC entry 3937 (class 1259 OID 17307)
-- Name: idx_submission_user_verdict; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_submission_user_verdict ON public.online_judge_submissions USING btree (user_id, verdict, problem_id);


--
-- TOC entry 4005 (class 1259 OID 17308)
-- Name: idx_teacher_course_assignments_assigned_by_admin_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_teacher_course_assignments_assigned_by_admin_id ON public.teacher_course_assignments USING btree (assigned_by_admin_id);


--
-- TOC entry 4006 (class 1259 OID 17309)
-- Name: idx_teacher_course_assignments_course_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_teacher_course_assignments_course_id ON public.teacher_course_assignments USING btree (course_id);


--
-- TOC entry 4025 (class 1259 OID 17310)
-- Name: idx_wallet_transactions_order_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_wallet_transactions_order_id ON public.wallet_transactions USING btree (order_id);


--
-- TOC entry 4026 (class 1259 OID 17311)
-- Name: idx_wallet_tx_wallet_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_wallet_tx_wallet_id ON public.wallet_transactions USING btree (wallet_id);


--
-- TOC entry 3992 (class 1259 OID 17312)
-- Name: uq_quizzes_lesson_active; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_quizzes_lesson_active ON public.quizzes USING btree (lesson_id) WHERE (is_deleted = false);


--
-- TOC entry 3930 (class 1259 OID 17313)
-- Name: uq_submission_details_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uq_submission_details_token ON public.online_judge_submission_details USING btree (token);


--
-- TOC entry 4115 (class 2620 OID 17314)
-- Name: orders set_orders_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER set_orders_updated_at BEFORE UPDATE ON public.orders FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4106 (class 2620 OID 17315)
-- Name: categories trg_categories_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_categories_set_updated_at BEFORE UPDATE ON public.categories FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4107 (class 2620 OID 17316)
-- Name: chapters trg_chapters_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_chapters_updated_at BEFORE UPDATE ON public.chapters FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4108 (class 2620 OID 17317)
-- Name: completed_lessons_count trg_completed_lessons_count_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_completed_lessons_count_set_updated_at BEFORE UPDATE ON public.completed_lessons_count FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4109 (class 2620 OID 17318)
-- Name: contests trg_contests_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_contests_set_updated_at BEFORE UPDATE ON public.contests FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4110 (class 2620 OID 17319)
-- Name: course_reviews trg_course_reviews_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_course_reviews_set_updated_at BEFORE UPDATE ON public.course_reviews FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4111 (class 2620 OID 17320)
-- Name: courses trg_courses_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_courses_set_updated_at BEFORE UPDATE ON public.courses FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4112 (class 2620 OID 17321)
-- Name: lesson_comments trg_lesson_comments_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_lesson_comments_set_updated_at BEFORE UPDATE ON public.lesson_comments FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4113 (class 2620 OID 17322)
-- Name: lessons trg_lessons_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_lessons_set_updated_at BEFORE UPDATE ON public.lessons FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4114 (class 2620 OID 17323)
-- Name: online_judge_problems trg_online_judge_problems_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_online_judge_problems_set_updated_at BEFORE UPDATE ON public.online_judge_problems FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4116 (class 2620 OID 17324)
-- Name: payment_transactions trg_payment_tx_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_payment_tx_set_updated_at BEFORE UPDATE ON public.payment_transactions FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4117 (class 2620 OID 17325)
-- Name: problem_tags trg_problem_tags_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_problem_tags_set_updated_at BEFORE UPDATE ON public.problem_tags FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4119 (class 2620 OID 17326)
-- Name: quizzes trg_quizzes_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_quizzes_set_updated_at BEFORE UPDATE ON public.quizzes FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4120 (class 2620 OID 17327)
-- Name: teachers trg_teachers_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_teachers_set_updated_at BEFORE UPDATE ON public.teachers FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4121 (class 2620 OID 17328)
-- Name: users trg_users_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_users_set_updated_at BEFORE UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4122 (class 2620 OID 17329)
-- Name: wallet_transactions trg_wallet_tx_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_wallet_tx_set_updated_at BEFORE UPDATE ON public.wallet_transactions FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4123 (class 2620 OID 17330)
-- Name: wallets trg_wallets_set_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_wallets_set_updated_at BEFORE UPDATE ON public.wallets FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4118 (class 2620 OID 17331)
-- Name: quiz_attempts trigger_quiz_attempts_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_quiz_attempts_updated_at BEFORE UPDATE ON public.quiz_attempts FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();


--
-- TOC entry 4039 (class 2606 OID 17332)
-- Name: cart_items fk_cart_items_cart; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT fk_cart_items_cart FOREIGN KEY (cart_id) REFERENCES public.carts(id) ON DELETE CASCADE;


--
-- TOC entry 4040 (class 2606 OID 17337)
-- Name: cart_items fk_cart_items_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cart_items
    ADD CONSTRAINT fk_cart_items_course FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE;


--
-- TOC entry 4041 (class 2606 OID 17342)
-- Name: carts fk_carts_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.carts
    ADD CONSTRAINT fk_carts_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4042 (class 2606 OID 17347)
-- Name: chapters fk_chapters_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chapters
    ADD CONSTRAINT fk_chapters_course FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE;


--
-- TOC entry 4043 (class 2606 OID 17352)
-- Name: completed_lessons_count fk_completed_lessons_count_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.completed_lessons_count
    ADD CONSTRAINT fk_completed_lessons_count_course FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE;


--
-- TOC entry 4044 (class 2606 OID 17357)
-- Name: completed_lessons_count fk_completed_lessons_count_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.completed_lessons_count
    ADD CONSTRAINT fk_completed_lessons_count_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4045 (class 2606 OID 17362)
-- Name: contest_participants fk_contest_participants_contest; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_participants
    ADD CONSTRAINT fk_contest_participants_contest FOREIGN KEY (contest_id) REFERENCES public.contests(id) ON DELETE CASCADE;


--
-- TOC entry 4046 (class 2606 OID 17367)
-- Name: contest_participants fk_contest_participants_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_participants
    ADD CONSTRAINT fk_contest_participants_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4047 (class 2606 OID 17372)
-- Name: contest_problem_attempts fk_contest_problem_attempts_contest; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problem_attempts
    ADD CONSTRAINT fk_contest_problem_attempts_contest FOREIGN KEY (contest_id) REFERENCES public.contests(id) ON DELETE CASCADE;


--
-- TOC entry 4048 (class 2606 OID 17377)
-- Name: contest_problem_attempts fk_contest_problem_attempts_problem; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problem_attempts
    ADD CONSTRAINT fk_contest_problem_attempts_problem FOREIGN KEY (problem_id) REFERENCES public.online_judge_problems(id) ON DELETE CASCADE;


--
-- TOC entry 4049 (class 2606 OID 17382)
-- Name: contest_problem_attempts fk_contest_problem_attempts_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problem_attempts
    ADD CONSTRAINT fk_contest_problem_attempts_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4050 (class 2606 OID 17387)
-- Name: contest_problems fk_contest_problems_contest; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problems
    ADD CONSTRAINT fk_contest_problems_contest FOREIGN KEY (contest_id) REFERENCES public.contests(id) ON DELETE CASCADE;


--
-- TOC entry 4051 (class 2606 OID 17392)
-- Name: contest_problems fk_contest_problems_problem; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_problems
    ADD CONSTRAINT fk_contest_problems_problem FOREIGN KEY (problem_id) REFERENCES public.online_judge_problems(id) ON DELETE CASCADE;


--
-- TOC entry 4052 (class 2606 OID 17397)
-- Name: contest_rankings fk_contest_rankings_contest; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_rankings
    ADD CONSTRAINT fk_contest_rankings_contest FOREIGN KEY (contest_id) REFERENCES public.contests(id) ON DELETE CASCADE;


--
-- TOC entry 4053 (class 2606 OID 17402)
-- Name: contest_rankings fk_contest_rankings_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contest_rankings
    ADD CONSTRAINT fk_contest_rankings_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4054 (class 2606 OID 17407)
-- Name: contests fk_contests_created_by_teacher; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contests
    ADD CONSTRAINT fk_contests_created_by_teacher FOREIGN KEY (created_by_teacher_id) REFERENCES public.teachers(id);


--
-- TOC entry 4055 (class 2606 OID 17412)
-- Name: course_category_mappings fk_course_category_category; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course_category_mappings
    ADD CONSTRAINT fk_course_category_category FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE CASCADE;


--
-- TOC entry 4056 (class 2606 OID 17417)
-- Name: course_category_mappings fk_course_category_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course_category_mappings
    ADD CONSTRAINT fk_course_category_course FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE;


--
-- TOC entry 4057 (class 2606 OID 17422)
-- Name: course_reviews fk_course_reviews_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course_reviews
    ADD CONSTRAINT fk_course_reviews_course FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE;


--
-- TOC entry 4058 (class 2606 OID 17427)
-- Name: course_reviews fk_course_reviews_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.course_reviews
    ADD CONSTRAINT fk_course_reviews_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4059 (class 2606 OID 17432)
-- Name: enrollments fk_enrollments_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT fk_enrollments_course FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE;


--
-- TOC entry 4060 (class 2606 OID 17437)
-- Name: enrollments fk_enrollments_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT fk_enrollments_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4061 (class 2606 OID 17442)
-- Name: lesson_comments fk_lesson_comments_lesson; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_comments
    ADD CONSTRAINT fk_lesson_comments_lesson FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- TOC entry 4062 (class 2606 OID 17447)
-- Name: lesson_comments fk_lesson_comments_parent; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_comments
    ADD CONSTRAINT fk_lesson_comments_parent FOREIGN KEY (parent_comment_id) REFERENCES public.lesson_comments(id) ON DELETE CASCADE;


--
-- TOC entry 4063 (class 2606 OID 17452)
-- Name: lesson_comments fk_lesson_comments_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_comments
    ADD CONSTRAINT fk_lesson_comments_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4064 (class 2606 OID 17457)
-- Name: lesson_problems fk_lesson_problems_lesson; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_problems
    ADD CONSTRAINT fk_lesson_problems_lesson FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- TOC entry 4065 (class 2606 OID 17462)
-- Name: lesson_problems fk_lesson_problems_problem; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_problems
    ADD CONSTRAINT fk_lesson_problems_problem FOREIGN KEY (problem_id) REFERENCES public.online_judge_problems(id) ON DELETE CASCADE;


--
-- TOC entry 4066 (class 2606 OID 17467)
-- Name: lesson_progress fk_lesson_progress_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT fk_lesson_progress_course FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE;


--
-- TOC entry 4067 (class 2606 OID 17472)
-- Name: lesson_progress fk_lesson_progress_lesson; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT fk_lesson_progress_lesson FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- TOC entry 4068 (class 2606 OID 17477)
-- Name: lesson_progress fk_lesson_progress_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT fk_lesson_progress_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4069 (class 2606 OID 17482)
-- Name: lessons fk_lessons_chapter; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lessons
    ADD CONSTRAINT fk_lessons_chapter FOREIGN KEY (chapter_id) REFERENCES public.chapters(id) ON DELETE CASCADE;


--
-- TOC entry 4070 (class 2606 OID 17487)
-- Name: online_judge_problems fk_online_judge_problems_created_by_teacher; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_problems
    ADD CONSTRAINT fk_online_judge_problems_created_by_teacher FOREIGN KEY (created_by_teacher_id) REFERENCES public.teachers(id);


--
-- TOC entry 4073 (class 2606 OID 17492)
-- Name: online_judge_submissions fk_online_judge_submissions_contest; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submissions
    ADD CONSTRAINT fk_online_judge_submissions_contest FOREIGN KEY (contest_id) REFERENCES public.contests(id);


--
-- TOC entry 4074 (class 2606 OID 17497)
-- Name: online_judge_submissions fk_online_judge_submissions_lesson; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submissions
    ADD CONSTRAINT fk_online_judge_submissions_lesson FOREIGN KEY (lesson_id) REFERENCES public.lessons(id);


--
-- TOC entry 4075 (class 2606 OID 17502)
-- Name: online_judge_submissions fk_online_judge_submissions_problem; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submissions
    ADD CONSTRAINT fk_online_judge_submissions_problem FOREIGN KEY (problem_id) REFERENCES public.online_judge_problems(id);


--
-- TOC entry 4076 (class 2606 OID 17507)
-- Name: online_judge_submissions fk_online_judge_submissions_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submissions
    ADD CONSTRAINT fk_online_judge_submissions_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4077 (class 2606 OID 17512)
-- Name: order_items fk_order_items_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_course FOREIGN KEY (course_id) REFERENCES public.courses(id);


--
-- TOC entry 4078 (class 2606 OID 17517)
-- Name: order_items fk_order_items_order; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- TOC entry 4079 (class 2606 OID 17522)
-- Name: orders fk_orders_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_orders_user FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4080 (class 2606 OID 17527)
-- Name: payment_transactions fk_payment_transactions_wallet; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payment_transactions
    ADD CONSTRAINT fk_payment_transactions_wallet FOREIGN KEY (wallet_id) REFERENCES public.wallets(id) ON DELETE CASCADE;


--
-- TOC entry 4081 (class 2606 OID 17532)
-- Name: problem_tag_mappings fk_problem_tag_mappings_problem; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_tag_mappings
    ADD CONSTRAINT fk_problem_tag_mappings_problem FOREIGN KEY (problem_id) REFERENCES public.online_judge_problems(id) ON DELETE CASCADE;


--
-- TOC entry 4082 (class 2606 OID 17537)
-- Name: problem_tag_mappings fk_problem_tag_mappings_tag; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_tag_mappings
    ADD CONSTRAINT fk_problem_tag_mappings_tag FOREIGN KEY (tag_id) REFERENCES public.problem_tags(id) ON DELETE CASCADE;


--
-- TOC entry 4083 (class 2606 OID 17542)
-- Name: problem_testcases fk_problem_testcases_problem; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.problem_testcases
    ADD CONSTRAINT fk_problem_testcases_problem FOREIGN KEY (problem_id) REFERENCES public.online_judge_problems(id) ON DELETE CASCADE;


--
-- TOC entry 4087 (class 2606 OID 17547)
-- Name: quiz_attempts fk_quiz_attempts_quiz; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempts
    ADD CONSTRAINT fk_quiz_attempts_quiz FOREIGN KEY (quiz_id) REFERENCES public.quizzes(id) ON DELETE CASCADE;


--
-- TOC entry 4088 (class 2606 OID 17552)
-- Name: quiz_attempts fk_quiz_attempts_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempts
    ADD CONSTRAINT fk_quiz_attempts_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4089 (class 2606 OID 17557)
-- Name: quiz_options fk_quiz_options_question; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_options
    ADD CONSTRAINT fk_quiz_options_question FOREIGN KEY (question_id) REFERENCES public.quiz_questions(id) ON DELETE CASCADE;


--
-- TOC entry 4090 (class 2606 OID 17562)
-- Name: quiz_questions fk_quiz_questions_quiz; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_questions
    ADD CONSTRAINT fk_quiz_questions_quiz FOREIGN KEY (quiz_id) REFERENCES public.quizzes(id) ON DELETE CASCADE;


--
-- TOC entry 4091 (class 2606 OID 17567)
-- Name: quizzes fk_quizzes_created_by_teacher; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quizzes
    ADD CONSTRAINT fk_quizzes_created_by_teacher FOREIGN KEY (created_by_teacher_id) REFERENCES public.teachers(id);


--
-- TOC entry 4092 (class 2606 OID 17572)
-- Name: quizzes fk_quizzes_lesson; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quizzes
    ADD CONSTRAINT fk_quizzes_lesson FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- TOC entry 4093 (class 2606 OID 17577)
-- Name: refresh_tokens fk_refresh_tokens_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT fk_refresh_tokens_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4094 (class 2606 OID 17582)
-- Name: role_permissions fk_role_permissions_permission; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT fk_role_permissions_permission FOREIGN KEY (permission_id) REFERENCES public.permissions(id) ON DELETE CASCADE;


--
-- TOC entry 4095 (class 2606 OID 17587)
-- Name: role_permissions fk_role_permissions_role; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT fk_role_permissions_role FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- TOC entry 4071 (class 2606 OID 17592)
-- Name: online_judge_submission_details fk_sub_details_submission; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submission_details
    ADD CONSTRAINT fk_sub_details_submission FOREIGN KEY (submission_id) REFERENCES public.online_judge_submissions(id) ON DELETE CASCADE;


--
-- TOC entry 4072 (class 2606 OID 17597)
-- Name: online_judge_submission_details fk_sub_details_testcase; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.online_judge_submission_details
    ADD CONSTRAINT fk_sub_details_testcase FOREIGN KEY (testcase_id) REFERENCES public.problem_testcases(id) ON DELETE CASCADE;


--
-- TOC entry 4096 (class 2606 OID 17602)
-- Name: teacher_course_assignments fk_teacher_course_assignments_admin; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_course_assignments
    ADD CONSTRAINT fk_teacher_course_assignments_admin FOREIGN KEY (assigned_by_admin_id) REFERENCES public.users(id);


--
-- TOC entry 4097 (class 2606 OID 17607)
-- Name: teacher_course_assignments fk_teacher_course_assignments_course; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_course_assignments
    ADD CONSTRAINT fk_teacher_course_assignments_course FOREIGN KEY (course_id) REFERENCES public.courses(id) ON DELETE CASCADE;


--
-- TOC entry 4098 (class 2606 OID 17612)
-- Name: teacher_course_assignments fk_teacher_course_assignments_teacher; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teacher_course_assignments
    ADD CONSTRAINT fk_teacher_course_assignments_teacher FOREIGN KEY (teacher_id) REFERENCES public.teachers(id) ON DELETE CASCADE;


--
-- TOC entry 4099 (class 2606 OID 17617)
-- Name: teachers fk_teachers_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT fk_teachers_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4101 (class 2606 OID 17622)
-- Name: user_roles fk_user_roles_role; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT fk_user_roles_role FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- TOC entry 4102 (class 2606 OID 17627)
-- Name: user_roles fk_user_roles_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4103 (class 2606 OID 17632)
-- Name: wallet_transactions fk_wallet_transactions_wallet; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wallet_transactions
    ADD CONSTRAINT fk_wallet_transactions_wallet FOREIGN KEY (wallet_id) REFERENCES public.wallets(id) ON DELETE CASCADE;


--
-- TOC entry 4104 (class 2606 OID 17637)
-- Name: wallet_transactions fk_wallet_tx_order; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wallet_transactions
    ADD CONSTRAINT fk_wallet_tx_order FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- TOC entry 4105 (class 2606 OID 17642)
-- Name: wallets fk_wallets_user; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wallets
    ADD CONSTRAINT fk_wallets_user FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4100 (class 2606 OID 17647)
-- Name: user_oauth_accounts fklkuinqstu5ypmj8j0gg6mv575; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_oauth_accounts
    ADD CONSTRAINT fklkuinqstu5ypmj8j0gg6mv575 FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4084 (class 2606 OID 17652)
-- Name: quiz_attempt_answers quiz_attempt_answers_attempt_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempt_answers
    ADD CONSTRAINT quiz_attempt_answers_attempt_id_fkey FOREIGN KEY (attempt_id) REFERENCES public.quiz_attempts(id) ON DELETE CASCADE;


--
-- TOC entry 4085 (class 2606 OID 17657)
-- Name: quiz_attempt_answers quiz_attempt_answers_question_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempt_answers
    ADD CONSTRAINT quiz_attempt_answers_question_id_fkey FOREIGN KEY (question_id) REFERENCES public.quiz_questions(id);


--
-- TOC entry 4086 (class 2606 OID 17662)
-- Name: quiz_attempt_answers quiz_attempt_answers_selected_option_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quiz_attempt_answers
    ADD CONSTRAINT quiz_attempt_answers_selected_option_id_fkey FOREIGN KEY (selected_option_id) REFERENCES public.quiz_options(id);


-- Completed on 2026-08-23 17:51:24 +07

--
-- PostgreSQL database dump complete
--

\unrestrict Sbh18eSe8xEEAleT1ywdRN6URdNwGJbGNIpivwWHHdeklrdzvoGcq53EYZBgcv7

