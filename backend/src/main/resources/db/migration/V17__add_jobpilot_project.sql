-- Move existing projects down one place so JobPilot shows first
UPDATE project SET display_order = display_order + 1;

INSERT INTO project (slug, title, summary, description, github_url, live_url, featured, display_order)
VALUES (
           'jobpilot',
           'JobPilot: AI Job Tracker',
           'A secured Spring Boot job-tracker API with AI resume matching, deployed on Oracle Cloud.',
           'A 22-endpoint Spring Boot 4 API across 6 controllers, secured with Spring Security JWT cookie auth and per-user query scoping that blocks cross-user (IDOR) data access. AI job matching uses Spring AI with Ollama, and every skill the model reports is checked against the resume text to block hallucinated skills. Runs as 5 Dockerized services on Oracle Cloud with Caddy HTTPS, Redis rate limiting and nightly backups. Rate-limit and digest logic are covered by 11 JUnit tests.',
           'https://github.com/VarunKale08/jobpilot',
           'https://jobpilotapp.duckdns.org',
           true,
           1
       );

INSERT INTO project_tech (project_id, name, position)
SELECT p.id, t.name, t.position
FROM project p,
     (VALUES ('Java', 1), ('Spring Boot', 2), ('Spring Security', 3), ('Spring AI', 4),
             ('PostgreSQL', 5), ('Redis', 6), ('Docker', 7), ('Oracle Cloud', 8)) AS t(name, position)
WHERE p.slug = 'jobpilot';