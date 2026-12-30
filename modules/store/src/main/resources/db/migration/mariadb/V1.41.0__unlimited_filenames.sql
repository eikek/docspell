ALTER TABLE `attachment`
MODIFY `name` mediumtext;

ALTER TABLE `attachment_source`
MODIFY `filename` mediumtext;

ALTER TABLE `attachment_archive`
MODIFY `filename` mediumtext;

ALTER TABLE `attachment_preview`
MODIFY `filename` mediumtext;

ALTER TABLE `item`
MODIFY `name` mediumtext not null;

ALTER TABLE `job`
MODIFY `subject` mediumtext not null;
