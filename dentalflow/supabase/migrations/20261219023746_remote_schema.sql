-- Migration unit 1: schema_changes
-- Transaction mode: transactional
-- Boundary reason: default

SET check_function_bodies = false;

DROP EXTENSION pg_net;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT DELETE, INSERT, SELECT, UPDATE ON TABLES TO anon;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT, USAGE ON SEQUENCES TO anon;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON ROUTINES TO anon;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT DELETE, INSERT, SELECT, UPDATE ON TABLES TO authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT, USAGE ON SEQUENCES TO authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON ROUTINES TO authenticated;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT DELETE, INSERT, SELECT, UPDATE ON TABLES TO service_role;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT, USAGE ON SEQUENCES TO service_role;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON ROUTINES TO service_role;

CREATE SEQUENCE public.appointments_id_seq AS integer;

CREATE SEQUENCE public.audit_log_id_seq AS integer;

CREATE SEQUENCE public.branches_id_seq AS integer;

CREATE SEQUENCE public.deletion_requests_id_seq AS integer;

CREATE SEQUENCE public.dental_chart_id_seq AS integer;

CREATE SEQUENCE public.email_otps_id_seq AS integer;

CREATE SEQUENCE public.mail_log_id_seq AS integer;

CREATE SEQUENCE public.patients_id_seq AS integer;

CREATE SEQUENCE public.reminder_log_id_seq AS integer;

CREATE SEQUENCE public.services_id_seq AS integer;

CREATE SEQUENCE public.treatment_notes_id_seq AS integer;

CREATE SEQUENCE public.users_id_seq AS integer;

CREATE FUNCTION public.rls_auto_enable()
  RETURNS event_trigger
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path TO 'pg_catalog'
  AS $function$
DECLARE
  cmd record;
  tbl name;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        SELECT c.relname INTO tbl FROM pg_catalog.pg_class c WHERE c.oid = cmd.objid;
        EXECUTE format('alter table if exists %I.%I enable row level security', cmd.schema_name, tbl);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$function$;

GRANT ALL ON FUNCTION public.rls_auto_enable() TO anon;

GRANT ALL ON FUNCTION public.rls_auto_enable() TO authenticated;

GRANT ALL ON FUNCTION public.rls_auto_enable() TO service_role;

CREATE TABLE public.appointments (
  id                  integer                     DEFAULT nextval('public.appointments_id_seq'::regclass) NOT NULL,
  reference           character varying(60)       NOT NULL,
  patient_id          integer                     NOT NULL,
  dentist_id          integer                     NOT NULL,
  service_id          integer,
  branch_id           integer                     NOT NULL,
  treatment_note_id   integer,
  appointment_time    timestamp with time zone,
  date                character varying(10)       NOT NULL,
  start_time          character varying(5)        NOT NULL,
  end_time            character varying(5)        NOT NULL,
  reason_for_visit    text,
  status              character varying(20)       DEFAULT 'booked'::character varying NOT NULL,
  slot_key            character varying(100),
  notes               text,
  created_by_user_id  integer,
  cancelled_at        character varying(50),
  reminder_24_sent_at character varying(50),
  reminder_48_sent_at character varying(50),
  risk_score          integer                     DEFAULT 25 NOT NULL,
  risk_level          character varying(20)       DEFAULT 'low'::character varying NOT NULL,
  created_at          timestamp without time zone DEFAULT now() NOT NULL,
  updated_at          timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.appointments_id_seq OWNED BY public.appointments.id;

GRANT ALL ON SEQUENCE public.appointments_id_seq TO anon;

GRANT ALL ON SEQUENCE public.appointments_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.appointments_id_seq TO service_role;

ALTER TABLE public.appointments
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.appointments
  ADD CONSTRAINT appointments_pkey PRIMARY KEY (id);

GRANT ALL ON public.appointments TO anon;

GRANT ALL ON public.appointments TO authenticated;

GRANT ALL ON public.appointments TO service_role;

CREATE UNIQUE INDEX idx_appointments_active_dentist_slot ON public.appointments (dentist_id, date, start_time)
  WHERE status::text = ANY (ARRAY['scheduled'::character varying, 'booked'::character varying, 'confirmed'::character varying]::text[]);

CREATE UNIQUE INDEX "IDX_03e983d51d25e5eeb7ff645258" ON public.appointments (slot_key);

CREATE UNIQUE INDEX "IDX_add06d02b234388a3a1ecbc6f0" ON public.appointments (reference);

CREATE UNIQUE INDEX idx_appointments_active_dentist_time ON public.appointments (dentist_id, appointment_time)
  WHERE (status::text = ANY (ARRAY['scheduled'::character varying, 'booked'::character varying, 'confirmed'::character varying]::text[])) AND appointment_time IS NOT NULL;

CREATE TABLE public.audit_log (
  id           integer                     DEFAULT nextval('public.audit_log_id_seq'::regclass) NOT NULL,
  user_id      integer,
  patient_id   integer,
  action       character varying(100)      NOT NULL,
  target_table character varying(100),
  target_id    integer,
  ip_address   character varying(64),
  detail       text,
  created_at   timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.audit_log_id_seq OWNED BY public.audit_log.id;

GRANT ALL ON SEQUENCE public.audit_log_id_seq TO anon;

GRANT ALL ON SEQUENCE public.audit_log_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.audit_log_id_seq TO service_role;

ALTER TABLE public.audit_log
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.audit_log
  ADD CONSTRAINT audit_log_pkey PRIMARY KEY (id);

GRANT ALL ON public.audit_log TO anon;

GRANT ALL ON public.audit_log TO authenticated;

GRANT ALL ON public.audit_log TO service_role;

CREATE TABLE public.branches (
  id             integer                     DEFAULT nextval('public.branches_id_seq'::regclass) NOT NULL,
  branch_name    character varying(150)      NOT NULL,
  address        text                        NOT NULL,
  contact_number character varying(50)       NOT NULL,
  user_id        integer,
  created_at     timestamp without time zone DEFAULT now() NOT NULL,
  updated_at     timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.branches_id_seq OWNED BY public.branches.id;

GRANT ALL ON SEQUENCE public.branches_id_seq TO anon;

GRANT ALL ON SEQUENCE public.branches_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.branches_id_seq TO service_role;

ALTER TABLE public.branches
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.branches
  ADD CONSTRAINT branches_pkey PRIMARY KEY (id);

ALTER TABLE public.appointments
  ADD CONSTRAINT "FK_fc5d925c8972ba27457e23e7c09" FOREIGN KEY (branch_id) REFERENCES public.branches(id) ON DELETE RESTRICT;

GRANT ALL ON public.branches TO anon;

GRANT ALL ON public.branches TO authenticated;

GRANT ALL ON public.branches TO service_role;

CREATE TABLE public.deletion_requests (
  id                       integer                     DEFAULT nextval('public.deletion_requests_id_seq'::regclass) NOT NULL,
  patient_id               integer                     NOT NULL,
  reason                   text                        NOT NULL,
  additional_requests      text,
  scope                    character varying(30)       DEFAULT 'profile_only'::character varying NOT NULL,
  include_clinical_records boolean                     DEFAULT false NOT NULL,
  status                   character varying(30)       DEFAULT 'awaiting_otp'::character varying NOT NULL,
  clinical_decision        character varying(20),
  reviewed_by              integer,
  affidavit_file_key       character varying(255),
  affidavit_name           character varying(255),
  affidavit_mime           character varying(100),
  affidavit_uploaded_at    character varying(50),
  otp_hash                 character varying(255),
  otp_expires_at           character varying(50),
  otp_sent_at              character varying(50),
  otp_attempts             integer                     DEFAULT 0 NOT NULL,
  verified_at              character varying(50),
  hold_until               character varying(50),
  completed_at             character varying(50),
  outcome                  text,
  created_at               timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.deletion_requests_id_seq OWNED BY public.deletion_requests.id;

GRANT ALL ON SEQUENCE public.deletion_requests_id_seq TO anon;

GRANT ALL ON SEQUENCE public.deletion_requests_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.deletion_requests_id_seq TO service_role;

ALTER TABLE public.deletion_requests
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.deletion_requests
  ADD CONSTRAINT deletion_requests_pkey PRIMARY KEY (id);

GRANT ALL ON public.deletion_requests TO anon;

GRANT ALL ON public.deletion_requests TO authenticated;

GRANT ALL ON public.deletion_requests TO service_role;

CREATE TABLE public.dental_chart (
  id           integer                     DEFAULT nextval('public.dental_chart_id_seq'::regclass) NOT NULL,
  patient_id   integer                     NOT NULL,
  user_id      integer,
  tooth_number integer                     NOT NULL,
  condition    character varying(100)      NOT NULL,
  notes        text,
  updated_by   integer,
  updated_at   timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.dental_chart_id_seq OWNED BY public.dental_chart.id;

GRANT ALL ON SEQUENCE public.dental_chart_id_seq TO anon;

GRANT ALL ON SEQUENCE public.dental_chart_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.dental_chart_id_seq TO service_role;

ALTER TABLE public.dental_chart
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.dental_chart
  ADD CONSTRAINT dental_chart_pkey PRIMARY KEY (id);

GRANT ALL ON public.dental_chart TO anon;

GRANT ALL ON public.dental_chart TO authenticated;

GRANT ALL ON public.dental_chart TO service_role;

CREATE UNIQUE INDEX idx_dental_chart_patient_tooth ON public.dental_chart (patient_id, tooth_number);

CREATE TABLE public.email_otps (
  id           integer                     DEFAULT nextval('public.email_otps_id_seq'::regclass) NOT NULL,
  user_id      integer                     NOT NULL,
  email        character varying(255)      NOT NULL,
  purpose      character varying(30)       NOT NULL,
  code_hash    character varying(255)      NOT NULL,
  expires_at   character varying(50)       NOT NULL,
  attempts     integer                     DEFAULT 0 NOT NULL,
  used         boolean                     DEFAULT false NOT NULL,
  last_sent_at character varying(50)       NOT NULL,
  created_at   timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.email_otps_id_seq OWNED BY public.email_otps.id;

GRANT ALL ON SEQUENCE public.email_otps_id_seq TO anon;

GRANT ALL ON SEQUENCE public.email_otps_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.email_otps_id_seq TO service_role;

ALTER TABLE public.email_otps
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.email_otps
  ADD CONSTRAINT email_otps_pkey PRIMARY KEY (id);

GRANT ALL ON public.email_otps TO anon;

GRANT ALL ON public.email_otps TO authenticated;

GRANT ALL ON public.email_otps TO service_role;

CREATE TABLE public.mail_log (
  id              integer                     DEFAULT nextval('public.mail_log_id_seq'::regclass) NOT NULL,
  template_type   character varying(30)       NOT NULL,
  appointment_id  integer,
  patient_id      integer,
  recipient_email character varying(255),
  subject         text                        NOT NULL,
  status          character varying(20)       NOT NULL,
  error_message   text,
  sent_at         timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.mail_log_id_seq OWNED BY public.mail_log.id;

GRANT ALL ON SEQUENCE public.mail_log_id_seq TO anon;

GRANT ALL ON SEQUENCE public.mail_log_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.mail_log_id_seq TO service_role;

ALTER TABLE public.mail_log
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.mail_log
  ADD CONSTRAINT "FK_b11919e4c90c5ae86cfb04c39f2" FOREIGN KEY (appointment_id) REFERENCES public.appointments(id) ON DELETE SET NULL;

ALTER TABLE public.mail_log
  ADD CONSTRAINT mail_log_pkey PRIMARY KEY (id);

GRANT ALL ON public.mail_log TO anon;

GRANT ALL ON public.mail_log TO authenticated;

GRANT ALL ON public.mail_log TO service_role;

CREATE TABLE public.patients (
  id                       integer                     DEFAULT nextval('public.patients_id_seq'::regclass) NOT NULL,
  patient_no               character varying(30)       NOT NULL,
  user_id                  integer,
  branch_id                integer,
  first_name               character varying(100)      NOT NULL,
  middle_name              character varying(100),
  last_name                character varying(100)      NOT NULL,
  sex                      character varying(20),
  birthday                 character varying(10),
  address                  text,
  email                    character varying(255),
  phone                    character varying(50),
  blood_type               character varying(10),
  allergies                text,
  emergency_contact_name   character varying(150),
  emergency_contact_number character varying(50),
  medical_history          text,
  dental_history           text,
  religion                 character varying(100),
  nationality              character varying(100),
  occupation               character varying(100),
  nickname                 character varying(100),
  dental_insurance         character varying(150),
  insurance_effective_date character varying(20),
  home_phone               character varying(50),
  office_phone             character varying(50),
  fax_no                   character varying(50),
  guardian_name            character varying(150),
  guardian_occupation      character varying(100),
  referred_by              character varying(150),
  consult_reason           text,
  previous_dentist         character varying(150),
  last_dental_visit        character varying(30),
  dental_chart             text,
  medical                  text,
  pda_dental_exam          text,
  pda_consent_record       text,
  terms_accepted_at        character varying(50),
  policy_version           character varying(30),
  late_cancellations_count integer                     DEFAULT 0 NOT NULL,
  no_show_risk_score       integer                     DEFAULT 25 NOT NULL,
  is_incomplete            boolean                     DEFAULT false NOT NULL,
  created_at               timestamp without time zone DEFAULT now() NOT NULL,
  updated_at               timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.patients_id_seq OWNED BY public.patients.id;

GRANT ALL ON SEQUENCE public.patients_id_seq TO anon;

GRANT ALL ON SEQUENCE public.patients_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.patients_id_seq TO service_role;

ALTER TABLE public.patients
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.patients
  ADD CONSTRAINT "FK_c4fc1b1cd80e7c55d359dd78137" FOREIGN KEY (branch_id) REFERENCES public.branches(id) ON DELETE SET NULL;

ALTER TABLE public.patients
  ADD CONSTRAINT patients_pkey PRIMARY KEY (id);

ALTER TABLE public.appointments
  ADD CONSTRAINT "FK_3330f054416745deaa2cc130700" FOREIGN KEY (patient_id) REFERENCES public.patients(id) ON DELETE CASCADE;

ALTER TABLE public.audit_log
  ADD CONSTRAINT "FK_3920c89d39f4ef97028f94f2a28" FOREIGN KEY (patient_id) REFERENCES public.patients(id) ON DELETE SET NULL;

ALTER TABLE public.deletion_requests
  ADD CONSTRAINT "FK_f0bfff810aab1bf68460dd6fcdd" FOREIGN KEY (patient_id) REFERENCES public.patients(id) ON DELETE CASCADE;

ALTER TABLE public.dental_chart
  ADD CONSTRAINT "FK_3e65df5ccd7f6de2279b38b60a9" FOREIGN KEY (patient_id) REFERENCES public.patients(id) ON DELETE CASCADE;

ALTER TABLE public.mail_log
  ADD CONSTRAINT "FK_7ab8698f1539b3d9dc9584ed3b6" FOREIGN KEY (patient_id) REFERENCES public.patients(id) ON DELETE SET NULL;

GRANT ALL ON public.patients TO anon;

GRANT ALL ON public.patients TO authenticated;

GRANT ALL ON public.patients TO service_role;

CREATE UNIQUE INDEX "IDX_3cd4c31fa026e5d1ea5184c991" ON public.patients (patient_no);

CREATE TABLE public.reminder_log (
  id                    integer                     DEFAULT nextval('public.reminder_log_id_seq'::regclass) NOT NULL,
  appointment_id        integer                     NOT NULL,
  communication_channel character varying(20)       DEFAULT 'email'::character varying NOT NULL,
  reminder_type         character varying(20)       NOT NULL,
  status                character varying(20)       NOT NULL,
  patient_response      character varying(100),
  sent_at               timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.reminder_log_id_seq OWNED BY public.reminder_log.id;

GRANT ALL ON SEQUENCE public.reminder_log_id_seq TO anon;

GRANT ALL ON SEQUENCE public.reminder_log_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.reminder_log_id_seq TO service_role;

ALTER TABLE public.reminder_log
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.reminder_log
  ADD CONSTRAINT "FK_d63202371a7f746c7907f40d4d4" FOREIGN KEY (appointment_id) REFERENCES public.appointments(id) ON DELETE CASCADE;

ALTER TABLE public.reminder_log
  ADD CONSTRAINT reminder_log_pkey PRIMARY KEY (id);

GRANT ALL ON public.reminder_log TO anon;

GRANT ALL ON public.reminder_log TO authenticated;

GRANT ALL ON public.reminder_log TO service_role;

CREATE TABLE public.services (
  id           integer                DEFAULT nextval('public.services_id_seq'::regclass) NOT NULL,
  name         character varying(150) NOT NULL,
  duration_min integer                DEFAULT 60 NOT NULL
);

ALTER SEQUENCE public.services_id_seq OWNED BY public.services.id;

GRANT ALL ON SEQUENCE public.services_id_seq TO anon;

GRANT ALL ON SEQUENCE public.services_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.services_id_seq TO service_role;

ALTER TABLE public.services
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.services
  ADD CONSTRAINT services_pkey PRIMARY KEY (id);

ALTER TABLE public.appointments
  ADD CONSTRAINT "FK_2a2088e8eaa8f28d8de2bdbb857" FOREIGN KEY (service_id) REFERENCES public.services(id) ON DELETE SET NULL;

GRANT ALL ON public.services TO anon;

GRANT ALL ON public.services TO authenticated;

GRANT ALL ON public.services TO service_role;

CREATE TABLE public.treatment_notes (
  id                  integer                     DEFAULT nextval('public.treatment_notes_id_seq'::regclass) NOT NULL,
  patient_id          integer                     NOT NULL,
  dentist_id          integer                     NOT NULL,
  appointment_id      integer,
  diagnosis           text                        NOT NULL,
  procedure_performed text                        NOT NULL,
  materials_used      text,
  next_steps          text,
  recorded_at         timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.treatment_notes_id_seq OWNED BY public.treatment_notes.id;

GRANT ALL ON SEQUENCE public.treatment_notes_id_seq TO anon;

GRANT ALL ON SEQUENCE public.treatment_notes_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.treatment_notes_id_seq TO service_role;

ALTER TABLE public.treatment_notes
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.treatment_notes
  ADD CONSTRAINT "FK_9ea735912f1b3b6f52c0b809fce" FOREIGN KEY (appointment_id) REFERENCES public.appointments(id) ON DELETE SET NULL;

ALTER TABLE public.treatment_notes
  ADD CONSTRAINT "FK_fbaa3bc891e64c3922dcb3e28d6" FOREIGN KEY (patient_id) REFERENCES public.patients(id) ON DELETE CASCADE;

ALTER TABLE public.treatment_notes
  ADD CONSTRAINT treatment_notes_pkey PRIMARY KEY (id);

GRANT ALL ON public.treatment_notes TO anon;

GRANT ALL ON public.treatment_notes TO authenticated;

GRANT ALL ON public.treatment_notes TO service_role;

CREATE TABLE public.users (
  id              integer                     DEFAULT nextval('public.users_id_seq'::regclass) NOT NULL,
  email           character varying(255)      NOT NULL,
  hashed_password text                        NOT NULL,
  user_type       character varying(20)       NOT NULL,
  first_name      character varying(100)      NOT NULL,
  middle_name     character varying(100),
  last_name       character varying(100)      NOT NULL,
  contact_number  character varying(50),
  address         text,
  date_of_birth   character varying(10),
  sex             character varying(20),
  status          character varying(30)       DEFAULT 'active'::character varying NOT NULL,
  branch_id       integer,
  email_verified  boolean                     DEFAULT true NOT NULL,
  created_at      timestamp without time zone DEFAULT now() NOT NULL,
  updated_at      timestamp without time zone DEFAULT now() NOT NULL
);

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;

GRANT ALL ON SEQUENCE public.users_id_seq TO anon;

GRANT ALL ON SEQUENCE public.users_id_seq TO authenticated;

GRANT ALL ON SEQUENCE public.users_id_seq TO service_role;

ALTER TABLE public.users
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.users
  ADD CONSTRAINT users_pkey PRIMARY KEY (id);

ALTER TABLE public.appointments
  ADD CONSTRAINT "FK_5984a4b9cb184b0554eac12e963" FOREIGN KEY (dentist_id) REFERENCES public.users(id) ON DELETE RESTRICT;

ALTER TABLE public.appointments
  ADD CONSTRAINT "FK_5ff2184d4fbd56255f5b3b62b78" FOREIGN KEY (created_by_user_id) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.audit_log
  ADD CONSTRAINT "FK_cb11bd5b662431ea0ac455a27d7" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.branches
  ADD CONSTRAINT "FK_1359c25adc8fa78046837f7ad60" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.deletion_requests
  ADD CONSTRAINT "FK_4c99780cccee29e61ddab1c2584" FOREIGN KEY (reviewed_by) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.dental_chart
  ADD CONSTRAINT "FK_2e4a15349e4ae25432069faba35" FOREIGN KEY (updated_by) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.dental_chart
  ADD CONSTRAINT "FK_89f5456e21ff128ea780588bb5f" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.email_otps
  ADD CONSTRAINT "FK_8098c9c651d910c236c63826fe0" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE public.patients
  ADD CONSTRAINT "FK_7fe1518dc780fd777669b5cb7a0" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE public.treatment_notes
  ADD CONSTRAINT "FK_a21c39d9910f93e72fd9061dca7" FOREIGN KEY (dentist_id) REFERENCES public.users(id) ON DELETE RESTRICT;

GRANT ALL ON public.users TO anon;

GRANT ALL ON public.users TO authenticated;

GRANT ALL ON public.users TO service_role;

CREATE UNIQUE INDEX "IDX_97672ac88f789774dd47f7c8be" ON public.users (email);

CREATE EVENT TRIGGER ensure_rls
  ON ddl_command_end
  WHEN TAG IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
  EXECUTE FUNCTION public.rls_auto_enable();
