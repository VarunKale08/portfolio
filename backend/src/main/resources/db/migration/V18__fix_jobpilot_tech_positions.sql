-- @OrderColumn positions are 0-based; V17 inserted them starting at 1
UPDATE project_tech
SET position = position - 1
WHERE project_id = (SELECT id FROM project WHERE slug = 'jobpilot');