-- =============================================================
-- DataBot NG — PostgreSQL init script
-- Runs ONCE on first container start (docker-entrypoint-initdb.d)
-- =============================================================

-- Enable pgvector extension
-- Required for knowledge_chunks.embedding column (vector(1536))
CREATE EXTENSION IF NOT EXISTS vector;

-- Verify it loaded
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_extension WHERE extname = 'vector'
    ) THEN
        RAISE EXCEPTION 'pgvector extension failed to load';
END IF;
    RAISE NOTICE 'pgvector extension loaded successfully';
END
$$;