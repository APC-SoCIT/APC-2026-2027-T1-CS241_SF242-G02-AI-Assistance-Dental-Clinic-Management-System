drop index if exists "public"."idx_appointments_active_dentist_slot";

drop index if exists "public"."idx_appointments_active_dentist_time";

CREATE UNIQUE INDEX idx_appointments_active_dentist_slot ON public.appointments USING btree (dentist_id, date, start_time) WHERE ((status)::text = ANY ((ARRAY['scheduled'::character varying, 'booked'::character varying, 'confirmed'::character varying])::text[]));

CREATE UNIQUE INDEX idx_appointments_active_dentist_time ON public.appointments USING btree (dentist_id, appointment_time) WHERE (((status)::text = ANY ((ARRAY['scheduled'::character varying, 'booked'::character varying, 'confirmed'::character varying])::text[])) AND (appointment_time IS NOT NULL));


