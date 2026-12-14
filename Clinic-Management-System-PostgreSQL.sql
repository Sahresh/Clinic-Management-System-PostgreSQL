SELECT COUNT(*) AS existing_tables
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE';
SELECT 'Tables' AS component, COUNT(*) AS total
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE'

UNION ALL

SELECT 'Views', COUNT(*)
FROM information_schema.views
WHERE table_schema = 'public'

UNION ALL

SELECT 'Materialized Views', COUNT(*)
FROM pg_matviews
WHERE schemaname = 'public'

UNION ALL

SELECT 'Functions', COUNT(*)
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
WHERE n.nspname = 'public' AND p.prokind = 'f'

UNION ALL

SELECT 'Procedures', COUNT(*)
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
WHERE n.nspname = 'public' AND p.prokind = 'p'

UNION ALL

SELECT 'Triggers', COUNT(*)
FROM information_schema.triggers
WHERE trigger_schema = 'public'

UNION ALL

SELECT 'Indexes', COUNT(*)
FROM pg_indexes
WHERE schemaname = 'public';
SELECT
    schemaname,
    relname AS table_name,
    n_live_tup AS estimated_records
FROM pg_stat_user_tables
WHERE schemaname = 'public'
ORDER BY relname;
SELECT 'role' AS table_name, COUNT(*) AS records FROM role
UNION ALL SELECT 'staff', COUNT(*) FROM staff
UNION ALL SELECT 'doctor', COUNT(*) FROM doctor
UNION ALL SELECT 'doctor_schedule', COUNT(*) FROM doctor_schedule
UNION ALL SELECT 'patient', COUNT(*) FROM patient
UNION ALL SELECT 'allergy', COUNT(*) FROM allergy
UNION ALL SELECT 'patient_allergy', COUNT(*) FROM patient_allergy
UNION ALL SELECT 'appointment_status', COUNT(*) FROM appointment_status
UNION ALL SELECT 'appointment', COUNT(*) FROM appointment
UNION ALL SELECT 'visit', COUNT(*) FROM visit
UNION ALL SELECT 'diagnosis', COUNT(*) FROM diagnosis
UNION ALL SELECT 'visit_diagnosis', COUNT(*) FROM visit_diagnosis
UNION ALL SELECT 'generic_name', COUNT(*) FROM generic_name
UNION ALL SELECT 'dosage_form', COUNT(*) FROM dosage_form
UNION ALL SELECT 'medicine', COUNT(*) FROM medicine
UNION ALL SELECT 'prescription', COUNT(*) FROM prescription
UNION ALL SELECT 'prescription_item', COUNT(*) FROM prescription_item
UNION ALL SELECT 'service', COUNT(*) FROM service
UNION ALL SELECT 'lab_test', COUNT(*) FROM lab_test
UNION ALL SELECT 'visit_lab_test', COUNT(*) FROM visit_lab_test
UNION ALL SELECT 'payment_method', COUNT(*) FROM payment_method
UNION ALL SELECT 'invoice', COUNT(*) FROM invoice
UNION ALL SELECT 'invoice_item', COUNT(*) FROM invoice_item
UNION ALL SELECT 'payment', COUNT(*) FROM payment
UNION ALL SELECT 'expense_category', COUNT(*) FROM expense_category
UNION ALL SELECT 'expense', COUNT(*) FROM expense
UNION ALL SELECT 'audit_log', COUNT(*) FROM audit_log
ORDER BY table_name;
-- 1. Views
SELECT 'VIEW' AS object_type, table_name AS object_name
FROM information_schema.views
WHERE table_schema = 'public'

UNION ALL

-- 2. Materialized Views
SELECT 'MATERIALIZED VIEW', matviewname
FROM pg_matviews
WHERE schemaname = 'public'

UNION ALL

-- 3. Functions and Procedures
SELECT
    CASE p.prokind
        WHEN 'f' THEN 'FUNCTION'
        WHEN 'p' THEN 'PROCEDURE'
    END,
    p.proname
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
WHERE n.nspname = 'public'
AND p.prokind IN ('f', 'p')

UNION ALL

-- 4. Triggers
SELECT 'TRIGGER', trigger_name
FROM information_schema.triggers
WHERE trigger_schema = 'public'

ORDER BY object_type, object_name;


SELECT 'VIEW' AS object_type, table_name AS object_name
FROM information_schema.views
WHERE table_schema = 'public'

UNION ALL

SELECT 'MATERIALIZED VIEW', matviewname
FROM pg_matviews
WHERE schemaname = 'public'

UNION ALL

SELECT
    CASE p.prokind
        WHEN 'f' THEN 'FUNCTION'
        WHEN 'p' THEN 'PROCEDURE'
    END,
    p.proname
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
WHERE n.nspname = 'public'
AND p.prokind IN ('f', 'p')

UNION ALL

SELECT 'TRIGGER', trigger_name
FROM information_schema.triggers
WHERE trigger_schema = 'public'

ORDER BY object_type, object_name;
SELECT 'role' AS table_name, COUNT(*) AS records FROM role
UNION ALL SELECT 'staff', COUNT(*) FROM staff
UNION ALL SELECT 'doctor', COUNT(*) FROM doctor
UNION ALL SELECT 'doctor_schedule', COUNT(*) FROM doctor_schedule
UNION ALL SELECT 'patient', COUNT(*) FROM patient
UNION ALL SELECT 'allergy', COUNT(*) FROM allergy
UNION ALL SELECT 'patient_allergy', COUNT(*) FROM patient_allergy
UNION ALL SELECT 'appointment_status', COUNT(*) FROM appointment_status
UNION ALL SELECT 'appointment', COUNT(*) FROM appointment
UNION ALL SELECT 'visit', COUNT(*) FROM visit
UNION ALL SELECT 'diagnosis', COUNT(*) FROM diagnosis
UNION ALL SELECT 'visit_diagnosis', COUNT(*) FROM visit_diagnosis
UNION ALL SELECT 'generic_name', COUNT(*) FROM generic_name
UNION ALL SELECT 'dosage_form', COUNT(*) FROM dosage_form
UNION ALL SELECT 'medicine', COUNT(*) FROM medicine
UNION ALL SELECT 'prescription', COUNT(*) FROM prescription
UNION ALL SELECT 'prescription_item', COUNT(*) FROM prescription_item
UNION ALL SELECT 'service', COUNT(*) FROM service
UNION ALL SELECT 'lab_test', COUNT(*) FROM lab_test
UNION ALL SELECT 'visit_lab_test', COUNT(*) FROM visit_lab_test
UNION ALL SELECT 'payment_method', COUNT(*) FROM payment_method
UNION ALL SELECT 'invoice', COUNT(*) FROM invoice
UNION ALL SELECT 'invoice_item', COUNT(*) FROM invoice_item
UNION ALL SELECT 'payment', COUNT(*) FROM payment
UNION ALL SELECT 'expense_category', COUNT(*) FROM expense_category
UNION ALL SELECT 'expense', COUNT(*) FROM expense
UNION ALL SELECT 'audit_log', COUNT(*) FROM audit_log
ORDER BY table_name;
SELECT 'Tables' AS component, COUNT(*) AS total
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE'

UNION ALL

SELECT 'Views', COUNT(*)
FROM information_schema.views
WHERE table_schema = 'public'

UNION ALL

SELECT 'Materialized Views', COUNT(*)
FROM pg_matviews
WHERE schemaname = 'public'

UNION ALL

SELECT 'Functions', COUNT(*)
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
WHERE n.nspname = 'public'
AND p.prokind = 'f'

UNION ALL

SELECT 'Procedures', COUNT(*)
FROM pg_proc p
JOIN pg_namespace n ON n.oid = p.pronamespace
WHERE n.nspname = 'public'
AND p.prokind = 'p'

UNION ALL

SELECT 'Triggers', COUNT(*)
FROM information_schema.triggers
WHERE trigger_schema = 'public'

UNION ALL

SELECT 'Indexes', COUNT(*)
FROM pg_indexes
WHERE schemaname = 'public';
SELECT
    tc.table_name,
    kcu.column_name,
    ccu.table_name AS referenced_table,
    ccu.column_name AS referenced_column,
    tc.constraint_name
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.constraint_schema = kcu.constraint_schema
JOIN information_schema.constraint_column_usage AS ccu
    ON ccu.constraint_name = tc.constraint_name
    AND ccu.constraint_schema = tc.constraint_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
AND tc.table_schema = 'public'
ORDER BY tc.table_name;

SELECT
    tc.table_name,
    kcu.column_name,
    tc.constraint_name
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.table_schema = kcu.table_schema
WHERE tc.constraint_type = 'PRIMARY KEY'
AND tc.table_schema = 'public'
ORDER BY tc.table_name;
SELECT
    tc.table_name,
    tc.constraint_name,
    tc.constraint_type
FROM information_schema.table_constraints tc
WHERE tc.table_schema = 'public'
ORDER BY tc.table_name, tc.constraint_type;
SELECT
    table_name AS view_name
FROM information_schema.views
WHERE table_schema = 'public'
ORDER BY table_name;
SELECT
    schemaname,
    viewname,
    definition
FROM pg_views
WHERE schemaname = 'public';
SELECT
    schemaname,
    matviewname
FROM pg_matviews
WHERE schemaname = 'public';
SELECT
    p.proname AS function_name,
    pg_get_function_arguments(p.oid) AS arguments,
    pg_get_function_result(p.oid) AS return_type
FROM pg_proc p
JOIN pg_namespace n
    ON n.oid = p.pronamespace
WHERE n.nspname = 'public'
AND p.prokind = 'f'
ORDER BY p.proname;
SELECT
    p.proname AS procedure_name,
    pg_get_function_arguments(p.oid) AS arguments
FROM pg_proc p
JOIN pg_namespace n
    ON n.oid = p.pronamespace
WHERE n.nspname = 'public'
AND p.prokind = 'p'
ORDER BY p.proname;
SELECT
    trigger_name,
    event_object_table AS table_name,
    event_manipulation AS event,
    action_timing AS timing,
    action_statement AS trigger_action
FROM information_schema.triggers
WHERE trigger_schema = 'public'
ORDER BY event_object_table, trigger_name;
SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;
SELECT
    current_database() AS database_name,
    current_schema() AS schema_name,
    version() AS postgres_version;
	SELECT
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name = 'patient'
ORDER BY ordinal_position;
SELECT * FROM patient;

SELECT
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name = 'patient'
ORDER BY ordinal_position;

SELECT * FROM patient;
SELECT * FROM appointment;
SELECT * FROM doctor;
SELECT
    p.patient_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    a.appointment_id,
    a.appointment_date,
    d.doctor_id
FROM patient p
LEFT JOIN appointment a
    ON p.patient_id = a.patient_id
LEFT JOIN doctor d
    ON a.doctor_id = d.doctor_id
ORDER BY p.patient_id;

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name IN ('patient', 'appointment', 'doctor')
ORDER BY table_name, ordinal_position;

SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name IN ('patient', 'appointment', 'doctor')
ORDER BY table_name, ordinal_position;

SELECT
    tc.table_name,
    kcu.column_name,
    ccu.table_name AS referenced_table,
    ccu.column_name AS referenced_column
FROM information_schema.table_constraints tc
JOIN information_schema.key_column_usage kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.constraint_schema = kcu.constraint_schema
JOIN information_schema.constraint_column_usage ccu
    ON tc.constraint_name = ccu.constraint_name
    AND tc.constraint_schema = ccu.constraint_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
AND tc.table_schema = 'public'
ORDER BY tc.table_name;

SELECT
    trigger_name,
    event_object_table AS table_name,
    action_timing,
    event_manipulation,
    action_statement
FROM information_schema.triggers
WHERE trigger_schema = 'public'
ORDER BY event_object_table;