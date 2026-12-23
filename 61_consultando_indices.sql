
-- PROJETO: COLIBRI STORE
-- ETAPA 61: CONSULTANDO INDICES

SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;
