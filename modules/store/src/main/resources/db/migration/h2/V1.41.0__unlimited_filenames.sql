ALTER TABLE "attachment"
ALTER COLUMN "name" TYPE varchar;

ALTER TABLE "attachment_source"
ALTER COLUMN "filename" TYPE varchar;

ALTER TABLE "attachment_archive"
ALTER COLUMN "filename" TYPE varchar;

ALTER TABLE "attachment_preview"
ALTER COLUMN "filename" TYPE varchar;

ALTER TABLE "item"
ALTER COLUMN "name" TYPE varchar;

ALTER TABLE "job"
ALTER COLUMN "subject" TYPE varchar;
