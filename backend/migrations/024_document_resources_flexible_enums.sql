-- Migration 024: document_resources.type / access_level as VARCHAR
-- Document types are managed in ohwr_document_types (admin config), so new slugs
-- (e.g. 'etude', 'bulletin-d-information', 'documents') were rejected by the ENUM in
-- strict mode -> "Server error" on save. Same for access_level: the admin form sends
-- 'registered' / 'private', which the ENUM did not allow.

ALTER TABLE document_resources
  MODIFY COLUMN type VARCHAR(100) NOT NULL DEFAULT 'article',
  MODIFY COLUMN access_level VARCHAR(20) DEFAULT 'public';
