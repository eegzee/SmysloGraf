-- SmysloGraf — Database Schema
-- PostgreSQL 14+
-- Run: psql -U postgres -d smyslograf -f schema.sql

CREATE TABLE IF NOT EXISTS "User" (
  id             SERIAL PRIMARY KEY,
  email          VARCHAR(255) UNIQUE NOT NULL,
  password_hash  VARCHAR(255) NOT NULL,
  first_name     VARCHAR(100),
  last_name      VARCHAR(100),
  created_at     TIMESTAMP DEFAULT NOW() NOT NULL,
  updated_at     TIMESTAMP DEFAULT NOW() NOT NULL
);

CREATE TABLE IF NOT EXISTS "Storage" (
  id          SERIAL PRIMARY KEY,
  name        VARCHAR(255) NOT NULL,
  path        TEXT,
  owner_id    INTEGER NOT NULL REFERENCES "User"(id) ON DELETE CASCADE,
  created_at  TIMESTAMP DEFAULT NOW() NOT NULL,
  updated_at  TIMESTAMP DEFAULT NOW() NOT NULL
);

CREATE TABLE IF NOT EXISTS "Note" (
  id          SERIAL PRIMARY KEY,
  title       VARCHAR(500) NOT NULL,
  content     TEXT,
  storage_id  INTEGER NOT NULL REFERENCES "Storage"(id) ON DELETE CASCADE,
  author_id   INTEGER NOT NULL REFERENCES "User"(id) ON DELETE CASCADE,
  created_at  TIMESTAMP DEFAULT NOW() NOT NULL,
  updated_at  TIMESTAMP DEFAULT NOW() NOT NULL
);

CREATE TABLE IF NOT EXISTS "Tag" (
  id          SERIAL PRIMARY KEY,
  name        VARCHAR(100) UNIQUE NOT NULL,
  color       VARCHAR(7) DEFAULT '#6366f1' NOT NULL,
  created_at  TIMESTAMP DEFAULT NOW() NOT NULL
);

CREATE TABLE IF NOT EXISTS "NoteTag" (
  note_id     INTEGER NOT NULL REFERENCES "Note"(id) ON DELETE CASCADE,
  tag_id      INTEGER NOT NULL REFERENCES "Tag"(id) ON DELETE CASCADE,
  created_at  TIMESTAMP DEFAULT NOW() NOT NULL,
  PRIMARY KEY (note_id, tag_id)
);

CREATE TABLE IF NOT EXISTS "Link" (
  id              SERIAL PRIMARY KEY,
  source_note_id  INTEGER NOT NULL REFERENCES "Note"(id) ON DELETE CASCADE,
  target_note_id  INTEGER NOT NULL REFERENCES "Note"(id) ON DELETE CASCADE,
  created_at      TIMESTAMP DEFAULT NOW() NOT NULL,
  UNIQUE (source_note_id, target_note_id)
);

CREATE TABLE IF NOT EXISTS "File" (
  id          SERIAL PRIMARY KEY,
  filename    VARCHAR(255) NOT NULL,
  filepath    TEXT NOT NULL,
  mimetype    VARCHAR(100),
  size_bytes  INTEGER,
  note_id     INTEGER NOT NULL REFERENCES "Note"(id) ON DELETE CASCADE,
  uploaded_at TIMESTAMP DEFAULT NOW() NOT NULL
);
