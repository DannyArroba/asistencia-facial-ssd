-- Datos de DEMOSTRACIÓN (ficticios). Ninguna persona real.
-- Contraseña de todos los usuarios: Demo123*
-- Uso: importar primero schema.sql y luego este archivo.

INSERT INTO `users` (`id`, `created_at`, `role`, `student_code`, `name`, `lastname`, `email`, `password_hash`, `face_id`, `face_descriptor`) VALUES
('demo-admin',     NOW(), 'admin',     NULL,   'Admin',    'Demo',     'admin@demo.com',      '$2a$10$LNt26JcfrxQaTcm9LAXx3Os7gjzTwD6LfxBszTgPVphSQ3i4pLfTu', NULL, NULL),
('demo-profesor',  NOW(), 'professor', NULL,   'Profesor', 'Ejemplo',  'profesor@demo.com',   '$2a$10$LNt26JcfrxQaTcm9LAXx3Os7gjzTwD6LfxBszTgPVphSQ3i4pLfTu', NULL, NULL),
('demo-est-1',     NOW(), 'student',   'E001', 'Estudiante', 'Uno',    'estudiante1@demo.com', '$2a$10$LNt26JcfrxQaTcm9LAXx3Os7gjzTwD6LfxBszTgPVphSQ3i4pLfTu', NULL, NULL),
('demo-est-2',     NOW(), 'student',   'E002', 'Estudiante', 'Dos',    'estudiante2@demo.com', '$2a$10$LNt26JcfrxQaTcm9LAXx3Os7gjzTwD6LfxBszTgPVphSQ3i4pLfTu', NULL, NULL);

INSERT INTO `subjects` (`id`, `name`, `code`, `room`, `professor_id`, `created_at`) VALUES
('demo-materia-1', 'Programación Web', 'DEMO-101', 'Aula 1', 'demo-profesor', NOW());

INSERT INTO `schedules` (`id`, `subject_id`, `day_of_week`, `start_time`, `end_time`, `created_at`) VALUES
('demo-horario-1', 'demo-materia-1', 1, '08:00', '10:00', NOW());

INSERT INTO `settings` (`subject_id`, `grace_minutes`, `updated_at`) VALUES
('demo-materia-1', 10, NOW());

INSERT INTO `enrollments` (`id`, `subject_id`, `student_id`, `created_at`) VALUES
('demo-mat-1', 'demo-materia-1', 'demo-est-1', NOW()),
('demo-mat-2', 'demo-materia-1', 'demo-est-2', NOW());
