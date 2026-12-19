--
-- PostgreSQL database dump
--

\restrict 4fRRam0iM8bdt5LVIIQ1ckFyLEd4MvmkihEQ47B1cvhwHHgT39k4RWJgrn7FByP

-- Dumped from database version 17.12
-- Dumped by pg_dump version 18.7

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
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users VALUES (1, 'dentist@dentalflow.test', '$2a$10$O0zcLRUr5LOGJ1uSM5An2.o5Zqq4g4b/5epfggr11sm5Dc7QZi2Vm', 'dentist', 'Elena', NULL, 'Villanueva', '0917-100-0001', NULL, NULL, NULL, 'active', 1, true, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.users VALUES (2, 'secretary1@dentalflow.test', '$2a$10$eUdYK9cpKVtU1JFCmL5BreIK0bEMZb43lvClfdEVWdMS7UshjA4aC', 'secretary', 'Maria', NULL, 'Santos', '0917-100-0002', NULL, NULL, NULL, 'active', 1, true, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.users VALUES (3, 'secretary2@dentalflow.test', '$2a$10$o5MKr4OgG6P1hOM8feIVk.UC612XVSK5oPddoWFcRq1.yTO.hzZV6', 'secretary', 'Liza', NULL, 'Reyes', '0917-100-0003', NULL, NULL, NULL, 'active', 2, true, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.users VALUES (4, 'rafael.mendoza@dentalflow.test', '$2a$10$j6zggBNQbuqtyVqkaMMRdO/6s9.o76XQ1OiRejCgH6uxk9V3qghO2', 'patient', 'Rafael', NULL, 'Mendoza', '0917-201-0001', NULL, NULL, NULL, 'active', NULL, true, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.users VALUES (5, 'camille.bautista@dentalflow.test', '$2a$10$w3yHjEdh4ITE5Mx.JNBz4O8Pkhr7NonyhqHBVTEbuUV4Iru0shbYq', 'patient', 'Camille', NULL, 'Bautista', '0917-201-0002', NULL, NULL, NULL, 'active', NULL, true, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.users VALUES (6, 'paolo.aquino@dentalflow.test', '$2a$10$W4bvsUJwbu4b5NgqRXrqGOhQ32qvs.J/jwrSqdOivhyUUNExXi2OC', 'patient', 'Paolo', NULL, 'Aquino', '0918-201-0003', NULL, NULL, NULL, 'active', NULL, true, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.users VALUES (7, 'carlo.navarro@dentalflow.test', '$2a$10$UwBHq2KgsEH2SJ0OohdTtu59nBYzc4mLckXIODbxdcquTWeJouOL.', 'patient', 'Carlo', NULL, 'Navarro', '0919-201-0004', NULL, NULL, NULL, 'active', NULL, true, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');


--
-- Data for Name: branches; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.branches VALUES (1, 'Branch 1 - Main Clinic', 'Main St., Dasmariñas, Cavite', '0917-000-0001', 1, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.branches VALUES (2, 'Branch 2 - Satellite Clinic', 'Second Ave., Imus, Cavite', '0917-000-0002', 1, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');


--
-- Data for Name: patients; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.patients VALUES (1, 'P-100001', 4, 1, 'Rafael', 'Cruz', 'Mendoza', 'Male', '1990-04-15', 'Salitran II, Dasmariñas, Cavite', 'rafael.mendoza@dentalflow.test', '0917-201-0001', 'O+', 'None', NULL, NULL, 'None', 'Semi-annual prophylaxis since 2023', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '{"16":"Co","26":"✓"}', NULL, NULL, NULL, '2026-12-03T07:16:40.767Z', '2026-11-25', 0, 11, false, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.patients VALUES (2, 'P-100002', 5, 1, 'Camille', NULL, 'Bautista', 'Female', '1997-08-22', 'Zone IV, Dasmariñas, Cavite', 'camille.bautista@dentalflow.test', '0917-201-0002', 'A+', 'Penicillin', NULL, NULL, 'Asthma (mild)', 'First visit to DentaFlow', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '{"11":"D"}', NULL, NULL, NULL, '2026-12-03T07:16:42.117Z', '2026-11-25', 0, 25, false, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.patients VALUES (3, 'P-100003', 6, 2, 'Paolo', NULL, 'Aquino', 'Male', '1986-11-05', 'Bayan Luma, Imus, Cavite', 'paolo.aquino@dentalflow.test', '0918-201-0003', 'B+', 'None', NULL, NULL, 'Hypertension (controlled)', 'Composite restoration 2024', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '{"36":"D","46":"JC"}', NULL, NULL, NULL, '2026-12-03T07:16:43.133Z', '2026-11-25', 0, 33, false, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.patients VALUES (4, 'P-100004', 7, 1, 'Carlo', NULL, 'Navarro', 'Male', '1993-02-19', 'Paliparan III, Dasmariñas, Cavite', 'carlo.navarro@dentalflow.test', '0919-201-0004', 'AB+', 'Latex', NULL, NULL, 'None', 'Irregular attendance; orthodontic follow-up', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '{"18":"XO","47":"D"}', NULL, NULL, NULL, '2026-12-03T07:16:44.472Z', '2026-11-25', 1, 50, false, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.patients VALUES (5, 'P-100005', NULL, 2, 'Teresa', NULL, 'Dizon', 'Female', '1978-06-30', NULL, NULL, NULL, 'O-', 'Aspirin', NULL, NULL, 'Type 2 Diabetes', 'Tooth extraction 2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '{"24":"M"}', NULL, NULL, NULL, '2026-12-03T07:16:45.437Z', '2026-11-25', 0, 25, true, '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');


--
-- Data for Name: services; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.services VALUES (1, 'Dental Consultation', 60);
INSERT INTO public.services VALUES (2, 'Oral Prophylaxis (Cleaning)', 60);
INSERT INTO public.services VALUES (3, 'Tooth Extraction', 60);
INSERT INTO public.services VALUES (4, 'Dental Filling', 60);
INSERT INTO public.services VALUES (5, 'Braces Adjustment', 60);


--
-- Data for Name: appointments; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.appointments VALUES (1, 'APT-SEED-001', 1, 1, 2, 1, NULL, '2026-10-14 01:00:00+00', '2026-10-14', '09:00', '10:00', NULL, 'completed', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (2, 'APT-SEED-002', 1, 1, 1, 1, NULL, '2026-10-29 01:00:00+00', '2026-10-29', '09:00', '10:00', NULL, 'completed', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (3, 'APT-SEED-003', 1, 1, 4, 1, NULL, '2026-11-13 01:00:00+00', '2026-11-13', '09:00', '10:00', NULL, 'completed', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (4, 'APT-SEED-004', 1, 1, 2, 1, NULL, '2026-11-23 01:00:00+00', '2026-11-23', '09:00', '10:00', NULL, 'completed', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (5, 'APT-SEED-005', 1, 1, 1, 1, NULL, '2026-11-30 01:00:00+00', '2026-11-30', '09:00', '10:00', NULL, 'completed', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (6, 'APT-SEED-006', 3, 1, 1, 2, NULL, '2026-11-13 02:00:00+00', '2026-11-13', '10:00', '11:00', NULL, 'completed', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (7, 'APT-SEED-007', 3, 1, 4, 2, NULL, '2026-11-30 02:00:00+00', '2026-11-30', '10:00', '11:00', NULL, 'no_show', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (8, 'APT-SEED-008', 4, 1, 5, 1, NULL, '2026-11-13 03:00:00+00', '2026-11-13', '11:00', '12:00', NULL, 'no_show', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (9, 'APT-SEED-009', 4, 1, 5, 1, NULL, '2026-11-23 03:00:00+00', '2026-11-23', '11:00', '12:00', NULL, 'no_show', NULL, NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (10, 'APT-SEED-010', 4, 1, 5, 1, NULL, '2026-11-30 03:00:00+00', '2026-11-30', '11:00', '12:00', NULL, 'cancelled', NULL, NULL, 1, '2026-11-29T23:00:00.000Z', NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (11, 'APT-SEED-011', 1, 1, 2, 1, NULL, '2026-12-04 01:00:00+00', '2026-12-04', '09:00', '10:00', NULL, 'confirmed', '1|2026-12-04|09:00', NULL, 1, NULL, NULL, NULL, 11, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (15, 'APT-SEED-015', 5, 1, 3, 2, NULL, '2026-12-05 07:00:00+00', '2026-12-05', '15:00', '16:00', NULL, 'booked', '1|2026-12-05|15:00', NULL, 1, NULL, NULL, NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (12, 'APT-SEED-012', 2, 1, 1, 1, NULL, '2026-12-04 02:00:00+00', '2026-12-04', '10:00', '11:00', NULL, 'booked', '1|2026-12-04|10:00', NULL, 1, NULL, '2026-12-03T13:43:19.880Z', NULL, 25, 'low', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (14, 'APT-SEED-014', 3, 1, 4, 2, NULL, '2026-12-04 06:00:00+00', '2026-12-04', '14:00', '15:00', NULL, 'booked', '1|2026-12-04|14:00', NULL, 1, NULL, '2026-12-03T13:43:19.880Z', NULL, 33, 'medium', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');
INSERT INTO public.appointments VALUES (13, 'APT-SEED-013', 4, 1, 5, 1, NULL, '2026-12-05 03:00:00+00', '2026-12-05', '11:00', '12:00', NULL, 'booked', '1|2026-12-05|11:00', NULL, 1, NULL, NULL, '2026-12-03T13:43:19.880Z', 50, 'high', '2026-12-03 14:12:54.056119', '2026-12-03 14:12:54.056119');


--
-- Data for Name: audit_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.audit_log VALUES (1, 4, NULL, 'auth_login', 'users', 4, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (2, 2, NULL, 'auth_login', 'users', 2, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (3, 1, NULL, 'auth_login', 'users', 1, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (4, 1, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (5, 3, NULL, 'auth_login', 'users', 3, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (6, 3, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (7, 3, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (8, 3, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (9, 3, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (10, 3, NULL, 'ai_chatbot_query', 'ai_assistant', NULL, NULL, 'feature=ai_chat', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (11, 3, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (12, 3, 3, 'patient_record_read', 'patients', 3, '::1', 'GET /patients/3', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (13, 3, 3, 'patient_record_read', 'patients', 3, '::1', 'GET /patients/3', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (14, 3, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (15, 3, 3, 'patient_record_read', 'patients', 3, '::1', 'GET /patients/3', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (16, 3, 3, 'patient_record_read', 'patients', 3, '::1', 'GET /patients/3', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (17, 3, 3, 'patient_record_pdf_export', 'patients', 3, '::1', 'GET /patients/3/pdf', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (18, 3, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (19, 3, NULL, 'patient_search', 'patients', NULL, '::1', 'Staff searched patient records', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (20, 4, NULL, 'auth_login', 'users', 4, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (21, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (22, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (23, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (24, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (25, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (26, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (27, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (28, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (29, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (30, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (31, 1, NULL, 'auth_login', 'users', 1, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (32, 4, NULL, 'auth_login', 'users', 4, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (33, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (34, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (35, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (36, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (37, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (38, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (39, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (40, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (41, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (42, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (43, 2, NULL, 'auth_login', 'users', 2, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (44, 4, NULL, 'auth_login', 'users', 4, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (45, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (46, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (47, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (48, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (49, 2, NULL, 'auth_login', 'users', 2, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (50, 4, NULL, 'auth_login', 'users', 4, '::1', 'User login', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (51, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (52, 4, 1, 'patient_self_read', 'patients', 1, '::1', 'GET /patients/me', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (53, NULL, NULL, 'auth_register', 'users', NULL, '::1', 'Patient registration', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (54, NULL, NULL, 'auth_register', 'users', NULL, '::1', 'Patient registration', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (55, NULL, NULL, 'auth_register', 'users', NULL, '::1', 'Patient registration', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (56, NULL, NULL, 'auth_register', 'users', NULL, '::1', 'Patient registration', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (57, NULL, NULL, 'auth_register', 'users', NULL, '::1', 'Patient registration', '2026-12-03 14:12:54.056119');
INSERT INTO public.audit_log VALUES (58, NULL, NULL, 'auth_register', 'users', NULL, '::1', 'Patient registration', '2026-12-03 14:26:55.781287');
INSERT INTO public.audit_log VALUES (59, NULL, NULL, 'auth_verify_registration', 'users', NULL, '::1', 'Email verification completed', '2026-12-03 14:27:17.86753');
INSERT INTO public.audit_log VALUES (60, NULL, NULL, 'auth_register', 'users', NULL, '::1', 'Patient registration', '2026-12-03 14:28:18.790536');
INSERT INTO public.audit_log VALUES (61, NULL, NULL, 'auth_verify_registration', 'users', NULL, '::1', 'Email verification completed', '2026-12-03 14:29:48.857853');
INSERT INTO public.audit_log VALUES (62, NULL, NULL, 'auth_login', 'users', 14, '::1', 'User login', '2026-12-03 14:29:52.184624');
INSERT INTO public.audit_log VALUES (63, NULL, NULL, 'auth_register', 'users', NULL, '::1', 'Patient registration', '2026-12-03 14:32:31.515388');
INSERT INTO public.audit_log VALUES (64, NULL, NULL, 'auth_verify_registration', 'users', NULL, '::1', 'Email verification completed', '2026-12-03 14:40:45.174095');


--
-- Data for Name: deletion_requests; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: dental_chart; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.dental_chart VALUES (1, 1, 4, 16, 'Co', NULL, 1, '2026-12-03 14:12:54.056119');
INSERT INTO public.dental_chart VALUES (2, 1, 4, 26, '✓', NULL, 1, '2026-12-03 14:12:54.056119');
INSERT INTO public.dental_chart VALUES (3, 2, 5, 11, 'D', NULL, 1, '2026-12-03 14:12:54.056119');
INSERT INTO public.dental_chart VALUES (4, 3, 6, 36, 'D', NULL, 1, '2026-12-03 14:12:54.056119');
INSERT INTO public.dental_chart VALUES (5, 3, 6, 46, 'JC', NULL, 1, '2026-12-03 14:12:54.056119');
INSERT INTO public.dental_chart VALUES (6, 4, 7, 18, 'XO', NULL, 1, '2026-12-03 14:12:54.056119');
INSERT INTO public.dental_chart VALUES (7, 4, 7, 47, 'D', NULL, 1, '2026-12-03 14:12:54.056119');
INSERT INTO public.dental_chart VALUES (8, 5, NULL, 24, 'M', NULL, 1, '2026-12-03 14:12:54.056119');


--
-- Data for Name: email_otps; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- Data for Name: mail_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.mail_log VALUES (1, 'reminder24', 12, 2, 'camille.bautista@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-012)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials 41be03b00d2f7-cde6d02ba46sm22478772a12.21 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (2, 'reminder24', 14, 3, 'paolo.aquino@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-014)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d9443c01a7336-2f16bc3c6dcsm38556585ad.20 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (3, 'reminder48', 13, 4, 'carlo.navarro@dentalflow.test', 'Reminder: your dental appointment on 2026-12-05 (APT-SEED-013)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d9443c01a7336-2f0b5647b94sm164854955ad.14 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (4, 'reminder24', 12, 2, 'camille.bautista@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-012)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials 98e67ed59e1d1-3b5d0e49285sm980523a91.11 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (5, 'reminder24', 14, 3, 'paolo.aquino@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-014)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d9443c01a7336-2f03ee84425sm218155625ad.6 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (6, 'reminder48', 13, 4, 'carlo.navarro@dentalflow.test', 'Reminder: your dental appointment on 2026-12-05 (APT-SEED-013)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials 41be03b00d2f7-cde6cea7c38sm23574629a12.2 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (7, 'reminder24', 12, 2, 'camille.bautista@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-012)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d2e1a72fcca58-8c908a56acfsm22809989b3a.23 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (8, 'reminder24', 14, 3, 'paolo.aquino@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-014)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d9443c01a7336-2f03f120016sm221070595ad.58 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (9, 'reminder48', 13, 4, 'carlo.navarro@dentalflow.test', 'Reminder: your dental appointment on 2026-12-05 (APT-SEED-013)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials 98e67ed59e1d1-3b50234fb25sm18896729a91.2 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (10, 'otp', NULL, NULL, 'jtcatipon@student.apc.edu.ph', 'Verify Your DentaFlow Account', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d9443c01a7336-2f16e685d36sm40432395ad.48 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (11, 'reminder24', 12, 2, 'camille.bautista@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-012)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials 98e67ed59e1d1-3b5c79a37b1sm4452730a91.16 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (12, 'reminder24', 14, 3, 'paolo.aquino@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-014)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials 98e67ed59e1d1-3b5c798cf6bsm4444807a91.13 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (13, 'reminder48', 13, 4, 'carlo.navarro@dentalflow.test', 'Reminder: your dental appointment on 2026-12-05 (APT-SEED-013)', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d9443c01a7336-2f13aa98101sm83780555ad.28 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (14, 'otp', NULL, NULL, 'jtcatipon@student.apc.edu.ph', 'Verify Your DentaFlow Account', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d2e1a72fcca58-8c872e457d1sm23266601b3a.30 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (15, 'otp', NULL, NULL, 'coolweqwqwe@gmail.com', 'Verify Your DentaFlow Account', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials 98e67ed59e1d1-3b5c7d65b94sm4409190a91.12 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (16, 'otp', NULL, NULL, 'pjlabacoreyes@gmail.com', 'Verify Your DentaFlow Account', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials 98e67ed59e1d1-3b5c7d9893asm4321840a91.16 - gsmtp', '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (17, 'reminder24', 12, 2, 'camille.bautista@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-012)', 'sent', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (18, 'reminder24', 14, 3, 'paolo.aquino@dentalflow.test', 'Reminder: your dental appointment on 2026-12-04 (APT-SEED-014)', 'sent', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (19, 'reminder48', 13, 4, 'carlo.navarro@dentalflow.test', 'Reminder: your dental appointment on 2026-12-05 (APT-SEED-013)', 'sent', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (20, 'otp', NULL, NULL, 'coolweqwqwq@gmail.com', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (21, 'otp', NULL, NULL, 'ghostiesheesh@gmail.com', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.mail_log VALUES (22, 'otp', NULL, NULL, 'pjlabacoreyes@gmail.com', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:26:55.52654');
INSERT INTO public.mail_log VALUES (23, 'otp', NULL, NULL, 'plreyes@student.apc.edu.ph', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:28:18.552114');
INSERT INTO public.mail_log VALUES (24, 'otp', NULL, NULL, 'plreyes@student.apc.edu.ph', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:29:28.190486');
INSERT INTO public.mail_log VALUES (25, 'otp', NULL, NULL, 'ghostiesheesh@gmail.com', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:32:31.271377');
INSERT INTO public.mail_log VALUES (26, 'otp', NULL, NULL, 'ghostiesheesh@gmail.com', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:33:37.406881');
INSERT INTO public.mail_log VALUES (27, 'otp', NULL, NULL, 'ghostiesheesh@gmail.com', 'Verify Your DentaFlow Account', 'failed', 'Invalid login: 535-5.7.8 Username and Password not accepted. For more information, go to
535 5.7.8  https://support.google.com/mail/?p=BadCredentials d2e1a72fcca58-8c87285c89dsm23555052b3a.13 - gsmtp', '2026-12-03 14:35:54.156772');
INSERT INTO public.mail_log VALUES (28, 'otp', NULL, NULL, 'ghostiesheesh@gmail.com', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:37:33.729753');
INSERT INTO public.mail_log VALUES (29, 'otp', NULL, NULL, 'ghostiesheesh@gmail.com', 'Verify Your DentaFlow Account', 'sent', NULL, '2026-12-03 14:39:06.09977');


--
-- Data for Name: reminder_log; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.reminder_log VALUES (1, 12, 'email', '24h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (2, 14, 'email', '24h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (3, 13, 'email', '48h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (4, 12, 'email', '24h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (5, 14, 'email', '24h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (6, 13, 'email', '48h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (7, 12, 'email', '24h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (8, 14, 'email', '24h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (9, 13, 'email', '48h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (10, 12, 'email', '24h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (11, 14, 'email', '24h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (12, 13, 'email', '48h', 'failed', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (13, 12, 'email', '24h', 'sent', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (14, 14, 'email', '24h', 'sent', NULL, '2026-12-03 14:12:54.056119');
INSERT INTO public.reminder_log VALUES (15, 13, 'email', '48h', 'sent', NULL, '2026-12-03 14:12:54.056119');


--
-- Data for Name: treatment_notes; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.treatment_notes VALUES (1, 1, 1, NULL, 'Mild plaque buildup on upper molars', 'Oral prophylaxis and polishing', 'Prophy paste, fluoride gel', 'Routine 6-month recall', '2026-12-03 14:12:54.056119');
INSERT INTO public.treatment_notes VALUES (2, 3, 1, NULL, 'Occlusal caries on tooth 36', 'Composite resin restoration', 'Composite resin, bonding agent', 'Evaluate occlusion in 2 weeks', '2026-12-03 14:12:54.056119');
INSERT INTO public.treatment_notes VALUES (3, 4, 1, NULL, 'Impacted lower right third molar (tooth 48)', 'Panoramic radiograph assessment', 'Digital OPG', 'Schedule surgical extraction consultation', '2026-12-03 14:12:54.056119');


--
-- Name: appointments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.appointments_id_seq', 15, true);


--
-- Name: audit_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.audit_log_id_seq', 64, true);


--
-- Name: branches_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.branches_id_seq', 2, true);


--
-- Name: deletion_requests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.deletion_requests_id_seq', 1, false);


--
-- Name: dental_chart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dental_chart_id_seq', 8, true);


--
-- Name: email_otps_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.email_otps_id_seq', 14, true);


--
-- Name: mail_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.mail_log_id_seq', 29, true);


--
-- Name: patients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.patients_id_seq', 13, true);


--
-- Name: reminder_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reminder_log_id_seq', 15, true);


--
-- Name: services_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.services_id_seq', 5, true);


--
-- Name: treatment_notes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.treatment_notes_id_seq', 3, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 15, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 4fRRam0iM8bdt5LVIIQ1ckFyLEd4MvmkihEQ47B1cvhwHHgT39k4RWJgrn7FByP

