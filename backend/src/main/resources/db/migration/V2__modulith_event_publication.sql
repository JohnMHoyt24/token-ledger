-- Spring Modulith event publication registry (JPA, Modulith 2.x).
-- Transactional outbox for module events and their Kafka externalization;
-- incomplete publications are retried on restart.
--
-- Static DDL only: no dynamic SQL, and Flyway placeholder replacement is
-- disabled (spring.flyway.placeholder-replacement=false), so nothing from
-- config or the environment is ever spliced into this script.
CREATE TABLE event_publication (
    id                     UUID                     NOT NULL PRIMARY KEY,
    listener_id            TEXT                     NOT NULL,
    event_type             TEXT                     NOT NULL,
    serialized_event       TEXT                     NOT NULL,
    publication_date       TIMESTAMP WITH TIME ZONE NOT NULL,
    completion_date        TIMESTAMP WITH TIME ZONE,
    status                 TEXT,
    completion_attempts    INT                      NOT NULL DEFAULT 0,
    last_resubmission_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT event_publication_status_chk CHECK (status IN
        ('PUBLISHED', 'PROCESSING', 'COMPLETED', 'FAILED', 'RESUBMITTED', 'ABANDONED')),
    CONSTRAINT event_publication_attempts_chk CHECK (completion_attempts >= 0)
);

CREATE INDEX event_publication_serialized_event_hash_idx
    ON event_publication USING hash (serialized_event);
CREATE INDEX event_publication_by_completion_date_idx
    ON event_publication (completion_date);
CREATE INDEX event_publication_by_status_idx
    ON event_publication (status);

-- Used only with spring.modulith.events.completion-mode=archive.
CREATE TABLE event_publication_archive (
    id                     UUID                     NOT NULL PRIMARY KEY,
    listener_id            TEXT                     NOT NULL,
    event_type             TEXT                     NOT NULL,
    serialized_event       TEXT                     NOT NULL,
    publication_date       TIMESTAMP WITH TIME ZONE NOT NULL,
    completion_date        TIMESTAMP WITH TIME ZONE,
    status                 TEXT,
    completion_attempts    INT                      NOT NULL DEFAULT 0,
    last_resubmission_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT event_publication_archive_status_chk CHECK (status IN
        ('PUBLISHED', 'PROCESSING', 'COMPLETED', 'FAILED', 'RESUBMITTED', 'ABANDONED')),
    CONSTRAINT event_publication_archive_attempts_chk CHECK (completion_attempts >= 0)
);

CREATE INDEX event_publication_archive_by_completion_date_idx
    ON event_publication_archive (completion_date);
