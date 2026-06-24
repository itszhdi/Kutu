--
-- PostgreSQL database dump
--

-- Dumped from database version 16.4
-- Dumped by pg_dump version 16.4

-- Started on 2026-05-11 18:25:25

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
-- TOC entry 245 (class 1259 OID 76379)
-- Name: admin; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admin (
    admin_id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    password character varying(250) NOT NULL,
    pending_email character varying(150),
    otp text,
    otp_expiry timestamp without time zone
);


ALTER TABLE public.admin OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 76378)
-- Name: admin_admin_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admin_admin_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admin_admin_id_seq OWNER TO postgres;

--
-- TOC entry 5183 (class 0 OID 0)
-- Dependencies: 244
-- Name: admin_admin_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admin_admin_id_seq OWNED BY public.admin.admin_id;


--
-- TOC entry 215 (class 1259 OID 50481)
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


ALTER TABLE public.alembic_version OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 50588)
-- Name: analyse_skin_association; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.analyse_skin_association (
    association_id integer NOT NULL,
    analyse_id integer NOT NULL,
    skin_id integer NOT NULL
);


ALTER TABLE public.analyse_skin_association OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 50587)
-- Name: analyse_skin_association_association_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.analyse_skin_association_association_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.analyse_skin_association_association_id_seq OWNER TO postgres;

--
-- TOC entry 5184 (class 0 OID 0)
-- Dependencies: 230
-- Name: analyse_skin_association_association_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.analyse_skin_association_association_id_seq OWNED BY public.analyse_skin_association.association_id;


--
-- TOC entry 227 (class 1259 OID 50541)
-- Name: analyses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.analyses (
    analyse_id integer NOT NULL,
    user_id integer NOT NULL,
    characteristics jsonb,
    blip_caption text NOT NULL,
    user_comment text,
    cosmetic_experience jsonb,
    created_at timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.analyses OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 50540)
-- Name: analyses_analyse_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.analyses_analyse_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.analyses_analyse_id_seq OWNER TO postgres;

--
-- TOC entry 5185 (class 0 OID 0)
-- Dependencies: 226
-- Name: analyses_analyse_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.analyses_analyse_id_seq OWNED BY public.analyses.analyse_id;


--
-- TOC entry 247 (class 1259 OID 84803)
-- Name: articles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.articles (
    article_id integer NOT NULL,
    article_name character varying(255) NOT NULL,
    article_text text NOT NULL,
    article_date timestamp without time zone,
    photos jsonb,
    article_name_en character varying(255),
    article_name_kk character varying(255),
    article_text_en text,
    article_text_kk text
);


ALTER TABLE public.articles OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 84802)
-- Name: articles_article_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.articles_article_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.articles_article_id_seq OWNER TO postgres;

--
-- TOC entry 5186 (class 0 OID 0)
-- Dependencies: 246
-- Name: articles_article_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.articles_article_id_seq OWNED BY public.articles.article_id;


--
-- TOC entry 217 (class 1259 OID 50487)
-- Name: brands; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.brands (
    brand_id integer NOT NULL,
    brand_name character varying NOT NULL,
    address character varying,
    country character varying NOT NULL,
    description text,
    address_en character varying,
    address_kk character varying,
    country_en character varying,
    country_kk character varying,
    description_en text,
    description_kk text
);


ALTER TABLE public.brands OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 50486)
-- Name: brands_brand_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.brands_brand_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.brands_brand_id_seq OWNER TO postgres;

--
-- TOC entry 5187 (class 0 OID 0)
-- Dependencies: 216
-- Name: brands_brand_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.brands_brand_id_seq OWNED BY public.brands.brand_id;


--
-- TOC entry 239 (class 1259 OID 68454)
-- Name: care; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.care (
    care_id integer NOT NULL,
    step integer NOT NULL,
    start_usage timestamp without time zone DEFAULT now() NOT NULL,
    user_id integer NOT NULL,
    cosmetic_id integer,
    period character varying(20) NOT NULL,
    user_cosmetic_id integer
);


ALTER TABLE public.care OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 68453)
-- Name: care_care_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.care_care_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.care_care_id_seq OWNER TO postgres;

--
-- TOC entry 5188 (class 0 OID 0)
-- Dependencies: 238
-- Name: care_care_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.care_care_id_seq OWNED BY public.care.care_id;


--
-- TOC entry 219 (class 1259 OID 50501)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    category_name character varying NOT NULL,
    description text,
    category_name_en character varying,
    category_name_kk character varying,
    description_en text,
    description_kk text
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 50500)
-- Name: categories_category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_category_id_seq OWNER TO postgres;

--
-- TOC entry 5189 (class 0 OID 0)
-- Dependencies: 218
-- Name: categories_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_category_id_seq OWNED BY public.categories.category_id;


--
-- TOC entry 233 (class 1259 OID 50606)
-- Name: cosmetic_skin_association; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cosmetic_skin_association (
    association_id integer NOT NULL,
    skin_id integer NOT NULL,
    cosmetic_id integer NOT NULL
);


ALTER TABLE public.cosmetic_skin_association OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 50605)
-- Name: cosmetic_skin_association_association_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cosmetic_skin_association_association_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cosmetic_skin_association_association_id_seq OWNER TO postgres;

--
-- TOC entry 5190 (class 0 OID 0)
-- Dependencies: 232
-- Name: cosmetic_skin_association_association_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cosmetic_skin_association_association_id_seq OWNED BY public.cosmetic_skin_association.association_id;


--
-- TOC entry 229 (class 1259 OID 50558)
-- Name: cosmetics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cosmetics (
    cosmetic_id integer NOT NULL,
    product_name character varying(150) NOT NULL,
    composition text,
    description text,
    usage text,
    purpose character varying(250),
    category_id integer,
    type_id integer,
    brand_id integer NOT NULL,
    price integer NOT NULL,
    age integer,
    photo character varying(150) NOT NULL,
    volume integer,
    product_name_en character varying(150),
    product_name_kk character varying(150),
    composition_en text,
    composition_kk text,
    description_en text,
    description_kk text,
    usage_en text,
    usage_kk text,
    purpose_en character varying(250),
    purpose_kk character varying(250)
);


ALTER TABLE public.cosmetics OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 50557)
-- Name: cosmetics_cosmetic_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cosmetics_cosmetic_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cosmetics_cosmetic_id_seq OWNER TO postgres;

--
-- TOC entry 5191 (class 0 OID 0)
-- Dependencies: 228
-- Name: cosmetics_cosmetic_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cosmetics_cosmetic_id_seq OWNED BY public.cosmetics.cosmetic_id;


--
-- TOC entry 249 (class 1259 OID 86187)
-- Name: legal_policies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.legal_policies (
    legal_policies_id integer NOT NULL,
    language character varying NOT NULL,
    content text NOT NULL,
    last_updated timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.legal_policies OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 86186)
-- Name: legal_policies_legal_policies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.legal_policies_legal_policies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.legal_policies_legal_policies_id_seq OWNER TO postgres;

--
-- TOC entry 5192 (class 0 OID 0)
-- Dependencies: 248
-- Name: legal_policies_legal_policies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.legal_policies_legal_policies_id_seq OWNED BY public.legal_policies.legal_policies_id;


--
-- TOC entry 241 (class 1259 OID 68475)
-- Name: likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.likes (
    like_id integer NOT NULL,
    user_id integer NOT NULL,
    cosmetic_id integer NOT NULL
);


ALTER TABLE public.likes OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 68474)
-- Name: likes_like_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.likes_like_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.likes_like_id_seq OWNER TO postgres;

--
-- TOC entry 5193 (class 0 OID 0)
-- Dependencies: 240
-- Name: likes_like_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.likes_like_id_seq OWNED BY public.likes.like_id;


--
-- TOC entry 237 (class 1259 OID 68436)
-- Name: progress; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.progress (
    progress_id integer NOT NULL,
    mark integer NOT NULL,
    "time" timestamp without time zone DEFAULT now() NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.progress OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 68435)
-- Name: progress_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.progress_progress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.progress_progress_id_seq OWNER TO postgres;

--
-- TOC entry 5194 (class 0 OID 0)
-- Dependencies: 236
-- Name: progress_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.progress_progress_id_seq OWNED BY public.progress.progress_id;


--
-- TOC entry 235 (class 1259 OID 50624)
-- Name: recommendations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.recommendations (
    rec_id integer NOT NULL,
    user_id integer NOT NULL,
    cosmetic_id integer NOT NULL,
    "time" timestamp without time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.recommendations OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 50623)
-- Name: recommendations_rec_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.recommendations_rec_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.recommendations_rec_id_seq OWNER TO postgres;

--
-- TOC entry 5195 (class 0 OID 0)
-- Dependencies: 234
-- Name: recommendations_rec_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.recommendations_rec_id_seq OWNED BY public.recommendations.rec_id;


--
-- TOC entry 243 (class 1259 OID 68494)
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    review_id integer NOT NULL,
    username character varying(100),
    mark integer NOT NULL,
    review text NOT NULL,
    photos jsonb,
    cosmetic_id integer NOT NULL,
    review_date timestamp without time zone,
    review_en text,
    review_kk text,
    user_id integer
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 68493)
-- Name: reviews_review_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reviews_review_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reviews_review_id_seq OWNER TO postgres;

--
-- TOC entry 5196 (class 0 OID 0)
-- Dependencies: 242
-- Name: reviews_review_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reviews_review_id_seq OWNED BY public.reviews.review_id;


--
-- TOC entry 253 (class 1259 OID 89056)
-- Name: routine_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.routine_logs (
    log_id integer NOT NULL,
    care_id integer NOT NULL,
    date date NOT NULL,
    period character varying(10) NOT NULL,
    is_completed boolean NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.routine_logs OWNER TO postgres;

--
-- TOC entry 252 (class 1259 OID 89055)
-- Name: routine_logs_log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.routine_logs_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.routine_logs_log_id_seq OWNER TO postgres;

--
-- TOC entry 5197 (class 0 OID 0)
-- Dependencies: 252
-- Name: routine_logs_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.routine_logs_log_id_seq OWNED BY public.routine_logs.log_id;


--
-- TOC entry 261 (class 1259 OID 89305)
-- Name: shop_sync; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shop_sync (
    id integer NOT NULL,
    shop_key character varying NOT NULL,
    synced_at timestamp without time zone NOT NULL
);


ALTER TABLE public.shop_sync OWNER TO postgres;

--
-- TOC entry 260 (class 1259 OID 89304)
-- Name: shop_sync_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.shop_sync_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.shop_sync_id_seq OWNER TO postgres;

--
-- TOC entry 5198 (class 0 OID 0)
-- Dependencies: 260
-- Name: shop_sync_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.shop_sync_id_seq OWNED BY public.shop_sync.id;


--
-- TOC entry 221 (class 1259 OID 50512)
-- Name: skin_types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.skin_types (
    skin_id integer NOT NULL,
    skin_name character varying(60) NOT NULL,
    skin_name_en character varying(60),
    skin_name_kk character varying(60),
    skin_photo character varying(200)
);


ALTER TABLE public.skin_types OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 50511)
-- Name: skin_types_skin_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.skin_types_skin_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.skin_types_skin_id_seq OWNER TO postgres;

--
-- TOC entry 5199 (class 0 OID 0)
-- Dependencies: 220
-- Name: skin_types_skin_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.skin_types_skin_id_seq OWNED BY public.skin_types.skin_id;


--
-- TOC entry 257 (class 1259 OID 89100)
-- Name: tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tokens (
    token_id integer NOT NULL,
    user_id integer NOT NULL,
    refresh_token text,
    password_reset_token character varying(250),
    password_reset_token_expiry_date timestamp without time zone DEFAULT now(),
    otp text,
    otp_expiry_date timestamp without time zone DEFAULT now()
);


ALTER TABLE public.tokens OWNER TO postgres;

--
-- TOC entry 256 (class 1259 OID 89099)
-- Name: tokens_token_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tokens_token_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tokens_token_id_seq OWNER TO postgres;

--
-- TOC entry 5200 (class 0 OID 0)
-- Dependencies: 256
-- Name: tokens_token_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tokens_token_id_seq OWNED BY public.tokens.token_id;


--
-- TOC entry 223 (class 1259 OID 50521)
-- Name: types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.types (
    type_id integer NOT NULL,
    type_name character varying NOT NULL,
    type_name_en character varying,
    type_name_kk character varying
);


ALTER TABLE public.types OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 50520)
-- Name: types_type_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.types_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.types_type_id_seq OWNER TO postgres;

--
-- TOC entry 5201 (class 0 OID 0)
-- Dependencies: 222
-- Name: types_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.types_type_id_seq OWNED BY public.types.type_id;


--
-- TOC entry 251 (class 1259 OID 89034)
-- Name: user_activities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_activities (
    activity_id integer NOT NULL,
    action_type character varying(50) NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    user_id integer NOT NULL,
    cosmetic_id integer NOT NULL
);


ALTER TABLE public.user_activities OWNER TO postgres;

--
-- TOC entry 250 (class 1259 OID 89033)
-- Name: user_activities_activity_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_activities_activity_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_activities_activity_id_seq OWNER TO postgres;

--
-- TOC entry 5202 (class 0 OID 0)
-- Dependencies: 250
-- Name: user_activities_activity_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_activities_activity_id_seq OWNED BY public.user_activities.activity_id;


--
-- TOC entry 259 (class 1259 OID 89122)
-- Name: user_cosmetics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_cosmetics (
    user_cosmetic_id integer NOT NULL,
    product_name character varying(150) NOT NULL,
    composition text,
    brand character varying(150),
    photo character varying(250),
    category_id integer,
    type_id integer,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.user_cosmetics OWNER TO postgres;

--
-- TOC entry 258 (class 1259 OID 89121)
-- Name: user_cosmetics_user_cosmetic_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_cosmetics_user_cosmetic_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_cosmetics_user_cosmetic_id_seq OWNER TO postgres;

--
-- TOC entry 5203 (class 0 OID 0)
-- Dependencies: 258
-- Name: user_cosmetics_user_cosmetic_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_cosmetics_user_cosmetic_id_seq OWNED BY public.user_cosmetics.user_cosmetic_id;


--
-- TOC entry 225 (class 1259 OID 50532)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(32),
    user_photo character varying(200) NOT NULL,
    email character varying(250) NOT NULL,
    password character varying(250) NOT NULL,
    active boolean NOT NULL,
    verified boolean NOT NULL,
    birth_date date,
    sex character varying(32)
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 50531)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- TOC entry 5204 (class 0 OID 0)
-- Dependencies: 224
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 255 (class 1259 OID 89079)
-- Name: where_to_buy; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.where_to_buy (
    shop_id integer NOT NULL,
    shop_name character varying(255) NOT NULL,
    link character varying(255) NOT NULL,
    cosmetic_id integer NOT NULL
);


ALTER TABLE public.where_to_buy OWNER TO postgres;

--
-- TOC entry 254 (class 1259 OID 89078)
-- Name: where_to_buy_shop_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.where_to_buy_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.where_to_buy_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5205 (class 0 OID 0)
-- Dependencies: 254
-- Name: where_to_buy_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.where_to_buy_shop_id_seq OWNED BY public.where_to_buy.shop_id;


--
-- TOC entry 4820 (class 2604 OID 76382)
-- Name: admin admin_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin ALTER COLUMN admin_id SET DEFAULT nextval('public.admin_admin_id_seq'::regclass);


--
-- TOC entry 4810 (class 2604 OID 50591)
-- Name: analyse_skin_association association_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analyse_skin_association ALTER COLUMN association_id SET DEFAULT nextval('public.analyse_skin_association_association_id_seq'::regclass);


--
-- TOC entry 4807 (class 2604 OID 50544)
-- Name: analyses analyse_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analyses ALTER COLUMN analyse_id SET DEFAULT nextval('public.analyses_analyse_id_seq'::regclass);


--
-- TOC entry 4821 (class 2604 OID 84806)
-- Name: articles article_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articles ALTER COLUMN article_id SET DEFAULT nextval('public.articles_article_id_seq'::regclass);


--
-- TOC entry 4802 (class 2604 OID 50490)
-- Name: brands brand_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brands ALTER COLUMN brand_id SET DEFAULT nextval('public.brands_brand_id_seq'::regclass);


--
-- TOC entry 4816 (class 2604 OID 68457)
-- Name: care care_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.care ALTER COLUMN care_id SET DEFAULT nextval('public.care_care_id_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 50504)
-- Name: categories category_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN category_id SET DEFAULT nextval('public.categories_category_id_seq'::regclass);


--
-- TOC entry 4811 (class 2604 OID 50609)
-- Name: cosmetic_skin_association association_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetic_skin_association ALTER COLUMN association_id SET DEFAULT nextval('public.cosmetic_skin_association_association_id_seq'::regclass);


--
-- TOC entry 4809 (class 2604 OID 50561)
-- Name: cosmetics cosmetic_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetics ALTER COLUMN cosmetic_id SET DEFAULT nextval('public.cosmetics_cosmetic_id_seq'::regclass);


--
-- TOC entry 4822 (class 2604 OID 86190)
-- Name: legal_policies legal_policies_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.legal_policies ALTER COLUMN legal_policies_id SET DEFAULT nextval('public.legal_policies_legal_policies_id_seq'::regclass);


--
-- TOC entry 4818 (class 2604 OID 68478)
-- Name: likes like_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.likes ALTER COLUMN like_id SET DEFAULT nextval('public.likes_like_id_seq'::regclass);


--
-- TOC entry 4814 (class 2604 OID 68439)
-- Name: progress progress_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.progress ALTER COLUMN progress_id SET DEFAULT nextval('public.progress_progress_id_seq'::regclass);


--
-- TOC entry 4812 (class 2604 OID 50627)
-- Name: recommendations rec_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommendations ALTER COLUMN rec_id SET DEFAULT nextval('public.recommendations_rec_id_seq'::regclass);


--
-- TOC entry 4819 (class 2604 OID 68497)
-- Name: reviews review_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews ALTER COLUMN review_id SET DEFAULT nextval('public.reviews_review_id_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 89059)
-- Name: routine_logs log_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.routine_logs ALTER COLUMN log_id SET DEFAULT nextval('public.routine_logs_log_id_seq'::regclass);


--
-- TOC entry 4833 (class 2604 OID 89308)
-- Name: shop_sync id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shop_sync ALTER COLUMN id SET DEFAULT nextval('public.shop_sync_id_seq'::regclass);


--
-- TOC entry 4804 (class 2604 OID 50515)
-- Name: skin_types skin_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skin_types ALTER COLUMN skin_id SET DEFAULT nextval('public.skin_types_skin_id_seq'::regclass);


--
-- TOC entry 4828 (class 2604 OID 89103)
-- Name: tokens token_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tokens ALTER COLUMN token_id SET DEFAULT nextval('public.tokens_token_id_seq'::regclass);


--
-- TOC entry 4805 (class 2604 OID 50524)
-- Name: types type_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.types ALTER COLUMN type_id SET DEFAULT nextval('public.types_type_id_seq'::regclass);


--
-- TOC entry 4824 (class 2604 OID 89037)
-- Name: user_activities activity_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_activities ALTER COLUMN activity_id SET DEFAULT nextval('public.user_activities_activity_id_seq'::regclass);


--
-- TOC entry 4831 (class 2604 OID 89125)
-- Name: user_cosmetics user_cosmetic_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_cosmetics ALTER COLUMN user_cosmetic_id SET DEFAULT nextval('public.user_cosmetics_user_cosmetic_id_seq'::regclass);


--
-- TOC entry 4806 (class 2604 OID 50535)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 4827 (class 2604 OID 89082)
-- Name: where_to_buy shop_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.where_to_buy ALTER COLUMN shop_id SET DEFAULT nextval('public.where_to_buy_shop_id_seq'::regclass);


--
-- TOC entry 5161 (class 0 OID 76379)
-- Dependencies: 245
-- Data for Name: admin; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admin (admin_id, name, email, password, pending_email, otp, otp_expiry) FROM stdin;
1	Главный админ	kutu.app.services@gmail.com	$2b$12$p6WgUx0ajxCuLvOw3HeF0.DELfZA4Dq4V2J.iaOqIHcaTOkQbf.3K	\N	\N	\N
\.


--
-- TOC entry 5131 (class 0 OID 50481)
-- Dependencies: 215
-- Data for Name: alembic_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alembic_version (version_num) FROM stdin;
d7c28acb25a2
\.


--
-- TOC entry 5147 (class 0 OID 50588)
-- Dependencies: 231
-- Data for Name: analyse_skin_association; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.analyse_skin_association (association_id, analyse_id, skin_id) FROM stdin;
\.


--
-- TOC entry 5143 (class 0 OID 50541)
-- Dependencies: 227
-- Data for Name: analyses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.analyses (analyse_id, user_id, characteristics, blip_caption, user_comment, cosmetic_experience, created_at) FROM stdin;
86	12	null	{"overall_score": 82, "skin_type": "normal", "strengths": [{"name": "Smooth texture", "score": 92}, {"name": "Hydrated skin", "score": 73}, {"name": "Even tone", "score": 83}, {"name": "Youthful skin", "score": 77}, {"name": "Clear skin", "score": 74}], "concerns": [], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Mild general redness is present on the cheeks.", "Pores are visible, particularly on the cheeks and around the nose.", "Minor under-eye puffiness and slight discoloration are noted."], "texture_quality": 0.7, "pore_visibility": 0.6, "hydration_appearance": 0.8}	\N	\N	2026-04-15 19:32:37.921278
45	12	\N	{"overall_score": 74, "skin_type": "normal", "strengths": [{"name": "Smooth texture", "score": 92}, {"name": "Youthful skin", "score": 92}, {"name": "Hydrated skin", "score": 73}, {"name": "Even tone", "score": 83}], "concerns": [{"name": "Acne", "score": 57}], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Minor localized breakouts observed on the chin and lower cheeks.", "Overall skin appears well-hydrated with a generally smooth texture.", "Pores are moderately visible, particularly in the T-zone."], "texture_quality": 0.7, "pore_visibility": 0.4, "hydration_appearance": 0.8}	\N	\N	2026-04-09 13:33:45.357512
88	12	null	{"overall_score": 71, "skin_type": "oily", "strengths": [{"name": "Youthful skin", "score": 92}, {"name": "Even tone", "score": 89}, {"name": "Hydrated skin", "score": 69}, {"name": "Clear skin", "score": 77}], "concerns": [{"name": "Scar", "score": 49}], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Mild active acne lesions are present on the cheeks and chin.", "Pores appear moderately visible, particularly in the T-zone.", "A small hyperpigmented spot is noted near the left corner of the mouth."], "texture_quality": 0.6, "pore_visibility": 0.7, "hydration_appearance": 0.75}	\N	\N	2026-04-16 11:58:27.64566
93	37	{"allergies": "Центелла, мед"}	{"overall_score": 72, "skin_type": "normal", "strengths": [{"name": "Hydrated skin", "score": 88}, {"name": "Youthful skin", "score": 87}, {"name": "Smooth texture", "score": 80}, {"name": "Even tone", "score": 74}], "concerns": [{"name": "Acne", "score": 52}], "analysis_sources": ["cnn"]}	\N	\N	2026-04-28 19:48:56.595103
89	37	{"allergies": "Центелла, мед"}	{"overall_score": 72, "skin_type": "normal", "strengths": [{"name": "Youthful skin", "score": 88}, {"name": "Hydrated skin", "score": 88}, {"name": "Even tone", "score": 75}, {"name": "Smooth texture", "score": 75}], "concerns": [{"name": "Acne", "score": 52}], "analysis_sources": ["cnn"]}	\N	\N	2026-04-23 12:33:55.570283
90	37	{"allergies": "Центелла, мед"}	{"overall_score": 82, "skin_type": "normal", "strengths": [{"name": "Smooth texture", "score": 92}, {"name": "Youthful skin", "score": 92}, {"name": "Even tone", "score": 88}, {"name": "Hydrated skin", "score": 73}, {"name": "Clear skin", "score": 75}], "concerns": [], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Minor breakouts observed on the lower face, consistent with mild acne.", "Pore visibility is moderate, particularly in the T-zone.", "Overall complexion appears even with minimal diffuse redness."], "texture_quality": 0.7, "pore_visibility": 0.6, "hydration_appearance": 0.8}	\N	\N	2026-04-23 13:32:36.136631
91	37	{"allergies": "Центелла, мед"}	{"overall_score": 72, "skin_type": "dry", "strengths": [{"name": "Youthful skin", "score": 87}, {"name": "Smooth texture", "score": 84}, {"name": "Even tone", "score": 72}], "concerns": [{"name": "Acne", "score": 51}], "analysis_sources": ["cnn"]}	\N	\N	2026-04-23 14:13:07.155506
92	37	{"allergies": "Центелла, мед"}	{"overall_score": 82, "skin_type": "oily", "strengths": [{"name": "Smooth texture", "score": 92}, {"name": "Youthful skin", "score": 87}, {"name": "Even tone", "score": 84}, {"name": "Hydrated skin", "score": 73}, {"name": "Clear skin", "score": 74}], "concerns": [], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Slightly enlarged pores visible in the T-zone.", "Minor congestion noted around the chin and forehead.", "Overall healthy and youthful complexion for the age."], "texture_quality": 0.7, "pore_visibility": 0.6, "hydration_appearance": 0.8}	\N	\N	2026-04-28 19:45:28.493562
94	37	{"allergies": "Центелла, мед"}	{"overall_score": 82, "skin_type": "oily", "strengths": [{"name": "Smooth texture", "score": 92}, {"name": "Youthful skin", "score": 92}, {"name": "Even tone", "score": 84}, {"name": "Hydrated skin", "score": 73}, {"name": "Clear skin", "score": 75}], "concerns": [], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Mild, diffuse redness noted around the perioral area.", "Presence of a few minor bumps or unevenness, possibly closed comedones.", "Overall skin appears well-hydrated with generally small pores."], "texture_quality": 0.7, "pore_visibility": 0.3, "hydration_appearance": 0.8}	\N	\N	2026-04-28 19:54:30.069734
12	12	\N	{"overall_score": 82, "skin_type": "normal", "strengths": [{"name": "Bags", "score": 94}, {"name": "Redness", "score": 93}, {"name": "Wrinkles", "score": 82}, {"name": "Acne", "score": 80}, {"name": "Spots", "score": 80}], "concerns": [{"name": "Scar", "score": 68}]}	\N	\N	2026-04-06 11:33:00.476165
95	37	{"allergies": "Центелла, мед"}	{"overall_score": 65, "skin_type": "normal", "strengths": [{"name": "Youthful skin", "score": 90}, {"name": "Hydrated skin", "score": 88}, {"name": "Even tone", "score": 83}, {"name": "Clear skin", "score": 74}], "concerns": [{"name": "Scar", "score": 34}], "analysis_sources": ["cnn"]}	\N	\N	2026-04-28 19:58:06.065023
96	37	{"allergies": "Центелла, мед"}	{"overall_score": 72, "skin_type": "dry", "strengths": [{"name": "Youthful skin", "score": 87}, {"name": "Smooth texture", "score": 84}, {"name": "Even tone", "score": 72}], "concerns": [{"name": "Acne", "score": 52}], "analysis_sources": ["cnn"]}	\N	\N	2026-04-28 20:05:53.254029
97	37	{"allergies": "Центелла, мед"}	{"overall_score": 82, "skin_type": "normal", "strengths": [{"name": "Smooth texture", "score": 90}, {"name": "Even tone", "score": 88}, {"name": "Hydrated skin", "score": 73}, {"name": "Youthful skin", "score": 87}, {"name": "Clear skin", "score": 78}], "concerns": [], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Skin appears generally clear with a few minor blemishes.", "Subtle unevenness in skin tone observed around the chin area.", "Good overall hydration and youthful appearance."], "texture_quality": 0.75, "pore_visibility": 0.4, "hydration_appearance": 0.8}	\N	\N	2026-04-28 20:09:37.967366
98	38	{"allergies": "мед"}	{"overall_score": 82, "skin_type": "normal", "strengths": [{"name": "Hydrated skin", "score": 73}, {"name": "Smooth texture", "score": 86}, {"name": "Even tone", "score": 84}, {"name": "Youthful skin", "score": 84}, {"name": "Clear skin", "score": 77}], "concerns": [], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Mild perioral redness and a few minor blemishes are present.", "Skin appears generally smooth with good hydration.", "Pores are moderately visible, particularly on the cheeks and nose."], "texture_quality": 0.7, "pore_visibility": 0.6, "hydration_appearance": 0.8}	\N	\N	2026-04-28 20:18:07.992407
99	37	{"allergies": "Центелла, мед"}	{"overall_score": 82, "skin_type": "normal", "strengths": [{"name": "Youthful skin", "score": 92}, {"name": "Even tone", "score": 89}, {"name": "Hydrated skin", "score": 73}, {"name": "Clear skin", "score": 81}, {"name": "Smooth texture", "score": 74}], "concerns": [], "analysis_sources": ["cnn", "vlm"], "vlm_observations": ["Minor blemishes observed around the chin/jawline area.", "Overall skin tone appears even with minimal discoloration.", "Skin appears adequately hydrated for the patient's age."], "texture_quality": 0.7, "pore_visibility": 0.3, "hydration_appearance": 0.8}	\N	\N	2026-04-28 20:40:16.946824
100	37	{"allergies": "Центелла, мед"}	{"overall_score": 73, "skin_type": "normal", "strengths": [{"name": "Youthful skin", "score": 88}, {"name": "Hydrated skin", "score": 88}, {"name": "Even tone", "score": 75}, {"name": "Smooth texture", "score": 74}], "concerns": [{"name": "Acne", "score": 53}], "analysis_sources": ["cnn"]}	\N	\N	2026-05-05 16:05:41.674916
\.


--
-- TOC entry 5163 (class 0 OID 84803)
-- Dependencies: 247
-- Data for Name: articles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.articles (article_id, article_name, article_text, article_date, photos, article_name_en, article_name_kk, article_text_en, article_text_kk) FROM stdin;
5	Безводная тональная основа: инновации и преимущества для чувствительной кожи.	Безводные составы - это не только тенденция, связанная с устойчивостью и концентрацией активных веществ, но и идеальный вариант для тех, кто страдает от проблем с кожей, таких как акне, атопический дерматит, себорейный дерматит или псориаз. Кожа людей, страдающих этими заболеваниями, часто не переносит увлажнения и присутствия воды, что может усугубить воспаление или шелушение. Вот почему безводные тональные кремы особенно подходят для таких людей.\n\nНиже мы рассмотрим преимущества и способы применения безводных тональных кремов.\n\nБезводные фундаменты, в отличие от традиционных, не содержат воды, которая обычно составляет основу большинства жидких фундаментов. Этот тип тонального крема часто используется в твердых формулах, пудрах или бальзамах, в состав которых входят такие ингредиенты, как натуральные масла, растительные жиры и минеральные присыпки, которые обеспечивают покрытие и уход за кожей.\n\nПри повышенной чувствительности или патологических состояниях кожи вода может еще больше ослабить кожный барьер, делая кожу более склонной к раздражениям и воспалениям. Для продуктов, содержащих воду, часто также требуются консерванты, предотвращающие размножение бактерий, но эти ингредиенты, такие как парабены и спирты, могут оказывать агрессивное воздействие на и без того поврежденную кожу. Безводные составы, исключающие воду, уменьшают потребность в консервантах и вызывают меньшее раздражение.\n\nБезводные основы содержат питательные компоненты, такие как натуральные масла, которые увлажняют и защищают кожу без добавления воды. Эти ингредиенты помогают успокоить кожу, улучшают защитный барьер и уменьшают ощущение сухости и зуда, которые часто возникают при таких заболеваниях, как псориаз или атопический дерматит.\n\nНатуральные масла, такие как масло ши, содержащиеся в безводных основах, оказывают смягчающее действие, помогая коже оставаться мягкой и умиротворенной.\n\nБезводная основа обеспечивает более длительный срок службы и лучшую стойкость, так как она менее восприимчива к бактериям и плесени. Консерванты не требуются.\n\nБезводные основы обеспечивают естественное, легко наносимое покрытие, которое легко ложится на кожу благодаря кремовой или пудровой текстуре.\n\nЗащитная пленка, создаваемая маслами, помогает изолировать кожу от раздражающих внешних факторов.\n\nБезводные тональные кремы не только защищают кожу, но и легко наносятся и адаптируются к различным потребностям в покрытии. Это делает их универсальным решением для тех, кто ищет нежный и безопасный макияж. Они не содержат раздражающих веществ и идеально сочетаются с процедурами ухода за чувствительной кожей, что делает их разумным выбором для тех, кому необходимо избегать воды и потенциально вредных ингредиентов.\n\nИспользование безводных тональных кремов особенно рекомендуется тем, кто страдает хроническими кожными заболеваниями или имеет реактивную кожу. Они являются отличной альтернативой не только для ежедневного макияжа, но и для поддержания здоровья кожи на длительный срок, сводя к минимуму риск раздражения и обеспечивая больший комфорт для более нежной кожи.\n\nБезводная основа - идеальный выбор для тех, кто хочет получить натуральный, стойкий макияж, который бережно относится к коже и окружающей среде.\n\nОтличным примером безводного тонального крема для чувствительной кожи является Argillina Skin Color. Разработанный специально для людей с реактивной кожей, склонной к таким проблемам, как акне, периоральный дерматит и другие формы дерматита, крем Argillina Skin Color не содержит воды и консервантов, гарантируя безопасность и мягкость даже самой проблемной коже.\n\nArgillina Skin Colour от MOST идеально воплощает безводный подход к тональному крему: уход, защита и естественный внешний вид - все это в продукте, который безопасен для кожи и экологичен для окружающей среды.	2025-07-20 14:20:35.102056	{"images": ["/static/article_uploads/0f5f9346-8c14-4ad4-9bcc-d22b0ddfb890.webp"]}	Anhydrous Foundation: Innovation and Benefits for Sensitive Skin	Sýsyz negiz: sezimtal terige arnalǵan ınovasıalar men artyqshylyqtar.	Anhydrous formulations are not only a trend related to sustainability and concentration of actives, but also an ideal option for those suffering from skin problems, such as acne, atopic dermatitis, seborrhoeic dermatitis or psoriasis. The skin of those suffering from these conditions often cannot tolerate moisture and the presence of water, which can worsen inflammation or flaking. This is why anhydrous foundations are particularly suitable for these people.\n\nBelow, we take a look at the advantages and uses of anhydrous foundations.\n\nAnhydrous foundations, unlike traditional foundations, do not contain water, which usually forms the base of most liquid foundations. This type of foundation is often found in solid, powder or balm formulas, using ingredients such as natural oils, vegetable butters, and mineral powders to give coverage and care to the skin.\n\nIn hypersensitive or pathological skin conditions, water can further weaken the skin barrier, making the skin more prone to irritation and inflammation. Products containing water often also require preservatives to prevent the proliferation of bacteria, but these ingredients, such as parabens and alcohols, can be aggressive on already compromised skin. Anhydrous formulations, by eliminating water, reduce the need for preservatives and are less irritating.\n\nAnhydrous foundations contain nourishing bases such as natural oils and butter, which provide moisture and protection to the skin without adding water. These ingredients help soothe the skin, improve the protective barrier and reduce the feeling of dryness and itchiness often present in conditions such as psoriasis or atopic dermatitis.\n\nNatural oils, such as shea butter, present in anhydrous foundations provide an emollient effect, helping the skin to remain soft and soothed.\n\nWithout water, the product has a longer life and better stability, as it is less susceptible to bacteria and mould. No preservatives are required.\n\nAnhydrous foundations offer a natural, adjustable finish that blends easily into the skin thanks to their creamy or powder texture.\n\nThe protective film created by the oils helps to isolate the skin from irritating external agents.\n\nIn addition to protecting the skin, anhydrous foundations are easy to apply and adjustable for different coverage needs. This makes them a versatile solution for those seeking gentle and safe make-up. They are formulated without irritating agents and integrate perfectly with skincare routines specifically for sensitive skin, making them a conscious choice for those who need to avoid water and potentially harmful ingredients.\n\nThe use of anhydrous foundations is particularly recommended for those who suffer from chronic skin conditions or have reactive skin. They are an excellent alternative not only for daily make-up, but also to support long-term skin health by minimising the risk of irritation and providing greater comfort for more delicate skin.\n\nAnhydrous foundations are an ideal choice for those who want natural, long-lasting make-up that respects the skin and the planet.\n\nAn excellent example of an anhydrous foundation for sensitive skin is Argillina Skin Color. Formulated specifically for those with reactive skin prone to problems such as acne, perioral dermatitis and other forms of dermatitis, Argillina Skin Color is formulated without water or preservatives, guaranteeing safety and gentleness even on the most problematic skin.\n\nArgillina Skin Colour by MOST perfectly embodies the anhydrous foundation approach: care, protection and a natural look, all in a product that is safe for the skin and sustainable for the environment.	\N
7	СЕРА И САЛИЦИЛОВАЯ КИСЛОТА: натуральное выигрышное сочетание.	СЕРА И САЛИЦИЛОВАЯ КИСЛОТА: естественная выигрышная комбинация\n\nСерно-салициловая мазь на протяжении последнего столетия была основой местной дерматологической терапии. Сера и салициловая кислота - это два компонента с долгой историей применения в области дерматологии, благодаря своим уникальным свойствам, которые позволяют эффективно лечить различные кожные заболевания, включая себорейный дерматит, псориаз и периоральный дерматит. Однако, несмотря на свою эффективность, мазь постепенно вышла из употребления с появлением современных препаратов, таких как кортикостероиды и противогрибковые препараты.\n\nВозрождение классики: от мази к крему\n\nВ связи с возобновлением интереса к более натуральным и менее инвазивным методам лечения происходит переоценка традиционных активных ингредиентов, таких как сера и салициловая кислота. Эти натуральные компоненты известны своими полезными свойствами при лечении различных кожных заболеваний, и современные дерматологи часто отдают им предпочтение из-за меньшей частоты побочных эффектов, чем у многих синтетических препаратов. В отличие от местных кортикостероидов, которые при длительном применении могут привести к таким побочным эффектам, как привыкание, истончение кожи и повышенный риск инфицирования, препараты серы и салициловой кислоты являются безопасным средством для длительного применения.\n\nСалициловая кислота, бета-гидроксикислота, известная своими отшелушивающими и противовоспалительными свойствами, способствует регенерации клеток и улучшает общий вид кожи, что делает ее идеальной для лечения воспалительных процессов и укрепления здоровья кожи.\n\nСвойства серы в косметике\n\nСера известна своими антибактериальными и кератолитическими свойствами. Это означает, что она может помочь уменьшить бактериальную колонизацию кожи и способствовать отшелушиванию омертвевших клеток. Кроме того, сера обладает противогрибковыми свойствами, что делает ее полезной при лечении грибковых инфекций кожи.\n\nСинергия серы и салициловой кислоты\n\nВ сочетании сера и салициловая кислота действуют синергически, усиливая свои полезные свойства:\n\nКрем MOST 2S: инновации и традиции в уходе за кожей\n\nВ большинстве средств по уходу за кожей ответом на эту потребность является крем 2S, усовершенствованная формула которого использует силу сверхчистой серы и салициловой кислоты. Этот крем отличается стойкостью и полностью не содержит вазелина, что делает его идеальным для косметического лечения широкого спектра дерматологических заболеваний, таких как себорейный дерматит, псориаз, дисгидроз и розацеа.	2026-01-12 10:20:30.102056	{"images": ["/static/article_uploads/ac0823aa-8b7e-4dac-a954-54d6ac10289c.webp"]}	SULFUR AND SALICYLIC ACID: the natural winning combination	Kúkirt jáne salısıl qyshqyly: tabıǵı jeńimpaz kombınasıasy.	SULFUR AND SALICYLIC ACID: the natural winning combination\n\nSulfur Salicylic ointment has been, throughout the last century, a mainstay of topical dermatological therapy. Sulfur and Salicylic Acid are two components with a long history in the field of dermatology due to their distinctive properties capable of offering effective treatment for various skin problems, including seborrheic dermatitis, psoriasis, and perioral dermatitis. However, despite its effectiveness, ointment has gradually fallen into disuse with the introduction of modern drugs such as corticosteroids and antifungals.\n\nThe Rebirth of a Classic: from Ointment to Cream\n\nWith a renewed interest in more natural and less invasive treatments, historical active ingredients such as Sulfur and Salicylic Acid are being reevaluated. These natural components are known for their beneficial properties in treating various skin disorders and are often preferred by modern dermatologists because of their lower incidence of side effects than many synthetic drugs. Unlike topical corticosteroids, which can lead to side effects such as  addiction , skin thinning, and increased risk of infection with long-term use, Sulfur and Salicylic Acid treatments offer a safe solution for long-term use.\n\nSalicylic Acid, a beta-hydroxy acid known for its exfoliating and anti-inflammatory properties, facilitates cell regeneration and improves the overall appearance of the skin, making it ideal for treating inflammatory conditions and promoting skin health.\n\nProperties of Sulfur in Cosmetics\n\nSulfur is known for its antibacterial and keratolytic properties. This means it can help reduce bacterial colonization on the skin and promote exfoliation of dead skin cells. In addition, Sulfur has antifungal properties, making it also useful in treating fungal infections of the skin.\n\nSynergy of Sulfur and Salicylic Acid\n\nWhen combined, sulfur and salicylic acid work synergistically to amplify their benefits:\n\nMOST 2S Cream: Innovation and Tradition in Skin Care\n\nMOST Skincare’s answer to this need is 2S Cream, an advanced formulation that harnesses the power of ultra-pure Sulfur and Salicylic Acid. This cream is distinguished by being evanescent and completely vaseline-free, making it ideal for the cosmetic treatment of a wide range of dermatological conditions such as seborrheic dermatitis, psoriasis, dyshidrosis and acne rosacea.	Kükirt pen salitsil qyşqyly: tabiği ūtymdy kombinatsiia\n\nKükirt-salitsildi jaqpa ötken ğasyrda jergilikti dermatologiialyq terapiianyñ negizi boldy. Kükirt jäne salitsil qyşqyly ärtürli teri aurularyn, sonyñ işinde seboreialyq dermatit, psoriaz jäne perioraldy dermatitterdi tiimdi emdei alatyn biregei qasietterine bailanysty dermatologiia salasynda ūzaq uaqyt qoldanu tarihy bar eki ingredient bolyp tabylady. Degenmen, onyñ tiimdiligine qaramastan, jaqpa kortikosteroidtar men antimikrobty siiaqty zamanaui preparattardyñ paida boluymen birtindep qoldanystan şyqty.\n\nKlassikany jañğyrtu: jaqpadan kremge deiin\n\nTabiği jäne az invazivti emdeu ädisterine degen qyzyğuşylyqtyñ artuyna bailanysty kükirt jäne salitsil qyşqyly siiaqty dästürli belsendi ingredientter qaita bağalanuda. Būl tabiği ingredientter ärtürli teri aurularyn emdeudegi paidaly qasietterimen tanymal jäne köptegen sintetikalyq preparattarğa qarağanda janama äserlerdiñ az boluyna bailanysty zamanaui dermatologtar jii tañdaidy. Ūzaq uaqyt boiy qoldanğanda täueldilik, teriniñ jūqaruy jäne infektsiia qaupiniñ joğarylauy siiaqty janama äserlerge äkelui mümkin jergilikti kortikosteroidtardan aiyrmaşylyğy, kükirt pen salitsil qyşqylynan jasalğan önimder ūzaq merzimdi paidalanu üşin qauipsiz.\n\nSalitsil qyşqyly, qabyrşaqtandyratyn jäne qabynuğa qarsy qasietterimen tanymal beta-gidroksi qyşqyly, jasuşa regeneratsiiasyna yqpal etedi jäne teriniñ jalpy körinisin jaqsartady, būl qabynudy emdeuge jäne teri densaulyğyn jaqsartuğa öte yñğaily etedi.\n\nKosmetikadağy kükirttiñ qasietteri\n\nKükirt öziniñ bakteriiağa qarsy jäne keratolitikalyq qasietterimen tanymal. Būl teriniñ bakteriialyq kolonizatsiiasyn azaituğa jäne öli teri jasuşalarynyñ qabyrşaqtanuyn jaqsartuğa kömektesetinin bildiredi. Sonymen qatar, kükirttiñ sañyrauqūlaqtarğa qarsy qasietteri bar, būl ony teriniñ sañyrauqūlaq infektsiialaryn emdeude paidaly etedi.\n\nKükirt pen salitsil qyşqylynyñ sinergiiasy\n\nKükirt pen salitsil qyşqyly kombinatsiiada sinergetikalyq äser etip, olardyñ paidaly qasietterin jaqsartady:\n\nKrem MOST 2S: teri kütimindegi innovatsiialar men dästürler\n\nBūl qajettilikke teri kütiminiñ köpşiliginiñ jauaby 2S kremi bolyp tabylady, ol ultra taza kükirt pen salitsil qyşqylynyñ küşin biriktiretin jetildirilgen formula. Būl krem ūzaqqa sozylady jäne tolyğymen vazelinsiz, ony seboreialyq dermatit, psoriaz, dişidroz jäne rozatsea siiaqty dermatologiialyq jağdailardyñ keñ spektrin kosmetikalyq emdeu üşin öte qolaily etedi.
3	Чувствительная кожа головы и здоровые волосы: сила нежности	От правильного выбора шампуня до идеальной маски: как восстановить баланс кожи головы и волос с помощью мягкого и бережного подхода.\n\nЗуд, сухость, покраснение или ощущение стянутости после мытья?\nВозможно, у вас чувствительная кожа головы — заболевание, которое встречается чаще, чем вы думаете.\n\nПричин этому много: стресс, перепады температур, загрязнение окружающей среды, слишком высокая температура при укладке или использование слишком агрессивных шампуней.\n\nКожа головы — это живая кожа, богатая нервными окончаниями и сальными железами, и, как и кожа на лице, нуждается в балансе и бережном отношении.\n\n💡 Знаете ли вы, что кожа головы - это живая кожа, богатая нервными окончаниями и сальными железами.…\nВ среднем на коже головы находится более 100 000 волосяных фолликулов, из каждого из которых в течение жизни может образоваться до 20 волосков.\nЗдоровье волос - залог сильных и блестящих волос.\n\nЧтобы воспользоваться щадящим шампунем, не обязательно иметь чувствительную кожу головы.\nЭти формулы разработаны с учетом естественного защитного барьера кожи, предотвращающего потерю необходимых липидов.\n\nПоверхностно-активные вещества растительного происхождения (такие как кокоилглутамат натрия или метиллауроилтаурат) очищают кожу без раздражения;\n\nФизиологический уровень рН (около 5) для сохранения микробиоты кожи головы;\n\nУспокаивающие и увлажняющие компоненты, такие как пантенол;\n\nФормула с минимальным содержанием спирта, силиконов и отдушек.\n\n Развенчаем мифы\nБольше пены ≠ лучшее очищение.\nМягкие шампуни меньше пенятся, потому что в них используются более мягкие поверхностно—активные вещества, но при этом они очищают более эффективно и с большим уважением к вашей коже и волосам.\n\nПосле очищения ваши волосы нуждаются в восстановлении.\nДаже при использовании самого мягкого шампуня часть естественной защитной пленки волос удаляется — вот тут-то и пригодится маска.\nЭти процедуры действуют как интенсивный бальзам, уплотняя кутикулу, удерживая влагу и защищая волосы от внешних воздействий, таких как солнце, загрязнение окружающей среды и жара.\n\nНаиболее эффективные маски сочетают в себе питательные и смягчающие вещества, которые укрепляют внутреннюю структуру волос, возвращая им эластичность и блеск.\nФормулы, богатые маслами и растительными экстрактами, такими как масло ши, и функциональными активными веществами, такими как пантенол, помогают предотвратить сухость и ломкость, а кондиционирующие компоненты, такие как хлорид цетримония, делают волосы более мягкими и за ними легче ухаживать.\n\nОбладательницы чувствительной кожи головы могут наносить маски только по всей длине, оставляя их на несколько минут: это простое действие, которое со временем имеет большое значение.\n\n💭 Научный интерес\nВолосы — это не живая ткань, они не могут по-настоящему “заживать”, но их можно заметно восстановить и защитить от будущих повреждений.\nПоследовательность процедур важнее, чем случайные.\n\nХороший уход за чувствительной кожей головы начинается с небольших, осознанных движений.:\n\nИспользуйте чуть теплую воду, но не слишком горячую.\n\nСлегка помассируйте кончиками пальцев (ни в коем случае не ногтями!).\n\nОграничьте использование прямых солнечных лучей: фены и выпрямители могут раздражать кожу головы и пересушивать волосы.\n\n⠀⠀ А вы знали?…\nВ среднем женщины тратят на уход за волосами около двух часов в неделю.\nЭто драгоценное время, которое в сочетании с правильными продуктами и щадящими привычками может стать настоящим моментом благополучия.\n\nВыбор продуктов, в состав которых входят натуральные ингредиенты и мягкие поверхностно—активные вещества, - это не просто тенденция, это способ позаботиться о себе и окружающей среде.\nСбалансированная кожа головы со временем делает волосы более сильными, блестящими и эластичными.\n\nШампунь Gentile от MOST Skincare создан для тех, кто стремится к эффективному и в то же время бережному очищению.\nОн содержит более 97% натуральных ингредиентов и содержит поверхностно-активные вещества растительного происхождения, такие как кокоилглутамат натрия и метиллауроилтаурат, отобранные за их способность к биологическому разложению и совместимость с кожей.\nФормула обогащена гуаргидроксипропилтримонийхлоридом, натуральным кондиционирующим средством, улучшающим расчесываемость, и гептил-ундециленатом, природной альтернативой силикон, которая делает волосы мягкими и блестящими.\n\nНежный, легкий и сбалансированный, он идеально подходит для частого мытья и ухода за чувствительной кожей головы.\nЭто небольшой ежедневный ритуал, который очищает, успокаивает и бережет кожу.\n\nМаска Meravigliosa — это второй шаг, позволяющий оживить и укрепить волосы любого типа, особенно сухие, поврежденные или вьющиеся.\nКремовая текстура крема обволакивает волосы, мгновенно возвращая им мягкость и блеск благодаря смеси натуральных активных ингредиентов:\n\nМасло ши, которое образует защитную пленку на волосах, предотвращая обезвоживание и защищая их от вредного воздействия окружающей среды, такого как загрязнение окружающей среды, воздействие ультрафиолета и термическая укладка;\n\nПантенол, который проникает в стержень волоса, повышая его прочность и помогая предотвратить ломкость;\n\nХлорид цетримония, который уменьшает завивание и делает волосы более гладкими, за ними легче ухаживать, и они заметно блестят.\n\nИдеально подходит для частого использования: не утяжеляет волосы и возвращает им жизненную силу, мягкость и сияние.	2024-03-24 14:23:35.102056	{"images": ["/static/article_uploads/84141d31-a237-408e-8314-6bcb0181bedb.webp"]}	Sensitive scalp and healthy hair: the power of gentleness	Sezimtal bas terisi jáne saý shash: náziktik kúshi	From choosing the right shampoo to finding the perfect mask: how to restore balance to your scalp and hair with a softer, more mindful approach.\n\nItching, dryness, redness, or a tight feeling after washing?\nYou might be dealing with a sensitive scalp — a condition that’s more common than you think.\n\nThe causes are many: stress, temperature changes, pollution, excessive heat styling, or overly aggressive shampoos.\n\nYour scalp is living skin — rich in nerve endings and sebaceous glands — and, just like the skin on your face, it needs balance and respect.\n\n💡 Did you know…\nThe scalp contains on average over 100,000 hair follicles, and each one can produce up to 20 hairs over a lifetime.\nIts health is the key to strong, shiny hair.\n\nYou don’t need to have a sensitive scalp to benefit from a gentle shampoo.\nThese formulas are designed to respect the skin’s natural protective barrier, preventing it from being stripped of essential lipids.\n\nPlant-based surfactants (like Sodium Cocoyl Glutamate or Methyl Lauroyl Taurate) that cleanse without irritation;\n\nA physiological pH (around 5) to preserve the scalp’s microbiota;\n\nSoothing and moisturizing agents, such as Panthenol;\n\nMinimal formulas, free from harsh alcohols, silicones, or heavy fragrances.\n\n✨ Myth to debunk\nMore foam ≠ better cleansing.\nGentle shampoos lather less because they use milder surfactants — yet they clean more effectively and with greater respect for your skin and hair.\n\nAfter cleansing, your hair needs a moment of reconstruction and rebalancing.\nEven with the gentlest shampoo, part of the hair’s natural protective film is removed — that’s where the mask comes in.\nThese treatments act as an intensive balm, sealing the cuticle, locking in moisture, and shielding the hair from environmental stressors such as sun, pollution, and heat.\n\nThe most effective masks combine nourishing and emollient agents that strengthen the internal structure of the hair, restoring elasticity and shine.\nFormulas rich in butters and plant oils — like shea butter — and functional actives such as panthenol help prevent dryness and breakage, while conditioning ingredients like cetrimonium chloride make the hair softer and easier to manage.\n\nThose with a sensitive scalp can apply masks only to the lengths, leaving them on for a few minutes: a simple gesture that makes a big difference over time.\n\n💭 Scientific curiosity\nHair isn’t a living tissue — it can’t truly “heal,” but it can be visibly repaired and protected from future damage.\nConsistency matters more than occasional treatments.\n\nA good routine for sensitive scalps starts with small, mindful gestures:\n\nUse lukewarm water, never too hot.\n\nMassage gently with your fingertips (never your nails!).\n\nLimit direct heat: blow-dryers and straighteners can irritate the scalp and dry out the hair.\n\n⏱️ Did you know…\nOn average, women spend nearly two hours a week caring for their hair.\nIt’s precious time that can become a true moment of wellbeing when paired with the right products and gentle habits.\n\nChoosing products formulated with natural ingredients and mild surfactants isn’t just a trend — it’s a way to care for yourself and the environment.\nA balanced scalp produces stronger, shinier, and more resilient hair over time.\n\nShampoo Gentile by MOST Skincare is made for those who seek effective yet respectful cleansing.\nWith over 97% naturally derived ingredients, it features plant-based surfactants like Sodium Cocoyl Glutamate and Methyl Lauroyl Taurate, selected for their biodegradability and skin compatibility.\nThe formula is enriched with Guar Hydroxypropyltrimonium Chloride, a natural conditioning agent that improves combability, and Heptyl Undecylenate, a natural alternative to silicones that leaves hair soft and shiny.\n\nDelicate, lightweight, and balanced, it’s ideal for frequent washing and for sensitive scalps.\nA small daily ritual that cleanses, soothes, and respects.\n\nMaschera Meravigliosa is the second step — a moment to revive and enhance all hair types, especially dry, damaged, or frizzy hair.\nIts creamy texture envelops the hair fiber, instantly restoring softness and shine, thanks to a blend of natural active ingredients:\n\nShea butter, which forms a protective film over the hair, preventing dehydration and shielding it from environmental damage such as pollution, UV exposure, and heat styling;\n\nPanthenol, which penetrates the hair shaft, improving its strength and helping to prevent breakage;\n\nCetrimonium chloride, which reduces frizz and leaves hair smoother, easier to manage, and visibly shinier.\n\nPerfect for frequent use: it doesn’t weigh the hair down and brings back vitality, softness, and luminosity.	\N
4	Правда об увлажнении кожи: все, что вам нужно знать.	Увлажнение - один из важнейших аспектов поддержания здоровья, сияния и молодости кожи. Но как много путаницы возникает в этом вопросе?\nПейте больше воды, используйте много крема, подолгу принимайте душ… то, что кажется “увлажняющим”, не всегда является таковым. Увлажнение кожи - гораздо более сложный и деликатный процесс: оно связано со способностью кожи удерживать и регулировать уровень влаги в самых поверхностных и глубоких слоях, оставаться эластичной, сияющей и защищенной.\n\nВот несколько истин (и ложных мифов), которые стоит знать.\n\nЭто может показаться парадоксальным, но вода для душа, особенно горячая и продолжительная, может способствовать обезвоживанию кожи.\n\nНа самом деле вода растворяет и удаляет естественные липиды, которые образуют защитную гидролипидную пленку кожи, способствуя потере влаги.\n\nПринимайте короткий душ с чуть теплой водой. И, прежде всего, сразу после этого наносите увлажняющие средства, чтобы восстановить кожный барьер и удержать влагу в тканях.\n\nРаспространенная ошибка - думать, что чем больше средства, тем больше влаги. На самом деле, чрезмерное нанесение может привести к закупорке пор и снижению эффективности ухода за кожей.\n\n выбирайте качественные средства и наносите их в нужном количестве. Хорошо сбалансированные формулы, богатые смягчающими и увлажняющими компонентами, действительно приносят пользу.\n\nДостаточное количество воды, безусловно, важно для общего состояния здоровья, но этого недостаточно для того, чтобы кожа сияла и была увлажненной.\n\nКак объясняют дерматологи, вода, которую мы пьем, улучшает кровоток и обменные процессы, но не может быть “непосредственно направлена” на поверхность кожи.\n\n? увлажнение кожи требует сочетания нескольких стратегий: сбалансированного питания, правильного образа жизни и целенаправленного ухода за кожей с использованием средств местного применения, которые улучшают увлажнение кожи и предотвращают ее испарение.\n\nДля здоровой, увлажненной кожи важно избегать веществ, которые могут повредить кожный барьер, таких как алкоголь и парфюмерия.\n\n?отдавайте предпочтение косметике, состав которой отличается мягкостью и хорошей переносимостью.\n\nНаучно доказано, что обезвоженная кожа стареет быстрее.\n\n? поддержание хорошего увлажнения кожи не только улучшает ее внешний вид, но и замедляет признаки старения.\n\nДля поддержания надлежащего увлажнения кожи большинство средств по уходу за кожей предлагают два специальных состава:\n\nВ случаях повышенной сухости, дерматита, псориаза или после лечения коже может потребоваться более целенаправленная поддержка. Вот тут-то и пригодятся увлажняющие мази. Мази представляют собой безводные составы на основе маслянистых веществ, которые образуют защитный барьер на поверхности кожи, идеально подходящий для удержания влаги и защиты сухой или раздраженной кожи. Кремы, с другой стороны, представляют собой более легкие и легко впитывающиеся водно-масляные эмульсии. В состав увлажняющих мазей входят растительные полимеры, способные вытягивать воду, уже присутствующую в глубоких слоях кожи, и распределять ее по роговому слою. Кроме того, они не проникают в кожу, не закупоривают поры и не вызывают появления угрей.\n\nЧрезвычайно смягчающая мазь: для очень сухой и обезвоженной кожи. Благодаря растительным полиглицеринам и другим активным ингредиентам, таким как лауроиллизин и каолин, она удерживает воду в роговом слое и повышает эластичность кожи, не вызывая угревой сыпи и не закупоривая поры.	2025-06-27 14:23:35.102056	{"images": ["/static/article_uploads/7c0c4dc6-0ea9-4914-b425-98d27f2a5e7a.webp"]}	The truth about skin hydration: everything you need to know	Terini ylǵaldandyrý týraly shyndyq: Siz bilýińiz kerek barlyq nárse.	Moisturising is one of the most important aspects of maintaining healthy, radiant and youthful skin. But how much confusion is there on the subject?\nDrinking more water, using lots of cream, taking long showers… what looks “moisturising” is not always so. Skin hydration is a much more complex and subtle process: it concerns the skin’s ability to maintain and regulate water in its most superficial and deepest layers, to stay elastic, glowing and protected.\n\nHere are some truths (and false myths) worth knowing.\n\nIt may sound paradoxical, but shower water, especially if it is hot and prolonged, can contribute to dehydration of the skin.\n\nWater, in fact, dissolves and removes the natural lipids that form the skin’s protective hydrolipidic film, favouring moisture loss.\n\n? prefer short showers with lukewarm water. And above all, apply moisturising products immediately afterwards to restore the skin barrier and retain water in the tissues.\n\nA frequent mistake is to think that more product equals more moisture. In reality, applying too much can clog pores and compromise the effectiveness of skincare.\n\n? choose quality products and apply the right amount. Well-balanced formulas, rich in emollient and moisturising actives, really do make a difference.\n\nDrinking enough is obviously essential for general health, but it is not enough to ensure a glowing, moisturised skin.\n\nAs dermatologists explain, the water we drink improves blood flow and metabolic processes, but cannot be “directly sent” to the surface of the skin.\n\n? moisturising the skin requires a mix of strategies: balanced diet, correct lifestyle and targeted skincare with topical products that improve skin hydration and prevent its evaporation.\n\nFor healthy, moisturised skin, it is essential to avoid substances that can damage the skin barrier, such as alcohol and perfumes.\n\n?prefer cosmetics formulated to be gentle and well tolerated.\n\nIt is scientifically proven: dehydrated skin ages faster.\n\n? keeping the skin well moisturised not only improves its appearance, but slows down the signs of ageing.\n\nTo support proper skin hydration, MOST Skincare offers two specific formulations:\n\nIn cases of extreme dryness, dermatitis, psoriasis or post-treatment, the skin may need more targeted support. This is where self-hydrating ointments come in. Ointments are anhydrous (water-free) formulations based on oily substances that form a protective barrier on the skin surface, ideal for retaining moisture and protecting dry or irritated skin. Creams, on the other hand, are lighter and more easily absorbed water-oil emulsions. Self-moisturising ointments make use of plant polymers capable of drawing water already present in the deeper layers of the skin and distributing it to the stratum corneum. Moreover, they do not penetrate the skin, do not occlude pores and do not generate blackheads.\n\nExtreme Emollient Ointment: for very dry and dehydrated skin. Thanks to plant polyglycerins and other active ingredients such as Lauroyl Lysine and Kaolin, it retains water in the stratum corneum and improves skin elasticity, without being comedogenic or occlusive.	\N
8	Макияж без макияжа: когда уход за кожей выходит на первый план.	В бурлящем мире красоты одна тенденция, похоже, выделяется своей способностью сочетать естественность и заботу о себе: макияж без макияжа. Этот подход, при котором во главу угла ставится максимально естественный внешний вид, набирает обороты, раскрывая новую концепцию красоты, в которой уход за кожей играет ключевую роль.\n\nБез макияжа - это не просто техника нанесения макияжа; это философия, которая прославляет естественную красоту, сводя к минимуму использование видимых косметических средств и подчеркивая здоровую, сияющую кожу.\n\nНастоящее волшебство без макияжа заключается в уходе за кожей. Здоровый, ухоженный цвет лица - идеальная основа для такого образа. Поэтому акцент делается не на маскировке недостатков, а на профилактике и лечении с помощью целенаправленных процедур по уходу за кожей и использования качественных продуктов, которые питают, увлажняют и защищают кожу. Такой подход не только улучшает внешний вид, но и способствует долгосрочному здоровью кожи.\n\nВ основе тренда на косметику без макияжа лежит компания Most Skincare, которая является пионером в области средств по уходу за кожей, которые не только украшают, но и оздоравливают ее. Философия большинства средств по уходу за кожей идеально соответствует сути этого движения, предлагая решения, которые подчеркивают естественную красоту и при этом сохраняют здоровье кожи.\n\nОтказ от макияжа - это нечто большее, чем просто тенденция; это движение, отражающее культурный сдвиг в сторону признания и прославления естественной красоты. В основе этого движения лежит вера в то, что забота о своей коже - это первый и самый важный шаг на пути к красоте. Это свидетельствует о растущем осознании важности ухода за кожей не только как части косметической процедуры, но и как ключевого элемента целостного подхода к хорошему самочувствию.\n\nВ этом контексте уход за кожей - это не просто подготовка к нанесению макияжа, он приобретает первостепенное значение.\n\nКомпания Most Skincare позиционирует себя в авангарде тенденции "без макияжа", предлагая продукты, которые отвечают растущему спросу на косметику, обладающую целебными свойствами и бережно относящуюся к природе кожи. С помощью своих продуктов Most Skincare доказывает, что можно достичь естественной красоты, не жертвуя качеством и эффективностью.\n\nЭтот продукт предназначен для борьбы с загрязнениями, благодаря своей формуле, которая очищает кожу, идеально подготавливая ее к естественному внешнему виду без пятен.\n\nGlicosal - идеальный помощник для тех, кто стремится свести к минимуму использование косметики, обеспечивая чистую и здоровую основу.\n\nДля тех, кто ищет легкое покрытие, не утяжеляющее кожу, Argillina Skin Color - идеальный выбор.\n\nЭта легкая минеральная основа обеспечивает естественное покрытие, которое не только улучшает внешний вид кожи, но и сохраняет ее здоровой и дышащей.\n\nМинеральная пудра Sun Clay с SPF 15 и UVAPF PA+++ не только помогает контролировать блеск, создавая естественный матовый эффект, но и защищает кожу от вредных ультрафиолетовых лучей.\n\nЕго легкая формула позволяет коже дышать, сохраняя ее защищенной и безупречной в течение всего дня.\n\nОчищение кожи является важнейшим элементом косметического ухода.\n\nЭвдермическая очищающая основа, обогащенная ингредиентами, которые сохраняют влажность и мягкость кожи, мягко удаляет загрязнения и следы макияжа. Также идеально подходит для чувствительной кожи.	2024-08-29 14:23:35.102056	{"images": ["/static/article_uploads/1fdc9dcd-2538-4cfb-856e-59e12ba4b848.webp"]}	Make-Up No Make-Up: when Skincare takes center stage.	Makıajsyz Makıaj: teri kútimi birinshi orynǵa shyqqan kezde.	In the buzzing world of beauty, one trend seems to stand out for its ability to merge together naturalness and self-care: no-make-up make-up. This approach, which prioritizes looking as natural as possible, is gaining ground, revealing a new concept of beauty where skincare plays a key role.\n\nNo make-up is not simply a make-up technique; it is a philosophy that celebrates natural beauty, minimising the use of visible cosmetic products and emphasising healthy, radiant skin.\n\nThe real magic behind no make-up lies in skin care. A healthy, well-groomed complexion is the ideal canvas for this type of look. The focus therefore shifts from covering imperfections to prevention and treatment, through targeted skincare routines and the use of quality products that nourish, moisturise and protect the skin. This approach not only improves the appearance but also promotes the long-term health of the skin.\n\nAt the heart of the no make-up make-up trend, Most Skincare emerges as a pioneer, with its dedication to products that not only beautify but heal the skin. Most Skincare’s philosophy aligns perfectly with the essence of this movement, offering solutions that enhance natural beauty while maintaining healthy skin.\n\nNo make-up is more than just a trend; it is a movement that reflects a cultural shift towards the acceptance and celebration of natural beauty. At the heart of this movement is the belief that taking care of one’s skin is the first and most important step towards beauty. This demonstrates a growing awareness of the importance of skincare, not only as part of a beauty routine, but as a key element of a holistic approach to well-being.\n\nIn this context, skincare is not just a preparation for make-up, but becomes the absolute star.\n\nMost Skincare positions itself at the forefront of the no-make-up-make-up trend, offering products that meet the growing demand for cosmetics that are both healing and respectful of the skin’s inherent nature. With its products, Most Skincare proves that it is possible to embrace natural beauty without sacrificing quality and effectiveness.\n\nThis product is designed to fight impurities with its formula that purifies the skin, perfectly preparing it for a natural, blemish-free appearance.\n\nGlicosal is the ideal ally for those seeking to minimize the use of make-up, providing a clean, healthy base.\n\nFor those looking for a light coverage that does not weigh down the skin, Argillina Skin Color is the ideal choice.\n\nThis lightweight mineral foundation offers a natural finish that not only improves the appearance of the skin but also keeps it healthy and breathing.\n\nSun Clay a mineral powder with SPF 15 and UVAPF PA+++ not only helps control shine for a natural matte effect but also protects the skin from harmful UV rays.\n\nIts lightweight formula ensures that the skin can breathe, remaining protected and flawless all day long.\n\nA crucial element in the beauty routine is cleansing.\n\nEudermic Cleansing Base, enriched with ingredients that preserve skin’s moisture and softness, gently removes impurities and traces of make-up. Also ideal for sensitive skin.	\N
11	СТРЕСС: влияние на здоровье кожи	Кожа, являясь самым большим органом человеческого тела, чувствительна к воздействию психофизических нагрузок, как и другие части нашего тела.\nСпециалисты уже давно изучают взаимосвязь мозга и кожи, и было доказано, что стресс может воздействовать на гипоталамо-гипофизарно-надпочечниковую систему и вызывать высвобождение провоспалительных медиаторов из периферической нервной системы в клетки кожи.\nХотя стресс не является непосредственной причиной кожных заболеваний, он может усугубить симптомы или вызвать обострение хронических заболеваний.\nНиже приведены некоторые из основных дерматологических патологий, кожные проявления которых могут усугубляться в результате стресса:\n– Псориаз\n– Атопический дерматит\n– Себорейный дерматит\n– Розацеа\n– Угревая сыпь\n\nАкне - это воспалительное заболевание волосисто-сальных фолликулов на лице и туловище, которое может возникать в подростковом или более позднем возрасте. Оно вызывается различными причинами (гормональными, воспалительными и местными микробиологическими), включая стресс. При стрессе организм вырабатывает определенные гормоны, которые стимулируют работу сальных желез и волосяных фолликулов, что приводит к усилению воспалительного процесса на коже.\n\nСеборейный дерматит - это кожная сыпь, характеризующаяся шелушением или корками, вызывающими покраснение и зуд. Себорейная кожа (тип кожи, при котором секреция сальных желез превышает норму) очень чувствительна к физическому и психологическому стрессу, который может спровоцировать или поддерживать себорейный дерматит.\n\nПсориаз - очень сложное кожное заболевание с непредсказуемым поведением. Это может произойти в различных частях тела в любом возрасте.\nЭто может произойти в различных частях тела в любом возрасте. Это нарушение роста эпидермиса, приводящее к образованию утолщенных, часто воспаленных и зудящих кожных бляшек. Стресс является одним из факторов, которые могут повлиять на его течение.\n\nРозацеа, также известная как купероз, - это косметическое заболевание, характеризующееся покраснением и расширением кровеносных сосудов в области щек. Кожа, как правило, сухая, тонкая, чувствительная и легко раздражается. Те, кто страдает от розацеа, могут испытывать внезапное покраснение в ответ на смену температуры и холода, эмоциональные моменты или стресс.\n\nАтопический дерматит - хроническое рецидивирующее воспалительное заболевание кожи. Основным симптомом является зуд, при котором кожные поражения варьируют от легкой эритемы до эритродермии. Атопическим дерматитом могут страдать люди любого возраста, от детей до взрослых. Причиной является сильная генетическая предрасположенность, обусловленная семейным анамнезом. Его возникновению могут способствовать различные факторы, в том числе стресс. При стрессе зуд может усиливаться, запуская порочный круг, который приводит к расчесыванию и усугублению самого заболевания.\n\nСвязь между мозгом и здоровьем кожи - это область исследований, которая продолжает выявлять глубокое влияние стресса на состояние нашей кожи. Очевидно, что психологический стресс может усугубить или даже спровоцировать такие заболевания, как псориаз, атопический дерматит, себорейный дерматит, розацеа и угревая сыпь, усугубляя симптомы и негативно влияя на качество жизни.\n\nПеред лицом этих фактов становится очевидной наша ответственность перед собственным организмом, особенно в борьбе со стрессом. Важно понимать, что эффективное управление стрессом не только улучшает наше общее психическое и физическое самочувствие, но и уменьшает воспаление, что в значительной степени способствует здоровью нашей кожи. Это побуждает нас изучать и применять методы снижения стресса, такие как медитация, физические упражнения, правильное питание и, при необходимости, психологическая поддержка.\n\nВо все более беспокойном и стрессовом мире важно находить время и ресурсы для ухода за собой: здоровье кожи зависит не только от внешних процедур, но и от внутреннего равновесия и борьбы со стрессом.	2023-02-04 14:23:35.102056	{"images": ["/static/article_uploads/cd0e21c7-7fd3-42cf-a189-8c457c171aa4.webp"]}	STRESS: the impact on your skin health	STRESS: teriniń densaýlyǵyna áseri	Skin, being the largest organ of the human body, is sensitive to the effects of psycho-physical stress, just like other parts of our body.\nExperts have long studied how the brain and skin are interconnected, and it has been demonstrated that stress can act on the hypothalamic-pituitary-adrenal axis and induce the release of pro-inflammatory mediators from the peripheral nervous system to the skin cells.\nAlthough stress is not directly the cause of skin diseases, it can aggravate symptoms or cause the exacerbation of chronic conditions.\nBelow are some of the main dermatological pathologies with skin manifestations that can be worsened by stress:\n– Psoriasis\n– Atopic dermatitis\n– Seborrheic dermatitis\n– Rosacea\n– Acne\n\nAcne is an inflammatory disorder of the pilosebaceous follicles of the face and trunk and can occur in adolescence or later in adulthood. It is induced by various causes (hormonal, inflammatory, and local microbial), including stress. Under stress, the body tends to produce certain hormones that stimulate the sebaceous glands and hair follicles, leading to an increased inflammatory state of the skin.\n\nSeborrheic Dermatitis is a skin rash characterized by scaling or crusts causing redness and itching. Seborrheic skin (a type of skin where the secretion of sebaceous glands is above normal) is very sensitive to states of physical and psychological stress, which can trigger or maintain seborrheic dermatitis.\n\nPsoriasis is a very complex skin disease with unpredictable behaviors. It can occur in various parts of the body at any age.\nIt can occur in various parts of the body at any age. It is a disorder of epidermal growth, resulting in thickened, often inflamed, and itchy skin plaques. Stress is one of the factors that can influence its course.\n\nRosacea, also known as Couperose, is a cosmetic disorder characterized by redness and dilation of blood vessels in the cheek area. The skin is generally dry, thin, sensitive, and easily irritated. Those suffering from Rosacea may experience sudden redness in response to hot/cold changes, emotional moments, or stress.\n\nAtopic Dermatitis is a chronic recurrent inflammatory skin disease. Itching is the main symptom, with skin lesions ranging from mild erythema to erythroderma. Atopic dermatitis can affect individuals of any age, from children to adults. The cause is a strong genetic predisposition due to family history. Multiple factors can contribute to its onset, including stress. In cases of stress, itching can worsen, triggering a vicious cycle that leads to scratching and aggravating the disease itself.\n\nThe connection between the brain and skin health is a field of study that continues to reveal the profound impact of stress on our skin well-being. From conditions like psoriasis, atopic dermatitis, seborrheic dermatitis, rosacea, to acne, it is evident that psychological stress can exacerbate or even trigger these conditions, worsening symptoms and negatively affecting the quality of life.\n\nFaced with this evidence, our responsibility towards our body, especially in managing stress, becomes clear. It is crucial to recognize that effective stress management not only improves our overall mental and physical well-being but also reduces inflammation, significantly contributing to the health of our skin. This encourages us to explore and adopt stress-reduction techniques, such as meditation, physical exercise, proper nutrition, and, when necessary, psychological support.\n\nIn an increasingly hectic and stressful world, it is essential to find the time and resources for self-care: skin health is not just a matter of external treatments, but also of internal balance and stress management.	\N
10	Факторы окружающей среды: влияние на состояние кожи.	На здоровье и внешний вид кожи влияет множество факторов окружающей среды, которые выходят за рамки простого пребывания на солнце:\n– видимый свет\n– инфракрасное излучение\n– синий свет\n– местоположение\n– загрязнение окружающей среды\n\nЭти элементы, которые часто недооцениваются, сложным образом способствуют старению кожи, что подчеркивает необходимость более глубокого понимания и целенаправленных стратегий защиты.\n\nВидимый свет, составляющий 50% всего солнечного излучения, проникает глубоко в кожу, при этом примерно 20% достигает подкожной клетчатки. Он может вызывать окисление ДНК и разрушение коллагеновых и эластиновых волокон, а также снижение выработки коллагена, что в конечном итоге влияет на структуру и эластичность кожи.\n\nЭто высокоэнергетический свет, который является частью солнечного спектра, излучаемый дисплеями электронных устройств, очевидно, менее мощный, чем естественный сине-фиолетовый свет, и, прежде всего, составляет всего 18% от HEV (высокоэнергетического видимого света), воздействию которого мы подвергаемся ежедневно, но массированное и продолжительное воздействие дисплеев все равно может привести к повреждению кожи. Одним из повреждений, наносимых коже, является окисление, которое является одной из основных причин старения кожи.\n\nИнфракрасное излучение (ИК) составляет 45% от общего объема солнечного излучения, оно также проникает глубоко в кожу, 65% излучения достигает дермы и 10% - подкожной клетчатки. Хроническое воздействие инфракрасного излучения может постепенно привести к повреждению кожи. Этот тип излучения приводит к снижению выработки коллагена и разрушению коллагеновых и эластиновых волокон.\n\nНепосредственную угрозу представляют первичные загрязнители, такие как мелкие частицы и газы, такие как озон, диоксид углерода, монооксид углерода, диоксид серы и диоксид азота, а также летучие органические соединения. Вторичные загрязнители, образующиеся в результате фотохимических реакций, которые способствуют образованию смога, также усугубляют воздействие на кожу. Многие исследования выявили связь между повышенным воздействием загрязняющих веществ и развитием пигментации кожи, и результаты указывают на увеличение числа пигментных пятен на щеках у пострадавших групп населения на 24-25%. Кроме того, было доказано, что мелкие частицы проникают в кожу человека, что приводит к увеличению количества веснушек на щеках на 52% при повышенном воздействии.\n\nГеографические факторы играют важную роль в пигментации и старении, причем широта является решающим фактором. Например, даже в городах, расположенных на расстоянии менее 10° друг от друга, могут наблюдаться явные различия в старении и пигментации кожи. Исследования показывают, что в городах, расположенных так близко друг к другу, разница в появлении морщин составляет 8 лет, а в гиперпигментации на лице - 16 лет. Таким образом, проживание в северных районах оказывает защитное воздействие на кожу.\nВажным фактором также является высота над уровнем моря, где уровень ультрафиолетового излучения увеличивается на 10-12% с увеличением высоты на каждые 1000 метров. Это подчеркивает повышенный риск повреждения кожи солнечными лучами на больших высотах.\nКроме того, отражающие свойства различных поверхностей, таких как снег, песок и море, еще больше усиливают воздействие ультрафиолетового излучения: снег отражает до 80% ультрафиолетового излучения, песок - около 15%, а поверхность моря - около 25%. Эти результаты подчеркивают многогранный характер воздействия окружающей среды на здоровье кожи и важность мер защиты от вредного воздействия солнечных лучей в различных географических условиях.\n\nПонимание влияния факторов окружающей среды на кожу еще никогда не было таким важным, как в современных глобальных условиях, когда воздействие различных вредных элементов практически неизбежно. Это осознание подчеркивает жизненно важную важность принятия защитных мер, которые включают использование солнцезащитных средств широкого спектра действия, защитной одежды и соответствующих стратегий ухода за кожей для борьбы с вредным воздействием окружающей среды. Защита кожи означает не только сохранение ее эстетического вида, но и поддержание ее функции жизненно важного барьера от токсичных внешних воздействий. В мире, где воздействие вредных элементов является постоянным, активный подход к уходу за кожей имеет важное значение для обеспечения ее здоровья и красоты в долгосрочной перспективе.	2025-10-17 14:23:35.102056	{"images": ["/static/article_uploads/9e9b7ee5-807a-4a00-aa22-974c0ed64296.jpg"]}	Environmental Factors: the influence on the well-being of the skin	Qorshaǵan orta faktorlary: teriniń kúıine áseri.	Skin health and appearance is influenced by a multitude of environmental factors that go beyond simple sun exposure:\n– visible light\n– infrared radiation\n– blue light\n– location\n– pollution\n\nThese elements, often underestimated, contribute in complex ways to skin aging, highlighting the need for a deeper understanding and targeted protection strategies.\n\nVisible light, comprising 50% of total solar radiation, penetrates deeply into the skin, with approximately 20% reaching the subcutaneous tissue. It can cause DNA oxidation and generate degradation of collagen and elastin fibers and a reduction in collagen production, ultimately affecting the structure and elasticity of the skin.\n\nIt is a high energy light that is part of the solar spectrum, the one emanating from the displays of electronic devices is, obviously, less powerful than natural blue-violet light and above all represents only 18% of HEV (High Energy Visible light) to which we are subjected on a daily basis, but themassive and continuous exposure to displays can still cause damage to the skin. One of the damages caused to the skin is oxidation which is one of the main causes of skin aging.\n\nInfra Red (IR) constitutes 45% of total solar radiation, it also penetrates deeply into the skin, 65% of the radiation reaches the dermis and 10% reaches the hypodermis. Chronic exposure to IR can gradually damage the skin. This type of radiation leads to a reduction in collagen production and degradation of collagen and elastin fibers.\n\nPrimary pollutants, such as fine particles and gases such as ozone, carbon dioxide, carbon monoxide, sulfur dioxide and nitrogen dioxide, along with volatile organic compounds, pose direct threats. Secondary pollutants, resulting from photochemical reactions that contribute to smog formation, also aggravate the impact on the skin. Many studies have revealed associations between increased exposure to pollutants and the development of skin pigmentation, with results indicating an increase of up to 24-25% in pigmented spots on the cheeks among affected populations. Additionally, fine particles have been shown to penetrate human skin, resulting in a 52% increase in freckles on the cheeks following increased exposure.\n\nLocation factors play a significant role in pigmentation and aging, latitude being a crucial determinant. For example, even cities less than 10° apart can show distinct differences in skin aging and pigmentation. Research indicates an 8-year disparity in the appearance of wrinkles and a startling 16-year gap in facial hyperpigmentation between cities so close together. Hence, residing in northern locations has a protective effect on the skin.\nAltitude also emerges as a relevant factor, with UV levels increasing by 10% to 12% for every 1000 meter increase in altitude. This highlights the increased risk of sun-induced skin damage at higher altitudes.\nFurthermore, the reflective properties of various surfaces, such as snow, sand and sea, further increase the impact of exposure to UV radiation, with snow reflecting up to 80% of UV radiation, sand around 15% and sea surface approximately 25%. These findings highlight the multifaceted nature of environmental influences on skin health and highlight the importance of protective measures against sun damage in different geographic contexts.\n\nUnderstanding the impact of environmental factors on the skin has never been more crucial than in the current global context, where exposure to various harmful elements is almost inevitable. This awareness highlights the vital importance of taking protective measures, which include the use of broad-spectrum sunscreens, protective clothing and suitable skin care strategies to combat the harmful effects of the environment. Protecting the skin does not only mean preserving its aesthetic appearance, but also maintaining its function as a vital barrier against toxic external agents. In a world where exposure to harmful elements is a constant, taking a proactive approach to skin care is essential to ensuring its long-term health and beauty.	\N
9	Силиконы в косметике: дилемма между кожей и окружающей средой.	Силиконы являются одними из самых обсуждаемых ингредиентов в мире косметики. Хотя многие считают их незаменимыми из-за их текстурирующих и стойких свойств, другие критикуют их за воздействие на окружающую среду.\n\nСиликоны - это полимеры, полученные из кремния, которые характеризуются уникальными свойствами, такими как гидрофобность, фотостабильность, устойчивость к окислению и склонность не вступать в реакцию с другими химическими элементами. Эти характеристики делают их идеальными для создания косметических средств с шелковистой и стойкой текстурой. Наиболее распространенные силиконы в косметике включают диметикон и циклопентасилоксан, известные в INCI как диметикон и циклопентасилоксан соответственно.\n\nСиликоны используются в основном из-за их технических свойств. Они создают водоотталкивающий барьер, который защищает кожу от внешних воздействий и предотвращает потерю влаги, способствуя пассивному увлажнению. Они также улучшают текстуру продуктов, делая их более мягкими и шелковистыми.\n\nБольшинство средств по уходу за кожей всегда старались исключить силиконы из своих составов.\n\nМы верим, что возможно создавать эффективную и безопасную косметику без ущерба для здоровья нашей планеты. Все наши продукты производятся без силиконов, с использованием натуральных компонентов, которые бережно относятся к коже и окружающей среде. Вот некоторые из применяемых нами решений:\n\nВ заключение, несмотря на то, что силиконы продолжают оставаться предметом дискуссий, наша приверженность ясна: мы предпочитаем решения, которые защищают нашу кожу и нашу планету. Мы гордимся тем, что предлагаем продукты, сочетающие инновации и экологичность, гарантирующие бескомпромиссную красоту и благополучие.	2024-04-14 14:23:35.102056	{"images": ["/static/article_uploads/b8675ec7-9104-46f1-97cb-304d54ec3ac0.webp"]}	Silicones in Cosmetics: A Dilemma Between Skin and Environment	Kosmetıkadaǵy sılıkondar: teri men qorshaǵan orta arasyndaǵy dılem.	Silicones are among the most talked about ingredients in the world of cosmetics. While many consider them essential for their texturizing and long-lasting properties, others criticize them for their environmental impact.\n\nSilicones are polymers derived from silicon, characterized by unique properties such as hydrophobicity, photostability, resistance to oxidation and tendency not to react with other chemical elements. These characteristics make them perfect for creating cosmetic products with silky and durable textures. The most common silicones in cosmetics include Dimethicone and Cyclopentasiloxane, known as Dimethicone and Cyclopentasiloxane, respectively, in the INCI.\n\nSilicones are used mainly for their technical properties. They create a water-repellent barrier that protects the skin from external agents and prevents moisture loss, promoting passive hydration. They also improve the texture of products, making them softer and silkier.\n\nMost Skincare has always chosen to exclude silicones from formulations.\n\nWe believe that it is possible to create effective and safe cosmetics without compromising the health of our planet. All our products are formulated without silicones, using natural alternatives that respect the skin and the environment. Here are some of the solutions we adopt:\n\nIn conclusion, while silicones continue to be a topic of debate, our commitment is clear: we prefer solutions that protect our skin and our planet. We are proud to offer products that combine innovation and sustainability, ensuring uncompromising beauty and well-being.	Silikondar - kosmetika älemindegi eñ köp aitylatyn ingredientterdiñ biri. Köptegen adamdar olardy teksturalyq jäne ūzaqqa sozylatyn qasietteri üşin mañyzdy dep sanasa, basqalary olardy qorşağan ortağa äseri üşin synğa alady.\n\nSilikondar – gidrofobtylyq, fototūraqtylyq, totyğu tūraqtylyğy jäne basqa himiialyq elementtermen ärekettespeu ürdisi siiaqty biregei qasietterimen sipattalatyn kremniiden alynğan polimerler. Būl sipattamalar olardy jibektei jäne ūzaqqa sozylatyn teksturasy bar kosmetika jasau üşin öte qolaily etedi. Kosmetikadağy eñ köp taralğan silikondarğa dimetikon jäne tsiklopentatsiloksan jatady, olar INCI-ge säikesinşe dimetikon jäne tsiklopentasiloksan retinde belgili.\n\nSilikondar negizinen tehnikalyq qasietteri üşin qoldanylady. Olar terini syrtqy äserlerden qorğaityn jäne ylğaldyñ joğaluyn boldyrmaityn su ötkizbeitin tosqauyl jasaidy, passivti ylğaldandyruğa yqpal etedi. Olar sondai-aq önimderdiñ qūrylymyn jaqsartady, olardy jūmsaq jäne jibektei etedi.\n\nTeri kütimine arnalğan önimderdiñ köpşiligi ärqaşan özderiniñ qūramdarynan silikondardy joiuğa tyrysady.\n\nBizdiñ planetamyzdyñ densaulyğyna ziian keltirmesten tiimdi jäne qauipsiz kosmetikany jasauğa bolady dep esepteimiz. Bizdiñ barlyq önimder terige jäne qorşağan ortağa jūmsaq tabiği ingredientterdi paidalana otyryp, silikonsyz jasalğan. Mine, biz qoldanatyn keibir şeşimder:\n\nQorytyndylai kele, silikondar pikirtalas taqyryby bolyp qala bergenimen, bizdiñ mindettememiz anyq: biz terimizdi jäne planetamyzdy qorğaityn şeşimderdi qalaimyz. Biz ymyrasyz sūlulyq pen äl-auqat beretin innovatsiialar men tūraqtylyqty biriktiretin önimderdi ūsynudy maqtan tūtamyz.
2	Перхоть? Ее можно предотвратить.	Как сбалансировать состояние кожи головы и предотвратить появление раздражающих чешуек.\n\nПерхоть, или отрубевидный лишай кожи головы, - очень распространенное заболевание, характеризующееся видимым шелушением кожи в виде мелких беловатых чешуек.\nВ нормальных условиях кожа головы постоянно обновляется, но незаметно: когда этот процесс ускоряется, омертвевшие клетки накапливаются и становятся видимыми.\n\nПомимо того, что перхоть неприглядна, она может вызывать зуд, раздражение и сухость, делая кожу головы более хрупкой и реактивной.\nХотя перхоть не является серьезным или заразным заболеванием, она часто является признаком нарушения баланса кожи: изменения гидролипидной пленки, чрезмерной выработки кожного сала или воспалительной реакции.\n\nУ перхоти может быть много причин, и часто ее развитию способствуют несколько факторов:\n\nСуществует два основных типа перхоти, которые различаются по внешнему виду и симптомам:\n\nОпределение типа важно для выбора наиболее подходящего лечения, но в обоих случаях первым шагом всегда является щадящее лечение.\n\nПрофилактика заключается в соблюдении ежедневного режима, который бережно относится к коже. Вот несколько простых правил, которые помогают снизить риск возникновения или рецидива:\n\nДружеский совет\nПоследовательность в вашем распорядке дня важнее, чем периодические процедуры: коже нужно время, чтобы восстановить свой естественный баланс.\n\nЗдоровая, сбалансированная кожа - лучшая защита от перхоти.\nПо этой причине выбор мягкого шампуня важен не только для лечения, но и для профилактики.\n\nВ состав нежного шампуня MOST Skincare входят поверхностно-активные вещества растительного происхождения низкой концентрации, которые очищают кожу, не повреждая естественную гидролипидную пленку кожи головы.\nЕго нежная формула, благоприятная для кожи головы, помогает сохранить баланс кожи даже при частом мытье.\n\nСмягчающие активные ингредиенты помогают улучшить мягкость и блеск волос, предотвращая сухость и ломкость: это идеальный выбор для тех, кто ищет эффективное, но бережное очищение, которое подходит даже для чувствительной кожи.\n\n✨ Вкратце\nПерхоть можно предотвратить, если соблюдать баланс, консистенцию и мягкость.\nИ все это начинается с простого действия: шампуня, который бережно относится к вашей коже.	2026-02-02 14:23:35.102056	{"images": ["/static/article_uploads/f4df824d-1176-41ad-a8c0-e78bf7dc11d0.webp"]}	Dandruff? It can be prevented.	Qaıyzǵaq? Onyń aldyn alýǵa bolady.	How to keep your scalp balanced and prevent annoying flakes from appearing.\n\nDandruff, or scalp pityriasis, is a very common condition characterized by visible flaking of the skin in the form of small whitish flakes.\nUnder normal conditions, the skin on the scalp is constantly renewing itself, but in an invisible way: when this process accelerates, dead cells aggregate and become visible.\n\nIn addition to being unsightly, dandruff can cause itching, irritation, and dryness, making the scalp more fragile and reactive.\nAlthough it is not a serious or contagious condition, it is often a sign of skin imbalance: an altered hydrolipidic film, excessive sebum production, or an inflammatory reaction.\n\nDandruff can have many causes, and often several factors contribute to its development:\n\nThere are two main types of dandruff, which differ in appearance and symptoms:\n\nRecognizing the type is important in order to choose the most suitable treatment, but in both cases, the first step is always gentleness.\n\nPrevention involves a daily routine that respects the skin. Here are some simple rules that help reduce the risk of onset or recurrence:\n\nFriendly advice\nConsistency in your routine is more important than occasional treatment: the skin needs time to regain its natural balance.\n\nHealthy, balanced skin is the best defense against dandruff.\nFor this reason, choosing a gentle shampoo is essential not only for treatment but also for prevention.\n\nMOST Skincare’s Gentle Shampoo is formulated with low-concentration plant-based surfactants that cleanse without damaging the scalp’s natural hydrolipidic film.\nIts gentle, scalp-friendly formula helps keep the skin balanced even with frequent washing.\n\nThe emollient active ingredients help improve the softness and shine of the hair, preventing dryness and fragility: an ideal choice for those looking for effective but gentle cleansing, perfect even for sensitive skin.\n\n✨ In brief\nDandruff can be prevented — with balance, consistency, and gentleness.\nAnd it all starts with a simple gesture: a shampoo that respects your skin.	Bas terisin qalai teñestiruge jäne titirkendiretin qabyrşaqtardy boldyrmauğa bolady.\n\nQaiyzğaq nemese bas terisiniñ pitriaz versikolory - teriniñ kişkentai aqşyl qabyrşaq türinde körinetin qabyrşaqtanuymen sipattalatyn öte keñ taralğan auru.\nQalypty jağdaida bas terisi ünemi jañaryp otyrady, biraq baiqalmaidy: būl protsess jyldamdağanda, öli jasuşalar jinalyp, körinetin bolady.\n\nQaiyzğaq jağymsyz boludan basqa, qyşudy, titirkenudi jäne qūrğaqtyqty tudyruy mümkin, būl bas terisin näzik jäne reaktivti etedi.\nQaiyzğaq auyr nemese jūqpaly auru bolmasa da, būl köbinese teridegi teñgerimsizdiktiñ belgisi: gidrolipidti qabyqtyñ özgerui, maidyñ şamadan tys öndirilui nemese qabynu reaktsiiasy.\n\nQaiyzğaq köptegen sebepterge bailanysty boluy mümkin jäne köbinese onyñ damuyna birneşe faktorlar äser etedi:\n\nSyrtqy türi men belgileri boiynşa erekşelenetin qaiyzğaqtyñ eki negizgi türi bar:\n\nEñ qolaily emdeudi tañdau üşin türin anyqtau mañyzdy, biraq eki jağdaida da birinşi qadam ärqaşan jūmsaq emdeu bolyp tabylady.\n\nAldyn alu terige jūmsaq äser etetin kündelikti rejimdi saqtaudy qamtidy. Mine, paida bolu nemese qaitalanu qaupin azaituğa kömektesetin birneşe qarapaiym erejeler:\n\nDostyq keñes\nKündelikti rejimdegi jüielilik merzimdi emdeuge qarağanda mañyzdy: teriñizge tabiği tepe-teñdikti qalpyna keltiru üşin uaqyt qajet.\n\nSalauatty, teñdestirilgen teri - qaiyzğaqqa qarsy eñ jaqsy qorğanys.\nOsy sebepti jūmsaq susabyn tañdau emdeu üşin ğana emes, aldyn alu üşin de mañyzdy.\n\nMOST Skincare jūmsaq susabynynda bas terisiniñ tabiği gidrolipidti qabyğyna zaqym keltirmei terini tazartatyn ösimdik tektes tömen kontsentratsiiadağy bettik belsendi zattar bar.\nOnyñ jūmsaq, bas terisine qolaily formulasy jii juu kezinde de teri tepe-teñdigin saqtauğa kömektesedi.\n\nJūmsartqyş belsendi ingredientter şaştyñ jūmsaqtyğy men jyltyrlyğyn jaqsartuğa kömektesedi, sonymen birge qūrğaqtyq pen synudy boldyrmaidy: būl tipti sezimtal terige de jaramdy, tiimdi, biraq jūmsaq tazartudy izdeitinder üşin tamaşa tañdau.\n\n✨ Qysqasy\nTepe-teñdikti, konsistentsiiany jäne jūmsaqtyqty saqtau arqyly qaiyzğaqty boldyrmauğa bolady.\nBarlyğy qarapaiym qadamnan bastalady: teriñizge jūmsaq äser etetin susabyn.
6	Ваша кожа уникальна: узнайте, как лучше всего за ней ухаживать.	Каждая кожа рассказывает свою историю. Будь то сухая, жирная, чувствительная или комбинированная, кожа реагирует на процедуры по-своему, поэтому необходим индивидуальный подход к уходу за кожей. Но как мы можем определить, что нам действительно подходит? Давайте выясним это вместе.\n\nКаждая кожа индивидуальна. То, что прекрасно работает у одного человека, может не оказать такого же эффекта на другого. Это зависит от множества факторов:\n\n. Прислушиваться к своей коже - значит наблюдать, как она реагирует на новые продукты или процедуры. Покраснение, сухость или неожиданный румянец могут рассказать вам о многом.\n\nКожа, подверженная таким дерматологическим заболеваниям, как атопический дерматит, акне, розацеа или псориаз, требует особого внимания и целенаправленного лечения. Универсального решения не существует, и то, что подходит кому-то, может оказаться неэффективным для вас. Важно, чтобы:\n\nКомплексный подход: Иногда для улучшения результатов необходимо менять не только продукты, но и другие аспекты образа жизни:\n\nПомните, что чем меньше, тем лучше: постепенное внедрение новых процедур, особенно для чувствительной или проблемной кожи, снижает риск перегрузки кожного барьера.\n\nКожа со временем меняется и реагирует на внешние факторы, такие как климат или стресс. Вот почему это важно:\n\nКожа каждого человека уникальна, именно поэтому мы придерживаемся философии, которая фокусируется на важности и качестве. В состав большинства средств по уходу за кожей входят исключительно необходимые ингредиенты, тщательно отобранные по их чистоте и эффективности. БОЛЬШИНСТВО средств по уходу за кожей не предлагают стандартных решений, но поощряют каждого человека модулировать свой режим в соответствии с конкретными потребностями кожи, которые меняются со временем и под воздействием внешних факторов, таких как стресс, загрязнение окружающей среды и климат. Этот “осознанный” подход к уходу за кожей основан на нескольких фундаментальных принципах:	2025-11-03 14:23:35.102056	{"images": ["/static/article_uploads/ba026931-4fc8-41b1-945a-3a3fb879a227.webp"]}	Your Skin is Unique: find out how to best care for it	Sizdiń terińiz erekshe: oǵan qalaı jaqsy kútim jasaý kerektigin bilińiz.	Every skin tells a different story. Whether dry, oily, sensitive or combination, skin responds to treatments in unique ways, making a personalized approach to skincare essential. But how can we figure out what is really right for us? Let’s find out together.\n\nEvery skin is different. What works wonderfully for one person may not have the same effect on another. This depends on multiple factors:\n\n. Listening to your skin means observing how it reacts to new products or treatments. Redness, dryness, or an unexpected glow can tell you a lot.\n\nSkins facing dermatological issues, such as atopic dermatitis, acne, rosacea, or psoriasis, require special attention and targeted treatments. There is no one-size-fits-all solution, and what works for someone may not be effective for you. It is important to:\n\nAn integrated approach: Sometimes, to improve results, it is necessary to change not only products but also other aspects of lifestyle:\n\nRemember that less is more: especially for delicate or distressed skin, gradually introducing new treatments reduces the risk of overloading the skin barrier.\n\nSkin changes over time and reacts to external factors such as climate or stress. That is why it is important:\n\nEveryone’s skin is unique, which is why we choose to follow a philosophy that focuses on essentiality and quality. MOST Skincare products are formulated exclusively with essential ingredients, carefully selected for their purity and effectiveness. MOST Skincare does not offer standardized solutions, but encourages each individual to modulate his or her routine according to the specific needs of the skin, which change with time and exposure to external factors such as stress, pollution and climate. This “mindful” approach to skincare is based on a few fundamental principles:	\N
\.


--
-- TOC entry 5133 (class 0 OID 50487)
-- Dependencies: 217
-- Data for Name: brands; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.brands (brand_id, brand_name, address, country, description, address_en, address_kk, country_en, country_kk, description_en, description_kk) FROM stdin;
3	Christina	\N	Израиль	Профессиональная косметика Christina – это премиум-уход для кожи, сочетающий современные технологии и доступную цену. Продукция Christina представлена множеством профессиональных линеек и эффективными средствами для домашнего ухода, что позволяет поддерживать кожу в идеальном состоянии в салоне и дома.	\N	\N	Israel	Izraıl	Christina professional cosmetics is premium skin care combining modern technologies and affordable prices. Christina products are presented in many professional lines and effective home care products, allowing skin to be maintained in ideal condition at the salon and at home.	Christina kásibı kosmetıkasy – bul zamanaýı tehnologıalar men qoljetimdi baǵany úılestiretin terige arnalǵan premıým-kútim. Christina ónimderi kóptegen kásibı jelilermen jáne úı jaǵdaıyndaǵy kútimge arnalǵan tıimdi quraldarmen usynylǵan, bul terini salonda jáne úıde tamasha kúıde ustap turýǵa múmkindik beredi.
2	Beauty of Joseon	Suite #502, 5, Digital-ro 26-gil, Guro-gu, Республика Корея	Республика Корея	BEAUTY OF JOSEON – корейский косметический бренд, раскрывающий традиционные секреты красоты знаменитой книги Gyuhapchongseo эпохи династии Чосон. Продукция бренда изготовлена на основе лучших натуральных ингредиентов, не меняяющихся во все времена, таких как корейский женьшень, экстракт орхидей, чистая родниковая вода.	Suite #502, 5, Digital-ro 26-gil, Guro-gu, Republic of Korea	Suite #502, 5, Digital-ro 26-gil, Guro-gu, Koreıa Respýblıkasy	Republic of Korea	Koreıa Respublıkasy	BEAUTY OF JOSEON is a Korean cosmetic brand revealing the traditional beauty secrets of the famous Gyuhapchongseo book from the Joseon Dynasty era. The brand's products are made based on the best natural ingredients that remain unchanged throughout time, such as Korean ginseng, orchid extract, and pure spring water.	BEAUTY OF JOSEON – Choson dınastııasy dáýirindegi belgili Gyuhapchongseo kitabynyń dástúrli sululyq qupııalaryn ashqan koreı kosmetıkalyq brendi. Brend ónimderi barlyq ýaqytta ózgermeıtin eń jaqsy tabıǵı ıngredıentter negizinde jasalǵan, mysaly koreı jensheni, orhıdeıa ekstrakti jáne taza bulaq sýy.
1	ARAVIA Professional	ООО «ЛАБОРАТОРИЯ ЭКСПЕРТ», 142281, Россия, Московская область, г. Протвино, ул. Железнодорожная, 14.	Россия	ARAVIA Professional для ухода за кожей лица - это высокотехнологичный инновационный уход и профессиональная забота о коже. Максимальная результативность продуктов, предназначенных для лица, шеи и зоны декольте, достигается за счет комплексного подхода, проверенных рецептур и высоких стандартов качества.	LLC "LABORATORY EXPERT", 142281, Russia, Moscow region, Protvino, Zheleznodorozhnaya st., 14.	«LABORATORIıA EKSPERT» JShQ, 142281, Reseı, Máskeý oblysy, Protvino q., Jeleznodorojnaıa k-si, 14.	Russia	Reseı	ARAVIA Professional facial skincare is high-tech innovative care and professional skin concern. Maximum effectiveness of products designed for face, neck, and decollete is achieved through a complex approach, proven recipes, and high quality standards.	ARAVIA Professional bet terisine arnalǵan kútimi – bul joǵary tehnologıalyq ınnovatsıalyq kútim jáne terige kásibı qamqorlyq. Bet, moıyn jáne dekolte aımaǵyna arnalǵan ónimderdiń maksimaldy tıimdiligine keshendi tásil, tekserilgen retsepturalar jáne joǵary sapa standarttary arqyly qol jetkiziledi.
4	ELEMIS	\N	Великобритания	Elemis – это Бренд №1 косметики класса люкс в Великобритании. Он завоевал мир красоты благодаря созданию эффективных антивозрастных продуктов высочайшего качества, направленных на сохранение молодости кожи и предотвращения возрастных изменений. Каждая революционная формула продукта — это инновационное сочетание науки и природы, разработанное профессиональной командой ученых и экспертов по уходу за кожей. Комбинируя ценные натуральные компоненты и высокоактивные вещества, такие как пептиды и антиоксиданты, Elemis создает передовые формулы, которые проходят тщательное клиническое тестирование, гарантируя впечатляющие видимые результаты. Бренд Elemis завоевал множество наград, а абсолютный бестселлер крем Pro-Сollagen Marine Cream покупают каждые 8 секунд в мире.	\N	\N	United Kingdom	Uly Brıtanııa	Elemis is the #1 luxury skincare brand in the UK. It conquered the beauty world by creating effective high-quality anti-aging products aimed at preserving skin youth and preventing age-related changes. Each revolutionary product formula is an innovative combination of science and nature, developed by a professional team of scientists and skincare experts. Combining valuable natural components and highly active substances such as peptides and antioxidants, Elemis creates advanced formulas that undergo thorough clinical testing, guaranteeing impressive visible results. The Elemis brand has won numerous awards, and the absolute bestseller Pro-Collagen Marine Cream is purchased every 8 seconds worldwide.	Elemis – Uly Brıtanııadaǵy №1 lıýks klasty kosmetıka brendi. Ol teriniń jastyǵyn saqtaýǵa jáne jasqa baılanysty ózgeristerdiń aldyn alýǵa baǵyttalǵan joǵary sapaly tıimdi antı-qartaıý ónimderin jasaý arqyly sululyq álemin jaýlap aldy. Árbir revolıýtsıalyq ónim formulasy – ǵalymdar men teri kútimi boıynsha sarapshylardyń kásibı komandasy ázirlegen ǵylym men tabıǵattyń ınnovatsıalyq úılesimi. Baǵaly tabıǵı komponentter men peptıdter jáne antıoksıdantar sııaqty joǵary belsendi zattardy úılestire otyryp, Elemis tańqalaralyq kórinetin nátıjelerge kepildik beretin, muqııat klınıkalyq synaqtan ótetin ozyq formulalardy jasaıdy. Elemis brendi kóptegen marapattarǵa ıe boldy, al Pro-Collagen Marine Cream absolıýtti bestselleri álemde ár 8 sekýnd saıyn satyp alynady.
5	BEPLAIN	4F, 145, Doosan-daewoo, Gangnam-gu, Seoul, Республика Корея	Республика Корея	BEPLAIN – это современный бренд корейской косметики по уходу за лицом, который фокусируется на создании продуктов, способных сделать процесс ухода за кожей приятным и без стресса. Миссия бренда – обеспечить коже радость, удовольствие и видимые результаты, пробуждая желание постоянно заботиться о ее здоровье и красоте.	4F, 145, Doosan-daewoo, Gangnam-gu, Seoul, Republic of Korea	4F, 145, Doosan-daewoo, Gangnam-gu, Seýl, Koreıa Respýblıkasy	Republic of Korea	Koreıa Respýblıkasy	BEPLAIN is a modern Korean facial skincare brand that focuses on creating products capable of making the skincare process pleasant and stress-free. The brand's mission is to provide the skin with joy, pleasure, and visible results, awakening the desire to constantly care for its health and beauty.	BEPLAIN – teri kútimi protsesin unamdy jáne kúızelissiz etýge qabiletti ónimderdi jasaýǵa nazar aýdaratyn bet kútimine arnalǵan zamanaýı koreı kosmetıkasy brendi. Brendtiń mıssııasy – terige qýanysh, lázzat jáne kórinetin nátıjeler berý, onyń densaýlyǵy men sululyǵyna úzdiksiz qamqorlyq jasaýǵa degen umtylysty oıatý.
8	OKOLO	CRB S.A., Route du Verney 1, 1070 Puidoux, Швеция	Швеция	Создано природой, улучшено наукой, выражено через искусство — это философия okolo. Бренд создаёт продукты для тех, кто ценит свободу и замечает красоту вокруг себя. Здесь вы найдёте натуральный уход для тела, лица и волос, экологичные упаковки и рефилы, чтобы меньше вредить планете, и другие товары.	CRB S.A., Route du Verney 1, 1070 Puidoux, Sweden	CRB S.A., Route du Verney 1, 1070 Puidoux, Shvetsııa	Sweden	Shvetsııa	Created by nature, improved by science, expressed through art — this is the okolo philosophy. The brand creates products for those who value freedom and notice beauty around them. Here you will find natural care for body, face, and hair, eco-friendly packaging and refills to harm the planet less, and other goods.	Tabıǵatpen jasalǵan, ǵylymmen jaqsartylǵan, óner arqyly kórsetilgen — bul okolo fılosofııasy. Brend bostandyqty baǵalaıtyn jáne aınalasyndaǵy sululyqty baıqaıtyndar úshin ónimder jasaıdy. Bul jerde siz denege, betke jáne shashqa arnalǵan tabıǵı kútimdi, planetarǵa az zııan keltirý úshin ekologıalyq qaptamalar men refılderdi jáne basqa da taýarlardy tabasyz.
9	NUNKORO	Intercos Korea Inc. 40-38, Gajangsaneopseobuk-ro, Osan-si, Gyeonggi-do (Gajang-dong), Республика Корея	Республика Корея	«NUN» в названии бренда в переводе с корейского означает «снег»: белый, нетронутый, бескомпромиссный. Снег олицетворяет философию бренда: ничего лишнего — только чистые формулы без необоснованных добавок и агрессивных ингредиентов. При создании продуктов мы опираемся на научные данные и исследования, используем активные ингредиенты с доказанной эффективностью и передовые технологии производства. Наша цель — помочь вам уверенно ориентироваться в мире уходовой косметики, чтобы уход за кожей стал простым и понятным. Мы убеждены, что правильный выбор — это осознанный выбор, поэтому совместно с экспертами в сфере красоты команда бренда создаёт базу знаний и делится материалами о здоровье кожи на официальных страницах. Познакомьтесь ближе со своей кожей вместе с NUNKORO.	Intercos Korea Inc. 40-38, Gajangsaneopseobuk-ro, Osan-si, Gyeonggi-do (Gajang-dong), Republic of Korea	Intercos Korea Inc. 40-38, Gajangsaneopseobuk-ro, Osan-si, Gyeonggi-do (Gajang-dong), Koreıa Respýblıkasy	Republic of Korea	Koreıa Respýblıkasy	"NUN" in the brand name translates from Korean as "snow": white, pristine, uncompromising. Snow personifies the brand's philosophy: nothing superfluous — only clean formulas without unjustified additives and aggressive ingredients. When creating products, we rely on scientific data and research, using active ingredients with proven effectiveness and advanced production technologies. Our goal is to help you confidently navigate the world of skincare cosmetics so that skincare becomes simple and understandable. We are convinced that the right choice is a conscious choice, so together with beauty experts, the brand team creates a knowledge base and shares materials about skin health on official pages. Get to know your skin closer with NUNKORO.	Brend ataýyndaǵy «NUN» sózi koreı tilinen aýdarǵanda «qar» degendi bildiredi: aq, taza, ymyrasyz. Qar brend fılosofııasyn beıneleıdi: artyq eshteńe joq — negizsiz qospalarsyz jáne agressıvti ıngredıenttersiz tek taza formulalar. Ónimderdi jasaý kezinde biz ǵylymı derekter men zertteýlerge súıenemiz, tıimdiligi daledengen belsendi ıngredıentterdi jáne ozyq óndiris tehnologıalaryn qoldanamyz. Bizdiń maqsatymyz — teri kútimi qarapaıym ári túsinikti bolýy úshin sizge kútim kosmetıkasy áleminde senimdi baǵyt-baǵdar alýǵa kómektesý. Biz durys tańdaý — bul sanaly tańdaý ekenine senimdimiz, sondyqtan sululyq salasyndaǵy sarapshylarmen birge brend komandasy bilim bazasyn jasaıdy jáne resmı paraqshalarda teri densaýlyǵy týraly materıaldarmen bólisedi. NUNKORO-men birge óz terińizben jaqynyraq tanysyńyz.
10	Round Lab	SEORIN COMPANY Co., Ltd., 361, Chuncheonsunhwan-ro, Dong-myeon, Chuncheon-si, Gangwon-do, Республика Корея	Республика Корея	Round Lab – молодой корейский бренд, на рынке с 2017 года, сразу набрал популярность и является победителем множества номинаций в сфере красоты в Южной Корее. Основная идея бренда — создание эффективных средств для устранения конкретных проблем на коже, сохранение молодости и естественного сияния кожи как можно дольше. Создатели бренда Round Lab используют свежее и высококачественное сырье, которое собирается непосредственно на территории Южной Кореи. Например, сок берёзы добывается в провинции Индже, полынь — с морского побережья острова Комундо, а чёрная соя из уезда Чонсон.	SEORIN COMPANY Co., Ltd., 361, Chuncheonsunhwan-ro, Dong-myeon, Chuncheon-si, Gangwon-do, Republic of Korea	SEORIN COMPANY Co., Ltd., 361, Chuncheonsunhwan-ro, Dong-myeon, Chuncheon-si, Gangwon-do, Koreıa Respýblıkasy	Republic of Korea	Koreıa Respýblıkasy	Round Lab is a young Korean brand, on the market since 2017, immediately gained popularity and is the winner of many beauty nominations in South Korea. The main idea of the brand is the creation of effective products for eliminating specific skin problems, preserving youth and natural skin radiance as long as possible. The creators of the brand Round Lab use fresh and high-quality raw materials collected directly in South Korea. For example, birch juice is extracted in Inje province, mugwort from the sea coast of Geomundo island, and black soybeans from Jeongseon county.	Round Lab – 2017 jyldan beri naryqta bolǵan, birden tanymaldylyqqa ıe bolyp, Ońtústik Koreıadaǵy sululyq salasyndaǵy kóptegen nomınatsıalardyń jeńimpazy atanǵan jas koreı brendi. Brendtiń negizgi ıdeıasy — teridegi naqty máselelerdi joıýǵa, jastyqty jáne teriniń tabıǵı jarqyraýyn múmkindiginshe uzaq saqtaýǵa arnalǵan tıimdi quraldardy jasaý. Round Lab brendin jasaýshylar tikeleı Ońtústik Koreıa aýmaǵynda jınalatyn jańa jáne joǵary sapaly shıkizatty paıdalanady. Mysaly, qaıyń shyryny Inje provıntsııasynda, jýsan — Komundo araly teńiz jaǵalaýynan, al qara soıa Chonson ýezinen alynady.
12	BIODERMA	Франция, Экс-ан-Прованс	Франция	Продукция Bioderma — лучшая защита и оздоровление кожи. Впервые этот французский бренд появился на рынке в 1978 году. Его лаборатория в Лионе специализируется на изготовлении лечебных мазей и дерматологической косметики, устраняющей различные проблемы на коже. Сейчас Bioderma является лидером в этой сфере, пользуется огромной популярностью на всех континентах. Бренд ориентируется на потребности людей и практику дерматологов.  Кожа по-разному проявляет свою чувствительность. Важно предотвратить возникновение негативных реакций и развитие проблем. Лаборатория «Биодерма» разрабатывает продукты, позволяющие решить эту задачу. У них нежные текстуры, уникальные формулы, эффективное воздействие. Дерматологи строго придерживаются научной концепции. Они изучают естественные механизмы кожи и ищут пути для достижения баланса, тщательно отбирают ингредиенты, импровизируют с их сочетаниями.  Вся продукция проходит дерматологические испытания. Она хорошо переносится людьми, обладает антирадикальным и противовоспалительным действием, повышает защитные силы кожи.	France, Aix-en-Provence		France		Bioderma products are the best protection and healing for the skin. This French brand first appeared on the market in 1978. His laboratory in Lyon specializes in the production of medicinal ointments and dermatological cosmetics that eliminate various skin problems. Now Bioderma is a leader in this field and is extremely popular on all continents. The brand focuses on the needs of people and the practice of dermatologists.  Skin shows its sensitivity in different ways. It is important to prevent the occurrence of negative reactions and the development of problems. The Bioderma laboratory develops products that solve this problem. They have delicate textures, unique formulas, and effective effects. Dermatologists strictly adhere to the scientific concept. They study the natural mechanisms of the skin and look for ways to achieve balance, carefully select ingredients, and improvise with their combinations.  All products are dermatologically tested. It is well tolerated by people, has anti-radical and anti-inflammatory effects, and increases the skin's defenses.	
\.


--
-- TOC entry 5155 (class 0 OID 68454)
-- Dependencies: 239
-- Data for Name: care; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.care (care_id, step, start_usage, user_id, cosmetic_id, period, user_cosmetic_id) FROM stdin;
174	2	2026-04-23 14:16:34.352024	37	57	both	\N
175	3	2026-04-23 14:16:34.352024	37	56	both	\N
176	4	2026-04-23 14:16:34.352024	37	18	morning	\N
177	1	2026-04-23 14:17:40.256497	37	28	both	\N
178	1	2026-04-28 20:19:21.120021	38	13	both	\N
179	2	2026-04-28 20:19:21.120021	38	57	both	\N
180	3	2026-04-28 20:19:21.120021	38	26	both	\N
20	2	2026-03-21 12:05:25.237995	12	6	both	\N
21	3	2026-03-21 12:05:25.237995	12	56	both	\N
22	5	2026-03-21 12:05:25.237995	12	18	morning	\N
181	5	2026-04-28 20:19:21.120021	38	93	morning	\N
182	4	2026-04-28 20:19:21.120021	38	40	evening	\N
23	6	2026-03-21 12:05:25.237995	12	51	weekly	\N
157	1	2026-04-15 19:34:24.691895	12	13	both	\N
\.


--
-- TOC entry 5135 (class 0 OID 50501)
-- Dependencies: 219
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (category_id, category_name, description, category_name_en, category_name_kk, description_en, description_kk) FROM stdin;
1	Очищение	Включает в себя удаление с поверхности кожи загрязнений, излишков кожного сала, макияжа и других внешних факторов, которые могут забивать поры и привести к проблемам с кожей. Обычно для этого используются различные очищающие средства, такие как гели, пенки, муссы, масла или мицеллярная вода. Чистая кожа лучше дышит, более восприимчива к последующим уходовым средствам и менее подвержена появлению акне и других воспалений.	Cleansing	Tazartý	Includes removing impurities, excess sebum, and makeup from the skin surface.	Teri betinen lastanýdy, artyq maıdy jáne makııajdy ketirýdi qamtıdy.
2	Тонизирование	Тоник используется после очищения для восстановления pH-баланса кожи, который может нарушаться после использования некоторых очищающих средств. Также тоник может удалять остатки очищающего средства, подготавливать кожу к нанесению следующих этапов ухода и оказывать дополнительное увлажняющее или успокаивающее действие в зависимости от состава.	Toning	Tonızırleý	Used after cleansing to restore the skin's pH balance and prepare it for further care.	Teriniń pH tepe-teńdigin qalpyna keltirý jáne ony odan ári kútimge daıyndaý úshin tazartýdan keıin qoldanylady.
3	Увлажнение	Увлажнение насыщает кожу влагой, предотвращает ее обезвоживание и помогает поддерживать ее барьерную функцию. Увлажняющие средства могут быть в форме легких лосьонов, кремов, гелей или эмульсий. Выбор текстуры зависит от типа кожи.	Moisturizing	Ylǵaldandyrý	Saturates the skin with moisture, prevents dehydration and supports the barrier function.	Terini ylǵalmen qanyqtyrady, sýsyzdanýdyń aldyn alady jáne qorǵanys qyzmetin qoldaıdy.
6	Уход за кожей вокруг глаз	Кожа вокруг глаз очень тонкая и чувствительная, поэтому требует специального ухода. Средства для кожи вокруг глаз разработаны с учетом особенностей этой зоны и помогают предотвратить преждевременное старение и улучшить внешний вид.	Eye Care	Kóz kútimi	Special care for the thin and sensitive skin around the eyes.	Kóz aınalasyndaǵy juqa jáne sezimtal terige arnalǵan arnaıy kútim.
4	Питание	Питательные средства содержат концентрированные активные ингредиенты, такие как витамины, антиоксиданты, пептиды и другие полезные вещества, которые проникают в глубокие слои кожи и способствуют ее восстановлению, омоложению и улучшению общего состояния. К этой категории относятся сыворотки (серумы), масла и некоторые концентрированные кремы.	Nourishing	Qorektendirý	Products containing concentrated active ingredients like vitamins and antioxidants for deep restoration.	Tereń qalpyna keltirý úshin dárýmender men antıoksıdantar sııaqty kontsentratsııalanǵan belsendi komponentteri bar quraldar.
5	Защита от солнца (SPF)	Нанесение солнцезащитного средства с достаточным SPF (Sun Protection Factor) является важным шагом утреннего ухода. Солнцезащитные средства бывают химическими и физическими и предотвращают вредное воздействие ультрафиолетовых лучей на кожу. Защита от солнца предотвращает солнечные ожоги, фотостарение (появление морщин, пигментных пятен), а также снижает риск развития рака кожи. Это один из самых важных этапов для сохранения молодости и здоровья кожи.	Sun Protection (SPF)	Kúnnen qorǵaý (SPF)	Prevents harmful UV effects, burns, and photoaging.	Ýltrakúlgın sáýlelerdiń zııandy áserinen, kúıikterden jáne fotoqartaıýdan saqtaıdy.
8	Дополнительный уход	Эксфолиация (скрабы, пилинги) помогает удалять омертвевшие клетки кожи, стимулируя ее обновление и улучшая цвет лица. Маски (тканевые, кремовые, глиняные и др.) направлены на решение различных проблем кожи (увлажнение, очищение, питание, успокоение) и обеспечивают более интенсивный уход.	Additional Care	Qosymsha kútim	Includes exfoliation (scrubs, peels) and masks for intensive care.	Qarqyndy kútimge arnalǵan eksfolıatsııa (skrabtar, pılıngter) jáne maskalardy qamtıdy.
\.


--
-- TOC entry 5149 (class 0 OID 50606)
-- Dependencies: 233
-- Data for Name: cosmetic_skin_association; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cosmetic_skin_association (association_id, skin_id, cosmetic_id) FROM stdin;
171	2	1
172	5	1
173	6	1
174	2	2
175	1	2
176	5	2
177	2	3
178	5	3
179	2	4
180	3	5
181	7	5
182	7	6
183	3	6
184	4	6
185	3	7
186	4	7
187	3	8
188	4	8
189	7	8
190	8	11
191	3	11
192	2	20
193	6	20
194	3	21
195	1	21
196	4	21
197	8	23
198	3	24
199	4	24
200	7	24
201	2	25
202	6	25
203	8	25
204	2	27
205	3	28
206	4	28
207	7	28
208	8	29
209	7	29
210	2	30
211	8	31
212	3	32
213	7	32
214	2	33
215	7	33
216	8	34
217	8	35
218	6	35
219	2	35
220	2	36
221	8	36
222	8	37
223	7	38
224	2	38
225	2	39
226	7	39
227	6	39
228	2	40
229	6	40
230	7	41
231	8	41
232	8	42
233	8	43
234	4	43
235	8	44
236	2	44
237	2	45
238	8	45
239	3	46
240	4	46
241	7	46
242	7	47
243	5	47
244	5	48
245	2	49
246	5	49
247	6	49
248	3	49
249	3	50
250	6	50
251	5	50
252	2	50
253	3	51
254	4	51
255	2	52
256	5	52
257	6	52
258	5	52
259	3	53
260	2	53
261	7	53
262	1	54
263	4	54
264	5	55
265	2	56
266	5	56
267	2	79
268	8	79
269	6	79
270	2	80
271	8	80
272	6	80
273	2	81
274	8	81
275	6	81
276	2	82
277	7	82
278	2	83
279	3	84
280	4	84
281	7	84
282	2	85
283	5	85
284	7	85
285	8	86
286	1	88
287	4	88
288	2	90
289	6	90
290	7	90
291	3	92
292	7	92
293	5	92
294	4	92
295	3	93
296	4	93
297	7	93
\.


--
-- TOC entry 5145 (class 0 OID 50558)
-- Dependencies: 229
-- Data for Name: cosmetics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cosmetics (cosmetic_id, product_name, composition, description, usage, purpose, category_id, type_id, brand_id, price, age, photo, volume, product_name_en, product_name_kk, composition_en, composition_kk, description_en, description_kk, usage_en, usage_kk, purpose_en, purpose_kk) FROM stdin;
43	Christina Антиоксидантный крем с SPF50	C12-15 Alkyl Benzoate, Deionized water (Aqua), Citral, Citric Acid, Phenoxyethanol, Caprylyl Glycol, 1,2-Hexanediol, Acrylates/C12-22 Alkyl Methacrylate Copolymer, Alcohol, Arginine, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Butylene Glycol, Centella Asiatica Extract, Cetearyl Alcohol, Coco-Glucoside, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Disodium Lauryl Sulfosuccinate, Ethylhexyl Methoxycinnamate, Ethylhexyl Triazone, Ethylhexylglycerin, Glycerin, Glyceryl Stearate, Hexyl Cinnamal, Isodecyl Neopentanoate, Lecithin, Limonene, Linalool, Mica, Perfume, Polyglyceryl-6 Palmitate/Succinate, Polymethyl Methacrylate, Pullulan, Resveratrol, Sclerotium Gum, Silica, Sodium hyaluronate, Sodium Phytate, Titanium Dioxide, Tocopheryl Acetate, Xanthan Gum	Легкий крем (лосьон) для ежедневного применения увлажняет и защищает кожу. Снимает покраснения, предотвращает окислительное повреждение, возвращает здоровое сияние. Уникальная комбинация УФ-фильтров обеспечивает надежную защиту от вредного воздействия солнечных лучей. Замедляет появление признаков преждевременного старения. Гиалуроновая кислота значительно повышает увлажненность и упругость кожи. Средство богато антиоксидантами: ресвератрол из красного вина укрепляет естественную защитную систему и помогает нейтрализовать свободные радикалы; экстракт центеллы азиатской стимулирует микроциркуляцию, омолаживает, увлажняет и успокаивает кожу.	Нанесите небольшое количество средства на кожу лица, шеи и зоны декольте, равномерно распределите, внедрите до полного впитывания.	Увлажнение, питание	5	3	3	18859	20	/static/cosmetics/Christina Fix Antioxidant Assist SPF50.webp	50	Christina Antioxidant Cream SPF50	Christina SPF50 Antıoksıdantty Kremi	C12-15 Alkyl Benzoate, Deionized water (Aqua), Citral, Citric Acid, Phenoxyethanol, Caprylyl Glycol, 1,2-Hexanediol, Acrylates/C12-22 Alkyl Methacrylate Copolymer, Alcohol, Arginine, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Butylene Glycol, Centella Asiatica Extract, Cetearyl Alcohol, Coco-Glucoside, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Disodium Lauryl Sulfosuccinate, Ethylhexyl Methoxycinnamate, Ethylhexyl Triazone, Ethylhexylglycerin, Glycerin, Glyceryl Stearate, Hexyl Cinnamal, Isodecyl Neopentanoate, Lecithin, Limonene, Linalool, Mica, Perfume, Polyglyceryl-6 Palmitate/Succinate, Polymethyl Methacrylate, Pullulan, Resveratrol, Sclerotium Gum, Silica, Sodium hyaluronate, Sodium Phytate, Titanium Dioxide, Tocopheryl Acetate, Xanthan Gum	C12-15 Alkyl Benzoate, Deionized water (Aqua), Citral, Citric Acid, Phenoxyethanol, Caprylyl Glycol, 1,2-Hexanediol, Acrylates/C12-22 Alkyl Methacrylate Copolymer, Alcohol, Arginine, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Butylene Glycol, Centella Asiatica Extract, Cetearyl Alcohol, Coco-Glucoside, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Disodium Lauryl Sulfosuccinate, Ethylhexyl Methoxycinnamate, Ethylhexyl Triazone, Ethylhexylglycerin, Glycerin, Glyceryl Stearate, Hexyl Cinnamal, Isodecyl Neopentanoate, Lecithin, Limonene, Linalool, Mica, Perfume, Polyglyceryl-6 Palmitate/Succinate, Polymethyl Methacrylate, Pullulan, Resveratrol, Sclerotium Gum, Silica, Sodium hyaluronate, Sodium Phytate, Titanium Dioxide, Tocopheryl Acetate, Xanthan Gum	A light cream (lotion) for daily use moisturizes and protects the skin. It relieves redness, prevents oxidative damage, and restores a healthy glow. A unique combination of UV filters provides reliable protection against the harmful effects of sunlight. It slows down the appearance of signs of premature aging. Hyaluronic acid significantly increases skin hydration and elasticity.	Kúndelikti qoldanýlýǵa arnalǵan jeńil krem (loson) terini ylǵaldandyrady jáne qorǵaıdy. Ol qyzaryp ketýdi basady, totyǵýdan bolatyn zymııannyń aldyn alady, saý jarqyraýdy qaıtarady. UV-súzgileriniń biregeı úılesimi kún sáýlesiniń zııandy áserinen senimdi qorǵaýdy qamtamasyz etedi. Mezgilinen buryn qartaıý belgileriniń paıda bolýyn báseńdetedi. Gıalýron qyshqyly teriniń ylǵaldanýy men serpimdiligini aıtarlyqtaı arttyrady.	Apply a small amount to the skin of the face, neck, and décolleté, distribute evenly, and massage until fully absorbed.	Quraldyń az mólsherin bet, moıyn jáne dekolte aımaǵynyń terisine jaǵyńyz, tegis tarańyz jáne tolyq sińgenge deıin ýqalańyz.	Moisturizing, nourishing	Ylǵaldandyrý, qorektendirý
84	OKOLO Бальзам для лица с цветочными экстрактами	Glycerin, caprylic/capric triglyceride, rosa damascena flower water, dicaprylyl ether, sucrose stearate, aqua (water), pentylene glycol, microcrystalline cellulose, xanthan gum, levulinic acid, cellulose gum, sodium levulinate, benzyl alcohol, rosa canina fruit oil, helianthus annuus (sunflower) seed oil, sclerotium gum, lecithin, pullulan, dehydroacetic acid, silica, tocopherol, portulaca oleracea extract, rosa rugosa leaf extract, solanum melongena (eggplant) fruit extract, ci 77491 (iron oxides), citronellol, geraniol, centaurea cyanus flower extract, gentiana lutea root extract, ci 77499 (iron oxides).	Ветер, холод, жара, серьезная косметическая процедура в салоне – частые причины повышенной чувствительности, сухости кожи и/или купероза.\nЧтобы помочь уставшей коже и вернуть ей нормальные настройки, достаточно добавить в свою бьюти-рутину средства ухода с успокаивающими и восстанавливающими компонентами.\nПоможет целый букет цветов. Густой и насыщенный бальзам – то, что нужно для комфорта и питания кожи во время сна.\nВасилек, горечавка и сок алоэ вера, Protectage Complex с цветочными экстрактами и розовая вода (21% формулы) – вместе они снимут раздражение сразу и надолго.\nБальзам, как и положено настоящему спасателю, запустит естественные процессы восстановления и регенерации.	\nИспользуйте 1-2 раза в неделю в качестве ночной маски.\nВ этом случае нанесите толстым слоем на 10-15 мин, остатки снимите ватным диском/салфеткой или распределите массажными восходящими движениями до полного впитывания.\nТакже можно использовать ежедневно в качестве ночного крема (нанесите тонким слоем).	Увлажнение, питание	8	12	8	14100	20	/static/cosmetics/OKOLO Salvation Night Balm.webp	10	OKOLO Floral Facial Balm	OKOLO Gúldi Ekstraktary Bar Bet Balzamy	Glycerin, caprylic/capric triglyceride, rosa damascena flower water, dicaprylyl ether, sucrose stearate, aqua (water), pentylene glycol, microcrystalline cellulose, xanthan gum, levulinic acid, cellulose gum, sodium levulinate, benzyl alcohol, rosa canina fruit oil, helianthus annuus (sunflower) seed oil, sclerotium gum, lecithin, pullulan, dehydroacetic acid, silica, tocopherol, portulaca oleracea extract, rosa rugosa leaf extract, solanum melongena (eggplant) fruit extract, ci 77491 (iron oxides), citronellol, geraniol, centaurea cyanus flower extract, gentiana lutea root extract, ci 77499 (iron oxides).	Glycerin, caprylic/capric triglyceride, rosa damascena flower water, dicaprylyl ether, sucrose stearate, aqua (water), pentylene glycol, microcrystalline cellulose, xanthan gum, levulinic acid, cellulose gum, sodium levulinate, benzyl alcohol, rosa canina fruit oil, helianthus annuus (sunflower) seed oil, sclerotium gum, lecithin, pullulan, dehydroacetic acid, silica, tocopherol, portulaca oleracea extract, rosa rugosa leaf extract, solanum melongena (eggplant) fruit extract, ci 77491 (iron oxides), citronellol, geraniol, centaurea cyanus flower extract, gentiana lutea root extract, ci 77499 (iron oxides).	Wind, cold, heat, serious cosmetic procedures are common causes of increased sensitivity, dry skin, and/or rosacea. To help tired skin and return it to normal settings, just add care products with soothing and restoring components to your beauty routine. A whole bouquet of flowers will help. Thick and rich balm is what you need for comfort and skin nutrition during sleep.	Jel, sýyq, ystyq, salondaǵy kúrdeli kosmetıkalyq protsedýralar – joǵary sezimtaldyqtyń, teri qurǵaýynyń jáne/nemese kýperozdyń jıi kezdesetin sebepteri. Sharshaǵan terige kómektesý jáne oǵan qalyp ádetterdi qaıtarý úshin bıýtı-rýtınańyzǵa tynyshtandyratyn jáne qalpyna keltiretin komponentteri bar kútim quraldaryn qosý jetkilikti. Gúlder shoǵy kómektesedi. Qoıý jáne qanyqqan balzam – uıqy kezinde terige jaılylyq pen qorektendirý úshin qajetti nárse.	Use 1-2 times a week as a night mask. Apply a thick layer for 10-15 minutes, remove residue with a cotton pad/tissue or distribute with ascending massage movements until fully absorbed. Can also be used daily as a night cream (apply a thin layer).	Túngi maska retinde aptasyna 1-2 ret qoldanyńyz. Bul jaǵdaıda qalyń qabatpen 10-15 mınýtqa jaǵyńyz, qaldyqtaryn maqta dıskisimen/salfetkamen alyp tastanyńyz nemese tolyq sińgenge deıin joǵary qaraı massaj qozǵalysymen tarańyz. Sondaı-aq, kún saıyn túngi krem retinde qoldanýǵa bolady (juqa qabatpen jaǵyńyz).	Moisturizing, nourishing	Ylǵaldandyrý, qorektendirý
31	Christina Успокаивающая и регулирующая маска 	Deionized water (Aqua), Kaolin, Cetyl Alcohol, Glyceryl Stearate, Zinc Oxide, SD Alcohol 40, Glycerin, Titanium Dioxide, Ethylhexyl Palmitate, PEG-40 Stearate, Polysorbate 80, Sulfur, Camellia Sinensis Leaf Extract, Centella Asiatica Extract, Chamomilla Recutita (Matricaria) Flower, Glycyrrhiza Glabra (Licorice) Root Extract, Propanediol, Rosmarinus Officinalis (Rosemary) Leaf Extract, Scutellaria Baicalensis Root Extract, Polygonum Cuspidatum Root Extract, Ethylhexylglycerin, Phenoxyethanol, Sodium Myristyl Sulfate, PVP, Camphor, Allantoin, Biotin, Butylene Glycol, Fomes Officinalis (MUSHROOM) Extract, Hydrolyzed Yeast Protein, Niacinamide, Panthenol, Pyridoxine, Threonine, Salicylic Acid, Hydroxypropyl Cyclodextrin, Sorbitan Tristearate, Rosin, Chlorphenesin, Caprylyl Glycol, Tasmannia Lanceolata Fruit Extract.	Абсорбирует избытки кожного сала, регулирует работу сальных желез, оказывает поросуживающий эффект. Успокаивает и уменьшает гиперемию, обладает моментальным осветляющим действием.	Нанести 3-4 мл препарата на все лицо (избегая орбитальную зону), оставить на 15 минут, затем смыть теплой водой. Использовать 2 раза в неделю.	Очищение	8	13	3	14280	\N	/static/cosmetics/Christina Comodex Soothe & Regulate Mask.webp	20	Christina Comodex Soothe & Regulate Mask	Christina Comodex Tynyshtandyrǵysh & Retteýshi Maskasy	Deionized water (Aqua), Kaolin, Cetyl Alcohol, Glyceryl Stearate, Zinc Oxide, SD Alcohol 40, Glycerin, Titanium Dioxide, Ethylhexyl Palmitate, PEG-40 Stearate, Polysorbate 80, Sulfur, Camellia Sinensis Leaf Extract, Centella Asiatica Extract, Chamomilla Recutita (Matricaria) Flower, Glycyrrhiza Glabra (Licorice) Root Extract, Propanediol, Rosmarinus Officinalis (Rosemary) Leaf Extract, Scutellaria Baicalensis Root Extract, Polygonum Cuspidatum Root Extract, Ethylhexylglycerin, Phenoxyethanol, Sodium Myristyl Sulfate, PVP, Camphor, Allantoin, Biotin, Butylene Glycol, Fomes Officinalis (MUSHROOM) Extract, Hydrolyzed Yeast Protein, Niacinamide, Panthenol, Pyridoxine, Threonine, Salicylic Acid, Hydroxypropyl Cyclodextrin, Sorbitan Tristearate, Rosin, Chlorphenesin, Caprylyl Glycol, Tasmannia Lanceolata Fruit Extract.	Deionized water (Aqua), Kaolin, Cetyl Alcohol, Glyceryl Stearate, Zinc Oxide, SD Alcohol 40, Glycerin, Titanium Dioxide, Ethylhexyl Palmitate, PEG-40 Stearate, Polysorbate 80, Sulfur, Camellia Sinensis Leaf Extract, Centella Asiatica Extract, Chamomilla Recutita (Matricaria) Flower, Glycyrrhiza Glabra (Licorice) Root Extract, Propanediol, Rosmarinus Officinalis (Rosemary) Leaf Extract, Scutellaria Baicalensis Root Extract, Polygonum Cuspidatum Root Extract, Ethylhexylglycerin, Phenoxyethanol, Sodium Myristyl Sulfate, PVP, Camphor, Allantoin, Biotin, Butylene Glycol, Fomes Officinalis (MUSHROOM) Extract, Hydrolyzed Yeast Protein, Niacinamide, Panthenol, Pyridoxine, Threonine, Salicylic Acid, Hydroxypropyl Cyclodextrin, Sorbitan Tristearate, Rosin, Chlorphenesin, Caprylyl Glycol, Tasmannia Lanceolata Fruit Extract.	Absorbs excess sebum, regulates oil glands, tightens pores. Soothes redness.	Artyq sebumdy sińiredi, maı bezderin retteıdi, tesikterdi taryltady. Qyzaryp ketýdi tynyshtandyrady.	Apply to face avoiding eyes, leave 15 mins, rinse.	Kózdi aınalyp ótip betke jaǵyńyz, 15 mınýtqa qaldyryńyz, shaıyńyz.	Cleansing	Tazartý
39	Christina Очищающий тонер Forever Young Purifying, pH 9,0-10,5	Deionized Water (Aqua); Butylene Glycol; Quillaja Saponaria Bark Extract; Saponaria Officinalis Leaf Extract; Hamamelis Virginiana (Wich Hazel) Extract; Glycerin; Caprylyl/Capryl Glucoside; Polysorbate; Phenoxyethanol; Ethylhexylglycerin; Fragrance; Chlorphenesin; Lactic Acid; Blue-1 (CI 42090); D&C Yellow No. 10 (CI 47005); D&C Red No. 33 (CI 17200).	Щелочной тоник позволяет полностью удалить с кожи остатки макияжа и излишки жира. Растительные очищающие компоненты в составе смягчают и снимают раздражение. Подходит для чувствительной и сухой кожи.	Нанести препарат на ватный диск и очистить кожу. Рекомендуется применять дважды в день после очищения кожи.	Очищение	2	29	3	11280	\N	/static/cosmetics/Christina Forever Young Purifying Toner, pH 9,0-10,5.webp	120	Christina Forever Young Purifying Toner	Christina Forever Young Tazartqysh Toneri	Deionized Water (Aqua); Butylene Glycol; Quillaja Saponaria Bark Extract; Saponaria Officinalis Leaf Extract; Hamamelis Virginiana (Wich Hazel) Extract; Glycerin; Caprylyl/Capryl Glucoside; Polysorbate; Phenoxyethanol; Ethylhexylglycerin; Fragrance; Chlorphenesin; Lactic Acid; Blue-1 (CI 42090); D&C Yellow No. 10 (CI 47005); D&C Red No. 33 (CI 17200).	Deionized Water (Aqua); Butylene Glycol; Quillaja Saponaria Bark Extract; Saponaria Officinalis Leaf Extract; Hamamelis Virginiana (Wich Hazel) Extract; Glycerin; Caprylyl/Capryl Glucoside; Polysorbate; Phenoxyethanol; Ethylhexylglycerin; Fragrance; Chlorphenesin; Lactic Acid; Blue-1 (CI 42090); D&C Yellow No. 10 (CI 47005); D&C Red No. 33 (CI 17200).	Alkaline toner removes makeup residue and oil.	Siltili toner makııaj qaldyqtary men maıdy ketiredi.	Apply to cotton pad and cleanse skin.	Maqta dıskisine jaǵyp, terini tazartańyz.	Cleansing	Tazartý
42	Christina Балансирующий тонер Forever Young	Hexylene Glycol; Chlorphenesin; Caprylyl Glycol; Glycolic Acid; Lactic Acid; Sodium Hydroxide; Propylene Glycol; Fragrance; Deionized Water(Aqua); Phenoxyethanol; Quillaja Saponaria Bark Extract; Saponaria Officinalis Leaf Extract; Hamamelis Virginiana Water; Polysorbate-20; Decyl Glucoside; Blue-1 (CI 42090); D; D; C Yellow No. 10 (CI 47005); C Red No. 33 (CI 17200).	Тоник с фруктовыми кислотами снижает рН кожи, показан для возрастной комбинированной и пористой кожи. Борется с гиперкератозом и пигментацией: «растворяет» поверхностные ороговевшие клетки эпидермиса, обеспечивает их удаление вместе с избытком меланиновых отложений. Улучшает проницаемость рогового слоя.Смягчает и обновляет кожу, стимулирует микроциркуляцию, выравнивает цвет лица.	Нанести препарат на ватный диск и очистить кожу. Рекомендуется применять 1 раз в день (вечером после демакияжа), если кожа сухая. Если кожа жирная или комбинированная, можно применять 2 раза в день. Не использовать на орбитальной области.	Очищение	2	29	3	10844	35	/static/cosmetics/Christina Forever Young Balancing Toner.webp	130	Christina Forever Young Balancing Toner	Christina Forever Young Tepe-teńdikti Saqtaýshy Toneri	Hexylene Glycol; Chlorphenesin; Caprylyl Glycol; Glycolic Acid; Lactic Acid; Sodium Hydroxide; Propylene Glycol; Fragrance; Deionized Water(Aqua); Phenoxyethanol; Quillaja Saponaria Bark Extract; Saponaria Officinalis Leaf Extract; Hamamelis Virginiana Water; Polysorbate-20; Decyl Glucoside; Blue-1 (CI 42090); D; D; C Yellow No. 10 (CI 47005); C Red No. 33 (CI 17200).	Hexylene Glycol; Chlorphenesin; Caprylyl Glycol; Glycolic Acid; Lactic Acid; Sodium Hydroxide; Propylene Glycol; Fragrance; Deionized Water(Aqua); Phenoxyethanol; Quillaja Saponaria Bark Extract; Saponaria Officinalis Leaf Extract; Hamamelis Virginiana Water; Polysorbate-20; Decyl Glucoside; Blue-1 (CI 42090); D; D; C Yellow No. 10 (CI 47005); C Red No. 33 (CI 17200).	Fruit acid toner lowers skin pH. Fights hyperkeratosis and pigmentation.	Jemis qyshqyldary bar toner teri pH-yn tómendetedi. Gıperkeratoz jáne pıgmentatsııamen kúresedi.	Apply to cotton pad and cleanse. Use once or twice daily.	Maqta dıskisine jaǵyp, tazartańyz. Kúnine bir nemese eki ret qoldanyńyz.	Cleansing	Tazartý
46	ROUND LAB Успокаивающий тонер с полынью	Water, Dipropylene Glycol, Glycerin, 1,2-Hexanediol, Glycereth-26, Artemisia Vulgaris Extract, Pentylene Glycol, Chondrus Crispus Extract, Betaine, Panthenol, Saccharum Officinarum (Sugarcane) Extract, Propanediol, Polyglyceryl-10 Laurate, Xylitol, Ethylhexylglycerin, Artemisia Princeps Leaf Extract, Allantoin, Chlorella Vulgaris Extract, Dipotassium Glycyrrhizate, Glucose, Butylene Glycol, Carbomer, Fructooligosaccharides, Fructose, Xanthan Gum, Biosaccharide Gum-1, Camellia Sinensis Leaf Extract, Salvia Officinalis (Sage) Oil, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Madecassoside, Tocopherol.	Тонер для лица увлажняет кожу, дарит чувство комфорта и свежести. Экстракт полыни успокаивает кожу и поддерживает её здоровый вид. Мадекассосид и азиатиковая кислота снижают чувствительность, укрепляют защитный барьер и восстанавливают. Пантенол и бетаин усиливают успокаивающий эффект, чтобы кожа оставалась увлажненной. Не оставляет липкости. Подходит для чувствительной и проблемной кожи.	После очищения лица нанесите тонер ладонями на сухое лицо и распределите легкими похлопывающими движениями.	Увлажнение, успокаивающее	2	29	10	9591	\N	/static/cosmetics/Round Lab Mugwort calming toner.webp	200	Round Lab Mugwort Calming Toner	Round Lab Mugwort Tynyshtandyrǵysh Toneri	Water, Dipropylene Glycol, Glycerin, 1,2-Hexanediol, Glycereth-26, Artemisia Vulgaris Extract, Pentylene Glycol, Chondrus Crispus Extract, Betaine, Panthenol, Saccharum Officinarum (Sugarcane) Extract, Propanediol, Polyglyceryl-10 Laurate, Xylitol, Ethylhexylglycerin, Artemisia Princeps Leaf Extract, Allantoin, Chlorella Vulgaris Extract, Dipotassium Glycyrrhizate, Glucose, Butylene Glycol, Carbomer, Fructooligosaccharides, Fructose, Xanthan Gum, Biosaccharide Gum-1, Camellia Sinensis Leaf Extract, Salvia Officinalis (Sage) Oil, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Madecassoside, Tocopherol.	Water, Dipropylene Glycol, Glycerin, 1,2-Hexanediol, Glycereth-26, Artemisia Vulgaris Extract, Pentylene Glycol, Chondrus Crispus Extract, Betaine, Panthenol, Saccharum Officinarum (Sugarcane) Extract, Propanediol, Polyglyceryl-10 Laurate, Xylitol, Ethylhexylglycerin, Artemisia Princeps Leaf Extract, Allantoin, Chlorella Vulgaris Extract, Dipotassium Glycyrrhizate, Glucose, Butylene Glycol, Carbomer, Fructooligosaccharides, Fructose, Xanthan Gum, Biosaccharide Gum-1, Camellia Sinensis Leaf Extract, Salvia Officinalis (Sage) Oil, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Madecassoside, Tocopherol.	Toner moisturizes and soothes the skin. Mugwort extract supports healthy skin appearance.	Toner terini ylǵaldandyrady jáne tynyshtandyrady. Jýsan syǵyndysy teriniń saý kórinisin qoldaıdy.	Apply with palms to dry face after cleansing.	Tazartýdan keıin qurǵaq betke alaqanmen jaǵyńyz.	Moisturizing, soothing	Ylǵaldandyrý, tynyshtandyrý
1	ROUND LAB Увлажняющий пэд с березовым соком	Water, Dipropylene Glycol, Glycerin, Betula Platyphylla Japonica Juice, Xylitylglucoside, Anhydroxylitol, Xylitol, Glucose, Dipotassium Glycyrrhizate, Sodium Hyaluronate, Panthenol, Glyceryl Glucoside, Glyceryl Caprylate, Hyaluronic Acid, Hydrolyzed Hyaluronic Acid, Ascorbic Acid, Allantoin, 1,2-Hexanediol, Arginine, Hexylene Glycol, Hydroxyacetophenone, Disodium EDTA, Xanthan Gum, Carbomer.	Тонер-пэды для лица дарят мгновенное увлажнение и чувство прохлады, снижают чувствительность. Березовый сок, богатый аминокислотами и минералами, делает кожу напитанной. Гиалуроновая кислота и запатентованный увлажняющий компонент Aquaxil помогают коже оставаться увлажненной как можно дольше и предотвращают сухость. Пантенол и аллантоин успокаивают. Подходит для сухой, чувствительной и обезвоженной жирной кожи.	Протрите пэдом чистую и сухую кожу лица. Можно использовать как маску: нанесите на кожу на 3-5 минут.	Увлажняет и успокаивают. Подходит для сухой, чувствительной и обезвоженной жирной кожи.	3	16	10	19872	14	/static/cosmetics/ROUND LAB Birch juice moisturizing pad.webp	10	ROUND LAB Birch Juice Moisturizing Pad	ROUND LAB Birch Juice Ylǵaldandyrǵysh Pádteri	Water, Dipropylene Glycol, Glycerin, Betula Platyphylla Japonica Juice, Xylitylglucoside, Anhydroxylitol, Xylitol, Glucose, Dipotassium Glycyrrhizate, Sodium Hyaluronate, Panthenol, Glyceryl Glucoside, Glyceryl Caprylate, Hyaluronic Acid, Hydrolyzed Hyaluronic Acid, Ascorbic Acid, Allantoin, 1,2-Hexanediol, Arginine, Hexylene Glycol, Hydroxyacetophenone, Disodium EDTA, Xanthan Gum, Carbomer.	Water, Dipropylene Glycol, Glycerin, Betula Platyphylla Japonica Juice, Xylitylglucoside, Anhydroxylitol, Xylitol, Glucose, Dipotassium Glycyrrhizate, Sodium Hyaluronate, Panthenol, Glyceryl Glucoside, Glyceryl Caprylate, Hyaluronic Acid, Hydrolyzed Hyaluronic Acid, Ascorbic Acid, Allantoin, 1,2-Hexanediol, Arginine, Hexylene Glycol, Hydroxyacetophenone, Disodium EDTA, Xanthan Gum, Carbomer.	Face toner pads provide instant hydration and a cooling sensation, reducing sensitivity. Birch sap, rich in amino acids and minerals, nourishes the skin.	Betke arnalǵan toner-pádter mezgildik ylǵaldandyrýdy jáne salqyndyq sezimin syılaıdy, sezimtaldyqty tómendetedi. Amın qyshqyldary men mıneraldarǵa baı qalyńqı shyryny terini qorektendiredi.	Wipe clean and dry face with the pad. Can be used as a mask: apply to skin for 3-5 minutes.	Taza jáne qurǵaq betti pádpen súrtińiz. Maska retinde qoldanýǵa bolady: terige 3-5 mınýtqa qaldyryńyz.	Moisturizing, soothing	Ylǵaldandyrý, tynyshtandyrý
2	ROUND LAB Увлажняющий очищающий гель с березовым соком	Water, Glycerin, Sodium Cocoyl Alaninate, Lauryl Hydroxysultaine, Disodium Cocoamphodiacetate, Sodium Methyl Cocoyl Taurate, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Betula Platyphylla Japonica Juice, Butylene Glycol, Sodium Hyaluronate, Hyaluronic Acid, Sodium Chloride, Caprylyl Glycol, Coco-Glucoside, Artemisia Annua Extract, Citric Acid, Sodium Cocoyl Isethionate, Disodium EDTA, Anthemis Nobilis Flower Oil, Pinus Sylvestris Leaf Oil, Hexylene Glycol, Quillaja Saponaria Bark Extract, Glyceryl Caprylate, Glyceryl Glucoside, Ascorbic Acid, 1,2-Hexanediol.	Гель создает густую пенку, которая мягко очищает кожу от загрязнений, остатков макияжа и излишков себума, поддерживает её гидролипидный баланс и оставляет чувство свежести. Березовый сок, богатый аминокислотами и минералами, делает кожу напитанной. Гиалуроновая кислота насыщает достаточным количеством влаги, чтобы кожа оставалась увлажненной в течение всего дня. Витамин C дарит антиоксидантный эффект. Подходит для сухой, чувствительной и обезвоженной жирной кожи.	Распределите немного геля на влажных ладонях и вспеньте. Помассируйте лицо пенкой, а затем тщательно смойте теплой водой.	Увлажнение, очищение	1	2	10	6834	14	/static/cosmetics/ROUND LAB Birch juice moisturizing cleanser.webp	100	ROUND LAB Birch Juice Moisturizing Cleanser	ROUND LAB Birch Juice Ylǵaldandyrǵysh Tazartqyshy	Water, Glycerin, Sodium Cocoyl Alaninate, Lauryl Hydroxysultaine, Disodium Cocoamphodiacetate, Sodium Methyl Cocoyl Taurate, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Betula Platyphylla Japonica Juice, Butylene Glycol, Sodium Hyaluronate, Hyaluronic Acid, Sodium Chloride, Caprylyl Glycol, Coco-Glucoside, Artemisia Annua Extract, Citric Acid, Sodium Cocoyl Isethionate, Disodium EDTA, Anthemis Nobilis Flower Oil, Pinus Sylvestris Leaf Oil, Hexylene Glycol, Quillaja Saponaria Bark Extract, Glyceryl Caprylate, Glyceryl Glucoside, Ascorbic Acid, 1,2-Hexanediol.	Water, Glycerin, Sodium Cocoyl Alaninate, Lauryl Hydroxysultaine, Disodium Cocoamphodiacetate, Sodium Methyl Cocoyl Taurate, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Betula Platyphylla Japonica Juice, Butylene Glycol, Sodium Hyaluronate, Hyaluronic Acid, Sodium Chloride, Caprylyl Glycol, Coco-Glucoside, Artemisia Annua Extract, Citric Acid, Sodium Cocoyl Isethionate, Disodium EDTA, Anthemis Nobilis Flower Oil, Pinus Sylvestris Leaf Oil, Hexylene Glycol, Quillaja Saponaria Bark Extract, Glyceryl Caprylate, Glyceryl Glucoside, Ascorbic Acid, 1,2-Hexanediol.	The gel creates a thick foam that gently cleanses the skin of impurities, makeup residue, and excess sebum, maintaining its hydrolipidic balance.	Gel terini lastanýdan, makııaj qaldyqtarynan jáne artyq sebummnan jumsaq tazarta otyryp, gidrolipıdtik tepe-teńdikti saqtaıtyn qalyń kóbik túzedi.	Spread a small amount of gel on wet palms and lather. Massage the face with foam, then rinse thoroughly with warm water.	Azdaǵan geldi dymqyl alaqanǵa jaǵyp, kóbiktendirińiz. Betti kóbikpen massajdańyz, sosyn jyly sýmen jaqsylap shaıyńyz.	Moisturizing, cleansing	Ylǵaldandyrý, tazartý
3	ROUND LAB Сыворотка с соевыми бобами	Water, Propanediol, Glycerin, Glycereth-26, 1,2-Hexanediol, Coco-Caprylate/Caprate, Panthenol, Glycine Max (Soybean) Seed Extract, Polyglyceryl-3 Distearate, Betaine, Butylene Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Hydrogenated Lecithin, Xanthan Gum, Mannitol, Microcrystalline Cellulose, Zea Mays (Corn) Starch, Tromethamine, Squalane, Polyacrylate Crosspolymer-6, Ethylhexylglycerin, Adenosine, Glyceryl Stearate Citrate, Lactobacillus/Rye Flour Ferment, Lactobacillus/Soymilk Ferment Filtrate, Bacillus/Soybean Ferment Extract, Kaolin, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Ascorbyl Glucoside, Trehalose, Dipeptide Diaminobutyroyl Benzylamide Diacetate, Tocopherol, Niacinamide, Magnesium Chloride, Tetradecyl Aminobutyroylvalylaminobutyric Urea Trifluoroacetate, Folic Acid, Pantothenic Acid, Pyridoxine, Thiamine HCl, Cetearyl Alcohol, Stearic Acid, Cyanocobalamin, Hydroxydecyl Ubiquinone, Riboflavin, Ceramide NP, Ceramide NS, Cholesterol, Phytosphingosine, Ceramide AP, Ceramide AS, Ceramide EOP.	Сыворотка для лица глубоко увлажняет и восстанавливает сухую кожу, придает ей сияние. Экстракт бобов черной сои и пятикратный керамид укрепляют защитный барьер, усиливают упругость и эластичность. Молочно-кремовая формула легко впитывается. Подходит для чувствительной кожи.	После очищения лица и тонера нанесите сыворотку на коже легкими похлопывающими движениями.	Увлажнение, восстановление	3	4	10	11040	20	/static/cosmetics/ROUND LAB Soybean serum.webp	150	ROUND LAB Soybean Serum	ROUND LAB Soybean Sarysýy	Water, Propanediol, Glycerin, Glycereth-26, 1,2-Hexanediol, Coco-Caprylate/Caprate, Panthenol, Glycine Max (Soybean) Seed Extract, Polyglyceryl-3 Distearate, Betaine, Butylene Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Hydrogenated Lecithin, Xanthan Gum, Mannitol, Microcrystalline Cellulose, Zea Mays (Corn) Starch, Tromethamine, Squalane, Polyacrylate Crosspolymer-6, Ethylhexylglycerin, Adenosine, Glyceryl Stearate Citrate, Lactobacillus/Rye Flour Ferment, Lactobacillus/Soymilk Ferment Filtrate, Bacillus/Soybean Ferment Extract, Kaolin, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Ascorbyl Glucoside, Trehalose, Dipeptide Diaminobutyroyl Benzylamide Diacetate, Tocopherol, Niacinamide, Magnesium Chloride, Tetradecyl Aminobutyroylvalylaminobutyric Urea Trifluoroacetate, Folic Acid, Pantothenic Acid, Pyridoxine, Thiamine HCl, Cetearyl Alcohol, Stearic Acid, Cyanocobalamin, Hydroxydecyl Ubiquinone, Riboflavin, Ceramide NP, Ceramide NS, Cholesterol, Phytosphingosine, Ceramide AP, Ceramide AS, Ceramide EOP.	Water, Propanediol, Glycerin, Glycereth-26, 1,2-Hexanediol, Coco-Caprylate/Caprate, Panthenol, Glycine Max (Soybean) Seed Extract, Polyglyceryl-3 Distearate, Betaine, Butylene Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Hydrogenated Lecithin, Xanthan Gum, Mannitol, Microcrystalline Cellulose, Zea Mays (Corn) Starch, Tromethamine, Squalane, Polyacrylate Crosspolymer-6, Ethylhexylglycerin, Adenosine, Glyceryl Stearate Citrate, Lactobacillus/Rye Flour Ferment, Lactobacillus/Soymilk Ferment Filtrate, Bacillus/Soybean Ferment Extract, Kaolin, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Ascorbyl Glucoside, Trehalose, Dipeptide Diaminobutyroyl Benzylamide Diacetate, Tocopherol, Niacinamide, Magnesium Chloride, Tetradecyl Aminobutyroylvalylaminobutyric Urea Trifluoroacetate, Folic Acid, Pantothenic Acid, Pyridoxine, Thiamine HCl, Cetearyl Alcohol, Stearic Acid, Cyanocobalamin, Hydroxydecyl Ubiquinone, Riboflavin, Ceramide NP, Ceramide NS, Cholesterol, Phytosphingosine, Ceramide AP, Ceramide AS, Ceramide EOP.	Facial serum deeply moisturizes and restores dry skin, giving it a glow. Black soybean extract and ceramides strengthen the protective barrier.	Bet sarysýy qurǵaq terini tereń ylǵaldandyrady jáne qalpyna keltiredi, oǵan jarqyraý beredi. Qara soıa syǵyndysy men keramıdter qorǵanys kedergisin nyǵaıtady.	After cleansing and toning, apply the serum to the skin with light patting movements.	Tazartý men tonerden keıin sarysýdy terige jeńil qaqqylaý qozǵalysymen jaǵyńyz.	Moisturizing, restoring	Ylǵaldandyrý, qalpyna keltirý
4	ARAVIA PROFESSIONAL Очищающий гель анти-акне	Aqua, Sodium Cocoyl Glutamate, Coco-Glucoside, Glycerin, Xanthan Gum, Phenoxyethanol, Citric Acid, Allantoin, PEG-35 Castor Oil, Sulfurized TEA-Ricinoleate, Propylene Glycol, Ethylhexylglycerin, Salicylic Acid, Triethanolamine, Melaleuca Alternifolia Leaf Oil.	Профессиональная формула очищающего геля разработана для глубокого и бережного удаления загрязнений, остатков макияжа и излишней сальности с поверхности жирной и проблемной кожи, склонной к появлению акне. Комплексное действие активных ингредиентов помогает нормализовать секрецию сальных желез, очищает поры, снимает жирный блеск, помогает восстановить естественный баланс микрофлоры кожи, подавляет размножение патогенных бактерий, вызывающих появление воспалений, черных точек и акне.	Небольшое количество геля нанесите на влажную кожу лица, шеи и декольте. Очистите кожу легкими массажными движениями. Смойте водой.	Очищение, матирование	1	2	1	3522	\N	/static/cosmetics/ARAVIA PROFESSIONAL Anti-Acne Gel Cleanser.webp	200	ARAVIA PROFESSIONAL Anti-Acne Gel Cleanser	ARAVIA PROFESSIONAL Anti-Acne Gel Tazartqyshy	Aqua, Sodium Cocoyl Glutamate, Coco-Glucoside, Glycerin, Xanthan Gum, Phenoxyethanol, Citric Acid, Allantoin, PEG-35 Castor Oil, Sulfurized TEA-Ricinoleate, Propylene Glycol, Ethylhexylglycerin, Salicylic Acid, Triethanolamine, Melaleuca Alternifolia Leaf Oil.	Aqua, Sodium Cocoyl Glutamate, Coco-Glucoside, Glycerin, Xanthan Gum, Phenoxyethanol, Citric Acid, Allantoin, PEG-35 Castor Oil, Sulfurized TEA-Ricinoleate, Propylene Glycol, Ethylhexylglycerin, Salicylic Acid, Triethanolamine, Melaleuca Alternifolia Leaf Oil.	Professional cleansing gel formula designed for deep and gentle removal of impurities for oily and problem skin prone to acne.	Aknemen kúreske beıim maıly jáne problemaly terini tereń ári jumsaq tazartýǵa arnalǵan kásibı gel formulas.	Apply a small amount to wet skin of the face, neck, and décolleté. Cleanse with light massage movements. Rinse with water.	Geldiń az mólsherin bet, moıyn jáne dekolte aımaǵynyń dymqyl terisine jaǵyńyz. Jeńil massaj qozǵalysymen tazartańyz. Sýmen shaıyńyz.	Cleansing, matting	Tazartý, kúńgirttendirý
81	OKOLO Обновляющая эссенция для лица	Aqua (water), mandelic acid, propanediol, sodium hydroxide, hydroxyacetophenone, xanthan gum, 1,2-hexanediol, caprylyl glycol, gluconolactone, tremella fuciformis (mushroom) extract, sodium benzoate, calcium gluconate.	Тусклой коже с проявлениями пигментации, расширенными порами и первыми признаками старения необходимо сочетание увлажнения и мягкого отшелушивания. Обновляющая эссенция для лица Glow Revealer Essence содержит 5% миндальную кислоту и экстракт гриба темелла, которые комплексно воздействуют на качество кожи, делая ее более ровной, гладкой и увлажненной.\n\nЛегкая текстура эссенции быстро впитывается, не оставляя липкого слоя или эффекта пленки. При регулярном применении кожа преображается: тон выравнивается, воспаления и пигментация уменьшаются.\n\nОсновные активы:\n• Миндальная кислота 5% — АНА-кислота, которую получают из горького миндаля. Действует как мягкий эксфолиант, удаляя омертвевшие клетки с поверхности кожи, а также борется с воспалениями благодаря антибактериальным свойствам.\n• Экстракт гриба тремеллы — растительная альтернатива гиалуроновой кислоты, обладающая непревзойденными увлажняющими свойствами. Удерживает влагу в верхних слоях кожи и помогает улучшить кожный барьер, укрепляя его и предотвращая потерю влаги.\n\nПолезно знать:\n- Деликатное отшелушивание и увлажнение\n- 92% натуральных ингредиентов\n- Подходит веганам\n- Не тестируется на животных\n- Без GMO\n- Без парабенов\n- Без силиконов\n- Без PEG	Нанесите эссенцию на очищенную кожу лица перед увлажняющим кремом. Распределите несколько капель похлопывающими движениями подушечек пальцев. Эссенцию также можно наносить с помощью ватного диска. Перед выходом на улицу используйте солнцезащитное средство. Чувствительная и реактивная кожа? Начните с небольшого количества эссенции один - два раза в неделю. Не используйте, если кожа раздражена или повреждена.	Против признаков старения, против тусклости кожи, против пигментных пятен, для сужения пор	2	5	8	15300	35	/static/cosmetics/OKOLO Glow Revealer Essence.webp	40	OKOLO Glow Revealer Essence	OKOLO Glow Revealer Essentsııasy	Aqua (water), mandelic acid, propanediol, sodium hydroxide, hydroxyacetophenone, xanthan gum, 1,2-hexanediol, caprylyl glycol, gluconolactone, tremella fuciformis (mushroom) extract, sodium benzoate, calcium gluconate.	Aqua (water), mandelic acid, propanediol, sodium hydroxide, hydroxyacetophenone, xanthan gum, 1,2-hexanediol, caprylyl glycol, gluconolactone, tremella fuciformis (mushroom) extract, sodium benzoate, calcium gluconate.	Essence with 5% mandelic acid exfoliates and moisturizes dull skin.	5% badam qyshqyly bar essentsııa kúńgirt terini qabirshaqtandyrady jáne ylǵaldandyrady.	Apply to cleansed skin before moisturizer.	Ylǵaldandyrǵysh kremnen buryn tazartylǵan terige jaǵyńyz.	Anti-aging, anti-dullness, anti-pigmentation, pore tightening	Qartaıýǵa qarsy, kúńgirt terige qarsy, pıgmentatsııaǵa qarsy, tesikterdi taryltý
5	ARAVIA PROFESSIONAL Энзимная пудра Glow-C для сияния	Disodium Lauryl Sulfosuccinate, Papain, Microcrystalline Cellulose, Starch, Maltodextrin, Hydroxypropyl Methylcellulose, Sodium Ascorbyl Phosphate, Parfume.	Энзимная пудра для умывания с папаином и витамином С не только глубоко очищает кожу лица, но и выравнивает тон кожи, уменьшает пигментацию, придавая коже естественное сияние.	Глубокое очищение на этапе умывания 1-3 раза в неделю. Небольшое количество пудры насыпать в смоченную водой ладонь. Вспенить средство и массажными движениями нанести на влажную кожу лица и шеи, избегая области вокруг глаз. Смыть водой.	Очищение, против тусклости кожи	1	10	1	4950	\N	/static/cosmetics/ARAVIA PROFESSIONAL Glow-C Enzyme Powder.webp	100	ARAVIA PROFESSIONAL Glow-C Enzyme Powder	ARAVIA PROFESSIONAL Glow-C Enzımdik Pýdrasy	Disodium Lauryl Sulfosuccinate, Papain, Microcrystalline Cellulose, Starch, Maltodextrin, Hydroxypropyl Methylcellulose, Sodium Ascorbyl Phosphate, Parfume.	Disodium Lauryl Sulfosuccinate, Papain, Microcrystalline Cellulose, Starch, Maltodextrin, Hydroxypropyl Methylcellulose, Sodium Ascorbyl Phosphate, Parfume.	Enzyme cleansing powder with papain and Vitamin C deeply cleanses, evens skin tone, and reduces pigmentation.	Papaın jáne S dárýmeni bar enzımdik jýyný pýdrasy terini tereń tazartady, túsin tegisep, pıgmentatsııany azaıtady.	Pour a small amount of powder into a wet palm. Lather and apply to wet skin, avoiding the eye area. Rinse with water.	Pýdranyń az mólsherin dymqyl alaqanǵa quıyńyz. Kóbiktendirip, kóz aınalasynan basqa dymqyl terige jaǵyńyz. Sýmen shaıyńyz.	Cleansing, anti-dullness	Tazartý, kúńgirt terige qarsy
6	ARAVIA PROFESSIONAL Балансирующий тонер	(INCI) Aqua, Rosmarinus Officinalis (Rosemary) Leaf Extract, Bidens Tripartita Flower Extract, Chelidonium majus Extract, Salvia Sclarea Flower Extract, Plantago Major Leaf Extract, Glycerin, Urea, Pantenol, PEG-40 Hydrogenated Castor Oil, Allantoin, Salicylic Acid, Sulfurized TEA-Ricinoleate, DMDM Hydantoin, Iodopropynyl Butylcarbamate, Sodium Hydroxide	Балансирующий тонер для лица предназначен для жирной кожи. Гидролаты растений (розмарина, череды, чистотела, шалфея, подорожника) оказывают тонизирующее, противовоспалительное, успокаивающее и увлажняющее действие. Салициловая кислота способствует отшелушиванию омертвевших клеток, ускоряет выравнивание и обновление кожи. Средство улучшает микроциркуляцию, сокращает выделению себума, нормализует работу сальной железы, подавляет воспалительные процессы, минимизирует следы постакне. Быстро и надолго освежает и матирует кожу.	Нанести тоник на кожу с помощью ватного диска или салфетки.	Матирование, увлажнение, тонизирование	2	29	1	2555	\N	/static/cosmetics/ARAVIA PROFESSIONAL Sebum Free Toner.webp	150	ARAVIA PROFESSIONAL Sebum Free Toner	ARAVIA PROFESSIONAL Sebum Free Toneri	(INCI) Aqua, Rosmarinus Officinalis (Rosemary) Leaf Extract, Bidens Tripartita Flower Extract, Chelidonium majus Extract, Salvia Sclarea Flower Extract, Plantago Major Leaf Extract, Glycerin, Urea, Pantenol, PEG-40 Hydrogenated Castor Oil, Allantoin, Salicylic Acid, Sulfurized TEA-Ricinoleate, DMDM Hydantoin, Iodopropynyl Butylcarbamate, Sodium Hydroxide	(INCI) Aqua, Rosmarinus Officinalis (Rosemary) Leaf Extract, Bidens Tripartita Flower Extract, Chelidonium majus Extract, Salvia Sclarea Flower Extract, Plantago Major Leaf Extract, Glycerin, Urea, Pantenol, PEG-40 Hydrogenated Castor Oil, Allantoin, Salicylic Acid, Sulfurized TEA-Ricinoleate, DMDM Hydantoin, Iodopropynyl Butylcarbamate, Sodium Hydroxide	Balancing face toner for oily skin. Plant hydrolats provide toning and soothing effects. Salicylic acid promotes exfoliation.	Maıly terige arnalǵan tepe-teńdik saqtaýshy toner. Ósimdik gıdrolattary tonızırleıtin jáne tynyshtandyratyn áser beredi. Salıtsıl qyshqyly qabirshaqtanýǵa kómektesedi.	Apply toner to the skin using a cotton pad or tissue.	Tonerti maqta dıskisi nemese salfetka kómegimen terige jaǵyńyz.	Matting, moisturizing, toning	Kúńgirttendirý, ylǵaldandyrý, tonızırleý
9	NUNKORO Сыворотка флюид-крем Watermilk	Water (Aqua), Glycerin, Propanediol, Caprylic/Capric Triglyceride, Dicaprylyl Carbonate, Polyglyceryl-3 Methylglucose Distearate, Squalane, Niacinamide, Behenyl Alcohol, 1,2-Hexanediol, Xylitol, Trehalose, Sodium Stearoyl Glutamate, Pentaerythrityl Tetraethylhexanoate, Butyrospermum Parkii (Shea) Butter, Panthenol, Cetearyl Alcohol, Caprylyl Glycol, Ethylhexylglycerin, Citric Acid, Tocopherol.	Интенсивно увлажняющая сыворотка-трансформер тройного действия. Благодаря инновационной «умной» формуле сыворотка адаптирует свою текстуру в зависимости от типа кожи, на которую она наносится и с которой взаимодействует. На сухой и обезвоженной коже сыворотка трансформируется в кремовую форму с нежной текстурой, а при взаимодействии с нормальной и комбинированной кожей приобретает более жидкую консистенцию флюида. Входящие в состав формулы ниацинамид и растительный сквалан способствуют регенерации клеток эпидермиса, повышают его эластичность и поддерживают естественное сияние кожи.	На предварительно очищенную кожу нанесите несколько капель средства и равномерно распределите мягкими массажными движениями по лицу, шее и зоне декольте. Используйте утром и/или вечером.	Увлажнение, против признаков старения, выравнивание тона	3	4	9	28800	35	/static/cosmetics/NUNKORO Watermilk fluid-to-cream serum.webp	100	NUNKORO Watermilk Fluid-to-Cream Serum	NUNKORO Watermilk Flıýıd-Krem Sarysýy	Water (Aqua), Glycerin, Propanediol, Caprylic/Capric Triglyceride, Dicaprylyl Carbonate, Polyglyceryl-3 Methylglucose Distearate, Squalane, Niacinamide, Behenyl Alcohol, 1,2-Hexanediol, Xylitol, Trehalose, Sodium Stearoyl Glutamate, Pentaerythrityl Tetraethylhexanoate, Butyrospermum Parkii (Shea) Butter, Panthenol, Cetearyl Alcohol, Caprylyl Glycol, Ethylhexylglycerin, Citric Acid, Tocopherol.	Water (Aqua), Glycerin, Propanediol, Caprylic/Capric Triglyceride, Dicaprylyl Carbonate, Polyglyceryl-3 Methylglucose Distearate, Squalane, Niacinamide, Behenyl Alcohol, 1,2-Hexanediol, Xylitol, Trehalose, Sodium Stearoyl Glutamate, Pentaerythrityl Tetraethylhexanoate, Butyrospermum Parkii (Shea) Butter, Panthenol, Cetearyl Alcohol, Caprylyl Glycol, Ethylhexylglycerin, Citric Acid, Tocopherol.	Intensely moisturizing triple-action transformer serum. Adapts texture based on skin type.	Úsh ese áser etetin qarqyndy ylǵaldandyrǵysh transformer-sarysý. Teri túrine baılanysty tekstýrasyn beıimdeıdi.	Apply a few drops to cleansed skin and distribute evenly.	Tazartylǵan terige birneshe tamshysyn jaǵyp, tegis tarańyz.	Moisturizing, anti-aging, even tone	Ylǵaldandyrý, qartaıýǵa qarsy, tegis tús
10	Beauty of Joseon Восстанавливающая сыворотка Женьшень + Муцин улитки	Panax Ginseng Root Water, Water, Butylene Glycol, Snail Secretion Filtrate, Dipropylene Glycol, 1,2-Hexanediol, Glycerin, Niacinamide, Propanediol, Trehalose Carbomer, Tromethamine, Xanthan Gum, Centella Asiatica Extract, Ganoderma Lucidum (Mushroom) Extract, Panax Ginseng Root Extract, Malt Extract, Sodium Polyacrylate, Adenosine, Glyceryl Acrylate/Acrylic Acid Copolymer, Disodium EDTA, Phellinus Linteus Extract, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid, Forsythia Suspensa Fruit Extract, Lonicera Japonica (Honeysuckle) Flower Extract, Scutellaria Baicalensis Root Extract, Sodium Acetylated Hyaluronate.	Сыворотка с гидролатом женьшеня и муцином улитки создана для уставшей кожи, теряющей тонус. Средство восстанавливает жизненную силу кожи, дарит глубокое и длительное увлажнение, действует против морщин и повышает эластичность кожи. Формула тонизирует кожу и помогает усилить её естественную защиту от стресса и негативных внешних факторов.	Нанесите 2-3 капли сыворотки на лицо, равномерно распределите средство и аккуратно похлопайте по коже для более быстрого впитывания.	Увлажнение, против признаков старения, тонизирование	3	4	2	7281	35	/static/cosmetics/Beauty of Joseon Revive Serum Ginseng+Snail Mucin.webp	70	Beauty of Joseon Revive Serum Ginseng+Snail Mucin	Beauty of Joseon Ginseng+Snail Mucin Qalpyna Keltirýshi Sarysýy	Panax Ginseng Root Water, Water, Butylene Glycol, Snail Secretion Filtrate, Dipropylene Glycol, 1,2-Hexanediol, Glycerin, Niacinamide, Propanediol, Trehalose Carbomer, Tromethamine, Xanthan Gum, Centella Asiatica Extract, Ganoderma Lucidum (Mushroom) Extract, Panax Ginseng Root Extract, Malt Extract, Sodium Polyacrylate, Adenosine, Glyceryl Acrylate/Acrylic Acid Copolymer, Disodium EDTA, Phellinus Linteus Extract, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid, Forsythia Suspensa Fruit Extract, Lonicera Japonica (Honeysuckle) Flower Extract, Scutellaria Baicalensis Root Extract, Sodium Acetylated Hyaluronate.	Panax Ginseng Root Water, Water, Butylene Glycol, Snail Secretion Filtrate, Dipropylene Glycol, 1,2-Hexanediol, Glycerin, Niacinamide, Propanediol, Trehalose Carbomer, Tromethamine, Xanthan Gum, Centella Asiatica Extract, Ganoderma Lucidum (Mushroom) Extract, Panax Ginseng Root Extract, Malt Extract, Sodium Polyacrylate, Adenosine, Glyceryl Acrylate/Acrylic Acid Copolymer, Disodium EDTA, Phellinus Linteus Extract, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid, Forsythia Suspensa Fruit Extract, Lonicera Japonica (Honeysuckle) Flower Extract, Scutellaria Baicalensis Root Extract, Sodium Acetylated Hyaluronate.	Serum with ginseng water and snail mucin restores skin vitality, provides deep hydration, and improves elasticity.	Jenshen sýy men ulý mýtsıni bar sarysý teriniń ómir súrý kúshin qalpyna keltiredi, tereń ylǵaldandyrady jáne serpimdiligin arttyrady.	Apply 2-3 drops to face and pat gently to absorb.	Betke 2-3 tamshy jaǵyp, sińýi úshin jaılaap qaqqylańyz.	Moisturizing, anti-aging, toning	Ylǵaldandyrý, qartaıýǵa qarsy, tonızırleý
17	Beauty of Joseon Освежающий тонер с зеленой сливой (AHA + BHA)	Water, Prunus Mume Fruit Water, Dipropylene Glycol, 1,2-Hexanediol, Tromethamine, Glycolic Acid, Phaseolus Radiatus Seed Extract, Panax Ginseng Root Extract, Oryza Sativa (Rice) Bran Water, Portulaca Oleracea Extract, Butylene Glycol, Glycerin, Salicylic Acid, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Fructose, Tocopherol, Glucose, Sodium PCA, Triethylhexanoin, Diphenyl Dimethicone, C12-14 Pareth-12, Ethylhexylglycerin, Hydrogenated Lecithin, Polyglyceryl-10 Oleate, Tetrasodium EDTA.	Тонер содержит традиционные для Кореи ингредиенты: сделать кожу более чистой, улучшить её текстуру и тон помогают гидролат зеленой азиатской сливы и экстракт бобов мунг. В состав также входят AHA и BHA-кислоты, которые деликатно отшелушивают кожу, удаляя омертвевшие клетки, остатки загрязнений и излишки себума. Продукт дарит коже лица увлажнение и подготавливает её к последующим этапам ухода. Мягкий и легкий тонер, сочетающий кислоты в небольшой концентрации и натуральные растительные ингредиенты, можно использовать утром и вечером. Подходит для всех типов кожи.	Используйте после очищения кожи утром и вечером. Смочите ватный диск тонером и аккуратно протрите кожу лица. Или нанесите чистыми руками на лицо и аккуратно похлопайте ладонями по коже для более быстрого впитывания тонера. При нанесении продукта днем, защищайте кожу с помощью солнцезащитных средств.	Отшелушивание, увлажнение	2	29	2	10465	\N	/static/cosmetics/Beauty of Joseon Green Plum Refreshing Toner AHA+BHA.webp	150	Beauty of Joseon Green Plum Refreshing Toner AHA+BHA	Beauty of Joseon Green Plum AHA+BHA Toneri	Water, Prunus Mume Fruit Water, Dipropylene Glycol, 1,2-Hexanediol, Tromethamine, Glycolic Acid, Phaseolus Radiatus Seed Extract, Panax Ginseng Root Extract, Oryza Sativa (Rice) Bran Water, Portulaca Oleracea Extract, Butylene Glycol, Glycerin, Salicylic Acid, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Fructose, Tocopherol, Glucose, Sodium PCA, Triethylhexanoin, Diphenyl Dimethicone, C12-14 Pareth-12, Ethylhexylglycerin, Hydrogenated Lecithin, Polyglyceryl-10 Oleate, Tetrasodium EDTA.	Water, Prunus Mume Fruit Water, Dipropylene Glycol, 1,2-Hexanediol, Tromethamine, Glycolic Acid, Phaseolus Radiatus Seed Extract, Panax Ginseng Root Extract, Oryza Sativa (Rice) Bran Water, Portulaca Oleracea Extract, Butylene Glycol, Glycerin, Salicylic Acid, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Fructose, Tocopherol, Glucose, Sodium PCA, Triethylhexanoin, Diphenyl Dimethicone, C12-14 Pareth-12, Ethylhexylglycerin, Hydrogenated Lecithin, Polyglyceryl-10 Oleate, Tetrasodium EDTA.	Toner with green plum water and mung bean extract helps clear skin. Contains AHA and BHA acids for gentle exfoliation.	Kók alhora sýy jáne mung burshaǵy syǵyndysy bar toner terini tazartýǵa kómektesedi. Jumsaq qabirshaqtaný úshin AHA jáne BHA qyshqyldary bar.	Apply to a cotton pad and wipe face after cleansing.	Tazartýdan keıin maqta dıskisine quıyp, betti súrtińiz.	Exfoliation, moisturizing	Qabirshaqtaný, ylǵaldandyrý
11	Beauty of Joseon Очищающее масло с женьшенем	Glycine Soja (Soybean) Oil, Cetyl Ethylhexanoate, Sorbeth-30 Tetraoleate, Olea Europaea(Olive) Fruit Oil, Sorbitan Sesquioleate, Helianthus Annuus (Sunflower) Seed Oil,Tocopherol, Panax Ginseng Seed Oil, Ethylhexylglycerin, Eclipta Prostrata Extract, Panax Ginseng Root Extract, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Amber Powder, Moringa Oleifera Seed Oil, Solanum Melongena (Eggplant) Fruit Extract, Curcuma Longa (Turmeric) Root Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Bixa Orellana Seed Oil, Panax Ginseng Berry Extract, Panax Ginseng Root Extract, Butylene Glycol, Water, 1,2-Hexanediol.	Главные составляющие формулы Ginseng Cleansing Oil – масло сои и масло женьшеня. Средство, созданное на основе этих натуральных ингредиентов, помогает поддерживать свежий цвет лица, делает кожу чистой, мягкой и более гладкой, дарит увлажнение, а также укрепляет защиту кожи от негативных внешних факторов. Очищающее масло содержит мицеллярные частицы, благодаря которым тщательно удаляет загрязнения, остатки макияжа и излишки себума. Средство бережно очищает кожу, не вызывая сухости и не забивая поры.	Нанесите средство на ладонь. 1-2 нажатий достаточно, чтобы получить нужное количество масла. Массирующими движениями аккуратно распределите средство по сухой коже лица. Затем тщательно смойте масло водой и продолжите процедуру очищения и ухода за кожей.	Снятие макияжа, очищение	1	6	2	17112	\N	/static/cosmetics/Beauty of Joseon Ginseng Cleansing Oil.webp	80	Beauty of Joseon Ginseng Cleansing Oil	Beauty of Joseon Ginseng Tazartqysh Maıy	Glycine Soja (Soybean) Oil, Cetyl Ethylhexanoate, Sorbeth-30 Tetraoleate, Olea Europaea(Olive) Fruit Oil, Sorbitan Sesquioleate, Helianthus Annuus (Sunflower) Seed Oil,Tocopherol, Panax Ginseng Seed Oil, Ethylhexylglycerin, Eclipta Prostrata Extract, Panax Ginseng Root Extract, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Amber Powder, Moringa Oleifera Seed Oil, Solanum Melongena (Eggplant) Fruit Extract, Curcuma Longa (Turmeric) Root Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Bixa Orellana Seed Oil, Panax Ginseng Berry Extract, Panax Ginseng Root Extract, Butylene Glycol, Water, 1,2-Hexanediol.	Glycine Soja (Soybean) Oil, Cetyl Ethylhexanoate, Sorbeth-30 Tetraoleate, Olea Europaea(Olive) Fruit Oil, Sorbitan Sesquioleate, Helianthus Annuus (Sunflower) Seed Oil,Tocopherol, Panax Ginseng Seed Oil, Ethylhexylglycerin, Eclipta Prostrata Extract, Panax Ginseng Root Extract, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Amber Powder, Moringa Oleifera Seed Oil, Solanum Melongena (Eggplant) Fruit Extract, Curcuma Longa (Turmeric) Root Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Bixa Orellana Seed Oil, Panax Ginseng Berry Extract, Panax Ginseng Root Extract, Butylene Glycol, Water, 1,2-Hexanediol.	Cleansing oil based on soybean and ginseng oils. Gently cleanses without clogging pores.	Soıa jáne jenshen maılary negizinde jasalǵan tazartqysh maı. Tesikterdi bitemeı jumsaq tazartady.	Apply 1-2 pumps to dry skin, massage, and rinse with warm water.	Qurǵaq terige 1-2 basymdy jaǵyp, massajdańyz jáne jyly sýmen shaıyńyz.	Makeup removal, cleansing	Makııajdy ketirý, tazartý
18	Beauty of Joseon Солнцезащитный крем (Рис + Пробиотики)	Water, Dibutyl Adipate, Propanediol, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Polymethylsilsesquioxane, Ethylhexyl Triazone, Niacinamide, Methylene Bis-benzotriazolyl Tetramethylbutylphenol, Coco-Caprylate/Caprate, Caprylyl Methicone, Diethylhexyl Butamido Triazone, Glycerin, 1,2-Hexanediol, Butylene Glycol, Pentylene Glycol, Behenyl Alcohol, Poly C10-30 Alkyl Acrylate, Polyglyceryl-3 Methylglucose Distearate, Decyl Glucoside, Oryza Sativa (Rice) Extract, Tromethamine, Carbomer, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Sodium Stearoyl Glutamate, Polyacrylate Crosspolymer-6, Ethylhexylglycerin, Adenosine, Xanthan Gum, T-Butyl Alcohol, Tocopherol, Oryza Sativa (Rice) Germ Extract, Camellia Sinensis Leaf Extract, Aspergillus Ferment, Bacillus/Soybean Ferment Extract, Cocos Nucifera (Coconut) Fruit Extract, Lactobacillus/Pumpkin Ferment Extract, Lactobacillus/Rice Ferment, Macrocystis Pyrifera (Kelp) Extract, Monascus/Rice Ferment, Panax Ginseng Root Extract, Saccharomyces/Rice Ferment Filtrate, Saccharum Officinarum (Sugarcane) Extract.	Нежный солнцезащитный крем для лица Beauty of Joseon эффективно защищает кожу от солнечных лучей UVA и UVB. Средство, содержащее экстракт риса, также питает и увлажняет кожу, придавая ей естественное сияние. Благодаря легкой кремовой текстуре продукт быстро впитывается, не оставляя липкости, ощущения жирности и белых следов.	Используйте утром/днем на завершающем этапе ухода за кожей. Равномерно распределите по коже лица и шеи.	Защита от солнца, увлажнение, питание	5	1	2	7695	\N	/static/cosmetics/Beauty of Joseon Relief Sun Rice+Probiotics.webp	50	Beauty of Joseon Relief Sun Rice+Probiotics	Beauty of Joseon Relief Sun Rice+Probiotics Kremi	Water, Dibutyl Adipate, Propanediol, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Polymethylsilsesquioxane, Ethylhexyl Triazone, Niacinamide, Methylene Bis-benzotriazolyl Tetramethylbutylphenol, Coco-Caprylate/Caprate, Caprylyl Methicone, Diethylhexyl Butamido Triazone, Glycerin, 1,2-Hexanediol, Butylene Glycol, Pentylene Glycol, Behenyl Alcohol, Poly C10-30 Alkyl Acrylate, Polyglyceryl-3 Methylglucose Distearate, Decyl Glucoside, Oryza Sativa (Rice) Extract, Tromethamine, Carbomer, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Sodium Stearoyl Glutamate, Polyacrylate Crosspolymer-6, Ethylhexylglycerin, Adenosine, Xanthan Gum, T-Butyl Alcohol, Tocopherol, Oryza Sativa (Rice) Germ Extract, Camellia Sinensis Leaf Extract, Aspergillus Ferment, Bacillus/Soybean Ferment Extract, Cocos Nucifera (Coconut) Fruit Extract, Lactobacillus/Pumpkin Ferment Extract, Lactobacillus/Rice Ferment, Macrocystis Pyrifera (Kelp) Extract, Monascus/Rice Ferment, Panax Ginseng Root Extract, Saccharomyces/Rice Ferment Filtrate, Saccharum Officinarum (Sugarcane) Extract.	Water, Dibutyl Adipate, Propanediol, Diethylamino Hydroxybenzoyl Hexyl Benzoate, Polymethylsilsesquioxane, Ethylhexyl Triazone, Niacinamide, Methylene Bis-benzotriazolyl Tetramethylbutylphenol, Coco-Caprylate/Caprate, Caprylyl Methicone, Diethylhexyl Butamido Triazone, Glycerin, 1,2-Hexanediol, Butylene Glycol, Pentylene Glycol, Behenyl Alcohol, Poly C10-30 Alkyl Acrylate, Polyglyceryl-3 Methylglucose Distearate, Decyl Glucoside, Oryza Sativa (Rice) Extract, Tromethamine, Carbomer, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Sodium Stearoyl Glutamate, Polyacrylate Crosspolymer-6, Ethylhexylglycerin, Adenosine, Xanthan Gum, T-Butyl Alcohol, Tocopherol, Oryza Sativa (Rice) Germ Extract, Camellia Sinensis Leaf Extract, Aspergillus Ferment, Bacillus/Soybean Ferment Extract, Cocos Nucifera (Coconut) Fruit Extract, Lactobacillus/Pumpkin Ferment Extract, Lactobacillus/Rice Ferment, Macrocystis Pyrifera (Kelp) Extract, Monascus/Rice Ferment, Panax Ginseng Root Extract, Saccharomyces/Rice Ferment Filtrate, Saccharum Officinarum (Sugarcane) Extract.	Gentle sunscreen effectively protects against UVA and UVB rays. Contains rice extract.	Názik kúnnen qorǵaıtyn krem UVA jáne UVB sáýlelerinen tıimdi qorǵaıdy. Quramynda kúrish syǵyndysy bar.	Apply as the last step of morning skincare routine.	Tańǵy kútimniń sońǵy kezeńi retinde jaǵyńyz.	Sun protection, moisturizing	Kúnnen qorǵaý, ylǵaldandyrý
21	NUNKORO Очищающее средство с углем и рисом	Water (Aqua), Disodium Cocoamphodiacetate, Saccharomyces/Rice Ferment Filtrate, Sodium Chloride, Decyl Glucoside, Potassium Cocoyl Glycinate, Glycerin, Sucrose, Disodium Cocoyl Glutamate, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Potassium Cocoate, Pentylene Glycol, Fragrance (Parfum), Mannitol, Caprylyl Glycol, Microcrystalline Cellulose, Hexylene Glycol, Zea Mays (Corn) Starch, Ethylhexylglycerin, Sodium Phytate, Charcoal Powder, Kaolin, Citric Acid, Arginine, Butylene Glycol, Tocopherol, 1,2-Hexanediol, Cymbopogon Schoenanthus Extract, Hamamelis Virginiana (Witch Hazel) Leaf Extract, Polyglutamic Acid, Chlorella Emersonii Extract.	Нежный гель для глубокого и бережного очищения, а также поддержания барьерных функций кожи. Он эффективно абсорбирует себум и деликатно отшелушивает кожу, не лишая ее влаги благодаря входящим в состав инновационной формулы частицам древесного угля Чеджу. Входящая в состав формулы рисовая вода обеспечивает мощное антиоксидантное действие, даря мгновенное ощущение более гладкой и чистой кожи. Гель подходит для ежедневного применения и предназначен для всех типов кожи.	Нанесите небольшое количество средства на влажную кожу лица круговыми массирующими движениями. Тщательно смойте теплой водой. Средство можно использовать утром и/или вечером.	Очищение, отшелушивание, увлажнение, противовоспалительное действие, против несовершенств	1	2	9	13800	\N	/static/cosmetics/NUNKORO Charcoal rice cleanser.webp	150	NUNKORO Charcoal Rice Cleanser	NUNKORO Charcoal Rice Tazartqysh Geli	Water (Aqua), Disodium Cocoamphodiacetate, Saccharomyces/Rice Ferment Filtrate, Sodium Chloride, Decyl Glucoside, Potassium Cocoyl Glycinate, Glycerin, Sucrose, Disodium Cocoyl Glutamate, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Potassium Cocoate, Pentylene Glycol, Fragrance (Parfum), Mannitol, Caprylyl Glycol, Microcrystalline Cellulose, Hexylene Glycol, Zea Mays (Corn) Starch, Ethylhexylglycerin, Sodium Phytate, Charcoal Powder, Kaolin, Citric Acid, Arginine, Butylene Glycol, Tocopherol, 1,2-Hexanediol, Cymbopogon Schoenanthus Extract, Hamamelis Virginiana (Witch Hazel) Leaf Extract, Polyglutamic Acid, Chlorella Emersonii Extract.	Water (Aqua), Disodium Cocoamphodiacetate, Saccharomyces/Rice Ferment Filtrate, Sodium Chloride, Decyl Glucoside, Potassium Cocoyl Glycinate, Glycerin, Sucrose, Disodium Cocoyl Glutamate, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Potassium Cocoate, Pentylene Glycol, Fragrance (Parfum), Mannitol, Caprylyl Glycol, Microcrystalline Cellulose, Hexylene Glycol, Zea Mays (Corn) Starch, Ethylhexylglycerin, Sodium Phytate, Charcoal Powder, Kaolin, Citric Acid, Arginine, Butylene Glycol, Tocopherol, 1,2-Hexanediol, Cymbopogon Schoenanthus Extract, Hamamelis Virginiana (Witch Hazel) Leaf Extract, Polyglutamic Acid, Chlorella Emersonii Extract.	Gentle gel for deep cleansing. Absorbs sebum with charcoal particles and exfoliates delicately.	Tereń tazartýǵa arnalǵan jumsaq gel. Kómir bólshekterimen sebumdy sińiredi jáne názik qabirshaqtandyrady.	Apply to wet skin, massage in circles, rinse thoroughly.	Dymqyl terige jaǵyp, sheńberli qozǵalyspen massajdańyz, jaqsylap shaıyńyz.	Cleansing, exfoliating	Tazartý, qabirshaqtandyrý
50	ROUND LAB Ночная маска для лица	Water, Glycerin, Butylene Glycol, C13-16 Isoparaffin, C12-14 Isoparaffin, 1,2-Hexanediol, Hydrogenated Polydecene, Pentylene Glycol, Vinyl Dimethicone, Caprylyl Methicone, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Panthenol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Dimethiconol, Lactobionic Acid, Polymethylsilsesquioxane, Tromethamine, Dipotassium Glycyrrhizate, Glyceryl Acrylate/Acrylic Acid Copolymer, Ethylhexylglycerin, Xanthan Gum, Sea Water, Disodium EDTA, Trichosanthes Kirilowii Root Extract.	Ночная маска для лица сочетает эссенцию, крем и нежное отшелушивающее средство, которые дарят коже эффективный уход, пока вы спите. Глубоководная морская вода с острова Токто, обогащенная минералами, поддерживает оптимальный гидролипидный баланс. Компонент Derma-CLOCK™ помогает восстановить жизненную силу и естественный ритм кожи, нарушенные внешним стрессом. PHA-кислота мягко убирает ороговевшие частицы и излишки себума, придаёт гладкость.	На последнем этапе ухода за кожей равномерно распределите маску по коже лица и оставьте на ночь. Тщательно смойте теплой водой на следующее утро. Чтобы усилить охлаждающий эффект, поместите маску в холодильник перед использованием.	Очищение, отшелушивание, восстановление	8	13	10	8523	\N	/static/cosmetics/Round Lab 1025 dokdo sleeping pack.webp	10	Round Lab 1025 Dokdo Sleeping Pack	Round Lab 1025 Dokdo Túngi Maskasy	Water, Glycerin, Butylene Glycol, C13-16 Isoparaffin, C12-14 Isoparaffin, 1,2-Hexanediol, Hydrogenated Polydecene, Pentylene Glycol, Vinyl Dimethicone, Caprylyl Methicone, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Panthenol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Dimethiconol, Lactobionic Acid, Polymethylsilsesquioxane, Tromethamine, Dipotassium Glycyrrhizate, Glyceryl Acrylate/Acrylic Acid Copolymer, Ethylhexylglycerin, Xanthan Gum, Sea Water, Disodium EDTA, Trichosanthes Kirilowii Root Extract.	Water, Glycerin, Butylene Glycol, C13-16 Isoparaffin, C12-14 Isoparaffin, 1,2-Hexanediol, Hydrogenated Polydecene, Pentylene Glycol, Vinyl Dimethicone, Caprylyl Methicone, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Panthenol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Dimethiconol, Lactobionic Acid, Polymethylsilsesquioxane, Tromethamine, Dipotassium Glycyrrhizate, Glyceryl Acrylate/Acrylic Acid Copolymer, Ethylhexylglycerin, Xanthan Gum, Sea Water, Disodium EDTA, Trichosanthes Kirilowii Root Extract.	Night mask combines essence and cream. Deep sea water maintains moisture balance.	Túngi maska essentsııa men kremdi biriktiredi. Tereń teńiz sýy ylǵal tepe-teńdigin saqtaıdy.	Apply evenly to face as the last step of care, leave overnight.	Kútimniń sońǵy qadamy retinde betke tegis jaǵyp, túnge qaldyryńyz.	Cleansing, exfoliating, restoring	Tazartý, qabirshaqtandyrý, qalpyna keltirý
53	ROUND LAB гидрофильное масло	Helianthus Annuus (Sunflower) Seed Oil, Caprylic/Capric Triglyceride, Sorbeth-30 Tetraoleate, Limnanthes Alba (Meadowfoam) Seed Oil, Glycine Max (Soybean) Oil, Squalane, Ceramide NP, Phytosphingosine, Hydrogenated Lecithin, Glycerin, Anthemis Nobilis Flower Oil, Olea Europaea (Olive) Fruit Oil, Caprylyl Glycol, Ethylhexylglycerin, Ethylhexyl Palmitate, Capryloyl Salicylic Acid, Rosmarinus Officinalis (Rosemary) Leaf Oil, Cymbopogon Martini Oil, Citrus Aurantium Bergamia (Bergamot) Fruit Oil, Tocopherol, Limonene, Linalool, Geraniol.	Гидрофильное масло снимает макияж, очищает от загрязнений, излишков себума и ороговевших частиц, насыщает сухую кожу питательными веществами. Экстракт бобов черной сои интенсивно питает. Церамиды укрепляют защитный барьер, чтобы предотвратить сухость и потерю влаги. Масло семян подсолнечника убирает ощущение стянутости. Подходит для чувствительной кожи.	Нанесите масло сухими руками на сухую кожу и помассируйте, чтобы растворить макияж. Добавьте немного воды для образования эмульсии, снова помассируйте, а затем смойте теплой водой.	Очищение, снятие макияжа, питание	1	6	10	9213	\N	/static/cosmetics/Round Lab Soybean cleansing oil.webp	100	Round Lab Soybean Cleansing Oil	Round Lab Soybean Tazartqysh Maıy	Helianthus Annuus (Sunflower) Seed Oil, Caprylic/Capric Triglyceride, Sorbeth-30 Tetraoleate, Limnanthes Alba (Meadowfoam) Seed Oil, Glycine Max (Soybean) Oil, Squalane, Ceramide NP, Phytosphingosine, Hydrogenated Lecithin, Glycerin, Anthemis Nobilis Flower Oil, Olea Europaea (Olive) Fruit Oil, Caprylyl Glycol, Ethylhexylglycerin, Ethylhexyl Palmitate, Capryloyl Salicylic Acid, Rosmarinus Officinalis (Rosemary) Leaf Oil, Cymbopogon Martini Oil, Citrus Aurantium Bergamia (Bergamot) Fruit Oil, Tocopherol, Limonene, Linalool, Geraniol.	Helianthus Annuus (Sunflower) Seed Oil, Caprylic/Capric Triglyceride, Sorbeth-30 Tetraoleate, Limnanthes Alba (Meadowfoam) Seed Oil, Glycine Max (Soybean) Oil, Squalane, Ceramide NP, Phytosphingosine, Hydrogenated Lecithin, Glycerin, Anthemis Nobilis Flower Oil, Olea Europaea (Olive) Fruit Oil, Caprylyl Glycol, Ethylhexylglycerin, Ethylhexyl Palmitate, Capryloyl Salicylic Acid, Rosmarinus Officinalis (Rosemary) Leaf Oil, Cymbopogon Martini Oil, Citrus Aurantium Bergamia (Bergamot) Fruit Oil, Tocopherol, Limonene, Linalool, Geraniol.	Hydrophilic oil removes makeup and impurities, nourishing dry skin with soybean extract.	Gıdrofıldi maı makııajdy jáne lastanýdy ketiredi, qurǵaq terini soıa syǵyndysymen qorektendiredi.	Apply with dry hands to dry skin, massage, add water to emulsify, and rinse.	Qurǵaq qolmen qurǵaq terige jaǵyp, massajdańyz, sý qosyp emýlsııalańyz jáne shaıyńyz.	Cleansing, makeup removal, nourishing	Tazartý, makııajdy ketirý, qorektendirý
54	ROUND LAB тонер 1025 dokdo	Water, Butylene Glycol, Glycerin, Pentylene Glycol, Propanediol, Chondrus Crispus Extract, Saccharum Officinarum (Sugarcane) Extract, Sea Water, 1,2-Hexanediol, Protease, Betaine, Panthenol, Ethylhexylglycerin, Allantoin, Xanthan Gum, Disodium EDTA.	Тонер для лица отшелушивает и увлажняет кожу, делает её гладкой и здоровой на вид и дарит ощущение свежести. Глубоководная морская вода с острова Токто, обогащенная минералами, поддерживает оптимальный гидролипидный баланс. Компонент HATCHING EX-07 мягко удаляет ороговевшие частицы и себум, чтобы сохранить чистоту кожи. Пантенол, аллантоин и бетаин защищают, успокаивают и снижают чувствительность.	После очищения лица нанесите тонер на ватный диск и протрите кожу. Можно использовать как успокаивающую маску: смочите обильно ватный диск и приложите к нужному участку кожи на 5-10 минут.	Очищение, отшелушивание, успокаивающее	2	29	10	5089	\N	/static/cosmetics/Round Lab 1025 dokdo toner.webp	200	Round Lab 1025 Dokdo Toner	Round Lab 1025 Dokdo Toneri	Water, Butylene Glycol, Glycerin, Pentylene Glycol, Propanediol, Chondrus Crispus Extract, Saccharum Officinarum (Sugarcane) Extract, Sea Water, 1,2-Hexanediol, Protease, Betaine, Panthenol, Ethylhexylglycerin, Allantoin, Xanthan Gum, Disodium EDTA.	Water, Butylene Glycol, Glycerin, Pentylene Glycol, Propanediol, Chondrus Crispus Extract, Saccharum Officinarum (Sugarcane) Extract, Sea Water, 1,2-Hexanediol, Protease, Betaine, Panthenol, Ethylhexylglycerin, Allantoin, Xanthan Gum, Disodium EDTA.	Toner exfoliates and moisturizes, leaving skin smooth. Contains deep sea water.	Toner qabirshaqtandyrady jáne ylǵaldandyrady, terini tegis etedi. Quramynda tereń teńiz sýy bar.	Wipe skin with a cotton pad soaked in toner.	Tonermen dymqyldanǵan maqta dıskisimen terini súrtińiz.	Cleansing, exfoliating, soothing	Tazartý, qabirshaqtandyrý, tynyshtandyrý
55	ROUND LAB гидрофильное масло 1025 dokdo	Ethylhexyl Stearate, Sorbeth-30 Tetraoleate, Diisostearyl Malate, Citrus Aurantium Bergamia (Bergamot) Fruit Oil, Ethylhexylglycerin, Salvia Officinalis (Sage) Oil, Water, Canola Oil, Limnanthes Alba (Meadowfoam) Seed Oil, Oenothera Biennis (Evening Primrose) Oil, Persea Gratissima (Avocado) Oil, Vitis Vinifera (Grape) Seed Oil, Macadamia Integrifolia Seed Oil, Sea Water, Butylene Glycol, Allantoin, Panthenol, 1,2-Hexanediol, Caprylic/Capric Triglyceride, Tocopherol, Phosphatidylcholine, Hyaluronic Acid, Ceramide NP, Glycine, Hydrolyzed Hyaluronic Acid, Glutamic Acid, Serine, Sodium Hyaluronate, Alanine, Lysine, Arginine, Proline, Threonine.	Гидрофильное масло снимает макияж и убирает загрязнения, излишки себума и ороговевшие частицы, оставляя кожу увлажненной. Глубоководная морская вода с острова Уллындо, обогащенная минералами, поддерживает оптимальный гидролипидный баланс. Масла семян лугового пенника и виноградных косточек успокаивают и снижают чувствительность. Комплекс церамидов укрепляет естественный барьер кожи. Легкая формула оставляет чувство свежести после использования.	Нанесите масло сухими руками на сухую кожу и помассируйте, чтобы растворить макияж. Добавьте немного воды для образования эмульсии, снова помассируйте, а затем смойте теплой водой.	Очищение, увлажнение	1	6	10	9213	\N	/static/cosmetics/Round Lab 1025 dokdo cleansing oil.webp	180	Round Lab 1025 Dokdo Cleansing Oil	Round Lab 1025 Dokdo Tazartqysh Maıy	Ethylhexyl Stearate, Sorbeth-30 Tetraoleate, Diisostearyl Malate, Citrus Aurantium Bergamia (Bergamot) Fruit Oil, Ethylhexylglycerin, Salvia Officinalis (Sage) Oil, Water, Canola Oil, Limnanthes Alba (Meadowfoam) Seed Oil, Oenothera Biennis (Evening Primrose) Oil, Persea Gratissima (Avocado) Oil, Vitis Vinifera (Grape) Seed Oil, Macadamia Integrifolia Seed Oil, Sea Water, Butylene Glycol, Allantoin, Panthenol, 1,2-Hexanediol, Caprylic/Capric Triglyceride, Tocopherol, Phosphatidylcholine, Hyaluronic Acid, Ceramide NP, Glycine, Hydrolyzed Hyaluronic Acid, Glutamic Acid, Serine, Sodium Hyaluronate, Alanine, Lysine, Arginine, Proline, Threonine.	Ethylhexyl Stearate, Sorbeth-30 Tetraoleate, Diisostearyl Malate, Citrus Aurantium Bergamia (Bergamot) Fruit Oil, Ethylhexylglycerin, Salvia Officinalis (Sage) Oil, Water, Canola Oil, Limnanthes Alba (Meadowfoam) Seed Oil, Oenothera Biennis (Evening Primrose) Oil, Persea Gratissima (Avocado) Oil, Vitis Vinifera (Grape) Seed Oil, Macadamia Integrifolia Seed Oil, Sea Water, Butylene Glycol, Allantoin, Panthenol, 1,2-Hexanediol, Caprylic/Capric Triglyceride, Tocopherol, Phosphatidylcholine, Hyaluronic Acid, Ceramide NP, Glycine, Hydrolyzed Hyaluronic Acid, Glutamic Acid, Serine, Sodium Hyaluronate, Alanine, Lysine, Arginine, Proline, Threonine.	Removes makeup and excess sebum while keeping skin hydrated. Contains ceramides.	Terini ylǵaldandyra otyryp, makııajdy jáne artyq maıdy ketiredi. Quramynda keramıdter bar.	Massage onto dry skin to dissolve makeup, emulsify with water, then rinse.	Makııajdy eritý úshin qurǵaq terige massajdańyz, sýmen emýlsııalańyz, sosyn shaıyńyz.	Cleansing, moisturizing	Tazartý, ylǵaldandyrý
89	ELEMIS Крем для век Pro-Collagen Vitality	Aqua/Water/Eau, Laminaria Digitata Extract, Coco-Caprylate, Chondrus Crispus (Carrageenan) Extract, Gigartina Stellata Extract, Propanediol, Isononyl Isononanoate, Glycerin, Butyrospermum Parkii (Shea) Butter, Oryza Sativa (Rice) Starch, Carbomer, Phenoxyethanol, Camellia Oleifera Seed Oil, Hydroxyacetophenone, Panthenol, Sodium Polyacrylate, Sodium Hydroxide, Sodium Benzoate, Disodium EDTA, Padina Pavonica Thallus Extract, Sambucus Nigra Flower Extract, Potassium Sorbate, Rhizobian Gum, Sodium Hyaluronate, Crataegus Monogyna Flower Extract, Fragrance (Parfum), Jasminum Sambac (Jasmine) Flower Extract, Lactic Acid, Chlorphenesin, Artemisia Capillaris Flower Extract, Chlorella Vulgaris Extract, Collagen Amino Acids, Citric Acid,Tocopherol, Leuconostoc/Radish Root Ferment Filtrate.	Крем заметно сокращает появление поверхностных и глубоких морщин, устраняет отечность и темные круги под глазами, обладает видимым лифтинг-эффектом и возвращает взгляду здоровое сияние. Клинически доказано, что Крем для век Жизненная сила Про-Коллаген деликатно восстанавливает кожу вокруг глаз, окутывая её защитной вуалью, для притягательного сияющего взгляда. Средство обладает действенным лифтинг-эффектом, подтягивает и питает нежную кожу век. Универсальная формула крема обогащена комплексом ценных ингредиентов: экстракт Падины Павоники глубоко увлажняет кожу, Боярышник и Арабский Жасмин заметного уменьшают темные круги под глазами, экстракт Бузины снимает отеки, а Японская Полынь помогает восстановить здоровое сияние кожи, создавая эффект помолодевшего взгляда. Средство обладает ультралегкой текстурой и прекрасно подходит для ежедневного использования в качестве основы под макияж.	Рекомендуется использовать утром и вечером на предварительно очищенной коже лица. Нанесите средство тонким слоем на область вокруг глаз. Прекрасно работает в качестве основы под макияж. При попадании в глаза тщательно промойте водой.	Против признаков старения	6	1	4	72000	35	/static/cosmetics/ELEMIS Pro-Collagen Vitality.webp	120	ELEMIS Pro-Collagen Vitality	ELEMIS Pro-Collagen Vitality	Aqua/Water/Eau, Laminaria Digitata Extract, Coco-Caprylate, Chondrus Crispus (Carrageenan) Extract, Gigartina Stellata Extract, Propanediol, Isononyl Isononanoate, Glycerin, Butyrospermum Parkii (Shea) Butter, Oryza Sativa (Rice) Starch, Carbomer, Phenoxyethanol, Camellia Oleifera Seed Oil, Hydroxyacetophenone, Panthenol, Sodium Polyacrylate, Sodium Hydroxide, Sodium Benzoate, Disodium EDTA, Padina Pavonica Thallus Extract, Sambucus Nigra Flower Extract, Potassium Sorbate, Rhizobian Gum, Sodium Hyaluronate, Crataegus Monogyna Flower Extract, Fragrance (Parfum), Jasminum Sambac (Jasmine) Flower Extract, Lactic Acid, Chlorphenesin, Artemisia Capillaris Flower Extract, Chlorella Vulgaris Extract, Collagen Amino Acids, Citric Acid,Tocopherol, Leuconostoc/Radish Root Ferment Filtrate.	Aqua/Water/Eau, Laminaria Digitata Extract, Coco-Caprylate, Chondrus Crispus (Carrageenan) Extract, Gigartina Stellata Extract, Propanediol, Isononyl Isononanoate, Glycerin, Butyrospermum Parkii (Shea) Butter, Oryza Sativa (Rice) Starch, Carbomer, Phenoxyethanol, Camellia Oleifera Seed Oil, Hydroxyacetophenone, Panthenol, Sodium Polyacrylate, Sodium Hydroxide, Sodium Benzoate, Disodium EDTA, Padina Pavonica Thallus Extract, Sambucus Nigra Flower Extract, Potassium Sorbate, Rhizobian Gum, Sodium Hyaluronate, Crataegus Monogyna Flower Extract, Fragrance (Parfum), Jasminum Sambac (Jasmine) Flower Extract, Lactic Acid, Chlorphenesin, Artemisia Capillaris Flower Extract, Chlorella Vulgaris Extract, Collagen Amino Acids, Citric Acid,Tocopherol, Leuconostoc/Radish Root Ferment Filtrate.	Eye cream visibly reduces wrinkles, puffiness, and dark circles. Provides a lifting effect.	Kóz kremi ájimderdi, isinýdi jáne qara sheńberlerdi aıtarlyqtaı azaıtady. Lıftıng áserin beredi.	Apply a thin layer to the eye area morning and evening.	Tańerteń jáne keshke kóz aınalasyna juqa qabatpen jaǵyńyz.	Anti-aging	Qartaıýǵa qarsy
15	Beauty of Joseon Очищающий бальзам для сияния	Cetyl Ethylhexanoate, Caprylic/Capric Triglyceride, PEG-20 Glyceryl Triisostearate, Synthetic Wax, PEG-10 Isostearate, Lactobacillus/Soybean Ferment Extract, Hippophae Rhamnoides Oil, Oryza Sativa (Rice) Bran Oil, Oryza Sativa (Rice) Seed Water, Avena Sativa (Oat) Meal Extract, Coix Lacryma-Jobi Ma-yuen Seed Extract, Oryza Sativa (Rice) Extract, Water, Sorbitan Sesquioleate, Glycerin, Propanediol, Butylene Glycol, 1,2-Hexanediol, Caprylyl Glycol, Ethylhexylglycerin.	В основе формулы очищающего бальзама – рисовая вода, которую в Корее активно используют для заботы о коже со времен династии Чосон. Нежный бальзам, трансформирующийся в масло, растворяет легкий макияж и увлажняет кожу. Средство деликатно, но тщательно удаляет косметику, загрязнения и излишки себума, не вызывая сухости и оставляя ощущение комфорта. Мягкая формула с рисовой водой и экстрактом овса подходит для очищения лица, нежной кожи губ и чувствительной зоны вокруг глаз. Для всех типов кожи.	Нанесите средство на сухую кожу и аккуратно помассируйте лицо круговыми движениями. Смойте бальзам теплой водой, затем продолжите процедуру очищения и ухода за кожей. Бальзам не предназначен для удаления водостойкого и тяжелого макияжа.	Снятие макияжа, очищение, увлажнение	1	12	2	9119	\N	/static/cosmetics/Beauty of Joseon Radiance Cleansing Balm.webp	90	Beauty of Joseon Radiance Cleansing Balm	Beauty of Joseon Jarqyraýǵa Arnalǵan Tazartqysh Balzam	Cetyl Ethylhexanoate, Caprylic/Capric Triglyceride, PEG-20 Glyceryl Triisostearate, Synthetic Wax, PEG-10 Isostearate, Lactobacillus/Soybean Ferment Extract, Hippophae Rhamnoides Oil, Oryza Sativa (Rice) Bran Oil, Oryza Sativa (Rice) Seed Water, Avena Sativa (Oat) Meal Extract, Coix Lacryma-Jobi Ma-yuen Seed Extract, Oryza Sativa (Rice) Extract, Water, Sorbitan Sesquioleate, Glycerin, Propanediol, Butylene Glycol, 1,2-Hexanediol, Caprylyl Glycol, Ethylhexylglycerin.	Cetyl Ethylhexanoate, Caprylic/Capric Triglyceride, PEG-20 Glyceryl Triisostearate, Synthetic Wax, PEG-10 Isostearate, Lactobacillus/Soybean Ferment Extract, Hippophae Rhamnoides Oil, Oryza Sativa (Rice) Bran Oil, Oryza Sativa (Rice) Seed Water, Avena Sativa (Oat) Meal Extract, Coix Lacryma-Jobi Ma-yuen Seed Extract, Oryza Sativa (Rice) Extract, Water, Sorbitan Sesquioleate, Glycerin, Propanediol, Butylene Glycol, 1,2-Hexanediol, Caprylyl Glycol, Ethylhexylglycerin.	Rice water-based cleansing balm dissolves makeup and impurities gently.	Kúrish sýy negizindegi tazartqysh balzam makııaj ben lastanýdy jumsaq eritedi.	Massage onto dry skin to dissolve makeup, rinse with warm water.	Makııajdy eritý úshin qurǵaq terige massajdańyz, jyly sýmen shaıyńyz.	Makeup removal, cleansing, moisturizing	Makııajdy ketirý, tazartý, ylǵaldandyrý
16	Beauty of Joseon Успокаивающая сыворотка Зеленый чай + Пантенол	Camellia Sinensis Leaf Water, Artemisia Capillaris Extract, Panthenol, Glycerin, Butylene Glycol, Water, 1,2-Hexanediol, Methylpropanediol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Tromethamine, Coptis Japonica Root Extract, Ethylhexylglycerin, Betaine, Allantoin, Dipotassium Glycyrrhizate, Glyceryl Acrylate/Acrylic Acid Copolymer, Polyquaternium-51, Malt Extract, Punica Granatum Extract, Clitoria Ternatea Flower Extract, Garcinia Mangostana Peel Extract, Sodium Hyaluronate.	Сыворотка с зеленым чаем и пантенолом (витамином B5) уменьшает дискомфорт и стресс кожи, вызванный ультрафиолетом и другими негативными факторами окружающей среды. Успокоить кожу также помогает экстракт полыни, которую много веков используют в восточных ритуалах красоты. Сыворотка увлажняет кожу, возвращает ей ощущение комфорта и укрепляет естественный защитный барьер. Подходит для всех типов кожи	Нанесите 2-3 капли сыворотки на лицо, равномерно распределите средство и аккуратно похлопайте по коже для более быстрого впитывания.	Увлажнение, успокаивающее	3	4	2	7281	\N	/static/cosmetics/Beauty of Joseon Calming Serum Green Tea+Panthenol.webp	80	Beauty of Joseon Calming Serum Green Tea+Panthenol	Beauty of Joseon Green Tea+Panthenol Tynyshtandyrǵysh Sarysýy	Camellia Sinensis Leaf Water, Artemisia Capillaris Extract, Panthenol, Glycerin, Butylene Glycol, Water, 1,2-Hexanediol, Methylpropanediol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Tromethamine, Coptis Japonica Root Extract, Ethylhexylglycerin, Betaine, Allantoin, Dipotassium Glycyrrhizate, Glyceryl Acrylate/Acrylic Acid Copolymer, Polyquaternium-51, Malt Extract, Punica Granatum Extract, Clitoria Ternatea Flower Extract, Garcinia Mangostana Peel Extract, Sodium Hyaluronate.	Camellia Sinensis Leaf Water, Artemisia Capillaris Extract, Panthenol, Glycerin, Butylene Glycol, Water, 1,2-Hexanediol, Methylpropanediol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Tromethamine, Coptis Japonica Root Extract, Ethylhexylglycerin, Betaine, Allantoin, Dipotassium Glycyrrhizate, Glyceryl Acrylate/Acrylic Acid Copolymer, Polyquaternium-51, Malt Extract, Punica Granatum Extract, Clitoria Ternatea Flower Extract, Garcinia Mangostana Peel Extract, Sodium Hyaluronate.	Soothing serum with green tea and panthenol reduces skin stress and strengthens the barrier.	Kók shaı men pantenol bar tynyshtandyrǵysh sarysý teri kúızelisin azaıtady jáne kedergini nyǵaıtady.	Apply 2-3 drops to face and pat gently.	Betke 2-3 tamshy jaǵyp, jaılaap qaqqylańyz.	Moisturizing, soothing	Ylǵaldandyrý, tynyshtandyrý
22	NUNKORO Активный крем для глаз Phyto-power	Rosa Centifolia Flower Water, Propanediol, Caprylic/Capric Triglyceride, Water, Simmondsia Chinensis (Jojoba) Seed Oil, Macadamia Ternifolia Seed Oil, Cetearyl Olivate, 1,2-HexanedioI, Sorbitan Olivate, Glycerin, Butylene Glycol, Cetearyl Alcohol, Butyrospermum Parkii (Shea) Butter, C14-22 Alcohols, Sclerotium Gum, Xanthan Gum, C12-20 Alkyl Glucoside, Wheat Amino Acids, Ethylhexylglycerin, Glucose, Natto Gum, Madecassoside, Asiaticoside, Copper Tripeptide-1, Acetyl Hexapeptide-8, Oligopeptide-32, Oligopeptide-29, Palmitoyl Pentapeptide-4, Asiatic Acid, Madecassic Acid, Bakuchiol.	Восстанавливающий крем для кожи вокруг глаз с растительными пептидами и фитоколлагеном. Крем с тающей текстурой увлажняет и смягчает нежную кожу вокруг глаз. Уменьшает выраженность мимических морщин за счет стимуляции выработки коллагена и эластина. Повышает упругость кожи и возвращает ей естественное сияние и молодость благодаря входящему в состав крема экстракту прованской розы.	Нанесите небольшое количество крема на предварительно очищенную кожу вокруг глаз легкими похлопывающими движениями. Используйте утром и/или вечером.	Укрепление, лифтинг, увлажнение, выравнивание тона	6	1	9	22200	35	/static/cosmetics/NUNKORO Phyto-power active eye cream.webp	40	NUNKORO Phyto-power Active Eye Cream	NUNKORO Phyto-power Kózge Arnalǵan Belsendi Kremi	Rosa Centifolia Flower Water, Propanediol, Caprylic/Capric Triglyceride, Water, Simmondsia Chinensis (Jojoba) Seed Oil, Macadamia Ternifolia Seed Oil, Cetearyl Olivate, 1,2-HexanedioI, Sorbitan Olivate, Glycerin, Butylene Glycol, Cetearyl Alcohol, Butyrospermum Parkii (Shea) Butter, C14-22 Alcohols, Sclerotium Gum, Xanthan Gum, C12-20 Alkyl Glucoside, Wheat Amino Acids, Ethylhexylglycerin, Glucose, Natto Gum, Madecassoside, Asiaticoside, Copper Tripeptide-1, Acetyl Hexapeptide-8, Oligopeptide-32, Oligopeptide-29, Palmitoyl Pentapeptide-4, Asiatic Acid, Madecassic Acid, Bakuchiol.	Rosa Centifolia Flower Water, Propanediol, Caprylic/Capric Triglyceride, Water, Simmondsia Chinensis (Jojoba) Seed Oil, Macadamia Ternifolia Seed Oil, Cetearyl Olivate, 1,2-HexanedioI, Sorbitan Olivate, Glycerin, Butylene Glycol, Cetearyl Alcohol, Butyrospermum Parkii (Shea) Butter, C14-22 Alcohols, Sclerotium Gum, Xanthan Gum, C12-20 Alkyl Glucoside, Wheat Amino Acids, Ethylhexylglycerin, Glucose, Natto Gum, Madecassoside, Asiaticoside, Copper Tripeptide-1, Acetyl Hexapeptide-8, Oligopeptide-32, Oligopeptide-29, Palmitoyl Pentapeptide-4, Asiatic Acid, Madecassic Acid, Bakuchiol.	Restorative eye cream with plant peptides and phytocollagen. Increases elasticity and reduces wrinkles.	Ósimdik peptıdteri men fıtokollagen bar kóz aınalasyna arnalǵan qalpyna keltirýshi krem. Serpimdilikti arttyrady jáne ájimderdi azaıtady.	Apply small amount to eye area gently.	Kóz aınalasyna az mólsherde jaılaap jaǵyńyz.	Strengthening, lifting, moisturizing, evening skin tone	Nyǵaıtý, lıftıng, ylǵaldandyrý, teriniń túsin tegisetý
23	NUNKORO Средство для устранения проблем	Melaleuca Alternifolia (Tea Tree) Leaf Water, Glycerin, Water, Niacinamide, 1,2-Hexanediol, Caprylic/Capric Triglyceride, Butyrospermum Parkii (Shea) Butter, Dicaprylyl Carbonate, Butylene Glycol, Polyglyceryl-3 Distearate, Cetearyl Olivate, Sorbitan Olivate, Glycolic Acid, Olea Europaea (Olive) Fruit Oil, Squalane, С14-22 Alcohols, Xanthan Gum, Sclerotium Gum, Cetyl Alcohol, Sodium Citrate, Melaleuca Alternifolia (Теа Tree) Leaf Oil, C12-20 Alkyl Glucoside, Stearyl Alcohol, Gluconolactone, Glyceryl Stearate Citrate, Ethylhexylglycerin, Oenothera Biennis (Evening Primrose) Flower Extract, Myristyl Alcohol, Lauryl Alcohol, Glucose, Tocopherol, Copper Tripeptide-1, Acetyl Hexapeptide-8, Oligopeptide-32, Oligopeptide-29, Palmitoyl Pentapeptide-4, Limonene.	Многофункциональный крем для проблемной кожи быстро успокаивает ее благодаря комплексу активных компонентов, которые устраняют воспаления и покраснения. Эффективное сочетание гидролата и масла чайного дерева с AHA- и PHA-кислотами регулирует выработку кожного себума и предотвращает появление новых воспалений. Крем не сушит кожу, а, напротив, улучшает ее тон, делая его более ровным и гладким. Рекомендуется использовать в качестве вечернего ухода. В дневном уходе не забудьте перед выходом на улицу нанести средство с SPF, так как мягкие кислоты в формуле повышают чувствительность кожи к солнцу. Совет: для обладателей жирной и комбинированной кожи, склонной к высыпаниям, рекомендуем использовать себорегулирующий крем в качестве самостоятельного косметического средства в ночном уходе. В дневном уходе можно дополнительно использовать сыворотку-флюид или ультраувлажняющий крем. Важно завершить ритуал дневного ухода нанесением BB-крема с SPF.	Нанесите небольшое количество средства на предварительно очищенную кожу, избегая области вокруг глаз. Его можно наносить на всю поверхность лица или только на проблемные зоны (например, Т-зону). Рекомендуется применять вечером. В случае дневного использования необходимо дополнительно наносить на кожу защитные средства с SPF.	Против несовершенств, матирование, успокаивающее, против акне	3	1	9	21000	14	/static/cosmetics/NUNKORO Trouble relief treatment.webp	50	NUNKORO Trouble Relief Treatment	NUNKORO Problemalarǵa Qarsy Quraly	Melaleuca Alternifolia (Tea Tree) Leaf Water, Glycerin, Water, Niacinamide, 1,2-Hexanediol, Caprylic/Capric Triglyceride, Butyrospermum Parkii (Shea) Butter, Dicaprylyl Carbonate, Butylene Glycol, Polyglyceryl-3 Distearate, Cetearyl Olivate, Sorbitan Olivate, Glycolic Acid, Olea Europaea (Olive) Fruit Oil, Squalane, С14-22 Alcohols, Xanthan Gum, Sclerotium Gum, Cetyl Alcohol, Sodium Citrate, Melaleuca Alternifolia (Теа Tree) Leaf Oil, C12-20 Alkyl Glucoside, Stearyl Alcohol, Gluconolactone, Glyceryl Stearate Citrate, Ethylhexylglycerin, Oenothera Biennis (Evening Primrose) Flower Extract, Myristyl Alcohol, Lauryl Alcohol, Glucose, Tocopherol, Copper Tripeptide-1, Acetyl Hexapeptide-8, Oligopeptide-32, Oligopeptide-29, Palmitoyl Pentapeptide-4, Limonene.	Melaleuca Alternifolia (Tea Tree) Leaf Water, Glycerin, Water, Niacinamide, 1,2-Hexanediol, Caprylic/Capric Triglyceride, Butyrospermum Parkii (Shea) Butter, Dicaprylyl Carbonate, Butylene Glycol, Polyglyceryl-3 Distearate, Cetearyl Olivate, Sorbitan Olivate, Glycolic Acid, Olea Europaea (Olive) Fruit Oil, Squalane, С14-22 Alcohols, Xanthan Gum, Sclerotium Gum, Cetyl Alcohol, Sodium Citrate, Melaleuca Alternifolia (Теа Tree) Leaf Oil, C12-20 Alkyl Glucoside, Stearyl Alcohol, Gluconolactone, Glyceryl Stearate Citrate, Ethylhexylglycerin, Oenothera Biennis (Evening Primrose) Flower Extract, Myristyl Alcohol, Lauryl Alcohol, Glucose, Tocopherol, Copper Tripeptide-1, Acetyl Hexapeptide-8, Oligopeptide-32, Oligopeptide-29, Palmitoyl Pentapeptide-4, Limonene.	Multifunctional cream for problem skin soothes inflammation and redness. Contains Tea Tree and AHA/PHA acids.	Problemaly terige arnalǵan kóp fýnktsıonaldy krem qabyný men qyzaryp ketýdi basady. Quramynda shaı aǵashy jáne AHA/PHA qyshqyldary bar.	Apply to cleansed skin or problem areas in the evening. Use SPF during the day.	Keshke tazartylǵan terige nemese problemaly aımaqtarda jaǵyńyz. Kúndiz SPF qoldanyńyz.	Against imperfections, matting, soothing, anti-acne	Kemsilikterge qarsy, kúńgirttendirý, tynyshtandyrý, aknege qarsy
24	NUNKORO Ежедневная эссенция 2-в-1 Nutriboost	Water (Aqua), Prunus Amygdalus Dulcis (Sweet Almond) Oil, Glycerin, Caprylic/Capric Triglyceride, Propanediol, Butylene Glycol, 1,2-Hexanediol, Tocopherol, Trehalose, Panthenol, Hydrogenated Lecithin, Glycosyl Trehalose, Polyglyceryl-10 Myristate, Hydrogenated Starch Hydrolysate, Allantoin, Ethylhexylglycerin, Rosa Damascena Flower Water, Cellulose Gum, Fragrance (Parfum), Codium Tomentosum Extract, Squalane, Cyanocobalamin, Opuntia Ficus-Indica Stem Extract, Rosa Centifolia Flower Extract, Opuntia Ficus-Indica Callus Culture Extract, Gardenia Florida Flower Extract.	Двухфазная эссенция с бархатистой текстурой идеально подходит для ежедневного использования. Она интенсивно увлажняет кожу, насыщает ее жизненно важными питательными веществами и придает естественное сияние. Эссенция повышает эластичность, эффективно выравнивает тон и рельеф кожи. Постбиотики и растительные стволовые клетки в составе укрепляют здоровье кожи, стимулируют выработку коллагена и обеспечивают длительный уход. Эссенция особенно рекомендована для сухой, тусклой и обезвоженной кожи, нуждающейся в мгновенном и глубоком питании.	Смешайте масляную и водную фазы эссенции, встряхнув флакон перед использованием. Нанесите несколько капель на чистую сухую кожу и аккуратно распределите по коже массажными движениями. Подходит для ежедневного использования.	Питание, лифтинг, против тусклости кожи, увлажнение	4	5	9	24000	\N	/static/cosmetics/NUNKORO Nutriboost 2-in-1 daily essence.webp	40	NUNKORO Nutriboost 2-in-1 Daily Essence	NUNKORO Nutriboost 2-ey-1 Kúndelikti Essentsııasy	Water (Aqua), Prunus Amygdalus Dulcis (Sweet Almond) Oil, Glycerin, Caprylic/Capric Triglyceride, Propanediol, Butylene Glycol, 1,2-Hexanediol, Tocopherol, Trehalose, Panthenol, Hydrogenated Lecithin, Glycosyl Trehalose, Polyglyceryl-10 Myristate, Hydrogenated Starch Hydrolysate, Allantoin, Ethylhexylglycerin, Rosa Damascena Flower Water, Cellulose Gum, Fragrance (Parfum), Codium Tomentosum Extract, Squalane, Cyanocobalamin, Opuntia Ficus-Indica Stem Extract, Rosa Centifolia Flower Extract, Opuntia Ficus-Indica Callus Culture Extract, Gardenia Florida Flower Extract.	Water (Aqua), Prunus Amygdalus Dulcis (Sweet Almond) Oil, Glycerin, Caprylic/Capric Triglyceride, Propanediol, Butylene Glycol, 1,2-Hexanediol, Tocopherol, Trehalose, Panthenol, Hydrogenated Lecithin, Glycosyl Trehalose, Polyglyceryl-10 Myristate, Hydrogenated Starch Hydrolysate, Allantoin, Ethylhexylglycerin, Rosa Damascena Flower Water, Cellulose Gum, Fragrance (Parfum), Codium Tomentosum Extract, Squalane, Cyanocobalamin, Opuntia Ficus-Indica Stem Extract, Rosa Centifolia Flower Extract, Opuntia Ficus-Indica Callus Culture Extract, Gardenia Florida Flower Extract.	Bi-phase essence intensely moisturizes and nourishes, providing radiance. Improves elasticity.	Eki fazaly essentsııa qarqyndy ylǵaldandyrady jáne qorektendiredi, jarqyraý beredi. Serpimdilikti jaqsartady.	Shake well, apply a few drops to clean skin.	Jaqsylap shaıqańyz, taza terige birneshe tamshy jaǵyńyz.	Nourishing, lifting, anti-dullness, moisturizing	Qorektendirý, lıftıng, kúńgirt terige qarsy, ylǵaldandyrý
25	NUNKORO Мицеллярная вода Cleancare	Water, Centella Asiatica Leaf Water, Glycerin, Dipropylene Glycol, Propanediol, Polyglyceryl-4 Caprate, Hydroxyacetophenone, Avena Sativa (Oat) Meal Extract, 1,2-Hexanediol, Ethylhexylglycerin, Tromethamine, Bromelain, Citric Acid, Tocopherol, Butylene Glycol, Daucus Carota Sativa (Carrot) Root Extract, Beta Vulgaris (Beet) Root Extract, Pyrus Malus (Apple) Fruit Extract	Многофункциональная освежающая мицеллярная вода сочетает в себе деликатное очищение с увлажнением. Она эффективно удаляет макияж и загрязнения, предотвращая появление черных точек. Чистая формула не содержит жестких ПАВ и не вызывает раздражения, а благоприятный для кожи pH делает ее оптимальным средством для всех типов кожи, в том числе для чувствительной. Не требует смывания.	Нанесите средство на ватный диск и деликатно протрите лицо, чтобы удалить макияж и загрязнения с поверхности кожи. В случае стойкого макияжа приложите пропитанный диск к коже на 5–10 секунд, затем аккуратно удалите остатки косметики. Смойте средство теплой водой или оставьте его на коже для дополнительного ухода. Средство подходит для использования в области вокруг глаз и для удаления макияжа с губ.	Очищение, снятие макияжа, увлажнение	1	30	9	11400	\N	/static/cosmetics/NUNKORO Cleancare micellar water.webp	320	NUNKORO Cleancare Micellar Water	NUNKORO Cleancare Mıtsellıarlyq Sýy	Water, Centella Asiatica Leaf Water, Glycerin, Dipropylene Glycol, Propanediol, Polyglyceryl-4 Caprate, Hydroxyacetophenone, Avena Sativa (Oat) Meal Extract, 1,2-Hexanediol, Ethylhexylglycerin, Tromethamine, Bromelain, Citric Acid, Tocopherol, Butylene Glycol, Daucus Carota Sativa (Carrot) Root Extract, Beta Vulgaris (Beet) Root Extract, Pyrus Malus (Apple) Fruit Extract	Water, Centella Asiatica Leaf Water, Glycerin, Dipropylene Glycol, Propanediol, Polyglyceryl-4 Caprate, Hydroxyacetophenone, Avena Sativa (Oat) Meal Extract, 1,2-Hexanediol, Ethylhexylglycerin, Tromethamine, Bromelain, Citric Acid, Tocopherol, Butylene Glycol, Daucus Carota Sativa (Carrot) Root Extract, Beta Vulgaris (Beet) Root Extract, Pyrus Malus (Apple) Fruit Extract	Refreshing micellar water combines gentle cleansing with hydration.	Sergitetin mıtsellıarlyq sý jumsaq tazartý men ylǵaldandyrýdy úılestiredi.	Apply to cotton pad and wipe face. Rinse with water if desired.	Maqta dıskisine jaǵyp, betti súrtińiz. Qalasańyz sýmen shaıyńyz.	Cleansing, makeup removal, moisturizing	Tazartý, makııajdy ketirý, ylǵaldandyrý
26	ARAVIA PROFESSIONAL Интенсивно увлажняющий крем	Aqua, Urea, Cocos Nucifiera (Coconut) Oil, Potassium Cetyl Phosphate, Vitus Vinifera (Grape) Seed Oil, Isopentyldiol, Sorbitol, Sodium acrylates copolymer (and) Lecithin, Theobroma Cacao (Cocoa) Seed Butter, Phenoxyethanol (and) Ethylhexylglycerin, Dimethicone, Ceteareth-20, Sodium PCA, Betain, Sorbitol, Glycine, Alanin, Proline, Serine, Theonine, Arginine, Lysine, Glutamic Acid, Perfume, Disodium EDTA.	Лёгкий, быстро впитывающийся крем с мочевиной (10%). Предназначен для сухой кожи, склонной к появлению шелушений. Крем мгновенно увлажняет кожу, повышает её барьерные свойства, способствует снижению трансэпидермальной потери влаги. Рекомендуется при водном дисбалансе, сильном шелушении, вредном воздействии окружающей среды.	Небольшое количество крема нанести на подготовленную кожу до полного впитывания. Применять утром или вечером в качестве основного ухода. Для ежедневного ухода за кожей лица. Примечание: перед первым применением протестируйте средства на небольшом участке кожи, чтобы исключить индивидуальную непереносимость компонентов.	Увлажнение, питание	3	1	1	2600	\N	/static/cosmetics/ARAVIA Professional Intensive moisture.webp	80	ARAVIA Professional Intensive Moisture Cream	ARAVIA Professional Qarqyndy Ylǵaldandyrǵysh Kremi	Aqua, Urea, Cocos Nucifiera (Coconut) Oil, Potassium Cetyl Phosphate, Vitus Vinifera (Grape) Seed Oil, Isopentyldiol, Sorbitol, Sodium acrylates copolymer (and) Lecithin, Theobroma Cacao (Cocoa) Seed Butter, Phenoxyethanol (and) Ethylhexylglycerin, Dimethicone, Ceteareth-20, Sodium PCA, Betain, Sorbitol, Glycine, Alanin, Proline, Serine, Theonine, Arginine, Lysine, Glutamic Acid, Perfume, Disodium EDTA.	Aqua, Urea, Cocos Nucifiera (Coconut) Oil, Potassium Cetyl Phosphate, Vitus Vinifera (Grape) Seed Oil, Isopentyldiol, Sorbitol, Sodium acrylates copolymer (and) Lecithin, Theobroma Cacao (Cocoa) Seed Butter, Phenoxyethanol (and) Ethylhexylglycerin, Dimethicone, Ceteareth-20, Sodium PCA, Betain, Sorbitol, Glycine, Alanin, Proline, Serine, Theonine, Arginine, Lysine, Glutamic Acid, Perfume, Disodium EDTA.	Light cream with 10% urea for dry, flaky skin. Instantly moisturizes.	Qurǵaq, qabirshaqtanǵan terige arnalǵan 10% nesepnári bar jeńil krem. Lezde ylǵaldandyrady.	Apply to skin until absorbed. Use morning or evening.	Sińgenge deıin terige jaǵyńyz. Tańerteń nemese keshke qoldanyńyz.	Moisturizing, nourishing	Ylǵaldandyrý, qorektendirý
27	Christina Маска - Сияние	Aluminum Silicate, Benzyl Salicylate, BHT, Butylene Glycol, Caprylyl Glycol, Cetearyl Alcohol, Cetearyl Ethylhexanoate, Cetearyl Glucoside, Cetyl Alcohol, Disodium EDTA, Ethylhexylglycerin, Glucose, Glycerin, Glycyrrhiza Glabra (Licorice) Root Extract, Hydroxyethylcellulose, Lactic Acid, Limonene, Linalool, Magnesium Carbonate, Perfume, Phenoxyethanol, Resveratrol, Silica, Sodium Myristyl Sulfate, Titanium Dioxide, Ultramarines (CI 77007), Zinc Oxide, Deionized water (Aqua), Citral.	За интенсивное осветление и ровный тон кожи в маске «отвечает» сбалансированный минеральный комплекс. Он избавляет кожу от жирного блеска и придает ей матовость. Уникальный компонент комплекса – морской синий минерал – не только визуально усиливает белый оттенок кожи, но и обладает успокаивающим, противовоспалительным и антиоксидантным действием.	Нанесите на все лицо, шею и зону декольте. Оставьте на 10-15 минут, удалите теплой водой.	Осветление, матирование	8	13	3	16305	\N	/static/cosmetics/Christina Illustrious Mask.webp	10	Christina Illustrious Mask	Christina Illustrious Maskasy	Aluminum Silicate, Benzyl Salicylate, BHT, Butylene Glycol, Caprylyl Glycol, Cetearyl Alcohol, Cetearyl Ethylhexanoate, Cetearyl Glucoside, Cetyl Alcohol, Disodium EDTA, Ethylhexylglycerin, Glucose, Glycerin, Glycyrrhiza Glabra (Licorice) Root Extract, Hydroxyethylcellulose, Lactic Acid, Limonene, Linalool, Magnesium Carbonate, Perfume, Phenoxyethanol, Resveratrol, Silica, Sodium Myristyl Sulfate, Titanium Dioxide, Ultramarines (CI 77007), Zinc Oxide, Deionized water (Aqua), Citral.	Aluminum Silicate, Benzyl Salicylate, BHT, Butylene Glycol, Caprylyl Glycol, Cetearyl Alcohol, Cetearyl Ethylhexanoate, Cetearyl Glucoside, Cetyl Alcohol, Disodium EDTA, Ethylhexylglycerin, Glucose, Glycerin, Glycyrrhiza Glabra (Licorice) Root Extract, Hydroxyethylcellulose, Lactic Acid, Limonene, Linalool, Magnesium Carbonate, Perfume, Phenoxyethanol, Resveratrol, Silica, Sodium Myristyl Sulfate, Titanium Dioxide, Ultramarines (CI 77007), Zinc Oxide, Deionized water (Aqua), Citral.	Mineral complex mask for intensive brightening and even tone.	Qarqyndy aǵartýǵa jáne tegis túske arnalǵan mıneraldy keshendi maska.	Apply to face, neck, décolleté. Leave for 10-15 mins, rinse.	Bet, moıyn, dekoltege jaǵyńyz. 10-15 mınýtqa qaldyryńyz, shaıyńyz.	Brightening, matting	Aǵartý, kúńgirttendirý
28	Christina Очищающее средство	Deionized Water (Aqua), Sodium Coceth Sulfate, Glycerin, Triethanolamine, Glycolic Acid, Sodium Chloride, Cocamidopropyl Betaine, Polyacrylate Crosspolymer-6, Panthenol, Phenoxyethanol, Polysorbate 20, Hamamelis Virginiana (Witch Hazel) Extract, Caprylyl Glycol, Alcohol, Butylene Glycol, Perfume, Tetrasodium EDTA, Ethylhexylglycerin, Coconut Acid, Cocamidopropyl Dimethylamine, Sodium Benzoate, T-Butyl Alcohol, Benzyl Alcohol, Citrus Junos Peel Extract, Citrus Unshiu Peel Extract, Citrus Aurantium Amara Peel Extract, Sodium Hydroxide, Dehydroacetic Acid, Limonene, Benzyl Salicylate, Methylpropional, Linalool.	Тщательно и бережно очищает и мгновенно освежает кожу. Насыщен фруктовыми кислотами, экстрактом лимона и лакрицы, которые помогают полностью удалить излишки кожного сала и ороговевших клеток, выровнять тон и осветлить кожу. Корректирует пигментацию и постакне.	Вспеньте влажными ладонями, затем массажными движениями нанесите на лицо, проведите очищение, смойте теплой водой.	Очищение, выравнивание тона, осветление	1	2	3	12690	\N	/static/cosmetics/Christina Illustrious Cleanser.webp	170	Christina Illustrious Cleanser	Christina Illustrious Tazartqyshy	Deionized Water (Aqua), Sodium Coceth Sulfate, Glycerin, Triethanolamine, Glycolic Acid, Sodium Chloride, Cocamidopropyl Betaine, Polyacrylate Crosspolymer-6, Panthenol, Phenoxyethanol, Polysorbate 20, Hamamelis Virginiana (Witch Hazel) Extract, Caprylyl Glycol, Alcohol, Butylene Glycol, Perfume, Tetrasodium EDTA, Ethylhexylglycerin, Coconut Acid, Cocamidopropyl Dimethylamine, Sodium Benzoate, T-Butyl Alcohol, Benzyl Alcohol, Citrus Junos Peel Extract, Citrus Unshiu Peel Extract, Citrus Aurantium Amara Peel Extract, Sodium Hydroxide, Dehydroacetic Acid, Limonene, Benzyl Salicylate, Methylpropional, Linalool.	Deionized Water (Aqua), Sodium Coceth Sulfate, Glycerin, Triethanolamine, Glycolic Acid, Sodium Chloride, Cocamidopropyl Betaine, Polyacrylate Crosspolymer-6, Panthenol, Phenoxyethanol, Polysorbate 20, Hamamelis Virginiana (Witch Hazel) Extract, Caprylyl Glycol, Alcohol, Butylene Glycol, Perfume, Tetrasodium EDTA, Ethylhexylglycerin, Coconut Acid, Cocamidopropyl Dimethylamine, Sodium Benzoate, T-Butyl Alcohol, Benzyl Alcohol, Citrus Junos Peel Extract, Citrus Unshiu Peel Extract, Citrus Aurantium Amara Peel Extract, Sodium Hydroxide, Dehydroacetic Acid, Limonene, Benzyl Salicylate, Methylpropional, Linalool.	Cleanses and refreshes skin. Contains fruit acids to brighten and even tone.	Terini tazartady jáne sergitedi. Tústi aǵartý jáne tegisetý úshin jemis qyshqyldary bar.	Lather with wet hands, massage onto face, rinse.	Dymqyl alaqanmen kóbiktendirińiz, betke massajdańyz, shaıyńyz.	Cleansing, evening skin tone, brightening	Tazartý, teriniń túsin tegisetý, aǵartý
29	Christina Увлажняющая пенка для лица Forever Young, pH 7,8-8,8	Acetamide MEA, Blue-1 (CI 42090), Caprylyl/Capryl Glucoside, Cellulose Gum, Chamomilla Recutita (Matricaria) Flower Extract, Cocamide MEA, DMDM Hydantoin, Fragrance, Glycerin, Glycolic Acid, Hamamelis Virginiana (Witch Hazel) Extract, Lactamide MEA, Lauryl Betaine, Olea Europaea (Olive) Oil Unsaponifiables, Polyquaternium-10, Polyquaternium-7, Quillaja Saponaria Bark Extract, Saponaria Officinalis Leaf / Root Extract, Sodium C12-15 Pareth Sulfate, Sodium Chloride, Deionized water (Aqua), D&C Yellow No. 10.	Щелочной гель глубоко очищает сухую кожу от загрязнений, остатков макияжа. Может применяться в области вокруг глаз.	Вспенить препарат влажными ладонями и нанести на кожу. Смыть теплой водой.	Очищение, снятие макияжа	1	2	3	12375	\N	/static/cosmetics/Christina Forever Young Moisturizing Facial Wash, pH 7,8-8,8.webp	230	Christina Forever Young Moisturizing Facial Wash	Christina Forever Young Ylǵaldandyrǵysh Jýyný Geli	Acetamide MEA, Blue-1 (CI 42090), Caprylyl/Capryl Glucoside, Cellulose Gum, Chamomilla Recutita (Matricaria) Flower Extract, Cocamide MEA, DMDM Hydantoin, Fragrance, Glycerin, Glycolic Acid, Hamamelis Virginiana (Witch Hazel) Extract, Lactamide MEA, Lauryl Betaine, Olea Europaea (Olive) Oil Unsaponifiables, Polyquaternium-10, Polyquaternium-7, Quillaja Saponaria Bark Extract, Saponaria Officinalis Leaf / Root Extract, Sodium C12-15 Pareth Sulfate, Sodium Chloride, Deionized water (Aqua), D&C Yellow No. 10.	Acetamide MEA, Blue-1 (CI 42090), Caprylyl/Capryl Glucoside, Cellulose Gum, Chamomilla Recutita (Matricaria) Flower Extract, Cocamide MEA, DMDM Hydantoin, Fragrance, Glycerin, Glycolic Acid, Hamamelis Virginiana (Witch Hazel) Extract, Lactamide MEA, Lauryl Betaine, Olea Europaea (Olive) Oil Unsaponifiables, Polyquaternium-10, Polyquaternium-7, Quillaja Saponaria Bark Extract, Saponaria Officinalis Leaf / Root Extract, Sodium C12-15 Pareth Sulfate, Sodium Chloride, Deionized water (Aqua), D&C Yellow No. 10.	Alkaline gel deeply cleanses dry skin.	Siltili gel qurǵaq terini tereń tazartady.	Lather and apply to skin. Rinse with warm water.	Kóbiktendirip, terige jaǵyńyz. Jyly sýmen shaıyńyz.	Cleansing, makeup removal	Tazartý, makııajdy ketirý
30	Christina Ночной крем для глаз	1,2-Hexanediol, Anhydroxylitol, Butylene Glycol, Butyrospermum Parkii Butter, C12-15 Alkyl Benzoate, Caprylic/Capric Triglyceride, Caprylyl Glycol, Cetearyl Alcohol, Cetearyl Ethylhexanoate, Cetearyl Glucoside, Cetyl Alcohol, Citric Acid, Commiphora mukul resin extract, Dimethyl Isosorbide, Dipeptide-2, Disodium EDTA, Ethylhexylglycerin, Glucose, Glycerin, Glyceryl Linoleate, Glycine Soja (Soybean) Oil, Hesperidin Methyl Chalcone, Hydrogenated Lecithin, Hydroxypinacolone Retinoate, Isodecyl Neopentanoate, Lecithin, Oligopeptide-68, Phenoxyethanol, Phenyl Trimethicone, Potassium Sorbate, Pullulan, Sclerotium Gum, Silica, Sodium hyaluronate, Sodium Oleate, Steareth-20, Sucrose Palmitate, Tocopherol, Xanthan Gum, Xylitol, Xylitylglucoside, Deionized water (Aqua), Palmitoyl Tetrapeptide-7.	Питательный крем содержит пептидный коктейль, который разглаживает мелкие морщинки, придает коже эластичность и снимает отечность.	Нанесите тонким слоем на кожу вокруг глаз, распределите аккуратными похлопываниями.	Против признаков старения	6	1	3	17625	35	/static/cosmetics/Christina Illustrious Night Eye Cream.webp	100	Christina Illustrious Night Eye Cream	Christina Illustrious Kózge Arnalǵan Túngi Kremi	1,2-Hexanediol, Anhydroxylitol, Butylene Glycol, Butyrospermum Parkii Butter, C12-15 Alkyl Benzoate, Caprylic/Capric Triglyceride, Caprylyl Glycol, Cetearyl Alcohol, Cetearyl Ethylhexanoate, Cetearyl Glucoside, Cetyl Alcohol, Citric Acid, Commiphora mukul resin extract, Dimethyl Isosorbide, Dipeptide-2, Disodium EDTA, Ethylhexylglycerin, Glucose, Glycerin, Glyceryl Linoleate, Glycine Soja (Soybean) Oil, Hesperidin Methyl Chalcone, Hydrogenated Lecithin, Hydroxypinacolone Retinoate, Isodecyl Neopentanoate, Lecithin, Oligopeptide-68, Phenoxyethanol, Phenyl Trimethicone, Potassium Sorbate, Pullulan, Sclerotium Gum, Silica, Sodium hyaluronate, Sodium Oleate, Steareth-20, Sucrose Palmitate, Tocopherol, Xanthan Gum, Xylitol, Xylitylglucoside, Deionized water (Aqua), Palmitoyl Tetrapeptide-7.	1,2-Hexanediol, Anhydroxylitol, Butylene Glycol, Butyrospermum Parkii Butter, C12-15 Alkyl Benzoate, Caprylic/Capric Triglyceride, Caprylyl Glycol, Cetearyl Alcohol, Cetearyl Ethylhexanoate, Cetearyl Glucoside, Cetyl Alcohol, Citric Acid, Commiphora mukul resin extract, Dimethyl Isosorbide, Dipeptide-2, Disodium EDTA, Ethylhexylglycerin, Glucose, Glycerin, Glyceryl Linoleate, Glycine Soja (Soybean) Oil, Hesperidin Methyl Chalcone, Hydrogenated Lecithin, Hydroxypinacolone Retinoate, Isodecyl Neopentanoate, Lecithin, Oligopeptide-68, Phenoxyethanol, Phenyl Trimethicone, Potassium Sorbate, Pullulan, Sclerotium Gum, Silica, Sodium hyaluronate, Sodium Oleate, Steareth-20, Sucrose Palmitate, Tocopherol, Xanthan Gum, Xylitol, Xylitylglucoside, Deionized water (Aqua), Palmitoyl Tetrapeptide-7.	Nutritious cream with peptides smoothes wrinkles and reduces puffiness.	Peptıdteri bar qorektendirýshi krem ájimderdi tegistep, isinýdi basady.	Apply thin layer around eyes, tap gently.	Kóz aınalasyna juqa qabatpen jaǵyp, jaılaap qaqqylańyz.	Anti-aging	Qartaıýǵa qarsy
32	Christina Тонер Illustrious	Benzyl Alcohol, Benzyl Salicylate, Butylene Glycol, Caprylyl Glycol, Dehydroacetic acid, Disodium EDTA, Ethylhexylglycerin, Fructose, Glycerin, Glycine, Glycyrrhiza Glabra (Licorice) Root Extract, Hamamelis Virginiana (Witch Hazel) Extract, Inositol, Lactic Acid, Limonene, Linalool, Niacinamide, Perfume, Phenoxyethanol, Phytic Acid, Polysorbate-20, Sodium Benzoate, Sodium Lactate, Sodium PCA, Triethanolamine, Urea, Deionized water (Aqua), Citral.	Успокаивает и увлажняет кожу, деликатно снижая рН за счет молочной кислоты. Эффективно осветляет и улучшает текстуру кожи, выравнивает цвет лица. Обладает противовоспалительным действием.	После демакияжа аккуратно протрите кожу лица и шеи ватным диском, пропитанным тонером.	Увлажнение, осветление	2	29	3	12690	\N	/static/cosmetics/Christina Illustrious Toner.webp	300	Christina Illustrious Toner	Christina Illustrious Toneri	Benzyl Alcohol, Benzyl Salicylate, Butylene Glycol, Caprylyl Glycol, Dehydroacetic acid, Disodium EDTA, Ethylhexylglycerin, Fructose, Glycerin, Glycine, Glycyrrhiza Glabra (Licorice) Root Extract, Hamamelis Virginiana (Witch Hazel) Extract, Inositol, Lactic Acid, Limonene, Linalool, Niacinamide, Perfume, Phenoxyethanol, Phytic Acid, Polysorbate-20, Sodium Benzoate, Sodium Lactate, Sodium PCA, Triethanolamine, Urea, Deionized water (Aqua), Citral.	Benzyl Alcohol, Benzyl Salicylate, Butylene Glycol, Caprylyl Glycol, Dehydroacetic acid, Disodium EDTA, Ethylhexylglycerin, Fructose, Glycerin, Glycine, Glycyrrhiza Glabra (Licorice) Root Extract, Hamamelis Virginiana (Witch Hazel) Extract, Inositol, Lactic Acid, Limonene, Linalool, Niacinamide, Perfume, Phenoxyethanol, Phytic Acid, Polysorbate-20, Sodium Benzoate, Sodium Lactate, Sodium PCA, Triethanolamine, Urea, Deionized water (Aqua), Citral.	Soothes and moisturizes, brightens, and improves skin texture.	Tynyshtandyrady jáne ylǵaldandyrady, aǵartady jáne teri tekstýrasyn jaqsartady.	Wipe face and neck with cotton pad soaked in toner.	Tonermen dymqyldanǵan maqta dıskisimen bet pen moıyndy súrtińiz.	Moisturizing, brightening	Ylǵaldandyrý, aǵartý
33	Christina Подтягивающее средство	Water (Aqua), Glycerin, Hydrogenated Polyisobutene,Hamamelis Virginiana (Witch Hazel) Extract, Isocetyl Stearate, Phenyl Trimethicone, Propanediol, Caprylic/Capric Triglyceride, Trifolium Pratense (Clover) Flower Extract, Butyrospermum Parkii Butter, Phenoxyethanol, Dimethicone, Butylene Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Lactose, Tocopheryl Acetate, Caprylyl Glycol, Polymnia Sonchifolia Root Juice, Sodium Acrylate Copolymer, Sodium Hydroxide, Cellulose, Ethylhexylglycerin, Lecithin, Fragrance (Parfum), Sodium hyaluronate, Sorbitan Trioleate, Phospholipids, Benzyl Alcohol, Glucose, Melatonin, Tetramethyl Acetyloctahydronaphthalenes, Iron Oxides, Hexamethylindanopyran, Sodium Lactate, Pentylene Glycol, Lactobacillus Ferment, Carbomer, Hexyl Cinnamal, Sodium Benzoate, Preservatives Hydroxypropyl Methylcellulose, Polysorbate 20, Potassium Sorbate, Sodium Citrate, Citric Acid, Citrus Aurantium Peel Oil, FD & C Red No. 4 (CI 14700), Palmitoyl Tripeptide-1, Pinene, Palmi.	Маска сочетает высокоэффективные антивозрастные компоненты для восстановления микробиома, увлажнения, повышения упругости и эластичности кожи. Экстракт красного клевера, богатый изофлавонами, восстанавливает уровень увлажненности, уплотняет, ускоряет процесс регенерации. Аминокислоты коллагена укрепляют структуру кожи, разглаживая морщины и уменьшая пигментацию в области шеи и декольте. Матриксил реконструирует внеклеточный матрикс, а мелатонин в липосомальной форме защищает от УФ-воздействия и омолаживает. Инкапсулированный витамин Е и экстракт якона защищают от окисления и поддерживают микробиоту.	Нанесите тонким слоем на кожу лица, шеи и зоны декольте, избегая области вокруг глаз. Распределите массажными движениями и внедряйте до полного впитывания в течение 2-3 минут. Не нужно смывать, из- лишки промокнуть салфеткой. Рекомендуется использовать 1-2 раза в неделю.	Восстановление, уплотнение, увлажнение, против признаков старения	3	13	3	22069	35	/static/cosmetics/Christina Nuance Red Clover Tightening.webp	70	Christina Nuance Red Clover Tightening Mask	Christina Nuance Red Clover Tartqysh Maskasy	Water (Aqua), Glycerin, Hydrogenated Polyisobutene,Hamamelis Virginiana (Witch Hazel) Extract, Isocetyl Stearate, Phenyl Trimethicone, Propanediol, Caprylic/Capric Triglyceride, Trifolium Pratense (Clover) Flower Extract, Butyrospermum Parkii Butter, Phenoxyethanol, Dimethicone, Butylene Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Lactose, Tocopheryl Acetate, Caprylyl Glycol, Polymnia Sonchifolia Root Juice, Sodium Acrylate Copolymer, Sodium Hydroxide, Cellulose, Ethylhexylglycerin, Lecithin, Fragrance (Parfum), Sodium hyaluronate, Sorbitan Trioleate, Phospholipids, Benzyl Alcohol, Glucose, Melatonin, Tetramethyl Acetyloctahydronaphthalenes, Iron Oxides, Hexamethylindanopyran, Sodium Lactate, Pentylene Glycol, Lactobacillus Ferment, Carbomer, Hexyl Cinnamal, Sodium Benzoate, Preservatives Hydroxypropyl Methylcellulose, Polysorbate 20, Potassium Sorbate, Sodium Citrate, Citric Acid, Citrus Aurantium Peel Oil, FD & C Red No. 4 (CI 14700), Palmitoyl Tripeptide-1, Pinene, Palmi.	Water (Aqua), Glycerin, Hydrogenated Polyisobutene,Hamamelis Virginiana (Witch Hazel) Extract, Isocetyl Stearate, Phenyl Trimethicone, Propanediol, Caprylic/Capric Triglyceride, Trifolium Pratense (Clover) Flower Extract, Butyrospermum Parkii Butter, Phenoxyethanol, Dimethicone, Butylene Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Lactose, Tocopheryl Acetate, Caprylyl Glycol, Polymnia Sonchifolia Root Juice, Sodium Acrylate Copolymer, Sodium Hydroxide, Cellulose, Ethylhexylglycerin, Lecithin, Fragrance (Parfum), Sodium hyaluronate, Sorbitan Trioleate, Phospholipids, Benzyl Alcohol, Glucose, Melatonin, Tetramethyl Acetyloctahydronaphthalenes, Iron Oxides, Hexamethylindanopyran, Sodium Lactate, Pentylene Glycol, Lactobacillus Ferment, Carbomer, Hexyl Cinnamal, Sodium Benzoate, Preservatives Hydroxypropyl Methylcellulose, Polysorbate 20, Potassium Sorbate, Sodium Citrate, Citric Acid, Citrus Aurantium Peel Oil, FD & C Red No. 4 (CI 14700), Palmitoyl Tripeptide-1, Pinene, Palmi.	Anti-aging mask restores microbiome, moisturizes, and firms.	Qartaıýǵa qarsy maska mıkrobıomdy qalpyna keltiredi, ylǵaldandyrady jáne nyǵaıtady.	Apply thin layer, leave to absorb. Do not rinse.	Juqa qabatpen jaǵyńyz, sińýine qaldyryńyz. Shaımańyz.	Restoring, tightening, moisturizing, anti-aging	Qalpyna keltirý, tartý, ylǵaldandyrý, qartaıýǵa qarsy
34	Christina Увлажняющая сыворотка Forever Young 	Acetyl dipeptide-1 cetyl ester, Alanine, Alteromonas ferment extract, Butylene Glycol, Caprylyl Glycol, Dextran , Dipeptide-4, Ethylhexylglycerin, Glycerin, Glyceryl polymethacrylate, Hyaluronic Acid, Magnesium chloride, Oryza sativa (rice) extract, Proline, Pseudoalteromonas ferment extract, Serine, Sodium Hydroxide, Sodium phosphate, Deionized water (Aqua), Tetradecyl Aminobutyroylvalylaminobutyric urea trifluoroacetate, Fragrance.	Инновационный пептидный комплекс в составе сыворотки ускоряет синтез гиалуроновой кислоты, коллагена и эластина, повышает уровень увлажненности кожи, способствует разглаживанию мелких морщин, регенерации. Идеально подходит для постпилинговой реабилитации.	2-3 капли препарата нанести на слегка влажную кожу лица, шеи и декольте. Рекомендуется применять дважды в день, затем наносить дневной или ночной крем в соответствии с типом кожи.	Увлажнение, против признаков старения	3	4	3	36795	35	/static/cosmetics/Christina Forever Young Moisture Fusion Serum.webp	80	Christina Forever Young Moisture Fusion Serum	Christina Forever Young Moisture Fusion Sarysýy	Acetyl dipeptide-1 cetyl ester, Alanine, Alteromonas ferment extract, Butylene Glycol, Caprylyl Glycol, Dextran , Dipeptide-4, Ethylhexylglycerin, Glycerin, Glyceryl polymethacrylate, Hyaluronic Acid, Magnesium chloride, Oryza sativa (rice) extract, Proline, Pseudoalteromonas ferment extract, Serine, Sodium Hydroxide, Sodium phosphate, Deionized water (Aqua), Tetradecyl Aminobutyroylvalylaminobutyric urea trifluoroacetate, Fragrance.	Acetyl dipeptide-1 cetyl ester, Alanine, Alteromonas ferment extract, Butylene Glycol, Caprylyl Glycol, Dextran , Dipeptide-4, Ethylhexylglycerin, Glycerin, Glyceryl polymethacrylate, Hyaluronic Acid, Magnesium chloride, Oryza sativa (rice) extract, Proline, Pseudoalteromonas ferment extract, Serine, Sodium Hydroxide, Sodium phosphate, Deionized water (Aqua), Tetradecyl Aminobutyroylvalylaminobutyric urea trifluoroacetate, Fragrance.	Peptide serum accelerates hyaluronic acid synthesis and moisturizes.	Peptıdti sarysý gıalýron qyshqylynyń sıntezin jedeldetedi jáne ylǵaldandyrady.	Apply 2-3 drops to moist skin twice daily.	Kúnine eki ret dymqyl terige 2-3 tamshy jaǵyńyz.	Moisturizing, anti-aging	Ylǵaldandyrý, qartaıýǵa qarsy
35	Christina Ночное восстановление Hydra Lactic Night Repair	Deionized water (Aqua), Phenoxyethanol, Caprylyl Glycol, Serine, Alcohol, Allantoin, Alpha-Isomethyl Ionone, Butylene Glycol, Cetyl Alcohol, Citronnellol, Ethylhexylglycerin, Glycerin, Glyceryl Stearate, Glycyrrhiza Glabra (Licorice) Root Extract, Hydrogenated Polyisobutene, Lactic Acid, Limonene, Linalool, PEG-40 Stearate, Perfume, Polyacrylate Crosspolymer-6, Sodium Chloride, Sodium Hydroxide, Sodium Lactate, Sodium Phytate, Sorbitan Tristearate, Sorbitol, Squalane, t-Butyl Alcohol, TEA-LACTATE, Theobroma Grandiflorum Seed Butter, Tocopherol, Tocopheryl Acetate, Urea	Ночной крем с молочной кислотой и увлажняющими компонентами разглаживает рельеф, выравнивает тон кожи, повышает эластичность, возвращает сияние. Молочная кислота стимулирует обновление клеток и оказывает омолаживающий эффект, уменьшая видимость морщин. Комплекс Hydraviton – увлажняющий микс из компонентов натурального увлажняющего фактора, в том числе лактата натрия. Масло купуасу регулирует удержание влаги и активность липидов. Экстракт лакрицы уменьшает гиперпигментацию, делая цвет лица более ровным. Крем особенно подойдет для сухой и поврежденной кожи, так как обеспечивает длительное и активное увлажнение.	Равномерно нанесите средство на кожу лица, шеи и зоны декольте, внедрите массирующими движениями.	Увлажнение, питание, против признаков старения	4	1	3	13890	35	/static/cosmetics/Christina Hydra Lactic Night Repair.webp	150	Christina Hydra Lactic Night Repair	Christina Hydra Lactic Night Repair Kremi	Deionized water (Aqua), Phenoxyethanol, Caprylyl Glycol, Serine, Alcohol, Allantoin, Alpha-Isomethyl Ionone, Butylene Glycol, Cetyl Alcohol, Citronnellol, Ethylhexylglycerin, Glycerin, Glyceryl Stearate, Glycyrrhiza Glabra (Licorice) Root Extract, Hydrogenated Polyisobutene, Lactic Acid, Limonene, Linalool, PEG-40 Stearate, Perfume, Polyacrylate Crosspolymer-6, Sodium Chloride, Sodium Hydroxide, Sodium Lactate, Sodium Phytate, Sorbitan Tristearate, Sorbitol, Squalane, t-Butyl Alcohol, TEA-LACTATE, Theobroma Grandiflorum Seed Butter, Tocopherol, Tocopheryl Acetate, Urea	Deionized water (Aqua), Phenoxyethanol, Caprylyl Glycol, Serine, Alcohol, Allantoin, Alpha-Isomethyl Ionone, Butylene Glycol, Cetyl Alcohol, Citronnellol, Ethylhexylglycerin, Glycerin, Glyceryl Stearate, Glycyrrhiza Glabra (Licorice) Root Extract, Hydrogenated Polyisobutene, Lactic Acid, Limonene, Linalool, PEG-40 Stearate, Perfume, Polyacrylate Crosspolymer-6, Sodium Chloride, Sodium Hydroxide, Sodium Lactate, Sodium Phytate, Sorbitan Tristearate, Sorbitol, Squalane, t-Butyl Alcohol, TEA-LACTATE, Theobroma Grandiflorum Seed Butter, Tocopherol, Tocopheryl Acetate, Urea	Night cream with lactic acid smooths relief and evens tone.	Sút qyshqyly bar túngi krem relefti tegistep, tústi teńestiredi.	Apply evenly to face and neck, massage.	Bet pen moıynǵa tegis jaǵyńyz, massajdańyz.	Moisturizing, nourishing, anti-aging	Ylǵaldandyrý, qorektendirý, qartaıýǵa qarsy
36	Christina Сыворотка Hydra Theraskin+Ha	Deionized water (Aqua), Propylene Glycol, Chlorphenesin, Phenoxyethanol, Caprylyl Glycol, 1,2-Hexanediol, Alanine, Albizia Julibrissin Bark Extract, Aspartic Acid, Bisabolol, Butylene Glycol, Caramel, Cellulose, Chamomilla Recutita (Matricaria) Flower, D&C Red NO. 33 (CI 17200), Dextrin, Disodium EDTA, Ethoxydiglycol, Fomes Officinais (MUSHROOM) Extract, Fructose, Glucose, Glutamic Acid, Glycerin, Hexyl Nicotinate, Hexylene Glycol, Hydroxyethylcellulose, Isopropyl Alcohol, Lactic Acid, Methyl Gluceth-20, PEG-12 Dimethicone, PEG-20, PEG-40 Hydrogenated Castor Oil, Polysorbate-20, Potassium Sorbate, Propanediol, Sodium acetate, Sodium Benzoate, Sodium hyaluronate, Spilanthes Acmella Extract, Sucrose, Urea	Мощная антивозрастная сыворотка на основе гиалуроновой кислоты и компонентов натурального увлажняющего фактора насыщает влагой, разглаживает кожу, возвращает ей упругость. Содержит уникальный комплекс Hygroplex – физиологический увлажнитель, аналогичный влагоудерживающей системе эпидермиса, а также комплекс Wrinkle smoother, который сокращает видимость морщин и предотвращает появление новых.	Нанесите на лицо, шею и зону декольте. Легкими массирующими движениями внедрите до полного впитывания.	Увлажнение, питание	3	4	3	21330	35	/static/cosmetics/Christina Hydra Theraskin+Ha.webp	80	Christina Hydra Theraskin+Ha Serum	Christina Hydra Theraskin+Ha Sarysýy	Deionized water (Aqua), Propylene Glycol, Chlorphenesin, Phenoxyethanol, Caprylyl Glycol, 1,2-Hexanediol, Alanine, Albizia Julibrissin Bark Extract, Aspartic Acid, Bisabolol, Butylene Glycol, Caramel, Cellulose, Chamomilla Recutita (Matricaria) Flower, D&C Red NO. 33 (CI 17200), Dextrin, Disodium EDTA, Ethoxydiglycol, Fomes Officinais (MUSHROOM) Extract, Fructose, Glucose, Glutamic Acid, Glycerin, Hexyl Nicotinate, Hexylene Glycol, Hydroxyethylcellulose, Isopropyl Alcohol, Lactic Acid, Methyl Gluceth-20, PEG-12 Dimethicone, PEG-20, PEG-40 Hydrogenated Castor Oil, Polysorbate-20, Potassium Sorbate, Propanediol, Sodium acetate, Sodium Benzoate, Sodium hyaluronate, Spilanthes Acmella Extract, Sucrose, Urea	Deionized water (Aqua), Propylene Glycol, Chlorphenesin, Phenoxyethanol, Caprylyl Glycol, 1,2-Hexanediol, Alanine, Albizia Julibrissin Bark Extract, Aspartic Acid, Bisabolol, Butylene Glycol, Caramel, Cellulose, Chamomilla Recutita (Matricaria) Flower, D&C Red NO. 33 (CI 17200), Dextrin, Disodium EDTA, Ethoxydiglycol, Fomes Officinais (MUSHROOM) Extract, Fructose, Glucose, Glutamic Acid, Glycerin, Hexyl Nicotinate, Hexylene Glycol, Hydroxyethylcellulose, Isopropyl Alcohol, Lactic Acid, Methyl Gluceth-20, PEG-12 Dimethicone, PEG-20, PEG-40 Hydrogenated Castor Oil, Polysorbate-20, Potassium Sorbate, Propanediol, Sodium acetate, Sodium Benzoate, Sodium hyaluronate, Spilanthes Acmella Extract, Sucrose, Urea	Anti-aging serum with hyaluronic acid saturates with moisture and restores elasticity.	Gıalýron qyshqyly bar qartaıýǵa qarsy sarysý ylǵalmen qanyqtyrady jáne serpimdilikti qalpyna keltiredi.	Apply to face and neck, massage until absorbed.	Bet pen moıynǵa jaǵyp, sińgenge deıin massajdańyz.	Moisturizing, nourishing	Ylǵaldandyrý, qorektendirý
37	Christina Балансирующее средство Bio Phyto Balancing	Aloe Barbadensis Leaf Extract, Ammonium Acryloyldimethyltaurate/VP Copolymer, Butylene Glycol, Butyrospermum Parkii Butter, Calendula Officinalis Flower Extract, Caprylic/Capric Triglyceride, Capryloyl Glycine, Cetyl Alcohol, Chlorphenesin, Cinnamomum Zeylanicum Bark Extract, Dimethicone, Ethoxydiglycol, Ethylhexyl Palmitate, Ethylhexylglycerin, Geranium Maculatum Oil, Glycerin, Glyceryl Stearate, Helianthus Annuus (Sunflower) Seed Oil, Hexylene Glycol, Isohexadecane, PEG-40 Stearate, Phenoxyethanol, Polysorbate-80, Prunus Amygdalus Dulcis (Sweet Almond) Oil, Sarcosine, Sodium Acrylate/Sodium Acryloyldimethyl Taurate Copolymer , Sodium Caproyl/Lauroyl Lactylate, Sodium Phytate, Sorbitan Oleate, Sorbitan Tristearate, Triethyl citrate, Deionized water (Aqua), Camellia Sinensis Leaf Extract.	Легкий крем без защиты от УФ-лучей обладает увлажняющим, смягчающим и противовоспалительным действиями. Успокаивает и освежает кожу. Может использоваться как основа под макияж в теплое время года.	Нанести тонким слоем на очищенную кожу лица, шеи, декольте.	Увлажнение	3	1	3	21097	\N	/static/cosmetics/Christina Bio Phyto Balancing.webp	100	Christina Bio Phyto Balancing Cream	Christina Bio Phyto Tepe-teńdikti Saqtaýshy Kremi	Aloe Barbadensis Leaf Extract, Ammonium Acryloyldimethyltaurate/VP Copolymer, Butylene Glycol, Butyrospermum Parkii Butter, Calendula Officinalis Flower Extract, Caprylic/Capric Triglyceride, Capryloyl Glycine, Cetyl Alcohol, Chlorphenesin, Cinnamomum Zeylanicum Bark Extract, Dimethicone, Ethoxydiglycol, Ethylhexyl Palmitate, Ethylhexylglycerin, Geranium Maculatum Oil, Glycerin, Glyceryl Stearate, Helianthus Annuus (Sunflower) Seed Oil, Hexylene Glycol, Isohexadecane, PEG-40 Stearate, Phenoxyethanol, Polysorbate-80, Prunus Amygdalus Dulcis (Sweet Almond) Oil, Sarcosine, Sodium Acrylate/Sodium Acryloyldimethyl Taurate Copolymer , Sodium Caproyl/Lauroyl Lactylate, Sodium Phytate, Sorbitan Oleate, Sorbitan Tristearate, Triethyl citrate, Deionized water (Aqua), Camellia Sinensis Leaf Extract.	Aloe Barbadensis Leaf Extract, Ammonium Acryloyldimethyltaurate/VP Copolymer, Butylene Glycol, Butyrospermum Parkii Butter, Calendula Officinalis Flower Extract, Caprylic/Capric Triglyceride, Capryloyl Glycine, Cetyl Alcohol, Chlorphenesin, Cinnamomum Zeylanicum Bark Extract, Dimethicone, Ethoxydiglycol, Ethylhexyl Palmitate, Ethylhexylglycerin, Geranium Maculatum Oil, Glycerin, Glyceryl Stearate, Helianthus Annuus (Sunflower) Seed Oil, Hexylene Glycol, Isohexadecane, PEG-40 Stearate, Phenoxyethanol, Polysorbate-80, Prunus Amygdalus Dulcis (Sweet Almond) Oil, Sarcosine, Sodium Acrylate/Sodium Acryloyldimethyl Taurate Copolymer , Sodium Caproyl/Lauroyl Lactylate, Sodium Phytate, Sorbitan Oleate, Sorbitan Tristearate, Triethyl citrate, Deionized water (Aqua), Camellia Sinensis Leaf Extract.	Light cream moisturizes, softens, and soothes.	Jeńil krem ylǵaldandyrady, jumsartady jáne tynyshtandyrady.	Apply thin layer to cleansed skin.	Tazartylǵan terige juqa qabatpen jaǵyńyz.	Moisturizing	Ylǵaldandyrý
38	Christina Сыворотка для увлажнения и восстановления	1,2-Hexanediol, Alanine, Albizia Julibrissin Bark Extract, Ascorbic Acid, Aspartic Acid, Butylene Glycol, Caprylyl Glycol, Cellulose, Chamomilla Recutita (Matricaria) Flower, Chlorphenesin, Deionized water (Aqua), Dextrin, Ethylhexylglycerin, Fomes Officinais (MUSHROOM) Extract, Fructose, Glucose, Glutamic Acid, Glycerin, Hexyl Nicotinate, Hexylene Glycol, Hydroxyethylcellulose, Isopropyl Alcohol, Lecithin, Methyl gluceth-20, PEG-12 Dimethicone, PEG-20, Phenoxyethanol, Polysorbate-20, Proline, Propanediol, Pseudoalteromonas ferment extract, SD Alcohol 40, Serine, Sodium acetate, Sodium Benzoate, Sodium hyaluronate, Sodium Hydroxide, Sodium phosphate, Sucrose, Triethanolamine, Urea, Xanthan Gum, Deionized water (Aqua), Hexanoyl Dipeptide-3 Norleucine Acetate.	Оказывает выраженный увлажняющий эффект, борется с шелушением и раздражением кожи, вызванными агрессивными наружными или системными медикаментозными препаратами для лечения акне (ретиноиды). Подходит для реабилитации после пилингов и лазерной шлифовки.	Наносить 1-2 клика препарата утром и вечером на слегка влажную очищенную кожу лица, вмассировать до полного впитывания. Сверху нанести соответствующий крем.	Увлажнение	3	4	3	16500	\N	/static/cosmetics/Christina Comodex Hydrate & Restore Serum.webp	60	Christina Comodex Hydrate & Restore Serum	Christina Comodex Ylǵaldandyrýshy & Qalpyna Keltirýshi Sarysýy	1,2-Hexanediol, Alanine, Albizia Julibrissin Bark Extract, Ascorbic Acid, Aspartic Acid, Butylene Glycol, Caprylyl Glycol, Cellulose, Chamomilla Recutita (Matricaria) Flower, Chlorphenesin, Deionized water (Aqua), Dextrin, Ethylhexylglycerin, Fomes Officinais (MUSHROOM) Extract, Fructose, Glucose, Glutamic Acid, Glycerin, Hexyl Nicotinate, Hexylene Glycol, Hydroxyethylcellulose, Isopropyl Alcohol, Lecithin, Methyl gluceth-20, PEG-12 Dimethicone, PEG-20, Phenoxyethanol, Polysorbate-20, Proline, Propanediol, Pseudoalteromonas ferment extract, SD Alcohol 40, Serine, Sodium acetate, Sodium Benzoate, Sodium hyaluronate, Sodium Hydroxide, Sodium phosphate, Sucrose, Triethanolamine, Urea, Xanthan Gum, Deionized water (Aqua), Hexanoyl Dipeptide-3 Norleucine Acetate.	1,2-Hexanediol, Alanine, Albizia Julibrissin Bark Extract, Ascorbic Acid, Aspartic Acid, Butylene Glycol, Caprylyl Glycol, Cellulose, Chamomilla Recutita (Matricaria) Flower, Chlorphenesin, Deionized water (Aqua), Dextrin, Ethylhexylglycerin, Fomes Officinais (MUSHROOM) Extract, Fructose, Glucose, Glutamic Acid, Glycerin, Hexyl Nicotinate, Hexylene Glycol, Hydroxyethylcellulose, Isopropyl Alcohol, Lecithin, Methyl gluceth-20, PEG-12 Dimethicone, PEG-20, Phenoxyethanol, Polysorbate-20, Proline, Propanediol, Pseudoalteromonas ferment extract, SD Alcohol 40, Serine, Sodium acetate, Sodium Benzoate, Sodium hyaluronate, Sodium Hydroxide, Sodium phosphate, Sucrose, Triethanolamine, Urea, Xanthan Gum, Deionized water (Aqua), Hexanoyl Dipeptide-3 Norleucine Acetate.	Moisturizes and fights flaking/irritation.	Ylǵaldandyrady jáne qabirshaqtanýmen/tirkenýmen kúresedi.	Apply 1-2 clicks to moist skin morning and evening.	Tańerteń jáne keshke dymqyl terige 1-2 basyp jaǵyńyz.	Moisturizing	Ylǵaldandyrý
40	Christina Маска против покраснений Bio Phyto Anti Rougeurs	Calendula Officinalis Flower Extract, Camphor, Caprylyl Glycol, Cetearyl Alcohol, Cetyl Alcohol, Chlorophyllin-copper complex, Chlorphenesin, Citric Acid, Ethylhexylglycerin, Geranium Maculatum Oil, Glycerin, Helianthus Annuus (Sunflower) Seed Oil, Hydroxyethylcellulose, Isopropyl Myristate, Kaolin, Menthyl Lactate, Phenoxyethanol, Potassium Sorbate, Propolis Extract, SD Alcohol 40, Sodium Myristyl Sulfate, Sodium Phytate, Sorbitan Tristearate, Tasmannia Lanceolata Fruit Extract, Titanium Dioxide, Vitis Vinifera (Grape) Seed oil, Zinc Oxide, Deionized water (Aqua), PEG-20 Stearate, Sodium Benzoate.	Эффективно устраняет проявления гиперемии и снимает отечность. Укрепляет стенки кровеносных сосудов. Придает коже свежий и отдохнувший вид.	Нанести маску на кожу лица, избегая орбитальной зоны. Оставить на 15-20 минут, затем смыть теплой водой. Использовать 1-2 раза в неделю после глубокого очищения кожи.	Восстановление	4	13	3	17160	\N	/static/cosmetics/Christina Bio Phyto Anti Rougeurs Mask.webp	20	Christina Bio Phyto Anti Rougeurs Mask	Christina Bio Phyto Qyzaryp Ketýge Qarsy Maskasy	Calendula Officinalis Flower Extract, Camphor, Caprylyl Glycol, Cetearyl Alcohol, Cetyl Alcohol, Chlorophyllin-copper complex, Chlorphenesin, Citric Acid, Ethylhexylglycerin, Geranium Maculatum Oil, Glycerin, Helianthus Annuus (Sunflower) Seed Oil, Hydroxyethylcellulose, Isopropyl Myristate, Kaolin, Menthyl Lactate, Phenoxyethanol, Potassium Sorbate, Propolis Extract, SD Alcohol 40, Sodium Myristyl Sulfate, Sodium Phytate, Sorbitan Tristearate, Tasmannia Lanceolata Fruit Extract, Titanium Dioxide, Vitis Vinifera (Grape) Seed oil, Zinc Oxide, Deionized water (Aqua), PEG-20 Stearate, Sodium Benzoate.	Calendula Officinalis Flower Extract, Camphor, Caprylyl Glycol, Cetearyl Alcohol, Cetyl Alcohol, Chlorophyllin-copper complex, Chlorphenesin, Citric Acid, Ethylhexylglycerin, Geranium Maculatum Oil, Glycerin, Helianthus Annuus (Sunflower) Seed Oil, Hydroxyethylcellulose, Isopropyl Myristate, Kaolin, Menthyl Lactate, Phenoxyethanol, Potassium Sorbate, Propolis Extract, SD Alcohol 40, Sodium Myristyl Sulfate, Sodium Phytate, Sorbitan Tristearate, Tasmannia Lanceolata Fruit Extract, Titanium Dioxide, Vitis Vinifera (Grape) Seed oil, Zinc Oxide, Deionized water (Aqua), PEG-20 Stearate, Sodium Benzoate.	Eliminates hyperemia and puffiness, strengthens blood vessels.	Gıperemııa men isinýdi ketiredi, qan tamyrlaryn nyǵaıtady.	Apply mask to face, leave 15-20 mins, rinse.	Maskany betke jaǵyńyz, 15-20 mınýtqa qaldyryńyz, shaıyńyz.	Restoring	Qalpyna keltirý
44	Christina Защитный дневной крем Nuance Protective	Water (Aqua); C12-15 Alkyl Benzoate; Diisopropyl Adipate; Glyceryl Stearate; Propanediol; Diethylamino Hydroxybenzoyl Hexyl Benzoate; Ethylhexyl Triazone; Cetyl Alcohol; Pentylene Glycol; PEG-100 Stearate; Bis-Ethylhexyloxyphenol Methoxyphenyl; Triazine; Acrylates/C12-22 Alkyl Methacrylate; Copolymer; Phenoxyethanol; Glycerin; Dimethicone; Phenyl Trimethicone; Xanthan Gum; Arginine; Caprylyl Glycol; Tocopheryl Acetate; Polymnia Sonchifolia Root Juice; Coco-Glucoside; Fragrance (Parfum); Sodium Phytate; Ethylhexylglycerin; Pseudoalteromonas Ferment Extract; Citric Acid; Disodium Lauryl Sulfosuccinate; Tetramethyl Acetyloctahydronaphthalenes; Sodium hyaluronate; Hexamethylindanopyran; Hexyl Cinnamal; Alanine; Linalyl Acetate; Limonene; Citronellol; Dimethyl Phenethyl Acetate; Benzyl Salicylate; Alpha-Isomethyl Ionone; Citrus Aurantium Peel Oil; Serine; Proline; Sodium Phosphate; Ferulic acid; Sodium Hydroxide; Pinene; Acetyl Tetrapeptide-2.	Препарат обеспечивает надежную защиту от УФ-излучения, окислительного стресса и загрязнений, увлажняет. Экстракт сока якона оказывает пребиотическое воздействие, сохраняя здоровую микрофлору кожи. Антиоксидантный пептидный комплекс нейтрализует свободные радикалы, предотвращая повреждение клеток. Гиалуроновая кислота удерживает влагу, возвращает упругость и эластичность кожи, а также укрепляет структуру коллагена.	Нанесите небольшое количество средства на очищенную кожу лица, шеи и зоны декольте похлопывающими движениями кончиками пальцев, внедрите до полного впитывания.	Защита от солнца, увлажнение	5	1	3	34219	\N	/static/cosmetics/Christina Nuance Protective Day Wear.webp	30	Christina Nuance Protective Day Wear	Christina Nuance Protective Kúndizgi Kremi	Water (Aqua); C12-15 Alkyl Benzoate; Diisopropyl Adipate; Glyceryl Stearate; Propanediol; Diethylamino Hydroxybenzoyl Hexyl Benzoate; Ethylhexyl Triazone; Cetyl Alcohol; Pentylene Glycol; PEG-100 Stearate; Bis-Ethylhexyloxyphenol Methoxyphenyl; Triazine; Acrylates/C12-22 Alkyl Methacrylate; Copolymer; Phenoxyethanol; Glycerin; Dimethicone; Phenyl Trimethicone; Xanthan Gum; Arginine; Caprylyl Glycol; Tocopheryl Acetate; Polymnia Sonchifolia Root Juice; Coco-Glucoside; Fragrance (Parfum); Sodium Phytate; Ethylhexylglycerin; Pseudoalteromonas Ferment Extract; Citric Acid; Disodium Lauryl Sulfosuccinate; Tetramethyl Acetyloctahydronaphthalenes; Sodium hyaluronate; Hexamethylindanopyran; Hexyl Cinnamal; Alanine; Linalyl Acetate; Limonene; Citronellol; Dimethyl Phenethyl Acetate; Benzyl Salicylate; Alpha-Isomethyl Ionone; Citrus Aurantium Peel Oil; Serine; Proline; Sodium Phosphate; Ferulic acid; Sodium Hydroxide; Pinene; Acetyl Tetrapeptide-2.	Water (Aqua); C12-15 Alkyl Benzoate; Diisopropyl Adipate; Glyceryl Stearate; Propanediol; Diethylamino Hydroxybenzoyl Hexyl Benzoate; Ethylhexyl Triazone; Cetyl Alcohol; Pentylene Glycol; PEG-100 Stearate; Bis-Ethylhexyloxyphenol Methoxyphenyl; Triazine; Acrylates/C12-22 Alkyl Methacrylate; Copolymer; Phenoxyethanol; Glycerin; Dimethicone; Phenyl Trimethicone; Xanthan Gum; Arginine; Caprylyl Glycol; Tocopheryl Acetate; Polymnia Sonchifolia Root Juice; Coco-Glucoside; Fragrance (Parfum); Sodium Phytate; Ethylhexylglycerin; Pseudoalteromonas Ferment Extract; Citric Acid; Disodium Lauryl Sulfosuccinate; Tetramethyl Acetyloctahydronaphthalenes; Sodium hyaluronate; Hexamethylindanopyran; Hexyl Cinnamal; Alanine; Linalyl Acetate; Limonene; Citronellol; Dimethyl Phenethyl Acetate; Benzyl Salicylate; Alpha-Isomethyl Ionone; Citrus Aurantium Peel Oil; Serine; Proline; Sodium Phosphate; Ferulic acid; Sodium Hydroxide; Pinene; Acetyl Tetrapeptide-2.	Protects against UV, oxidative stress, moisturizes. Contains prebiotics.	Kún sáýlesinen, totyǵý stresinen qorǵaıdy, ylǵaldandyrady. Prebıotıkter bar.	Apply to face and neck, tap until absorbed.	Bet pen moıynǵa jaǵyńyz, sińgenge deıin qaqqylańyz.	Sun protection, moisturizing	Kúnnen qorǵaý, ylǵaldandyrý
45	Christina Омолаживающая сыворотка для лица	Caprylic/Capric Triglyceride, Hydrogenated Polyisobutene, Prunus Amygdalus Dulcis (Sweet Almond) Oil, Squalane,Pentylene Glycol Ascorbyl Tetraisopalmitate, Vitis Vinifera (Grape) Seed Oil, Dimethyl Isosorbide, Phenoxyethanol, Tocopheryl Acetate, Caprylyl Glycol, Hydroxypinacolone Retinoate, Ethylhexylglycerin, Sorbitan Trioleate, Helichrysum Italicum Flower/Leaf/Stem Oil, Apium Graveolens (Celery) Root/Seed Extract, Linum Usitatissimum(Linseed) Seed Extract.	Благодаря богатому составу средство восстанавливает эластичность и тонус, уменьшает морщины и проявления гиперпигментации. Экстракт бессмертника (иммортели) делает кожу более гладкой и упругой. Гидроксипинаколона ретиноат, не вызывая раздражения, активирует синтез коллагена и эластина, стимулирует пролиферацию кератиноцитов, регулирует секрецию кожного сала. Аскорбилтетраизопальмитат способствует выравниванию тона и сужению пор, оказывает антиоксидантное воздействие. Масла в составе поддерживают защитный барьер, увлажняют и снимают воспаление.	Нанесите несколько капель препарата на кожу лица, аккуратно внедрите массажными движениями до полного впитывания.	Против признаков старения, против пигментных пятен, выравнивание тона, для сужения пор	4	4	3	44097	35	/static/cosmetics/Christina Nuance Absolute Immortelle.webp	30	Christina Nuance Absolute Immortelle	Christina Nuance Absolute Immortelle Sarysýy	Caprylic/Capric Triglyceride, Hydrogenated Polyisobutene, Prunus Amygdalus Dulcis (Sweet Almond) Oil, Squalane,Pentylene Glycol Ascorbyl Tetraisopalmitate, Vitis Vinifera (Grape) Seed Oil, Dimethyl Isosorbide, Phenoxyethanol, Tocopheryl Acetate, Caprylyl Glycol, Hydroxypinacolone Retinoate, Ethylhexylglycerin, Sorbitan Trioleate, Helichrysum Italicum Flower/Leaf/Stem Oil, Apium Graveolens (Celery) Root/Seed Extract, Linum Usitatissimum(Linseed) Seed Extract.	Caprylic/Capric Triglyceride, Hydrogenated Polyisobutene, Prunus Amygdalus Dulcis (Sweet Almond) Oil, Squalane,Pentylene Glycol Ascorbyl Tetraisopalmitate, Vitis Vinifera (Grape) Seed Oil, Dimethyl Isosorbide, Phenoxyethanol, Tocopheryl Acetate, Caprylyl Glycol, Hydroxypinacolone Retinoate, Ethylhexylglycerin, Sorbitan Trioleate, Helichrysum Italicum Flower/Leaf/Stem Oil, Apium Graveolens (Celery) Root/Seed Extract, Linum Usitatissimum(Linseed) Seed Extract.	Anti-aging serum restores elasticity, reduces wrinkles and pigmentation.	Qartaıýǵa qarsy sarysý serpimdilikti qalpyna keltiredi, ájimder men pıgmentatsııany azaıtady.	Apply a few drops, massage until absorbed.	Birneshe tamshysyn jaǵyp, sińgenge deıin massajdańyz.	Anti-aging, anti-pigmentation, evening skin tone, pore tightening	Qartaıýǵa qarsy, pıgmentatsııaǵa qarsy, teriniń túsin tegisetý, tesikterdi taryltý
49	ROUND LAB Увлажняющий тонер с берёзовым соком	Water, Glycerin, Propanediol, Glycereth-26, Pentylene Glycol, Betula Platyphylla Japonica Juice, 1,2-Hexanediol, Chondrus Crispus Extract, Saccharum Officinarum (Sugarcane) Extract, Sodium Hyaluronate, Hyaluronic Acid, Panthenol, Tromethamine, Dipotassium Glycyrrhizate, Glyceryl Caprylate, Glyceryl Glucoside, Butylene Glycol, Ascorbic Acid, Carbomer, Xanthan Gum, Disodium EDTA.	Насыщенный тонер для лица увлажняет и убирает сухость. Березовый сок, богатый аминокислотами и минералами, делает кожу напитанной. Гиалуроновая кислота насыщает достаточным количеством влаги, чтобы кожа оставалась увлажненной в течение всего дня. Подходит для сухой, чувствительной и обезвоженной жирной кожи.	После очищения лица нанесите тонер ладонями на сухое лицо и распределите легкими похлопывающими движениями.	Увлажнение	2	29	10	9591	\N	/static/cosmetics/Round Lab Birch juice moisturizing toner.webp	150	Round Lab Birch Juice Moisturizing Toner	Round Lab Birch Juice Ylǵaldandyrǵysh Toneri	Water, Glycerin, Propanediol, Glycereth-26, Pentylene Glycol, Betula Platyphylla Japonica Juice, 1,2-Hexanediol, Chondrus Crispus Extract, Saccharum Officinarum (Sugarcane) Extract, Sodium Hyaluronate, Hyaluronic Acid, Panthenol, Tromethamine, Dipotassium Glycyrrhizate, Glyceryl Caprylate, Glyceryl Glucoside, Butylene Glycol, Ascorbic Acid, Carbomer, Xanthan Gum, Disodium EDTA.	Water, Glycerin, Propanediol, Glycereth-26, Pentylene Glycol, Betula Platyphylla Japonica Juice, 1,2-Hexanediol, Chondrus Crispus Extract, Saccharum Officinarum (Sugarcane) Extract, Sodium Hyaluronate, Hyaluronic Acid, Panthenol, Tromethamine, Dipotassium Glycyrrhizate, Glyceryl Caprylate, Glyceryl Glucoside, Butylene Glycol, Ascorbic Acid, Carbomer, Xanthan Gum, Disodium EDTA.	Rich toner hydrates and removes dryness. Birch juice nourishes skin.	Qanyqqan toner ylǵaldandyrady jáne qurǵaqtyqty ketiredi. Qalyńqı shyryny terini qorektendiredi.	Apply to dry face with palms after cleansing.	Tazartýdan keıin qurǵaq betke alaqanmen jaǵyńyz.	Moisturizing	Ylǵaldandyrý
79	OKOLO Эссенция для лица Power Radiance Essence	Aqua (water), glycerin, pentylene glycol, hydroxyacetophenone, 1,2-hexanediol, caprylyl glycol, xanthan gum, hibiscus sabdariffa flower extract, arginine, malachite extract, maris aqua (sea water), sodium citrate, propanediol, dunaliella salina extract, porphyridium cruentum extract.	Супер-увлажняющая эссенция нежно отшелушивает кожу день за днем для свежей, сияющей кожи. Сильнодействующий Marina Complex вместе с кислотами цветов гибискуса мягко убирают с поверхности кожи старые клетки и стимулируют естественную выработку коллагена. При ежедневном применении вы увидите как мелкие морщинки разглаживаются, а кожа становится более гладкой, мягкой и яркой.	Раз в день нанесите эссенцию на очищенную кожу лица перед увлажняющим кремом. Нежно распределите несколько капель похлопывающими движениями подушечек пальцев или с помощью ватного диска. Перед выходом на улицу используйте солнцезащитное средство. Чувствительная и реактивная кожа? Начните с небольшого количества эссенции 2-3 раза в неделю. Не используйте, если кожа раздражена или повреждена.	Очищение	8	5	8	10500	\N	/static/cosmetics/OKOLO Power Radiance Essence.webp	30	OKOLO Power Radiance Essence	OKOLO Power Radiance Essentsııasy	Aqua (water), glycerin, pentylene glycol, hydroxyacetophenone, 1,2-hexanediol, caprylyl glycol, xanthan gum, hibiscus sabdariffa flower extract, arginine, malachite extract, maris aqua (sea water), sodium citrate, propanediol, dunaliella salina extract, porphyridium cruentum extract.	Aqua (water), glycerin, pentylene glycol, hydroxyacetophenone, 1,2-hexanediol, caprylyl glycol, xanthan gum, hibiscus sabdariffa flower extract, arginine, malachite extract, maris aqua (sea water), sodium citrate, propanediol, dunaliella salina extract, porphyridium cruentum extract.	Super-moisturizing essence gently exfoliates for fresh, radiant skin.	Sýper-ylǵaldandyrǵysh essentsııa terini jańa, jarqyraǵan kúıge keltirý úshin názik qabirshaqtandyrady.	Apply once daily to cleansed skin before moisturizer.	Kúnine bir ret ylǵaldandyrǵysh kremnen buryn tazartylǵan terige jaǵyńyz.	Cleansing	Tazartý
80	OKOLO Крем-концентрат Specialist Firming Concentrate	Vaccinium macrocarpon fruit water/vaccinium macrocarpon (cranberry) fruit water, propanediol, aqua/water, pentylene glycol, glycerin, isomalt, pullulan, argania spinosa kernel oil, squalane, adansonia digitata seed oil, coco-caprylate/caprate, aloe barbadensis leaf juice, caprylic/capric triglyceride, hydrolyzed eruca sativa leaf, sodium gluconate, xanthan gum, sodium dehydroacetate, silica, parfum/fragrance, tocopherol, honokiol, sodium phytate, citric acid, alaria esculenta extract, sodium hyaluronate, hyaluronic acid, helianthus annuus seed oil/helianthus annuus (sunflower) seed oil, collagen amino acids, biosaccharide gum-1, leuconostoc/radish root ferment filtrate, sodium benzoate, sodium levulinate, potassium sorbate, glyceryl caprylate, sodium anisate, phytol, limonene, linalool, citral.	Коллаген содержится в нашей коже и отвечает за ее упругость. После 35 лет его выработка значительно снижается. Чтобы восполнить запас, самым очевидным решением кажется намазаться кремом с коллагеном. Но это поможет лишь увлажнить верхние слои. Чтобы стимулировать фибробласты – клетки дермы, которые синтезируют коллаген – нужны другие ингредиенты. Они входят в состав этого суперкоктейля. Морские водоросли, алоэ вера, клюквенная вода, аргана и баобаб не дают фибробластам лениться. И как многорукий Шива, поддерживают кожу со всех сторон: восстанавливают, успокаивают, увлажняют. И делают кожу такой гладкой и мягкой, что ее хочется все время трогать.	Нанесите несколько капель концентрата на чистую кожу лица перед увлажняющим кремом. Слегка помассируйте до полного впитывания. Или добавьте несколько капель в ваш крем, чтобы усилить его действие.	Против признаков старения	4	4	8	16758	35	/static/cosmetics/OKOLO Specialist Firming Concentrate.webp	30	OKOLO Specialist Firming Concentrate	OKOLO Specialist Firming Kontsentraty	Vaccinium macrocarpon fruit water/vaccinium macrocarpon (cranberry) fruit water, propanediol, aqua/water, pentylene glycol, glycerin, isomalt, pullulan, argania spinosa kernel oil, squalane, adansonia digitata seed oil, coco-caprylate/caprate, aloe barbadensis leaf juice, caprylic/capric triglyceride, hydrolyzed eruca sativa leaf, sodium gluconate, xanthan gum, sodium dehydroacetate, silica, parfum/fragrance, tocopherol, honokiol, sodium phytate, citric acid, alaria esculenta extract, sodium hyaluronate, hyaluronic acid, helianthus annuus seed oil/helianthus annuus (sunflower) seed oil, collagen amino acids, biosaccharide gum-1, leuconostoc/radish root ferment filtrate, sodium benzoate, sodium levulinate, potassium sorbate, glyceryl caprylate, sodium anisate, phytol, limonene, linalool, citral.	Vaccinium macrocarpon fruit water/vaccinium macrocarpon (cranberry) fruit water, propanediol, aqua/water, pentylene glycol, glycerin, isomalt, pullulan, argania spinosa kernel oil, squalane, adansonia digitata seed oil, coco-caprylate/caprate, aloe barbadensis leaf juice, caprylic/capric triglyceride, hydrolyzed eruca sativa leaf, sodium gluconate, xanthan gum, sodium dehydroacetate, silica, parfum/fragrance, tocopherol, honokiol, sodium phytate, citric acid, alaria esculenta extract, sodium hyaluronate, hyaluronic acid, helianthus annuus seed oil/helianthus annuus (sunflower) seed oil, collagen amino acids, biosaccharide gum-1, leuconostoc/radish root ferment filtrate, sodium benzoate, sodium levulinate, potassium sorbate, glyceryl caprylate, sodium anisate, phytol, limonene, linalool, citral.	Concentrate stimulates fibroblasts and supports skin elasticity. Restores, soothes, and moisturizes.	Kontsentrat fıbroblastardy yntalandyrady jáne teri serpimdiligini qoldaıdy. Qalpyna keltiredi, tynyshtandyrady jáne ylǵaldandyrady.	Apply a few drops to clean skin before moisturizer.	Ylǵaldandyrǵysh kremnen buryn taza terige birneshe tamshy jaǵyńyz.	Anti-aging	Qartaıýǵa qarsy
82	OKOLO Питательное масло для лица	Octyldodecanol, isopropyl palmitate, silica, parfum (fragrance), centaurea cyanus flower, caprylic/capric triglyceride, rosa damascena flower cera (rosa damascena flower wax), rosa centifolia flower cera (rosa centifolia flower wax), ci 60725 (violet 2).	Масло – это плотная текстура, жирный блеск и постоянное присутствие на лице липкой пленки? Значит, вы еще не пробовали наше масло мечты. Это любовь с первой капли.\nУход за кожей и ароматерапия встречаются в этой масляной сыворотке, созданной для радости глаз, кожи и носа.\nШелковистая текстура на основе эфирного воска розы мгновенно питает, смягчает, разглаживает кожу и окутывает ее теплым цветочным ароматом.\nЛепестки василька – мимолетное мгновение лета, запечатленное во флаконе.	Нанесите несколько капель на чистое, сухое лицо утром и/или вечером перед вашим любимым кремом.	Питание, лифтинг	4	6	8	9600	\N	/static/cosmetics/OKOLO Minimalist Dream Oil.webp	50	OKOLO Minimalist Dream Oil	OKOLO Minimalist Dream Maıy	Octyldodecanol, isopropyl palmitate, silica, parfum (fragrance), centaurea cyanus flower, caprylic/capric triglyceride, rosa damascena flower cera (rosa damascena flower wax), rosa centifolia flower cera (rosa centifolia flower wax), ci 60725 (violet 2).	Octyldodecanol, isopropyl palmitate, silica, parfum (fragrance), centaurea cyanus flower, caprylic/capric triglyceride, rosa damascena flower cera (rosa damascena flower wax), rosa centifolia flower cera (rosa centifolia flower wax), ci 60725 (violet 2).	Silky oil nourishes, softens, and smooths skin.	Jibekti maı terini qorektendiredi, jumsartady jáne tegistep.	Apply a few drops to clean skin before cream.	Kremnen buryn taza terige birneshe tamshy jaǵyńyz.	Nourishing, lifting	Qorektendirý, lıftıng
83	OKOLO Матирующий флюид	Aqua (water), glycerin, 1,2-hexanediol, caprylic/capric triglyceride, cocos nucifera (coconut) oil, squalane, silica, lauroyl lysine, olive oil decyl esters, diglycerin, hydrogenated olive oil decyl esters, oryza sativa (rice) bran extract, alpha-glucan oligosaccharide, glyceryl stearate citrate, hydrogenated lecithin, erythritol, sorbitol, xanthan gum, beta-sitosterol, xylitol, ceramide ng, glycine soja (soybean) seed extract, c18-22 hydroxyalkyl hydroxypropyl guar, behenyl alcohol, caprylyl glycol, xylose, hydroxystearic acid, urea, ethylhexylglycerin, sclerotium gum, trehalose, lecithin, tocopherol, saccharide hydrolysate, pullulan, squalene, phytosphingosine, alanine, glycine, magnesium aspartate, lactic acid, methyl palmitate, helianthus annuus (sunflower) seed oil, creatine, cirsium eriophorum callus extract, rubus idaeus (raspberry) leaf extract.	Увлажнение и поддержание баланса микробиома – важный этап ухода за кожей, склонной к жирности и высыпаниям.\nЛегкая и быстро впитывающаяся текстура флюида Biome Matte Hydrator не оставляет липкости или нежелательного жирного блеска, а активные ингредиенты направлены на глубокое увлажнение и укрепление барьерных функций.\nБлагодаря нежной и невесомой консистенции потребуется всего немного крема — он легко распределяется по коже, обеспечивая максимальное увлажнение без эффекта маски.\n\nОсновные активы:\n• Фитосфингозин — один из важнейших защитных элементов кожного барьера, обладающий восстанавливающими, успокаивающими и противомикробными свойствами.\n• Церамид NG — естественным образом присутствуют в верхнем слое кожи, укрепляя ее клеточные структуры и удерживая влагу.\n• Комплекс Vita Artic — инновационный пребиотик для баланса микробиоты кожи. Стимулирует рост полезной микрофлоры, укрепляя защитный барьер и увлажняя кожу, предотвращает размножение вредных бактерий, не нарушая микробиом.\n• BioEcolia — пребиотический компонент для поддержания и восстановления здорового микробиома кожи.\n• Комплекс VitaLight на основе экстракта чертополоха — выравнивает тон кожи, регулирует уровень себума и оказывает противовоспалительное действие.\n• Органическое кокосовое масло — глубоко проникает в кожу, устраняя сухость и восстанавливая гидролипидный баланс.\n\nПолезно знать:\n– Легкая текстура без эффекта липкости\n– 94% натуральных ингредиентов\n– Не тестируется на животных\n– Без GMO\n– Без парабенов\n– Без силиконов\n– Без PEG\n\nПродукт доступен в формате сменного блока — внутри стеклянной основы рефил, который можно менять без необходимости приобретения новой упаковки.	Наносите утром и / или вечером на очищенную кожу лица и шеи. Аккуратно массируйте кончиками пальцев до полного впитывания.	Увлажнение, питание	3	15	8	15300	\N	/static/cosmetics/OKOLO Biome Matte Hydrator.webp	30	OKOLO Biome Matte Hydrator	OKOLO Biome Matte Gıdratory	Aqua (water), glycerin, 1,2-hexanediol, caprylic/capric triglyceride, cocos nucifera (coconut) oil, squalane, silica, lauroyl lysine, olive oil decyl esters, diglycerin, hydrogenated olive oil decyl esters, oryza sativa (rice) bran extract, alpha-glucan oligosaccharide, glyceryl stearate citrate, hydrogenated lecithin, erythritol, sorbitol, xanthan gum, beta-sitosterol, xylitol, ceramide ng, glycine soja (soybean) seed extract, c18-22 hydroxyalkyl hydroxypropyl guar, behenyl alcohol, caprylyl glycol, xylose, hydroxystearic acid, urea, ethylhexylglycerin, sclerotium gum, trehalose, lecithin, tocopherol, saccharide hydrolysate, pullulan, squalene, phytosphingosine, alanine, glycine, magnesium aspartate, lactic acid, methyl palmitate, helianthus annuus (sunflower) seed oil, creatine, cirsium eriophorum callus extract, rubus idaeus (raspberry) leaf extract.	Aqua (water), glycerin, 1,2-hexanediol, caprylic/capric triglyceride, cocos nucifera (coconut) oil, squalane, silica, lauroyl lysine, olive oil decyl esters, diglycerin, hydrogenated olive oil decyl esters, oryza sativa (rice) bran extract, alpha-glucan oligosaccharide, glyceryl stearate citrate, hydrogenated lecithin, erythritol, sorbitol, xanthan gum, beta-sitosterol, xylitol, ceramide ng, glycine soja (soybean) seed extract, c18-22 hydroxyalkyl hydroxypropyl guar, behenyl alcohol, caprylyl glycol, xylose, hydroxystearic acid, urea, ethylhexylglycerin, sclerotium gum, trehalose, lecithin, tocopherol, saccharide hydrolysate, pullulan, squalene, phytosphingosine, alanine, glycine, magnesium aspartate, lactic acid, methyl palmitate, helianthus annuus (sunflower) seed oil, creatine, cirsium eriophorum callus extract, rubus idaeus (raspberry) leaf extract.	Light fluid hydrates and maintains microbiome balance without stickiness.	Jeńil flıýıd mıkrobıom tepe-teńdigin saqtaıdy jáne jabysqaqtyqsyz ylǵaldandyrady.	Apply morning and/or evening to cleansed skin.	Tańerteń jáne/nemese keshke tazartylǵan terige jaǵyńyz.	Moisturizing, nourishing	Ylǵaldandyrý, qorektendirý
85	OKOLO Защитный мист для лица	Aqua (water), glycerin, pentylene glycol, rosa damascena flower extract, 1,2-hexanediol, polysorbate 20, parfum (fragrance), citric acid, sodium phytate, carnosine, sodium benzoate, potassium sorbate, geraniol, citronellol.	Если много работать за компьютером или смартфоном, есть все шансы заработать «экранное лицо»: уставшее, с тусклым цветом, ранними морщинами и пигментацией.\nПроблема – синий свет. Решение – защитный экран в виде спрея с антиоксидантами.\nСамый главный ингредиент в этом спрее – мощный антиоксидант Dragosine Plus. Он не только борется с признаками старения, но и содержит оранжевый пигмент (совершенно невидимый на коже), который нейтрализует синий свет мониторов.\nЕсли вы проводите в офисе весь день, а во время перерывов расслабляетесь в соцсетях, держите этот флакон под рукой.	Наносите в качестве последнего шага по уходу за кожей лица и/или после завершения макияжа. Также используйте каждый раз, когда кожа нуждается в увлажнении и защите.	Увлажнение, против признаков старения, против тусклости кожи	8	9	8	4950	35	/static/cosmetics/OKOLO Environmental Shield mist.webp	30	OKOLO Environmental Shield Mist	OKOLO Environmental Shield Spreıi	Aqua (water), glycerin, pentylene glycol, rosa damascena flower extract, 1,2-hexanediol, polysorbate 20, parfum (fragrance), citric acid, sodium phytate, carnosine, sodium benzoate, potassium sorbate, geraniol, citronellol.	Aqua (water), glycerin, pentylene glycol, rosa damascena flower extract, 1,2-hexanediol, polysorbate 20, parfum (fragrance), citric acid, sodium phytate, carnosine, sodium benzoate, potassium sorbate, geraniol, citronellol.	Protective mist with antioxidants fights blue light effects.	Antıoksıdanttary bar qorǵanys spreıi kók sáýleniń áserimen kúresedi.	Apply as last step of care or to refresh skin.	Kútimniń sońǵy qadamy retinde nemese terini sergitý úshin qoldanyńyz.	Moisturizing, anti-aging, anti-dullness	Ylǵaldandyrý, qartaıýǵa qarsy, kúńgirt terige qarsy
86	OKOLO Пилинг-пудра для умывания	Kaolin, zeolite, alcohol denat., parfum (fragrance), papain, benzyl alcohol.	Иногда кожа лица может становиться неровной, жесткой, местами жирной, а цвет лица тусклым — это значит, что пришло время для эксфолиации. Пудра с физическими частичками глины и зеолита глубоко очищает и разглаживает кожу. Зеленая глина впитывает загрязнения, а энзимы папайи и вулканический зеолит работают вместе для двойной эксфолиации.	Положите на ладонь чайную ложку пудры, добавьте немного воды. Получившуюся массу распределите по всему лицу.Слегка помассируйте 1-2 минуты. Смойте. Используйте 2-3 раза в неделю.	Очищение, пилинг, осветление, разглаживание, против тусклости кожи	1	10	8	6250	\N	/static/cosmetics/OKOLO papaya peel powder.webp	100	OKOLO Papaya Peel Powder	OKOLO Papaııa Piling-Pudrasy	Kaolin, zeolite, alcohol denat., parfum (fragrance), papain, benzyl alcohol.	Kaolin, zeolite, alcohol denat., parfum (fragrance), papain, benzyl alcohol.	Cleansing powder with clay and enzymes exfoliates and smooths skin.	Saz jáne enzımderi bar tazartqysh pýdra terini qabirshaqtandyrady jáne tegistep.	Mix with water, massage onto face 1-2 mins, rinse.	Sýmen aralastyryp, betke 1-2 mınýt massajdańyz, shaıyńyz.	Cleansing, peeling, brightening, smoothing, anti-dullness	Tazartý, pılıng, aǵartý, tegisteý, kúńgirt terige qarsy
87	OKOLO Очищающая пенка для лица Reishi Bubble Wash	Aqua (water), decyl glucoside, glycerin, polysorbate 20, lactic acid, parfum (fragrance), butylene glycol, benzotriazolyl dodecyl p-cresol, polyquaternium-10, tetrasodium glutamate diacetate, ganoderma lucidum (mushroom) extract, coix lacryma-jobi ma-yuen seed extract, psoralea corylifolia fruit extract, sodium acetate, sodium chloride, isopropyl alcohol, phenoxyethanol, sodium benzoate, linalool, geraniol.	Для нормальной и комбинированной кожи важно подобрать мягкое очищение, которое удаляет поверхностные загрязнения и излишки себума, но не пересушивает кожу и не нарушает гидро-липидный барьер. Воздушная текстура пенки для лица Reishi Bubble Wash деликатно очищает кожу, обеспечивая легкое отшелушивания за счет молочной кислоты.\n\nА натуральные экстракты оказывают противовоспалительный эффект, так как обладают антиоксидантным и успокаивающим эффектом. Пенка подходит в качестве самостоятельного этапа очищения, однако при наличии макияжа рекомендуется предварительно использовать средство для демакияжа.\n\nОсновные активы:\n• Экстракт рейши («гриб бессмертия») — обладает антиоксидантными и противовоспалительными свойствами, защищая кожу от внешних воздействий и способствуя восстановлению клеток.\n• Экстракт адлая (бусенник обыкновенный) — тропическое травянистое растение из Азии, богатое питательными веществами в сочетании с аминокислотами и витаминами B1, B12 и E. Способствует выравниванию поверхности кожи, улучшению ее внешнего вида и мягкому отшелушиванию.\n• Бакучиол (псоралея лещинолистная) — растительная альтернатива ретинола (витамина А).\nСтимулирует клеточное обновление, а также помогает увеличить естественную выработку коллагена, смягчая видимость первых признаков старения без рисков и раздражения, которые обычно связывают с синтетическим ретинолом.\n\nПолезно знать:\n- Деликатное очищение с антиоксидантами\n- 94% натуральных ингредиентов\n- Подходит веганам\n- Не тестируется на животных\n- Без GMO\n- Без спирта\n- Без парабенов\n- Без силиконов	Утром и/или вечером нанесите небольшое кол-во пенки на ладонь (двух нажатий будет достаточно) и массажными восходящими движениями распределите по всему лицу и шее. Смойте водой.	Очищение, восстановление	1	7	8	4950	\N	/static/cosmetics/OKOLO Reishi Bubble Wash.webp	250	OKOLO Reishi Bubble Wash	OKOLO Reishi Bubble Jýyný Geli	Aqua (water), decyl glucoside, glycerin, polysorbate 20, lactic acid, parfum (fragrance), butylene glycol, benzotriazolyl dodecyl p-cresol, polyquaternium-10, tetrasodium glutamate diacetate, ganoderma lucidum (mushroom) extract, coix lacryma-jobi ma-yuen seed extract, psoralea corylifolia fruit extract, sodium acetate, sodium chloride, isopropyl alcohol, phenoxyethanol, sodium benzoate, linalool, geraniol.	Aqua (water), decyl glucoside, glycerin, polysorbate 20, lactic acid, parfum (fragrance), butylene glycol, benzotriazolyl dodecyl p-cresol, polyquaternium-10, tetrasodium glutamate diacetate, ganoderma lucidum (mushroom) extract, coix lacryma-jobi ma-yuen seed extract, psoralea corylifolia fruit extract, sodium acetate, sodium chloride, isopropyl alcohol, phenoxyethanol, sodium benzoate, linalool, geraniol.	Foam gently cleanses and exfoliates with lactic acid.	Kóbik sút qyshqylymen jumsaq tazartady jáne qabirshaqtandyrady.	Apply to face, massage, rinse.	Betke jaǵyńyz, massajdańyz, shaıyńyz.	Cleansing, restoring	Tazartý, qalpyna keltirý
88	ELEMIS Крем для лица Pro-Collagen	Aqua/Water/Eau, Octocrylene, Carthamus Tinctorius (Safflower) Oleosomes, Ethylhexyl Salicylate, Homosalate, Butyl Methoxydibenzoylmethane, Glycerin, Propylheptyl Caprylate, Coco-Caprylate/Caprate, Undecane, Triheptanoin, Sodium Stearoyl Glutamate, Hydroxyacetophenone, Tridecane, Hydrolyzed Jojoba Esters, C9-12 Alkane, Dilinoleic Acid/Butanediol Copolymer, Cetearyl Alcohol, Xanthan Gum, 1,2-Hexanediol, Caprylyl Glycol, Cetyl Palmitate, Tocopherol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Sorbitan Palmitate, Gluconolactone, Sodium Citrate, Pentylene Glycol, Padina Pavonica Thallus Extract, Sodium Phytate, Sodium Benzoate, Sorbitan Oleate, Castor Oil/IPDI Copolymer, Citric Acid, Sodium Hydroxide, Collagen Amino Acids, Cyamopsis Tetragonoloba (Guar) Gum, Fructooligosaccharides, Phytic Acid, Leuconostoc/Radish Root Ferment Filtrate, Bioflavonoids, Glycoproteins.	Солнцезащитный легкий флюид с высоким фактором защиты SPF 50+ PA++++ обеспечивает длительную защиту от UVA и UVB-лучей, предотвращает преждевременное старение, появление морщин, пигментации и разрушение коллагена в клетках кожи.\n\nОбогащенная фирменной водорослью Elemis Падиной Павоникой, формула эффективно увлажняет кожу, оставляя цвет лица свежим и со здоровым сиянием.\n\nИнновационная формула насыщена активными компонентами из стволовых клеток литопса, которые повышают уровень увлажнения, способствуют выработке кожей витамина D, выравнивают тон и структуру кожи для поддержания увлажнения, восстановления тонуса и упругости кожи.\n\nПреимущества:\n- Защита от солнца широкого спектра действия.\n- Увлажнение и защита кожи.\n- Некомедогенен и подходит для людей, склонных к акне.\n- Легкий, нежирный, быстро впитывается .\n- Прекрасно наносится поверх увлажняющего крема, не скатываясь.\n- Увлажняет кожу, идеально подходит под макияж.\n- Не оставляет белого налета, прекрасно сочетается со всеми тонами кожи.	Используйте ежедневно перед выходом на солнце.Нанесите на лицо и шею после ЯЧ крема в качестве последнего слоя в вашем уходе за кожей. Эксперты рекомендуют наносить как минимум за 30 минут до выхода на солнце и повторно наносить не реже, чем каждые 2 часа при длительном нахождении на солнце.	Защита от солнца, против признаков старения, увлажнение, выравнивание тона, разглаживание, против пигментных пятен, укрепление, уплотнение	5	15	4	52429	\N	/static/cosmetics/ELEMIS Pro-Collagen.webp	100	ELEMIS Pro-Collagen Sunscreen	ELEMIS Pro-Collagen Kúnnen Qorǵaıtyn Kremi	Aqua/Water/Eau, Octocrylene, Carthamus Tinctorius (Safflower) Oleosomes, Ethylhexyl Salicylate, Homosalate, Butyl Methoxydibenzoylmethane, Glycerin, Propylheptyl Caprylate, Coco-Caprylate/Caprate, Undecane, Triheptanoin, Sodium Stearoyl Glutamate, Hydroxyacetophenone, Tridecane, Hydrolyzed Jojoba Esters, C9-12 Alkane, Dilinoleic Acid/Butanediol Copolymer, Cetearyl Alcohol, Xanthan Gum, 1,2-Hexanediol, Caprylyl Glycol, Cetyl Palmitate, Tocopherol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Sorbitan Palmitate, Gluconolactone, Sodium Citrate, Pentylene Glycol, Padina Pavonica Thallus Extract, Sodium Phytate, Sodium Benzoate, Sorbitan Oleate, Castor Oil/IPDI Copolymer, Citric Acid, Sodium Hydroxide, Collagen Amino Acids, Cyamopsis Tetragonoloba (Guar) Gum, Fructooligosaccharides, Phytic Acid, Leuconostoc/Radish Root Ferment Filtrate, Bioflavonoids, Glycoproteins.	Aqua/Water/Eau, Octocrylene, Carthamus Tinctorius (Safflower) Oleosomes, Ethylhexyl Salicylate, Homosalate, Butyl Methoxydibenzoylmethane, Glycerin, Propylheptyl Caprylate, Coco-Caprylate/Caprate, Undecane, Triheptanoin, Sodium Stearoyl Glutamate, Hydroxyacetophenone, Tridecane, Hydrolyzed Jojoba Esters, C9-12 Alkane, Dilinoleic Acid/Butanediol Copolymer, Cetearyl Alcohol, Xanthan Gum, 1,2-Hexanediol, Caprylyl Glycol, Cetyl Palmitate, Tocopherol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Sorbitan Palmitate, Gluconolactone, Sodium Citrate, Pentylene Glycol, Padina Pavonica Thallus Extract, Sodium Phytate, Sodium Benzoate, Sorbitan Oleate, Castor Oil/IPDI Copolymer, Citric Acid, Sodium Hydroxide, Collagen Amino Acids, Cyamopsis Tetragonoloba (Guar) Gum, Fructooligosaccharides, Phytic Acid, Leuconostoc/Radish Root Ferment Filtrate, Bioflavonoids, Glycoproteins.	SPF 50+ sunscreen protects against aging and hydrates.	SPF 50+ kúnnen qorǵaıtyn krem qartaıýdan qorǵaıdy jáne ylǵaldandyrady.	Apply generously before sun exposure, reapply often.	Kúnge shyǵardan buryn molynan jaǵyńyz, jıi qaıtalańyz.	Sun protection, anti-aging, moisturizing, evening skin tone, smoothing, anti-pigmentation, strengthening, tightening	Kúnnen qorǵaý, qartaıýǵa qarsy, ylǵaldandyrý, teriniń túsin tegisetý, tegisteý, pıgmentatsııaǵa qarsy, nyǵaıtý, tartý
90	ELEMIS Увлажняющая эссенция для лица	Aqua/Water/Eau, Glycerin, Polyacrylate Crosspolymer-6, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Sodium Benzoate, PEG-40 Hydrogenated Castor Oil, Trideceth-9, Potassium Sorbate, Disodium EDTA, Fragrance (Parfum), Lactobionic Acid, Maris Aqua/Sea Water/Eau De Mer, Tocopherol, Sodium Acetylated Hyaluronate, Helianthus Annuus (Sunflower) Seed Oil, Propylene Glycol, Polysorbate 60, Sorbitan Isostearate, Padina Pavonica Thallus Extract, Citric Acid, T-Butyl Alcohol, Limonene, Zinc Gluconate, Magnesium Aspartate, Acacia Decurrens Flower Extract, Chlorella Vulgaris Extract, Collagen Amino Acids, Rosa Centifolia Flower Extract, Linalool, Phenoxyethanol, Leuconostoc/Radish Root Ferment Filtrate, Citronellol, Geraniol, Sodium Hydroxide, Copper Gluconate.	Удвойте содержание влаги в вашей коже с помощью антивозрастной Увлажняющей эссенции для лица Морские водоросли Про-Коллаген. Глубоко увлажняющая формула обогащена смесью полезных свойств Падины Павоники и активного комплекса минералов, богатого магнием, медью и цинком. Мгновенное и интенсивное увлажнение до 24 часов! Восстанавливающая эссенция, созданная с использованием гиалуроновой кислоты нового поколения, уменьшает видимость тонких линий и морщин, придавая вашему лицу сияющий и обновленный вид. Быстро впитывающаяся формула обеспечивает идеальное увлажнение, смягчая и подготавливая кожу к следующим этапам ежедневного ухода. Добавление Увлажняющей эссенции для лица Морские водоросли Про-Коллаген от Elemis в вашу ежедневную бьюти-рутину – это лучший способ обеспечить максимальную эффективность последующих процедур. Этот шаг восполняет гидратацию и подготавливает липидный барьер кожи для лучшего поглощения активных веществ ваших любимых кремов и масел.\nВИДИМЫЕ РЕЗУЛЬТАТЫ:\n\n100% участников исследования согласились, что данный продукт придал ощущение глубокого и интенсивного увлажнения, а кожа стала выглядеть более гладкой и увлажненной.\n\n*93% участников исследования согласились, что продукт подготовил кожу к последующим этапам ухода, делая их более эффективными.\n\n*93% участников исследования отметили, что после использования эссенции их кожа приобрела сияние молодости.\n\n* Независимые исследования покупателей, использовавших продукт, 2020 г. Результаты получены на основании 33 человек, использовавших продукт в течение 4 недель.	\nИспользуйте увлажняющую эссенцию утром и вечером после очищения.\nШаг 1\n\nВстряхните бутылку 4-5 раз и нанесите эссенцию на ладони.\n\nШаг 2\n\nАккуратными похлопывающими движениями распределите средство по коже лица до полного впитывания. При попадании в глаза тщательно промыть.	Против признаков старения	3	5	4	59400	35	/static/cosmetics/ELEMIS pro-collagen marine moisture essence.webp	80	ELEMIS Pro-Collagen Marine Moisture Essence	ELEMIS Pro-Collagen Teńiz Ylǵaldandyrǵysh Essentsııasy	Aqua/Water/Eau, Glycerin, Polyacrylate Crosspolymer-6, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Sodium Benzoate, PEG-40 Hydrogenated Castor Oil, Trideceth-9, Potassium Sorbate, Disodium EDTA, Fragrance (Parfum), Lactobionic Acid, Maris Aqua/Sea Water/Eau De Mer, Tocopherol, Sodium Acetylated Hyaluronate, Helianthus Annuus (Sunflower) Seed Oil, Propylene Glycol, Polysorbate 60, Sorbitan Isostearate, Padina Pavonica Thallus Extract, Citric Acid, T-Butyl Alcohol, Limonene, Zinc Gluconate, Magnesium Aspartate, Acacia Decurrens Flower Extract, Chlorella Vulgaris Extract, Collagen Amino Acids, Rosa Centifolia Flower Extract, Linalool, Phenoxyethanol, Leuconostoc/Radish Root Ferment Filtrate, Citronellol, Geraniol, Sodium Hydroxide, Copper Gluconate.	Aqua/Water/Eau, Glycerin, Polyacrylate Crosspolymer-6, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Sodium Benzoate, PEG-40 Hydrogenated Castor Oil, Trideceth-9, Potassium Sorbate, Disodium EDTA, Fragrance (Parfum), Lactobionic Acid, Maris Aqua/Sea Water/Eau De Mer, Tocopherol, Sodium Acetylated Hyaluronate, Helianthus Annuus (Sunflower) Seed Oil, Propylene Glycol, Polysorbate 60, Sorbitan Isostearate, Padina Pavonica Thallus Extract, Citric Acid, T-Butyl Alcohol, Limonene, Zinc Gluconate, Magnesium Aspartate, Acacia Decurrens Flower Extract, Chlorella Vulgaris Extract, Collagen Amino Acids, Rosa Centifolia Flower Extract, Linalool, Phenoxyethanol, Leuconostoc/Radish Root Ferment Filtrate, Citronellol, Geraniol, Sodium Hydroxide, Copper Gluconate.	Deeply moisturizing anti-aging essence with sea minerals.	Teńiz mıneraldary bar tereń ylǵaldandyrǵysh qartaıýǵa qarsy essentsııa.	Apply to skin after cleansing morning and evening.	Tańerteń jáne keshke tazartýdan keıin terige jaǵyńyz.	Anti-aging	Qartaıýǵa qarsy
93	BEPLAIN Минеральный солнцезащитный крем	Water, Zinc Oxide, Isononyl Isononanoate, Butyloctyl Salicylate, Propanediol, Propylheptyl Caprylate, Disiloxane, Methyl Trimethicone, Caprylyl Methicone, Niacinamide, Polyglyceryl-3 Polydimethylsiloxyethyl Dimethicone, Silica, Mica, Disteardimonium Hectorite, Polyhydroxystearic Acid, Magnesium Sulfate, Polymethylsilsesquioxane, Triethoxycaprylylsilane, 1,2-Hexanediol, Boron Nitride, Polyglyceryl-2 Dipolyhydroxystearate, Lauryl Polyglyceryl-3 Polydimethylsiloxyethyl Dimethicone, Neopentyl Glycol Diethylhexanoate, Glyceryl Caprylate, Caprylyl Glycol, Glycerin, Dipropylene Glycol, Laminaria Japonica Extract, Eclipta Prostrata Leaf Extract, Ethylhexylglycerin, Octyldodecanol, Persea Gratissima (Avocado) Oil, Adenosine, Butylene Glycol, Sodium Hyaluronate, Fructooligosaccharides, Beta-Glucan, Hydrogenated Lecithin, Echium Plantagineum Seed Oil, Persea Gratissima (Avocado) Fruit Extract, Brassica Oleracea Capitata (Cabbage) Leaf Extract, Brassica Oleracea Acephala Leaf Extract, Tocopherol, Hydrolyzed Hyaluronic Acid, Helianthus Annuus (Sunflower) Seed Oil Unsaponifiables, Trimethylsiloxysilicate, Cardiospermum Halicacabum Flower/Leaf/Vine Extract, Polyurethane-15, Brassica Oleracea Italica (Broccoli) Extract.	Минеральный солнцезащитный крем с оксидом цинка успокаивает, контролирует выработку себума и предотвращает негативное воздействие UVA- и UVB-лучей благодаря SPF 50+ PA++++. Комплекс зеленых суперфудов, в который входят экстракты кабачка, брокколи и кейла, поддерживает гидролипидный баланс, наполняет влагой и смягчает. Оставляет на коже ощущение комфорта и гладкости. Подходит для чувствительной кожи. beplain — красота кожи с заботой о природе.	Нанесите достаточное количество крема на лицо за 15 минут до выхода на улицу. Используйте в конце привычного ухода за лицом. Наносите повторно каждые 2 часа, чтобы обновить защиту от солнца.	Защита от солнца, матирование	5	1	5	12999	\N	/static/cosmetics/BEPLAIN Sunmuse mineral sunscreen.webp	70	BEPLAIN Sunmuse Mineral Sunscreen	BEPLAIN Sunmuse Mıneraldy Kúnnen Qorǵaıtyn Kremi	Water, Zinc Oxide, Isononyl Isononanoate, Butyloctyl Salicylate, Propanediol, Propylheptyl Caprylate, Disiloxane, Methyl Trimethicone, Caprylyl Methicone, Niacinamide, Polyglyceryl-3 Polydimethylsiloxyethyl Dimethicone, Silica, Mica, Disteardimonium Hectorite, Polyhydroxystearic Acid, Magnesium Sulfate, Polymethylsilsesquioxane, Triethoxycaprylylsilane, 1,2-Hexanediol, Boron Nitride, Polyglyceryl-2 Dipolyhydroxystearate, Lauryl Polyglyceryl-3 Polydimethylsiloxyethyl Dimethicone, Neopentyl Glycol Diethylhexanoate, Glyceryl Caprylate, Caprylyl Glycol, Glycerin, Dipropylene Glycol, Laminaria Japonica Extract, Eclipta Prostrata Leaf Extract, Ethylhexylglycerin, Octyldodecanol, Persea Gratissima (Avocado) Oil, Adenosine, Butylene Glycol, Sodium Hyaluronate, Fructooligosaccharides, Beta-Glucan, Hydrogenated Lecithin, Echium Plantagineum Seed Oil, Persea Gratissima (Avocado) Fruit Extract, Brassica Oleracea Capitata (Cabbage) Leaf Extract, Brassica Oleracea Acephala Leaf Extract, Tocopherol, Hydrolyzed Hyaluronic Acid, Helianthus Annuus (Sunflower) Seed Oil Unsaponifiables, Trimethylsiloxysilicate, Cardiospermum Halicacabum Flower/Leaf/Vine Extract, Polyurethane-15, Brassica Oleracea Italica (Broccoli) Extract.	Water, Zinc Oxide, Isononyl Isononanoate, Butyloctyl Salicylate, Propanediol, Propylheptyl Caprylate, Disiloxane, Methyl Trimethicone, Caprylyl Methicone, Niacinamide, Polyglyceryl-3 Polydimethylsiloxyethyl Dimethicone, Silica, Mica, Disteardimonium Hectorite, Polyhydroxystearic Acid, Magnesium Sulfate, Polymethylsilsesquioxane, Triethoxycaprylylsilane, 1,2-Hexanediol, Boron Nitride, Polyglyceryl-2 Dipolyhydroxystearate, Lauryl Polyglyceryl-3 Polydimethylsiloxyethyl Dimethicone, Neopentyl Glycol Diethylhexanoate, Glyceryl Caprylate, Caprylyl Glycol, Glycerin, Dipropylene Glycol, Laminaria Japonica Extract, Eclipta Prostrata Leaf Extract, Ethylhexylglycerin, Octyldodecanol, Persea Gratissima (Avocado) Oil, Adenosine, Butylene Glycol, Sodium Hyaluronate, Fructooligosaccharides, Beta-Glucan, Hydrogenated Lecithin, Echium Plantagineum Seed Oil, Persea Gratissima (Avocado) Fruit Extract, Brassica Oleracea Capitata (Cabbage) Leaf Extract, Brassica Oleracea Acephala Leaf Extract, Tocopherol, Hydrolyzed Hyaluronic Acid, Helianthus Annuus (Sunflower) Seed Oil Unsaponifiables, Trimethylsiloxysilicate, Cardiospermum Halicacabum Flower/Leaf/Vine Extract, Polyurethane-15, Brassica Oleracea Italica (Broccoli) Extract.	Mineral sunscreen with zinc oxide soothes and controls sebum. SPF 50+ PA++++.	Tsınk oksıdi bar mıneraldy kúnnen qorǵaıtyn krem tynyshtandyrady jáne maıdy baqylaıdy. SPF 50+ PA++++.	Apply generously to face 15 minutes before going outside.	Dalaǵa shyǵardan 15 mınýt buryn betke molynan jaǵyńyz.	Sun protection, matting	Kúnnen qorǵaý, kúńgirttendirý
7	ARAVIA PROFESSIONAL Тонер	Aqua, Glycerin, Niacinamid, Inulin, Hydroxyethyl Urea, Phenoxyethanol, Panthenol, Alpha-Glucan Oligosaccharide, Ethylhexylglycerin, PEG-40 Hydrogenated Castor Oil, Parfum, Citric Acid , Hexyl Cinnamal	Средство разработано в соответствии с потребностями жирной, комбинированной и проблемной кожи с расширенными порами, склонной к появлению акне и комедонов. Эффективно удаляет остаточные загрязнения, растворяет себум, скопившийся в порах, предотвращая образование закрытых комедонов и развитие акне. Благодаря наличию ниацинамида и пантенола в составе, тоник регулирует работу сальных желез, улучшает кровообращение в тканях, осветляет и сужает расширенные поры, матирует и избавляет от жирного блеска.	Смочить тоником ватный диск, тонкую кисть или нетканую салфетку, обильно нанести на кожу. Далее следовать протоколу процедуры или дать тонику полностью впитаться	Против несовершенств, для сужения пор, матирование	2	29	1	3150	\N	/static/cosmetics/ARAVIA PROFESSIONAL Pore-Balance Toner.webp	150	ARAVIA PROFESSIONAL Pore-Balance Toner	ARAVIA PROFESSIONAL Pore-Balance Toneri	Aqua, Glycerin, Niacinamid, Inulin, Hydroxyethyl Urea, Phenoxyethanol, Panthenol, Alpha-Glucan Oligosaccharide, Ethylhexylglycerin, PEG-40 Hydrogenated Castor Oil, Parfum, Citric Acid , Hexyl Cinnamal	Aqua, Glycerin, Niacinamid, Inulin, Hydroxyethyl Urea, Phenoxyethanol, Panthenol, Alpha-Glucan Oligosaccharide, Ethylhexylglycerin, PEG-40 Hydrogenated Castor Oil, Parfum, Citric Acid , Hexyl Cinnamal	Designed for oily, combination, and problem skin with enlarged pores prone to acne and comedones. Effectively removes residual impurities, dissolves sebum accumulated in pores, preventing the formation of closed comedones and acne development. Thanks to niacinamide and panthenol, the toner regulates sebaceous glands, improves tissue blood circulation, brightens and tightens enlarged pores, mattifies, and removes greasy shine.	Aknemen jáne komedondarǵa beıim, keńeıgen tesikteri bar maıly, aralas jáne problemaly teriniń qajettilikterine sáıkes ázirlengen. Qaldyq lastanýlardy tıimdi ketiredi, tesikterde jınalǵan sebumdy eritip, jabyq komedondardyń paıda bolýyna jáne akne damýyna jol bermeıdi. Quramyndaǵy nıatsınamıd pen pantenoldyń arqasynda toner maı bezderiniń jumysyn retteıdi, tinderdegi qan aınalymyn jaqsartady, keńeıgen tesikterdi aǵartady jáne taryltady, kúńgirttendiredi jáne maıly jyltyrdan aryltsady.	Soak a cotton pad, thin brush, or non-woven tissue with toner, apply generously to the skin. Then follow the procedure protocol or let the toner absorb completely.	Tonermen maqta dıskisin, jińishke qylqalamdy nemese toqyma emes salfetkany dymqyldatyp, terige molynan jaǵyńyz. Ári qaraı protsedýra hattamasy boıynsha áreket etińiz nemese tonertiń tolyq sińýine múmkindik berińiz.	Against imperfections, pore tightening, matting	Kemsilikterge qarsy, tesikterdi taryltý, kúńgirttendirý
8	ARAVIA PROFESSIONAL Солнцезащитный крем Multi Protection	Aqua, Octocrylene, Homosalate, Dicaprylyl Carbonate, Butyl Methoxydibenzoylmethane, Ethylhexyl Salicylate, Methylene Bis-Benzotriazolyl Tetramethylbutylphenol, Dimethicone, Propylene Glycol, PEG-12 Dimethicone, Acrylates Copolymer, Phenoxyethanol, Sodium Potassium Aluminum Silicate, Betaine, Panthenol, Decyl Glucoside, Tocopheryl Acetate, Parfum, CI 77891, Silica, Ethylhexylglycerin, BHT, Sodium Hydroxide, Glucose, Sorbitol, Disodium EDTA, Sodium Glutamate, Urea, Xanthan Gum, Glycine, Hydrolized Wheat Protein, Lactic Acid, Sodium PCA.	Профессиональная формула легкого солнцезащитного крема для лица на основе комплекса активных компонентов и комбинации минеральных и химических фильтров разработана для полноценного ухода за всеми типами кожи в качестве завершающего шага интенсивных профессиональных процедур и для самостоятельного использования во время пребывания на солнце. Эффективная комбинация физических и химических фильтров обеспечивает высокую защиту широкого спектра действия от вредного воздействия солнечных лучей, провоцирующих повышенную пигментацию, фотостарение, снижения тургора и эластичности. Совместное действие д-пантенола, витамина Е, бетаина и увлажняющего комплекса на основе полисахаридов, протеинов сои и пшеницы способствует глубокому увлажнению, восстановлению и питанию кожи, повышая ее защитные и барьерные функции. Легкая текстура крема быстро впитывается не оставляя жирной пленки. Способствует равномерному загару. Увлажняющий комплекс на основе полисахаридов, протеинов сои и пшеницы-способствует глубокому увлажнению кожи, восстанавливает эластичность и повышает упругость, минимизирует трансэпидермальную потерю воды. Д-пантенол- усиливает регенерацию, восстанавливает водный баланс кожи, снимает покраснение и шелушение, способствует быстрому заживлению поврежденных тканей. Витамин Е-способствует устранению мимических морщин, выравнивает цвет лица, защищает от преждевременного старения кожи и негативного влияния окружающей среды. Бетаин-интенсивно увлажняет, обладает заживляющими и успокаивающими свойствами. Комплекс физических и химических фильтров обеспечивает высокий уровень защиты от UVA и UVB лучей.	Наносить на сухую чистую кожу лица, шеи, декольте за 15 минут до выхода на солнце ежедневно или в качестве завершающего шага в рамках профессиональной процедуры.	Защита кожи лица от солнца	5	1	1	5680	\N	/static/cosmetics/ARAVIA PROFESSIONAL Multi Protection Sun Cream.webp	50	ARAVIA PROFESSIONAL Multi Protection Sun Cream	ARAVIA PROFESSIONAL Multi Protection Kúnnen Qorǵaıtyn Kremi	Aqua, Octocrylene, Homosalate, Dicaprylyl Carbonate, Butyl Methoxydibenzoylmethane, Ethylhexyl Salicylate, Methylene Bis-Benzotriazolyl Tetramethylbutylphenol, Dimethicone, Propylene Glycol, PEG-12 Dimethicone, Acrylates Copolymer, Phenoxyethanol, Sodium Potassium Aluminum Silicate, Betaine, Panthenol, Decyl Glucoside, Tocopheryl Acetate, Parfum, CI 77891, Silica, Ethylhexylglycerin, BHT, Sodium Hydroxide, Glucose, Sorbitol, Disodium EDTA, Sodium Glutamate, Urea, Xanthan Gum, Glycine, Hydrolized Wheat Protein, Lactic Acid, Sodium PCA.	Aqua, Octocrylene, Homosalate, Dicaprylyl Carbonate, Butyl Methoxydibenzoylmethane, Ethylhexyl Salicylate, Methylene Bis-Benzotriazolyl Tetramethylbutylphenol, Dimethicone, Propylene Glycol, PEG-12 Dimethicone, Acrylates Copolymer, Phenoxyethanol, Sodium Potassium Aluminum Silicate, Betaine, Panthenol, Decyl Glucoside, Tocopheryl Acetate, Parfum, CI 77891, Silica, Ethylhexylglycerin, BHT, Sodium Hydroxide, Glucose, Sorbitol, Disodium EDTA, Sodium Glutamate, Urea, Xanthan Gum, Glycine, Hydrolized Wheat Protein, Lactic Acid, Sodium PCA.	Professional lightweight sunscreen formula for all skin types. Provides high broad-spectrum protection against UVA/UVB rays. Enriched with D-panthenol, Vitamin E, betaine, and a moisturizing complex to deeply hydrate and restore skin.	Barlyq teri túrlerine arnalǵan kásibı jeńil kúnnen qorǵaıtyn krem formulas. UVA/UVB sáýlelerinen keń aýqymdy joǵary qorǵanysty qamtamasyz etedi. Terini tereń ylǵaldandyrý jáne qalpyna keltirý úshin D-pantenol, E dárýmeni, betaın jáne ylǵaldandyrǵysh keshenmen baıytqan.	Apply to dry clean skin of the face, neck, and décolleté 15 minutes before sun exposure daily or as the final step in a professional procedure.	Kúnge shyǵardan 15 mınýt buryn bet, moıyn, dekolte aımaǵynyń qurǵaq taza terisine kún saıyn nemese kásibı protsedýranyń sońǵy qadamy retinde jaǵyńyz.	Sun protection	Kúnnen qorǵaý
12	Beauty of Joseon Восстанавливающая крем-сыворотка для глаз Женьшень + Ретиналь	Water, Panax Ginseng Root Extract, Glycerin, Dipropylene Glycol, Caprylic/Capric Triglyceride, 1,2-Hexanediol, Pentaerythrityl Tetraethylhexanoate, Niacinamide, Butylene Glycol Dicaprylate/Dicaprate, Cetearyl Alcohol, Sorbitan Olivate, Cetearyl Olivate, Butylene Glycol, Hydrogenated Lecithin, Tromethamine, Carbomer, Glyceryl Stearate, Macadamia Ternifolia Seed Oil, Adenosine, Theobroma Cacao (Cocoa) Extract, Dextrin, Cholesterol, Polyglyceryl-10 Oleate, Retinal, Brassica Campestris (Rapeseed) Sterols, Phytosteryl/Behenyl/Octyldodecyl Lauroyl Glutamate, Silica, Sodium Hyaluronate, Tocopherol, Aluminum/Magnesium Hydroxide Stearate, Potassium Cetyl Phosphate, Pentaerythrityl Tetra-Di-T-Butyl Hydroxyhydrocinnamate, Ceramide NP, Palmitoyltripeptide-5, Disodium EDTA, Ethylhexylglycerin.	Пример гармоничного сочетания компонентов, применяемых для ухода за кожей со времен династии Чосон, и современных ингредиентов – сыворотка для нежной кожи вокруг глаз, которая содержит ретиналь и экстракт женьшеня. Этот продукт помогает уменьшить видимость морщин, повысить гладкость и эластичность кожи. Экстракт женьшеня, веками используемый корейскими женщинами для поддержания молодости и красоты, глубоко увлажняет кожу. Ретиналь (производное витамина A) действует быстрее, чем ретинол, и работает против морщин. Сбалансированная мягкая формула дарит коже в чувствительной зоне вокруг глаз деликатный уход и оказывает антивозрастное действие. Подходит для всех типов кожи.	Аккуратно нанесите сыворотку на кожу вокруг глаз. Осторожно постучите подушечкой пальца по коже, чтобы продукт быстрее впитался.	Против признаков старения, увлажнение, питание, от отечности, от темных кругов	6	4	2	7281	35	/static/cosmetics/Beauty of Joseon Revive Eye Serum Ginseng+Retinal.webp	20	Beauty of Joseon Revive Eye Serum Ginseng+Retinal	Beauty of Joseon Ginseng+Retinal Kózge Arnalǵan Qalpyna Keltirýshi Krem-Sarysý	Water, Panax Ginseng Root Extract, Glycerin, Dipropylene Glycol, Caprylic/Capric Triglyceride, 1,2-Hexanediol, Pentaerythrityl Tetraethylhexanoate, Niacinamide, Butylene Glycol Dicaprylate/Dicaprate, Cetearyl Alcohol, Sorbitan Olivate, Cetearyl Olivate, Butylene Glycol, Hydrogenated Lecithin, Tromethamine, Carbomer, Glyceryl Stearate, Macadamia Ternifolia Seed Oil, Adenosine, Theobroma Cacao (Cocoa) Extract, Dextrin, Cholesterol, Polyglyceryl-10 Oleate, Retinal, Brassica Campestris (Rapeseed) Sterols, Phytosteryl/Behenyl/Octyldodecyl Lauroyl Glutamate, Silica, Sodium Hyaluronate, Tocopherol, Aluminum/Magnesium Hydroxide Stearate, Potassium Cetyl Phosphate, Pentaerythrityl Tetra-Di-T-Butyl Hydroxyhydrocinnamate, Ceramide NP, Palmitoyltripeptide-5, Disodium EDTA, Ethylhexylglycerin.	Water, Panax Ginseng Root Extract, Glycerin, Dipropylene Glycol, Caprylic/Capric Triglyceride, 1,2-Hexanediol, Pentaerythrityl Tetraethylhexanoate, Niacinamide, Butylene Glycol Dicaprylate/Dicaprate, Cetearyl Alcohol, Sorbitan Olivate, Cetearyl Olivate, Butylene Glycol, Hydrogenated Lecithin, Tromethamine, Carbomer, Glyceryl Stearate, Macadamia Ternifolia Seed Oil, Adenosine, Theobroma Cacao (Cocoa) Extract, Dextrin, Cholesterol, Polyglyceryl-10 Oleate, Retinal, Brassica Campestris (Rapeseed) Sterols, Phytosteryl/Behenyl/Octyldodecyl Lauroyl Glutamate, Silica, Sodium Hyaluronate, Tocopherol, Aluminum/Magnesium Hydroxide Stearate, Potassium Cetyl Phosphate, Pentaerythrityl Tetra-Di-T-Butyl Hydroxyhydrocinnamate, Ceramide NP, Palmitoyltripeptide-5, Disodium EDTA, Ethylhexylglycerin.	Eye serum with retinal and ginseng extract helps reduce wrinkles and improve elasticity. Suitable for all skin types.	Retınal jáne jenshen syǵyndysy bar kóz sarysýy ájimderdi azaıtýǵa jáne serpimdilikti jaqsartýǵa kómektesedi. Barlyq teri túrlerine jaramdy.	Gently apply serum to the skin around the eyes. Tap lightly with fingertips for faster absorption.	Sarysýdy kóz aınalasyna jaılaap jaǵyńyz. Tez sińýi úshin saýsaq ushymen jeńil qaqqylańyz.	Anti-aging, moisturizing, nourishing, anti-puffiness, dark circles	Qartaıýǵa qarsy, ylǵaldandyrý, qorektendirý, isinýge qarsy, qara sheńberlerge qarsy
13	Beauty of Joseon Отшелушивающий гель с цветком абрикоса	Water, Prunus Mume Flower Water, Cellulose, Methypropandiol, 1,2-Hexanediol, Carbomer, Arginine, Ethylhexylglycerin, Allantoin, Sorbitol, Pyrus Malus (Apple) Fruit Extract, Camellia Sinensis Leaf Extract, Houttuynia Cordata Extract, Nelumbo Nucifera Flower Extract, Oryza Sativa (Rice) Extract, Prunus Mume Fruit Extract, Vaccinium Angustifolium (Blueberry) Fruit Extract, Butylene Glycol, Disodium EDTA.	Нежный гель-гоммаж с гидролатом цветов абрикоса и растительной целлюлозой деликатно отшелушивает кожу, не вызывая ощущения дискомфорта и сухости. Продукт удаляет омертвевшие клетки, загрязнения и излишки себума. Средство, также содержащее экстракты яблока и зеленого чая, дарит увлажнение, выравнивает текстуру и делает кожу более гладкой, мягкой и чистой. Подходит для всех типов кожи. Рекомендуется для ухода за кожей лица, но можно использовать гель и для кожи тела.	Используйте 1-2 раза в неделю после очищения кожи. Нанесите средство на сухую кожу, распределите по лицу. Помассируйте кожу круговыми движениями. Тщательно смойте гель водой. Можно использовать для кожи тела.	Отшелушивание, выравнивание тона	1	2	2	5520	\N	/static/cosmetics/Beauty of Joseon Apricot Blossom Peeling Gel.webp	60	Beauty of Joseon Apricot Blossom Peeling Gel	Beauty of Joseon Apricot Blossom Qabirshaqtandyrǵysh Geli	Water, Prunus Mume Flower Water, Cellulose, Methypropandiol, 1,2-Hexanediol, Carbomer, Arginine, Ethylhexylglycerin, Allantoin, Sorbitol, Pyrus Malus (Apple) Fruit Extract, Camellia Sinensis Leaf Extract, Houttuynia Cordata Extract, Nelumbo Nucifera Flower Extract, Oryza Sativa (Rice) Extract, Prunus Mume Fruit Extract, Vaccinium Angustifolium (Blueberry) Fruit Extract, Butylene Glycol, Disodium EDTA.	Water, Prunus Mume Flower Water, Cellulose, Methypropandiol, 1,2-Hexanediol, Carbomer, Arginine, Ethylhexylglycerin, Allantoin, Sorbitol, Pyrus Malus (Apple) Fruit Extract, Camellia Sinensis Leaf Extract, Houttuynia Cordata Extract, Nelumbo Nucifera Flower Extract, Oryza Sativa (Rice) Extract, Prunus Mume Fruit Extract, Vaccinium Angustifolium (Blueberry) Fruit Extract, Butylene Glycol, Disodium EDTA.	Gentle gommage gel with apricot flower water and plant cellulose delicately exfoliates the skin without causing discomfort or dryness. It removes dead cells, impurities, and excess sebum.	Órik gúli sýy men ósimdik tsellıýlozasy bar názik gommaj-gel terini qolaısyzdyq pen qurǵaqtyq týdyrmaı názik qabirshaqtandyrady. Óli jasýshalardy, lastanýdy jáne artyq sebumdy ketiredi.	Use 1-2 times a week after cleansing. Apply to dry skin, massage in circular motions, and rinse with water.	Tazartýdan keıin aptasyna 1-2 ret qoldanyńyz. Qurǵaq terige jaǵyńyz, sheńberli qozǵalyspen massajdańyz jáne sýmen shaıyńyz.	Exfoliation, evening skin tone	Qabirshaqtandyrý, teriniń túsin tegisetý
14	Beauty of Joseon Эссенция-тонер с женьшенем	Panax Ginseng Root Water, Butylene Glycol, Glycerin, Propanediol, Niacinamide, 1,2-Hexanediol, Water, Hydroxyacetophenone, Glyceryl Glucoside, Xanthan Gum, Panthenol, Dipotassium Glycyrrhizate, Allantoin, Adenosine, Panax Ginseng Callus Culture Extract, Theobroma Cacao (Cocoa) Extract, Dextrin, Glucose, Panax Ginseng Root Extract, Panax Ginseng Berry Extract, Lactobacillus/Panax Ginseng Root Ferment Filtrate, Sodium Hyaluronate, Ethylhexyglycerin, Disodium EDTA.	Основным ингредиентом эссенции стал женьшень – знаковый для Кореи компонент, известный своими полезными свойствами и благоприятным воздействием на кожу. Эссенция, на 80% состоящая из гидролата женьшеня, глубоко питает кожу и дарит длительное увлажнение. Средство действует против морщин, улучшает текстуру и тон кожи, делая её более ровной, гладкой и сияющей. Усилить эффект помогают натуральный экстракт женьшеня и ниацинамид, который поддерживает баланс увлажненности кожи и укрепляет естественную защиту от негативных внешних факторов. Подходит для всех типов кожи.	Используйте после очищения кожи утром и вечером. Нанесите чистыми руками на лицо и аккуратно похлопайте ладонями по коже для более быстрого впитывания эссенции.	Питание, увлажнение, выравнивание тона, против признаков старения	4	5	2	7695	35	/static/cosmetics/Beauty of Joseon Ginseng Essence Water.webp	50	Beauty of Joseon Ginseng Essence Water	Beauty of Joseon Ginseng Essentsııa-Toneri	Panax Ginseng Root Water, Butylene Glycol, Glycerin, Propanediol, Niacinamide, 1,2-Hexanediol, Water, Hydroxyacetophenone, Glyceryl Glucoside, Xanthan Gum, Panthenol, Dipotassium Glycyrrhizate, Allantoin, Adenosine, Panax Ginseng Callus Culture Extract, Theobroma Cacao (Cocoa) Extract, Dextrin, Glucose, Panax Ginseng Root Extract, Panax Ginseng Berry Extract, Lactobacillus/Panax Ginseng Root Ferment Filtrate, Sodium Hyaluronate, Ethylhexyglycerin, Disodium EDTA.	Panax Ginseng Root Water, Butylene Glycol, Glycerin, Propanediol, Niacinamide, 1,2-Hexanediol, Water, Hydroxyacetophenone, Glyceryl Glucoside, Xanthan Gum, Panthenol, Dipotassium Glycyrrhizate, Allantoin, Adenosine, Panax Ginseng Callus Culture Extract, Theobroma Cacao (Cocoa) Extract, Dextrin, Glucose, Panax Ginseng Root Extract, Panax Ginseng Berry Extract, Lactobacillus/Panax Ginseng Root Ferment Filtrate, Sodium Hyaluronate, Ethylhexyglycerin, Disodium EDTA.	Essence with 80% ginseng water deeply nourishes and hydrates. Reduces wrinkles and improves texture.	80% jenshen sýynan turatyn essentsııa tereń qorektendiredi jáne ylǵaldandyrady. Ájimderge qarsy áreket etedi jáne tekstýrany jaqsartady.	Use after cleansing morning and evening. Apply with clean hands and pat gently.	Tańerteń jáne keshke tazartýdan keıin qoldanyńyz. Taza qolmen jaǵyńyz jáne jaılaap qaqqylańyz.	Nourishing, moisturizing, evening skin tone, anti-aging	Qorektendirý, ylǵaldandyrý, teriniń túsin tegisetý, qartaıýǵa qarsy
19	NUNKORO Интенсивно увлажняющий крем	Cocos Nucifera (Coconut) Fruit Juice, Butylene Glycol, Glycerin, Coco-Caprylate/Caprate, Cetearyl Olivate, Sorbitan Olivate, Limnanthes Alba (Meadowfoam) Seed Oil, 1,2-Hexanediol, Xylitylglucoside, Anhydroxylitol, Benzyl Glycol, Water, Xylitol, Glucose, Xanthan Gum, Ethylhexylglycerin, Propanediol, Fragrance, Sodium Hyaluronate Crosspolymer, Hydrolyzed Glycosaminoglycans, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid, Hyaluronic Acid.	Крем с нежной текстурой и тройным механизмом увлажнения для сухой и обезвоженной кожи. Он обеспечивает циркуляцию влаги, стимулирует синтез собственной гиалуроновой кислоты и коллагена, а также улучшает защитные функции кожи. Входящий в состав сок кокоса обладает антиоксидантным и антибактериальным действием. Крем быстро впитывается, не оставляя ощущения липкости. Он смягчает, разглаживает и освежает кожу, делая ее более гладкой и упругой.	На предварительно очищенную кожу нанесите небольшое количество средства и равномерно распределите мягкими массажными движениями по лицу, шее и зоне декольте. Используйте утром и/или вечером.	Увлажнение, разглаживание	3	1	9	27600	\N	/static/cosmetics/NUNKORO Aquafill rehydrating cream.webp	100	NUNKORO Aquafill Rehydrating Cream	NUNKORO Aquafill Ylǵaldandyrǵysh Kremi	Cocos Nucifera (Coconut) Fruit Juice, Butylene Glycol, Glycerin, Coco-Caprylate/Caprate, Cetearyl Olivate, Sorbitan Olivate, Limnanthes Alba (Meadowfoam) Seed Oil, 1,2-Hexanediol, Xylitylglucoside, Anhydroxylitol, Benzyl Glycol, Water, Xylitol, Glucose, Xanthan Gum, Ethylhexylglycerin, Propanediol, Fragrance, Sodium Hyaluronate Crosspolymer, Hydrolyzed Glycosaminoglycans, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid, Hyaluronic Acid.	Cocos Nucifera (Coconut) Fruit Juice, Butylene Glycol, Glycerin, Coco-Caprylate/Caprate, Cetearyl Olivate, Sorbitan Olivate, Limnanthes Alba (Meadowfoam) Seed Oil, 1,2-Hexanediol, Xylitylglucoside, Anhydroxylitol, Benzyl Glycol, Water, Xylitol, Glucose, Xanthan Gum, Ethylhexylglycerin, Propanediol, Fragrance, Sodium Hyaluronate Crosspolymer, Hydrolyzed Glycosaminoglycans, Sodium Hyaluronate, Hydrolyzed Hyaluronic Acid, Hyaluronic Acid.	Triple-action moisturizing cream for dry and dehydrated skin. Stimulates hyaluronic acid synthesis and improves barrier functions.	Qurǵaq jáne sýsyzdanǵan terige arnalǵan úsh ese áserli ylǵaldandyrǵysh krem. Gıalýron qyshqylynyń sıntezin yntalandyrady jáne qorǵanys qyzmetterin jaqsartady.	Apply to cleansed skin, massage gently.	Tazartylǵan terige jaǵyp, jaılaap massajdańyz.	Moisturizing, smoothing	Ylǵaldandyrý, tegisteý
20	NUNKORO Разглаживающий пилинг-гель-ластик	Water, Dipropylene Glycol, Butylene Glycol, Cellulose, Propylene Glycol, Quaternium-60, Carbomer, 1,2-Hexanediol, Fragrance, Ethylhexylglycerin, Eclipta Prostrata Extract, Coccinia Indica Fruit Extract, Undaria Pinnatifida Extract, Laminaria Japonica Extract, Hizikia, Fusiforme Extract, Spirulina Platensis Extract, Ulva Lactuca Extract, Gelidium Cartilagineum Extract, Palmaria Palmata Extract.	Легкий гель-скатка на водной основе с неабразивным пилингом. Его деликатная формула эффективно удаляет омертвевшие клетки кожи, загрязнения и излишки себума, не травмируя при этом кожу. После применения гель-скатки кожа становится чистой и гладкой, без раздражений и ощущения стянутости.	Нанесите небольшое количество средства на чистую сухую кожу, избегая области вокруг глаз. Распределяйте средство равномерно по лицу мягкими массажными движениями до момента активации формулы, после чего запускается процесс скатывания средства. Затем смойте остатки средства теплой водой. Рекомендуется использовать средство 1-2 раза в неделю.	Отшелушивание, выравнивание тона, осветление	1	2	9	13800	\N	/static/cosmetics/NUNKORO Smoothing eraser peel gel.webp	120	NUNKORO Smoothing Eraser Peel Gel	NUNKORO Tegistegen Pilıng-Gel-Óshirgishi	Water, Dipropylene Glycol, Butylene Glycol, Cellulose, Propylene Glycol, Quaternium-60, Carbomer, 1,2-Hexanediol, Fragrance, Ethylhexylglycerin, Eclipta Prostrata Extract, Coccinia Indica Fruit Extract, Undaria Pinnatifida Extract, Laminaria Japonica Extract, Hizikia, Fusiforme Extract, Spirulina Platensis Extract, Ulva Lactuca Extract, Gelidium Cartilagineum Extract, Palmaria Palmata Extract.	Water, Dipropylene Glycol, Butylene Glycol, Cellulose, Propylene Glycol, Quaternium-60, Carbomer, 1,2-Hexanediol, Fragrance, Ethylhexylglycerin, Eclipta Prostrata Extract, Coccinia Indica Fruit Extract, Undaria Pinnatifida Extract, Laminaria Japonica Extract, Hizikia, Fusiforme Extract, Spirulina Platensis Extract, Ulva Lactuca Extract, Gelidium Cartilagineum Extract, Palmaria Palmata Extract.	Light water-based gommage gel with non-abrasive peeling. Removes dead cells without trauma.	Abrazıvti emes pılıngi bar jeńil sý negizindegi gel-gommaj. Óli jasýshalardy jaraqattyrmastan ketiredi.	Apply to clean dry skin, massage until clumps form, rinse with warm water.	Taza qurǵaq terige jaǵyńyz, túıirshikter paıda bolǵansha massajdańyz, jyly sýmen shaıyńyz.	Exfoliation, evening skin tone, brightening	Qabirshaqtandyrý, teriniń túsin tegisetý, aǵartý
41	Christina Крем для глаз Glow Light Capture	Caprylic/Capric Triglyceride, Deionized water (Aqua), Phenoxyethanol, Caprylyl Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Butylene Glycol, Caffeine, Centella Asiatica Extract, Cetyl Alcohol, Cetyl Stearate, Dicetyl Phosphate, Erythritol, Evodia Rutaecarpa Fruit Extract, Glycerin, Glyceryl Stearate, Glycine Soja (Soybean) Protein, Hibiscus Sabdariffa Fruit Extract, Hydrolyzed Chenopodium Quinoa Seed, Hydrolyzed Rice Bran Protein, Isodecyl Neopentanoate, Isostearyl Isostearate, Pentylene Glycol, Potassium Cetyl Phosphate, Potassium Sorbate, Propanediol, Simmondsia Chinensis (Jojoba) Seed Oil, Sodium Benzoate, Sodium Dextran Sulfate, Sodium Hydroxide, Sodium Phytate, Squalane, Stearic Acid, Stearyl Alcohol, Superoxide Dismutase, Tocopheryl Acetate	Многофункциональный крем для кожи вокруг глаз. Эффективно борется с признаками старения и усталости: разглаживает мелкие морщины, снимает отечность, уменьшает темные круги и возвращает сияние. Комплекс Eye beautifier на основе натуральных пептидов улучшает питание кожи вокруг глаз, стимулируя кровообращение. Комплекс Skin tightener помогает достигнуть моментального лифтинга, образуя на поверхности эпидермиса проницаемую пленку. Комплекс Botanical hydrator обеспечивает быстрое увлажнение, восстанавливает защитную функцию кожи. Экстракт центеллы азиатской стимулирует микроциркуляцию, оказывает омолаживающее, увлажняющее и успокаивающее действие.	Нанесите небольшое количество на кожу области вокруг глаз. Легкими массажными и похлопывающими движениями внедрите до полного впитывания.	Против признаков старения, от темных кругов, увлажнение	6	1	3	15465	35	/static/cosmetics/Christina Glow Light Capture Eye Cream.webp	30	Christina Glow Light Capture Eye Cream	Christina Glow Light Capture Kóz Kremi	Caprylic/Capric Triglyceride, Deionized water (Aqua), Phenoxyethanol, Caprylyl Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Butylene Glycol, Caffeine, Centella Asiatica Extract, Cetyl Alcohol, Cetyl Stearate, Dicetyl Phosphate, Erythritol, Evodia Rutaecarpa Fruit Extract, Glycerin, Glyceryl Stearate, Glycine Soja (Soybean) Protein, Hibiscus Sabdariffa Fruit Extract, Hydrolyzed Chenopodium Quinoa Seed, Hydrolyzed Rice Bran Protein, Isodecyl Neopentanoate, Isostearyl Isostearate, Pentylene Glycol, Potassium Cetyl Phosphate, Potassium Sorbate, Propanediol, Simmondsia Chinensis (Jojoba) Seed Oil, Sodium Benzoate, Sodium Dextran Sulfate, Sodium Hydroxide, Sodium Phytate, Squalane, Stearic Acid, Stearyl Alcohol, Superoxide Dismutase, Tocopheryl Acetate	Caprylic/Capric Triglyceride, Deionized water (Aqua), Phenoxyethanol, Caprylyl Glycol, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Butylene Glycol, Caffeine, Centella Asiatica Extract, Cetyl Alcohol, Cetyl Stearate, Dicetyl Phosphate, Erythritol, Evodia Rutaecarpa Fruit Extract, Glycerin, Glyceryl Stearate, Glycine Soja (Soybean) Protein, Hibiscus Sabdariffa Fruit Extract, Hydrolyzed Chenopodium Quinoa Seed, Hydrolyzed Rice Bran Protein, Isodecyl Neopentanoate, Isostearyl Isostearate, Pentylene Glycol, Potassium Cetyl Phosphate, Potassium Sorbate, Propanediol, Simmondsia Chinensis (Jojoba) Seed Oil, Sodium Benzoate, Sodium Dextran Sulfate, Sodium Hydroxide, Sodium Phytate, Squalane, Stearic Acid, Stearyl Alcohol, Superoxide Dismutase, Tocopheryl Acetate	Multifunctional eye cream fights signs of aging and fatigue.	Kóp fýnktsıonaldy kóz kremi qartaıý jáne sharshaý belgilerimen kúresedi.	Apply small amount to eye area, tap gently.	Kóz aınalasyna az mólsherde jaǵyńyz, jaılaap qaqqylańyz.	Anti-aging, anti-dark circles, moisturizing	Qartaıýǵa qarsy, qara sheńberlerge qarsy, ylǵaldandyrý
47	ROUND LAB Питательный тонер с соевыми бобами	Water, Glycerin, Ethylhexyl Stearate, Hydrogenated Polyisobutene, Polyglyceryl-3 Distearate, Diisostearyl Malate, Caprylic/Capric Triglyceride, Butylene Glycol, Vinyl Dimethicone, Hydrogenated Coco-Glycerides, 1,2-Hexanediol, Glycine Soja (Soybean) Seed Extract, Cetearyl Alcohol, Glyceryl Stearate, Pentylene Glycol, Panthenol, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Boron Nitride, Palmitic Acid, Hydroxyacetophenone, Stearic Acid, Glyceryl Stearate Citrate, Xanthan Gum, Carbomer, Tromethamine, Dipotassium Glycyrrhizate, Ethylhexylglycerin, Hydrogenated Lecithin, Adenosine, Sorbitan Isostearate, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Disodium EDTA, Melia Azadirachta Flower Extract, Ceramide NP, Melia Azadirachta Leaf Extract, Curcuma Longa (Turmeric) Root Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract.	Крем для лица глубоко увлажняет, восстанавливает и защищает от внешнего воздействия окружающей среды сухую кожу и делает её более напитанной и упругой, не оставляя липкости. Экстракт бобов черной сои интенсивно питает. Церамиды укрепляют защитный барьер, чтобы предотвратить сухость и потерю влаги. Экстракты из корня куркумы, семян какао и водорослей сохраняют кожу упругой и увлажненной, придают здоровый вид. Подходит для чувствительной кожи.	После очищения и тонера нанесите крем на лицо и распределите легкими массирующими движениями.	Увлажнение, восстановление, питание	3	1	10	12834	\N	/static/cosmetics/Round Lab Soybean nourishing cream.webp	80	Round Lab Soybean Nourishing Cream	Round Lab Soybean Qorektendirýshi Kremi	Water, Glycerin, Ethylhexyl Stearate, Hydrogenated Polyisobutene, Polyglyceryl-3 Distearate, Diisostearyl Malate, Caprylic/Capric Triglyceride, Butylene Glycol, Vinyl Dimethicone, Hydrogenated Coco-Glycerides, 1,2-Hexanediol, Glycine Soja (Soybean) Seed Extract, Cetearyl Alcohol, Glyceryl Stearate, Pentylene Glycol, Panthenol, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Boron Nitride, Palmitic Acid, Hydroxyacetophenone, Stearic Acid, Glyceryl Stearate Citrate, Xanthan Gum, Carbomer, Tromethamine, Dipotassium Glycyrrhizate, Ethylhexylglycerin, Hydrogenated Lecithin, Adenosine, Sorbitan Isostearate, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Disodium EDTA, Melia Azadirachta Flower Extract, Ceramide NP, Melia Azadirachta Leaf Extract, Curcuma Longa (Turmeric) Root Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract.	Water, Glycerin, Ethylhexyl Stearate, Hydrogenated Polyisobutene, Polyglyceryl-3 Distearate, Diisostearyl Malate, Caprylic/Capric Triglyceride, Butylene Glycol, Vinyl Dimethicone, Hydrogenated Coco-Glycerides, 1,2-Hexanediol, Glycine Soja (Soybean) Seed Extract, Cetearyl Alcohol, Glyceryl Stearate, Pentylene Glycol, Panthenol, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Boron Nitride, Palmitic Acid, Hydroxyacetophenone, Stearic Acid, Glyceryl Stearate Citrate, Xanthan Gum, Carbomer, Tromethamine, Dipotassium Glycyrrhizate, Ethylhexylglycerin, Hydrogenated Lecithin, Adenosine, Sorbitan Isostearate, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Disodium EDTA, Melia Azadirachta Flower Extract, Ceramide NP, Melia Azadirachta Leaf Extract, Curcuma Longa (Turmeric) Root Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract.	Deeply moisturizes and nourishes dry skin. Contains soybean extract and ceramides.	Qurǵaq terini tereń ylǵaldandyrady jáne qorektendiredi. Quramynda soıa syǵyndysy men keramıdter bar.	Apply to face after cleansing and toning.	Tazartý men tonerden keıin betke jaǵyńyz.	Moisturizing, restoring, nourishing	Ylǵaldandyrý, qalpyna keltirý, qorektendirý
48	ROUND LAB Увлажняющая сыворотка для лица	Water, Methylpropanediol, Glycerin, 1,2-Hexanediol, Polyglycerin-3, Caprylic/Capric Triglyceride, Betula Platyphylla Japonica Juice(10,000ppm), Sodium Hyaluronate, Glyceryl Glucoside, Hydrolyzed Hyaluronic Acid, Butylene Glycol, Hyaluronic Acid, Ascorbic Acid, Beta-Glucan, Dipotassium Glycyrrhizate, Hydrogenated Lecithin, Ethylhexylglycerin, Eclipta Prostrata Leaf Extract, Laminaria Japonica Extract, Avena Sativa (Oat) Kernel Extract, Cynara Scolymus (Artichoke) Leaf Extract, Pteris Multifida Extract, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Aloe Barbadensis Flower Extract, Solanum Melongena (Eggplant) Fruit Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Curcuma Longa (Turmeric) Root Extract, Cyclohexasiloxane, Dipropylene Glycol, Ammonium Acryloyldimethyltaurate/VP Copolymer, Xanthan Gum, Fructooligosaccharides, Carbomer, Disodium EDTA, Polyquaternium-51, Tromethamine, Tocopherol.	Сыворотка для лица увлажняет кожу, дарит мягкость и упругость, помогает лучше удерживать влагу внутри. Березовый сок, богатый аминокислотами и минералами, делает кожу напитанной.Гиалуроновая кислота насыщает достаточным количеством влаги, чтобы кожа оставалась увлажненной в течение всего дня. Витамин C дарит антиоксидантный эффект. Освежающая формула быстро впитывается. Подходит для сухой, чувствительной и обезвоженной жирной кожи.	После очищения лица и тонера нанесите сыворотку на коже легкими похлопывающими движениями.	Увлажнение	3	4	10	11040	\N	/static/cosmetics/Round Lab Birch juice moisturizing serum.webp	80	Round Lab Birch Juice Moisturizing Serum	Round Lab Birch Juice Ylǵaldandyrǵysh Sarysýy	Water, Methylpropanediol, Glycerin, 1,2-Hexanediol, Polyglycerin-3, Caprylic/Capric Triglyceride, Betula Platyphylla Japonica Juice(10,000ppm), Sodium Hyaluronate, Glyceryl Glucoside, Hydrolyzed Hyaluronic Acid, Butylene Glycol, Hyaluronic Acid, Ascorbic Acid, Beta-Glucan, Dipotassium Glycyrrhizate, Hydrogenated Lecithin, Ethylhexylglycerin, Eclipta Prostrata Leaf Extract, Laminaria Japonica Extract, Avena Sativa (Oat) Kernel Extract, Cynara Scolymus (Artichoke) Leaf Extract, Pteris Multifida Extract, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Aloe Barbadensis Flower Extract, Solanum Melongena (Eggplant) Fruit Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Curcuma Longa (Turmeric) Root Extract, Cyclohexasiloxane, Dipropylene Glycol, Ammonium Acryloyldimethyltaurate/VP Copolymer, Xanthan Gum, Fructooligosaccharides, Carbomer, Disodium EDTA, Polyquaternium-51, Tromethamine, Tocopherol.	Water, Methylpropanediol, Glycerin, 1,2-Hexanediol, Polyglycerin-3, Caprylic/Capric Triglyceride, Betula Platyphylla Japonica Juice(10,000ppm), Sodium Hyaluronate, Glyceryl Glucoside, Hydrolyzed Hyaluronic Acid, Butylene Glycol, Hyaluronic Acid, Ascorbic Acid, Beta-Glucan, Dipotassium Glycyrrhizate, Hydrogenated Lecithin, Ethylhexylglycerin, Eclipta Prostrata Leaf Extract, Laminaria Japonica Extract, Avena Sativa (Oat) Kernel Extract, Cynara Scolymus (Artichoke) Leaf Extract, Pteris Multifida Extract, Melia Azadirachta Leaf Extract, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Aloe Barbadensis Flower Extract, Solanum Melongena (Eggplant) Fruit Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Curcuma Longa (Turmeric) Root Extract, Cyclohexasiloxane, Dipropylene Glycol, Ammonium Acryloyldimethyltaurate/VP Copolymer, Xanthan Gum, Fructooligosaccharides, Carbomer, Disodium EDTA, Polyquaternium-51, Tromethamine, Tocopherol.	Moisturizing serum with birch juice makes skin soft and elastic.	Qalyńqı shyryny bar ylǵaldandyrǵysh sarysý terini jumsaq ári serpimdi etedi.	Apply after cleansing and toning, pat gently.	Tazartý men tonerden keıin jaǵyńyz, jaılaap qaqqylańyz.	Moisturizing	Ylǵaldandyrý
51	ROUND LAB Увлажняющая маска с 52% берёзового сока 	Betula Platyphylla Japonica Juice, Glycerin, Butylene Glycol, Butyrospermum Parkii (Shea) Butter, Glycereth-26, Caprylic/Capric Triglyceride, Cetyl Ethylhexanoate, Cetearyl Alcohol, 1,2-Hexanediol, Simmondsia Chinensis (Jojoba) Seed Oil, Ammonium Acryloyldimethyltaurate/VP Copolymer, Glyceryl Stearate, Sorbitan Stearate, Water, Panthenol, Silica, Chlorella Vulgaris Extract, Glucose, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Caprylyl Glycol, Fructooligosaccharides, Fructose, Tromethamine, Glyceryl Caprylate, Glyceryl Glucoside, Ethylhexylglycerin, Sodium Hyaluronate, Allantoin, Argania Spinosa Kernel Oil, Cocos Nucifera (Coconut) Oil, Dipotassium Glycyrrhizate, Melia Azadirachta Leaf Extract, Sodium Phytate, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Aloe Barbadensis Flower Extract, Solanum Melongena (Eggplant) Fruit Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Curcuma Longa (Turmeric) Root Extract, Hyaluronic Acid, Tocopherol.	Смываемая маска для лица увлажняет и питает кожу, возвращает ей здоровый вид и способность удерживать влагу, поддерживает гидролипидный баланс. Березовый сок, богатый аминокислотами и минералами, делает кожу напитанной. Гиалуроновая кислота насыщает достаточным количеством влаги, чтобы кожа оставалась увлажненной в течение всего дня. Витамин C дарит антиоксидантный эффект. Аллантоин, бетаин и пантенол успокаивают. Подходит для сухой, чувствительной и обезвоженной жирной кожи.	Нанесите маску на сухую и чистую кожу лица. Оставьте на 10-15 минут, а затем смойте теплой водой.	Увлажнение, питание	8	13	10	9213	\N	/static/cosmetics/Round Lab Birch juice moisturizing wash off pack.webp	40	Round Lab Birch Juice Moisturizing Wash Off Pack	Round Lab Birch Juice Ylǵaldandyrǵysh Jýylatyn Maskasy	Betula Platyphylla Japonica Juice, Glycerin, Butylene Glycol, Butyrospermum Parkii (Shea) Butter, Glycereth-26, Caprylic/Capric Triglyceride, Cetyl Ethylhexanoate, Cetearyl Alcohol, 1,2-Hexanediol, Simmondsia Chinensis (Jojoba) Seed Oil, Ammonium Acryloyldimethyltaurate/VP Copolymer, Glyceryl Stearate, Sorbitan Stearate, Water, Panthenol, Silica, Chlorella Vulgaris Extract, Glucose, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Caprylyl Glycol, Fructooligosaccharides, Fructose, Tromethamine, Glyceryl Caprylate, Glyceryl Glucoside, Ethylhexylglycerin, Sodium Hyaluronate, Allantoin, Argania Spinosa Kernel Oil, Cocos Nucifera (Coconut) Oil, Dipotassium Glycyrrhizate, Melia Azadirachta Leaf Extract, Sodium Phytate, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Aloe Barbadensis Flower Extract, Solanum Melongena (Eggplant) Fruit Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Curcuma Longa (Turmeric) Root Extract, Hyaluronic Acid, Tocopherol.	Betula Platyphylla Japonica Juice, Glycerin, Butylene Glycol, Butyrospermum Parkii (Shea) Butter, Glycereth-26, Caprylic/Capric Triglyceride, Cetyl Ethylhexanoate, Cetearyl Alcohol, 1,2-Hexanediol, Simmondsia Chinensis (Jojoba) Seed Oil, Ammonium Acryloyldimethyltaurate/VP Copolymer, Glyceryl Stearate, Sorbitan Stearate, Water, Panthenol, Silica, Chlorella Vulgaris Extract, Glucose, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Caprylyl Glycol, Fructooligosaccharides, Fructose, Tromethamine, Glyceryl Caprylate, Glyceryl Glucoside, Ethylhexylglycerin, Sodium Hyaluronate, Allantoin, Argania Spinosa Kernel Oil, Cocos Nucifera (Coconut) Oil, Dipotassium Glycyrrhizate, Melia Azadirachta Leaf Extract, Sodium Phytate, Melia Azadirachta Flower Extract, Coccinia Indica Fruit Extract, Aloe Barbadensis Flower Extract, Solanum Melongena (Eggplant) Fruit Extract, Ocimum Sanctum Leaf Extract, Corallina Officinalis Extract, Curcuma Longa (Turmeric) Root Extract, Hyaluronic Acid, Tocopherol.	Wash-off mask moisturizes and nourishes, restoring healthy look.	Jýylatyn maska ylǵaldandyrady jáne qorektendiredi, saý kórinisti qalpyna keltiredi.	Apply to clean skin, leave 10-15 mins, rinse.	Taza terige jaǵyńyz, 10-15 mınýtqa qaldyryńyz, shaıyńyz.	Moisturizing, nourishing	Ylǵaldandyrý, qorektendirý
52	ROUND LAB Очищающая глиняная маска с морской водой	Kaolin, Glycerin, Water, Bentonite, Trehalose, 1,2-Hexanediol, Caprylyl Glycol, Cellulose Gum, Xanthan Gum, Sea Water, Lactobacillus, Allantoin, Panthenol, Sea Salt, Ethylhexylglycerin, Butylene Glycol, Tocopherol.	Маска для лица очищает кожу, регулирует выработку себума, помогает предотвратить появление несовершенств и оставляет кожу увлажненной. Глина поддерживает чистоту пор. Глубоководная морская вода с острова Уллындо, обогащенная минералами, поддерживает оптимальный гидролипидный баланс. Пантенол и аллантоин успокаивают кожу. Нежная кремовая формула предотвращает потерю влаги.	Нанесите маску на сухую и чистую кожу лица. Оставьте на 10-15 минут, а затем смойте теплой водой.	Очищение, против несовершенств, матирование, для сужения пор	8	13	10	8968	14	/static/cosmetics/Round Lab 1025 dokdo mud pack.webp	30	Round Lab 1025 Dokdo Mud Pack	Round Lab 1025 Dokdo Balshyq Maskasy	Kaolin, Glycerin, Water, Bentonite, Trehalose, 1,2-Hexanediol, Caprylyl Glycol, Cellulose Gum, Xanthan Gum, Sea Water, Lactobacillus, Allantoin, Panthenol, Sea Salt, Ethylhexylglycerin, Butylene Glycol, Tocopherol.	Kaolin, Glycerin, Water, Bentonite, Trehalose, 1,2-Hexanediol, Caprylyl Glycol, Cellulose Gum, Xanthan Gum, Sea Water, Lactobacillus, Allantoin, Panthenol, Sea Salt, Ethylhexylglycerin, Butylene Glycol, Tocopherol.	Mud mask cleanses, regulates sebum, and moisturizes.	Balshyq maska tazartady, sebumdy retteıdi jáne ylǵaldandyrady.	Apply to clean skin, leave 10-15 mins, rinse.	Taza terige jaǵyńyz, 10-15 mınýtqa qaldyryńyz, shaıyńyz.	Cleansing, anti-imperfection, matting, pore tightening	Tazartý, kemsilikterge qarsy, kúńgirttendirý, tesikterdi taryltý
56	ROUND LAB успокаивающий крем с полынью	Water, Glycerin, Propanediol, Pentylene Glycol, Butylene Glycol, Cyclohexasiloxane, Caprylyl Methicone, Artemisia Vulgaris Extract, Diglycerin, Pentaerythrityl Tetraethylhexanoate, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Vinyl Dimethicone, Panthenol, Silica, Chlorella Vulgaris Extract, Glucose, Carbomer, Hydroxyacetophenone, Dimethiconol, Fructooligosaccharides, Fructose, Tromethamine, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Glyceryl Acrylate/Acrylic Acid Copolymer, Lactobionic Acid, Xanthan Gum, 1,2-Hexanediol, Artemisia Princeps Leaf Extract, Ethylhexylglycerin, Allantoin, Dipotassium Glycyrrhizate, Sodium Citrate, Sodium Phytate, Xylitol, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Madecassoside, Camellia Sinensis Leaf Extract, Salvia Officinalis (Sage) Oil, Asiaticoside, Centella Asiatica Leaf Extract, Tocopherol.	Легкий крем для лица глубоко увлажняет и снимает раздражение. Экстракт полыни успокаивает кожу и поддерживает её здоровый вид. Мадекассосид и азиатиковая кислота снижают чувствительность, укрепляют защитный барьер и восстанавливают. Пантенол и аллантоин предотвращают потерю влаги и быстро увлажняют. Подходит для чувствительной и проблемной кожи.	После очищения и тонера нанесите крем на лицо и распределите легкими массирующими движениями.	Увлажнение, восстановление, снятие раздражения	3	1	10	12834	\N	/static/cosmetics/Round Lab Mugwort calming cream.webp	90	Round Lab Mugwort Calming Cream	Round Lab Mugwort Tynyshtandyrǵysh Kremi	Water, Glycerin, Propanediol, Pentylene Glycol, Butylene Glycol, Cyclohexasiloxane, Caprylyl Methicone, Artemisia Vulgaris Extract, Diglycerin, Pentaerythrityl Tetraethylhexanoate, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Vinyl Dimethicone, Panthenol, Silica, Chlorella Vulgaris Extract, Glucose, Carbomer, Hydroxyacetophenone, Dimethiconol, Fructooligosaccharides, Fructose, Tromethamine, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Glyceryl Acrylate/Acrylic Acid Copolymer, Lactobionic Acid, Xanthan Gum, 1,2-Hexanediol, Artemisia Princeps Leaf Extract, Ethylhexylglycerin, Allantoin, Dipotassium Glycyrrhizate, Sodium Citrate, Sodium Phytate, Xylitol, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Madecassoside, Camellia Sinensis Leaf Extract, Salvia Officinalis (Sage) Oil, Asiaticoside, Centella Asiatica Leaf Extract, Tocopherol.	Water, Glycerin, Propanediol, Pentylene Glycol, Butylene Glycol, Cyclohexasiloxane, Caprylyl Methicone, Artemisia Vulgaris Extract, Diglycerin, Pentaerythrityl Tetraethylhexanoate, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Vinyl Dimethicone, Panthenol, Silica, Chlorella Vulgaris Extract, Glucose, Carbomer, Hydroxyacetophenone, Dimethiconol, Fructooligosaccharides, Fructose, Tromethamine, Acrylates/C10-30 Alkyl Acrylate Crosspolymer, Glyceryl Acrylate/Acrylic Acid Copolymer, Lactobionic Acid, Xanthan Gum, 1,2-Hexanediol, Artemisia Princeps Leaf Extract, Ethylhexylglycerin, Allantoin, Dipotassium Glycyrrhizate, Sodium Citrate, Sodium Phytate, Xylitol, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Madecassoside, Camellia Sinensis Leaf Extract, Salvia Officinalis (Sage) Oil, Asiaticoside, Centella Asiatica Leaf Extract, Tocopherol.	Light cream deeply moisturizes and soothes irritation with mugwort extract.	Jeńil krem jýsan syǵyndysymen tereń ylǵaldandyrady jáne tirkenýdi basady.	Apply to face after cleansing and toning.	Tazartý men tonerden keıin betke jaǵyńyz.	Moisturizing, restoring, soothing	Ylǵaldandyrý, qalpyna keltirý, tynyshtandyrý
57	ROUND LAB Тонер питательный	Water, Propanediol, Butylene Glycol, 1,2-Hexanediol, Glycerin, Glycine Soja (Soybean) Seed Extract, Dipropylene Glycol, Panthenol, Pentylene Glycol, Chondrus Crispus Extract, Diphenyl Dimethicone, Triethylhexanoin, Saccharum Officinarum (Sugarcane) Extract, Caprylyl Glycol, Hydrogenated Lecithin, Carbomer, Ethylhexylglycerin, Adenosine, Tromethamine, Disodium EDTA, Caprylic/Capric Triglyceride, Sodium Hyaluronate, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Ceramide NP, Dipotassium Glycyrrhizate.	Тонер для лица дарит интенсивное увлажнение сухой коже, не оставляя липкости. Экстракт бобов черной сои глубоко питает. Аденозин усиливает эластичность и сияние кожи. Церамиды укрепляют защитный барьер, чтобы предотвратить сухость и потерю влаги. Молочно-кремовая формула легко впитывается. Подходит для чувствительной кожи.	После очищения лица нанесите тонер ладонями на сухое лицо и распределите легкими похлопывающими движениями.	Увлажнение, питание	2	29	10	9591	\N	/static/cosmetics/Round Lab Soybean nourishing toner.webp	120	Round Lab Soybean Nourishing Toner	Round Lab Soybean Qorektendirýshi Toneri	Water, Propanediol, Butylene Glycol, 1,2-Hexanediol, Glycerin, Glycine Soja (Soybean) Seed Extract, Dipropylene Glycol, Panthenol, Pentylene Glycol, Chondrus Crispus Extract, Diphenyl Dimethicone, Triethylhexanoin, Saccharum Officinarum (Sugarcane) Extract, Caprylyl Glycol, Hydrogenated Lecithin, Carbomer, Ethylhexylglycerin, Adenosine, Tromethamine, Disodium EDTA, Caprylic/Capric Triglyceride, Sodium Hyaluronate, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Ceramide NP, Dipotassium Glycyrrhizate.	Water, Propanediol, Butylene Glycol, 1,2-Hexanediol, Glycerin, Glycine Soja (Soybean) Seed Extract, Dipropylene Glycol, Panthenol, Pentylene Glycol, Chondrus Crispus Extract, Diphenyl Dimethicone, Triethylhexanoin, Saccharum Officinarum (Sugarcane) Extract, Caprylyl Glycol, Hydrogenated Lecithin, Carbomer, Ethylhexylglycerin, Adenosine, Tromethamine, Disodium EDTA, Caprylic/Capric Triglyceride, Sodium Hyaluronate, Dextrin, Theobroma Cacao (Cocoa) Seed Extract, Ceramide NP, Dipotassium Glycyrrhizate.	Toner provides intense hydration and nourishment with soybean extract.	Toner soıa syǵyndysymen qarqyndy ylǵaldandyrady jáne qorektendiredi.	Apply with palms to dry face after cleansing.	Tazartýdan keıin qurǵaq betke alaqanmen jaǵyńyz.	Moisturizing, nourishing	Ylǵaldandyrý, qorektendirý
91	ELEMIS Бальзам для умывания Pro-Collagen Rose	Prunus Amygdalus Dulcis (Sweet Almond) Oil, Caprylic/Capric Triglyceride, PEG-6 Caprylic/Capric Glycerides, PEG-8 Beeswax, Cetearyl Alcohol, Sorbitan Stearate, Sambucus Nigra Oil, PEG-60 Almond Glycerides, Fragrance (Parfum), Silica, Avena Sativa (Oat) Kernel Oil, Triticum Vulgare (Wheat) Germ Oil, Butyrospermum Parkii (Shea Butter), Citrus Aurantium Dulcis (Orange) Peel Wax, Glycerin, Lecithin, Borago Officinalis Seed Oil, Phenoxyethanol, Cocos Nucifera (Coconut) Oil, Citronellol, Geraniol, Acacia Decurrens Flower Wax, Rosa Multiflora Flower Wax, Tocopherol, Cocoyl Hydrolyzed Collagen, Rosa Canina Fruit Oil, Carthamus Tinctorius (Safflower) Seed Oil, Benzyl Salicylate, Simmondsia Chinensis (Jojoba) Seed Oil, Rose Extract, Pelargonium Graveolens Oil, Rosa Damascena Flower Oil, Rosa Damascena Extract, Padina Pavonica Thallus Extract.	Бестселлер Elemis, очищающий бальзам, теперь содержит деликатный и успокаивающий экстракт английской розы Oleo, который идеально подходит для чувствительной кожи. Насыщенный экстрактами пяти сортов роз со всего мира, Бальзам для умывания Роза Про-Коллаген превращается в роскошное очищающее масло, которое растворяет макияж и удаляет загрязнения с поверхности кожи.\nПродукт идеально очищает вашу кожу, не вызывая ощущений сухости благодаря увлажняющим свойствам средиземноморской водоросли Падина Павоника, а также питательным маслам бузины и шиповника.	\nРазогрейте небольшое количество бальзама в ладонях, затем нанесите средство на лицо, шею и область декольте легкими круговыми массажными движениями. Смочите кончики пальцев и продолжайте массаж.\n\nУдалите остатки средства с помощью воды. Для интенсивного питания также можете использовать данный продукт в качестве маски для лица.\nБальзам тает при нагревании, но твердеет при охлаждении. При попадании в глаза тщательно промойте водой.	Очищение, успокаивающее, снятие макияжа, увлажнение, питание	1	12	4	11000	\N	/static/cosmetics/ELEMIS Pro-Collagen Rose.webp	220	ELEMIS Pro-Collagen Rose Cleansing Balm	ELEMIS Pro-Collagen Rose Tazartqysh Balzamy	Prunus Amygdalus Dulcis (Sweet Almond) Oil, Caprylic/Capric Triglyceride, PEG-6 Caprylic/Capric Glycerides, PEG-8 Beeswax, Cetearyl Alcohol, Sorbitan Stearate, Sambucus Nigra Oil, PEG-60 Almond Glycerides, Fragrance (Parfum), Silica, Avena Sativa (Oat) Kernel Oil, Triticum Vulgare (Wheat) Germ Oil, Butyrospermum Parkii (Shea Butter), Citrus Aurantium Dulcis (Orange) Peel Wax, Glycerin, Lecithin, Borago Officinalis Seed Oil, Phenoxyethanol, Cocos Nucifera (Coconut) Oil, Citronellol, Geraniol, Acacia Decurrens Flower Wax, Rosa Multiflora Flower Wax, Tocopherol, Cocoyl Hydrolyzed Collagen, Rosa Canina Fruit Oil, Carthamus Tinctorius (Safflower) Seed Oil, Benzyl Salicylate, Simmondsia Chinensis (Jojoba) Seed Oil, Rose Extract, Pelargonium Graveolens Oil, Rosa Damascena Flower Oil, Rosa Damascena Extract, Padina Pavonica Thallus Extract.	Prunus Amygdalus Dulcis (Sweet Almond) Oil, Caprylic/Capric Triglyceride, PEG-6 Caprylic/Capric Glycerides, PEG-8 Beeswax, Cetearyl Alcohol, Sorbitan Stearate, Sambucus Nigra Oil, PEG-60 Almond Glycerides, Fragrance (Parfum), Silica, Avena Sativa (Oat) Kernel Oil, Triticum Vulgare (Wheat) Germ Oil, Butyrospermum Parkii (Shea Butter), Citrus Aurantium Dulcis (Orange) Peel Wax, Glycerin, Lecithin, Borago Officinalis Seed Oil, Phenoxyethanol, Cocos Nucifera (Coconut) Oil, Citronellol, Geraniol, Acacia Decurrens Flower Wax, Rosa Multiflora Flower Wax, Tocopherol, Cocoyl Hydrolyzed Collagen, Rosa Canina Fruit Oil, Carthamus Tinctorius (Safflower) Seed Oil, Benzyl Salicylate, Simmondsia Chinensis (Jojoba) Seed Oil, Rose Extract, Pelargonium Graveolens Oil, Rosa Damascena Flower Oil, Rosa Damascena Extract, Padina Pavonica Thallus Extract.	Cleansing balm with rose extract dissolves makeup and soothes.	Róza syǵyndysy bar tazartqysh balzam makııajdy eritedi jáne tynyshtandyrady.	Massage onto dry skin, add water to emulsify, rinse.	Qurǵaq terige massajdańyz, sý qosyp emýlsııalańyz, shaıyńyz.	Cleansing, soothing, makeup removal, moisturizing, nourishing	Tazartý, tynyshtandyrý, makııajdy ketirý, ylǵaldandyrý, qorektendirý
92	BEPLAIN Лосьон для лица с ромашкой	Water, Glycerin, Caprylic/Capric Triglyceride, Ethylhexyl Stearate, Polyglyceryl-3 Methylglucose Distearate, Butylene Glycol, 1, 2-Hexanediol, Anthemis Nobilis Flower Ехtrасt, Sodium Stearoyl Glutamate, Ammonium Acryloyldimethyltaurate/Beheneth-25 Меthасrуlаtе Crosspolymer, Ammonium Acryloyldimethyltaurate/VP Copolymer, Dipropylene Glycol, Eclipta Prostrata Leaf Ехtrасt, Laminaria Japonica Ехtrасt, Soualane, Ethylhexylglycerin, Propanediol, Sodium Hyaluronate, Citric Acid, Disodium EDTA, Fructoougosaccharides, Hydrogenated Lecithin, Allantoin, Beta-Glucan, Саmеlliа Japonica Seed Oil, Macadamia Integrifolia Seed Oil, Acmella Oleracea Ехtrасt, Amaranthus Caudatus Seed Ехtrасt, Ulmus Davidiana Root Ехtrасt, Centella Asiatica Ехtrасt, Ficus Carica (Fig) Fruit Ехtrасt, Hydrolyzed Нуaluronic Acid, Pentylene Glycol, Ceramide NP, Sodium Hyaluronate Crosspolymer, Tocopherol, Hyaluronic Acid, Hydrolyzed Sodium Hyaluronate	Невесомый балансирующий лосьон с 71% экстракта цветка французской ромашки и гиалуроновой кислотой длительно успокаивает и увлажняет кожу. Известная восстанавливающими свойствами, французская ромашка помогает справиться с раздражением. Экстракт центеллы азиатской и аллантоин помогают укрепить и успокоить кожу. Церамид укрепляет защитный барьер кожи. Регулирует оптимальный для кожи кислотно-щелочной баланс 5.5. Кожа напитана, тон лица становится ровным и сияющим. Без отдушек, искусственных красителей. Подходит для всех типов кожи. beplain — забота о коже и природе.	Нанесите на кожу любимый тонер. Используйте лосьон после сыворотки в зависимости от вашего ухода.	Увлажнение, питание	3	3	5	12453	\N	/static/cosmetics/BEPLAIN Chamomile pH-Balanced Lotion.webp	100	BEPLAIN Chamomile pH-Balanced Lotion	BEPLAIN Chamomile pH-Teńdestirilgen Losony	Water, Glycerin, Caprylic/Capric Triglyceride, Ethylhexyl Stearate, Polyglyceryl-3 Methylglucose Distearate, Butylene Glycol, 1, 2-Hexanediol, Anthemis Nobilis Flower Ехtrасt, Sodium Stearoyl Glutamate, Ammonium Acryloyldimethyltaurate/Beheneth-25 Меthасrуlаtе Crosspolymer, Ammonium Acryloyldimethyltaurate/VP Copolymer, Dipropylene Glycol, Eclipta Prostrata Leaf Ехtrасt, Laminaria Japonica Ехtrасt, Soualane, Ethylhexylglycerin, Propanediol, Sodium Hyaluronate, Citric Acid, Disodium EDTA, Fructoougosaccharides, Hydrogenated Lecithin, Allantoin, Beta-Glucan, Саmеlliа Japonica Seed Oil, Macadamia Integrifolia Seed Oil, Acmella Oleracea Ехtrасt, Amaranthus Caudatus Seed Ехtrасt, Ulmus Davidiana Root Ехtrасt, Centella Asiatica Ехtrасt, Ficus Carica (Fig) Fruit Ехtrасt, Hydrolyzed Нуaluronic Acid, Pentylene Glycol, Ceramide NP, Sodium Hyaluronate Crosspolymer, Tocopherol, Hyaluronic Acid, Hydrolyzed Sodium Hyaluronate	Water, Glycerin, Caprylic/Capric Triglyceride, Ethylhexyl Stearate, Polyglyceryl-3 Methylglucose Distearate, Butylene Glycol, 1, 2-Hexanediol, Anthemis Nobilis Flower Ехtrасt, Sodium Stearoyl Glutamate, Ammonium Acryloyldimethyltaurate/Beheneth-25 Меthасrуlаtе Crosspolymer, Ammonium Acryloyldimethyltaurate/VP Copolymer, Dipropylene Glycol, Eclipta Prostrata Leaf Ехtrасt, Laminaria Japonica Ехtrасt, Soualane, Ethylhexylglycerin, Propanediol, Sodium Hyaluronate, Citric Acid, Disodium EDTA, Fructoougosaccharides, Hydrogenated Lecithin, Allantoin, Beta-Glucan, Саmеlliа Japonica Seed Oil, Macadamia Integrifolia Seed Oil, Acmella Oleracea Ехtrасt, Amaranthus Caudatus Seed Ехtrасt, Ulmus Davidiana Root Ехtrасt, Centella Asiatica Ехtrасt, Ficus Carica (Fig) Fruit Ехtrасt, Hydrolyzed Нуaluronic Acid, Pentylene Glycol, Ceramide NP, Sodium Hyaluronate Crosspolymer, Tocopherol, Hyaluronic Acid, Hydrolyzed Sodium Hyaluronate	Balanced lotion with chamomile extract calms and hydrates.	Túımeda syǵyndysy bar teńdestirilgen loson tynyshtandyrady jáne ylǵaldandyrady.	Apply after toner/serum.	Tonerden/sarysýdan keıin jaǵyńyz.	Moisturizing, nourishing	Ylǵaldandyrý, qorektendirý
\.


--
-- TOC entry 5165 (class 0 OID 86187)
-- Dependencies: 249
-- Data for Name: legal_policies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.legal_policies (legal_policies_id, language, content, last_updated) FROM stdin;
3	en	# PRIVACY POLICY\n\n## 1. GENERAL PROVISIONS\n\n1.1. This Privacy Policy (hereinafter referred to as the "Policy") defines the procedure for processing and protecting the personal data of users of the Kutu mobile application (hereinafter referred to as the "App").\n\n1.2. The owner and operator of the App is Kutu (hereinafter referred to as the "Company", "We"), registered in the Republic of Kazakhstan.\n\n1.3. By using the App, you agree to the terms of this Privacy Policy. If you do not agree with any provisions of this Policy, please do not use the App.\n\n1.4. We reserve the right to make changes to this Policy. All changes take effect from the moment they are published in the App. We recommend regularly checking this page for updates.\n\n## 2. WHAT DATA WE COLLECT\n\n### 2.1. Personal data upon registration:\n- Email address\n- Account creation date\n- Unique user identifier\n\n### 2.2. Photographs:\n- Photographs of facial skin uploaded by you for analysis\n- Date and time of photo uploads\n- Analysis results obtained using computer vision technology\n\n### 2.3. App usage data:\n- History of requests and analyses\n- Viewed articles and recommendations\n- Saved results and recommendations\n- Interaction with the App interface\n\n### 2.4. Technical data:\n- Device type and model\n- Operating system version\n- App version\n- Interface language\n- Information about crashes and errors in the App\n\n### 2.5. Data from third parties:\n- Advertising identifiers (to display relevant ads)\n\n## 3. PURPOSES OF DATA PROCESSING\n\nWe use the collected data for the following purposes:\n\n### 3.1. Service provision:\n- Analyzing skin photographs using computer vision algorithms\n- Providing personalized skin care recommendations\n- Saving the history of analyses and results\n- Sending notifications about new features and recommendations\n\n### 3.2. App improvement:\n- Analyzing the usage of App features\n- Improving image analysis algorithms\n- Fixing bugs and improving performance\n- Developing new features\n\n### 3.3. Communication:\n- Sending technical notifications\n- Responding to customer support inquiries\n- Informing about changes to the Policy or Terms of Use\n\n### 3.4. Advertising:\n- Displaying relevant advertisements within the App\n- Analyzing the effectiveness of advertising campaigns\n\n### 3.5. Security:\n- Preventing fraud\n- Protecting against unauthorized access\n- Complying with legal requirements\n\n## 4. STORAGE AND PROCESSING OF PHOTOGRAPHS\n\n### 4.1. Storage location:\n- The photographs you upload are stored on the Company's secure servers.\n- Servers are located in data centers that comply with strict security standards.\n\n### 4.2. Purposes of storing photographs:\n- Allowing you to view your analysis history\n- Tracking the progress of your skin condition\n- Improving the accuracy of computer vision algorithms\n- Providing personalized recommendations\n\n### 4.3. Use of photographs:\n- Your photographs are used exclusively to provide you with the App's services.\n- We do NOT share your photographs with third parties without your explicit consent.\n- Photographs may be used in an anonymized form to train machine learning algorithms.\n\n### 4.4. Retention period:\n- Photographs are stored for as long as you use the App.\n- Upon deletion of your account, all your photographs will be permanently deleted within 30 days.\n\n## 5. PROCESSING OF MINORS' DATA\n\n5.1. The Kutu App is intended for users aged 14 and older.\n\n5.2. If you are between 14 and 18 years old, you may only use the App with the consent of your parents or legal guardians.\n\n5.3. We do not knowingly collect personal data from children under 14. If we become aware that we have received personal data from a child under 14, we will take immediate steps to delete such information.\n\n5.4. If you are a parent or legal guardian and discover that your child under 14 has provided us with personal data, please contact us to have this data deleted.\n\n## 6. ANALYTICS AND COOKIES\n\n### 6.1. Local analytics:\n- We use our own analytics tools that operate locally.\n- App usage data is not shared with third-party analytics services.\n- All analytical information is stored securely on our servers.\n\n### 6.2. Cookies and similar technologies:\n- We may use cookies and similar technologies to store preferences.\n- You can manage the use of cookies in your device settings.\n\n## 7. ADVERTISING\n\n7.1. The App contains unobtrusive advertisements to support free access to the service.\n\n7.2. Advertising partners may collect the following information:\n- Device advertising identifier\n- Information about viewed ads\n- Interaction with advertisements\n\n7.3. Advertising partners operate under their own privacy policies. We recommend reviewing them separately.\n\n7.4. You can limit personalized advertising in your device settings.\n\n## 8. DATA SHARING WITH THIRD PARTIES\n\n### 8.1. We do NOT sell your personal data to third parties.\n\n### 8.2. We may share data with third parties in the following cases:\n\n**With your consent:**\n- When you have explicitly authorized the data transfer.\n\n**To service providers:**\n- Hosting providers for data storage.\n- Advertising partners (in a limited scope).\n- Cloud service providers.\n\n**As required by law:**\n- When required by the legislation of the Republic of Kazakhstan.\n- To protect our rights and ensure safety.\n- When investigating fraud or security breaches.\n\n**In the event of business reorganization:**\n- In the case of a merger, acquisition, or sale of assets.\n\n### 8.3. All third parties receiving access to your data are obligated to maintain its confidentiality.\n\n## 9. INTERNATIONAL DATA TRANSFER\n\n9.1. Your data may be transferred to and processed in countries outside the Republic of Kazakhstan.\n\n9.2. We take appropriate measures to ensure an adequate level of protection during international data transfers.\n\n9.3. By using the App, you consent to such data transfers.\n\n## 10. DATA SECURITY\n\n### 10.1. Security measures:\n\n**Technical measures:**\n- Data encryption during transmission (SSL/TLS).\n- Data encryption at rest.\n- Secure servers with a multi-level security system.\n- Regular data backups.\n- Intrusion detection and prevention systems.\n\n**Organizational measures:**\n- Restricted access to personal data.\n- Employee training on privacy and security.\n- Regular security audits.\n- Information security policies.\n\n### 10.2. Your responsibility:\n- Maintain the confidentiality of your account credentials.\n- Use a strong password.\n- Do not share access to your account with third parties.\n- Notify us immediately of any suspicious activity.\n\n### 10.3. Limitations:\nDespite our best efforts, no method of data transmission or storage is 100% secure. We cannot guarantee the absolute security of your data.\n\n## 11. DATA RETENTION PERIOD\n\n### 11.1. We retain your personal data:\n- As long as you actively use the App.\n- As long as necessary to fulfill the purposes outlined in this Policy.\n- As long as required by law.\n\n### 11.2. After account deletion:\n- Personal data is deleted within 30 days.\n- Certain data may be retained longer if required by law.\n- Anonymized data may be kept for statistical purposes and service improvement.\n\n## 12. YOUR RIGHTS\n\nIn accordance with the legislation of the Republic of Kazakhstan, you have the following rights:\n\n### 12.1. Right to access:\n- You may request information about what data we hold about you.\n- You may obtain a copy of your personal data.\n\n### 12.2. Right to rectification:\n- You can correct inaccurate or incomplete data.\n- You can update your information in your profile settings.\n\n### 12.3. Right to erasure:\n- You may request the deletion of your personal data.\n- You can delete your account at any time via the App settings.\n\n### 12.4. Right to restrict processing:\n- You may request a restriction on the processing of your data in certain circumstances.\n\n### 12.5. Right to object:\n- You can object to the processing of your data for specific purposes.\n\n### 12.6. Right to data portability:\n- You may request the transfer of your data in a structured, machine-readable format.\n\n### 12.7. Right to withdraw consent:\n- You can withdraw your consent to data processing at any time.\n\n### 12.8. How to exercise your rights:\nTo exercise your rights, please contact us at: zhakupbekovadiana1@gmail.com\nWe will respond to your request within 30 days.\n\n## 13. MEDICAL DISCLAIMER\n\n### 13.1. IMPORTANT:\n**The Kutu App is NOT a medical device and does NOT provide medical services.**\n\n### 13.2. Our App:\n- Provides general skin care recommendations.\n- Uses computer vision to analyze skin conditions.\n- Offers informative articles and tips.\n- Serves as an additional tool for your skincare routine.\n\n### 13.3. Our App does NOT:\n- Make medical diagnoses.\n- Replace a consultation with a dermatologist or doctor.\n- Provide medical treatment for skin diseases.\n- Serve as a diagnostic tool for serious skin conditions.\n\n### 13.4. Recommendations:\n- Always consult a qualified medical professional regarding any skin problems.\n- Do not use the App to diagnose or treat medical conditions.\n- If you experience unusual symptoms, consult a doctor immediately.\n- Analysis results are strictly advisory.\n\n### 13.5. Limitation of liability:\nWe are not responsible for any decisions you make based on the information obtained through the App.\n\n## 14. CHANGES TO THE PRIVACY POLICY\n\n14.1. We may update this Privacy Policy from time to time.\n\n14.2. We will notify you of material changes using one of the following methods:\n- An in-app notification.\n- An email notification.\n- A banner upon logging into the App.\n\n14.3. The date of the last update is indicated at the top of the document.\n\n14.4. Your continued use of the App after changes have been made constitutes your acceptance of the updated Policy.\n\n## 15. CONTACT INFORMATION\n\nIf you have any questions, comments, or complaints regarding this Privacy Policy or the processing of your personal data, please contact us:\n\n**Kutu**  \nRepublic of Kazakhstan  \nEmail: zhakupbekovadiana1@gmail.com  \nSupport Service: KutuBot Telegram\n\n## 16. DISPUTE RESOLUTION\n\n16.1. All disputes arising in connection with this Policy shall be resolved through negotiations.\n\n16.2. If a dispute cannot be resolved through negotiations, it shall be subject to consideration in accordance with the legislation of the Republic of Kazakhstan.\n\n16.3. This Policy and all related matters are governed by the legislation of the Republic of Kazakhstan.\n\n---\n\n**Last updated:** February 03, 2026\n\nBy using the Kutu App, you confirm that you have read, understood, and agree to this Privacy Policy.\n	2026-05-05 16:19:22.590044
4	kk	# QŪPIYALYLYQ SAYASATY\n\n## 1. JALPY EREJELER\n\n1.1. Osy Qūpiyalylyq sayasaty (būdan äri – «Sayasat») Kutu mobil'di qosymşasy (būdan äri – «Qosymşa») paidalanyuşylarynyñ derbes derekterin öñdeu jäne qorğau tärtibin aiyqyndaidy.\n\n1.2. Qosymşanyñ iesi jäne operatory Qazaqstan Respublikasynda tirkelgen Kutu (būdan äri – «Kompaniya», «Biz») bolyp tabylady.\n\n1.3. Qosymşany paidalanu arqyly siz osy Qūpiyalylyq sayasatynyñ şarttarymen kelisesiz. Eger siz osy Sayasattyñ kez kelgen erejesimen kelispeseñiz, Qosymşany paidalanbauyñyzdy sūraimyz.\n\n1.4. Biz osy Sayasatqa özgerister engizu qūqyğyn özimizde qaldyramyz. Barlyq özgerister Qosymşada jariyalanğan sätten bastap küşine enedi. Osy betti jañartularğa ünemı teksereuñizdi ūsynamyz.\n\n## 2. QANDAİ DEREKTERDİ JİNAİMZ\n\n### 2.1. Tirkelu kezindegi derbes derekter:\n- Elektrondyq poşta mekenjaiy (email)\n- Tirkelgi qūrylğan kün\n- Paidalanyuşynyñ biregei identifikatory\n\n### 2.2. Fotosüretter:\n- Taldau üşin siz jüktegen bet terisiniñ fotosüretteri\n- Fotosüretterdi jükteu küni men uaqyty\n- Komp'yuterlik köru tehnologiyasynyñ kömegimen alynğan taldau nätijeleri\n\n### 2.3. Qosymşany paidalanu turaly derekter:\n- Sūraular men taldaular tarihy\n- Qaralğan maqalalar men ūsynystar\n- Saqtalğan nätijeler men ūsynystar\n- Qosymşa interfeisimen özara ärekettesu\n\n### 2.4. Tehnikalyq derekter:\n- Qūrylğynyñ türi jäne modeli\n- Operatsiyalyq jüieniñ nūsqasy\n- Qosymşanyñ nūsqasy\n- İnterfeis tili\n- Qosymşa jūmysyndağy aqqaular men qateler turaly aqparat\n\n### 2.5. Üşinşi tūlğalardan alynğan derekter:\n- Jarnamalyq identifikatorlar (özekti jarnamany körsetu üşin)\n\n## 3. DEREKTERDİ ÖÑDEU MAQSATTARY\n\nBiz jinalğan derekterdi kelesi maqsattarda paidalanamyz:\n\n### 3.1. Qyzmetter körsetu:\n- Komp'yuterlik köru algoritmderin paidalana otyryp, teri fotosüretterin taldau\n- Terini kütuge arnalğan derbextendirilgen ūsynystar beru\n- Taldaular men nätijeler tarihyn saqtau\n- Jaña funktsiyalar men ūsynystar turaly habarlamalar jiberu\n\n### 3.2. Qosymşany jaqsartu:\n- Qosymşa funktsiyalaryn paidalanudy taldau\n- Beineni taldau algoritmderin jaqsartu\n- Qatelerdi tüzetu jäne önimdilikti jaqsartu\n- Jaña funktsiyalardy äzirleu\n\n### 3.3. Kommunikatsiya:\n- Tehnikalyq habarlamalar jiberu\n- Qoldau qyzmetiniñ sūraualaryna jauap beru\n- Sayasattağy nemese Paidalanu şarttaryndağy özgerister turaly aqparat beru\n\n### 3.4. Jarnama:\n- Qosymşada özekti jarnamany körsetu\n- Jarnamalyq naqandardyñ tiimdiligin taldau\n\n### 3.5. Qauipsizdik:\n- Alayaqtyqtyñ aldyn alu\n- Rūqsatsyz qol jetkizuden qorğau\n- Zañnamany saqtau\n\n## 4. FOTOSÜRETTERDİ SAQTAU JÄNE ÖÑDEU\n\n### 4.1. Saqtau orny:\n- Siz jüktegen fotosüretter Kompaniyanyn qorğalğan serverlerinde saqtalady\n- Serverler qauipsizdik standarttaryn saqtaityn derekter ortalyqtarynda ornalasqan\n\n### 4.2. Fotosüretterdi saqtau maqsattary:\n- Taldau tarihyn köru mümkindigin ūsynu\n- Teri jağdaiynyñ progressesin baqylau\n- Komp'yuterlik köru algoritmderiniñ dälidligin jaqsartu\n- Derbextendirilgen ūsynystar beru\n\n### 4.3. Fotosüretterdi paidalanu:\n- Sizdiñ fotosüretteriñiz tek Qosymşa qyzmetterin körsetu üşin ğana paidalanylady\n- Biz sizdiñ aiyqyn kelisimiñizsiz fotosüretteriñizdi üşinşi tūlğalarğa BERMEİMİZ\n- Fotosüretter maşinalyq oqytu algoritmderin oqytu üşin anonimdendirilgen türde paidalanyluy mümkin\n\n### 4.4. Saqtau merzimi:\n- Fotosüretter siz Qosymşany paidalanğan uaqytqa deiin saqtalady\n- Tirkelgini joiğan kezde barlyq fotosüretteriñiz 30 kün işinde joiylady\n\n## 5. KÄMELETKE TOLMAĞANDARDYÑ DEREKTERİN ÖÑDEU\n\n5.1. Kutu qosymşasy 14 jasqa tolğan jäne ondan asqan paidalanyuşylarğa arnalğan.\n\n5.2. Eger siz 14 pen 18 jas aralyğynda bolsañyz, Qosymşany tek ata-anañyzdyñ nemese zañdy öikilderiñizdiñ kelisimimen ğana paidalana alasyz.\n\n5.3. Biz 14 jasqa tolmağan balalardyñ derbes derekterin ädeiilep jinaimaimyz. Eger bizge 14 jasqa tolmağan balanyñ derbes derekteri alynğany belgili bolsa, biz ol aqparatty joiu üşin dereu şaralar qabyldaimyz.\n\n5.4. Eger siz ata-ana nemese zañdy öikil bolsañyz jäne 14 jasqa tolmağan balañyz bizge derbes derekterdi bergenin baiqasañyz, osy derekterdi joiu üşin bizben bailanysuyñyzdy sūraimyz.\n\n## 6. ANALİTİKA JÄNE COOKİE FAİYLDARY\n\n### 6.1. Lokaldy analitika:\n- Biz lokaldy türde jūmys isteitin öz analitika qūraldarymyzdy paidalanamyz\n- Qosymşany paidalanu turaly derekter böten analitika qyzmetterine berilmeidi\n- Barlyq analitikalyq aqparat bizdiñ serverlerde saqtalady\n\n### 6.2. Cookie faiyldary jäne ūqsas tehnologiyalar:\n- Biz baptauulardy saqtau üşin cookie faiyldaryn jäne ūqsas tehnologiyalardy paidalana alamyz\n- Siz qūrylğyñyzdyñ baptauularynda cookie faiyldaryn paidalanudy basqara alasyz\n\n## 7. JARNAMA\n\n7.1. Serviske tegin qol jetkizudi qoldau üşin Qosymşada kedergi keltirmeitin jarnama bar.\n\n7.2. Jarnamalyq seriktester kelesi aqparatty jinauy mümkin:\n- Qūrylğynyñ jarnamalyq identifikatory\n- Qaralğan jarnama turaly aqparat\n- Jarnamalyq habarlandyrularmen özara ärekettesu\n\n7.3. Jarnamalyq seriktester öz qūpiyalylyq sayasattaryn paidalanady. Olarmen bölek tanysuyñyzdy ūsynamyz.\n\n7.4. Siz qūrylğyñyzdyñ baptauularynda derbextendirilgen jarnamany şektei alasyz.\n\n## 8. DEREKTERDİ ÜŞİNŞİ TŪLĞALARĞA BERU\n\n### 8.1. Biz sizdiñ derbes derekteriñizdi üşinşi tūlğalarğa SATPAİMYZ.\n\n### 8.2. Biz derekterdi üşinşi tūlğalarğa kelesi jağdailarda beruimiz mümkin:\n\n**Sizdiñ kelisimiñizben:**\n- Siz derekterdi beruge aiyqyn rūqsat bergen kezde.\n\n**Qyzmet körsetuşilerge:**\n- Derekterdi saqtau üşin hosting-provaiderlerge.\n- Jarnamalyq seriktesterge (şektueli kölemde).\n- Būlttyq qyzmet körsetuşilerge.\n\n**Zañ talabyna säikes:**\n- Būl Qazaqstan Respublikasynyñ zañnamasymen talap etilgen kezde.\n- Bizdiñ qūqyqtarymyz ben qauipsizdigimizdi qorğau üşin.\n- Alayaqtyqty nemese qauipsizdikti būzudy tergeu kezinde.\n\n**Biznesti qaita ūiymdastyrğanda:**\n- Biriğu, jutylu nemese aktivterdi satu jağdaiynda.\n\n### 8.3. Sizdiñ derekteriñizge qol jetkizetin barlyq üşinşi taraptar olardyñ qūpiyalylyğyn saqtauğa mindetti.\n\n## 9. DEREKTERDİ HALYQARALYQ TASYMALDAU\n\n9.1. Sizdiñ derekteriñiz Qazaqstan Respublikasynan tys elderge berilui jäne öñdelui mümkin.\n\n9.2. Biz derekterdi halyqaralyq tasymaldau kezinde qorğaunyñ jatqiliqti deñgeiin qamtamasyz etu üşin şaralar qabyldaimyz.\n\n9.3. Qosymşany paidalanu arqyly siz derekterdiñ osyndai tasymalyna kelisesiz.\n\n## 10. DEREKTER QAUİPSİZDİGİ\n\n### 10.1. Qauipsizdik şaralary:\n\n**Tehnikalyq şaralar:**\n- Derekterdi tasymaldau kezindegi şifrleü (SSL/TLS).\n- Derekterdi saqtau kezindegi şifrleü.\n- Köp deñgeili qauipsizdik jüiesi bar qorğalğan serverler.\n- Tūraqty rezervtik köşirmeler.\n- Şabuylardy anqyqtau jäne aldyn alu jüieleri.\n\n**Ūiymdastyrulşylyq şaralar:**\n- Derbes derekterge şekteuli qol jetkizu.\n- Qyzmetkerlerdi qūpiyalylyq mäselelerine oqytu.\n- Tūraqty qauipsizdik auditі.\n- Aqparattyq qauipsizdik sayasattary.\n\n### 10.2. Sizdiñ jauapkerşiligiñiz:\n- Tirkelgiñizdiñ derekteriniñ qūpiyalylyğyn saqtañyz.\n- Senimdi qūpiyasözdi paidalanyñyz.\n- Tirkelgiñizge qol jetkizudi üşinşi tūlğalarğa bermeñiz.\n- Kez kelgen küdikti is-äreketter turaly bizge habarlañyz.\n\n### 10.3. Şektueler:\nBarlyq küş-jigerimizge qaramastan, derekterdi tasymaldau nemese saqtau ädisteriniñ eşqaisysy 100% qauipsiz bolyp tabylmaidy. Biz sizdiñ derekteriñizdiñ absolyuttik qauipsizdigine kepildik bere almaimyz.\n\n## 11. DEREKTERDİ SAQTAU MERZİMİ\n\n### 11.1. Biz sizdiñ derbes derekteriñizdi saqtaimyz:\n- Siz Qosymşany belsendi paidalanğan uaqytta.\n- Būl osy Sayasatta körsetilgen maqsattarğa jetu üşin qajet bolğan uaqytta.\n- Būl zañnamamen talap etilgen uaqytta.\n\n### 11.2. Tirkelgini joiğannan keiyn:\n- Derbes derekter 30 kün işinde joiylady.\n- Keibiri derekter, eger zañmen talap etilse, ūzağyraq saqtaluy mümkin.\n- Anonimdendirilgen derekter statistika jäne qyzmetti jaqsartu üşin paidalanyluy mümkin.\n\n## 12. SİZDİÑ QŪQYQTARYÑYZ\n\nQazaqstan Respublikasynyñ zañnamasyna säikes sizdiñ kelesi qūqyqtaryñyz bar:\n\n### 12.1. Qol jetkizu qūqyğy:\n- Siz bizde qandai derekteriñiz saqtalğany turaly aqparat sūraialasyz.\n- Siz derbes derekteriñizdiñ köşirmesin ala alasyz.\n\n### 12.2. Tüzetu qūqyğy:\n- Siz däl emes nemese tolyq emes derekterdi tüzeta alasyz.\n- Siz profil' baptauularynda öz aqparatyñyzdy jañarta alasyz.\n\n### 12.3. Joiu qūqyğy:\n- Siz derbes derekteriñizdi joiudy sūraialasyz.\n- Siz kez kelgen uaqytta Qosymşa baptauulary arqyly tirkelgiñizdi joia alasyz.\n\n### 12.4. Öñdeudi şekteü qūqyğy:\n- Siz belgili bir jağdailarda derekteriñizdi öñdeudi şekteüdi sūraialasyz.\n\n### 12.5. Qarsylyq bildiru qūqyğy:\n- Siz derekteriñizdi belgili bir maqsattarda öñdeuge qarsylyq bildire alasyz.\n\n### 12.6. Derekterdi tasymaldaushylyq qūqyğy:\n- Siz derekteriñizdi qūrylymdalğan, maşinalyq oqylatyn formatta berudi sūraialasyz.\n\n### 12.7. Kelisimdi qaiytap alu qūqyğy:\n- Siz derekterdi öñdeuge bergen kelisimiñizdi kez kelgen uaqytta qaiytap ala alasyz.\n\n### 12.8. Öz qūqyqtaryñyzdy qalai iske asyruğa bolady:\nQūqyqtaryñyzdy iske asyru üşin bizben kelesi mekenjai boiynşa bailanysyñyz: zhakupbekovadiana1@gmail.com\nBiz sizdiñ sūrauyñyzğa 30 kün işinde jauap beremiz.\n\n## 13. MEDİTSİNALYQ JAUAPKERŞİLİKTEN BAS TARTU\n\n### 13.1. MAÑYZDY:\n**Kutu qosymşasy meditsinalyq qūrylğy EMES jäne meditsinalyq qyzmetter KÖRSETPEİDİ.**\n\n### 13.2. Bizdiñ Qosymşa:\n- Terini kütuge qatysty jalpy ūsynystar beredi.\n- Teri jağdaiyn taldau üşin komp'yuterlik körudi paidalanady.\n- Aqparattyq maqalalar men keñester ūsynady.\n- Terini kütuge arnalğan qosymşa qūral bolyp tabylady.\n\n### 13.3. Bizdiñ Qosymşa:\n- Meditsinalyq diagnozdar qoimaidy.\n- Dermatolog nemese därigerdiñ keñesin almastyrmaidy.\n- Teri aurularyn emdeudi ūsynbaidy.\n- Kürdeli teri aurularyn diagnozdauğa arnalmağan.\n\n### 13.4. Ūsynystar:\n- Teri mäseleleri kezinde ärqaşan bilikti meditsina mamanymen keñesiñiz.\n- Qosymşany aurulardy diagnozdau nemese emdeu üşin paidalanbañyz.\n- Üirenşikti emes simptomdar paida bolğan jağdaida dereu därigerge qaralyñyz.\n- Taldau nätijeleri tek ūsynymdyq sipatqa ie.\n\n### 13.5. Jauapkerşilikti şekteü:\nBiz Qosymşa arqyly alynğan aqparat negizinde siz qabyldağan kez kelgen şeşimder üşin jauapty emespiz.\n\n## 14. QŪPİYALYLYQ SAYASATYNDAĞY ÖZGERİSTER\n\n14.1. Biz uaqyt öte kele osy Qūpiyalylyq sayasatyn jañartyp tūruymyz mümkin.\n\n14.2. Eleuli özgerister turaly biz sizdi kelesi täsilderdiñ birimen habardar etemiz:\n- Qosymşadağy habarlama.\n- Elektrondyq poşta arqyly habarlama.\n- Qosymşağa kirgen kezdegi banner.\n\n14.3. Soñğy jañartylğan kün qūjattyñ basynda körsetilgen.\n\n14.4. Özgerister engizilgennen keiyn Qosymşany odan äri paidalanuyñyz sizdiñ jañartylğan Sayasatpen kelisetiniñizdi bildiredi.\n\n## 15. BAİLANYS AQPARATY\n\nOsy Qūpiyalylyq sayasatyna nemese derbes derekteriñizdi öñdeuge qatysty sūraqtaryñyz, tüsindirmeleriñiz nemese şağymdaryñyz bolsa, bizben bailanysyñyz:\n\n**Kutu**  \nQazaqstan Respublikasy  \nEmail: kutu.app.services@gmail.com\n\n## 16. DAULARDY ŞEŞU\n\n16.1. Osy Sayasatqa bailanysty tuwyndağan barlyq daular kelissözder arqyly şeşiledi.\n\n16.2. Eger dau kelissözder arqyly şeşilmese, ol Qazaqstan Respublikasynyñ zañnamasyna säikes qaraluy tiis.\n\n16.3. Osy Sayasatqa jäne barlyq bailanysty maselelerge Qazaqstan Respublikasynyñ zañnamasy qoldanylady.\n\n---\n\n**Soñğy jañartylu:** 2026 jylğy 05 mamyr\n\nKutu qosymşasyn paidalanu arqyly siz osy Qūpiyalylyq sayasatyn oqyp, tüsingeninizdi jäne onymen kelisetiniñizdi rastaisyñyz.\n	2026-05-05 16:19:22.590044
1	ru	# ПОЛИТИКА КОНФИДЕНЦИАЛЬНОСТИ\n\n## 1. ОБЩИЕ ПОЛОЖЕНИЯ\n\n1.1. Настоящая Политика конфиденциальности (далее – «Политика») определяет порядок обработки и защиты персональных данных пользователей мобильного приложения Kutu (далее – «Приложение»).\n\n1.2. Владельцем и оператором Приложения является Kutu (далее – «Компания», «Мы»), зарегистрированный в Республике Казахстан.\n\n1.3. Используя Приложение, вы соглашаетесь с условиями настоящей Политики конфиденциальности. Если вы не согласны с какими-либо положениями данной Политики, пожалуйста, не используйте Приложение.\n\n1.4. Мы оставляем за собой право вносить изменения в настоящую Политику. Все изменения вступают в силу с момента их публикации в Приложении. Мы рекомендуем регулярно проверять данную страницу на предмет обновлений.\n\n## 2. КАКИЕ ДАННЫЕ МЫ СОБИРАЕМ\n\n### 2.1. Персональные данные при регистрации:\n\n- Адрес электронной почты (email)\n- Дата создания учетной записи\n- Уникальный идентификатор пользователя\n\n### 2.2. Фотографии:\n\n- Фотографии кожи лица, загруженные вами для анализа\n- Дата и время загрузки фотографий\n- Результаты анализа, полученные с помощью технологии компьютерного зрения\n\n### 2.3. Данные об использовании Приложения:\n\n- История запросов и анализов\n- Просмотренные статьи и рекомендации\n- Сохраненные результаты и рекомендации\n- Взаимодействие с интерфейсом Приложения\n\n### 2.4. Технические данные:\n\n- Тип и модель устройства\n- Версия операционной системы\n- Версия Приложения\n- Язык интерфейса\n- Информация о сбоях и ошибках в работе Приложения\n\n### 2.5. Данные от третьих лиц:\n\n- Рекламные идентификаторы (для показа релевантной рекламы)\n\n## 3. ЦЕЛИ ОБРАБОТКИ ДАННЫХ\n\nМы используем собранные данные для следующих целей:\n\n### 3.1. Предоставление услуг:\n\n- Анализ фотографий кожи с использованием алгоритмов компьютерного зрения\n- Предоставление персонализированных рекомендаций по уходу за кожей\n- Сохранение истории анализов и результатов\n- Отправка уведомлений о новых функциях и рекомендациях\n\n### 3.2. Улучшение Приложения:\n\n- Анализ использования функций Приложения\n- Улучшение алгоритмов анализа изображений\n- Исправление ошибок и улучшение производительности\n- Разработка новых функций\n\n### 3.3. Коммуникация:\n\n- Отправка технических уведомлений\n- Ответы на запросы в службу поддержки\n- Информирование об изменениях в Политике или Условиях использования\n\n### 3.4. Реклама:\n\n- Показ релевантной рекламы в Приложении\n- Анализ эффективности рекламных кампаний\n\n### 3.5. Безопасность:\n\n- Предотвращение мошенничества\n- Защита от несанкционированного доступа\n- Соблюдение законодательства\n\n## 4. ХРАНЕНИЕ И ОБРАБОТКА ФОТОГРАФИЙ\n\n### 4.1. Место хранения:\n\n- Загруженные вами фотографии сохраняются на защищенных серверах Компании\n- Серверы расположены в дата-центрах с соблюдением стандартов безопасности\n\n### 4.2. Цели хранения фотографий:\n\n- Предоставление возможности просмотра истории анализов\n- Отслеживание прогресса состояния кожи\n- Улучшение точности алгоритмов компьютерного зрения\n- Предоставление персонализированных рекомендаций\n\n### 4.3. Использование фотографий:\n\n- Ваши фотографии используются исключительно для предоставления вам услуг Приложения\n- Мы НЕ передаем ваши фотографии третьим лицам без вашего явного согласия\n- Фотографии могут использоваться в обезличенном виде для обучения алгоритмов машинного обучения\n\n### 4.4. Срок хранения:\n\n- Фотографии хранятся до тех пор, пока вы используете Приложение\n- При удалении учетной записи все ваши фотографии будут удалены в течение 30 дней\n\n## 5. ОБРАБОТКА ДАННЫХ НЕСОВЕРШЕННОЛЕТНИХ\n\n5.1. Приложение Kutu предназначено для пользователей в возрасте от 14 лет и старше.\n\n5.2. Если вам от 14 до 18 лет, вы можете использовать Приложение только с согласия родителей или законных представителей.\n\n5.3. Мы сознательно не собираем персональные данные детей младше 14 лет. Если нам станет известно, что мы получили персональные данные ребенка младше 14 лет, мы предпримем меры для удаления такой информации.\n\n5.4. Если вы являетесь родителем или законным представителем и обнаружили, что ваш ребенок младше 14 лет предоставил нам персональные данные, пожалуйста, свяжитесь с нами для удаления этих данных.\n\n## 6. АНАЛИТИКА И ФАЙЛЫ COOKIE\n\n### 6.1. Локальная аналитика:\n\n- Мы используем собственные инструменты аналитики, которые работают локально\n- Данные об использовании Приложения не передаются сторонним сервисам аналитики\n- Вся аналитическая информация хранится на наших серверах\n\n### 6.2. Файлы cookie и похожие технологии:\n\n- Мы можем использовать файлы cookie и похожие технологии для хранения настроек\n- Вы можете управлять использованием cookie в настройках вашего устройства\n\n## 7. РЕКЛАМА\n\n7.1. В Приложении присутствует ненавязчивая реклама для поддержки бесплатного доступа к сервису.\n\n7.2. Рекламные партнеры могут собирать следующую информацию:\n\n- Рекламный идентификатор устройства\n- Информацию о просмотренной рекламе\n- Взаимодействие с рекламными объявлениями\n\n7.3. Рекламные партнеры используют собственные политики конфиденциальности. Мы рекомендуем ознакомиться с ними отдельно.\n\n7.4. Вы можете ограничить персонализированную рекламу в настройках вашего устройства.\n\n## 8. ПЕРЕДАЧА ДАННЫХ ТРЕТЬИМ ЛИЦАМ\n\n### 8.1. Мы НЕ продаем ваши персональные данные третьим лицам.\n\n### 8.2. Мы можем передавать данные третьим лицам в следующих случаях:\n\n**С вашего согласия:**\n\n- Когда вы явно разрешили передачу данных\n\n**Поставщикам услуг:**\n\n- Хостинг-провайдерам для хранения данных\n- Рекламным партнерам (в ограниченном объеме)\n- Поставщикам облачных услуг\n\n**По требованию закона:**\n\n- Когда это требуется законодательством Республики Казахстан\n- Для защиты наших прав и безопасности\n- При расследовании мошенничества или нарушений безопасности\n\n**При реорганизации бизнеса:**\n\n- В случае слияния, поглощения или продажи активов\n\n### 8.3. Все третьи стороны, получающие доступ к вашим данным, обязаны соблюдать их конфиденциальность.\n\n## 9. МЕЖДУНАРОДНАЯ ПЕРЕДАЧА ДАННЫХ\n\n9.1. Ваши данные могут передаваться и обрабатываться в странах за пределами Республики Казахстан.\n\n9.2. Мы предпринимаем меры для обеспечения адекватного уровня защиты при международной передаче данных.\n\n9.3. Используя Приложение, вы соглашаетесь на такую передачу данных.\n\n## 10. БЕЗОПАСНОСТЬ ДАННЫХ\n\n### 10.1. Меры безопасности:\n\n**Технические меры:**\n\n- Шифрование данных при передаче (SSL/TLS)\n- Шифрование данных при хранении\n- Защищенные серверы с многоуровневой системой безопасности\n- Регулярные резервные копии\n- Системы обнаружения и предотвращения вторжений\n\n**Организационные меры:**\n\n- Ограниченный доступ к персональным данным\n- Обучение сотрудников вопросам конфиденциальности\n- Регулярные аудиты безопасности\n- Политики безопасности информации\n\n### 10.2. Ваша ответственность:\n\n- Сохраняйте конфиденциальность ваших учетных данных\n- Используйте надежный пароль\n- Не передавайте доступ к вашей учетной записи третьим лицам\n- Сообщайте нам о любых подозрительных действиях\n\n### 10.3. Ограничения:\n\nНесмотря на все наши усилия, ни один метод передачи или хранения данных не является на 100% безопасным. Мы не можем гарантировать абсолютную безопасность ваших данных.\n\n## 11. СРОК ХРАНЕНИЯ ДАННЫХ\n\n### 11.1. Мы храним ваши персональные данные:\n\n- Пока вы активно используете Приложение\n- Пока это необходимо для достижения целей, указанных в данной Политике\n- Пока это требуется законодательством\n\n### 11.2. После удаления учетной записи:\n\n- Персональные данные удаляются в течение 30 дней\n- Некоторые данные могут храниться дольше, если это требуется законом\n- Обезличенные данные могут использоваться для статистики и улучшения сервиса\n\n## 12. ВАШИ ПРАВА\n\nВ соответствии с законодательством Республики Казахстан вы имеете следующие права:\n\n### 12.1. Право на доступ:\n\n- Вы можете запросить информацию о том, какие данные мы о вас храним\n- Вы можете получить копию ваших персональных данных\n\n### 12.2. Право на исправление:\n\n- Вы можете исправить неточные или неполные данные\n- Вы можете обновить свою информацию в настройках профиля\n\n### 12.3. Право на удаление:\n\n- Вы можете запросить удаление ваших персональных данных\n- Вы можете удалить свою учетную запись в любое время через настройки Приложения\n\n### 12.4. Право на ограничение обработки:\n\n- Вы можете запросить ограничение обработки ваших данных в определенных случаях\n\n### 12.5. Право на возражение:\n\n- Вы можете возразить против обработки ваших данных для определенных целей\n\n### 12.6. Право на переносимость данных:\n\n- Вы можете запросить передачу ваших данных в структурированном машиночитаемом формате\n\n### 12.7. Право на отзыв согласия:\n\n- Вы можете отозвать свое согласие на обработку данных в любое время\n\n### 12.8. Как реализовать свои права:\n\nДля реализации своих прав свяжитесь с нами по адресу: [указать email службы поддержки]\n\nМы ответим на ваш запрос в течение 30 дней.\n\n## 13. ОТКАЗ ОТ МЕДИЦИНСКОЙ ОТВЕТСТВЕННОСТИ\n\n### 13.1. ВАЖНО:\n\n**Приложение Kutu НЕ является медицинским устройством и НЕ предоставляет медицинские услуги.**\n\n### 13.2. Наше Приложение:\n\n- Предоставляет общие рекомендации по уходу за кожей\n- Использует компьютерное зрение для анализа состояния кожи\n- Предлагает информационные статьи и советы\n- Служит дополнительным инструментом для ухода за кожей\n\n### 13.3. Наше Приложение НЕ:\n\n- Не ставит медицинские диагнозы\n- Не заменяет консультацию с дерматологом или врачом\n- Не предоставляет лечение заболеваний кожи\n- Не предназначено для диагностики серьезных кожных заболеваний\n\n### 13.4. Рекомендации:\n\n- Всегда консультируйтесь с квалифицированным медицинским специалистом при проблемах с кожей\n- Не используйте Приложение для диагностики или лечения заболеваний\n- При появлении необычных симптомов немедленно обратитесь к врачу\n- Результаты анализа являются лишь рекомендательными\n\n### 13.5. Ограничение ответственности:\n\nМы не несем ответственности за любые решения, принятые вами на основе информации, полученной через Приложение.\n\n## 14. ИЗМЕНЕНИЯ В ПОЛИТИКЕ КОНФИДЕНЦИАЛЬНОСТИ\n\n14.1. Мы можем время от времени обновлять настоящую Политику конфиденциальности.\n\n14.2. О существенных изменениях мы уведомим вас одним из следующих способов:\n\n- Уведомление в Приложении\n- Уведомление по электронной почте\n- Баннер при входе в Приложение\n\n14.3. Дата последнего обновления указана в начале документа.\n\n14.4. Ваше дальнейшее использование Приложения после внесения изменений означает ваше согласие с обновленной Политикой.\n\n## 15. КОНТАКТНАЯ ИНФОРМАЦИЯ\n\nЕсли у вас есть вопросы, комментарии или жалобы относительно настоящей Политики конфиденциальности или обработки ваших персональных данных, пожалуйста, свяжитесь с нами:\n\n**Kutu**  \nРеспублика Казахстан  \nEmail: kutu.app.services@gmail.com\n\n## 16. РАЗРЕШЕНИЕ СПОРОВ\n\n16.1. Все споры, возникающие в связи с настоящей Политикой, решаются путем переговоров.\n\n16.2. Если спор не может быть решен путем переговоров, он подлежит рассмотрению в соответствии с законодательством Республики Казахстан.\n\n16.3. К настоящей Политике и всем связанным вопросам применяется законодательство Республики Казахстан.\n\n---\n\n**Последнее обновление:** 05 мая 2026 г.\n\nИспользуя Приложение Kutu, вы подтверждаете, что прочитали и поняли настоящую Политику конфиденциальности и согласны с ней.	2026-05-05 11:43:50.152803
\.


--
-- TOC entry 5157 (class 0 OID 68475)
-- Dependencies: 241
-- Data for Name: likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.likes (like_id, user_id, cosmetic_id) FROM stdin;
9	12	1
10	12	56
11	12	45
12	12	50
15	37	1
16	37	3
17	38	1
\.


--
-- TOC entry 5153 (class 0 OID 68436)
-- Dependencies: 237
-- Data for Name: progress; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.progress (progress_id, mark, "time", user_id) FROM stdin;
1	82	2026-04-07 15:28:34.478893	12
67	71	2026-04-16 11:58:27.64566	12
68	76	2026-04-23 12:30:20.980596	12
69	74	2026-04-23 12:34:34.668534	37
70	82	2026-04-23 13:32:36.136631	37
71	72	2026-04-23 14:13:07.155506	37
72	82	2026-04-28 19:45:28.493562	37
73	72	2026-04-28 19:48:56.595103	37
74	82	2026-04-28 19:54:30.069734	37
75	65	2026-04-28 19:58:06.065023	37
76	72	2026-04-28 20:05:53.254029	37
77	82	2026-04-28 20:09:37.967366	37
78	82	2026-04-28 20:18:30.105116	38
79	82	2026-04-28 20:40:16.946824	37
80	73	2026-05-05 16:05:41.674916	37
26	74	2026-04-09 13:33:45.357512	12
65	82	2026-04-15 19:32:37.921278	12
\.


--
-- TOC entry 5151 (class 0 OID 50624)
-- Dependencies: 235
-- Data for Name: recommendations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.recommendations (rec_id, user_id, cosmetic_id, "time") FROM stdin;
789	12	55	2026-04-23 12:30:01.213601
790	12	24	2026-04-23 12:30:01.213601
791	12	47	2026-04-23 12:30:01.213601
792	12	41	2026-04-23 12:30:01.213601
793	12	14	2026-04-23 12:30:01.213601
794	12	57	2026-04-23 12:30:01.213601
795	12	20	2026-04-23 12:30:01.213601
796	12	21	2026-04-23 12:30:01.213601
797	12	52	2026-04-23 12:30:01.213601
798	12	88	2026-04-23 12:30:01.213601
889	37	26	2026-05-11 17:54:36.897871
890	37	33	2026-05-11 17:54:36.897871
891	37	83	2026-05-11 17:54:36.897871
892	37	91	2026-05-11 17:54:36.897871
893	37	55	2026-05-11 17:54:36.897871
894	37	32	2026-05-11 17:54:36.897871
895	37	46	2026-05-11 17:54:36.897871
896	37	14	2026-05-11 17:54:36.897871
897	37	16	2026-05-11 17:54:36.897871
898	37	48	2026-05-11 17:54:36.897871
826	38	13	2026-04-28 20:18:45.898411
827	38	55	2026-04-28 20:18:45.898411
828	38	91	2026-04-28 20:18:45.898411
829	38	87	2026-04-28 20:18:45.898411
830	38	4	2026-04-28 20:18:45.898411
831	38	6	2026-04-28 20:18:45.898411
832	38	57	2026-04-28 20:18:45.898411
833	38	17	2026-04-28 20:18:45.898411
834	38	32	2026-04-28 20:18:45.898411
835	38	16	2026-04-28 20:18:45.898411
836	38	47	2026-04-28 20:18:45.898411
837	38	19	2026-04-28 20:18:45.898411
838	38	26	2026-04-28 20:18:45.898411
839	38	37	2026-04-28 20:18:45.898411
840	38	40	2026-04-28 20:18:45.898411
841	38	24	2026-04-28 20:18:45.898411
842	38	18	2026-04-28 20:18:45.898411
843	38	93	2026-04-28 20:18:45.898411
844	38	8	2026-04-28 20:18:45.898411
845	38	52	2026-04-28 20:18:45.898411
846	38	31	2026-04-28 20:18:45.898411
847	38	50	2026-04-28 20:18:45.898411
848	38	51	2026-04-28 20:18:45.898411
\.


--
-- TOC entry 5159 (class 0 OID 68494)
-- Dependencies: 243
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (review_id, username, mark, review, photos, cosmetic_id, review_date, review_en, review_kk, user_id) FROM stdin;
160	Валентина	5	Легендарный тонер Dokdo! Он идеален. Легкий, как водичка, но увлажняет отлично. Мягко отшелушивает, делает кожу гладкой. Успокаивает раздражения. Не липкий. Подходит для любого типа кожи. Использую каждый день. Обожаю его!	{"images": []}	54	2026-02-24 14:38:06.653773	Legendary Dokdo toner! He's perfect. Light, like water, but moisturizes perfectly. Gently exfoliates and makes skin smooth. Soothes irritations. Not sticky. Suitable for any skin type. I use it every day. I love it!	Añyzğa ainalğan Dokdo toneri! Ol minsiz. Jeñil, su siiaqty, biraq keremet ylğaldandyrady. Terini aqyryn qabyrşaqtaidy jäne tegis etedi. Titirkenudi basady. Jabysqaq emes. Kez kelgen teri türine qolaily. Men ony künde qoldanamyn. Men ony jaqsy köremin!	\N
4	Ольга	5	Это лучший гель для умывания, который я пробовала за последний год. Он создает очень мягкую, густую пенку, которая деликатно очищает поры. Самое главное — после смывания нет ощущения скрипа и стянутости, кожа остается увлажненной. Запах легкий, травянистый, очень приятный. Расход минимальный, одной горошины хватает на все лицо.	{"images": []}	2	2026-01-15 14:38:06.653773	This is the best face wash I've tried in the last year. It creates a very soft, thick foam that gently cleanses pores. The most important thing is that after rinsing there is no feeling of squeaking or tightness, the skin remains moisturized. The smell is light, herbaceous, very pleasant. Consumption is minimal, one pea is enough for the whole face.	Būl men soñğy jyly qoldanyp körgen eñ jaqsy bet juu qūraly. Ol teri tesikterin jūmsaq tazartatyn öte jūmsaq, qalyñ köbik jasaidy. Eñ bastysy, şaiudan keiin syqyrlau nemese tyğyzdau sezimi bolmaidy, teri ylğaldanğan küiinde qalady. Iisi jeñil, şöptesin, öte jağymdy. Tūtynu az, bir būrşaq bükil betke jetkilikti.	\N
5	Татьяна	5	У меня чувствительная кожа, и многие умывалки вызывают раздражение, но этот гель подошел идеально. Березовый сок и гиалуроновая кислота в составе реально работают на увлажнение. Гель хорошо смывает остатки гидрофильного масла и легкий макияж. После умывания лицо выглядит свежим и отдохнувшим. Очень удобный дозатор.	{"images": []}	2	2026-02-21 14:38:06.653773	I have sensitive skin and many cleansers cause irritation, but this gel was perfect. Birch sap and hyaluronic acid in the composition really work on hydration. The gel removes hydrophilic oil residues and light makeup well. After washing, the face looks fresh and rested. Very convenient dispenser.	Mende sezimtal teri bar jäne köptegen tazartqyştar titirkenudi tudyrady, biraq būl gel tamaşa boldy. Kompozitsiiadağy qaiyñ şyryny men gialuron qyşqyly şynymen ylğaldandyruğa äser etedi. Gel gidrofildi mai qaldyqtaryn jäne jeñil makiiajdy jaqsy joiady. Juğannan keiin bet balğyn jäne demalğan körinedi. Öte yñğaily dispenser.	\N
7	Виктория	5	Сыворотка просто спасение для сухой кожи в зимний период. Текстура молочковая, очень приятная, впитывается моментально без липкости. Экстракт соевых бобов и керамиды отлично восстанавливают защитный барьер. Кожа после нее становится плотной, упругой и напитанной. Мелкие шелушения уходят буквально за пару применений.	{"images": []}	3	2025-12-31 14:38:06.653773	The serum is simply a salvation for dry skin in winter. The texture is milky, very pleasant, absorbed instantly without stickiness. Soybean extract and ceramides perfectly restore the protective barrier. The skin after it becomes dense, elastic and nourished. Minor peeling goes away in just a couple of uses.	Sarysu - būl qysta qūrğaq terige arnalğan qūtqaru. Qūrylymy sütti, öte jağymdy, jabysqaqtyqsyz birden siñedi. Soia syğyndysy men keramidter qorğanys tosqauylyn tamaşa qalpyna keltiredi. Odan keiin teri tyğyz, serpimdi jäne närlenedi. Kişigirim pilling birneşe ret qoldanğannan keiin ketedi.	\N
10	Дарья	5	Для моей проблемной кожи этот гель стал настоящим открытием. Он отлично очищает поры и подсушивает воспаления благодаря салициловой кислоте. При этом не пересушивает кожу до состояния пергамента, как многие средства от акне. Масло чайного дерева в составе приятно освежает и успокаивает. Жирный блеск появляется гораздо позже обычного.	{"images": []}	4	2026-01-25 14:38:06.653773	For my problematic skin, this gel was a real discovery. It perfectly cleanses pores and dries out inflammation thanks to salicylic acid. At the same time, it does not dry out the skin to a parchment state, like many acne products. The tea tree oil in the composition is pleasantly refreshing and soothing. Oily shine appears much later than usual.	Meniñ problemaly terim üşin būl gel nağyz jañalyq boldy. Salitsil qyşqylynyñ arqasynda teri tesigin tamaşa tazartady jäne qabynudy ketiredi. Sonymen qatar, ol köptegen bezeulerge arnalğan önimder siiaqty terini pergament küiine deiin qūrğatpaidy. Kompozitsiiadağy şai ağaşy maiy jağymdy sergitedi jäne tynyştandyrady. Maily jyltyr ädettegiden äldeqaida keş paida bolady.	\N
11	Екатерина	4	Использую этот гель в периоды высыпаний, он хорошо помогает контролировать ситуацию. Очищает до скрипа, но аллантоин в составе смягчает действие. Запах специфический, аптечный, но мне даже нравится. Черные точки стали светлее, новых воспалений стало меньше. Хорошее соотношение цены и качества.	{"images": ["static/review_photos/4_3.jpg"]}	4	2026-01-16 14:38:06.653773	I use this gel during periods of rashes, it helps control the situation well. Cleans until squeaky clean, but the allantoin in the composition softens the effect. The smell is specific, pharmaceutical, but I even like it. The blackheads became lighter, and there were fewer new inflammations. Good value for money.	Men būl geldi börtpe kezeñderinde qoldanamyn, būl jağdaidy jaqsy baqylauğa kömektesedi. Tazalağanşa tazalaidy, biraq kompozitsiiadağy allantoin äserdi jūmsartady. Iisi erekşe, farmatsevtikalyq, biraq mağan tipti ūnaidy. Qara nükteler jeñildep, jaña qabynular az boldy. Aqşağa jaqsy bağa.	\N
156	Анастасия	4	Хорошая очищающая маска. Деликатная, но эффективная. Выравнивает тон, матирует. Запах нейтральный. Расход экономичный. Для глубокой чистки может быть слабовата, но для регулярного ухода — супер. Мне понравилась.	{"images": []}	52	2026-02-21 14:38:06.653773	Good cleansing mask. Delicate but effective. Evens out tone and mattifies. The smell is neutral. The consumption is economical. It may be a little weak for deep cleaning, but for regular care it’s great. I liked it.	Jaqsy tazartatyn maska. Näzik, biraq tiimdi. Tondy tegisteidi jäne küñgirttenedi. Iisi beitarap. Tūtynu ünemdi. Būl tereñ tazalau üşin älsiz boluy mümkin, biraq tūraqty kütim üşin būl tamaşa. Mağan ūnady.	\N
13	Мария	5	Эта энзимная пудра — просто чудо для тусклой кожи! Использую 2 раза в неделю вместо скраба. Она очень деликатно отшелушивает, полирует кожу до блеска, но не травмирует её. Витамин С в составе заметно осветляет черные точки и выравнивает общий тон. После умывания лицо буквально сияет чистотой.	{"images": []}	5	2026-01-12 14:38:06.653773	This enzyme powder is a miracle for dull skin! I use it 2 times a week instead of a scrub. It very delicately exfoliates, polishes the skin to shine, but does not injure it. Vitamin C in the composition significantly lightens blackheads and evens out the overall tone. After washing, your face literally shines with cleanliness.	Būl ferment ūntağy - būl tütikken terige arnalğan keremet! Men ony skrabtyñ ornyna aptasyna 2 ret qoldanamyn. Ol öte näzik qabyrşaqtaidy, terini jyltyratu üşin jyltyratady, biraq ony zaqymdamaidy. Kompozitsiiadağy S därumeni qara nüktelerdi aitarlyqtai jeñildetedi jäne jalpy tondy tegisteidi. Juğannan keiin sizdiñ betiñiz tazalyqpen jarqyraidy.	\N
16	Наталья	5	Идеальный тонер для жирной кожи. Он действительно матирует и регулирует выработку себума в течение дня. Салициловая кислота помогает бороться с мелкими прыщиками, а травяные экстракты успокаивают. Использую утром перед макияжем, тон держится лучше и не течет. Ощущение свежести остается надолго.	{"images": []}	6	2026-03-03 14:38:06.653773	Ideal toner for oily skin. It really mattifies and regulates sebum production throughout the day. Salicylic acid helps fight small pimples, while herbal extracts soothe. I use it in the morning before makeup, the tone stays on better and doesn’t smudge. The feeling of freshness remains for a long time.	Maily terige arnalğan tamaşa tonik. Küni boiy maidyñ bölinuin şynymen küñgirttendiredi jäne retteidi. Salitsil qyşqyly kişkentai bezeulermen küresuge kömektesedi, al şöp syğyndylary tynyştandyrady. Men ony tañerteñ makiiaj jasamas būryn qoldanamyn, öñi jaqsy saqtalady jäne daq bolmaidy. Balğyndyq sezimi ūzaq uaqyt saqtalady.	\N
18	Вероника	5	Покупаю уже вторую бутылку. Этот тонер спас меня летом, когда лицо постоянно блестело. Он не липкий, впитывается мгновенно. Комплекс трав и салицилка отлично работают против воспалений. Кожа стала более ровной и спокойной. Большой объем за адекватную цену — огромный плюс.	{"images": []}	6	2026-03-05 14:38:06.653773	I'm already buying my second bottle. This toner saved me in the summer when my face was constantly shiny. It is not sticky and absorbs instantly. The herbal complex and salicylic acid work great against inflammation. The skin has become smoother and calmer. Large volume for an adequate price is a huge plus.	Men ekinşi bötelkeni satyp alyp jatyrmyn. Būl tonik meni jazda betim ünemi jyltyrap tūrğanda qūtqardy. Ol jabysqaq emes jäne birden siñedi. Şöptik keşen jäne salitsil qyşqyly qabynuğa qarsy tamaşa jūmys isteidi. Teri tegis jäne tynyş boldy. Säikes bağa üşin ülken kölem - būl ülken plius.	\N
21	Людмила	4	Хороший рабочий тоник. Матирует неплохо, жирный блеск появляется только к вечеру. Нравится, что в составе есть ниацинамид — он хорошо работает с постакне. Упаковка удобная, дозатор не плюется. Для сухой кожи может не подойти, но для моей жирной — самое то.	{"images": []}	7	2026-01-18 14:38:06.653773	Good working tonic. Mattifies well, the oily shine appears only in the evening. I like that it contains niacinamide - it works well with post-acne. The packaging is convenient, the dispenser does not spit. It may not be suitable for dry skin, but for my oily skin it’s perfect.	Jaqsy jūmys isteitin tonik. Jaqsy küñgirttenedi, maily jyltyr tek keşke paida bolady. Mağan onyñ qūramynda niatsinamid bar ekeni ūnaidy – ol bezeuden keiingi börtpelerge jaqsy äser etedi. Qaptama yñğaily, dispenser tükirmeidi. Būl qūrğaq terige jaramsyz boluy mümkin, biraq meniñ maily terim üşin būl öte jaqsy.	\N
23	Полина	4	Хороший санскрин для города. Фильтры современные, защищают от всего спектра лучей. Немного блестит сразу после нанесения, но через 10 минут усаживается. Макияж на нем не плывет. Радует большой объем и наличие ухаживающих компонентов типа витамина Е. Для пляжа, возможно, слабоват, но для офиса отлично.	{"images": []}	8	2026-02-28 14:38:06.653773	A good sunscreen for the city. The filters are modern and protect against the entire spectrum of rays. It's a little shiny right after application, but shrinks after 10 minutes. Makeup doesn't float on it. I am pleased with the large volume and the presence of caring components such as vitamin E. Perhaps a little weak for the beach, but excellent for the office.	Qala üşin jaqsy künnen qorğaityn krem. Süzgiler zamanaui jäne säulelerdiñ barlyq spektrinen qorğaidy. Qoldanğannan keiin säl jyltyr, biraq 10 minuttan keiin kişireiedi. Makiiaj onyñ üstinde qalmaidy. Men ülken kölemge jäne E därumeni siiaqty qamqor komponentterdiñ boluyna rizamyn. Jağajai üşin säl älsiz, biraq keñse üşin tamaşa.	\N
164	Светлана	5	Отличное гидрофильное масло. Очень деликатное, подходит для чувствительной кожи. Состав богатый маслами и керамидами. Кожа после умывания мягкая и бархатистая. Запах легкий, свежий. Удобный дозатор. Рекомендую!	{"images": []}	55	2026-01-21 14:38:06.653773	Excellent hydrophilic oil. Very delicate, suitable for sensitive skin. The composition is rich in oils and ceramides. The skin after washing is soft and velvety. The smell is light and fresh. Convenient dispenser. I recommend!	Tamaşa gidrofildi mai. Öte näzik, sezimtal terige jaramdy. Qūramy mailar men keramidterge bai. Juğannan keiin teri jūmsaq jäne barqyttai bolady. Iisi jeñil jäne balğyn. Yñğaily dispenser. Men ūsynamyn!	\N
196	Дарья	5	Пенка очень нежная, воздушная. Очищает мягко, не сушит. Молочная кислота деликатно отшелушивает. Кожа после умывания гладкая и увлажненная. Экстракт рейши успокаивает. Запах приятный. Идеальна для утреннего умывания. Обожаю её!	{"images": ["static/review_photos/87_2.jpg"]}	87	2026-02-14 14:38:06.653773	The foam is very soft and airy. Cleanses gently and does not dry out. Lactic acid gently exfoliates. The skin after washing is smooth and moisturized. Reishi extract soothes. The smell is pleasant. Ideal for morning wash. I love her!	Köbik öte jūmsaq jäne äue. Jūmsaq tazartady jäne qūrğatpaidy. Süt qyşqyly jūmsaq qabyrşaqtaidy. Juğannan keiin teri tegis jäne ylğaldanğan bolady. Reişi syğyndysy tynyştandyrady. Iisi jağymdy. Tañerteñ juuğa öte yñğaily. Men ony jaqsy köremin!	\N
29	Варвара	5	Сыворотка действительно восстанавливающая. Помогла мне убрать следы от прыщей и успокоить кожу после агрессивного пилинга. Женьшень хорошо тонизирует, а муцин улитки увлажняет и заживляет. Не вызывает липкости, очень комфортна в носке. Обязательно повторю покупку.	{"images": ["static/review_photos/10_4.avif"]}	10	2025-12-25 14:38:06.653773	The serum is truly restorative. Helped me remove acne marks and soothe my skin after aggressive peeling. Ginseng tones well, and snail mucin moisturizes and heals. Does not cause stickiness, very comfortable to wear. I will definitely repeat the purchase.	Sarysu şynymen qalpyna keltiredi. Bezeu belgilerin ketiruge jäne agressivti pilingten keiin terimdi tynyştandyruğa kömektesti. Jenşen jaqsy sergitedi, ūlulardyñ mutsini ylğaldandyrady jäne emdeidi. Jabysqaqtyq tudyrmaidy, kiiuge öte yñğaily. Men satyp aludy mindetti türde qaitalaimyn.	\N
30	Елизавета	4	Хорошая базовая сыворотка для антивозрастного ухода. Глубоких морщин не уберет, но тургор кожи улучшает заметно. Цвет лица стал более здоровым и ровным. Немного липковата сразу после нанесения, нужно дать время впитаться. Подходит для чувствительной кожи, не щиплет.	{"images": ["static/review_photos/10_3.avif"]}	10	2026-01-15 14:38:06.653773	A good basic serum for anti-aging care. It will not remove deep wrinkles, but it will noticeably improve skin turgor. The complexion has become healthier and more even. A little sticky immediately after application, you need to give it time to absorb. Suitable for sensitive skin, does not sting.	Qartaiuğa qarsy kütimge arnalğan jaqsy negizgi sarysu. Ol tereñ äjimderdi ketirmeidi, biraq teriniñ turgoryn aitarlyqtai jaqsartady. Teri sau jäne birkelki boldy. Qoldanudan keiin säl jabysqaq, ony siñiru üşin uaqyt beru kerek. Sezimtal terige jaraidy, titirkendirmeidi.	\N
31	Карина	5	Лучшее гидрофильное масло, что я пробовала. Оно очень жидкое, легко распределяется по коже и растворяет даже водостойкую тушь. Запах женьшеня едва уловимый, травяной. Смывается водой полностью, не оставляя жирной пленки. Поры стали чище, черные точки посветлели.	{"images": []}	11	2026-02-09 14:38:06.653773	The best hydrophilic oil I've tried. It is very liquid, spreads easily over the skin and dissolves even waterproof mascara. The smell of ginseng is subtle, herbal. It is washed off completely with water, leaving no greasy film. Pores became cleaner, blackheads brightened.	Men qoldanyp körgen eñ jaqsy gidrofildi mai. Ol öte sūiyq, terige oñai taralady jäne tipti su ötkizbeitin tuşdi eritedi. Jenşendiñ iisi näzik, şöptik. Ol maily plenkany qaldyrmai, tolyğymen sumen juylady. Teri tesikteri taza boldy, qara nükteler ağardy.	\N
33	Яна	4	Хорошо справляется со своей задачей. Макияж удаляет на ура, включая стойкие тинты. Мне нравится, что оно не забивает поры и не провоцирует воспаления. Единственное, запах специфический, на любителя натуральной косметики. Но эффект очищения перекрывает этот нюанс.	{"images": []}	11	2025-12-31 14:38:06.653773	Does its job well. Removes makeup with a bang, including long-lasting tints. I like that it doesn't clog pores or cause inflammation. The only thing is that the smell is specific, for those who like natural cosmetics. But the cleansing effect covers this nuance.	Öz jūmysyn jaqsy atqarady. Makiiajdy jarylyspen ketiredi, onyñ işinde ūzaqqa sozylatyn reñkter. Mağan onyñ teri tesigin bitep, qabynudy tudyrmaityny ūnaidy. Jalğyz närse - tabiği kosmetikany ūnatatyndar üşin iis erekşe. Biraq tazartu äseri būl niuansty qamtidy.	\N
36	Олеся	4	Крем рабочий, но требует привыкания. Начинала с двух раз в неделю, сейчас пользуюсь через день. Кожа вокруг глаз стала более упругой. Удобный носик-дозатор позволяет наносить средство точечно. Объем большой для крема вокруг глаз, хватит надолго.	{"images": []}	12	2026-02-09 14:38:06.653773	The cream works, but takes some getting used to. I started with twice a week, now I use it every other day. The skin around the eyes has become more elastic. A convenient dispenser spout allows you to apply the product precisely. The volume is large for a cream around the eyes, it will last a long time.	Krem jūmys isteidi, biraq üirenu üşin biraz uaqyt qajet. Men aptasyna eki ret bastadym, qazir ony künde qoldanamyn. Köz ainalasyndağy teri serpimdi boldy. Yñğaily dispenser şümegi önimdi däl jağuğa mümkindik beredi. Köz ainalasyndağy krem üşin kölem ülken, ol ūzaq uaqytqa sozylady.	\N
40	Надежда	5	Эта эссенция — просто заряд энергии для кожи! 80% гидролата женьшеня делают свое дело: кожа напитанная, упругая и сияющая. Текстура водички, но увлажняет мощно. Ниацинамид в составе помогает контролировать жирность. Использую методом наслаивания, эффект потрясающий.	{"images": ["static/review_photos/14_1.jfif"]}	14	2026-03-08 14:38:06.653773	This essence is just a boost of energy for the skin! 80% ginseng hydrolate does its job: the skin is nourished, elastic and radiant. The texture is watery, but it moisturizes powerfully. Niacinamide in the composition helps control oiliness. I use it by layering and the effect is amazing.	Būl essentsiia - būl terige quat beru! 80% jenşen gidrolaty öz jūmysyn atqarady: teri närlenedi, serpimdi jäne jarqyraidy. Qūrylym suly, biraq ol küşti ylğaldandyrady. Kompozitsiiadağy niatsinamid mailylyqty baqylauğa kömektesedi. Men ony qabattau arqyly qoldanamyn jäne äseri keremet.	\N
42	Зинаида	4	Хороший базовый тонер с богатым составом. Питает и увлажняет, не оставляет липкости. Для моей комбинированной кожи подошел отлично. Зимой спасает от обезвоживания. Единственное, расход довольно большой, если наносить руками в несколько слоев.	{"images": ["static/review_photos/14_2.jpg", "static/review_photos/14_3.jpg"]}	14	2026-02-23 14:38:06.653773	A good basic toner with a rich composition. Nourishes and moisturizes, does not leave stickiness. Perfect for my combination skin. In winter it saves you from dehydration. The only thing is that the consumption is quite large if you apply it by hand in several layers.	Bai qūramy bar jaqsy negizgi tonik. Närlendiredi jäne ylğaldandyrady, jabysqaqtyq qaldyrmaidy. Meniñ aralas terime minsiz. Qysta susyzdanudan saqtaidy. Jalğyz närse, eger siz ony birneşe qabatta qolmen qoldansañyz, tūtynu aitarlyqtai ülken bolady.	\N
43	Валентина	5	Этот бальзам — моя любовь! Текстура щербета тает на коже, превращаясь в нежное масло. Смывает любой макияж, даже стойкий, без трения. Рисовая вода в составе осветляет и выравнивает тон. Глаза не щиплет, пленки не оставляет. Кожа после него мягкая и увлажненная.	{"images": []}	15	2026-01-14 14:38:06.653773	This balm is my favorite! The sherbet texture melts into the skin into a smooth butter. Removes any makeup, even stubborn makeup, without rubbing. Rice water in the composition brightens and evens out the tone. Doesn't sting the eyes and doesn't leave a film. The skin after it is soft and moisturized.	Būl balzam meniñ süiikti! Şerbet qūrylymy terige tegis sary maiğa deiin eridi. Kez kelgen makiiajdy, tipti qyñyr makiiajdy üikelissiz joiady. Kompozitsiiadağy küriş suy tondy ağartady jäne birkelki etedi. Közdi aştyrmaidy jäne plenka qaldyrmaidy. Odan keiingi teri jūmsaq jäne ylğaldanğan bolady.	\N
45	Лариса	4	Хороший бальзам, справляется со своей задачей. Макияж растворяет быстро. Мне нравится, что он не течет по рукам, как гидрофильное масло. Кожа после умывания чистая и свежая. Немного быстровато заканчивается при ежедневном использовании, но цена адекватная.	{"images": []}	15	2025-12-21 14:38:06.653773	A good balm that does its job. Makeup dissolves quickly. I like that it doesn't run down my hands like hydrophilic oil. The skin is clean and fresh after washing. It runs out a little quickly with daily use, but the price is reasonable.	Öz jūmysyn atqaratyn jaqsy balzam. Makiiaj tez eridi. Mağan onyñ gidrofildi mai siiaqty qolymnan ağyp ketpegeni ūnaidy. Juğannan keiin teri taza jäne balğyn bolady. Kündelikti qoldanğanda ol azdap tez bitedi, biraq bağasy qolaily.	\N
48	Ева	4	Хорошая успокаивающая сыворотка. Чудес не творит, но базовый уход обеспечивает отлично. Увлажняет, снимает легкое раздражение. Мне нравится её легкий травяной аромат и зеленый цвет. Для жирной кожи подходит идеально, не перегружает.	{"images": []}	16	2026-01-31 14:38:06.653773	Good soothing serum. It doesn't work miracles, but it provides basic care very well. Moisturizes and relieves mild irritation. I like its light herbal aroma and green color. Ideal for oily skin, does not overload.	Jaqsy tynyştandyratyn sarysu. Būl keremet jūmys istemeidi, biraq ol negizgi kütimdi öte jaqsy qamtamasyz etedi. Ylğaldandyrady jäne jūmsaq titirkenudi basady. Mağan onyñ jeñil şöp hoş iisi men jasyl tüsi ūnaidy. Maily terige minsiz, artyq salmaq tüsirmeidi.	\N
49	Ульяна	5	Мягкий кислотный тонер на каждый день. AHA и BHA кислоты в низкой концентрации деликатно отшелушивают и чистят поры, не вызывая шелушений. Зеленая слива отлично освежает. Кожа стала более гладкой и сияющей, черные точки посветлели. Использую вечером, утром обязательно SPF.	{"images": ["static/review_photos/17_2.webp"]}	17	2026-01-06 14:38:06.653773	A gentle acid toner for every day. Low concentrations of AHA and BHA acids gently exfoliate and cleanse pores without causing flaking. Green plum is very refreshing. The skin became smoother and more radiant, blackheads lightened. I use it in the evening and always use SPF in the morning.	Kündelikti jūmsaq qyşqyl tonik. AHA jäne BHA qyşqyldarynyñ tömen kontsentratsiiasy qabyrşaqtanudy tudyrmai, teri tesigin aqyryn qabyrşaqtaidy jäne tazartady. Jasyl qara örik öte sergitedi. Teri tegis jäne jyltyr boldy, qara nükteler ağady. Men ony keşke qoldanamyn, al tañerteñ ärqaşan SPF qoldanamyn.	\N
171	Татьяна	4	Хороший тонер, очень питательный. Для жирной кожи может быть тяжеловат, но для сухой — спасение. Текстура молочка. Увлажняет надолго. Кожа мягкая и гладкая. Цена адекватная. Хороший продукт на зиму.	{"images": []}	57	2026-02-20 14:38:06.653773	Good toner, very nutritious. It may be a little heavy for oily skin, but for dry skin it’s a lifesaver. Milk texture. Moisturizes for a long time. The skin is soft and smooth. The price is reasonable. A good product for winter.	Jaqsy tonik, öte qorektik. Maily teri üşin būl säl auyr boluy mümkin, biraq qūrğaq teri üşin būl qūtqaruşy. Süt qūrylymy. Ūzaq uaqyt boiy ylğaldandyrady. Teri jūmsaq jäne tegis. Bağasy qolaily. Qys mezgiline jaqsy önim.	\N
63	Асель	4	Хорошая умывалка для комбинированной кожи. Регулирует жирность, матирует. Запах нейтральный. Мне нравится, что в составе есть увлажняющие компоненты, кожа не пересыхает. Удобный дозатор. Черные точки стали менее заметны после месяца использования.	{"images": []}	21	2026-03-02 14:38:06.653773	A good cleanser for combination skin. Regulates oiliness and mattifies. The smell is neutral. I like that it contains moisturizing components and does not dry out the skin. Convenient dispenser. Blackheads became less noticeable after a month of use.	Aralas terige arnalğan jaqsy tazartqyş. Mailylyqty retteidi jäne küñgirttendiredi. Iisi beitarap. Mağan onyñ qūramynda ylğaldandyratyn komponentter bar jäne terini qūrğatpaityny ūnaidy. Yñğaily dispenser. Bir ai qoldanğannan keiin qara nükteler baiqalmaidy.	\N
52	Снежана	5	Это лучший спф в моей жизни! Текстура легкого увлажняющего крема, впитывается моментально, не выбеливает и не жирнит. Экстракт риса и пробиотики ухаживают за кожей в течение дня. Макияж на него ложится идеально. Защищает надежно, ни разу не обгорела.	{"images": ["static/review_photos/18_3.jpg"]}	18	2026-02-02 14:38:06.653773	This is the best spf I've ever used in my life! The texture of a light moisturizing cream is absorbed instantly, does not whiten or make it greasy. Rice extract and probiotics condition skin throughout the day. Makeup fits perfectly on it. Protects reliably, has never been burned.	Būl meniñ ömirimde qoldanğan eñ jaqsy SPF! Jeñil ylğaldandyratyn kremniñ qūrylymy lezde siñedi, ağartpaidy jäne mailanbaidy. Küriş syğyndysy men probiotikter terini küni boiy küige keltiredi. Makiiaj oğan öte jaqsy säikes keledi. Senimdi qorğaidy, eşqaşan küiip körmegen.	\N
57	Динара	4	Хороший крем для сухой кожи. Питает и увлажняет, снимает чувство стянутости. Немного плотноват для лета, но на осень-зиму отлично. Кожа стала более эластичной и мягкой. Расход экономичный, нужно совсем немного средства на все лицо.	{"images": []}	19	2026-01-11 14:38:06.653773	Good cream for dry skin. Nourishes and moisturizes, relieves the feeling of tightness. A little tight for summer, but great for fall-winter. The skin has become more elastic and soft. The consumption is economical, you only need a small amount for the entire face.	Qūrğaq terige arnalğan jaqsy krem. Närlendiredi jäne ylğaldandyrady, tyğyzdyq sezimin joiady. Jaz üşin azdap tar, biraq küz-qys üşin tamaşa. Teri serpimdi jäne jūmsaq boldy. Tūtynu ünemdi, sizge bükil betke az mölşerde ğana qajet.	\N
53	Элина	5	Пользуюсь им круглый год. Он не ощущается на лице, кожа под ним дышит. Нет липкости и жирного блеска, финиш естественный, сияющий. Глаза не раздражает. Очень нравится состав с ухаживающими компонентами. Тюбик удобный, можно брать с собой.	{"images": ["static/review_photos/18_1.jpeg", "static/review_photos/18_2.jpeg"]}	18	2026-03-15 14:38:06.653773	I use it all year round. It is not felt on the face, the skin under it breathes. There is no stickiness or greasy shine, the finish is natural and radiant. Doesn't irritate the eyes. I really like the composition with caring components. The tube is convenient, you can take it with you.	Men ony jyl boiy qoldanamyn. Ol betke sezilmeidi, astyndağy teri tynys alady. Jabysqaq nemese maily jyltyr joq, ärleu tabiği jäne jarqyrağan. Közdi titirkendirmeidi. Mağan qamqor komponentteri bar kompozitsiia öte ūnaidy. Tütik yñğaily, ony öziñizben birge ala alasyz.	\N
54	Регина	5	Идеальный городской санскрин. Легкий, комфортный, без запаха спирта. Увлажняет так хорошо, что можно не наносить дневной крем. Подходит для чувствительной кожи. Смывается обычным гидрофильным маслом. Покупаю уже третий раз и буду брать еще.	{"images": []}	18	2026-01-06 14:38:06.653773	The perfect urban sunscreen. Light, comfortable, without the smell of alcohol. Moisturizes so well that you don't need to apply day cream. Suitable for sensitive skin. Wash off with regular hydrophilic oil. This is the third time I’ve bought it and I’ll buy it again.	Keremet qalalyq künnen qorğaityn krem. Jeñil, yñğaily, alkogoldiñ iisi joq. Jaqsy ylğaldandyratyny sonşa, kündizgi krem jağudyñ qajeti joq. Sezimtal terige qolaily. Kädimgi gidrofildi maimen juyñyz. Men ony üşinşi ret satyp aldym, men ony qaitadan satyp alamyn.	\N
60	Айгуль	4	Хороший пилинг для домашнего использования. Действует деликатно, но эффективно. Выравнивает тон, убирает тусклость. Запах приятный, свежий. Смывается легко теплой водой. Для глубокой чистки нужно что-то посильнее, но для поддержания гладкости — супер.	{"images": []}	20	2026-02-11 14:38:06.653773	Good peeling for home use. It works delicately but effectively. Evens out tone and removes dullness. The smell is pleasant, fresh. Wash off easily with warm water. For deep cleaning you need something stronger, but to maintain smoothness it’s great.	Üide qoldanuğa arnalğan jaqsy piling. Ol näzik, biraq tiimdi jūmys isteidi. Tondy tegisteidi jäne küñgirttikti ketiredi. Iisi jağymdy, balğyn. Jyly sumen oñai juyñyz. Tereñ tazalau üşin sizge küştirek närse qajet, biraq tegistikti saqtau üşin būl tamaşa.	\N
185	Светлана	5	Отличный крем на лето. Впитывается мгновенно, не ощущается на лице. Выравнивает тон, сужает поры. Кокосовое масло не забивает поры, а увлажняет. Упаковка с рефилом — это круто. Рекомендую!	{"images": []}	83	2026-02-23 14:38:06.653773	Great cream for the summer. Absorbs instantly and is not felt on the face. Evens out tone and tightens pores. Coconut oil does not clog pores, but moisturizes. The refill packaging is awesome. I recommend!	Jazğa arnalğan tamaşa krem. Birden siñedi, betke sezilmeidi. Tondy tegisteidi jäne teri tesigin taryltady. Kokos maiy tesikterdi bitep tastamaidy, biraq ylğaldandyrady. Qaita toltyru oramy keremet. Men ūsynamyn!	\N
186	Ирина	4	Хороший матирующий флюид. Справляется со своей задачей. Увлажнения хватает. Текстура приятная. Запах легкий. Цена высокая, но состав хороший. Для комбинированной кожи подходит отлично. Буду брать еще.	{"images": []}	83	2026-01-03 14:38:06.653773	Good mattifying fluid. Copes with its task. There is enough moisture. The texture is pleasant. The smell is light. The price is high, but the composition is good. Excellent for combination skin. I'll take more.	Jaqsy küñgirttendirgiş sūiyqtyq. Tapsyrmasyn oryndaidy. Ylğaldylyq jetkilikti. Teksturasy jağymdy. Iisi jeñil. Bağasy joğary, biraq qūramy jaqsy. Aralas terige tamaşa. Men köbirek alamyn.	\N
67	Томирис	5	Этот крем — спасатель для проблемной кожи. Чайное дерево и кислоты быстро успокаивают воспаления и убирают красноту. Наношу на ночь на все лицо или точечно. Утром прыщики заметно уменьшаются. При этом крем не сушит, а увлажняет. Тон кожи стал ровнее.	{"images": []}	23	2026-02-17 14:38:06.653773	This cream is a lifesaver for problem skin. Tea tree and acids quickly soothe inflammation and remove redness. I apply it at night all over my face or spot-on. In the morning, pimples are noticeably reduced. At the same time, the cream does not dry out, but moisturizes. Skin tone has become more even.	Būl krem problemaly terige arnalğan qūtqaruşy bolyp tabylady. Şai ağaşy men qyşqyldar qabynudy tez basady jäne qyzarudy ketiredi. Men ony tünde bükil betime nemese daqqa jağamyn. Tañerteñ bezeuler aitarlyqtai azaiady. Būl rette krem qūrğatpaidy, biraq ylğaldandyrady. Teri tüsi birkelki boldy.	\N
69	Дина	4	Рабочий крем, помогает держать акне под контролем. Запах чайного дерева специфический, но я привыкла. Текстура легкая, впитывается быстро. Немного пощипывает при нанесении на активные воспаления. Хорошо матирует и сужает поры.	{"images": []}	23	2026-03-15 14:38:06.653773	A working cream that helps keep acne under control. The smell of tea tree is specific, but I got used to it. The texture is light and absorbs quickly. It stings a little when applied to active inflammation. Mattifies well and tightens pores.	Bezeudi baqylauda ūstauğa kömektesetin jūmys isteitin krem. Şai ağaşynyñ iisi erekşe, biraq men oğan üirendim. Qūrylymy jeñil jäne tez siñedi. Belsendi qabynuğa qoldanğanda azdap şağady. Jaqsy küñgirttenedi jäne tesikterdi taryltady.	\N
72	Айнур	4	Хорошая питательная эссенция. Для сухой кожи — находка. Впитывается не сразу, оставляет легкий маслянистый финиш, поэтому использую на ночь. Утром лицо выглядит свежим и отдохнувшим. Упаковка удобная, дозатор выдает нужное количество.	{"images": []}	24	2026-02-21 14:38:06.653773	Good nutritional essence. For dry skin - a godsend. It is not absorbed immediately and leaves a light oily finish, so I use it at night. In the morning, the face looks fresh and rested. The packaging is convenient, the dispenser dispenses the right amount.	Jaqsy tağamdyq män. Qūrğaq terige - qūdaidyñ syiy. Ol birden siñbeidi jäne jeñil maily qabat qaldyrady, sondyqtan men ony tünde qoldanamyn. Tañerteñ bet sergek jäne tynyş körinedi. Qaptama yñğaily, dispenser dūrys mölşerdi beredi.	\N
73	Салтанат	5	Мягкая мицеллярная вода, не раздражает глаза. Смывает макияж легко, не нужно тереть. Центелла в составе успокаивает кожу. После использования нет липкости и желания срочно умыться, хотя я все равно смываю водой. Кожа остается увлажненной.	{"images": []}	25	2026-01-04 14:38:06.653773	Soft micellar water that does not irritate the eyes. Removes makeup easily, no need to rub. Centella in the composition soothes the skin. After use, there is no stickiness and no desire to immediately wash my face, although I still wash it off with water. The skin remains hydrated.	Közdi titirkendirmeitin jūmsaq mitselliarly su. Makiiajdy oñai ketiredi, ysqylaudyñ qajeti joq. Kompozitsiiadağy tsentella terini tynyştandyrady. Qoldanğannan keiin jabysqaqtyq joq jäne betimdi birden juuğa degen ūmtylys joq, biraq men ony äli de sumen juamyn. Teri ylğaldanğan küide qalady.	\N
75	Жанар	4	Хорошая мицеллярка, свои функции выполняет. Очищает бережно, не сушит. Запах нейтральный. Удобно использовать, когда нужно быстро снять макияж. Не оставляет пленки на лице. Цена немного выше масс-маркета, но качество того стоит.	{"images": []}	25	2026-01-09 14:38:06.653773	Good micellar, does its job. Cleans gently and does not dry out. The smell is neutral. Convenient to use when you need to quickly remove makeup. Does not leave a film on the face. The price is a little higher than the mass market, but the quality is worth it.	Jaqsy mitselliar, öz jūmysyn atqarady. Jūmsaq tazalaidy jäne qūrğatpaidy. Iisi beitarap. Makiiajdy tez ketiru qajet bolğanda qoldanuğa yñğaily. Betinde plenka qaldyrmaidy. Bağasy jappai naryqtan säl joğary, biraq sapasy oğan tūrarlyq.	\N
77	Елена	5	Очень хороший базовый увлажняющий крем. 10% мочевины реально работают. Восстанавливает кожу после пилингов и холода. Запах приятный, косметический. Большой объем банки радует. Подходит как основа под макияж, тональный не скатывается.	{"images": []}	26	2026-03-01 14:38:06.653773	A very good basic moisturizer. 10% urea really works. Restores skin after peeling and cold. The smell is pleasant, cosmetic. The large volume of the can is pleasing. Suitable as a base for makeup, foundation does not crease.	Öte jaqsy negizgi ylğaldandyrğyş. 10% mochevina şynymen jūmys isteidi. Pilingten jäne suyqtan keiin terini qalpyna keltiredi. Iisi jağymdy, kosmetikalyq. Qūmyranyñ ülken kölemi quantady. Makiiajğa negiz retinde qolaily, tonaldy krem qyrtyspaidy.	\N
170	Юлия	5	Шикарный питательный тонер. Заменяет сыворотку и легкий крем. Кожа напитанная, сияющая. Шелушения уходят сразу. Не липкий, впитывается хорошо. Запаха нет. Большой объем. Рекомендую всем с обезвоженной кожей.	{"images": []}	57	2026-02-02 14:38:06.653773	A great nourishing toner. Replaces serum and light cream. The skin is nourished and radiant. Peeling goes away immediately. Not sticky, absorbs well. There is no smell. Large volume. I recommend it to anyone with dehydrated skin.	Tamaşa närlendiretin tonik. Sarysu men jeñil kremdi auystyrady. Teri närlenip, jarqyraidy. Piling birden ketedi. Jabysqaq emes, jaqsy siñedi. Iisi joq. Ülken kölem. Men ony qūrğaq terige ie kez kelgen adamğa ūsynamyn.	\N
80	Марина	5	Очень люблю эту маску из линии Illustrious. Она реально работает с пигментацией и постакне. Текстура кремовая, приятная. После смывания кожа матовая, но не пересушенная. При регулярном использовании цвет лица становится заметно лучше. Запах приятный, салонный.	{"images": []}	27	2025-12-20 14:38:06.653773	I really love this mask from the Illustrious line. It really works on pigmentation and acne. The texture is creamy and pleasant. After rinsing off, the skin is matte, but not dry. With regular use, your complexion becomes noticeably better. The smell is pleasant, salon-like.	Men Illustrious jelisindegi būl maskany jaqsy köremin. Būl şynymen pigmentatsiia men bezeumen jūmys isteidi. Qūrylym kremdi jäne jağymdy. Şaiudan keiin teri küñgirt, biraq qūrğaq emes. Tūraqty qoldanu arqyly sizdiñ betiñiz aitarlyqtai jaqsarady. Iisi jağymdy, salonğa ūqsaidy.	\N
81	Татьяна	4	Хорошая маска для выравнивания тона. Немного выбеливает лицо, но эффект временный. Зато кожа выглядит отдохнувшей и ухоженной. Расход средний. Смывается не очень легко, лучше использовать спонж. Для жирной кожи подходит отлично, матирует надолго.	{"images": []}	27	2026-03-01 14:38:06.653773	A good mask for evening out tone. It whitens the face a little, but the effect is temporary. But the skin looks rested and well-groomed. Consumption is average. It doesn't wash off very easily, it's better to use a sponge. Perfect for oily skin, mattifies for a long time.	Keşke arnalğan jaqsy maska. Ol betti azdap ağartady, biraq äseri uaqytşa. Biraq teri demalğan jäne jaqsy kütilgen körinedi. Tūtynu ortaşa. Ol oñai juylmaidy, gubkany qoldanğan dūrys. Maily terige minsiz, ūzaq uaqyt küñgirttenedi.	\N
83	Светлана	5	Мой фаворит для умывания. Хорошо пенится, приятно пахнет цитрусами. Гликолевая кислота в составе мягко отшелушивает каждый день. Поры стали чище и уже. Кожа выглядит сияющей и гладкой. Подходит для подготовки кожи к пилингам. Рекомендую!	{"images": []}	28	2026-02-06 14:38:06.653773	My favorite for cleansing. Foams well and smells nice of citrus. Glycolic acid gently exfoliates every day. The pores have become cleaner and narrower. Skin looks radiant and smooth. Suitable for preparing skin for peelings. I recommend!	Meniñ süiikti tazartu. Jaqsy köbiktenedi jäne tsitrus iisi jaqsy. Glikol qyşqyly kün saiyn jūmsaq qabyrşaqtaidy. Keuekter taza jäne tar boldy. Teri jyltyr jäne tegis körinedi. Terini pillingke daiyndau üşin qolaily. Men ūsynamyn!	\N
86	Надежда	5	Отличное средство для сухой кожи. Щелочной pH хорошо очищает, но натуральные экстракты смягчают действие. Косметику смывает хорошо. После умывания лицо свежее, нет желания сразу нанести крем. Пользуюсь всей линейкой Forever Young, результат радует.	{"images": []}	29	2026-01-09 14:38:06.653773	An excellent product for dry skin. The alkaline pH cleanses well, but natural extracts soften the effect. Removes makeup well. After washing your face, your face feels fresh and you don’t want to immediately apply cream. I use the entire Forever Young line, and the results are pleasing.	Qūrğaq terige arnalğan tamaşa önim. Siltilik rN jaqsy tazartady, biraq tabiği syğyndylar äserdi jūmsartady. Makiiajdy jaqsy ketiredi. Betiñizdi juğannan keiin betiñiz balğyn bolady jäne birden krem jağyñyz kelmeidi. Men Forever Young jelisin tolyğymen qoldanamyn jäne nätije quantady.	\N
87	Виктория	4	Хорошая базовая умывалка. Пенится не сильно, скорее как гель. Очищает деликатно, до скрипа не доводит. Мне нравится, что в составе есть успокаивающие компоненты. Цена высоковата, но это проф косметика. Для возрастной кожи подходит отлично.	{"images": []}	29	2026-01-09 14:38:06.653773	Good basic wash. Doesn't foam much, more like a gel. Cleans delicately, without causing a squeak. I like that it contains calming ingredients. The price is high, but these are professional cosmetics. Excellent for aging skin.	Jaqsy negizgi juu. Köp köbiktenbeidi, gelge köbirek ūqsaidy. Näzik tazalaidy, diril tudyrmaidy. Mağan onyñ qūramynda tynyştandyratyn ingredientter bar ekeni ūnaidy. Bağasy joğary, biraq būl käsibi kosmetika. Qartaiğan terige tamaşa.	\N
89	Ольга	5	Шикарный крем для глаз. Текстура богатая, но впитывается хорошо. Хорошо справляется с сухостью и мимическими морщинами. Взгляд становится более свежим и молодым. Расход мизерный, баночки хватит на год точно. Запах нейтральный.	{"images": []}	30	2026-02-27 14:38:06.653773	Gorgeous eye cream. The texture is rich but absorbs well. Copes well with dryness and expression wrinkles. The look becomes fresher and younger. The consumption is minimal, a jar will definitely last for a year. The smell is neutral.	Keremet köz kremi. Qūrylymy bai, biraq jaqsy siñedi. Qūrğaqtyq pen ekspressiialyq äjimdermen jaqsy küresedi. Körinis balğyn jäne jas bolady. Tūtynu az, banka bir jylğa sozylady. Iisi beitarap.	\N
95	Алина	5	Очень понравился этот тоник. Он не просто водичка, а полноценный уход. Осветляет пигментацию, сужает поры. Ниацинамид в составе работает на ура. Кожа стала более гладкой и ухоженной. Запах приятный, свежий. Большой объем, хватает надолго.	{"images": []}	32	2026-02-04 14:38:06.653773	I really liked this toner. It’s not just water, it’s complete care. Lightens pigmentation, tightens pores. The niacinamide in the composition works great. The skin has become smoother and more well-groomed. The smell is pleasant, fresh. Large volume, lasts a long time.	Mağan būl toner qatty ūnady. Būl jai ğana su emes, būl tolyq kütim. Pigmentatsiiany jeñildetedi, teri tesigin taryltady. Kompozitsiiadağy niatsinamid keremet jūmys isteidi. Teri tegis jäne jaqsy kütimdi boldy. Iisi jağymdy, balğyn. Ülken kölemdi, ūzaq uaqytqa sozylady.	\N
97	Валентина	5	Эта маска — просто бомба для возрастной кожи! Эффект лифтинга заметен сразу: кожа подтягивается, становится плотнее. Мелкие морщинки разглаживаются. Очень удобно, что её не нужно смывать. Впитывается быстро, не оставляет жирности. Использую на шею и декольте тоже.	{"images": []}	33	2026-01-31 14:38:06.653773	This mask is just a bomb for aging skin! The lifting effect is noticeable immediately: the skin tightens and becomes denser. Small wrinkles are smoothed out. It is very convenient that it does not need to be washed off. Absorbs quickly and does not leave a greasy feeling. I use it on my neck and décolleté too.	Būl maska teriniñ qartaiuyna arnalğan bomba! Lifting äseri birden baiqalady: teri tartylyp, tyğyzyraq bolady. Kişkentai äjimder tegisteledi. Ony juudyñ qajeti joq öte yñğaily. Tez siñedi jäne maily sezim qaldyrmaidy. Men ony moiyn men dekoltege de qoldanamyn.	\N
99	Людмила	4	Хорошая несмываемая маска. Текстура легкая, кремовая. Увлажняет и питает отлично. Лифтинг-эффект накопительный. Запах приятный, дорогой. Цена высокая, но продукт экономичный и эффективный. Для дряблой кожи шеи подходит идеально.	{"images": []}	33	2025-12-24 14:38:06.653773	A good leave-in mask. The texture is light and creamy. Moisturizes and nourishes perfectly. The lifting effect is cumulative. The smell is pleasant, dear. The price is high, but the product is economical and effective. Ideal for loose neck skin.	Jaqsy qaldyrylatyn maska. Qūrylymy jeñil jäne kremdi. Keremet ylğaldandyrady jäne närlendiredi. Lifting äseri jinaqtalğan. Iisi jağymdy, qymbattym. Bağasy joğary, biraq önim ünemdi jäne tiimdi. Bos moiyn terisine minsiz.	\N
101	Светлана	5	Моя любимая сыворотка для увлажнения. Спасает кожу после пилингов и солнца. Гиалуроновая кислота работает отлично. Кожа становится плотной, наполненной влагой. Расход небольшой, пары капель хватает на все лицо. Запах очень приятный, ненавязчивый.	{"images": []}	34	2026-01-10 14:38:06.653773	My favorite hydration serum. Saves the skin after peelings and sun. Hyaluronic acid works great. The skin becomes dense, filled with moisture. The consumption is small, a couple of drops are enough for the entire face. The smell is very pleasant, unobtrusive.	Meniñ süiikti ylğaldandyratyn sarysuym. Pilingten jäne künnen keiin terini saqtaidy. Gialuron qyşqyly keremet jūmys isteidi. Teri tyğyz bolady, ylğalmen toltyrylady. Tūtynu az, birneşe tamşy bükil betke jetkilikti. Iisi öte jağymdy, közge körinbeidi.	\N
102	Ирина	4	Хорошая рабочая сыворотка. Увлажняет на 5 баллов. Антивозрастной эффект есть, но нужно время. Немного липковата сразу после нанесения, но под кремом это не чувствуется. Удобная пипетка. Для обезвоженной кожи — то, что нужно.	{"images": []}	34	2026-02-14 14:38:06.653773	Good working serum. Moisturizes 5 points. There is an anti-aging effect, but it takes time. It is a little sticky immediately after application, but you don’t feel it under the cream. Convenient pipette. For dehydrated skin - what you need.	Jaqsy jūmys isteitin sarysu. Ylğaldandyrady 5 ūpai. Qartaiuğa qarsy äseri bar, biraq uaqytty qajet etedi. Qoldanğannan keiin säl jabysqaq bolady, biraq siz ony krem astynda sezbeisiz. Yñğaily pipetka. Susyz terige - sizge qajet.	\N
105	Марина	4	Хороший обновляющий крем. Может пощипывать при нанесении, так как содержит кислоты. Но результат отличный — кожа мягкая и гладкая. Использую курсами. Немного плотноват, но на ночь нормально. Цена адекватная для такого состава.	{"images": []}	35	2026-02-16 14:38:06.653773	Good renewing cream. May sting when applied as it contains acids. But the result is excellent - the skin is soft and smooth. I use it in courses. A little tight, but ok for the night. The price is reasonable for such a composition.	Jaqsy jañartatyn krem. Qūramynda qyşqyldar bolğandyqtan jağu kezinde şağuy mümkin. Biraq nätije keremet - teri jūmsaq jäne tegis. Men ony kurstarda qoldanamyn. Kişkene tyğyz, biraq tünge jaraidy. Mūndai kompozitsiia üşin bağasy qolaily.	\N
108	Татьяна	4	Отличная увлажнялка. Состав простой, но эффективный. Хорошо успокаивает кожу. Расход довольно большой, так как хочется нанести побольше. Цена высокая, но аналогов с таким же эффектом пока не нашла. Рекомендую всем, у кого обезвоженная кожа.	{"images": []}	36	2026-02-13 14:38:06.653773	Excellent moisturizer. The composition is simple but effective. Well soothes the skin. The consumption is quite high, as you want to apply more. The price is high, but I have not yet found analogues with the same effect. I recommend it to anyone with dehydrated skin.	Tamaşa ylğaldandyrğyş. Qūramy qarapaiym, biraq tiimdi. Terini jaqsy tynyştandyrady. Tūtynu öte joğary, öitkeni siz köbirek qoldanğyñyz keledi. Bağasy joğary, biraq men birdei äserge ie analogtardy äli tappadym. Men ony qūrğaq terige ie kez kelgen adamğa ūsynamyn.	\N
109	Виктория	5	Идеальный крем для комбинированной кожи. Легкий, не жирный, быстро впитывается. Отлично увлажняет и успокаивает покраснения. Матирует Т-зону, но не сушит щеки. Запах травяной, очень приятный. Использую утром под макияж, тон ложится ровно.	{"images": []}	37	2026-01-19 14:38:06.653773	Ideal cream for combination skin. Light, non-greasy, quickly absorbed. Perfectly moisturizes and soothes redness. Mattifies the T-zone without drying out the cheeks. The smell is herbal, very pleasant. I use it in the morning under makeup and the tone goes on evenly.	Aralas terige arnalğan tamaşa krem. Jeñil, maisyz, tez siñedi. Qyzarudy tamaşa ylğaldandyrady jäne tynyştandyrady. Betterdi qūrğatpai, T aimağyn küñgirttendiredi. Iisi şöptik, öte jağymdy. Men ony tañerteñ makiiaj astynda qoldanamyn jäne ton birkelki bolady.	\N
112	Дарья	5	Спасение для пересушенной лечением акне кожи. Сыворотка отлично увлажняет, убирает шелушения и стянутость. При этом не провоцирует новые воспаления, некомедогенная. Текстура легкая, впитывается быстро. Кожа становится мягкой и спокойной. Очень довольна.	{"images": []}	38	2026-02-22 14:38:06.653773	Rescue for skin that is over-dried by acne treatment. The serum perfectly moisturizes, removes flaking and tightness. At the same time, it does not provoke new inflammation and is non-comedogenic. The texture is light and absorbs quickly. The skin becomes soft and calm. I'm very pleased.	Bezeudi emdeu arqyly tym kepken terini qūtqaryñyz. Sarysu tamaşa ylğaldandyrady, qabyrşaqtanudy jäne tyğyzdyqty ketiredi. Sonymen qatar, ol jaña qabynudy tudyrmaidy jäne komedogendi emes. Qūrylymy jeñil jäne tez siñedi. Teri jūmsaq jäne tynyş bolady. Men öte rizamyn.	\N
114	Анастасия	4	Хорошая увлажняющая сыворотка для проблемной кожи. Снимает раздражение от ретиноидов. Увлажняет глубоко, но не жирнит. Запах нейтральный. Цена кусается, но расход экономичный. Помогает поддерживать кожу в нормальном состоянии во время лечения.	{"images": []}	38	2026-02-28 14:38:06.653773	A good moisturizing serum for problem skin. Relieves irritation from retinoids. Deeply moisturizes without being greasy. The smell is neutral. The price is steep, but the consumption is economical. Helps maintain normal skin condition during treatment.	Problemaly terige arnalğan jaqsy ylğaldandyratyn sarysu. Retinoidterden titirkenudi joiady. Maily bolmai, tereñ ylğaldandyrady. Iisi beitarap. Bağasy qymbat, biraq tūtynu ünemdi. Emdeu kezinde teriniñ qalypty jağdaiyn saqtauğa kömektesedi.	\N
115	Ксения	5	Отличный тонер для доочищения кожи. Убирает остатки макияжа и жира на ура. Не сушит, несмотря на щелочной pH. Растительные экстракты смягчают и успокаивают. Кожа после него свежая и чистая. Использую вечером. Запах приятный, мыльный.	{"images": []}	39	2026-03-08 14:38:06.653773	An excellent toner for thoroughly cleansing the skin. Removes makeup and oil residue with a bang. Doesn't dry out despite alkaline pH. Plant extracts soften and soothe. The skin after it is fresh and clean. I use it in the evening. The smell is pleasant, soapy.	Terini mūqiiat tazartuğa arnalğan tamaşa tonik. Makiiajdy jäne mai qaldyqtaryn jarylyspen ketiredi. Siltilik rN-ğa qaramastan keuip ketpeidi. Ösimdik syğyndylary jūmsartady jäne tynyştandyrady. Odan keiingi teri jaña jäne taza bolady. Men ony keşke qoldanamyn. Iisi jağymdy, sabyndy.	\N
117	Евгения	4	Хороший очищающий тоник. Снимает раздражение, увлажняет. Пенится немного на ватном диске, но это нормально. Состав хороший, много экстрактов. Для чувствительной кожи подошел. Цена адекватная за такой объем и качество.	{"images": []}	39	2026-01-02 14:38:06.653773	A good cleansing toner. Relieves irritation, moisturizes. It foams a little on the cotton pad, but that's normal. The composition is good, many extracts. Suitable for sensitive skin. The price is reasonable for such volume and quality.	Jaqsy tazartatyn tonik. Titirkenudi basady, ylğaldandyrady. Ol maqta jastyqşasynda azdap köbiktenedi, biraq būl qalypty jağdai. Qūramy jaqsy, syğyndylary köp. Sezimtal terige qolaily. Mūndai kölem men sapa üşin bağasy qolaily.	\N
134	Мария	5	Очень мощное антивозрастное средство. Восстанавливает упругость, подтягивает овал. Пигментация светлеет. Бессмертник и масла питают кожу. Использую на ночь, утром лицо свежее и гладкое. Запах травяной, приятный. Рекомендую!	{"images": []}	45	2026-03-04 14:38:06.653773	A very powerful anti-aging agent. Restores elasticity, tightens the oval. Pigmentation becomes lighter. Immortelle and oils nourish the skin. I use it at night and in the morning my face feels fresh and smooth. The smell is herbal, pleasant. I recommend!	Qartaiuğa qarsy öte küşti agent. Serpimdilikti qalpyna keltiredi, sopaqşany qataitady. Pigmentatsiia jeñilirek bolady. Ölmeitin ağaştar men mailar terini närleidi. Men ony tünde qoldanamyn, al tañerteñ betim balğyn jäne tegis bolady. Iisi şöptik, jağymdy. Men ūsynamyn!	\N
123	Ирина	4	Хороший крем на каждый день. Увлажняет, освежает, немного подтягивает. Сильных возрастных изменений не уберет, но как профилактика отличный. Приятная консистенция и запах. Цена высокая, но качество Christina всегда на высоте.	{"images": []}	41	2025-12-21 14:38:06.653773	A good cream for every day. Moisturizes, refreshes, slightly tightens. It will not remove severe age-related changes, but it is excellent as prevention. Pleasant consistency and smell. The price is high, but Christina's quality is always top notch.	Kündelikti jaqsy krem. Ylğaldandyrady, sergitedi, azdap qataitady. Ol jasqa bailanysty auyr özgeristerdi joimaidy, biraq aldyn-alu retinde tamaşa. Jağymdy konsistentsiiasy men iisi. Bağasy joğary, biraq Kristinanyñ sapasy ärqaşan joğary deñgeide.	\N
124	Елена	5	Тонер с кислотами отлично обновляет кожу. Использую на ночь. Кожа стала гладкой, поры сузились, цвет лица выровнялся. Убирает ороговевшие клетки, работает как мягкий пилинг. Не сушит, не стягивает. Очень довольна результатом.	{"images": []}	42	2025-12-17 14:38:06.653773	Toner with acids perfectly renews the skin. I use it at night. The skin became smooth, the pores narrowed, the complexion evened out. Removes dead skin cells, works as a soft peeling. Doesn't dry out or tighten. I'm very pleased with the result.	Qyşqyldary bar toner terini tamaşa jañartady. Men ony tünde qoldanamyn. Teri tegis boldy, teri tesigi taryldy, öñ birkelki boldy. Öli teri jasuşalaryn joiady, jūmsaq pilling retinde jūmys isteidi. Keptirmeidi jäne taryltpaidy. Men nätijege öte rizamyn.	\N
126	Марина	4	Хороший активный тонер. Может пощипывать, если кожа чувствительная. Но эффект того стоит — лицо гладкое и свежее. Использую курсами. Обязательно нужен SPF днем. Для комбинированной кожи подходит идеально, убирает лишний жир.	{"images": []}	42	2026-01-13 14:38:06.653773	Good active toner. May sting if your skin is sensitive. But the effect is worth it - the face is smooth and fresh. I use it in courses. SPF is a must during the day. Ideal for combination skin, removes excess oil.	Jaqsy belsendi toner. Teriñiz sezimtal bolsa, şağuy mümkin. Biraq būl äser tūrarlyq - bet tegis jäne balğyn. Men ony kurstarda qoldanamyn. SPF kün işinde mindetti bolyp tabylady. Aralas terige minsiz, artyq maidy ketiredi.	\N
129	Татьяна	4	Хороший крем с высоким SPF. Немного блестит сразу после нанесения, но потом усаживается. Увлажняет хорошо, можно не наносить дневной крем под него. Для лета просто мастхэв. Защищает от фотостарения. Рекомендую всем типам кожи.	{"images": []}	43	2025-12-17 14:38:06.653773	Good cream with high SPF. It's a little shiny right after application, but then settles down. It moisturizes well, you don’t need to apply day cream underneath. Just a must have for summer. Protects against photoaging. I recommend it to all skin types.	Joğary SPF bar jaqsy krem. Qoldanğannan keiin ol säl jyltyr, biraq sodan keiin qalady. Ol jaqsy ylğaldandyrady, astyna kündizgi krem jağudyñ qajeti joq. Jazğa qajet närse. Fotoqartaiudan qorğaidy. Men ony barlyq teri türine ūsynamyn.	\N
130	Виктория	5	Отличный дневной крем с защитой. Увлажняет, питает, защищает от солнца и экологии. Текстура приятная, впитывается быстро. Кожа стала более упругой и гладкой. Пептиды и пребиотики в составе работают на омоложение. Очень довольна покупкой.	{"images": []}	44	2026-03-12 14:38:06.653773	Excellent day cream with protection. Moisturizes, nourishes, protects from the sun and the environment. The texture is pleasant and absorbs quickly. The skin has become more elastic and smooth. Peptides and prebiotics in the composition work for rejuvenation. Very pleased with the purchase.	Qorğanysy bar tamaşa kündizgi krem. Ylğaldandyrady, närlendiredi, künnen jäne qorşağan ortadan qorğaidy. Qūrylymy jağymdy jäne tez siñedi. Teri serpimdi jäne tegis boldy. Qūramyndağy peptidter men prebiotikter jasartu üşin jūmys isteidi. Satyp aluğa öte riza.	\N
132	Екатерина	4	Хороший защитный крем. Немного плотноват для жирной кожи, но для нормальной и сухой — супер. Увлажняет на весь день. Защита от солнца работает. Кожа выглядит ухоженной. Цена высокая, но крем очень экономичный и эффективный.	{"images": []}	44	2026-03-02 14:38:06.653773	Good protective cream. A little thick for oily skin, but great for normal to dry skin. Moisturizes throughout the day. Sun protection works. The skin looks well-groomed. The price is high, but the cream is very economical and effective.	Jaqsy qorğanys kremi. Maily terige arnalğan säl qalyñ, biraq qalyptydan qūrğaq terige arnalğan. Küni boiy ylğaldandyrady. Kün qorğanysy jūmys isteidi. Teri jaqsy kütilgen körinedi. Bağasy joğary, biraq krem öte ünemdi jäne tiimdi.	\N
137	Алина	5	Очень люблю этот тонер. Он легкий, освежающий. Полынь и пантенол работают на ура. Воспаления проходят быстрее, новые появляются реже. Подходит для чувствительной и проблемной кожи. Большой объем, хватает надолго. Рекомендую!	{"images": ["static/review_photos/46_2.avif"]}	46	2025-12-28 14:38:06.653773	I really love this toner. It's light and refreshing. Wormwood and panthenol work great. Inflammations go away faster, new ones appear less often. Suitable for sensitive and problematic skin. Large volume, lasts a long time. I recommend!	Men būl tonerdi şynymen jaqsy köremin. Būl jeñil jäne sergitedi. Jusan men pantenol keremet jūmys isteidi. Qabynular tezirek ketedi, jañalary sirek paida bolady. Sezimtal jäne problemaly terige qolaily. Ülken kölemdi, ūzaq uaqytqa sozylady. Men ūsynamyn!	\N
138	Евгения	4	Хороший базовый тонер. Успокаивает, увлажняет, восстанавливает pH. Ничего лишнего. Для жирной кожи подходит идеально, не перегружает. Запах на любителя, но быстро выветривается. Цена адекватная. Буду повторять.	{"images": ["static/review_photos/46_3.avif"]}	46	2026-03-04 14:38:06.653773	Good basic toner. Soothes, moisturizes, restores pH. Nothing extra. Ideal for oily skin, does not overload. The smell is not for everyone, but it dissipates quickly. The price is reasonable. I will repeat.	Jaqsy negizgi toner. Tynyştandyrady, ylğaldandyrady, rN qalpyna keltiredi. Qosymşa eşteñe joq. Maily terige minsiz, artyq salmaq tüsirmeidi. Iis bärine jaramaidy, biraq ol tez taralady. Bağasy qolaily. Men qaitalaimyn.	\N
142	Наталья	5	Сыворотка с березовым соком — это просто бомба увлажнения! Легкая, гелевая, впитывается мгновенно. Кожа после неё напитанная, упругая, сияющая. Убирает стянутость и шелушения. Не липкая. Подходит для любого типа кожи. Обожаю её!	{"images": []}	48	2026-02-22 14:38:06.653773	Serum with birch sap is just a hydration bomb! Lightweight, gel-like, absorbs instantly. The skin after it is nourished, elastic, radiant. Removes tightness and flaking. Not sticky. Suitable for any skin type. I love her!	Qaiyñ şyryny bar sarysu - būl jai ylğaldandyratyn bomba! Jeñil, gel tärizdi, birden siñedi. Odan keiingi teri närlenedi, serpimdi, jarqyraidy. Tyğyzdyq pen qabyrşaqtanudy ketiredi. Jabysqaq emes. Kez kelgen teri türine qolaily. Men ony jaqsy köremin!	\N
143	Светлана	5	Отличная базовая сыворотка. Увлажняет на 5+. Гиалуронка и витамин С делают кожу свежей и гладкой. Не конфликтует с кремами и макияжем. Удобный дозатор. Расход экономичный. Для обезвоженной кожи — спасение. Рекомендую!	{"images": []}	48	2026-01-12 14:38:06.653773	Great base serum. Moisturizes 5+. Hyaluronic acid and vitamin C make the skin fresh and smooth. Does not conflict with creams and makeup. Convenient dispenser. The consumption is economical. For dehydrated skin - salvation. I recommend!	Tamaşa negizgi syvorotka. 5+ ylğaldandyrady. Gialuron qyşqyly men S därumeni terini balğyn jäne tegis etedi. Kremder men makiiajğa qaişy kelmeidi. Yñğaily dispenser. Tūtynu ünemdi. Qūrğağan teri üşin - qūtqaru. Men ūsynamyn!	\N
144	Ирина	4	Хорошая увлажнялка. Легкая, приятная. Чудес не творит, но кожу поддерживает в отличном состоянии. Успокаивает покраснения. Запаха нет. Цена немного завышена, но качество хорошее. Буду брать еще на лето.	{"images": []}	48	2026-02-08 14:38:06.653773	Good moisturizer. Light, pleasant. It doesn't work miracles, but it keeps the skin in excellent condition. Soothes redness. There is no smell. The price is a little high, but the quality is good. I'll take it again for the summer.	Jaqsy ylğaldandyrğyş. Jeñil, jağymdy. Būl keremetter jasamaidy, biraq terini tamaşa küide saqtaidy. Qyzarudy basady. Iisi joq. Bağasy säl joğary, biraq sapasy jaqsy. Men ony jazğa qaita alamyn.	\N
147	Марина	4	Хороший базовый тонер. Увлажняет, успокаивает. Текстура приятная, скользкая. Впитывается быстро. Для жирной кожи может быть тяжеловат летом, но зимой отлично. Запаха нет. Цена адекватная. Хороший продукт.	{"images": []}	49	2026-01-26 14:38:06.653773	Good basic toner. Moisturizes, soothes. The texture is pleasant and slippery. Absorbs quickly. May be a little heavy for oily skin in summer, but great in winter. There is no smell. The price is reasonable. Good product.	Jaqsy negizgi toner. Ylğaldandyrady, tynyştandyrady. Teksturasy jağymdy jäne taiğaq. Tez siñedi. Jazda maily terige säl auyr boluy mümkin, biraq qysta jaqsy. Iisi joq. Bağasy qolaily. Jaqsy önim.	\N
148	Анна	5	Маска Dokdo — это любовь! Утром кожа просто идеальная: гладкая, ровная, увлажненная. PHA-кислоты мягко отшелушивают за ночь. Текстура легкая, гелевая, не липнет к подушке. Успокаивает воспаления. Очень экономичная. Рекомендую всем!	{"images": []}	50	2025-12-28 14:38:06.653773	Dokdo mask is love! In the morning, the skin is simply perfect: smooth, even, moisturized. PHA acids gently exfoliate overnight. The texture is light, gel-like, and does not stick to the pillow. Soothes inflammation. Very economical. I recommend it to everyone!	Dokdo maskasy - būl mahabbat! Tañerteñ teri minsiz: tegis, tegis, ylğaldanğan. PHA qyşqyldary tünde aqyryn qabyrşaqtaidy. Qūrylymy jeñil, gel tärizdi, jastyqqa jabyspaidy. Qabynudy tynyştandyrady. Öte ünemdi. Men ony barlyğyna ūsynamyn!	\N
155	Мария	5	Отличная маска для проблемной кожи. Подсушивает воспаления, сужает поры. При этом кожа остается мягкой. Текстура кремовая, нежная. Использую раз в неделю. Лицо выглядит чистым и свежим. Рекомендую всем, кто боится глины из-за сухости.	{"images": []}	52	2026-03-03 14:38:06.653773	An excellent mask for problem skin. Dries out inflammation and tightens pores. At the same time, the skin remains soft. The texture is creamy and delicate. I use it once a week. The face looks clean and fresh. I recommend it to anyone who is afraid of clay because of dryness.	Problemalyq terige arnalğan tamaşa maska. Qabynudy qūrğatady jäne teri tesigin taryltady. Sonymen qatar teri jūmsaq bolyp qalady. Qūrylym kremdi jäne näzik. Men ony aptasyna bir ret qoldanamyn. Bet taza jäne balğyn körinedi. Men ony qūrğaqtyqtan sazdan qorqatyn kez kelgen adamğa ūsynamyn.	\N
152	Надежда	5	Отличная маска для экспресс-увлажнения. Спасает от сухости и шелушений. Успокаивает кожу. Состав богатый, натуральный. Использую 2 раза в неделю. Кожа стала более упругой и гладкой. Запах легкий, приятный. Рекомендую!	{"images": []}	51	2025-12-27 14:38:06.653773	An excellent mask for express hydration. Saves from dryness and flaking. Soothes the skin. The composition is rich and natural. I use it 2 times a week. The skin has become more elastic and smooth. The smell is light and pleasant. I recommend!	Ekspress ylğaldandyruğa arnalğan tamaşa maska. Qūrğaqtyq pen qabyrşaqtanudan saqtaidy. Terini tynyştandyrady. Qūramy bai jäne tabiği. Aptasyna 2 ret qoldanamyn. Teri serpimdi jäne tegis boldy. Iisi jeñil jäne jağymdy. Men ūsynamyn!	\N
157	Ксения	5	Масло шикарное! Смывает любой макияж, даже стойкий. Не щиплет глаза, не оставляет пелены. Текстура легкая, текучая. Пахнет приятно. Кожа после него чистая, мягкая, напитанная. Соевое масло и керамиды ухаживают. Лучшее масло!	{"images": []}	53	2026-02-13 14:38:06.653773	Gorgeous oil! Removes any makeup, even long-lasting makeup. Does not sting the eyes, does not leave a veil. The texture is light and fluid. Smells nice. The skin after it is clean, soft, nourished. Soybean oil and ceramides care. The best oil!	Keremet mai! Kez kelgen makiiajdy, tipti ūzaqqa sozylatyn makiiajdy da ketiredi. Közdi aştyrmaidy, perde qaldyrmaidy. Qūrylymy jeñil jäne sūiyq. Jağymdy iis. Odan keiingi teri taza, jūmsaq, närlengen bolady. Soia maiy jäne keramidter kütimi. Eñ jaqsy mai!	\N
158	Алина	5	Очень понравилось это масло. Очищает поры, растворяет сальные пробки. Эмульгируется отлично, смывается без остатка. Не сушит кожу. Удобный дозатор. Расход небольшой. Для сухой кожи подходит идеально. Рекомендую!	{"images": []}	53	2025-12-23 14:38:06.653773	I really liked this oil. Cleanses pores, dissolves sebaceous plugs. Emulsifies perfectly and washes off without leaving any residue. Does not dry out the skin. Convenient dispenser. The consumption is small. Ideal for dry skin. I recommend!	Mağan būl mai qatty ūnady. Keuekti tazartady, mai tyğyndaryn eritedi. Eşqandai qaldyq qaldyrmai tamaşa emulsiialanady jäne juylady. Terini qūrğatpaidy. Yñğaily dispenser. Tūtynu az. Qūrğaq terige arnalğan. Men ūsynamyn!	\N
162	Людмила	4	Хороший тонер на каждый день. Освежает, увлажняет. Эффект отшелушивания мягкий, незаметный. Запаха нет. Цена доступная. Для чувствительной кожи подходит отлично. Хороший продукт для базового ухода.	{"images": []}	54	2026-01-04 14:38:06.653773	A good toner for every day. Refreshes, moisturizes. The exfoliation effect is soft and unnoticeable. There is no smell. The price is affordable. Excellent for sensitive skin. Good product for basic care.	Är kün üşin jaqsy tonik. Sergitedi, ylğaldandyrady. Qabyrşaqtanu äseri jūmsaq jäne baiqalmaidy. Iisi joq. Bağasy qoljetimdi. Sezimtal terige tamaşa. Negizgi kütim üşin jaqsy önim.	\N
163	Наталья	5	Масло Dokdo — просто супер! Легкое, не жирное. Смывает макияж моментально. Очищает поры, черные точки светлеют. Не сушит кожу, оставляет её увлажненной. Глаза не раздражает. Смывается легко. Очень довольна покупкой!	{"images": []}	55	2026-02-12 14:38:06.653773	Dokdo oil is simply super! Light, not greasy. Removes makeup instantly. Cleanses pores, blackheads lighten. Doesn't dry out the skin, leaves it moisturized. Doesn't irritate the eyes. Easy to wash off. Very happy with the purchase!	Dokdo maiy öte keremet! Jeñil, maily emes. Makiiajdy birden joiady. Teri tesikterin tazartady, qara nüktelerdi ağartady. Terini qūrğatpaidy, ylğaldandyrady. Közdi titirkendirmeidi. Juu oñai. Satyp aluğa öte quanyştymyn!	\N
165	Ирина	4	Хорошее масло, справляется с макияжем на ура. Немного густовато, но распределяется хорошо. Эмульгируется отлично. Не оставляет пленки. Кожа чистая и свежая. Расход средний. Цена соответствует качеству. Хороший продукт.	{"images": []}	55	2026-02-15 14:38:06.653773	Good oil, copes with makeup with a bang. A little thick, but spreads well. Emulsifies perfectly. Does not leave a film. Skin is clean and fresh. Consumption is average. The price corresponds to the quality. Good product.	Jaqsy mai, jarylyspen makiiajdy jeñedi. Azdap qalyñ, biraq jaqsy taralady. Keremet emulsiialanady. Filmdi qaldyrmaidy. Teri taza jäne balğyn. Tūtynu ortaşa. Bağasy sapağa säikes keledi. Jaqsy önim.	\N
167	Ольга	5	Отличный успокаивающий крем. Снимает раздражение моментально. Полынь и центелла работают отлично. Кожа выглядит здоровой и свежей. Не забивает поры. Подходит под макияж. Очень рекомендую для чувствительной кожи.	{"images": []}	56	2026-02-05 14:38:06.653773	Excellent soothing cream. Relieves irritation instantly. Wormwood and centella work great. Skin looks healthy and fresh. Doesn't clog pores. Suitable for makeup. Highly recommend for sensitive skin.	Tamaşa tynyştandyratyn krem. Titirkenudi birden joiady. Jusan men tsentella keremet jūmys isteidi. Teri sau jäne balğyn körinedi. Keuekterdi bitep tastamaidy. Makiiajğa qolaily. Sezimtal terige öte ūsynylady.	\N
179	Алина	5	Отличное средство для обновления кожи. Сияние, гладкость, чистота — всё это дает эта эссенция. Пигментация светлеет. Текстура легкая, приятная. Использую на ночь. Кожа выглядит здоровой и ухоженной. Рекомендую!	{"images": []}	81	2026-01-19 14:38:06.653773	An excellent product for skin renewal. Shine, smoothness, purity - this essence gives it all. Pigmentation becomes lighter. The texture is light and pleasant. I use it at night. The skin looks healthy and well-groomed. I recommend!	Terini jañartuğa arnalğan tamaşa önim. Jyltyrlyq, tegistik, tazalyq - būl män bärin beredi. Pigmentatsiia jeñilirek bolady. Tekstura jeñil jäne jağymdy. Men ony tünde qoldanamyn. Teri sau jäne jaqsy kütilgen körinedi. Men ūsynamyn!	\N
173	Надежда	5	Отличная эссенция для сияния. Убирает тусклость, делает лицо свежим. Кислоты гибискуса работают деликатно. Кожа гладкая, мягкая. Не вызывает раздражения. Упаковка красивая, стеклянная. Рекомендую!	{"images": []}	79	2025-12-26 14:38:06.653773	Great essence for radiance. Removes dullness and makes the face fresh. Hibiscus acids work delicately. The skin is smooth and soft. Does not cause irritation. The packaging is beautiful, glass. I recommend!	Jarqyrauğa arnalğan tamaşa essentsiia. Tütiktikti ketiredi jäne betti balğyn etedi. Gibiskus qyşqyldary näzik jūmys isteidi. Teri tegis jäne jūmsaq. Titirkenudi tudyrmaidy. Qaptama ädemi, şyny. Men ūsynamyn!	\N
172	Виктория	5	Эссенция просто чудо! Кожа после неё сияет, как после салона. Мягко отшелушивает, выравнивает тон. Увлажняет отлично. Текстура легкая, водичка. Впитывается мгновенно. Использую каждый день. Очень довольна результатом!	{"images": []}	79	2026-03-03 14:38:06.653773	The essence is simply a miracle! The skin glows after it, just like after a salon. Gently exfoliates, evens out tone. Moisturizes perfectly. The texture is light, watery. Absorbs instantly. I use it every day. I'm very pleased with the result!	Mäni jai ğana ğajaiyp! Teri salonnan keiingidei jarqyraidy. Jūmsaq qabyrşaqtaidy, tondy tegisteidi. Keremet ylğaldandyrady. Qūrylymy jeñil, suly. Birden siñedi. Men ony künde qoldanamyn. Men nätijege öte quanyştymyn!	\N
174	Екатерина	4	Хорошая эссенция, освежает лицо. Эффект накопительный. Кожа стала ровнее и чище. Немного пощипывает, если есть ранки. Расход экономичный. Цена высокая, но состав хороший. Буду пользоваться дальше.	{"images": []}	79	2026-01-01 14:38:06.653773	Good essence, refreshes the face. The effect is cumulative. The skin has become smoother and cleaner. It stings a little if there are wounds. The consumption is economical. The price is high, but the composition is good. I will continue to use it.	Jaqsy essentsiia, betti sergitedi. Äseri jinaqtalğan. Teri tegis jäne taza boldy. Jaralar bolsa, azdap şağyp ketedi. Tūtynu ünemdi. Bağasy joğary, biraq qūramy jaqsy. Men ony paidalanudy jalğastyramyn.	\N
175	Дарья	5	Концентрат шикарный! Кожа после него плотная, упругая. Лифтинг-эффект заметен. Увлажняет и питает отлично. Масла и экстракты работают на омоложение. Текстура легкая, не жирная. Впитывается быстро. Очень рекомендую!	{"images": []}	80	2026-01-14 14:38:06.653773	The concentrate is great! The skin after it is dense and elastic. The lifting effect is noticeable. Moisturizes and nourishes perfectly. Oils and extracts work for rejuvenation. The texture is light, not greasy. Absorbs quickly. I highly recommend it!	Kontsentrat keremet! Odan keiingi teri tyğyz jäne serpimdi bolady. Lifting äseri baiqalady. Keremet ylğaldandyrady jäne närlendiredi. Mailar men syğyndylar jasartu üşin jūmys isteidi. Qūrylymy jeñil, maily emes. Tez siñedi. Men ony öte ūsynamyn!	\N
181	Валентина	5	Масло просто сказка! Аромат розы божественный. Текстура шелковая, не жирная. Впитывается быстро, не оставляет пленки. Кожа после него мягкая, напитанная, сияющая. Лепестки василька внутри — очень красиво. Обожаю его!	{"images": []}	82	2026-02-25 14:38:06.653773	The oil is just a fairy tale! The rose scent is divine. The texture is silky, not greasy. Absorbs quickly and leaves no film. The skin after it is soft, nourished and radiant. Cornflower petals inside - very beautiful. I love it!	Mūnai - būl jai ğana ertegi! Rauşan hoş iisi qūdaiğa tän. Qūrylymy maily emes, jibektei. Tez siñedi jäne plenka qaldyrmaidy. Odan keiingi teri jūmsaq, närlengen jäne jarqyrağan bolady. Jügeri güliniñ japyraqtary işindegi - öte ädemi. Men ony jaqsy köremin!	\N
189	Марина	4	Хороший питательный бальзам. Жирноват, поэтому только на ночь. Но эффект супер — кожа гладкая и увлажненная. Успокаивает хорошо. Расход средний. Цена высокая, но качество на высоте. Хороший продукт для зимы.	{"images": []}	84	2026-03-04 14:38:06.653773	A good nourishing balm. A bit greasy, so only for the night. But the effect is superb - the skin is smooth and moisturized. Calms well. Consumption is average. The price is high, but the quality is high. A good product for winter.	Jaqsy närlendiretin balzam. Azdap maily, sondyqtan tek tünge arnalğan. Biraq äseri keremet - teri tegis jäne ylğaldanğan. Jaqsy tynyştandyrady. Tūtynu ortaşa. Bağasy joğary, biraq sapasy joğary. Qys mezgiline jaqsy önim.	\N
190	Анна	5	Мист отличный! Спасает от синего света и сухости в офисе. Распыление мелкодисперсное, как облачко. Увлажняет, освежает, фиксирует макияж. Запах розы очень приятный. Кожа выглядит свежей и сияющей. Всегда стоит на рабочем столе.	{"images": []}	85	2026-02-02 14:38:06.653773	Mist is excellent! Helps protect against blue light and dryness in the office. The spray is fine, like a cloud. Moisturizes, refreshes, fixes makeup. The smell of rose is very pleasant. Skin looks fresh and radiant. Always on the desktop.	Tūman tamaşa! Keñsedegi kök jaryq pen qūrğaqtyqtan qorğauğa kömektesedi. Bürikkiş jaqsy, būlt siiaqty. Ylğaldandyrady, sergitedi, makiiajdy bekitedi. Rauşan güliniñ iisi öte jağymdy. Teri balğyn jäne jarqyrağan körinedi. Ärqaşan jūmys üstelinde.	\N
184	Наталья	5	Флюид идеален для жирной кожи. Легкий, невесомый. Матирует отлично, жирный блеск не появляется долго. Увлажняет хорошо, не сушит. Пребиотики восстанавливают микробиом. Кожа стала чище и спокойнее. Очень довольна!	{"images": []}	83	2026-01-05 14:38:06.653773	The fluid is ideal for oily skin. Light, weightless. Mattifies perfectly, oily shine does not appear for a long time. Moisturizes well, does not dry out. Prebiotics restore the microbiome. The skin has become cleaner and calmer. Very pleased!	Sūiyqtyq maily terige öte qolaily. Jeñil, salmaqsyz. Keremet küñgirttenedi, maily jyltyr ūzaq uaqyt boiy paida bolmaidy. Jaqsy ylğaldandyrady, qūrğatpaidy. Prebiotikter mikrobiomany qalpyna keltiredi. Teri taza jäne tynyş boldy. Öte quanyştymyn!	\N
191	Юлия	5	Очень полезная штука для тех, кто сидит за компьютером. Защищает кожу, предотвращает старение. Увлажняет хорошо. Не липкий, не портит макияж. Состав хороший, антиоксиданты. Очень довольна покупкой. Рекомендую!	{"images": []}	85	2026-01-22 14:38:06.653773	A very useful thing for those who sit at the computer. Protects skin, prevents aging. Moisturizes well. Not sticky and doesn't ruin makeup. The composition is good, antioxidants. Very pleased with the purchase. I recommend!	Kompiuterde otyrğandar üşin öte paidaly närse. Terini qorğaidy, qartaiudy boldyrmaidy. Jaqsy ylğaldandyrady. Jabysqaq emes jäne makiiajdy būzbaidy. Qūramy jaqsy, antioksidanttar. Satyp aluğa öte riza. Men ūsynamyn!	\N
193	Виктория	5	Пудра просто супер! Очищает до скрипа, полирует кожу. Энзимы папайи и глина работают отлично. Поры чистые, черные точки исчезают. Кожа гладкая, сияющая. Не сушит, не царапает. Использую 2 раза в неделю. Очень довольна!	{"images": []}	86	2026-01-15 14:38:06.653773	The powder is just great! Cleans until squeaky, polishes the skin. Papaya enzymes and clay work great. Pores are clean, blackheads disappear. The skin is smooth and radiant. Doesn't dry out, doesn't scratch. I use it 2 times a week. Very pleased!	Ūntaq öte keremet! Syqyrlağanşa tazartady, terini jyltyratady. Papaiia fermentteri men balşyq keremet jūmys isteidi. Teri tesikteri taza, qara nükteler joğalady. Teri tegis jäne jarqyrağan. Qūrğatpaidy, syzatpaidy. Aptasyna 2 ret qoldanamyn. Öte quanyştymyn!	\N
197	Мария	5	Отличная умывалка на каждый день. Не нарушает барьер, кожа чувствует себя комфортно. Выравнивает тон, убирает тусклость. Бакучиол в составе работает на омоложение. Удобный дозатор. Состав натуральный. Рекомендую!	{"images": []}	87	2026-01-28 14:38:06.653773	An excellent wash for every day. Does not break the barrier, the skin feels comfortable. Evens out tone and removes dullness. Bakuchiol in the composition works for rejuvenation. Convenient dispenser. The composition is natural. I recommend!	Kündelikti tamaşa juu. Tosqauyldy būzbaidy, terini jaily sezinedi. Tondy tegisteidi jäne küñgirttikti ketiredi. Kompozitsiiadağy Bakuchiol jasartuğa äser etedi. Yñğaily dispenser. Qūramy tabiği. Men ūsynamyn!	\N
210	Марина	4	Хороший бальзам, но запах розы на любителя. Очищает отлично, не придерешься. Кожа мягкая. Цена высокая, но это Elemis. Баночка красивая. Если любите розу и люкс — берите, не пожалеете. Качество супер.	{"images": ["static/review_photos/91_2.jpg"]}	91	2026-01-04 14:38:06.653773	A good balm, but the rose scent is not for everyone. Cleans perfectly, you can't complain. The skin is soft. The price is high, but this is Elemis. The jar is beautiful. If you love rose and luxury, take it, you won’t regret it. The quality is super.	Jaqsy balzam, biraq rauşan hoş iisi bärine jaramaidy. Keremet tazartady, siz şağymdana almaisyz. Teri jūmsaq. Bağasy joğary, biraq būl Elemis. Qūmyrasy ädemi. Eger siz rauşan gülin jäne sän-saltanatty jaqsy körseñiz, ony alyñyz, ökinbeisiz. Sapasy super.	\N
205	Наталья	5	Эссенция — просто глоток воды для кожи! Увлажняет моментально и надолго. Кожа разглаживается, сияет. Гиалуронка и минералы работают отлично. Подготавливает кожу к крему идеально. Текстура водички, запах приятный. Обожаю её!	{"images": []}	90	2026-03-11 14:38:06.653773	The essence is just a sip of water for the skin! Moisturizes instantly and for a long time. The skin is smoothed and glows. Hyaluronic acid and minerals work great. Perfectly prepares the skin for the cream. The texture of the water, the smell is pleasant. I love her!	Mañyzy – terige bir jūtym su! Birden jäne ūzaq uaqyt ylğaldandyrady. Teri tegisteledi jäne jarqyraidy. Gialuron qyşqyly men mineraldar keremet jūmys isteidi. Terini kremge tamaşa daiyndaidy. Sudyñ qūrylymy, iisi jağymdy. Men ony jaqsy köremin!	\N
207	Ирина	4	Хорошая увлажняющая эссенция. Освежает, тонизирует. Кожа выглядит лучше. Цена высокая, но бренд люксовый. Упаковка красивая. Хороший дополнительный этап ухода. Мне понравилась.	{"images": []}	90	2026-01-14 14:38:06.653773	Good moisturizing essence. Refreshes, tones. Skin looks better. The price is high, but the brand is luxury. The packaging is beautiful. A good additional step of care. I liked it.	Jaqsy ylğaldandyratyn essentsiia. Sergitedi, sergitedi. Teri jaqsyraq körinedi. Bağasy joğary, biraq brend sän-saltanat. Qaptama ädemi. Jaqsy qosymşa kütim qadamy. Mağan ūnady.	\N
206	Светлана	5	Шикарный продукт. Кожа после неё напитанная, упругая, молодая. Морщинки от сухости исчезают. Впитывается быстро, не липкая. Усиливает действие крема. Очень экономичная. Пользуюсь каждый день. Рекомендую всем!	{"images": []}	90	2026-03-15 14:38:06.653773	Great product. The skin after it is nourished, elastic, young. Wrinkles from dryness disappear. Absorbs quickly and is not sticky. Strengthens the effect of the cream. Very economical. I use it every day. I recommend it to everyone!	Tamaşa önim. Odan keiingi teri närlenedi, serpimdi, jas bolady. Qūrğaqtyqtan äjimder joğalady. Tez siñedi, jabysqaq emes. Kremniñ äserin küşeitedi. Öte ünemdi. Men ony künde qoldanamyn. Men ony barlyğyna ūsynamyn!	\N
208	Елена	5	Мой самый любимый бальзам! Аромат розы просто божественный, как в спа. Текстура тающая, нежная. Смывает макияж идеально, кожа чистая и мягкая. Не сушит, а питает. Можно использовать как маску. Это просто наслаждение! Рекомендую!	{"images": ["static/review_photos/91_1.jpg"]}	91	2026-03-15 14:38:06.653773	My favorite balm! The rose scent is simply divine, like a spa. The texture is melting and tender. Removes makeup perfectly, leaving skin clean and soft. Doesn't dry out, but nourishes. Can be used as a mask. It's just a pleasure! I recommend!	Meniñ süiikti balzamym! Rauşan hoş iisi spa siiaqty jai ğana qūdai. Qūrylymy balqidy jäne näzik. Makiiajdy tamaşa ketiredi, terini taza jäne jūmsaq etedi. Qūrğatpaidy, biraq närlendiredi. Maska retinde qoldanuğa bolady. Būl jai ğana rahat! Men ūsynamyn!	\N
211	Анна	5	Лосьон просто чудо! Легкий, как молочко. Увлажняет отлично, успокаивает кожу моментально. Ромашка работает на ура. Не липкий, впитывается быстро. Кожа мягкая и нежная. Состав натуральный. Идеален для чувствительной кожи. Обожаю!	{"images": ["static/review_photos/92_1.avif"]}	92	2026-01-30 14:38:06.653773	The lotion is simply wonderful! Light as milk. Moisturizes perfectly and soothes the skin instantly. Chamomile works great. Not sticky, absorbs quickly. The skin is soft and delicate. The composition is natural. Ideal for sensitive skin. Adore!	Loson jai ğana keremet! Süt siiaqty jeñil. Terini tamaşa ylğaldandyrady jäne lezde tynyştandyrady. Romaşka keremet jūmys isteidi. Jabysqaq emes, tez siñedi. Teri jūmsaq jäne näzik. Qūramy tabiği. Sezimtal terige minsiz. Süiemin!	\N
212	Юлия	5	Отличное базовое средство. Восстанавливает pH, увлажняет, питает. Керамиды и центелла в составе — супер. Кожа выглядит здоровой и сияющей. Не забивает поры. Упаковка удобная. Цена доступная. Рекомендую всем!	{"images": ["static/review_photos/92_2.avif"]}	92	2025-12-20 14:38:06.653773	An excellent basic product. Restores pH, moisturizes, nourishes. Ceramides and centella in the composition are super. Skin looks healthy and radiant. Doesn't clog pores. The packaging is convenient. The price is affordable. I recommend it to everyone!	Tamaşa negizgi önim. rN qalpyna keltiredi, ylğaldandyrady, närlendiredi. Kompozitsiiadağy keramidter men tsentella super. Teri sau jäne jarqyrağan körinedi. Keuekterdi bitep tastamaidy. Qaptama yñğaily. Bağasy qoljetimdi. Men ony barlyğyna ūsynamyn!	\N
200	Алина	5	Лучший антивозрастной санскрин. Кожа после него плотная, упругая. Падина Павоника творит чудеса. Защищает от пигментации и старения. Очень комфортный в носке. Запах приятный, дорогой. Пользуюсь с удовольствием каждый день.	{"images": []}	88	2026-02-14 14:38:06.653773	The best anti-aging sunscreen. The skin after it is dense and elastic. Padina Pavonica works wonders. Protects against pigmentation and aging. Very comfortable to wear. The smell is pleasant, dear. I use it with pleasure every day.	Qartaiuğa qarsy eñ jaqsy künnen qorğaityn krem. Odan keiingi teri tyğyz jäne serpimdi bolady. Padina Pavonika keremetter jasaidy. Pigmentatsiiadan jäne qartaiudan qorğaidy. Kiiuge öte yñğaily. Iisi jağymdy, qymbattym. Men ony künde quanyşpen qoldanamyn.	\N
216	Екатерина	4	Хороший санскрин. Немного плотноват, но распределяется нормально. Матирует хорошо. Защищает отлично. Для проблемной кожи подходит. Цена адекватная. Хороший вариант на каждый день.	{"images": []}	93	2026-01-30 14:38:06.653773	Good Sanskrin. A little dense, but distributes well. Mattifies well. Protects perfectly. Suitable for problem skin. The price is reasonable. A good option for every day.	Jaqsy sanskrin. Azdap tyğyz, biraq jaqsy taralady. Jaqsy küñgirttenedi. Minsiz qorğaidy. Problemalyq terige qolaily. Bağasy qolaily. Är kün üşin jaqsy nūsqa.	\N
219	Диана	5	Замечательный крем! Приятная лёгкая текстура, быстро вписывается. После кожа увлажненная и мягкая. Использовала уже 2 баночки, определённо буду брать ещё.	{}	1	2026-03-24 14:25:00.421678	Wonderful cream! Nice light texture, fits quickly. Afterwards the skin is moisturized and soft. I've already used 2 jars and will definitely be buying more.	Keremet krem! Jaqsy jeñil qūrylym, tez säikes keledi. Sodan keiin teri ylğaldanğan jäne jūmsaq bolady. Men qazirdiñ özinde 2 bankany qoldandym jäne mindetti türde köbirek satyp alatyn bolamyn.	12
168	Марина	4	Хороший легкий крем. Увлажняет, успокаивает. Для зимы может быть слабоват, но для теплого времени года — супер. Запах травяной, приятный. Текстура нежная. Цена адекватная. Буду брать еще.	{"images": []}	56	2026-02-24 14:38:06.653773	Nice light cream. Moisturizes, soothes. It may be weak for winter, but for the warm season it’s super. The smell is herbal, pleasant. The texture is delicate. The price is reasonable. I'll take more.	Jaqsy jeñil krem. Ylğaldandyrady, tynyştandyrady. Qysta būl älsiz boluy mümkin, biraq jyly mezgil üşin būl öte jaqsy. Iisi şöptik, jağymdy. Teksturasy näzik. Bağasy qolaily. Men köbirek alamyn.	\N
166	Елена	5	Крем с полынью — спасение для проблемной кожи. Легкий, гелевый, впитывается быстро. Успокаивает воспаления, снимает красноту. Увлажняет отлично, не жирнит. Кожа стала чище и ровнее. Идеален на лето. Обожаю его!	{"images": []}	56	2025-12-29 14:38:06.653773	Wormwood cream is a salvation for problem skin. Lightweight, gel-like, absorbs quickly. Soothes inflammation, relieves redness. Moisturizes perfectly and is not greasy. The skin has become cleaner and smoother. Ideal for summer. I love it!	Jusan kremi - problemaly terige arnalğan qūtqaru. Jeñil, gel tärizdi, tez siñedi. Qabynudy basady, qyzarudy basady. Keremet ylğaldandyrady jäne maily emes. Teri taza jäne tegis boldy. Jaz üşin öte qolaily. Men ony jaqsy köremin!	\N
61	Мадина	5	Гель черного цвета, выглядит необычно! Отлично очищает поры благодаря углю, но при этом не сушит кожу за счет рисовой воды. Пенится средне, но очищает глубоко. Кожа после умывания матовая и бархатистая. Воспаления подсушивает, новые появляются реже.	{"images": []}	21	2026-02-16 14:38:06.653773	The gel is black and looks unusual! It perfectly cleanses pores thanks to charcoal, but does not dry out the skin due to rice water. It lathers medium but cleanses deeply. The skin after washing is matte and velvety. Inflammations dries out, new ones appear less often.	Gel qara jäne erekşe körinedi! Ol kömirdiñ arqasynda teri tesikterin tamaşa tazartady, biraq küriş suynyñ äserinen terini qūrğatpaidy. Ol ortaşa köpiredi, biraq tereñ tazartady. Juğannan keiin teri küñgirt jäne barqytty bolady. Qabynular kebedi, jañalary sirek paida bolady.	\N
62	Сабина	5	Очень мягкое средство для глубокого очищения. Частички угля работают как микро-скраб, но очень нежный. Хорошо смывает остатки макияжа и городской пыли. Лицо становится свежим и чистым до скрипа, но без стянутости. Подходит для ежедневного использования.	{"images": []}	21	2025-12-26 14:38:06.653773	A very gentle deep cleanser. Charcoal particles work like a micro-scrub, but very gentle. It removes makeup and city dust well. The face becomes fresh and squeaky clean, but without tightness. Suitable for daily use.	Öte näzik tereñ tazartqyş. Kömir bölşekteri mikro skrab siiaqty jūmys isteidi, biraq öte jūmsaq. Ol makiiajdy jäne qala şañyn jaqsy ketiredi. Bet balğyn jäne syqyrlai taza bolady, biraq tyğyzdausyz. Kündelikti qoldanuğa jaramdy.	\N
209	Ольга	5	Шикарное очищение. Бальзам растворяет все загрязнения, поры чистые. Кожа после него бархатная, увлажненная. Экстракт розы успокаивает. Салфетка в комплекте очень удобная. Расход экономичный. Лучшее средство для демакияжа!	{"images": []}	91	2026-03-14 14:38:06.653773	Great cleansing. The balm dissolves all impurities, leaving the pores clean. The skin after it is velvety and moisturized. Rose extract soothes. The included napkin is very convenient. The consumption is economical. The best makeup remover!	Tamaşa tazartu. Balzam barlyq kirdi eritip, teri tesikterin taza qaldyrady. Odan keiingi teri barqyt jäne ylğaldanğan. Rauşan syğyndysy tynyştandyrady. Qosylğan mailyq öte yñğaily. Tūtynu ünemdi. Eñ jaqsy makiiaj ketirgiş!	\N
133	Дарья	5	Сыворотка просто волшебная! Маслянистая текстура, но впитывается хорошо. Кожа после неё шелковая, напитанная. Морщинки разглаживаются, тон выравнивается. Ретиноид нового поколения работает мягко, без шелушений. Эффект виден уже через неделю.	{"images": []}	45	2025-12-17 14:38:06.653773	The serum is simply magical! Oily texture, but absorbs well. The skin after it is silky and nourished. Wrinkles are smoothed out, tone is evened out. The new generation retinoid works gently, without flaking. The effect is visible within a week.	Sarysu jai ğana siqyrly! Maily qūrylym, biraq jaqsy siñedi. Odan keiingi teri jibektei jäne närlenedi. Äjimder tegisteledi, ton tegisteledi. Jaña buyn retinoidtary qabyrşaqsyz, jūmsaq jūmys isteidi. Äseri bir apta işinde baiqalady.	\N
135	Анастасия	4	Хорошая сыворотка, но жирновата. Использую только вечером. Питает отлично, убирает сухость. Антивозрастной эффект есть, кожа стала плотнее. Поры не забивает. Удобная пипетка. Для сухой возрастной кожи — находка.	{"images": []}	45	2026-02-13 14:38:06.653773	Good serum, but a bit greasy. I only use it in the evening. Nourishes well and removes dryness. There is an anti-aging effect, the skin has become denser. Doesn't clog pores. Convenient pipette. For dry, aging skin - a godsend.	Jaqsy sarysu, biraq azdap maily. Men ony keşke ğana qoldanamyn. Jaqsy närlendiredi jäne qūrğaqtyqty ketiredi. Qartaiuğa qarsy äseri bar, teri tyğyzyraq boldy. Keuekterdi bitep tastamaidy. Yñğaily pipetka. Qūrğaq, qartaiğan terige - qūdaidyñ syiy.	\N
214	Виктория	5	Лучший минеральный санскрин! Не выбеливает, не лежит маской. Успокаивает кожу, матирует. Цинк подсушивает воспаления. Защита надежная. Кожа чувствует себя комфортно. Не забивает поры. Очень довольна покупкой!	{"images": []}	93	2026-03-10 14:38:06.653773	The best mineral sunscreen! Doesn't whiten, doesn't act like a mask. Soothes the skin and mattifies it. Zinc dries out inflammation. The protection is reliable. The skin feels comfortable. Doesn't clog pores. Very happy with the purchase!	Eñ jaqsy mineraldy künnen qorğaityn krem! Ağartpaidy, maska siiaqty äreket etpeidi. Terini tynyştandyrady jäne jyltyr etedi. Myryş qabynudy ketiredi. Qorğanys senimdi. Teri jaily sezinedi. Keuekterdi bitep tastamaidy. Satyp aluğa öte quanyştymyn!	\N
17	Александра	4	Тонер рабочий, но запах на любителя — пахнет травами и розмарином. Хорошо доочищает кожу после умывания, ватный диск иногда показывает остатки загрязнений. Поры визуально стягивает. Немного пощипывает при нанесении, если есть ранки, но быстро проходит. Кожа стала меньше жирниться в Т-зоне.	{"images": []}	6	2026-02-03 14:38:06.653773	The toner works, but the smell is not for everyone - it smells like herbs and rosemary. It cleanses the skin well after washing; the cotton pad sometimes shows residual impurities. Pores are visually tightened. It stings a little when applied if there are wounds, but it goes away quickly. The skin became less oily in the T-zone.	Toner jūmys isteidi, biraq iis bärine jaramaidy - şöpter men rozmarinniñ iisi bar. Juğannan keiin terini jaqsy tazartady; maqta jastyqşasy keide qaldyq qospalardy körsetedi. Keuekter vizualdy türde tarylady. Jaralar bolsa, jaqqanda azdap şağyp ketedi, biraq tez ketedi. Teri T-aimağynda az maily boldy.	\N
79	Ирина	5	Маска дает мгновенный эффект осветления и сияния. Кожа после неё фарфоровая, тон ровный. Синий минерал в составе успокаивает и снимает красноту. Держу 15 минут, смываю — и красавица. Отлично подходит перед важным мероприятием, когда нужно выглядеть свежо.	{"images": []}	27	2026-01-27 14:38:06.653773	The mask gives an instant brightening and radiance effect. The skin after it is porcelain, the tone is even. The blue mineral in the composition soothes and relieves redness. I leave it on for 15 minutes, wash it off, and it’s beautiful. Great before an important event when you need to look fresh.	Maska lezde ağartu jäne jarqyrau äserin beredi. Odan keiingi teri farfor, öñi birkelki. Kompozitsiiadağy kök mineral qyzarudy tynyştandyrady jäne jeñildetedi. Men ony 15 minutqa qaldyramyn, ony juamyn jäne ol ädemi. Jaña körinu qajet bolğanda mañyzdy oqiğa aldynda tamaşa.	\N
56	Аделина	5	Отличный базовый увлажняющий крем. Не забивает поры, кожа после него дышит. Гиалуроновая кислота разного молекулярного веса работает во всех слоях. Лицо становится гладким и упругим. Запах легкий, ненавязчивый. Упаковка выглядит очень стильно.	{"images": []}	19	2025-12-17 14:38:06.653773	Great basic moisturizer. Doesn't clog pores, skin breathes after using it. Hyaluronic acid of different molecular weights works in all layers. The face becomes smooth and elastic. The smell is light, unobtrusive. The packaging looks very stylish.	Tamaşa negizgi ylğaldandyrğyş. Teri tesikterin bitep tastamaidy, ony qoldanğannan keiin teri tynys alady. Är türli molekulalyq salmaqtağy gialuron qyşqyly barlyq qabattarda jūmys isteidi. Bet tegis jäne serpimdi bolady. Iisi jeñil, közge körinbeidi. Qaptama öte stildi körinedi.	\N
187	Елена	5	Бальзам — спасение для сухой и чувствительной кожи. Плотный, питательный, но тает на лице. Успокаивает раздражения, убирает красноту. Использую как ночную маску. Утром кожа мягкая, напитанная, здоровая. Аромат цветов чудесный. Обожаю!	{"images": []}	84	2026-02-02 14:38:06.653773	Balm is a salvation for dry and sensitive skin. Dense, nutritious, but melts on the face. Soothes irritation and removes redness. I use it as a night mask. In the morning, the skin is soft, nourished, healthy. The aroma of flowers is wonderful. Adore!	Balzam - qūrğaq jäne sezimtal terige arnalğan qūtqaru. Tyğyz, qorektik, biraq betinde eridi. Titirkenudi basady jäne qyzarudy ketiredi. Men ony tüngi maska retinde qoldanamyn. Tañerteñ teri jūmsaq, närlengen, sau bolady. Gülderdiñ hoş iisi keremet. Süiemin!	\N
192	Татьяна	4	Хороший мист, освежает. Приятно пахнет. Увлажняет неплохо. Насчет защиты от синего света сложно сказать, но верю производителю. Расход большой, быстро заканчивается. Цена доступная. Хороший продукт.	{"images": []}	85	2026-02-11 14:38:06.653773	Good mist, refreshing. Smells nice. Moisturizes well. It’s hard to say about blue light protection, but I trust the manufacturer. The consumption is high and it runs out quickly. The price is affordable. Good product.	Jaqsy tūman, sergitedi. Jağymdy iis. Jaqsy ylğaldandyrady. Kök jaryqtan qorğau turaly aitu qiyn, biraq men öndiruşige senemin. Tūtynu joğary jäne ol tez bitedi. Bağasy qoljetimdi. Jaqsy önim.	\N
194	Надежда	5	Отличное средство для глубокого очищения. Выравнивает рельеф, убирает тусклость. Лицо после неё свежее и розовое. Пенится хорошо. Расход очень экономичный. Натуральный состав. Рекомендую всем для гладкости кожи!	{"images": []}	86	2026-02-18 14:38:06.653773	An excellent product for deep cleansing. Evens out the relief, removes dullness. After using it, your face is fresh and pink. Foams well. The consumption is very economical. Natural composition. I recommend it to everyone for smooth skin!	Tereñ tazartuğa arnalğan tamaşa önim. Relefti tegisteidi, küñgirttikti joiady. Ony qoldanğannan keiin betiñiz balğyn jäne qyzğylt bolady. Jaqsy köbiktenedi. Tūtynu öte ünemdi. Tabiği kompozitsiia. Men ony barlyğyna tegis teri üşin ūsynamyn!	\N
58	Лейла	5	Очень мягкая скатка, не травмирует кожу. Гель на водной основе, катышки образуются легко. Отлично полирует кожу, убирает ороговевший слой. Лицо после использования гладкое и сияющее. Не сушит и не стягивает, подходит для частого применения.	{"images": []}	20	2026-01-01 14:38:06.653773	Very soft roll, does not injure the skin. Water-based gel, pellets form easily. Perfectly polishes the skin, removes the stratum corneum. The face is smooth and radiant after use. Does not dry out or tighten, suitable for frequent use.	Öte jūmsaq orama, terini zaqymdamaidy. Su negizindegi gel, tüiirşikter oñai tüziledi. Perfectly polishes the skin, removes the stratum corneum. Qoldanğannan keiin bet tegis jäne jarqyraidy. Keppeidi nemese taryltpaidy, jii qoldanuğa jaramdy.	\N
70	Меруерт	5	Двухфазная эссенция просто волшебная! Перед использованием нужно встряхнуть. Она дает невероятное сияние и питание. Кожа становится бархатной, напитанной маслами, но без жирности. Отлично восстанавливает обезвоженную кожу. Использую вместо сыворотки.	{"images": []}	24	2026-02-10 14:38:06.653773	The two-phase essence is simply magical! Shake before use. It gives incredible shine and nutrition. The skin becomes velvety, nourished with oils, but without greasiness. Perfectly restores dehydrated skin. I use it instead of serum.	Eki fazaly män jai ğana siqyrly! Qoldanar aldynda şaiqañyz. Ol keremet jyltyr men när beredi. Teri barqyttai bolady, mailarmen qorektenedi, biraq mailanbaidy. Qūrğağan terini tamaşa qalpyna keltiredi. Men ony sarysudyñ ornyna qoldanamyn.	\N
84	Екатерина	4	Сильное очищающее средство, для чувствительной кожи может быть агрессивным. Я использую через день. Отлично убирает жирный блеск и матирует. Осветляющий эффект заметен через пару недель. Удобный флакон с дозатором. Обязательно нужен тоник после.	{"images": []}	28	2026-02-24 14:38:06.653773	A strong cleanser that may be aggressive for sensitive skin. I use it every other day. Perfectly removes oily shine and mattifies. The brightening effect is noticeable after a couple of weeks. Convenient bottle with dispenser. You definitely need a toner after.	Sezimtal terige agressivti boluy mümkin küşti tazartqyş. Men ony kün saiyn qoldanamyn. Maily jyltyrdy tamaşa joiady jäne küñgirttendiredi. Ağartu äseri birneşe aptadan keiin baiqalady. Dispenseri bar yñğaily bötelke. Osydan keiin sizge mindetti türde tonik qajet.	\N
55	Камилла	5	Крем с очень интересной текстурой, тает на коже. Увлажнение дает мощное, кожа буквально напитывается влагой. Сок кокоса в составе приятно освежает. Использую его утром, он быстро впитывается и не конфликтует с тональным кремом. Шелушения убирает на раз.	{"images": []}	19	2026-01-23 14:38:06.653773	A cream with a very interesting texture that melts into the skin. The hydration is powerful, the skin is literally saturated with moisture. The coconut juice in the composition is pleasantly refreshing. I use it in the morning, it is quickly absorbed and does not conflict with foundation. Removes peeling in one go.	Terige eritin öte qyzyqty qūrylymy bar krem. Ylğaldandyru küşti, teri ylğalğa qanyqqan. Kompozitsiiadağy kokos şyryny jağymdy sergitedi. Tañerteñ qoldanamyn, tez siñedi, tonaldy kremge qaişy kelmeidi. Bir ärekette pilingti ketiredi.	\N
6	Кристина	4	Неплохой базовый гель на каждый день. Очищает мягко, не пересушивает, поддерживает гидролипидный баланс. Мне нравится, что в составе есть витамин С для антиоксидантного эффекта. Для жирной кожи может показаться слишком мягким, но для моей комбинированной подошел отлично. Использую утром и вечером.	{"images": []}	2	2026-03-09 14:38:06.653773	A good base gel for every day. Cleanses gently, does not dry out, maintains hydrolipid balance. I like that it contains vitamin C for an antioxidant effect. It may seem too soft for oily skin, but it worked great for my combination skin. I use it morning and evening.	Kündelikti qoldanuğa jaqsy negizdik gel. Jūmsaq tazartady, qūrğatpaidy, gidrolipidti tepe-teñdikti saqtaidy. Mağan onyñ qūramynda antioksidanttyq äser beretin S därumeni bar ekeni ūnaidy. Maily terige tym jūmsaq bolyp körinui mümkin, biraq meniñ aralas terim üşin tamaşa jūmys istedi. Men tañerteñ jäne keşke qoldanamyn.	\N
12	Анастасия	5	Бюджетный и рабочий продукт от Аравии. Гель густой, пенится средне, но очищает великолепно. Заметила, что при регулярном использовании кожа стала более матовой и гладкой. Помогает бороться с постакне и выравнивает тон. Обязательно использую после него тоник, чтобы восстановить pH.	{"images": ["static/review_photos/4_1.jpg", "static/review_photos/4_2.jpg"]}	4	2025-12-30 14:38:06.653773	Budget and working product from Arabia. The gel is thick, foams moderately, but cleanses perfectly. I noticed that with regular use my skin became more matte and smooth. Helps fight acne and even out tone. I definitely use a toner after it to restore the pH.	Arabiiadan kelgen biudjet jäne jūmys önimi. Gel qalyñ, ortaşa köbiktenedi, biraq tamaşa tazartady. Tūraqty qoldanu arqyly terimniñ küñgirt jäne tegis bolğanyn baiqadym. Bezeumen küresuge jäne birkelki tonusqa kömektesedi. Men odan keiin rN qalpyna keltiru üşin mindetti türde tonik qoldanamyn.	\N
14	Юлия	5	Отличная замена агрессивным пилингам. Пудра при контакте с водой превращается в нежную пенку. Папаин отлично растворяет сальные пробки, поры становятся заметно чище. Кожа после неё дышит, становится очень гладкой и мягкой на ощупь. Расход очень экономичный, банки хватит надолго.	{"images": ["static/review_photos/5_2.jpeg", "static/review_photos/5_3.jpeg"]}	5	2026-01-10 14:38:06.653773	An excellent replacement for aggressive peelings. The powder turns into a delicate foam upon contact with water. Papain perfectly dissolves sebaceous plugs, pores become noticeably cleaner. The skin breathes after it, becomes very smooth and soft to the touch. The consumption is very economical, the can will last for a long time.	Agressivti pilingterge tamaşa auystyru. Ūntaq sumen janasqanda näzik köbikke ainalady. Papain maily tyğyndardy tamaşa eritedi, tesikter aitarlyqtai taza bolady. Teri odan keiin tynys alady, janasu kezinde öte tegis jäne jūmsaq bolady. Tūtynu öte ünemdi, banka ūzaq uaqytqa jetedi.	\N
51	Оксана	4	Хороший вариант для знакомства с кислотами. Действует очень мягко и постепенно. Тон лица стал ровнее, кожа выглядит свежее. Немного подсушивает воспаления. Для тех, кто привык к сильным пилингам, может показаться слабым, но для ежедневного ухода — супер.	{"images": []}	17	2026-02-04 14:38:06.653773	A good option for getting to know acids. It acts very gently and gradually. The complexion has become smoother and the skin looks fresher. Dries out inflammation a little. For those who are used to strong peelings, it may seem weak, but for daily care it is super.	Qyşqyldarmen tanysudyñ jaqsy nūsqasy. Ol öte jūmsaq jäne birtindep äreket etedi. Teri tegistelip, teri balğyn körinedi. Qabynudy azdap qūrğatady. Küşti pilingterge üirengender üşin būl älsiz bolyp körinui mümkin, biraq kündelikti kütim üşin būl super.	\N
2	Марина	5	Использую эти пэды вместо утреннего тонера, когда нет времени на долгий уход. Очень удобно: протерла лицо рельефной стороной для легкого пилинга, а гладкой — для увлажнения. Березовый сок в составе действительно работает, кожа становится мягкой и бархатистой. Отлично подготавливает лицо к макияжу, тон ложится ровнее. Однозначно буду брать еще.	{"images": []}	1	2026-01-23 14:38:06.653773	I use these pads instead of morning toner when I don’t have time for long-term care. Very convenient: I wiped my face with the textured side for light peeling, and the smooth side for moisturizing. The birch sap in the composition really works, the skin becomes soft and velvety. Perfectly prepares the face for makeup, the tone goes on more evenly. I will definitely buy more.	Ūzaq merzimdi kütimge uaqytym bolmağan kezde tañğy tonerdiñ ornyna osy jastyqşalardy qoldanamyn. Öte yñğaily: betimdi jeñil piling üşin teksturaly jağymen, ylğaldandyru üşin tegis jağymen sürttim. Kompozitsiiadağy qaiyñ şyryny şynymen jūmys isteidi, teri jūmsaq jäne barqyt bolady. Betti makiiajğa tamaşa daiyndaidy, ton birkelki bolady. Men mindetti türde köbirek satyp alamyn.	\N
8	Алина	5	Очень люблю средства с керамидами, и эта сыворотка не подвела. Она дает глубокое увлажнение и питание, при этом не жирнит кожу. Использую её на ночь под крем, утром лицо выглядит отдохнувшим и сияющим. Заметила, что кожа стала менее реактивной и чувствительной. Упаковка удобная и гигиеничная.	{"images": []}	3	2026-02-12 14:38:06.653773	I really love products with ceramides, and this serum did not disappoint. It provides deep hydration and nutrition without making the skin oily. I use it at night under cream, and in the morning my face looks rested and radiant. I noticed that my skin became less reactive and sensitive. The packaging is convenient and hygienic.	Men keramidteri bar önimderdi jaqsy köremin, būl sarysu köñilimdi qaldyrmady. Terini maily qylmai, tereñ ylğaldandyrady jäne qorektendiredi. Men ony tünde kremniñ astyna qoldanamyn, al tañerteñ betim tynyğyp, jarqyrağan körinedi. Men terimniñ reaktivtiligi men sezimtaldyğy tömendegenin baiqadym. Qaptama yñğaily jäne gigienalyq.	\N
20	Ксения	5	Очень понравился эффект сужения пор. Конечно, они не исчезли совсем, но стали гораздо менее заметными. Пантенол в составе хорошо успокаивает кожу после кислот. Тонер имеет приятную отдушку и не оставляет липкой пленки. Отлично подходит для комбинированной кожи, склонной к жирности.	{"images": []}	7	2025-12-18 14:38:06.653773	I really liked the pore-narrowing effect. Of course, they did not disappear completely, but they became much less noticeable. Panthenol in the composition soothes the skin well after acids. The toner has a pleasant fragrance and does not leave a sticky film. Great for combination skin prone to oily skin.	Mağan teri tesigin taryltu äseri qatty ūnady. Ärine, olar tolyğymen joğalyp ketpedi, biraq olar äldeqaida az baiqaldy. Qūramyndağy pantenol qyşqyldardan keiin terini jaqsy tynyştandyrady. Tonerdiñ jağymdy iisi bar jäne jabysqaq plenka qaldyrmaidy. Maily terige beiim aralas terige tamaşa.	\N
35	Нина	5	Очень эффективный крем. Боялась раздражения от ретиналя, но формула очень сбалансированная и мягкая. Темные круги стали светлее, взгляд более свежий. Текстура легкая, быстро впитывается. Главное — не забывать про SPF днем. Однозначно рекомендую к покупке.	{"images": []}	12	2025-12-31 14:38:06.653773	Very effective cream. I was afraid of irritation from retinal, but the formula is very balanced and soft. Dark circles have become lighter, the look is fresher. The texture is light and quickly absorbed. The main thing is not to forget about SPF during the day. I definitely recommend purchasing.	Öte tiimdi krem. Men torly qabyqtyñ titirkenuinen qoryqtym, biraq formulasy öte teñdestirilgen jäne jūmsaq. Qara şeñberler jeñilirek boldy, körinis jañarady. Qūrylymy jeñil jäne tez siñedi. Eñ bastysy, kün işinde SPF turaly ūmytpau kerek. Men mindetti türde satyp aluğa keñes beremin.	\N
64	Дана	5	Шикарный крем с пептидами! Текстура тающая, очень питательная. Хорошо увлажняет тонкую кожу вокруг глаз, разглаживает сеточку морщин. Бакучиол в составе работает как мягкий ретинол. Взгляд становится более открытым и свежим. Отеки по утрам стали меньше.	{"images": []}	22	2026-01-10 14:38:06.653773	Gorgeous cream with peptides! The texture is melting, very nourishing. Well moisturizes the thin skin around the eyes, smoothes out the network of wrinkles. Bakuchiol in the composition works like a soft retinol. The look becomes more open and fresh. Swelling in the morning has become less.	Peptidteri bar keremet krem! Qūrylymy balqidy, öte närlendiredi. Köz ainalasyndağy jūqa terini jaqsy ylğaldandyrady, äjimderdiñ toryn tegisteidi. Kompozitsiiadağy Bakuhiol jūmsaq retinol siiaqty jūmys isteidi. Körinis aşyq jäne balğyn bolady. Tañerteñ isinu azaiady.	\N
34	Галина	5	Это просто находка для возрастной кожи век! Ретиналь действует мягче ретинола, но эффект виден уже через пару недель. Мелкие морщинки разгладились, кожа под глазами стала плотнее. Крем не сушит, наоборот, хорошо увлажняет благодаря женьшеню. Использую только на ночь.	{"images": []}	12	2025-12-19 14:38:06.653773	This is simply a godsend for aging eyelid skin! Retinal is gentler than retinol, but the effect is visible after a couple of weeks. Fine wrinkles smoothed out, the skin under the eyes became denser. The cream does not dry out; on the contrary, it moisturizes well thanks to ginseng. I only use it at night.	Būl jai ğana qartaiu qabaq terisine arnalğan qūdai! Retinol retinolğa qarağanda jūmsaq, biraq äseri birneşe aptadan keiin körinedi. Jiñişke äjimder tegisteldi, közdiñ astyndağy teri tyğyzyraq boldy. Krem keptirmeidi; kerisinşe, jenşendiñ arqasynda jaqsy ylğaldandyrady. Men ony tünde ğana qoldanamyn.	\N
44	Алла	5	Очень мягкое и эффективное очищение. Бальзам не имеет запаха, что для меня огромный плюс. Легко эмульгируется с водой и смывается без остатка. Не сушит кожу, не забивает поры. Упаковка лаконичная, есть лопаточка в комплекте. Отлично подходит для первого этапа очищения.	{"images": []}	15	2025-12-23 14:38:06.653773	Very gentle and effective cleansing. The balm is odorless, which is a huge plus for me. Easily emulsifies with water and washes off without leaving any residue. Doesn't dry out the skin or clog pores. The packaging is simple and includes a spatula. Great for the first stage of cleansing.	Öte jūmsaq jäne tiimdi tazartu. Balzam iissiz, būl men üşin ülken plius. Sumen oñai emulsiialanady jäne qaldyq qaldyrmai juylady. Terini qūrğatpaidy jäne tesikterdi bitep tastamaidy. Qaptama qarapaiym jäne şpateldi qamtidy. Tazartudyñ birinşi kezeñi üşin tamaşa.	\N
15	Ирина	4	Хорошая пудра, но нужно быть аккуратным, если есть активные воспаления. Мне нравится эффект 'отполированного' лица. Пигментация немного посветлела спустя месяц использования. Немного сушит, поэтому сразу после наношу увлажняющую маску или жирный крем. За свою цену продукт отличный.	{"images": ["static/review_photos/5_1.jpg"]}	5	2025-12-30 14:38:06.653773	Good powder, but you need to be careful if there is active inflammation. I like the effect of the 'polished' face. The pigmentation has lightened a little after a month of use. It dries a little, so immediately after I apply a moisturizing mask or rich cream. For the price the product is excellent.	Jaqsy ūntaq, biraq belsendi qabynu bolsa, abai bolu kerek. Mağan «jyltyratylğan» bettiñ äseri ūnaidy. Bir ai qoldanğannan keiin pigmentatsiia azdap jeñildedi. Ol azdap kebedi, sondyqtan men ylğaldandyratyn maskany nemese bai kremdi qoldanğannan keiin birden. Bağasy üşin önim tamaşa.	\N
24	Валерия	5	Профессиональный крем по доступной цене. Мне нравится, что он не забивает поры и не провоцирует прыщи, что часто бывает с SPF кремами. Кожа под ним дышит. Увлажняет достаточно хорошо, иногда даже не наношу дневной крем под него. Запах нейтральный, косметический.	{"images": []}	8	2026-01-11 14:38:06.653773	Professional cream at an affordable price. I like that it doesn't clog pores or cause breakouts, which often happens with SPF creams. The skin underneath breathes. It moisturizes quite well, sometimes I don’t even apply day cream underneath it. The smell is neutral, cosmetic.	Qoljetimdi bağada käsibi krem. Mağan onyñ teri tesigin bitep tastamaityny nemese SPF kremderinde jii bolatyn börtpelerdi tudyrmaityny ūnaidy. Astyñğy teri tynys alady. Ol öte jaqsy ylğaldandyrady, keide astyna kündizgi kremdi de jaqpaimyn. Iisi beitarap, kosmetikalyq.	\N
37	Тамара	5	Самая нежная скатка, которую я пробовала. Гель очень деликатно отшелушивает ороговевшие клетки, не царапая кожу. Катышки образуются быстро, собирают всю грязь. После использования кожа гладкая, как у младенца, и сияет. Запах цветков абрикоса просто божественный!	{"images": []}	13	2026-01-17 14:38:06.653773	The most delicate roll I've ever tried. The gel very delicately exfoliates dead cells without scratching the skin. The pellets form quickly and collect all the dirt. After use, the skin is baby smooth and glowing. The smell of apricot flowers is simply divine!	Men qoldanyp körgen eñ näzik oram. Gel terini syzatpai, öli jasuşalardy öte näzik qabyrşaqtaidy. Tüiirşikter tez qalyptasyp, barlyq kirdi jinaidy. Qoldanğannan keiin balanyñ terisi tegis jäne jyltyr bolady. Örik gülderiniñ iisi jai ğana qūdai!	\N
46	Майя	5	Спасение для моей реактивной кожи! Зеленый чай и пантенол моментально успокаивают покраснения и снимают зуд. Сыворотка легкая, водянистая, впитывается за секунды. Отлично увлажняет и восстанавливает барьер. Летом использую её соло, увлажнения хватает.	{"images": []}	16	2026-01-24 14:38:06.653773	A lifesaver for my reactive skin! Green tea and panthenol instantly soothe redness and relieve itching. The serum is light, watery, and absorbs in seconds. Perfectly moisturizes and restores the barrier. In the summer I use it solo, it provides enough moisture.	Meniñ reaktivti terim üşin qūtqaruşy! Jasyl şai men pantenol qyzarudy dereu tynyştandyrady jäne qyşudy basady. Sarysu jeñil, suly jäne sekundtarda siñedi. Tosqauyldy tamaşa ylğaldandyrady jäne qalpyna keltiredi. Jazda men ony jeke qoldanamyn, ol jetkilikti ylğal beredi.	\N
27	Маргарита	4	Интересный продукт с необычной текстурой. Хорошо увлажняет и смягчает кожу, убирает шелушения. Мне нравится лаконичный дизайн и удобный дозатор. Цена высокая, но состав очень богатый и технологичный. Для обезвоженной кожи — настоящее спасение в отопительный сезон.	{"images": ["static/review_photos/9_1.jpg", "static/review_photos/9_2.jpg"]}	9	2026-03-02 14:38:06.653773	An interesting product with an unusual texture. Well moisturizes and softens the skin, removes flaking. I like the sleek design and convenient dispenser. The price is high, but the composition is very rich and technologically advanced. For dehydrated skin - a real salvation during the heating season.	Erekşe qūrylymy bar qyzyqty önim. Terini jaqsy ylğaldandyrady jäne jūmsartady, qabyrşaqtardy ketiredi. Mağan tegis dizain jäne yñğaily dispenser ūnaidy. Bağasy joğary, biraq qūramy öte bai jäne tehnologiialyq jağynan jetildirilgen. Susyz teri üşin - jylytu mausymynda nağyz qūtqaru.	\N
22	Ангелина	5	Наконец-то нашла солнцезащитный крем, который не выбеливает лицо и не лежит маской. Текстура легкая, впитывается быстро, не оставляет жирного блеска. Использую его каждый день перед выходом на улицу. Защищает отлично, пигментация не усилилась за лето. Плюс он еще и увлажняет благодаря пантенолу.	{"images": []}	8	2026-02-27 14:38:06.653773	I finally found a sunscreen that doesn’t whiten my face and doesn’t act like a mask. The texture is light, absorbs quickly and does not leave a greasy sheen. I use it every day before going outside. It protects perfectly, pigmentation has not increased over the summer. Plus it also moisturizes thanks to panthenol.	Men betimdi ağartpaityn jäne maska siiaqty äreket etpeitin künnen qorğaityn krem taptym. Qūrylymy jeñil, tez siñedi jäne maily jyltyr qaldyrmaidy. Men ony künde syrtqa şyğar aldynda qoldanamyn. Ol tamaşa qorğaidy, pigmentatsiia jazda köbeigen joq. Sonymen qatar ol pantenoldyñ arqasynda ylğaldandyrady.	\N
39	Вера	4	Хорошая скатка, справляется со своей задачей. Очищает поры, выравнивает рельеф. Мне нравится, что она не сушит кожу, как многие другие пилинги. Использую раз в неделю. Тюбик удобный, расход средний. Для глубокой чистки может быть слабовата, но для поддержания эффекта — супер.	{"images": []}	13	2026-03-12 14:38:06.653773	Good roll, does the job. Cleanses pores and evens out the texture. I like that it doesn't dry out the skin like many other peels. I use it once a week. The tube is convenient, consumption is average. It may be a little weak for deep cleaning, but for maintaining the effect it’s superb.	Jaqsy rolik, tapsyrmany oryndaidy. Keuekti tazartady jäne qūrylymyn tegisteidi. Mağan onyñ köptegen basqa pilingter siiaqty terini qūrğatpaityny ūnaidy. Men ony aptasyna bir ret qoldanamyn. Tütik yñğaily, tūtynu ortaşa. Būl tereñ tazalau üşin älsiz boluy mümkin, biraq äserdi saqtau üşin būl keremet.	\N
213	Татьяна	4	Хороший легкий лосьон. Для жирной кожи летом заменяет крем. Успокаивает покраснения. Запаха нет. Расход средний. Хороший продукт на каждый день. Мне понравился.	{"images": []}	92	2026-02-10 14:38:06.653773	Nice light lotion. For oily skin, replaces cream in summer. Soothes redness. There is no smell. Consumption is average. A good product for every day. I liked it.	Jaqsy jeñil loson. Maily terige arnalğan kremdi jazda auystyrady. Qyzarudy basady. Iisi joq. Tūtynu ortaşa. Är kün üşin jaqsy önim. Mağan ūnady.	\N
76	Наталья	5	Крем с мочевиной — это спасение для очень сухой кожи. Моментально убирает стянутость и шелушения. Текстура легкая, впитывается быстро, не оставляет жирного блеска. Кожа становится мягкой и гладкой. Использую и для лица, и для рук иногда. Отличное соотношение цены и качества.	{"images": []}	26	2026-01-14 14:38:06.653773	Urea cream is a salvation for very dry skin. Instantly removes tightness and flaking. The texture is light, absorbs quickly and does not leave a greasy sheen. The skin becomes soft and smooth. I use it on my face and hands sometimes. Excellent value for money.	Mochevina kremi - öte qūrğaq terige arnalğan qūtqaru. Tyğyzdyq pen qabyrşaqtanudy lezde joiady. Qūrylymy jeñil, tez siñedi jäne maily jyltyr qaldyrmaidy. Teri jūmsaq jäne tegis bolady. Men ony keide betime jäne qolyma qoldanamyn. Aqşa üşin tamaşa qūndylyq.	\N
68	Айгерим	5	Отличное средство от акне. Регулирует себум, лицо меньше жирнится днем. PHA-кислоты мягко отшелушивают, не вызывая шелушений. Кожа стала чище и глаже. Использую в вечернем уходе, днем обязательно SPF. Очень рекомендую тем, кто мучается с высыпаниями.	{"images": []}	23	2025-12-17 14:38:06.653773	An excellent acne remedy. Regulates sebum, the face becomes less oily during the day. PHA acids gently exfoliate without causing flaking. The skin has become cleaner and smoother. I use it in my evening care, and during the day I always use SPF. I highly recommend it to those who suffer from rashes.	Bezeuge qarsy tamaşa qūral. Maidy retteidi, kündiz bet mailanuy azaiady. PHA qyşqyldary qabyrşaqtanudy tudyrmai aqyryn qabyrşaqtaidy. Teri taza jäne tegis boldy. Men ony keşki kütimde qoldanamyn, al kündiz ünemi SPF qoldanamyn. Men ony börtpelerden zardap şegetinderge ūsynamyn.	\N
74	Аружан	5	Отличное средство для демакияжа. Справляется даже со стойкой помадой и тушью. Состав натуральный, без агрессивных ПАВ. Большой объем, хватает надолго. Кожа после очищения чистая и свежая. Подходит для чувствительной кожи, не вызывает покраснений.	{"images": []}	25	2026-01-13 14:38:06.653773	An excellent makeup remover. It even copes with stubborn lipstick and mascara. The composition is natural, without aggressive surfactants. Large volume, lasts a long time. The skin after cleansing is clean and fresh. Suitable for sensitive skin, does not cause redness.	Keremet makiiaj ketirgiş. Ol tipti qyñyr dalap pen tuşmen de küresedi. Qūramy tabiği, agressivti bettik belsendi zattarsyz. Ülken kölemdi, ūzaq uaqytqa sozylady. Tazartudan keiingi teri taza jäne balğyn bolady. Sezimtal terige qolaily, qyzarudy tudyrmaidy.	\N
26	София	5	Эта сыворотка заменила мне и тонер, и эссенцию. Очень экономичная, пары капель хватает на все лицо и шею. Кожа после неё сияет изнутри, выглядит очень холеной. Сквалан отлично восстанавливает липидный слой. Использую утром под макияж — тон ложится идеально ровно.	{"images": ["static/review_photos/9_3.jpg"]}	9	2026-01-17 14:38:06.653773	This serum replaced both toner and essence for me. Very economical, a couple of drops are enough for the entire face and neck. The skin after it glows from the inside and looks very sleek. Squalane perfectly restores the lipid layer. I use it in the morning under makeup and the tone goes on perfectly evenly.	Būl syvorotka men üşin tonerdi de, essentsiiany da almastyrdy. Öte ünemdi, bir-eki tamşy bükil bet pen moiynğa jetkilikti. Odan keiingi teri işinen jarqyraidy jäne öte tegis körinedi. Squalane lipidti qabatty tamaşa qalpyna keltiredi. Men ony tañerteñ makiiaj astynda qoldanamyn jäne ton birkelki saqtalady.	\N
66	Алия	4	Хороший питательный крем. Увлажняет отлично, темные круги немного осветляет. Для возрастной кожи подходит хорошо. Мне нравится, что он не вызывает раздражения глаз. Запах розы очень приятный и ненавязчивый. Цена соответствует качеству.	{"images": []}	22	2026-03-12 14:38:06.653773	Good nourishing cream. It moisturizes perfectly and lightens dark circles a little. Suitable for aging skin. I like that it doesn't irritate my eyes. The smell of rose is very pleasant and unobtrusive. The price corresponds to the quality.	Jaqsy närlendiretin krem. Ol tamaşa ylğaldandyrady jäne qara şeñberdi azdap jeñildetedi. Qartaiu terige qolaily. Meniñ közimdi titirkendirmeitini ūnaidy. Rauşannyñ iisi öte jağymdy jäne közge körinbeidi. Bağasy sapağa säikes keledi.	\N
98	Тамара	5	Отличное средство для восстановления упругости. Состав мощный: пептиды, мелатонин, экстракты. Кожа после маски напитанная, гладкая, сияющая. Использую 2 раза в неделю на ночь вместо крема. Утром лицо выглядит отдохнувшим и свежим. Рекомендую!	{"images": []}	33	2026-01-31 14:38:06.653773	An excellent product for restoring elasticity. Powerful composition: peptides, melatonin, extracts. The skin after the mask is nourished, smooth, and radiant. I use it 2 times a week at night instead of cream. In the morning, the face looks rested and fresh. I recommend!	Serpimdilikti qalpyna keltiruge arnalğan tamaşa önim. Küşti qūram: peptidter, melatonin, syğyndylar. Maskadan keiingi teri närlengen, tegis jäne jarqyrağan bolady. Men kremniñ ornyna aptasyna 2 ret tünde qoldanamyn. Tañerteñ bet tynyş jäne sergek körinedi. Men ūsynamyn!	\N
215	Надежда	5	Отличный крем для чувствительной кожи. Фильтры физические, безопасные. Наносится легко, впитывается быстро. Не жирнит лицо. Состав с суперфудами ухаживает за кожей. Идеален на лето. Рекомендую!	{"images": []}	93	2026-02-14 14:38:06.653773	Excellent cream for sensitive skin. Filters are physical and safe. Easy to apply and absorbs quickly. Doesn't make your face oily. The composition with superfoods cares for the skin. Ideal for summer. I recommend!	Sezimtal terige arnalğan tamaşa krem. Süzgiler fizikalyq jäne qauipsiz. Qoldanu oñai jäne tez siñedi. Betiñizdi mailandyrmaidy. Superfudtary bar kompozitsiia terige kütim jasaidy. Jaz üşin öte qolaily. Men ūsynamyn!	\N
38	Лидия	5	Отличный пилинг-гель для чувствительной кожи. Не вызывает покраснений и раздражения. Экстракты яблока и зеленого чая дополнительно увлажняют. Использую перед макияжем, когда нужно убрать шелушения — тон ложится идеально. Кожа становится очень мягкой и чистой.	{"images": []}	13	2026-03-03 14:38:06.653773	An excellent peeling gel for sensitive skin. Does not cause redness or irritation. Apple and green tea extracts provide additional hydration. I use it before makeup when I need to remove flaking and the tone blends perfectly. The skin becomes very soft and clean.	Sezimtal terige arnalğan tamaşa piling geli. Qyzarudy nemese titirkenudi tudyrmaidy. Alma jäne jasyl şai syğyndylary qosymşa ylğaldandyrudy qamtamasyz etedi. Men ony makiiaj aldynda qabyrşaqtardy ketiru kerek bolğanda qoldanamyn jäne ton tamaşa aralasady. Teri öte jūmsaq jäne taza bolady.	\N
82	Анна	5	Гель с фруктовыми кислотами отлично очищает и обновляет кожу. Использую его вечером, чтобы смыть остатки макияжа и грязи. Кожа после него скрипит от чистоты, но не пересушена. Тон лица стал ровнее, пятна от прыщей светлеют быстрее. Очень экономичный расход.	{"images": []}	28	2026-02-21 14:38:06.653773	Gel with fruit acids perfectly cleanses and renews the skin. I use it in the evening to remove any remaining makeup and dirt. After using it, the skin squeaks from cleanliness, but is not dry. The tone of the face has become smoother, acne spots lighten faster. Very economical consumption.	Jemis qyşqyldary bar gel terini tamaşa tazartady jäne jañartady. Men ony keşki uaqytta qalğan makiiajdy jäne kirdi ketiru üşin qoldanamyn. Ony qoldanğannan keiin teri tazalyqtan syqyrlaidy, biraq qūrğaq emes. Bettiñ tonusy tegis boldy, bezeuler tezirek ağady. Öte ünemdi tūtynu.	\N
32	Милана	5	Масло шикарное! Очень деликатное, не раздражает глаза, не вызывает пелену. Соевое масло в основе хорошо питает кожу во время очищения. После умывания кожа мягкая и бархатистая. Удобный дозатор с помпой. Расход экономичный, хватает надолго.	{"images": []}	11	2026-03-05 14:38:06.653773	Gorgeous oil! Very delicate, does not irritate the eyes, does not cause veils. Soybean oil in the base nourishes the skin well during cleansing. After washing, the skin is soft and velvety. Convenient dispenser with pump. Economical consumption, lasts a long time.	Keremet mai! Öte näzik, közdi titirkendirmeidi, perde tudyrmaidy. Negizdegi soia maiy tazartu kezinde terini jaqsy närlendiredi. Juğannan keiin teri jūmsaq jäne barqyttai bolady. Pompasy bar yñğaily dispenser. Ekonomikalyq tūtynu, ūzaq uaqytqa sozylady.	\N
78	Ольга	4	Рабочая лошадка на каждый день. Увлажняет, питает, защищает. Для жирной кожи может быть тяжеловат из-за масел в составе, но для сухой и нормальной — супер. Немного ощущается на лице первые минуты, потом впитывается полностью. Кожа выглядит здоровой.	{"images": []}	26	2026-01-04 14:38:06.653773	A workhorse for every day. Moisturizes, nourishes, protects. It may be a little heavy for oily skin due to the oils in the composition, but for dry and normal skin it’s great. You feel a little on your face for the first few minutes, then it is completely absorbed. Skin looks healthy.	Är kün üşin jūmys küşi. Ylğaldandyrady, närlendiredi, qorğaidy. Qūramyndağy mailarğa bailanysty maily terige säl auyr boluy mümkin, biraq qūrğaq jäne qalypty teri üşin būl tamaşa. Alğaşqy minuttarda betiñizdi azdap sezinesiz, sodan keiin ol tolyğymen siñedi. Teri sau körinedi.	\N
85	Юлия	5	Очень нежная пенка, идеально подходит для утреннего умывания. Не сушит кожу, оставляет ощущение комфорта. Можно использовать даже для снятия макияжа с глаз, не щиплет. Запах приятный, цветочный. Кожа после неё мягкая и увлажненная. Расход минимальный.	{"images": []}	29	2026-02-14 14:38:06.653773	Very gentle foam, ideal for morning washing. Does not dry out the skin and leaves a feeling of comfort. Can even be used to remove eye makeup without stinging. The smell is pleasant, floral. The skin after it is soft and moisturized. Consumption is minimal.	Tañerteñ juuğa öte yñğaily köbik. Terini qūrğatpaidy jäne jailylyq sezimin qaldyrady. Tipti közdiñ makiiajyn şağusyz ketiru üşin de qoldanuğa bolady. Iisi jağymdy, güldi. Odan keiingi teri jūmsaq jäne ylğaldanğan bolady. Tūtynu minimaldy.	\N
91	Анастасия	5	Маска Comodex — мастхэв для проблемной кожи. Отлично подсушивает воспаления, убирает красноту и сужает поры. После неё лицо матовое, чистое, тон ровный. Каолин и сера вытягивают всю грязь. Использую 2 раза в неделю, прыщей стало намного меньше.	{"images": []}	31	2025-12-19 14:38:06.653773	Comodex mask is a must-have for problem skin. Excellent for drying out inflammation, removing redness and tightening pores. After it, the face is matte, clean, the tone is even. Kaolin and sulfur draw out all the dirt. I use it 2 times a week and my acne has become much smaller.	Komodeks maskasy problemaly terige qajet. Qabynudy keptiruge, qyzarudy ketiruge jäne teri tesigin taryltuğa tamaşa. Odan keiin bet küñgirt, taza, ton birkelki bolady. Kaolin men kükirt barlyq kirdi syrtqa şyğarady. Men ony aptasyna 2 ret qoldanamyn jäne meniñ bezeulerim äldeqaida azaiyp ketti.	\N
113	Мария	5	Использую эту сыворотку после пилингов. Она моментально успокаивает и восстанавливает кожу. Гиалуронка и витамин С в составе работают отлично. Тон выравнивается, пятна постакне светлеют. Не липкая, приятная в использовании. Удобный дозатор.	{"images": []}	38	2025-12-23 14:38:06.653773	I use this serum after peeling. It instantly soothes and restores the skin. The hyaluronic acid and vitamin C in the composition work great. The tone is evened out, post-acne spots lighten. Not sticky, pleasant to use. Convenient dispenser.	Men būl sarysudy pilingten keiin qoldanamyn. Ol terini lezde tynyştandyrady jäne qalpyna keltiredi. Qūramyndağy gialuron qyşqyly men S därumeni tamaşa jūmys isteidi. Ton tegisteledi, bezeuden keiingi daqtar ağady. Jabysqaq emes, qoldanu jağymdy. Yñğaily dispenser.	\N
47	Кира	5	Очень комфортная сыворотка. Цвет лица стал ровнее, воспаления появляются реже. Экстракт полыни хорошо работает с проблемной кожей. Не конфликтует с другими средствами и макияжем. Если кожа раздражена солнцем или ветром — это первое средство, к которому тянется рука.	{"images": []}	16	2026-02-02 14:38:06.653773	A very comfortable serum. The complexion has become more even, inflammation appears less frequently. Wormwood extract works well with problem skin. Does not conflict with other products and makeup. If the skin is irritated by the sun or wind, this is the first remedy to which the hand reaches.	Öte yñğaily sarysu. Bet terisi birkelki boldy, qabynu sirek paida bolady. Jusan syğyndysy problemaly terige jaqsy äser etedi. Basqa önimdermen jäne makiiajben qaişy kelmeidi. Eger terini kün nemese jel titirkendirse, būl qol jetetin birinşi qūral.	\N
50	Дарина	5	Отличный тонер для проблемной кожи. Помогает бороться с закрытыми комедонами и выравнивает текстуру. Он не агрессивный, кожу не щиплет. Увлажняет тоже неплохо. Наношу ватным диском, чтобы дополнительно убрать ороговевшие клетки. Результат виден через пару недель.	{"images": ["static/review_photos/17_1.jpg"]}	17	2026-02-15 14:38:06.653773	An excellent toner for problem skin. Helps fight closed comedones and evens out texture. It is not aggressive and does not sting the skin. Moisturizes well too. I apply with a cotton pad to further remove dead skin cells. The result is visible in a couple of weeks.	Problemaly terige arnalğan tamaşa tonik. Jabyq komedondarmen küresuge jäne qūrylymdy tegisteuge kömektesedi. Ol agressivti emes jäne terini şanşyp almaidy. Sondai-aq jaqsy ylğaldandyrady. Men öli teri jasuşalaryn odan äri ketiru üşin maqta jastyqşasymen jağamyn. Nätije eki aptadan keiin körinedi.	\N
198	Анастасия	4	Хорошая пенка, мягкая. Очищает неплохо, но макияж не смоет. Нужно использовать после гидрофильного масла. Не стягивает кожу. Расход средний. Цена адекватная. Хороший вариант для чувствительной кожи.	{"images": ["static/review_photos/87_1.jpeg"]}	87	2026-02-16 14:38:06.653773	Good foam, soft. Cleans well, but doesn't remove makeup. Should be used after hydrophilic oil. Does not tighten the skin. Consumption is average. The price is reasonable. A good option for sensitive skin.	Jaqsy köbik, jūmsaq. Jaqsy tazartady, biraq makiiajdy ketirmeidi. Gidrofildi maidan keiin qoldanu kerek. Terini qataitpaidy. Tūtynu ortaşa. Bağasy qolaily. Sezimtal terige arnalğan jaqsy nūsqa.	\N
1	Анна	5	Бренд славится своими инновационными, рабочими эко-френдли составами. Взглянув на состав, сразу приметила, что основа — это березовый сок. Пэды отлично увлажняют и успокаивают кожу, особенно после ветреной погоды. Лекало садится идеально, дарит приятное чувство прохлады. После использования кожа выглядит напитанной и свежей, уходит стянутость.	{"images": ["static/review_photos/1_1.avif", "static/review_photos/1_2.avif"]}	1	2026-03-11 14:38:06.653773	The brand is famous for its innovative, working, eco-friendly formulations. Looking at the composition, I immediately noticed that the base was birch sap. The pads perfectly moisturize and soothe the skin, especially after windy weather. The pattern fits perfectly and gives a pleasant feeling of coolness. After use, the skin looks nourished and fresh, tightness goes away.	Brend öziniñ innovatsiialyq, jūmys isteitin, ekologiialyq taza tūjyrymdarymen tanymal. Qūramyna qarap, negizi qaiyñ şyryny ekenin birden baiqadym. Jastyqşalar terini keremet ylğaldandyrady jäne tynyştandyrady, äsirese jeldi aua raiynan keiin. Ülgi tamaşa üilesedi jäne jağymdy salqyndyq sezimin beredi. Qoldanğannan keiin teri närlengen jäne balğyn körinedi, tyğyzdyq joğalady.	\N
128	Юлия	5	Очень комфортный санскрин. Не забивает поры, не вызывает прыщей. Защита надежная, ни разу не обгорела. Ухаживает за кожей, снимает покраснения. Запах приятный. Тюбик удобный. Стоит своих денег однозначно. Буду брать еще.	{"images": []}	43	2026-03-09 14:38:06.653773	Very comfortable Sanskrin. Doesn't clog pores or cause acne. The protection is reliable, it has never been burned. Cares for the skin, relieves redness. The smell is pleasant. The tube is convenient. Definitely worth the money. I'll take more.	Öte yñğaily sanskrin. Tesikterdi bitep tastamaidy nemese bezeudi tudyrmaidy. Qorğanys senimdi, ol eşqaşan küiip ketpegen. Terini kütedi, qyzarudy basady. Iisi jağymdy. Tütik yñğaily. Sözsiz aqşağa tūrarlyq. Men köbirek alamyn.	\N
90	Елена	4	Хороший антивозрастной крем. Увлажняет и питает на 5+. Эффект накопительный, нужно пользоваться регулярно. Немного жирноват, поэтому только на ночь. Упаковка удобная. Цена кусается, но качество Christina того стоит. Рекомендую после 30 лет.	{"images": []}	30	2026-02-13 14:38:06.653773	Good anti-aging cream. Moisturizes and nourishes 5+. The effect is cumulative, you need to use it regularly. A little greasy, so only for the night. The packaging is convenient. The price is steep, but the quality of Christina is worth it. I recommend it after 30 years.	Jaqsy qartaiuğa qarsy krem. 5+ ylğaldandyrady jäne närlendiredi. Äseri jinaqtalğan, ony ünemi paidalanu kerek. Kişkene maily, sondyqtan tünde ğana. Qaptama yñğaily. Bağasy qymbat, biraq Kristinanyñ sapasy oğan tūrarlyq. Men ony 30 jyldan keiin ūsynamyn.	\N
199	Ксения	5	Этот крем — просто роскошь! Текстура легкая, впитывается мгновенно. Защита SPF 50 работает отлично. Увлажняет, разглаживает морщинки. Кожа сияет здоровьем. Не выбеливает, не жирнит. Идеальная база под макияж. Стоит каждого рубля!	{"images": []}	88	2026-03-09 14:38:06.653773	This cream is simply luxurious! The texture is light and absorbs instantly. SPF 50 protection works great. Moisturizes, smoothes wrinkles. The skin glows with health. Doesn't bleach, doesn't make you greasy. An ideal base for makeup. Worth every penny!	Būl krem jai ğana sändi! Qūrylymy jeñil jäne birden siñedi. SPF 50 qorğanysy tamaşa jūmys isteidi. Ylğaldandyrady, äjimderdi tegisteidi. Teri densaulyqpen jarqyraidy. Ağartpaidy, sizdi mailandyrmaidy. Makiiaj üşin tamaşa negiz. Ärbir tiynğa tūrarlyq!	\N
19	Евгения	5	Если у вас расширенные поры, этот тонер вам нужен. Ниацинамид в составе творит чудеса — рельеф кожи стал намного ровнее. Тонер хорошо растворяет себум и предотвращает появление комедонов. Использую его вечером, на утро кожа выглядит чистой и матовой. Не сушит, несмотря на активный состав.	{"images": []}	7	2026-02-09 14:38:06.653773	If you have enlarged pores, this is the toner you need. The niacinamide in the composition works wonders - the skin texture has become much smoother. The toner dissolves sebum well and prevents the appearance of comedones. I use it in the evening and in the morning my skin looks clean and matte. Does not dry out, despite the active composition.	Eger sizde teri tesikteri ūlğaiğan bolsa, būl sizge qajet tonik. Kompozitsiiadağy niatsinamid keremet jūmys isteidi - teri qūrylymy äldeqaida tegis boldy. Tonik maidy jaqsy eritedi jäne komedondardyñ paida boluyna jol bermeidi. Men ony keşke qoldanamyn, al tañerteñ terim taza jäne küñgirt bolyp körinedi. Belsendi qūramğa qaramastan keuip ketpeidi.	\N
28	Алиса	5	Моя любимая сыворотка от этого бренда. Сочетание женьшеня и улитки творит чудеса с уставшей кожей. Она отлично выравнивает тон, придает сияние и разглаживает мелкие морщинки. Текстура тягучая, но впитывается быстро. Использую вечером, утром лицо выглядит свежим и подтянутым.	{"images": ["static/review_photos/10_1.jpg", "static/review_photos/10_2.jpg"]}	10	2026-02-22 14:38:06.653773	My favorite serum from this brand. The combination of ginseng and snail works wonders on tired skin. It perfectly evens out the tone, adds radiance and smoothes out fine wrinkles. The texture is viscous, but absorbs quickly. I use it in the evening and in the morning my face looks fresh and toned.	Osy brendtiñ meniñ süiikti syvorotkalarym. Jenşen men ūlu kombinatsiiasy şarşağan terige keremet äser etedi. Ol tondy tamaşa tegisteidi, jarqyraudy qosady jäne maida äjimderdi tegisteidi. Qūrylymy tūtqyr, biraq tez siñedi. Men ony keşke qoldanamyn, al tañerteñ betim balğyn jäne sergitilgen körinedi.	\N
92	Мария	5	Спасение для жирной кожи! Маска реально регулирует себум, лицо меньше блестит. Осветляет постакне и черные точки. При нанесении немного холодит кожу. Смывается легко. Эффект виден сразу после применения — кожа успокоенная и свежая.	{"images": []}	31	2025-12-16 14:38:06.653773	A lifesaver for oily skin! The mask really regulates sebum, the face is less shiny. Lightens post-acne and blackheads. It feels a little cool on the skin when applied. Easy to wash off. The effect is visible immediately after use - the skin is soothed and fresh.	Maily terige arnalğan qūtqaruşy! Maska şynymen maidy retteidi, bet az jyltyr. Bezeuden keiingi jäne qara nüktelerdi jeñildetedi. Qoldanğan kezde terige säl salqyn seziledi. Juu oñai. Äseri qoldanğannan keiin birden baiqalady - teri tynyştandyrylğan jäne balğyn bolady.	\N
116	Алина	5	Очень мягкий и эффективный тоник. Подходит даже для сухой кожи. Хорошо освежает, не стягивает. Поры становятся чище. Нравится большой объем и удобная упаковка. Отлично подготавливает кожу к нанесению крема. Рекомендую как базовый тонер.	{"images": []}	39	2026-01-08 14:38:06.653773	Very soft and effective toner. Suitable even for dry skin. Refreshes well and doesn't overwhelm. Pores become cleaner. I like the large volume and convenient packaging. Perfectly prepares the skin for applying the cream. I recommend it as a base toner.	Öte jūmsaq jäne tiimdi tonik. Tipti qūrğaq terige de jaramdy. Jaqsy sergitedi jäne artyq etpeidi. Keuekter taza bolady. Mağan ülken kölemdi jäne yñğaily orau ūnaidy. Terini kremdi jağuğa tamaşa daiyndaidy. Men ony negizgi tonik retinde ūsynamyn.	\N
94	Ксения	5	Тонер отлично дополняет уход из осветляющей линейки. Мягко отшелушивает благодаря молочной кислоте, увлажняет и успокаивает. Кожа после него сияет, тон выравнивается. Не липкий, приятный в использовании. Подготавливает кожу к сыворотке идеально.	{"images": []}	32	2026-02-23 14:38:06.653773	The toner perfectly complements the care from the brightening line. Gently exfoliates thanks to lactic acid, moisturizes and soothes. The skin glows after it, the tone is evened out. Not sticky, pleasant to use. Perfectly prepares the skin for the serum.	Toner ağartqyş syzyğynyñ kütimin tamaşa tolyqtyrady. Süt qyşqylynyñ arqasynda jūmsaq qabyrşaqtaidy, ylğaldandyrady jäne tynyştandyrady. Odan keiin teri jarqyraidy, ton birkelki bolady. Jabysqaq emes, qoldanu jağymdy. Terini sarysuğa tamaşa daiyndaidy.	\N
59	Зарина	5	Понравился эффект 'ластика' — кожа действительно становится ровной и чистой. Поры светлеют, черные точки становятся менее заметными. Состав богатый экстрактами водорослей. Использую 2 раза в неделю, кожа выглядит намного свежее. Нет раздражения даже на чувствительных участках.	{"images": []}	20	2026-02-19 14:38:06.653773	I liked the “eraser” effect - the skin really becomes smooth and clean. Pores brighten, blackheads become less noticeable. The composition is rich in algae extracts. I use it 2 times a week and my skin looks much fresher. No irritation even on sensitive areas.	Mağan «öşirgiş» äseri ūnady - teri şynymen tegis jäne taza bolady. Teri tesikteri jarqyraidy, qara nükteler azyraq baiqalady. Qūramy baldyrlar syğyndylaryna bai. Men ony aptasyna 2 ret qoldanamyn jäne meniñ terim äldeqaida balğyn körinedi. Tipti sezimtal jerlerde de titirkendirmeidi.	\N
93	Дарья	4	Хорошая очищающая маска. Пахнет камфорой, запах специфический. Подсушивает кожу, поэтому после неё обязательно нужно увлажнение. Но с высыпаниями борется отлично. Расход средний. Если есть ранки, может пощипывать. В целом, продукт рабочий.	{"images": []}	31	2025-12-30 14:38:06.653773	Good cleansing mask. It smells like camphor, a specific smell. It dries out the skin, so you definitely need to moisturize after using it. But it fights rashes very well. Consumption is average. If there are wounds, it may sting. Overall, the product works.	Jaqsy tazartatyn maska. Ol kamfora siiaqty iis, erekşe iis. Ol terini qūrğatady, sondyqtan ony qoldanğannan keiin mindetti türde ylğaldandyru kerek. Biraq ol börtpemen öte jaqsy küresedi. Tūtynu ortaşa. Eger jaralar bolsa, ol şağuy mümkin. Jalpy, önim jūmys isteidi.	\N
106	Анна	5	Легендарная сыворотка, и не зря! Увлажнение просто космическое. Кожа моментально разглаживается, становится упругой и сияющей. Спасает от любой сухости и стянутости. Текстура водички, впитывается мгновенно. Цвет красивый, сиреневый. Обожаю её!	{"images": []}	36	2025-12-22 14:38:06.653773	A legendary serum, and for good reason! The hydration is simply amazing. The skin is instantly smoothed, becomes elastic and radiant. Saves from any dryness and tightness. The texture of water is absorbed instantly. The color is beautiful, lilac. I love her!	Aty añyzğa ainalğan syvorotka, onyñ sebebi de bar! Ylğaldandyru jai ğana tañ qaldyrady. Teri birden tegisteledi, serpimdi jäne jarqyrağan bolady. Kez kelgen qūrğaqtyq pen tyğyzdyqtan saqtaidy. Sudyñ qūrylymy birden siñedi. Tüsi ädemi, siren. Men ony jaqsy köremin!	\N
100	Наталья	5	Сыворотка просто супер! Моментально увлажняет, кожа её буквально пьет. Пептиды в составе разглаживают морщинки и делают кожу упругой. Текстура легкая, не липкая. Отлично подходит под альгинатные маски и микротоки. Лицо после неё свежее и молодое.	{"images": []}	34	2026-02-21 14:38:06.653773	The serum is just super! Instantly moisturizes, the skin literally drinks it. The peptides in the composition smooth out wrinkles and make the skin elastic. The texture is light, not sticky. Excellent for alginate masks and microcurrents. The face after it is fresh and young.	Sarysu öte keremet! Birden ylğaldandyrady, teri sözbe-söz ony işedi. Kompozitsiiadağy peptidter äjimderdi tegisteidi jäne terini serpimdi etedi. Qūrylymy jeñil, jabysqaq emes. Alginatty maskalar men mikrotoktar üşin tamaşa. Odan keiingi bet balğyn jäne jas.	\N
125	Ольга	5	Прекрасный тоник для возрастной кожи. Гликолевая и молочная кислоты мягко отшелушивают и увлажняют. Пигментация стала менее заметной. Кожа сияет чистотой. Запах приятный, ненавязчивый. Большой объем, хватает надолго. Рекомендую!	{"images": []}	42	2026-01-23 14:38:06.653773	An excellent toner for aging skin. Glycolic and lactic acids gently exfoliate and hydrate. Pigmentation has become less noticeable. The skin glows with purity. The smell is pleasant, unobtrusive. Large volume, lasts a long time. I recommend!	Qartaiu terige arnalğan tamaşa tonik. Glikol jäne süt qyşqyldary jūmsaq qabyrşaqtaidy jäne ylğaldandyrady. Pigmentatsiia azyraq baiqala bastady. Teri tazalyqpen jarqyraidy. Iisi jağymdy, közge körinbeidi. Ülken kölemdi, ūzaq uaqytqa sozylady. Men ūsynamyn!	\N
104	Ольга	5	Очень люблю этот ночной крем. Он реально восстанавливает кожу. Пигментация стала светлее, тон выровнялся. Масло купуасу питает, а кислоты работают на омоложение. Утром лицо выглядит отдохнувшим, как после отпуска. Запах специфический, но эффект того стоит.	{"images": []}	35	2026-02-21 14:38:06.653773	I really love this night cream. It really restores the skin. The pigmentation became lighter, the tone evened out. Cupuaçu oil nourishes, and acids work for rejuvenation. In the morning, your face looks rested, like after a vacation. The smell is specific, but the effect is worth it.	Mağan būl tüngi krem qatty ūnaidy. Būl terini şynymen qalpyna keltiredi. Pigmentatsiia jeñilirek boldy, ton birkelki boldy. Cupuaçu maiy närlendiredi, al qyşqyldar jasartu üşin jūmys isteidi. Tañerteñ sizdiñ betiñiz demalystan keiingidei tynyqqan körinedi. Iisi erekşe, biraq äseri oğan tūrarlyq.	\N
111	Екатерина	4	Хороший балансирующий крем. Увлажнения хватает, жирный блеск не провоцирует. Нравится, что он успокаивает кожу после умывания. Текстура приятная, кремовая. Единственный минус — нет SPF, нужно наносить защиту отдельно. В остальном — отличный продукт.	{"images": []}	37	2026-01-08 14:38:06.653773	A good balancing cream. There is enough hydration and does not cause oily shine. I like that it soothes the skin after washing. The texture is pleasant, creamy. The only negative is that there is no SPF, you need to apply protection separately. Otherwise, it's an excellent product.	Jaqsy teñestiretin krem. Ylğaldandyru jetkilikti jäne maily jyltyrdy tudyrmaidy. Juğannan keiin terini tynyştandyratyny ūnaidy. Qūrylymy jağymdy, kremdi. Jalğyz teris - SPF joq, qorğanysty bölek qoldanu kerek. Äitpese, būl tamaşa önim.	\N
65	Жанна	5	Крем действительно работает на лифтинг. Кожа век стала плотнее и эластичнее. Впитывается быстро, консилер на нем не скатывается. Очень богатый состав с маслами и экстрактами. Использую утром и вечером, расход минимальный. Баночка выглядит дорого.	{"images": []}	22	2025-12-26 14:38:06.653773	The cream really works for lifting. The skin of the eyelids has become denser and more elastic. It is absorbed quickly and the concealer does not smudge. Very rich composition with oils and extracts. I use it morning and evening, the consumption is minimal. The jar looks expensive.	Krem şynymen köteru üşin jūmys isteidi. Qabaqtardyñ terisi tyğyz jäne serpimdi boldy. Ol tez siñedi jäne jasyrğyş qūral daq qaldyrmaidy. Mailar men syğyndylary bar öte bai kompozitsiia. Men ony tañerteñ jäne keşke qoldanamyn, tūtynu az. Qūmyra qymbat körinedi.	\N
88	Лариса	5	Крем плотный, питательный, идеален на ночь. Утром кожа под глазами напитанная, морщинки разглажены. Пептиды в составе реально работают на уплотнение кожи. Отеков не вызывает, если наносить за час до сна. Темные круги стали меньше. Очень довольна.	{"images": []}	30	2025-12-31 14:38:06.653773	The cream is thick, nourishing, ideal for the night. In the morning, the skin under the eyes is nourished, wrinkles are smoothed out. The peptides in the composition really work to tighten the skin. Does not cause swelling if applied an hour before bedtime. Dark circles have become smaller. I'm very pleased.	Krem qalyñ, närlendiredi, tün üşin öte qolaily. Tañerteñ köz astyndağy teri närlenedi, äjimder tegisteledi. Kompozitsiiadağy peptidter terini qataitu üşin şynymen jūmys isteidi. Ūiyqtar aldynda bir sağat būryn qoldansañyz, isinudi tudyrmaidy. Qara şeñberler kişireidi. Men öte rizamyn.	\N
96	Евгения	4	Хороший тонер для сияния кожи. Немного пощипывает при нанесении, но это нормально для кислот. Увлажняет неплохо, убирает стянутость после воды. Пигментные пятна стали чуть светлее. Использую вместе с кремом из этой же серии для лучшего эффекта.	{"images": []}	32	2026-02-25 14:38:06.653773	A good toner for glowing skin. It stings a little when applied, but this is normal for acids. It moisturizes well and removes tightness after water. The pigment spots became a little lighter. I use it together with cream from the same series for better effect.	Jarqyrağan terige arnalğan jaqsy tonik. Qoldanğan kezde ol azdap şağady, biraq būl qyşqyldar üşin qalypty jağdai. Ol jaqsy ylğaldandyrady jäne sudan keiin tyğyzdyqty joiady. Pigmentti daqtar säl jeñildeu boldy. Jaqsyraq äser etu üşin men ony bir seriiadağy kremmen birge qoldanamyn.	\N
122	Светлана	5	Очень понравился этот крем. Он реально работает на омоложение. Кожа под глазами стала плотнее и эластичнее. Пептиды и кофеин в составе делают свое дело. Не вызывает аллергии, глаза не слезятся. Удобный тюбик. Рекомендую!	{"images": []}	41	2026-03-01 14:38:06.653773	I really liked this cream. It really works for rejuvenation. The skin under the eyes has become denser and more elastic. The peptides and caffeine in the composition do their job. Does not cause allergies, eyes do not water. Convenient tube. I recommend!	Mağan būl krem qatty ūnady. Būl şynymen jasaru üşin jūmys isteidi. Köz astyndağy teri tyğyz jäne serpimdi boldy. Kompozitsiiadağy peptidter men kofein öz jūmysyn atqarady. Allergiia tudyrmaidy, köz suymaidy. Yñğaily tütik. Men ūsynamyn!	\N
118	Валентина	5	Эта маска — просто чудо для куперозной кожи! Моментально снимает красноту, успокаивает, охлаждает. Лицо после неё светлое, ровное, отдохнувшее. Укрепляет сосуды при регулярном использовании. Текстура кремовая, приятная. Запах травяной. Обожаю её!	{"images": []}	40	2026-01-14 14:38:06.653773	This mask is simply a miracle for couperose skin! Instantly relieves redness, soothes, cools. After it, the face is bright, smooth, rested. Strengthens blood vessels with regular use. The texture is creamy and pleasant. The smell is herbal. I love her!	Būl maska kuperozdy terige arnalğan jai ğana keremet! Qyzarudy lezde joiady, tynyştandyrady, salqyndatady. Odan keiin bet jarqyn, tegis, tynyş. Tūraqty qoldanu arqyly qan tamyrlaryn nyğaitady. Qūrylym kremdi jäne jağymdy. Iisi şöptik. Men ony jaqsy köremin!	\N
131	Надежда	5	Шикарный крем! Кожа после него бархатная, напитанная. Защищает от всего вредного. Не скатывается под макияжем. Запах дорогой, салонный. Удобный дозатор. Для возрастной кожи — то, что нужно. Эффект лифтинга заметен.	{"images": []}	44	2026-02-11 14:38:06.653773	Gorgeous cream! The skin after it is velvety, nourished. Protects from everything harmful. Doesn't crease under makeup. The smell is expensive, salon. Convenient dispenser. For aging skin - what you need. The lifting effect is noticeable.	Keremet krem! Odan keiingi teri barqytty, närlendiredi. Barlyq ziiandy zattardan qorğaidy. Makiiaj astynda qyrtyspaidy. Iisi qymbat, salon. Yñğaily dispenser. Qartaiğan terige - sizge qajet. Lifting äseri baiqalady.	\N
136	Ксения	5	Тонер с полынью — спасение для раздраженной кожи. Моментально успокаивает, снимает красноту. Увлажняет отлично, не липкий. Текстура водички, запах травяной. Использую методом наслаивания или как маску. Кожа стала чище и спокойнее.	{"images": ["static/review_photos/46_1.jpg"]}	46	2026-01-11 14:38:06.653773	Toner with wormwood is a salvation for irritated skin. Instantly soothes and relieves redness. Moisturizes well and is not sticky. The texture of the water, the smell is herbal. I use it by layering or as a mask. The skin has become cleaner and calmer.	Jusan qosylğan toner - titirkengen terige qūtqaru. Birden tynyştandyrady jäne qyzarudy ketiredi. Jaqsy ylğaldandyrady jäne jabysqaq emes. Sudyñ qūrylymy, iisi şöptik. Men ony qabattap nemese maska retinde qoldanamyn. Teri taza jäne tynyş boldy.	\N
141	Людмила	4	Хороший крем, спасает от сухости. Текстура плотная, но тающая. Немного ощущается на лице, но не критично. Питает отлично. Для жирной кожи может быть тяжеловат. А вот для нормальной и сухой — супер. Рекомендую!	{"images": []}	47	2026-01-17 14:38:06.653773	A good cream that helps prevent dryness. The texture is dense but melty. It is felt a little on the face, but not critical. Nourishes well. May be a bit heavy for oily skin. But for normal and dry skin – super. I recommend!	Qūrğaudyñ aldyn aluğa kömektesetin jaqsy krem. Qūrylymy tyğyz, biraq balqytylğan. Ol bette azdap seziledi, biraq syni emes. Jaqsy närlendiredi. Maily terige säl auyr boluy mümkin. Biraq qalypty jäne qūrğaq teri üşin – super. Men ūsynamyn!	\N
145	Елена	5	Мой любимый тонер! Густой, как сыворотка. Увлажняет просто нереально. Кожа после него мягкая, напитанная. Березовый сок успокаивает и освежает. Можно наносить в несколько слоев для супер-эффекта. Не липкий. Большой объем. Очень рекомендую!	{"images": []}	49	2026-02-18 14:38:06.653773	My favorite toner! Thick like serum. It is simply unrealistic in moisturizing. The skin after it is soft and nourished. Birch sap soothes and refreshes. Can be applied in several layers for a super effect. Not sticky. Large volume. I highly recommend it!	Meniñ süiikti tonerim! Sarysu siiaqty qalyñ. Būl ylğaldandyruda jai ğana şyndyqqa janaspaidy. Odan keiingi teri jūmsaq jäne närlenedi. Qaiyñ şyryny tynyştandyrady jäne sergitedi. Super äser etu üşin birneşe qabatta qoldanuğa bolady. Jabysqaq emes. Ülken kölem. Men ony öte ūsynamyn!	\N
149	Юлия	5	Отличная ночная маска. Восстанавливает кожу, убирает шелушения. Морская вода и пантенол работают отлично. Утром лицо свежее, отдохнувшее. Не забивает поры. Можно использовать каждый день вместо крема. Очень довольна результатом.	{"images": []}	50	2026-02-08 14:38:06.653773	Excellent overnight mask. Restores skin, removes peeling. Sea water and panthenol work great. In the morning, the face is fresh and rested. Doesn't clog pores. Can be used every day instead of cream. I'm very pleased with the result.	Tüngi tamaşa maska. Terini qalpyna keltiredi, pilingti ketiredi. Teñiz suy men pantenol keremet jūmys isteidi. Tañerteñ bet balğyn, tynyğady. Keuekterdi bitep tastamaidy. Kremniñ ornyna künde qoldanuğa bolady. Men nätijege öte rizamyn.	\N
151	Виктория	5	Маска просто супер! Увлажняет мощно, кожа напитывается влагой за 10 минут. Текстура кремовая, приятная. Не засыхает на лице. Смывается легко. Лицо после неё свежее, сияющее, мягкое. Березовый сок творит чудеса. Обожаю её!	{"images": []}	51	2026-02-16 14:38:06.653773	The mask is just great! Powerfully moisturizes, the skin is saturated with moisture in 10 minutes. The texture is creamy and pleasant. Doesn't dry out your face. Easy to wash off. The face after it is fresh, radiant, soft. Birch sap works wonders. I love her!	Maska öte keremet! Küşti ylğaldandyrady, terini 10 minut işinde ylğalğa qanyqtyrady. Qūrylym kremdi jäne jağymdy. Betiñizdi qūrğatpaidy. Juu oñai. Odan keiingi bet balğyn, jarqyrağan, jūmsaq. Qaiyñ şyryny keremetter jasaidy. Men ony jaqsy köremin!	\N
153	Екатерина	4	Хорошая увлажняющая маска. Питает, смягчает. Эффект виден сразу. Немного жирновата, но для сухой кожи это плюс. Расход средний. Упаковка удобная. Цена адекватная. Хороший вариант для дополнительного ухода.	{"images": []}	51	2026-03-07 14:38:06.653773	A good moisturizing mask. Nourishes, softens. The effect is visible immediately. A little oily, but that's a plus for dry skin. Consumption is average. The packaging is convenient. The price is reasonable. A good option for additional care.	Jaqsy ylğaldandyratyn maska. Närlendiredi, jūmsartady. Äseri birden körinedi. Kişkene maily, biraq būl qūrğaq teri üşin plius. Tūtynu ortaşa. Qaptama yñğaily. Bağasy qolaily. Qosymşa kütim üşin jaqsy nūsqa.	\N
154	Дарья	5	Лучшая глиняная маска! Не сушит кожу, не стягивает, не трескается. Очищает поры отлично, черные точки светлеют. Кожа после неё матовая, гладкая, увлажненная. Морская вода и пантенол ухаживают. Смывается легко. Очень довольна!	{"images": []}	52	2026-03-16 14:38:06.653773	The best clay mask! Does not dry the skin, does not tighten, does not crack. Cleanses pores perfectly, blackheads lighten. The skin after it is matte, smooth, moisturized. Sea water and panthenol care. Easy to wash off. Very pleased!	Eñ jaqsy balşyq maskasy! Terini qūrğatpaidy, taryltpaidy, jarylyp ketpeidi. Teri tesikterin tamaşa tazartady, qara nükteler ağarady. Odan keiingi teri küñgirt, tegis, ylğaldanğan. Teñiz suy men pantenol kütimi. Juu oñai. Öte quanyştymyn!	\N
169	Анна	5	Тонер с соевыми бобами — это просто молоко для кожи! Густой, питательный, насыщенный. Увлажняет и питает мощно. Кожа после него бархатная, упругая. Керамиды восстанавливают барьер. Идеален для сухой кожи. Очень довольна!	{"images": []}	57	2026-01-27 14:38:06.653773	Soybean toner is like milk for the skin! Thick, nutritious, rich. Moisturizes and nourishes powerfully. The skin after it is velvety and elastic. Ceramides restore the barrier. Ideal for dry skin. Very pleased!	Soia tonikteri terige arnalğan süt siiaqty! Qalyñ, qorektik, bai. Küşti ylğaldandyrady jäne närlendiredi. Odan keiingi teri barqyt jäne serpimdi bolady. Keramidter kedergini qalpyna keltiredi. Qūrğaq terige arnalğan. Öte quanyştymyn!	\N
177	Анастасия	4	Хороший концентрат, питает кожу. Эффект есть, кожа стала плотнее. Немного липковат, но под кремом нормально. Расход маленький. Состав натуральный. Для сухой кожи подходит отлично. Хороший продукт.	{"images": []}	80	2026-02-21 14:38:06.653773	Good concentrate, nourishes the skin. There is an effect, the skin has become denser. A little sticky, but ok under the cream. The consumption is small. The composition is natural. Excellent for dry skin. Good product.	Jaqsy kontsentrat, terini närleidi. Äseri bar, teri tyğyzyraq boldy. Kişkene jabysqaq, biraq krem astynda jaraidy. Tūtynu az. Qūramy tabiği. Qūrğaq terige tamaşa. Jaqsy önim.	\N
201	Евгения	4	Шикарный крем, но цена кусается. Эффект отличный — увлажнение и защита. Кожа выглядит ухоженной. Немного блестит, но пудра это исправляет. Расход экономичный. Если бюджет позволяет, берите не раздумывая. Качество Elemis на высоте.	{"images": []}	88	2025-12-22 14:38:06.653773	Gorgeous cream, but the price is steep. The effect is excellent - hydration and protection. The skin looks well-groomed. It's a little shiny, but the powder fixes that. The consumption is economical. If your budget allows, take it without hesitation. Elemis quality is excellent.	Keremet krem, biraq bağasy qymbat. Äseri tamaşa - ylğaldandyru jäne qorğau. Teri jaqsy kütilgen körinedi. Būl azdap jyltyr, biraq ūntaq ony tüzetedi. Tūtynu ünemdi. Eger sizdiñ biudjetiñiz mümkindik berse, oilanbastan alyñyz. Elemis sapasy öte jaqsy.	\N
203	Тамара	5	Отличное средство для век. Питает, увлажняет, восстанавливает. Экстракты цветов и водорослей работают отлично. Кожа стала плотнее и эластичнее. Не вызывает аллергии. Баночка красивая. Пользуюсь утром и вечером. Результат супер!	{"images": []}	89	2025-12-22 14:38:06.653773	Excellent product for eyelids. Nourishes, moisturizes, restores. Flower and seaweed extracts work great. The skin has become denser and more elastic. Does not cause allergies. The jar is beautiful. I use it morning and evening. The result is great!	Qabaqtarğa arnalğan tamaşa önim. Närlendiredi, ylğaldandyrady, qalpyna keltiredi. Gülder men teñiz baldyrlarynyñ syğyndylary keremet jūmys isteidi. Teri tyğyz jäne serpimdi boldy. Allergiia tudyrmaidy. Qūmyrasy ädemi. Men tañerteñ jäne keşke qoldanamyn. Nätije keremet!	\N
121	Наталья	5	Крем шикарный! Текстура легкая, но питательная. Хорошо увлажняет, разглаживает мелкие морщинки. Самое главное — убирает отеки и темные круги, взгляд становится свежим. Впитывается быстро, макияж ложится отлично. Есть легкий эффект сияния.	{"images": []}	41	2026-01-10 14:38:06.653773	The cream is gorgeous! The texture is light but nourishing. Moisturizes well and smoothes out fine wrinkles. The most important thing is that it removes swelling and dark circles, the look becomes fresh. Absorbs quickly and makeup goes on perfectly. There is a slight glow effect.	Krem keremet! Qūrylymy jeñil, biraq närlendiredi. Jaqsy ylğaldandyrady jäne maida äjimderdi tegisteidi. Eñ bastysy, ol isik pen qara şeñberdi ketiredi, körinis balğyn bolady. Tez siñedi jäne makiiaj tamaşa jüredi. Azdap jarqyrau äseri bar.	\N
140	Тамара	5	Шикарный крем для сухой кожи. Питает глубоко, увлажняет надолго. Не забивает поры. Запаха практически нет. Утром лицо выглядит отдохнувшим и напитанным. Под макияж ложится хорошо. Баночка удобная, есть лопатка. Очень довольна.	{"images": []}	47	2025-12-26 14:38:06.653773	Great cream for dry skin. Nourishes deeply and moisturizes for a long time. Doesn't clog pores. There is practically no smell. In the morning, the face looks rested and nourished. Goes well under makeup. The jar is convenient and has a spatula. I'm very pleased.	Qūrğaq terige arnalğan tamaşa krem. Ūzaq uaqyt boiy tereñ närlendiredi jäne ylğaldandyrady. Keuekterdi bitep tastamaidy. Is jüzinde iis joq. Tañerteñ bet demalyp, närlengen körinedi. Makiiaj astyna jaqsy tüsedi. Qūmyrada yñğaily jäne şpatel bar. Men öte rizamyn.	\N
159	Евгения	4	Хорошее гидрофильное масло. Справляется со своей задачей на 5. Макияж удаляет полностью. Немного жидковато, нужно привыкнуть. Запах травяной, на любителя. Кожа после него чистая и свежая. Цена адекватная. Буду брать еще.	{"images": []}	53	2026-02-05 14:38:06.653773	Good hydrophilic oil. Copes with its task at 5. Removes makeup completely. A little runny, takes some getting used to. The smell is herbal, not for everyone. The skin after it is clean and fresh. The price is reasonable. I'll take more.	Jaqsy gidrofildi mai. 5-te öz mindetin oryndaidy. Makiiajdy tolyğymen ketiredi. Kişkene ağyp ketedi, üirenu üşin biraz uaqyt qajet. Iisi şöptik, barlyğyna birdei emes. Odan keiingi teri taza jäne balğyn bolady. Bağasy qolaily. Men köbirek alamyn.	\N
183	Людмила	4	Хорошее питательное масло. Для сухой кожи — спасение. Немного долго впитывается, но эффект того стоит. Кожа гладкая и упругая. Запах розы на любителя, но мне нравится. Расход минимальный. Хороший продукт.	{"images": []}	82	2026-02-07 14:38:06.653773	Good nourishing oil. For dry skin - salvation. It takes a little time to absorb, but the effect is worth it. The skin is smooth and elastic. The scent of roses is not for everyone, but I like it. Consumption is minimal. Good product.	Jaqsy närlendiretin mai. Qūrğaq terige - qūtqaru. Ony siñiru üşin az uaqyt qajet, biraq äser oğan tūrarlyq. Teri tegis jäne serpimdi. Rauşan güliniñ hoş iisi bärine jaramaidy, biraq mağan ūnaidy. Tūtynu minimaldy. Jaqsy önim.	\N
178	Ксения	5	Эссенция с миндальной кислотой — находка для проблемной кожи. Мягко отшелушивает, убирает воспаления. Тон выравнивается, поры сужаются. Увлажняет благодаря грибу тремелла. Не сушит, не раздражает. Очень довольна!	{"images": []}	81	2026-03-10 14:38:06.653773	Essence with mandelic acid is a godsend for problem skin. Gently exfoliates, removes inflammation. The tone is evened out, the pores are narrowed. Moisturizes thanks to tremella mushroom. Doesn't dry out or irritate. Very pleased!	Mandel qyşqylymen essentsiia - problemaly terige arnalğan qūdai. Jailap qabyrşaqtaidy, qabynudy joiady. Tonusy birkelki, tesikteri tarylğan. Tremella sañyrauqūlağy arqasynda ylğaldandyrady. Qūrğatpaidy nemese titirkendirmeidi. Öte quanyştymyn!	\N
25	Диана	5	Удивительное средство-трансформер! На моей сухой коже она действительно ощущается как нежный крем, а на Т-зоне становится более легкой. Увлажнение просто мощнейшее, кожа напитывается влагой моментально. Ниацинамид в составе заметно выровнял тон лица за пару недель. Очень комфортная текстура, не липкая.	{"images": []}	9	2026-01-25 14:38:06.653773	Amazing transforming tool! It actually feels like a gentle cream on my dry skin and becomes lighter on the T-zone. The hydration is simply powerful, the skin is instantly saturated with moisture. The niacinamide in the composition noticeably evened out the complexion in a couple of weeks. Very comfortable texture, not sticky.	Keremet türlendiru qūraly! Būl meniñ qūrğaq terime jūmsaq krem siiaqty äser etedi jäne T-aimağynda jeñilirek bolady. Ylğaldandyru jai ğana küşti, teri birden ylğalğa qanyqtyrady. Kompozitsiiadağy niatsinamid bir-eki apta işinde bet terisin aitarlyqtai tegisteidi. Öte yñğaily qūrylym, jabysqaq emes.	\N
182	Тамара	5	Шикарное масло для лица. Питает, разглаживает, успокаивает. Использую на ночь или добавляю в крем. Кожа стала бархатной. Сухость ушла. Выглядит дорого, пользоваться одно удовольствие. Рекомендую всем!	{"images": []}	82	2026-02-02 14:38:06.653773	Gorgeous facial oil. Nourishes, smoothes, soothes. I use it at night or add it to cream. The skin became velvety. The dryness is gone. Looks expensive, but a pleasure to use. I recommend it to everyone!	Keremet bet maiy. Närlendiredi, tegisteidi, tynyştandyrady. Men ony tünde qoldanamyn nemese kremge qosamyn. Terisi barqyttai boldy. Qūrğaqtyq ketti. Qymbat körinedi, biraq paidalanu rahat. Men ony barlyğyna ūsynamyn!	\N
127	Анна	5	Лучший солнцезащитный крем! Легкий, не выбеливает, не жирнит. Впитывается моментально. Отлично увлажняет и защищает кожу. Антиоксиданты в составе — огромный плюс. Кожа с ним выглядит здоровой и сияющей. Идеален под макияж.	{"images": []}	43	2026-02-08 14:38:06.653773	The best sunscreen! Lightweight, does not bleach, does not make you greasy. Absorbs instantly. Perfectly moisturizes and protects the skin. The antioxidants in the composition are a huge plus. It makes your skin look healthy and radiant. Ideal under makeup.	Eñ jaqsy künnen qorğaityn krem! Jeñil, ağartpaidy, sizdi mailandyrmaidy. Birden siñedi. Terini tamaşa ylğaldandyrady jäne qorğaidy. Kompozitsiiadağy antioksidanttar ülken plius. Būl sizdiñ teriñizdi sau jäne jarqyn etedi. Makiiaj astynda öte qolaily.	\N
176	Мария	5	Отличное средство для возрастной кожи. Разглаживает морщинки, подтягивает овал. Кожа стала более эластичной и мягкой. Добавляю в крем или использую соло. Запах приятный. Упаковка удобная. Стоит своих денег.	{"images": []}	80	2026-03-08 14:38:06.653773	An excellent product for aging skin. Smoothes wrinkles, tightens the oval. The skin has become more elastic and soft. I add it to cream or use it solo. The smell is pleasant. The packaging is convenient. Worth the money.	Qartaiu terige arnalğan tamaşa önim. Äjimderdi tegisteidi, sopaqşany qataitady. Teri serpimdi jäne jūmsaq boldy. Men ony kremge qosamyn nemese jeke qoldanamyn. Iisi jağymdy. Qaptama yñğaily. Aqşağa tūrarlyq.	\N
180	Евгения	4	Хорошая кислотная эссенция. Действует мягко, шелушений не вызывает. Кожа стала ровнее и чище. Немного липкая, но терпимо. Запах нейтральный. Цена адекватная. Хороший вариант для знакомства с кислотами.	{"images": []}	81	2026-03-06 14:38:06.653773	Good acid essence. It acts gently and does not cause peeling. The skin has become smoother and cleaner. A little sticky, but tolerable. The smell is neutral. The price is reasonable. A good option for getting to know acids.	Jaqsy qyşqyl essentsiiasy. Ol jūmsaq äreket etedi jäne pilingti tudyrmaidy. Teri tegis jäne taza boldy. Azdap jabysqaq, biraq tözimdi. Iisi beitarap. Bağasy qolaily. Qyşqyldarmen tanysudyñ jaqsy nūsqasy.	\N
146	Ольга	5	Шикарный тонер для сухой кожи. Моментально убирает стянутость после умывания. Кожа его пьет. Состав отличный, натуральный. Заменяет мне сыворотку летом. Лицо выглядит здоровым и сияющим. Покупаю уже третью бутылку.	{"images": []}	49	2026-02-17 14:38:06.653773	A great toner for dry skin. Instantly removes tightness after washing. The skin drinks it. The composition is excellent, natural. Replaces my serum in the summer. The face looks healthy and radiant. I'm already buying my third bottle.	Qūrğaq terige arnalğan tamaşa tonik. Juğannan keiin tyğyzdyqty birden joiady. Teri ony işedi. Qūramy tamaşa, tabiği. Jazda sarysuymdy auystyrady. Bet sau jäne jarqyn körinedi. Men üşinşi bötelkesin satyp alyp jatyrmyn.	\N
161	Тамара	5	Отличный базовый тонер. Выравнивает текстуру кожи, убирает шелушения. Морская вода и пантенол работают на ура. Кожа стала чище и ровнее. Можно использовать как маску. Большой объем, хватает надолго. Рекомендую всем!	{"images": []}	54	2026-02-10 14:38:06.653773	Great basic toner. Evens out skin texture and removes flaking. Sea water and panthenol work great. The skin has become cleaner and smoother. Can be used as a mask. Large volume, lasts a long time. I recommend it to everyone!	Tamaşa negizgi toner. Teriniñ qūrylymyn tegisteidi jäne qabyrşaqtardy ketiredi. Teñiz suy men pantenol keremet jūmys isteidi. Teri taza jäne tegis boldy. Maska retinde qoldanuğa bolady. Ülken kölemdi, ūzaq uaqytqa sozylady. Men ony barlyğyna ūsynamyn!	\N
195	Екатерина	4	Хорошая энзимная пудра. Очищает хорошо, но может немного подсушивать. Нужно обязательно увлажнять после. Частички глины ощущаются, но не травмируют. Запах специфический. В целом, продукт рабочий и эффективный.	{"images": []}	86	2025-12-18 14:38:06.653773	Good enzyme powder. Cleans well, but can be a little drying. Be sure to moisturize afterwards. Clay particles are felt, but do not injure. The smell is specific. Overall, the product is functional and effective.	Jaqsy ferment ūntağy. Jaqsy tazartady, biraq azdap keptiru mümkin. Sodan keiin ylğaldandyrudy ūmytpañyz. Balşyq bölşekteri seziledi, biraq jaraqattamaidy. Iisi erekşe. Tūtastai alğanda, önim funktsionaldy jäne tiimdi.	\N
9	Светлана	4	Хорошая питательная сыворотка, но для лета может быть тяжеловата. А вот на холодное время года — идеальный вариант. Она действительно восстанавливает кожу и убирает чувство стянутости. Запаха практически нет, что для меня плюс. Расход средний, впитывается быстро, макияж на ней не скатывается.	{"images": []}	3	2025-12-16 14:38:06.653773	A good nourishing serum, but may be a little heavy for summer. But for the cold season it’s an ideal option. It really restores the skin and removes the feeling of tightness. There is practically no smell, which is a plus for me. The consumption is average, it is absorbed quickly, and the makeup does not slide off.	Jaqsy närlendiretin sarysu, biraq jaz üşin säl auyr boluy mümkin. Biraq suyq mezgil üşin būl tamaşa nūsqa. Būl terini şynymen qalpyna keltiredi jäne tyğyzdyq sezimin joiady. Is jüzinde eşqandai iis joq, būl men üşin plius. Tūtynu ortaşa, ol tez siñedi, makiiaj syrğyp ketpeidi.	\N
202	Валентина	5	Крем для глаз просто волшебный! Лифтинг-эффект виден сразу. Кожа подтягивается, морщинки разглаживаются. Темные круги и отеки уходят. Взгляд становится открытым и молодым. Текстура нежная, впитывается быстро. Очень рекомендую!	{"images": []}	89	2026-02-01 14:38:06.653773	The eye cream is simply magical! The lifting effect is visible immediately. The skin is tightened, wrinkles are smoothed out. Dark circles and swelling go away. The look becomes open and youthful. The texture is delicate and absorbs quickly. I highly recommend it!	Köz kremi jai ğana siqyrly! Lifting äseri birden körinedi. Teri tartylady, äjimder tegisteledi. Qara şeñberler men isinu ketedi. Körinis aşyq jäne jas bolady. Qūrylymy näzik jäne tez siñedi. Men ony öte ūsynamyn!	\N
204	Людмила	4	Хороший крем, но дорогой. Эффект есть, кожа выглядит лучше. Морщинки стали менее заметны. Текстура приятная. Запах легкий. Расход маленький. Хороший люксовый уход. Если есть возможность, стоит попробовать.	{"images": []}	89	2026-01-08 14:38:06.653773	Good cream, but expensive. There is an effect, the skin looks better. Wrinkles have become less noticeable. The texture is pleasant. The smell is light. The consumption is small. Good luxury care. If possible, it's worth a try.	Jaqsy krem, biraq qymbat. Äseri bar, teri jaqsy körinedi. Äjimder azyraq baiqala bastady. Teksturasy jağymdy. Iisi jeñil. Tūtynu az. Jaqsy sändi kütim. Mümkin bolsa, baiqap köruge tūrarlyq.	\N
188	Ольга	5	Отличное восстанавливающее средство. Помогает при куперозе и сухости. Розовая вода и экстракты работают отлично. Кожа стала плотнее и эластичнее. Не забивает поры. Очень комфортный в использовании. Рекомендую!	{"images": []}	84	2026-02-24 14:38:06.653773	An excellent restorative product. Helps with rosacea and dryness. Rose water and extracts work great. The skin has become denser and more elastic. Doesn't clog pores. Very comfortable to use. I recommend!	Keremet qalpyna keltiretin önim. Rozatseia men qūrğaqtyqqa kömektesedi. Rauşan suy men syğyndylary keremet jūmys isteidi. Teri tyğyz jäne serpimdi boldy. Keuekterdi bitep tastamaidy. Paidalanuğa öte yñğaily. Men ūsynamyn!	\N
3	Елена	4	Хорошие пэды для экспресс-увлажнения. Мне нравится использовать их как локальные маски на щеки, где кожа наиболее сухая. Сыворотки внутри банки очень много, пэды не высыхают до самого конца. Единственный минус — цена кусается, но эффект того стоит. Пантенол в составе хорошо снимает покраснения после умывания.	{"images": ["static/review_photos/1_3.avif"]}	1	2026-01-25 14:38:06.653773	Good pads for express moisturizing. I like to use them as topical masks on the cheeks where the skin is driest. There is a lot of serum inside the jar, the pads do not dry out until the very end. The only negative is that the price is steep, but the effect is worth it. Panthenol in the composition relieves redness well after washing.	Ekspress ylğaldandyru üşin jaqsy jastyqşalar. Men olardy teri qūrğaq bolatyn şçekke jergilikti maskalar retinde qoldanğandy ​​​​ūnatamyn. Qūmyranyñ işinde sarysu köp, tösemder soñyna deiin keuip ketpeidi. Jalğyz teris bağa - būl öte joğary, biraq äser oğan tūrarlyq. Kompozitsiiadağy pantenol juudan keiin qyzarudy jaqsy joiady.	\N
71	Гульназ	5	Очень красивый продукт, приятно пользоваться. Увлажняет мощно, убирает шелушения моментально. Стволовые клетки растений в составе работают на омоложение. Кожа стала более упругой и эластичной. Аромат розы очень нежный. Расход экономичный.	{"images": []}	24	2026-02-04 14:38:06.653773	Very nice product, a pleasure to use. Powerfully moisturizes and removes flaking instantly. Plant stem cells in the composition work for rejuvenation. The skin has become firmer and more elastic. The aroma of rose is very delicate. The consumption is economical.	Öte jaqsy önim, paidalanu rahat. Küşti ylğaldandyrady jäne qabyrşaqtardy lezde ketiredi. Kompozitsiiadağy ösimdik diñ jasuşalary jasartu üşin jūmys isteidi. Teri qattyraq jäne serpimdi boldy. Rauşannyñ hoş iisi öte näzik. Tūtynu ünemdi.	\N
41	Любовь	5	Очень люблю этот тонер. Он моментально убирает стянутость после умывания. Запах натуральный, травяной, мне очень нравится. Кожа после него выглядит более здоровой и ровной. Мелкие воспаления проходят быстрее. Отличная база под сыворотку и крем.	{"images": []}	14	2026-01-24 14:38:06.653773	I really love this toner. It instantly removes tightness after washing. The smell is natural, herbal, I really like it. The skin looks healthier and smoother after it. Minor inflammations go away faster. An excellent base for serums and creams.	Men būl tonerdi şynymen jaqsy köremin. Ol juudan keiin tyğyzdyqty birden joiady. Iisi tabiği, şöpten jasalğan, mağan qatty ūnaidy. Odan keiin teri sau jäne tegis körinedi. Kişigirim qabynular tezirek ketedi. Sarysular men kremder üşin tamaşa negiz.	\N
150	Татьяна	4	Хорошая маска, работает пока спишь. Увлажняет, выравнивает тон. Немного липковата при нанесении, но быстро впитывается. Эффект пилинга мягкий, незаметный. Кожа стала чище и мягче. Тюбик удобный. Хороший продукт.	{"images": []}	50	2025-12-19 14:38:06.653773	Good mask, works while you sleep. Moisturizes and evens out tone. A little sticky when applied, but absorbs quickly. The peeling effect is soft and unnoticeable. The skin has become cleaner and softer. The tube is convenient. Good product.	Jaqsy maska, ūiyqtap jatqanda jūmys isteidi. Ylğaldandyrady jäne tondy tegisteidi. Qoldanğanda säl jabysqaq, biraq tez siñedi. Pilling äseri jūmsaq jäne baiqalmaidy. Teri taza jäne jūmsaq boldy. Tütik yñğaily. Jaqsy önim.	\N
119	Тамара	5	Лучшая маска от покраснений. Использую после чистки или пилинга — кожа успокаивается за 15 минут. Отеки тоже снимает неплохо. Состав богатый: прополис, масла, экстракты. Кожа после маски мягкая и напитанная. Очень рекомендую всем с чувствительной кожей.	{"images": []}	40	2026-02-13 14:38:06.653773	The best mask for redness. I use it after cleansing or peeling and the skin calms down in 15 minutes. It also relieves swelling quite well. The composition is rich: propolis, oils, extracts. The skin after the mask is soft and nourished. Highly recommend to anyone with sensitive skin.	Qyzaruğa arnalğan eñ jaqsy maska. Men ony tazartudan nemese pilingten keiin qoldanamyn, teri 15 minutta tynyştandyrady. Ol sondai-aq isinudi öte jaqsy joiady. Qūramy bai: propolis, mailar, syğyndylar. Maskadan keiingi teri jūmsaq jäne närlenedi. Sezimtal terisi bar kez kelgen adamğa öte ūsynylady.	\N
103	Елена	5	Крем с молочной кислотой творит чудеса за ночь. Утром кожа гладкая, ровная, сияющая. Отлично увлажняет и обновляет кожу одновременно. Шелушения уходят, поры сужаются. Текстура приятная, не жирная. Для сухой кожи подходит идеально.	{"images": []}	35	2026-02-05 14:38:06.653773	Lactic acid cream works wonders overnight. In the morning, the skin is smooth, even, radiant. Perfectly moisturizes and renews the skin at the same time. Peeling goes away, pores narrow. The texture is pleasant, not greasy. Ideal for dry skin.	Süt qyşqyly kremi bir tünde keremet jūmys isteidi. Tañerteñ teri tegis, tegis, jarqyraidy. Terini bir uaqytta tamaşa ylğaldandyrady jäne jañartady. Pilling ketedi, teri tesikteri tarylady. Qūrylymy maily emes, jağymdy. Qūrğaq terige arnalğan.	\N
120	Людмила	4	Хорошая успокаивающая маска. Эффект виден сразу — тон ровнее, краснота уходит. Немного жирновата, смывать нужно тщательно. Расход средний. Для домашнего ухода отличный вариант. Помогает поддерживать кожу с розацеа в нормальном состоянии.	{"images": []}	40	2026-01-15 14:38:06.653773	A good soothing mask. The effect is visible immediately - the tone is smoother, the redness goes away. A little greasy, you need to wash it off thoroughly. Consumption is average. An excellent option for home care. Helps maintain normal skin with rosacea.	Jaqsy tynyştandyratyn maska. Äseri birden körinedi - ton tegis, qyzaru ketedi. Kişkene maily, ony jaqsylap juu kerek. Tūtynu ortaşa. Üide kütim jasaudyñ tamaşa nūsqasy. Rozatseiamen qalypty terini saqtauğa kömektesedi.	\N
110	Надежда	5	Очень люблю серию Bio Phyto. Этот крем — базовый уход на каждый день. Снимает раздражение, выравнивает цвет лица. Кожа с ним дышит, поры не забиваются. Экстракт зеленого чая и алоэ работают отлично. Для лета просто находка. Рекомендую!	{"images": []}	37	2026-02-02 14:38:06.653773	I really love the Bio Phyto series. This cream is basic care for every day. Relieves irritation and evens out complexion. The skin breathes with it, the pores do not get clogged. Green tea extract and aloe work great. Just a godsend for summer. I recommend!	Mağan Bio Phyto seriiasy qatty ūnaidy. Būl krem kündelikti kütimge arnalğan negizgi qūral. Titirkenudi basady jäne bet terisin tegisteidi. Onymen teri tynys alady, tesikter bitelmeidi. Jasyl şai syğyndysy men aloe keremet jūmys isteidi. Jazğa arnalğan qūdaidyñ syiy. Men ūsynamyn!	\N
107	Юлия	5	Лучшая гиалуроновая сыворотка. Восстанавливает кожу после агрессивных процедур на ура. Комплекс NMF реально работает. Кожа напитанная, живая, морщинки от сухости исчезают. Не липкая, не скатывается. Подходит для любого типа кожи. Покупаю постоянно.	{"images": []}	36	2026-02-07 14:38:06.653773	The best hyaluronic serum. Restores skin after aggressive procedures with a bang. The NMF complex really works. The skin is nourished, alive, wrinkles from dryness disappear. Not sticky, doesn't roll down. Suitable for any skin type. I buy it all the time.	Eñ jaqsy gialurondy sarysu. Jarylyspen agressivti protseduralardan keiin terini qalpyna keltiredi. NMF keşeni şynymen jūmys isteidi. Teri närlenedi, tiri, qūrğaqtyqtan äjimder ketedi. Jabysqaq emes, domalamaidy. Kez kelgen teri türine qolaily. Men ony ünemi satyp alamyn.	\N
139	Валентина	5	Крем очень питательный, но не жирный. Впитывается быстро, оставляет бархатный финиш. Соевые бобы и керамиды отлично восстанавливают кожу. Шелушения уходят за одно применение. Кожа плотная, упругая. Идеален на холодное время года.	{"images": []}	47	2026-01-17 14:38:06.653773	The cream is very nourishing, but not greasy. Absorbs quickly and leaves a velvety finish. Soybeans and ceramides are excellent skin restorers. Peeling goes away in one application. The skin is dense and elastic. Ideal for the cold season.	Krem öte närlendiredi, biraq maily emes. Tez siñip, barqyttai öñ qaldyrady. Soia jäne keramidter terini keremet qalpyna keltiredi. Pilling bir qoldanğanda ketedi. Teri tyğyz jäne serpimdi. Suyq mezgil üşin öte qolaily.	\N
\.


--
-- TOC entry 5169 (class 0 OID 89056)
-- Dependencies: 253
-- Data for Name: routine_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.routine_logs (log_id, care_id, date, period, is_completed, user_id) FROM stdin;
59	20	2026-03-23	morning	t	12
60	21	2026-03-23	morning	t	12
61	22	2026-03-23	morning	t	12
62	23	2026-03-23	morning	t	12
63	23	2026-03-23	evening	t	12
64	21	2026-03-23	evening	t	12
65	20	2026-03-23	evening	t	12
68	20	2026-03-22	morning	t	12
69	21	2026-03-22	morning	t	12
70	22	2026-03-22	morning	t	12
71	23	2026-03-22	morning	t	12
73	20	2026-03-22	evening	t	12
74	21	2026-03-22	evening	t	12
75	23	2026-03-22	evening	t	12
77	20	2026-03-26	morning	t	12
224	177	2026-04-28	evening	t	37
225	174	2026-04-28	evening	t	37
226	175	2026-04-28	evening	t	37
227	177	2026-04-26	morning	t	37
228	174	2026-04-26	morning	t	37
78	23	2026-04-01	morning	f	12
79	23	2026-04-01	weekly	t	12
81	20	2026-04-01	morning	t	12
229	175	2026-04-26	morning	t	37
230	176	2026-04-26	morning	t	37
34	20	2026-03-20	morning	t	12
35	21	2026-03-20	morning	t	12
36	22	2026-03-20	morning	t	12
37	23	2026-03-20	morning	t	12
39	20	2026-03-20	evening	t	12
40	21	2026-03-20	evening	t	12
41	23	2026-03-20	evening	t	12
231	177	2026-04-26	evening	t	37
32	20	2026-03-21	morning	t	12
42	21	2026-03-21	morning	t	12
44	22	2026-03-21	morning	t	12
232	174	2026-04-26	evening	t	37
233	175	2026-04-26	evening	t	37
43	23	2026-03-21	morning	f	12
175	157	2026-04-15	morning	t	12
176	20	2026-04-15	morning	t	12
177	21	2026-04-15	morning	t	12
178	22	2026-04-15	morning	t	12
85	21	2026-04-02	evening	t	12
86	20	2026-04-02	evening	t	12
179	157	2026-04-15	evening	t	12
180	20	2026-04-15	evening	t	12
181	21	2026-04-15	evening	t	12
182	157	2026-04-16	morning	t	12
183	20	2026-04-16	morning	t	12
234	177	2026-04-27	morning	t	37
89	20	2026-04-03	morning	t	12
90	21	2026-04-03	morning	t	12
91	22	2026-04-03	morning	t	12
82	20	2026-04-02	morning	t	12
87	21	2026-04-02	morning	t	12
92	22	2026-04-02	morning	t	12
94	20	2026-04-06	morning	t	12
95	21	2026-04-06	morning	t	12
96	22	2026-04-06	morning	t	12
98	22	2026-04-07	morning	t	12
100	21	2026-04-07	morning	t	12
99	20	2026-04-07	morning	t	12
235	174	2026-04-27	morning	t	37
102	20	2026-04-09	morning	t	12
103	21	2026-04-09	morning	t	12
104	22	2026-04-09	morning	t	12
236	175	2026-04-27	morning	t	37
220	177	2026-04-28	morning	t	37
221	174	2026-04-28	morning	t	37
222	175	2026-04-28	morning	t	37
223	176	2026-04-28	morning	t	37
237	176	2026-04-27	morning	t	37
238	177	2026-04-27	evening	t	37
239	174	2026-04-27	evening	t	37
240	175	2026-04-27	evening	t	37
241	178	2026-04-28	morning	t	38
242	179	2026-04-28	morning	t	38
243	180	2026-04-28	morning	t	38
244	181	2026-04-28	morning	t	38
245	178	2026-04-28	evening	t	38
246	179	2026-04-28	evening	t	38
247	180	2026-04-28	evening	t	38
248	182	2026-04-28	evening	t	38
249	177	2026-04-29	morning	f	37
250	174	2026-04-29	morning	f	37
251	177	2026-05-11	morning	t	37
252	174	2026-05-11	morning	t	37
253	175	2026-05-11	morning	t	37
254	176	2026-05-11	morning	t	37
255	177	2026-05-11	evening	t	37
256	175	2026-05-11	evening	t	37
257	174	2026-05-11	evening	t	37
\.


--
-- TOC entry 5177 (class 0 OID 89305)
-- Dependencies: 261
-- Data for Name: shop_sync; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shop_sync (id, shop_key, synced_at) FROM stdin;
\.


--
-- TOC entry 5137 (class 0 OID 50512)
-- Dependencies: 221
-- Data for Name: skin_types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.skin_types (skin_id, skin_name, skin_name_en, skin_name_kk, skin_photo) FROM stdin;
1	Нормальная	Normal	Qalypty	/static/skin_types/normal.png
2	Сухая	Dry	Qurǵaq	/static/skin_types/dry.png
3	Жирная	Oily	Maıly	/static/skin_types/oily.png
4	Комбинированная	Combination	Aralas	/static/skin_types/combination.png
5	Чувствительная	Sensitive	Sezimtal	/static/skin_types/sensitive.png
6	Обезвоженная	Dehydrated	Susyzdanǵan	/static/skin_types/dehydrated.png
7	Проблемная	Problematic	Problemalı	/static/skin_types/problematic.png
8	Зрелая	Mature	Eseıgen	/static/skin_types/mature.png
\.


--
-- TOC entry 5173 (class 0 OID 89100)
-- Dependencies: 257
-- Data for Name: tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tokens (token_id, user_id, refresh_token, password_reset_token, password_reset_token_expiry_date, otp, otp_expiry_date) FROM stdin;
20	38		\N	2026-04-28 20:15:46.583904	\N	\N
1	12	\N	\N	2026-03-21 11:58:05.183939	\N	\N
19	37	b52fe074e3a6c5feca8527d86e35ddc7237ae8d1616e44b0667ce38e18ebc345	\N	2026-04-23 12:33:02.973253	\N	\N
\.


--
-- TOC entry 5139 (class 0 OID 50521)
-- Dependencies: 223
-- Data for Name: types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.types (type_id, type_name, type_name_en, type_name_kk) FROM stdin;
1	Крем	Cream	Krem
2	Гель	Gel	Gel
3	Лосьон	Lotion	Loson
4	Сыворотка	Serum	Sarysý
5	Эссенция	Essence	Essentsııa
6	Масло	Oil	Maı
7	Пенка	Foam	Kóbik
8	Мусс	Mousse	Mýss
9	Спрей	Spray	Spreı
10	Пудра	Powder	Pýdra
11	Стик	Stick	Stık
12	Бальзам	Balm	Balzam
13	Маска	Mask	Maska
14	Молочко	Milk	Sút
15	Флюид	Fluid	Flıýıd
16	Пэды	Pads	Pádter
17	Щербет	Sherbet	Sherbet
18	Румяна	Blush	Ruımna
19	Тушь	Mascara	Týsh
20	Хайлайтер	Highlighter	Haılaıter
21	Консилер	Concealer	Konsıler
22	Помада	Lipstick	Erın dałaǵy
23	Подводка	Eyeliner	Podvodka
24	Карандаш для глаз	Eye Pencil	Kóz qarandashy
25	Карандаш для губ	Lip Pencil	Erın qarandashy
26	Блеск для губ	Lip Gloss	Erın jyltyraǵy
27	Тени	Eyeshadow	Qabaq boıaýy
28	Бронзер	Bronzer	Bronzer
29	Тонер	Toner	Toner
30	Мицеллярная вода	Micellar Water	Mıtsellıarly sý
31	Кушон	Cushion	Kýshon
32	Карандаш для бровей	Eyebrow Pencil	Qas qarandashy
33	Пилинг	Peeling	Pıllıng
\.


--
-- TOC entry 5167 (class 0 OID 89034)
-- Dependencies: 251
-- Data for Name: user_activities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_activities (activity_id, action_type, created_at, user_id, cosmetic_id) FROM stdin;
34	VIEW	2026-03-24 14:23:35.102056	12	50
35	VIEW	2026-03-24 14:23:42.721242	12	1
36	VIEW	2026-03-24 14:25:05.577294	12	84
37	VIEW	2026-03-24 14:25:43.448482	12	1
38	VIEW	2026-03-26 19:38:29.35942	12	18
39	VIEW	2026-03-26 19:38:34.36462	12	11
40	VIEW	2026-03-27 11:31:05.532424	12	6
41	VIEW	2026-03-27 11:31:11.415142	12	33
42	VIEW	2026-03-27 11:34:40.590193	12	33
43	VIEW	2026-03-27 11:34:51.92092	12	6
44	VIEW	2026-04-01 13:45:35.840058	12	51
45	VIEW	2026-04-01 13:46:45.494416	12	85
46	VIEW	2026-04-01 13:46:58.46152	12	19
47	VIEW	2026-04-01 14:46:27.461656	12	3
48	VIEW	2026-04-07 12:09:02.4953	12	2
49	VIEW	2026-04-07 12:20:51.540681	12	4
50	VIEW	2026-04-09 13:10:30.903491	12	86
51	VIEW	2026-04-09 13:24:16.608148	12	6
161	VIEW	2026-04-15 19:33:18.753493	12	18
162	VIEW	2026-04-15 19:33:32.248566	12	93
163	VIEW	2026-04-15 19:34:04.548246	12	2
164	VIEW	2026-04-15 19:34:22.477012	12	13
167	VIEW	2026-04-16 12:04:13.306876	12	1
168	VIEW	2026-04-16 12:21:19.026313	12	1
169	VIEW	2026-04-16 12:22:24.512203	12	13
170	VIEW	2026-04-23 12:36:03.141547	37	4
171	VIEW	2026-04-23 14:07:49.869962	37	22
172	VIEW	2026-04-23 14:08:02.93389	37	12
173	VIEW	2026-04-23 14:08:09.992168	37	30
174	VIEW	2026-04-23 14:08:18.689922	37	89
175	VIEW	2026-04-23 14:08:41.170608	37	3
176	VIEW	2026-04-23 14:17:36.534689	37	28
177	VIEW	2026-04-23 14:19:14.333763	37	4
178	VIEW	2026-04-28 14:15:33.178493	37	13
179	VIEW	2026-04-28 14:15:51.68906	37	15
180	VIEW	2026-04-28 14:16:22.645517	37	13
181	VIEW	2026-04-28 14:26:49.182928	37	28
182	VIEW	2026-04-28 14:27:00.478255	37	6
183	VIEW	2026-04-28 14:27:13.949846	37	51
184	VIEW	2026-04-28 14:27:21.566941	37	11
185	VIEW	2026-04-28 14:27:23.630274	37	42
186	VIEW	2026-04-28 14:27:42.606525	37	82
187	VIEW	2026-04-28 14:28:16.957704	37	40
188	VIEW	2026-04-28 14:28:19.097996	37	43
189	VIEW	2026-04-28 14:28:20.798169	37	9
190	VIEW	2026-04-28 19:43:56.836834	37	44
191	VIEW	2026-04-28 19:44:24.953629	37	13
192	VIEW	2026-04-28 19:44:31.173839	37	6
193	VIEW	2026-04-28 19:44:41.481851	37	8
194	VIEW	2026-04-28 19:44:52.181808	37	88
195	VIEW	2026-04-28 20:21:05.703259	38	1
196	VIEW	2026-04-28 20:34:55.566292	37	81
197	VIEW	2026-04-28 20:35:23.658168	37	81
198	VIEW	2026-04-28 20:37:10.134692	37	44
199	VIEW	2026-04-28 20:37:27.51174	37	92
200	VIEW	2026-04-28 20:38:22.975654	37	44
201	VIEW	2026-04-29 18:05:12.206991	37	19
202	VIEW	2026-04-29 18:28:48.167143	37	1
203	VIEW	2026-04-29 19:10:38.029655	37	56
204	VIEW	2026-04-29 19:10:56.778369	37	21
205	VIEW	2026-04-29 19:11:08.027416	37	45
206	VIEW	2026-04-29 19:11:16.747867	37	19
207	VIEW	2026-04-29 19:11:34.277194	37	19
210	VIEW	2026-05-05 16:06:52.113642	37	47
211	VIEW	2026-05-09 11:27:20.692147	37	28
212	VIEW	2026-05-11 18:02:09.557001	37	28
\.


--
-- TOC entry 5175 (class 0 OID 89122)
-- Dependencies: 259
-- Data for Name: user_cosmetics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_cosmetics (user_cosmetic_id, product_name, composition, brand, photo, category_id, type_id, created_at, user_id) FROM stdin;
12	Котокрем	Zalupa, punishment, her, hui, bliadina	БукБэк	/static/uploads/uc_37_Котокрем_20260423_140653.png	6	1	2026-04-23 14:06:53.983041	37
13	Гель для умывалия	Aqua, Azelaic Acid, Propylene Gycol, Nacinamide, Dimethyd Isosorbide. PEG-40 hydrogenated Castor O Glycerin, Betaine, Sodum (Green Tea) Leaf Extract, Hamameiis Virginiana Leaf Allantoin, Panthenol. Camelia Sinensis Hosmarinus Officinalis Extract, Sodium Acryjate/Sodium Acryloyldirnethyf Barbadensis (Aloe Vera) Leaf Juice, Etract, Aloe Sodium Hydroide.	Garnier	/static/uploads/uc_37_Гель_для_умывалия_20260423_141616.png	1	2	2026-04-23 14:16:16.105708	37
\.


--
-- TOC entry 5141 (class 0 OID 50532)
-- Dependencies: 225
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, user_photo, email, password, active, verified, birth_date, sex) FROM stdin;
37	Алина	/static/uploads/user_37_20260505_160541_original.png	studingzhakdi@proton.me	$2b$12$kMTUXOHmN7pr8MtP0tA77Ol.Uv5FKuHkySxL2CzMC8j.lLGn.eSAi	t	t	2006-09-08	Женский
12	Диана	/static/uploads/user_12_20260416_115827_original.png	zhakupbekovadiana1@gmail.com	$2b$12$JM3DNDsvnMZBfOodkMrJiu4AP.FG8BTgxYgcRcEIDrVQ2zgKIxDEa	t	t	2007-07-16	Женский
38	Трофим	/static/uploads/user_38_20260428_201830_original.png	difimoera68@gmail.com	$2b$12$3H9M39iKuWsjiCFqYsSNyOpPKEIPRi2h3EK5CSXA1j4pSijtA2m6G	t	t	2007-06-27	Мужской
\.


--
-- TOC entry 5171 (class 0 OID 89079)
-- Dependencies: 255
-- Data for Name: where_to_buy; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.where_to_buy (shop_id, shop_name, link, cosmetic_id) FROM stdin;
1	Golden Apple	https://goldapple.kz/19000230936-birch-juice-moisturizing-pad	1
2	Kaspi	https://kaspi.kz/shop/p/round-lab-toner-pedy-ul-trauvlazhnjajuschie-pedy-s-sokom-berjozy-150-ml-144070311/?c=710000000	1
3	Wildberries	https://www.wildberries.ru/catalog/375665975/detail.aspx	1
4	Golden Apple	https://goldapple.kz/19000230934-birch-juice-moisturizing-cleanser	2
5	Kaspi	https://kaspi.kz/shop/p/round-lab-ochischajuschaja-penka-birch-juice-moisturizing-cleanser-s-berjozovym-sokom-penka-150-ml-139391520/?c=710000000	2
6	Ozon	https://ozon.kz/product/round-lab-uvlazhnyayushchaya-gel-penka-dlya-umyvaniya-i-snyatiya-makiyazha-s-berezovym-sokom-i-2939811893/?at=oZt6GJ4LxtBMw1D9i42773AtBN7QP9cMKBqkBuKDLp1n	2
7	Wildberries	https://www.wildberries.ru/catalog/583153231/detail.aspx	2
8	Golden Apple	https://goldapple.kz/19000230945-soybean-serum	3
9	Kaspi	https://kaspi.kz/shop/p/round-lab-syvorotka-syvorotka-dlja-litsa-round-lab-soybean-serum-dlja-litsa-50-ml-157337285/?c=710000000	3
10	Ozon	https://ozon.kz/product/round-lab-pitatelnaya-syvorotka-s-chernoy-soey-i-kompleksom-vitaminov-b-soybean-serum-50-ml-2756034820/?at=Rltyl8Vk7sjLy4L8i3pvoYZcZ8vpgWH2EO9y6H65LNO0	3
11	Wildberries	https://www.wildberries.ru/catalog/375635339/detail.aspx	3
12	Golden Apple	https://goldapple.kz/19000028621-anti-acne-gel-cleanser	4
13	Kaspi	https://kaspi.kz/shop/p/aravia-anti-acne-gel-250-ml-105851894/?c=710000000	4
14	Ozon	https://ozon.kz/product/aravia-professional-gel-ochishchayushchiy-dlya-zhirnoy-i-problemnoy-kozhi-anti-acne-gel-cleanser-295727504/?at=PjtJmqlrycm4738quALWXPqFKAM2AntZ5k73ZTz9AGqO	4
15	Wildberries	https://www.wildberries.ru/catalog/36328867/detail.aspx	4
16	Golden Apple	https://goldapple.kz/19000004194-glow-c-enzyme-powder	5
17	Kaspi	https://kaspi.kz/shop/p/aravia-glow-c-enzimnaja-pudra-150-ml-102386493/?c=710000000	5
18	Ozon	https://ozon.kz/product/aravia-professional-enzimnaya-pudra-dlya-umyvaniya-s-vitaminom-s-glow-c-enzyme-powder-150-ml-189142316/?at=46tRWGoQLh34K7KyCYYLyNyc5EDq8YHZ08WNKCgBLy9J	5
19	Wildberries	https://www.wildberries.ru/catalog/14497973/detail.aspx	5
20	Golden Apple	https://goldapple.kz/19760342386-sebum-free-toner	6
21	Kaspi	https://kaspi.kz/shop/p/aravia-toner-sebum-free-150-ml-101827446/?c=710000000	6
22	Ozon	https://ozon.kz/product/aravia-professional-toner-dlya-litsa-balansiruyushchiy-s-salitsilovoy-kislotoy-sebum-free-toner-149460046/?at=jYtZJk9Mpfn0wyx1CAgwP45cWOJVwPfn0EQ36f3l6EPn	6
23	Wildberries	https://www.wildberries.ru/catalog/7422268/detail.aspx	6
24	Golden Apple	https://goldapple.kz/19000015721-pore-balance-toner	7
25	Kaspi	https://kaspi.kz/shop/p/aravia-professional-tonik-pore-balance-toner-150-ml-102937610/?c=710000000&tab=reviews	7
26	Ozon	https://ozon.kz/product/aravia-professional-tonik-dlya-litsa-ochishchayushchiy-protiv-chernyh-tochek-i-komedonov-dlya-302927737/?at=79tn69qx3FQB6yXLUOrnP21IQPQ3kzHz5wRRmCEno3PZ&from_sku=300721609&oos_search=false	7
27	Wildberries	https://www.wildberries.ru/catalog/36923874/detail.aspx	7
28	Golden Apple	https://goldapple.kz/19000051884-multi-protection-sun-cream	8
29	Kaspi	https://kaspi.kz/shop/p/aravia-krem-multi-protection-spf30-dlja-litsa-dlja-zony-dekol-te-100-ml-117496864/?c=710000000	8
30	Ozon	https://ozon.kz/product/aravia-professional-solntsezashchitnyy-uvlazhnyayushchiy-krem-dlya-litsa-multi-protection-sun-cream-539963934/?at=nRtrLQ5qMCzlgB26UNnxz6Dt2KlPX1SYAGK74F7MEp1A	8
31	Wildberries	https://www.wildberries.ru/catalog/214777908/detail.aspx	8
32	Golden Apple	https://goldapple.kz/19000339563-watermilk-fluid-to-cream-serum	9
33	Ozon	https://ozon.kz/product/mnogofunktsionalnaya-transformiruyushchayasya-syvorotka-flyuid-nunkoro-watermilk-fluid-to-3127204352/?at=LZtlO5vpEcrPBkoZsz1mg2lFJKwMxyfkMllmmCWA6mJk	9
34	Wildberries	https://www.wildberries.ru/catalog/434299028/detail.aspx	9
35	Golden Apple	https://goldapple.kz/19000225148-revive-serum-ginseng-snail-mucin	10
36	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-repair-serum-ginseng-snail-mucin-syvorotka-30-ml-101389475/?c=710000000&tab=reviews	10
37	Ozon	https://ozon.kz/product/vosstanavlivayushchaya-syvorotka-dlya-litsa-s-zhenshenem-i-mutsinom-ulitki-beauty-of-joseon-revive-259465513/?at=qQtJrGWPmc5YkB79u8RG09ZIP1LjpAslEQAL6cO6MAkk	10
38	Wildberries	https://www.wildberries.ru/catalog/162044845/detail.aspx	10
39	Golden Apple	https://goldapple.kz/19000225157-ginseng-cleansing-oil	11
40	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-beauty-of-joseon-ginseng-cleansing-oil-gidrofil-noe-maslo-s-zhen-shenem-gidrofil-noe-maslo-210-ml-144364223/?c=710000000	11
41	Ozon	https://ozon.kz/product/beauty-of-joseon-gidrofilnoe-maslo-dlya-snyatiya-makiyazha-ginseng-cleansing-oil-210-ml-2904459793/?at=VvtzK1vLOIM22AMvcgVZWjECmVrEDBSDAVgK2FYKxQpX	11
42	Wildberries	https://www.wildberries.ru/catalog/195768946/detail.aspx	11
43	Golden Apple	https://goldapple.kz/19000225156-revive-eye-serum-ginseng-retinal	12
44	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-krem-beauty-of-joseon-revive-eye-serum-ginseng-retinal-dlja-litsa-dlja-oblasti-vokrug-glaz-30-ml-157157045/?c=710000000	12
45	Ozon	https://ozon.kz/product/beauty-of-joseon-krem-dlya-kozhi-vokrug-glaz-koreya-revive-eye-serum-ginseng-retinal-30-ml-koreya-3428298060/?at=x6tP0Ky39c0y7KypFDKvGKqu5O0lDlf1pKjoqSAl0y76	12
46	Wildberries	https://www.wildberries.ru/catalog/209419323/detail.aspx	12
47	Golden Apple	https://goldapple.kz/19000225150-apricot-blossom-peeling-gel	13
48	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-piling-apricot-blossom-100-ml-103217624/?c=710000000	13
49	Ozon	https://ozon.kz/product/beauty-of-joseon-apricot-blossom-peeling-gel-piling-gommazh-s-ekstraktom-yaponskogo-abrikosa-100ml-2656566107/?at=MZtv8GgARiJ03rzBijxgywJimJWmxWH5J044qCKJ4qzm	13
50	Wildberries	https://www.wildberries.ru/catalog/192603481/detail.aspx	13
51	Golden Apple	https://goldapple.kz/19000225145-ginseng-essence-water	14
52	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-toner-ginseng-essence-water-150-ml-101387914/?c=710000000	14
53	Ozon	https://ozon.kz/product/beauty-of-joseon-koreyskiy-toner-dlya-litsa-s-zhenshenem-ginseng-essence-water-150-ml-266326778/?at=99trKPvpMcOxK4ZEIw5WEVniMQQJkEClvOpZ6FNYOXgM	14
54	Wildberries	https://www.wildberries.ru/catalog/163732724/detail.aspx	14
55	Golden Apple	https://goldapple.kz/19000225152-radiance-cleansing-balm	15
56	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-cleansing-balm-gidrofil-nyi-scherbet-100-ml-145184916/?c=710000000	15
57	Ozon	https://ozon.kz/product/gidrofilnyy-balzam-beauty-of-joseon-s-risom-i-probiotikami-radiance-cleansing-balm-100-ml-1200535141/?at=NOtwx1AGEcLA4y2nsMjqMxQirA46RKh0WNpLkc7pjDN1	15
58	Wildberries	https://www.wildberries.ru/catalog/160854757/detail.aspx	15
59	Golden Apple	https://goldapple.kz/19000225146-calming-serum-green-tea-panthenol	16
60	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-syvorotka-antioksidantnaja-uspokaivajuschaja-syvorotka-calming-serum-green-tea-panthenol-dlja-litsa-30-ml-147156096/?c=710000000	16
61	Ozon	https://ozon.kz/product/beauty-of-joseon-antioksidantnaya-uspokaivayushchaya-syvorotka-calming-serum-green-tea-panthenol-2657745836/?at=ywtAWEgR0hvjmy7wSzm0g2KHWrQlKxSzNDKDMhrrzZox	16
62	Wildberries	https://www.wildberries.ru/catalog/259027019/detail.aspx	16
63	Golden Apple	https://goldapple.kz/19000225144-green-plum-refreshing-toner-aha-bha	17
64	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-toner-green-plum-refreshing-toner-aha-bha-150-ml-109670607/?c=710000000	17
65	Ozon	https://ozon.kz/product/beauty-of-joseon-osvezhayushchiy-kislotnyy-tonik-s-zelenoy-slivoy-green-plum-refreshing-toner-2658480878/?at=MZtv8GgARiQmDK1Xhlw4Xx4HN2NP0Kf1WX08ytJQK37w	17
66	Wildberries	https://www.wildberries.ru/catalog/265690079/detail.aspx	17
67	Golden Apple	https://goldapple.kz/19000225153-relief-sun-rice-probiotics	18
68	Kaspi	https://kaspi.kz/shop/p/beauty-of-joseon-krem-relief-sun-rice-probiotics-spf50-pa-dlja-litsa-50-ml-135518474/?c=710000000	18
69	Ozon	https://ozon.kz/product/solntsezashchitnyy-krem-s-probiotikami-beauty-of-joseon-relief-sun-rice-probiotics-spf-50-pa-50ml-3173362902/?at=NOtwx1AGEcJvE4mjiYglJ3QU8VygVSLE52kjUlXYr3g	18
70	Wildberries	https://www.wildberries.ru/catalog/160442923/detail.aspx	18
71	Golden Apple	https://goldapple.kz/19000360496-aquafill-rehydrating-cream	19
72	Ozon	https://ozon.kz/product/ultrauvlazhnyayushchiy-krem-dlya-litsa-nunkoro-aquafill-rehydrating-cream-3127247211/?at=NOtwx1AGEc7p4Rx8cEXMx8RtMxGZVxULAWDkrsPYy5Br	19
73	Golden Apple	https://goldapple.kz/19000360494-smoothing-eraser-peel-gel	20
74	Ozon	https://ozon.kz/product/myagkiy-otshelushivayushchiy-gel-skatka-nunkoro-smoothing-eraser-peel-gel-3123236931/?at=Z8tXRyEpDhjpDvqqsQ89PpEu3GzE5cA214gESAVLozA	20
75	Wildberries	https://www.wildberries.kg/catalog/434260981/detail.aspx	20
76	Golden Apple	https://goldapple.kz/19000339562-charcoal-rice-cleanser	21
77	Ozon	https://ozon.kz/product/gel-dlya-umyvaniya-nunkoro-charcoal-rice-cleanser-3123187303/?at=OgtEXoJy0IEG7KBvuYk8wVEuJzmWZ5u5xrp6yfz9M0RW	21
78	Wildberries	https://www.wildberries.ru/catalog/434287047/detail.aspx	21
79	Golden Apple	https://goldapple.kz/19000360497-phyto-power-active-eye-cream	22
80	Ozon	https://ozon.kz/product/peptidnyy-krem-dlya-kozhi-vokrug-glaz-nunkoro-phyto-power-active-eye-cream-3123267076/?at=28t0GAv9RIB8pRqAuWklYDktPvJXO8urWO2rZuRExKM4	22
81	Wildberries	https://www.wildberries.kg/catalog/757317352/detail.aspx	22
82	Golden Apple	https://goldapple.kz/19000360498-trouble-relief-treatment	23
83	Ozon	https://ozon.kz/product/seboreguliruyushchiy-krem-protiv-nesovershenstv-kozhi-nunkoro-trouble-relief-treatment-3127267658/?at=MZtv8GylMhP1GW8NCPjGVlEin7Y5JQHnwoR0Whl9rA8n	23
84	Golden Apple	https://goldapple.kz/19000339561-nutriboost-2-in-1-daily-essence	24
85	Ozon	https://ozon.kz/product/ultrapitatelnaya-essentsiya-dlya-litsa-2-v-1-nunkoro-nutriboost-2-in-1-daily-essence-3127230160/?at=16tLmKAR2h41lG89CLqPGR0SLBXvgvurlzoKrIPmq2VO	24
86	Golden Apple	https://goldapple.kz/19000360486-cleancare-micellar-water	25
87	Ozon	https://ozon.kz/product/mitsellyarnaya-voda-nunkoro-cleancare-micellar-water-3127254387/?at=gpt4Wn1kOiAK701vUnL92GXIxVR6M7Unq53pRu6DjmL4	25
88	Wildberries	https://www.wildberries.ru/catalog/808340923/detail.aspx	25
89	Golden Apple	https://goldapple.kz/19000028594-intensive-moisture	26
90	Kaspi	https://kaspi.kz/shop/p/aravia-krem-intensive-moisture-mochevina-10-dlja-litsa-100-ml-119227656/?c=710000000	26
91	Ozon	https://ozon.kz/product/aravia-professional-krem-dlya-litsa-intensivno-uvlazhnyayushchiy-s-mochevinoy-intensive-1108305581/?at=pZtpLP0D1SD1Jx1CEKBpK5iW34YN6hOA3kp9ugVN51x	26
92	Wildberries	https://www.wildberries.ru/catalog/170551175/detail.aspx	26
93	Golden Apple	https://goldapple.kz/19000136079-illustrious-mask	27
94	Kaspi	https://kaspi.kz/shop/p/maska-dlja-litsa-christina-krem-illustrious-mask-75-ml-19600335/?c=710000000	27
95	Ozon	https://ozon.kz/product/christina-illustrious-mask-maska-dlya-litsa-maska-osvetlyayushchaya-75-ml-163201550/?at=OgtEXoLGzhXqzJQrcXRJ31kuovPr1ZF0Wn0A3IKyMRyG	27
96	Wildberries	https://www.wildberries.ru/catalog/270565836/detail.aspx	27
97	Golden Apple	https://goldapple.kz/19000136073-illustrious-cleanser	28
98	Kaspi	https://kaspi.kz/shop/p/christina-illustrious-gel-300-ml-21900234/?c=710000000	28
99	Ozon	https://ozon.kz/product/gel-dlya-umyvaniya-s-ana-gel-dlya-umyvaniya-litsa-christina-illustrious-cleanser-300-ml-163201538/?at=PjtJmq1l8c619YXoCn4QN6OUnp0PpVSq6xOB0UGMNOEY	28
100	Wildberries	https://www.wildberries.ru/catalog/270554304/detail.aspx	28
101	Golden Apple	https://goldapple.kz/19000009473-forever-young-moisturizing-facial-wash-ph-7-8-8-8	29
102	Kaspi	https://kaspi.kz/shop/p/christina-forever-young-moisturizing-gel-300-ml-21900135/?c=710000000	29
103	Ozon	https://ozon.kz/product/christina-forever-young-moisturizing-facial-wash-uvlazhnyayushchiy-gel-dlya-umyvaniya-litsa-300-ml-149723397/?at=Brtzm3XoptK4L9GXhlj87KvIl648j2C73NMmqfGPmgJq	29
104	Wildberries	https://www.wildberries.ru/catalog/270554308/detail.aspx	29
105	Golden Apple	https://goldapple.kz/19000136074-illustrious-night-eye-cream	30
106	Kaspi	https://kaspi.kz/shop/p/christina-krem-illustrious-night-eye-cream-dlja-oblasti-vokrug-glaz-15-ml-122012768/?c=710000000	30
107	Ozon	https://ozon.kz/product/christina-illustrious-night-eye-cream-omolazhivayushchiy-nochnoy-krem-dlya-kozhi-vokrug-glaz-15-ml-163201554/?at=Brtzm3XoptkoWx8cky29XJFnlWyNMcy8pE53IDDM8Vv	30
108	Wildberries	https://www.wildberries.ru/catalog/270560329/detail.aspx	30
109	Golden Apple	https://goldapple.kz/19000009464-comodex-soothe-regulate-mask	31
110	Kaspi	https://kaspi.kz/shop/p/maska-dlja-litsa-christina-krem-comodex-soothe-regulate-mask-75-ml-19600217/?c=710000000	31
111	Ozon	https://ozon.kz/product/christina-comodex-soothe-regulate-mask-uspokaivayushchaya-seboreguliruyushchaya-maska-maska-149724477/?at=Y7tjZPW8EhMrzmYvI7lPgPmULgDKvMHxO3ovxcLOrkgB	31
112	Wildberries	https://www.wildberries.ru/catalog/712980782/detail.aspx	31
113	Golden Apple	https://goldapple.kz/19000136084-illustrious-toner	32
114	Kaspi	https://kaspi.kz/shop/p/christina-tonik-illustrious-300-ml-17700553/?c=710000000	32
115	Ozon	https://ozon.kz/product/christina-illustrious-toner-vosstanavlivayushchiy-tonik-dlya-litsa-300-ml-1928617109/?at=J8tgzPWX3I5pk7QXf3xGjxjh9nq0mPsXxjyOYHNN6X1R	32
116	Wildberries	https://www.wildberries.ru/catalog/270572457/detail.aspx	32
117	Golden Apple	https://goldapple.kz/19000410914-nuance-red-clover-tightening	33
118	Kaspi	https://kaspi.kz/shop/p/maska-dlja-litsa-christina-krem-liftingovaja-maska-s-ekstraktom-krasnogo-klevera-christina-nuance-red-clover-tightening-mask-75-ml-129586472/?c=710000000	33
119	Ozon	https://ozon.kz/product/nuance-red-clover-tightening-mask-liftingovaya-maska-s-ekstraktom-krasnogo-klevera-50-ml-1760974947/?at=vQtrgonXpsQQywzkU7BVP0OHWyo47vFwowJMZUv20LqM	33
120	Wildberries	https://www.wildberries.ru/catalog/284308443/detail.aspx	33
121	Golden Apple	https://goldapple.kz/19000009474-forever-young-moisture-fusion-serum	34
122	Kaspi	https://kaspi.kz/shop/p/syvorotka-dlja-intensivnogo-uvlazhnenija-christina-forever-young-30-ml-17700392/?c=710000000	34
123	Ozon	https://ozon.kz/product/christina-forever-young-moisture-fusion-serum-syvorotka-dlya-intensivnogo-uvlazhneniya-syvorotka-149643831/	34
124	Golden Apple	https://goldapple.kz/19000136089-hydra-lactic-night-repair	35
125	Kaspi	https://kaspi.kz/shop/p/christina-krem-line-repair-hydra-lactic-night-repair-dlja-litsa-60-ml-105904831/?c=710000000	35
126	Ozon	https://ozon.kz/product/christina-line-repair-hydra-vosstanavlivayushchiy-nochnoy-krem-dlya-litsa-s-molochnoy-kislotoy-60-ml-1916467641/?at=w0tgQXEpJImZvR4pC2qzooktq9QqY6HrnMvz5FpWY9qK	35
127	Wildberries	https://www.wildberries.ru/catalog/270560322/detail.aspx	35
128	Golden Apple	https://goldapple.kz/19000129639-hydra-theraskin-ha	36
129	Kaspi	https://kaspi.kz/shop/p/christina-syvorotka-line-repair-hydra-theraskin-ha-dlja-litsa-30-ml-105904867/?c=710000000	36
130	Ozon	https://ozon.kz/product/christina-line-repair-hydra-theraskin-ha-regeneriruyushchaya-uvlazhnyayushchaya-syvorotka-dlya-litsa-1914386830/?at=99trKPW1Ls2MwXzWcrEKX8qUY2VzJAsAoJqmmT3kQRyG	36
131	Wildberries	https://www.wildberries.ru/catalog/803481286/detail.aspx	36
132	Golden Apple	https://goldapple.kz/19000009451-bio-phyto-balancing	37
133	Kaspi	https://kaspi.kz/shop/p/christina-krem-biophyto-balancing-cream-dlja-litsa-75-ml-104869214/?c=710000000	37
134	Ozon	https://ozon.kz/product/christina-bio-phyto-balancing-cream-balansiruyushchiy-krem-krem-dlya-litsa-75-ml-149724858/?at=nRtrLQAQzSoxD9jNCEA8G43S6ZVLP9Sk6j43YFAgrvz8	37
135	Wildberries	https://www.wildberries.ru/catalog/270560282/detail.aspx	37
136	Golden Apple	https://goldapple.kz/19000009462-comodex-hydrate-restore-serum	38
137	Kaspi	https://kaspi.kz/shop/p/christina-syvorotka-comodex-hydrate-restore-dlja-litsa-30-ml-17700379/?c=710000000	38
138	Ozon	https://ozon.kz/product/christina-comodex-hydrate-restore-serum-uvlazhnyayushchaya-vosstanavlivayushchaya-syvorotka-30-ml-149724544/?at=lRt6KD0DyuyJxXw2foBQP4NC5JzAVhWKJA59FmY1LxD	38
139	Wildberries	https://www.wildberries.ru/catalog/270570277/detail.aspx	38
140	Golden Apple	https://goldapple.kz/19000009471-forever-young-purifying-toner-ph-9-0-10-5	39
141	Kaspi	https://kaspi.kz/shop/p/christina-toner-forever-young-purifying-300-ml-17700393/?c=710000000	39
142	Ozon	https://ozon.kz/product/christina-forever-young-purifying-toner-ochishchayushchiy-tonik-300-ml-149723159/?at=ywtAWEqEgcL0gRK6T3Kw0qkcmPRmB5iLPEA9Xtm26X21	39
143	Wildberries	https://www.wildberries.ru/catalog/270572463/detail.aspx	39
144	Golden Apple	https://goldapple.kz/19000009457-bio-phyto-anti-rougeurs-mask	40
145	Kaspi	https://kaspi.kz/shop/p/maska-dlja-litsa-christina-krem-bio-phyto-anti-rougeurs-75-ml-19600206/?c=710000000	40
146	Ozon	https://ozon.kz/product/christina-bio-phyto-anti-rougeurs-mask-protivokuperoznaya-maska-maska-dlya-litsa-75-ml-149724860/?at=pZtpLP1PGHEmww0WT7ORE4mIoBj4nZcjN3yqhYNo2lO	40
147	Wildberries	https://www.wildberries.ru/catalog/270565846/detail.aspx	40
148	Golden Apple	https://goldapple.kz/19000129608-glow-light-capture-eye-cream	41
149	Ozon	https://ozon.kz/product/christina-line-repair-glow-light-capture-eye-cream-krem-dlya-kozhi-vokrug-glaz-siyayushchiy-vzglyad-1916467525/?at=qQtJrGKGDc4r9w9XI01x1WRc9B5X3cJAEKEOFEYx37Q	41
150	Wildberries	https://www.wildberries.ru/catalog/270560341/detail.aspx	41
151	Golden Apple	https://goldapple.kz/19000009472-forever-young-balancing-toner-ph-3-2-3-7	42
152	Kaspi	https://kaspi.kz/shop/p/christina-toner-forever-young-balancing-300-ml-17700390/?c=710000000	42
153	Ozon	https://ozon.kz/product/balansiruyushchiy-tonik-christina-forever-young-300-ml-149665110/?at=EqtkGKVKmFjDwQw1Tr0nyKKUk2wW6yF31DrZjcqjwvoA	42
154	Wildberries	https://www.wildberries.ru/catalog/270572462/detail.aspx	42
155	Golden Apple	https://goldapple.kz/19000129613-fix-antioxidant-assist-spf50	43
156	Kaspi	https://kaspi.kz/shop/p/christina-krem-line-repair-fix-antioxidant-assist-spf50-dlja-litsa-60-ml-105904629/?c=710000000	43
157	Ozon	https://ozon.kz/product/christina-line-repair-fix-antioxidant-assist-spf50-antioksidantnyy-krem-flyuid-dlya-litsa-spf50-1739288880/?at=28t0GAPAvsW9xnzlc6q2npLhzjq6rzTWDgNB6SxZPYZG	43
158	Wildberries	https://www.wildberries.ru/catalog/270560307/detail.aspx	43
159	Golden Apple	https://goldapple.kz/19000410913-nuance-protective-day-wear	44
160	Kaspi	https://kaspi.kz/shop/p/christina-krem-zaschitnyi-dnevnoi-krem-spf-30-christina-nuance-protective-day-wear-spf-30-dlja-litsa-dlja-oblasti-vokrug-glaz-dlja-zony-dekol-te-75-ml-129585936/?c=710000000	44
161	Ozon	https://ozon.kz/product/nuance-protective-day-wear-spf-30-zashchitnyy-dnevnoy-krem-spf-30-75-ml-1760961652/?at=Brtzm3p31Iq8EJnUy0rNzQsnpjv7Mcox8nkQIkK7g1Q	44
162	Wildberries	https://www.wildberries.ru/catalog/284294300/detail.aspx	44
163	Golden Apple	https://goldapple.kz/19000410911-nuance-absolute-immortelle	45
164	Kaspi	https://kaspi.kz/shop/p/christina-syvorotka-nuance-absolute-immortelle-dlja-litsa-30-ml-129680998/?c=710000000	45
165	Ozon	https://ozon.kz/product/nuance-absolute-immortelle-omolazhivayushchaya-syvorotka-s-ekstraktom-immorteli-30-ml-1760868457/?at=K8tZw0z0ls78346Xh2DoWlrCrV4Eh9ELkEVtr5VMGJ	45
166	Wildberries	https://www.wildberries.ru/catalog/282997899/detail.aspx	45
167	Golden Apple	https://goldapple.kz/19000230939-mugwort-calming-toner	46
168	Kaspi	https://kaspi.kz/shop/p/round-lab-toner-mugwort-calming-300-ml-104060304/?c=710000000	46
169	Ozon	https://ozon.kz/product/round-lab-uvlazhnyayushchiy-i-uspokaivayushchiy-toner-dlya-litsa-ot-pryshchey-dlya-zhirnoy-kozhi-s-2928748583/?at=ywtAWEqEgc5pP10nSYRlEMVh3RllJXcm68ovKUk252An	46
170	Wildberries	https://www.wildberries.ru/catalog/455456221/detail.aspx	46
171	Golden Apple	https://goldapple.kz/19000230949-soybean-nourishing-cream	47
172	Kaspi	https://kaspi.kz/shop/p/round-lab-krem-soybean-nourishing-dlja-litsa-80-ml-105264937/?c=710000000	47
173	Ozon	https://ozon.kz/product/round-lab-krem-dlya-litsa-pitatelnyy-s-ekstraktom-chernoy-soi-soybean-nourishing-cream-80-ml-2973588423/?at=nRtrLQAQzSjvX0q6HY7ElExsZmBWB6twnBWxXT7VwBGz	47
174	Wildberries	https://www.wildberries.ru/catalog/212798839/detail.aspx	47
175	Golden Apple	https://goldapple.kz/19000230952-birch-juice-moisturizing-serum	48
176	Kaspi	https://kaspi.kz/shop/p/round-lab-syvorotka-birch-juice-moisturizing-serum-dlja-litsa-50-ml-157022830/?c=710000000	48
177	Ozon	https://ozon.kz/product/round-lab-uvlazhnyayushchaya-syvorotka-dlya-litsa-s-berezovym-sokom-birch-juice-moisturizing-serum-1756629046/?at=jYtZJkKk2sOwwOw7CJzqZrPsEpr2RzUpN6mPRi2DK7Yj	48
178	Widberries	https://www.wildberries.ru/catalog/212962088/detail.aspx	48
179	Golden Apple	https://goldapple.kz/19000230932-birch-juice-moisturizing-toner	49
180	Kaspi	https://kaspi.kz/shop/p/round-lab-toner-round-lab-birch-juice-moisturizing-toner-uvlazhnjajuschii-toner-s-berjozovym-sokom-300-ml-300-ml-154817257/?c=710000000	49
181	Ozon	https://ozon.kz/product/round-lab-toner-dlya-litsa-uvlazhnyayushchiy-birch-juice-moisturizing-toner-300-ml-2904459921/?at=nRtrLQAQzSE8QL2AsO00GN3ioMgLLnSLEmVlrT15VNPK	49
182	Wildberries	https://www.wildberries.ru/catalog/259968783/detail.aspx	49
183	Golden Apple	https://goldapple.kz/19000230928-1025-dokdo-sleeping-pack	50
184	Kaspi	https://kaspi.kz/shop/search/?text=Round%20Lab%201025%20Dokdo%20Sleeping%20Pack&q=%3AavailableInZones%3AMagnum_ZONE5&sort=relevance&filteredByCategory=false&sc=	50
185	Ozon	https://ozon.kz/product/round-lab-nochnaya-uvlazhnyayushchaya-maska-dlya-litsa-s-morskoy-vodoy-1025-dokdo-sleeping-pack-1755706435/?at=MZtv8GMGgsRllPxGUNmOvzWCDBOnmTrM5wMXSz42NAA	50
186	Wildberries	https://www.wildberries.ru/catalog/184304992/detail.aspx	50
187	Golden Apple	https://goldapple.kz/19000230935-birch-juice-moisturizing-wash-off-pack	51
188	Ozon	https://ozon.kz/product/round-lab-uvlazhnyayushchaya-maska-s-berezovym-sokom-birch-juice-moisturizing-washoff-pack-80-ml-2748549390/?at=VvtzK1N17I1QowOqCnPOv6juV4lBv0HPvKY54SEPvYrl	51
189	Wildberries	https://www.wildberries.ru/catalog/550165903/detail.aspx	51
190	Golden Apple	https://goldapple.kz/19000230930-1025-dokdo-mud-pack	52
191	Kaspi	https://kaspi.kz/shop/p/maska-dlja-litsa-round-lab-glinjanaja-1025-dokdo-mud-pack-100-ml-104243774/?c=710000000	52
192	Ozon	https://ozon.kz/product/round-lab-ochishchayushchaya-maska-dlya-litsa-ot-chernyh-tochek-1025-dokdo-mud-pack-100-ml-1756382352/?at=OgtEXozoJsvJq7Npc0RoERLuKr09P8s0o8m0KiMm0pJo	52
193	Wildberries	https://www.wildberries.ru/catalog/740800728/detail.aspx	52
194	Golden Apple	https://goldapple.kz/19000230955-soybean-cleansing-oil	53
195	Kaspi	https://kaspi.kz/shop/p/round-lab-soybean-cleansing-oil-gidrofil-noe-maslo-200-ml-145161796/?c=710000000	53
196	Ozon	https://ozon.kz/product/round-lab-pitatelnoe-gidrofilnoe-maslo-s-chernoy-soey-soybean-cleansing-oil-200-ml-2756160297/?at=k2to0Z8Z7sGpVO4NUwvWkv7IBArg0Es7k7Xk7IB7ENyN	53
197	Wildberries	https://www.wildberries.ru/catalog/212793976/detail.aspx	53
198	Golden Apple	https://goldapple.kz/19000230922-1025-dokdo-toner	54
199	Kaspi	https://kaspi.kz/shop/p/round-lab-toner-1025-dokdo-200-ml-104770477/?c=710000000	54
200	Ozon	https://ozon.kz/product/otshelushivayushchiy-tonik-s-morskoy-vodoy-round-lab-1025-dokdo-toner-200-ml-1408095681/?at=83tBMxDxltxM5xJ8tzxy85KuPr8gYBh4xWwyQhw4ADK9	54
201	Wildberries	https://www.wildberries.ru/catalog/259939451/detail.aspx	54
202	Golden Apple	https://goldapple.kz/19000230927-1025-dokdo-cleansing-oil	55
203	Kaspi	https://kaspi.kz/shop/p/round-lab-1025-dokdo-cleansing-oil-200-ml-gidrofil-noe-maslo-200-ml-144077741/?c=710000000	55
204	Ozon	https://ozon.kz/product/round-lab-gidrofilnoe-maslo-dlya-ochishcheniya-kozhi-litsa-s-morskoy-vodoy-1025-dokdo-cleaning-oil-2939062464/?at=6WtZ9xjxEs6JXjLghKvkBBZFvLnGmS0Nwpnxt8Q3Dr7	55
205	Wildberries	https://www.wildberries.ru/catalog/259955672/detail.aspx	55
206	Golden Apple	https://goldapple.kz/19000230940-mugwort-calming-cream	56
207	Kaspi	https://kaspi.kz/shop/p/round-lab-krem-ljogkii-uspokaivajuschii-krem-s-polyn-ju-round-lab-mugwort-calming-cream-dlja-litsa-80-ml-136557829/?c=710000000	56
208	Ozon	https://ozon.kz/product/round-lab-legkiy-uspokaivayushchiy-krem-gel-ot-razdrazheniy-i-akne-s-polynyu-mugwort-calming-cream-2135843808/?at=6WtZ9xjxEs6oo2pRCOL6owqiY6OmzlfrXRoQ6SAD12r	56
209	Wildberries	https://www.wildberries.ru/catalog/375934170/detail.aspx	56
210	Golden Apple	https://goldapple.kz/19000230948-soybean-nourishing-toner	57
211	Kaspi	https://kaspi.kz/shop/p/round-lab-toner-soybean-nourishing-300-ml-105850354/?c=710000000	57
212	Ozon	https://ozon.kz/product/round-lab-uvlazhnyayushchiy-i-pitatelnyy-toner-dlya-litsa-s-ekstraktom-soi-soybean-nourishing-2930807893/?at=jYtZJkKk2snV3NlkT8DPRKI3ZQzjAcBw4pJiLKPxoy	57
213	Wildberries	https://www.wildberries.ru/catalog/302965425/detail.aspx	57
214	Golden Apple	https://goldapple.kz/19000047562-power-radiance-essence	79
215	Ozon	https://ozon.kz/product/toniziruyushchaya-essentsiya-dlya-litsa-okolo-power-radiance-essence-100-ml-1841183807/?at=83tBMxDxltLGlw2DIoMNDgYuEPzm64tV5mM26h8DV99W	79
216	Wildberries	https://www.wildberries.kg/catalog/569311573/detail.aspx	79
217	Golden Apple	https://goldapple.kz/19000067046-specialist-firming-concentrate	80
218	Kaspi	https://kaspi.kz/shop/p/okolo-krem-kontsentrat-specialist-firming-concentrate-dlja-litsa-30-ml-135309921/?c=710000000	80
219	Ozon	https://ozon.kz/product/multifunktsionalnyy-kontsentrat-dlya-litsa-okolo-specialist-firming-concentrate-30-ml-1602861990/?at=08tYWlPgjcW9jp1ocRQ9AkpSOxZNZlFkMXYDRsLxAZA5	80
220	Wildberries	https://www.wildberries.kg/catalog/659463402/detail.aspx	80
221	Golden Apple	https://goldapple.kz/19000066056-glow-revealer-essence	81
222	Ozon	https://ozon.kz/product/obnovlyayushchaya-essentsiya-dlya-litsa-okolo-glow-revealer-essence-30-ml-3552409759/?at=57twKONpAc21ZARkuLLOvo2uOzq14WIrBYQ9JhvV4q2Y	81
223	Wildberries	https://www.wildberries.kg/catalog/668343844/detail.aspx	81
224	Golden Apple	https://goldapple.kz/19000106609-s-lepestkami-vasil-ka-minimalist-dream-oil	82
225	Kaspi	https://kaspi.kz/shop/p/okolo-maslo-minimalist-dream-oil-dlja-litsa-30-ml-135288757/?c=710000000	82
226	Ozon	https://ozon.kz/product/pitatelnoe-maslo-dlya-litsa-okolo-minimalist-dream-oil-30-ml-3068787175/?at=28t0GAyZ7UQ8gEYDt8MDErnIY5KYLySlN6BOBCzwk4EX	82
227	Wildberries	https://www.wildberries.kg/catalog/701951667/detail.aspx	82
228	Golden Apple	https://goldapple.kz/19000043632-biome-matte-hydrator	83
229	Kaspi	https://kaspi.kz/shop/p/okolo-fljuid-biome-matte-hydrator-dlja-litsa-50-g-118410429/	83
230	Ozon	https://ozon.kz/product/matiruyushchiy-i-uvlazhnyayushchiy-flyuid-dlya-litsa-okolo-biome-matte-hydrator-50-ml-2366424743/?at=NOtwx130VclBXxQnIRP6ABWH20x2oghrLEEJns3Y1ZDB	83
231	Golden Apple	https://goldapple.kz/19000043627-salvation-night-balm	84
232	Ozon	https://ozon.kz/product/nochnoy-sos-balzam-dlya-litsa-okolo-salvation-night-balm-50-ml-2366423742/?at=Y7tjZPlLks0ARwvghXmR2YMcNWZmDwt8Vn9qWu7QEwj2	84
233	Golden Apple	https://goldapple.kz/19000106611-environmental-shield-mist	85
234	Wildberries	https://www.wildberries.kg/catalog/659174498/detail.aspx	85
235	Kaspi	https://kaspi.kz/shop/p/okolo-sprei-sprei-dlja-litsa-environmental-shield-mist-35-ml-131708869/?c=710000000	85
236	Golden Apple	https://goldapple.kz/19000141188-papaya-peel-powder	86
237	Kaspi	https://kaspi.kz/shop/p/okolo-papaya-peel-enzimnaja-pudra-20-ml-118410417/?c=710000000	86
238	Ozon	https://ozon.kz/product/piling-pudra-dlya-umyvaniya-okolo-papaya-peel-powder-20-ml-1592867281/?at=x6tP0Kv1mTPO32r8fykVVoxUAwp93Ps7ElY43CRAQ67E	86
239	Wildberries	https://www.wildberries.kg/catalog/287972118/detail.aspx	86
240	Golden Apple	https://goldapple.kz/19000106606-s-ekstraktom-gribov-rejsi-reishi-bubble-wash	87
241	Kaspi	https://kaspi.kz/shop/p/okolo-reishi-bubble-wash-penka-100-ml-118410416/?c=710000000	87
242	Ozon	https://ozon.kz/product/ochishchayushchaya-penka-dlya-litsa-okolo-reishi-bubble-wash-100-ml-1841187331/?at=Y7tjZPlLks131lGmtj6n560cw2EZ7PCARm3p8ilQqlN3	87
243	Golden Apple	https://goldapple.kz/19000383497-pro-collagen	88
244	L'etoile	https://www.letoile.kz/product/elemis-zashchitnyi-flyuid-dlya-litsa-pro-kollagen-spf-50/171100302?utm_referrer=https%3A%2F%2Fwww.google.com%2F	88
245	Ozon	https://ozon.kz/product/elemis-zashchitnyy-flyuid-pro-kollagen-spf-50-40-ml-2005827717/?at=x6tP0Kv1mTwjqB7gfoZYwR8c20xWwVfxjPQg1HGEOLB9	88
246	Golden Apple	https://goldapple.kz/19000148371-pro-collagen-vitality	89
247	L'etoile	https://www.letoile.kz/product/elemis-krem-dlya-vek-pro-kollagen-pro-collagen-vitality-eye-cream/173802365	89
248	Ozon	https://ozon.kz/product/pro-collagen-vitality-eye-cream-antivozrastnoy-lifting-krem-dlya-vek-s-morskimi-vodoroslyami-15-ml-2531203990/?at=x6tP0Kv1mTA9nlyMTDp3VrJhngLj8WHqnEkL8SKOgX9g	89
249	Golden Apple	https://goldapple.kz/19000010297-morskie-vodorosli-pro-kollagen	90
250	Golden Apple	https://goldapple.kz/19000011094-pro-collagen-rose-cleansing-balm	91
251	Mon Amie	https://www.monamie.kz/catalog/ukhod_za_kozhey/ukhod_za_litsom_1/ochishchenie/elemis_pro_collagen_rose_cleansing_balm_repack_balzam_dlya_umyvaniya_id401741/	91
252	Kaspi	https://kaspi.kz/shop/p/elemis-pro-collagen-rose-cleansing-balm-repack-bal-zam-100-ml-134714977/	91
253	L'etoile	https://www.letoile.kz/product/elemis-balzam-dlya-umyvaniya-roza-pro-kollagen/140700243	91
254	Golden Apple	https://goldapple.kz/19000116782-chamomile-ph-balanced-lotion	92
255	Kaspi	https://kaspi.kz/shop/p/beplain-los-on-chamomile-ph-balanced-soothe-moisturize-150-ml-112877062/	92
256	Ozon	https://ozon.kz/product/loson-s-romashkoy-beplain-chamomile-ph-balanced-lotion-1-sht-865729528/?oos_search=false	92
257	Golden Apple	https://goldapple.kz/19000171552-sunmuse-mineral-sunscreen	93
258	Kaspi	https://kaspi.kz/shop/p/beplain-krem-sunmuse-mineral-sunscreen-spf50-dlja-litsa-dlja-zony-dekol-te-50-ml-114332976/	93
259	Ozon	https://ozon.kz/product/mineralnyy-solntsezashchitnyy-krem-dlya-litsa-beplain-sunmuse-mineral-sunscreen-spf-50-pa-1608714289/?at=qQtJrGN8LcXVWPvKfo6X5mzsNpBRlNfXKOA77cRVnBXK	93
\.


--
-- TOC entry 5206 (class 0 OID 0)
-- Dependencies: 244
-- Name: admin_admin_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admin_admin_id_seq', 1, true);


--
-- TOC entry 5207 (class 0 OID 0)
-- Dependencies: 230
-- Name: analyse_skin_association_association_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.analyse_skin_association_association_id_seq', 20, true);


--
-- TOC entry 5208 (class 0 OID 0)
-- Dependencies: 226
-- Name: analyses_analyse_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.analyses_analyse_id_seq', 100, true);


--
-- TOC entry 5209 (class 0 OID 0)
-- Dependencies: 246
-- Name: articles_article_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.articles_article_id_seq', 11, true);


--
-- TOC entry 5210 (class 0 OID 0)
-- Dependencies: 216
-- Name: brands_brand_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.brands_brand_id_seq', 12, true);


--
-- TOC entry 5211 (class 0 OID 0)
-- Dependencies: 238
-- Name: care_care_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.care_care_id_seq', 182, true);


--
-- TOC entry 5212 (class 0 OID 0)
-- Dependencies: 218
-- Name: categories_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_category_id_seq', 8, true);


--
-- TOC entry 5213 (class 0 OID 0)
-- Dependencies: 232
-- Name: cosmetic_skin_association_association_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cosmetic_skin_association_association_id_seq', 316, true);


--
-- TOC entry 5214 (class 0 OID 0)
-- Dependencies: 228
-- Name: cosmetics_cosmetic_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cosmetics_cosmetic_id_seq', 248, true);


--
-- TOC entry 5215 (class 0 OID 0)
-- Dependencies: 248
-- Name: legal_policies_legal_policies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.legal_policies_legal_policies_id_seq', 4, true);


--
-- TOC entry 5216 (class 0 OID 0)
-- Dependencies: 240
-- Name: likes_like_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.likes_like_id_seq', 17, true);


--
-- TOC entry 5217 (class 0 OID 0)
-- Dependencies: 236
-- Name: progress_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.progress_progress_id_seq', 80, true);


--
-- TOC entry 5218 (class 0 OID 0)
-- Dependencies: 234
-- Name: recommendations_rec_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.recommendations_rec_id_seq', 898, true);


--
-- TOC entry 5219 (class 0 OID 0)
-- Dependencies: 242
-- Name: reviews_review_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reviews_review_id_seq', 222, true);


--
-- TOC entry 5220 (class 0 OID 0)
-- Dependencies: 252
-- Name: routine_logs_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.routine_logs_log_id_seq', 257, true);


--
-- TOC entry 5221 (class 0 OID 0)
-- Dependencies: 260
-- Name: shop_sync_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.shop_sync_id_seq', 1, false);


--
-- TOC entry 5222 (class 0 OID 0)
-- Dependencies: 220
-- Name: skin_types_skin_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.skin_types_skin_id_seq', 8, true);


--
-- TOC entry 5223 (class 0 OID 0)
-- Dependencies: 256
-- Name: tokens_token_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tokens_token_id_seq', 20, true);


--
-- TOC entry 5224 (class 0 OID 0)
-- Dependencies: 222
-- Name: types_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.types_type_id_seq', 33, true);


--
-- TOC entry 5225 (class 0 OID 0)
-- Dependencies: 250
-- Name: user_activities_activity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_activities_activity_id_seq', 212, true);


--
-- TOC entry 5226 (class 0 OID 0)
-- Dependencies: 258
-- Name: user_cosmetics_user_cosmetic_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_cosmetics_user_cosmetic_id_seq', 13, true);


--
-- TOC entry 5227 (class 0 OID 0)
-- Dependencies: 224
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 38, true);


--
-- TOC entry 5228 (class 0 OID 0)
-- Dependencies: 254
-- Name: where_to_buy_shop_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.where_to_buy_shop_id_seq', 259, true);


--
-- TOC entry 4933 (class 2606 OID 89063)
-- Name: routine_logs _user_care_date_period_uc; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.routine_logs
    ADD CONSTRAINT _user_care_date_period_uc UNIQUE (user_id, care_id, date, period);


--
-- TOC entry 4913 (class 2606 OID 76386)
-- Name: admin admin_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin
    ADD CONSTRAINT admin_pkey PRIMARY KEY (admin_id);


--
-- TOC entry 4835 (class 2606 OID 50485)
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- TOC entry 4881 (class 2606 OID 50593)
-- Name: analyse_skin_association analyse_skin_association_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analyse_skin_association
    ADD CONSTRAINT analyse_skin_association_pkey PRIMARY KEY (association_id);


--
-- TOC entry 4864 (class 2606 OID 50549)
-- Name: analyses analyses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analyses
    ADD CONSTRAINT analyses_pkey PRIMARY KEY (analyse_id);


--
-- TOC entry 4919 (class 2606 OID 84810)
-- Name: articles articles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.articles
    ADD CONSTRAINT articles_pkey PRIMARY KEY (article_id);


--
-- TOC entry 4837 (class 2606 OID 50494)
-- Name: brands brands_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brands
    ADD CONSTRAINT brands_pkey PRIMARY KEY (brand_id);


--
-- TOC entry 4895 (class 2606 OID 68460)
-- Name: care care_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.care
    ADD CONSTRAINT care_pkey PRIMARY KEY (care_id);


--
-- TOC entry 4844 (class 2606 OID 50508)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- TOC entry 4884 (class 2606 OID 50611)
-- Name: cosmetic_skin_association cosmetic_skin_association_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetic_skin_association
    ADD CONSTRAINT cosmetic_skin_association_pkey PRIMARY KEY (association_id);


--
-- TOC entry 4869 (class 2606 OID 50565)
-- Name: cosmetics cosmetics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetics
    ADD CONSTRAINT cosmetics_pkey PRIMARY KEY (cosmetic_id);


--
-- TOC entry 4924 (class 2606 OID 86197)
-- Name: legal_policies legal_policies_language_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.legal_policies
    ADD CONSTRAINT legal_policies_language_key UNIQUE (language);


--
-- TOC entry 4926 (class 2606 OID 86195)
-- Name: legal_policies legal_policies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.legal_policies
    ADD CONSTRAINT legal_policies_pkey PRIMARY KEY (legal_policies_id);


--
-- TOC entry 4903 (class 2606 OID 68480)
-- Name: likes likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.likes
    ADD CONSTRAINT likes_pkey PRIMARY KEY (like_id);


--
-- TOC entry 4893 (class 2606 OID 68442)
-- Name: progress progress_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.progress
    ADD CONSTRAINT progress_pkey PRIMARY KEY (progress_id);


--
-- TOC entry 4889 (class 2606 OID 50630)
-- Name: recommendations recommendations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_pkey PRIMARY KEY (rec_id);


--
-- TOC entry 4911 (class 2606 OID 68501)
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (review_id);


--
-- TOC entry 4939 (class 2606 OID 89061)
-- Name: routine_logs routine_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.routine_logs
    ADD CONSTRAINT routine_logs_pkey PRIMARY KEY (log_id);


--
-- TOC entry 4960 (class 2606 OID 89312)
-- Name: shop_sync shop_sync_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shop_sync
    ADD CONSTRAINT shop_sync_pkey PRIMARY KEY (id);


--
-- TOC entry 4850 (class 2606 OID 50517)
-- Name: skin_types skin_types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.skin_types
    ADD CONSTRAINT skin_types_pkey PRIMARY KEY (skin_id);


--
-- TOC entry 4951 (class 2606 OID 89109)
-- Name: tokens tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tokens
    ADD CONSTRAINT tokens_pkey PRIMARY KEY (token_id);


--
-- TOC entry 4953 (class 2606 OID 89111)
-- Name: tokens tokens_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tokens
    ADD CONSTRAINT tokens_user_id_key UNIQUE (user_id);


--
-- TOC entry 4854 (class 2606 OID 50528)
-- Name: types types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.types
    ADD CONSTRAINT types_pkey PRIMARY KEY (type_id);


--
-- TOC entry 4931 (class 2606 OID 89040)
-- Name: user_activities user_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT user_activities_pkey PRIMARY KEY (activity_id);


--
-- TOC entry 4957 (class 2606 OID 89130)
-- Name: user_cosmetics user_cosmetics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_cosmetics
    ADD CONSTRAINT user_cosmetics_pkey PRIMARY KEY (user_cosmetic_id);


--
-- TOC entry 4862 (class 2606 OID 50537)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4945 (class 2606 OID 89086)
-- Name: where_to_buy where_to_buy_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.where_to_buy
    ADD CONSTRAINT where_to_buy_pkey PRIMARY KEY (shop_id);


--
-- TOC entry 4914 (class 1259 OID 76387)
-- Name: ix_admin_admin_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_admin_admin_id ON public.admin USING btree (admin_id);


--
-- TOC entry 4915 (class 1259 OID 76388)
-- Name: ix_admin_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_admin_email ON public.admin USING btree (email);


--
-- TOC entry 4916 (class 1259 OID 76389)
-- Name: ix_admin_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_admin_name ON public.admin USING btree (name);


--
-- TOC entry 4917 (class 1259 OID 76390)
-- Name: ix_admin_password; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_admin_password ON public.admin USING btree (password);


--
-- TOC entry 4882 (class 1259 OID 50604)
-- Name: ix_analyse_skin_association_association_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_analyse_skin_association_association_id ON public.analyse_skin_association USING btree (association_id);


--
-- TOC entry 4865 (class 1259 OID 50555)
-- Name: ix_analyses_analyse_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_analyses_analyse_id ON public.analyses USING btree (analyse_id);


--
-- TOC entry 4866 (class 1259 OID 50736)
-- Name: ix_analyses_blip_caption; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_analyses_blip_caption ON public.analyses USING btree (blip_caption);


--
-- TOC entry 4867 (class 1259 OID 59081)
-- Name: ix_analyses_user_comment; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_analyses_user_comment ON public.analyses USING btree (user_comment);


--
-- TOC entry 4920 (class 1259 OID 84811)
-- Name: ix_articles_article_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_articles_article_id ON public.articles USING btree (article_id);


--
-- TOC entry 4921 (class 1259 OID 84812)
-- Name: ix_articles_article_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_articles_article_name ON public.articles USING btree (article_name);


--
-- TOC entry 4838 (class 1259 OID 50495)
-- Name: ix_brands_address; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_brands_address ON public.brands USING btree (address);


--
-- TOC entry 4839 (class 1259 OID 50496)
-- Name: ix_brands_brand_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_brands_brand_id ON public.brands USING btree (brand_id);


--
-- TOC entry 4840 (class 1259 OID 50497)
-- Name: ix_brands_brand_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_brands_brand_name ON public.brands USING btree (brand_name);


--
-- TOC entry 4841 (class 1259 OID 50498)
-- Name: ix_brands_country; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_brands_country ON public.brands USING btree (country);


--
-- TOC entry 4842 (class 1259 OID 50499)
-- Name: ix_brands_description; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_brands_description ON public.brands USING btree (description);


--
-- TOC entry 4896 (class 1259 OID 68471)
-- Name: ix_care_care_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_care_care_id ON public.care USING btree (care_id);


--
-- TOC entry 4897 (class 1259 OID 68472)
-- Name: ix_care_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_care_cosmetic_id ON public.care USING btree (cosmetic_id);


--
-- TOC entry 4898 (class 1259 OID 68473)
-- Name: ix_care_step; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_care_step ON public.care USING btree (step);


--
-- TOC entry 4899 (class 1259 OID 89148)
-- Name: ix_care_user_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_care_user_cosmetic_id ON public.care USING btree (user_cosmetic_id);


--
-- TOC entry 4845 (class 1259 OID 50509)
-- Name: ix_categories_category_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_categories_category_id ON public.categories USING btree (category_id);


--
-- TOC entry 4846 (class 1259 OID 50510)
-- Name: ix_categories_category_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_categories_category_name ON public.categories USING btree (category_name);


--
-- TOC entry 4885 (class 1259 OID 50622)
-- Name: ix_cosmetic_skin_association_association_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetic_skin_association_association_id ON public.cosmetic_skin_association USING btree (association_id);


--
-- TOC entry 4870 (class 1259 OID 50849)
-- Name: ix_cosmetics_age; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_age ON public.cosmetics USING btree (age);


--
-- TOC entry 4871 (class 1259 OID 50581)
-- Name: ix_cosmetics_composition; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_composition ON public.cosmetics USING btree (composition);


--
-- TOC entry 4872 (class 1259 OID 50582)
-- Name: ix_cosmetics_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_cosmetic_id ON public.cosmetics USING btree (cosmetic_id);


--
-- TOC entry 4873 (class 1259 OID 50583)
-- Name: ix_cosmetics_description; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_description ON public.cosmetics USING btree (description);


--
-- TOC entry 4874 (class 1259 OID 50985)
-- Name: ix_cosmetics_photo; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_photo ON public.cosmetics USING btree (photo);


--
-- TOC entry 4875 (class 1259 OID 84772)
-- Name: ix_cosmetics_price; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_price ON public.cosmetics USING btree (price);


--
-- TOC entry 4876 (class 1259 OID 51015)
-- Name: ix_cosmetics_product_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_product_name ON public.cosmetics USING btree (product_name);


--
-- TOC entry 4877 (class 1259 OID 50585)
-- Name: ix_cosmetics_purpose; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_purpose ON public.cosmetics USING btree (purpose);


--
-- TOC entry 4878 (class 1259 OID 50586)
-- Name: ix_cosmetics_usage; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_usage ON public.cosmetics USING btree (usage);


--
-- TOC entry 4879 (class 1259 OID 68513)
-- Name: ix_cosmetics_volume; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_cosmetics_volume ON public.cosmetics USING btree (volume);


--
-- TOC entry 4922 (class 1259 OID 86198)
-- Name: ix_legal_policies_legal_policies_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_legal_policies_legal_policies_id ON public.legal_policies USING btree (legal_policies_id);


--
-- TOC entry 4900 (class 1259 OID 68491)
-- Name: ix_likes_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_likes_cosmetic_id ON public.likes USING btree (cosmetic_id);


--
-- TOC entry 4901 (class 1259 OID 68492)
-- Name: ix_likes_like_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_likes_like_id ON public.likes USING btree (like_id);


--
-- TOC entry 4890 (class 1259 OID 68450)
-- Name: ix_progress_mark; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_progress_mark ON public.progress USING btree (mark);


--
-- TOC entry 4891 (class 1259 OID 68452)
-- Name: ix_progress_progress_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_progress_progress_id ON public.progress USING btree (progress_id);


--
-- TOC entry 4886 (class 1259 OID 68514)
-- Name: ix_recommendations_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_recommendations_cosmetic_id ON public.recommendations USING btree (cosmetic_id);


--
-- TOC entry 4887 (class 1259 OID 50641)
-- Name: ix_recommendations_rec_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_recommendations_rec_id ON public.recommendations USING btree (rec_id);


--
-- TOC entry 4904 (class 1259 OID 68507)
-- Name: ix_reviews_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_reviews_cosmetic_id ON public.reviews USING btree (cosmetic_id);


--
-- TOC entry 4905 (class 1259 OID 68508)
-- Name: ix_reviews_mark; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_reviews_mark ON public.reviews USING btree (mark);


--
-- TOC entry 4906 (class 1259 OID 68509)
-- Name: ix_reviews_review; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_reviews_review ON public.reviews USING btree (review);


--
-- TOC entry 4907 (class 1259 OID 68510)
-- Name: ix_reviews_review_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_reviews_review_id ON public.reviews USING btree (review_id);


--
-- TOC entry 4908 (class 1259 OID 88306)
-- Name: ix_reviews_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_reviews_user_id ON public.reviews USING btree (user_id);


--
-- TOC entry 4909 (class 1259 OID 68511)
-- Name: ix_reviews_username; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_reviews_username ON public.reviews USING btree (username);


--
-- TOC entry 4934 (class 1259 OID 89074)
-- Name: ix_routine_logs_care_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_routine_logs_care_id ON public.routine_logs USING btree (care_id);


--
-- TOC entry 4935 (class 1259 OID 89075)
-- Name: ix_routine_logs_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_routine_logs_date ON public.routine_logs USING btree (date);


--
-- TOC entry 4936 (class 1259 OID 89076)
-- Name: ix_routine_logs_log_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_routine_logs_log_id ON public.routine_logs USING btree (log_id);


--
-- TOC entry 4937 (class 1259 OID 89077)
-- Name: ix_routine_logs_period; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_routine_logs_period ON public.routine_logs USING btree (period);


--
-- TOC entry 4958 (class 1259 OID 89316)
-- Name: ix_shop_sync_shop_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_shop_sync_shop_key ON public.shop_sync USING btree (shop_key);


--
-- TOC entry 4847 (class 1259 OID 50518)
-- Name: ix_skin_types_skin_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_skin_types_skin_id ON public.skin_types USING btree (skin_id);


--
-- TOC entry 4848 (class 1259 OID 50519)
-- Name: ix_skin_types_skin_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_skin_types_skin_name ON public.skin_types USING btree (skin_name);


--
-- TOC entry 4946 (class 1259 OID 89118)
-- Name: ix_tokens_otp; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_tokens_otp ON public.tokens USING btree (otp);


--
-- TOC entry 4947 (class 1259 OID 89119)
-- Name: ix_tokens_password_reset_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_tokens_password_reset_token ON public.tokens USING btree (password_reset_token);


--
-- TOC entry 4948 (class 1259 OID 89117)
-- Name: ix_tokens_refresh_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_tokens_refresh_token ON public.tokens USING btree (refresh_token);


--
-- TOC entry 4949 (class 1259 OID 89120)
-- Name: ix_tokens_token_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_tokens_token_id ON public.tokens USING btree (token_id);


--
-- TOC entry 4851 (class 1259 OID 50529)
-- Name: ix_types_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_types_type_id ON public.types USING btree (type_id);


--
-- TOC entry 4852 (class 1259 OID 50771)
-- Name: ix_types_type_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_types_type_name ON public.types USING btree (type_name);


--
-- TOC entry 4927 (class 1259 OID 89051)
-- Name: ix_user_activities_action_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_user_activities_action_type ON public.user_activities USING btree (action_type);


--
-- TOC entry 4928 (class 1259 OID 89052)
-- Name: ix_user_activities_activity_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_user_activities_activity_id ON public.user_activities USING btree (activity_id);


--
-- TOC entry 4929 (class 1259 OID 89053)
-- Name: ix_user_activities_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_user_activities_cosmetic_id ON public.user_activities USING btree (cosmetic_id);


--
-- TOC entry 4954 (class 1259 OID 89146)
-- Name: ix_user_cosmetics_product_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_user_cosmetics_product_name ON public.user_cosmetics USING btree (product_name);


--
-- TOC entry 4955 (class 1259 OID 89147)
-- Name: ix_user_cosmetics_user_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_user_cosmetics_user_cosmetic_id ON public.user_cosmetics USING btree (user_cosmetic_id);


--
-- TOC entry 4855 (class 1259 OID 76391)
-- Name: ix_users_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_users_active ON public.users USING btree (active);


--
-- TOC entry 4856 (class 1259 OID 68519)
-- Name: ix_users_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_users_email ON public.users USING btree (email);


--
-- TOC entry 4857 (class 1259 OID 89098)
-- Name: ix_users_sex; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_users_sex ON public.users USING btree (sex);


--
-- TOC entry 4858 (class 1259 OID 50538)
-- Name: ix_users_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_users_user_id ON public.users USING btree (user_id);


--
-- TOC entry 4859 (class 1259 OID 87961)
-- Name: ix_users_username; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_users_username ON public.users USING btree (username);


--
-- TOC entry 4860 (class 1259 OID 84620)
-- Name: ix_users_verified; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_users_verified ON public.users USING btree (verified);


--
-- TOC entry 4940 (class 1259 OID 89092)
-- Name: ix_where_to_buy_cosmetic_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_where_to_buy_cosmetic_id ON public.where_to_buy USING btree (cosmetic_id);


--
-- TOC entry 4941 (class 1259 OID 89093)
-- Name: ix_where_to_buy_link; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX ix_where_to_buy_link ON public.where_to_buy USING btree (link);


--
-- TOC entry 4942 (class 1259 OID 89094)
-- Name: ix_where_to_buy_shop_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_where_to_buy_shop_id ON public.where_to_buy USING btree (shop_id);


--
-- TOC entry 4943 (class 1259 OID 89095)
-- Name: ix_where_to_buy_shop_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_where_to_buy_shop_name ON public.where_to_buy USING btree (shop_name);


--
-- TOC entry 4965 (class 2606 OID 50594)
-- Name: analyse_skin_association analyse_skin_association_analyse_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analyse_skin_association
    ADD CONSTRAINT analyse_skin_association_analyse_id_fkey FOREIGN KEY (analyse_id) REFERENCES public.analyses(analyse_id);


--
-- TOC entry 4966 (class 2606 OID 50599)
-- Name: analyse_skin_association analyse_skin_association_skin_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analyse_skin_association
    ADD CONSTRAINT analyse_skin_association_skin_id_fkey FOREIGN KEY (skin_id) REFERENCES public.skin_types(skin_id);


--
-- TOC entry 4961 (class 2606 OID 89155)
-- Name: analyses analyses_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analyses
    ADD CONSTRAINT analyses_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4972 (class 2606 OID 68461)
-- Name: care care_cosmetic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.care
    ADD CONSTRAINT care_cosmetic_id_fkey FOREIGN KEY (cosmetic_id) REFERENCES public.cosmetics(cosmetic_id);


--
-- TOC entry 4973 (class 2606 OID 89149)
-- Name: care care_user_cosmetic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.care
    ADD CONSTRAINT care_user_cosmetic_id_fkey FOREIGN KEY (user_cosmetic_id) REFERENCES public.user_cosmetics(user_cosmetic_id) ON DELETE CASCADE;


--
-- TOC entry 4974 (class 2606 OID 89160)
-- Name: care care_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.care
    ADD CONSTRAINT care_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4967 (class 2606 OID 89323)
-- Name: cosmetic_skin_association cosmetic_skin_association_cosmetic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetic_skin_association
    ADD CONSTRAINT cosmetic_skin_association_cosmetic_id_fkey FOREIGN KEY (cosmetic_id) REFERENCES public.cosmetics(cosmetic_id) ON DELETE CASCADE;


--
-- TOC entry 4968 (class 2606 OID 50617)
-- Name: cosmetic_skin_association cosmetic_skin_association_skin_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetic_skin_association
    ADD CONSTRAINT cosmetic_skin_association_skin_id_fkey FOREIGN KEY (skin_id) REFERENCES public.skin_types(skin_id);


--
-- TOC entry 4962 (class 2606 OID 50566)
-- Name: cosmetics cosmetics_brand_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetics
    ADD CONSTRAINT cosmetics_brand_id_fkey FOREIGN KEY (brand_id) REFERENCES public.brands(brand_id);


--
-- TOC entry 4963 (class 2606 OID 50571)
-- Name: cosmetics cosmetics_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetics
    ADD CONSTRAINT cosmetics_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(category_id);


--
-- TOC entry 4964 (class 2606 OID 50576)
-- Name: cosmetics cosmetics_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cosmetics
    ADD CONSTRAINT cosmetics_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.types(type_id);


--
-- TOC entry 4975 (class 2606 OID 89170)
-- Name: likes likes_cosmetic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.likes
    ADD CONSTRAINT likes_cosmetic_id_fkey FOREIGN KEY (cosmetic_id) REFERENCES public.cosmetics(cosmetic_id) ON DELETE CASCADE;


--
-- TOC entry 4976 (class 2606 OID 89165)
-- Name: likes likes_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.likes
    ADD CONSTRAINT likes_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4971 (class 2606 OID 89175)
-- Name: progress progress_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.progress
    ADD CONSTRAINT progress_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4969 (class 2606 OID 89180)
-- Name: recommendations recommendations_cosmetic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_cosmetic_id_fkey FOREIGN KEY (cosmetic_id) REFERENCES public.cosmetics(cosmetic_id) ON DELETE CASCADE;


--
-- TOC entry 4970 (class 2606 OID 89185)
-- Name: recommendations recommendations_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4977 (class 2606 OID 89190)
-- Name: reviews reviews_cosmetic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_cosmetic_id_fkey FOREIGN KEY (cosmetic_id) REFERENCES public.cosmetics(cosmetic_id) ON DELETE CASCADE;


--
-- TOC entry 4978 (class 2606 OID 88307)
-- Name: reviews reviews_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- TOC entry 4981 (class 2606 OID 89064)
-- Name: routine_logs routine_logs_care_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.routine_logs
    ADD CONSTRAINT routine_logs_care_id_fkey FOREIGN KEY (care_id) REFERENCES public.care(care_id) ON DELETE CASCADE;


--
-- TOC entry 4982 (class 2606 OID 89195)
-- Name: routine_logs routine_logs_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.routine_logs
    ADD CONSTRAINT routine_logs_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4984 (class 2606 OID 89200)
-- Name: tokens tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tokens
    ADD CONSTRAINT tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4979 (class 2606 OID 89205)
-- Name: user_activities user_activities_cosmetic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT user_activities_cosmetic_id_fkey FOREIGN KEY (cosmetic_id) REFERENCES public.cosmetics(cosmetic_id) ON DELETE CASCADE;


--
-- TOC entry 4980 (class 2606 OID 89210)
-- Name: user_activities user_activities_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_activities
    ADD CONSTRAINT user_activities_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4985 (class 2606 OID 89131)
-- Name: user_cosmetics user_cosmetics_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_cosmetics
    ADD CONSTRAINT user_cosmetics_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(category_id);


--
-- TOC entry 4986 (class 2606 OID 89136)
-- Name: user_cosmetics user_cosmetics_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_cosmetics
    ADD CONSTRAINT user_cosmetics_type_id_fkey FOREIGN KEY (type_id) REFERENCES public.types(type_id);


--
-- TOC entry 4987 (class 2606 OID 89215)
-- Name: user_cosmetics user_cosmetics_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_cosmetics
    ADD CONSTRAINT user_cosmetics_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 4983 (class 2606 OID 89220)
-- Name: where_to_buy where_to_buy_cosmetic_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.where_to_buy
    ADD CONSTRAINT where_to_buy_cosmetic_id_fkey FOREIGN KEY (cosmetic_id) REFERENCES public.cosmetics(cosmetic_id) ON DELETE CASCADE;


-- Completed on 2026-05-11 18:25:25

--
-- PostgreSQL database dump complete
--

