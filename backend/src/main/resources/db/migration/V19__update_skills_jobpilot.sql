DELETE FROM skill;
DELETE FROM skill_category;

INSERT INTO skill_category (name, display_order) VALUES
                                                     ('Languages', 1),
                                                     ('Frameworks', 2),
                                                     ('Databases', 3),
                                                     ('Tools/Cloud', 4);

INSERT INTO skill (category_id, name, display_order)
SELECT c.id, s.name, s.ord
FROM skill_category c
         JOIN (VALUES
                   ('Languages', 'Java', 1), ('Languages', 'Python', 2), ('Languages', 'SQL', 3), ('Languages', 'TypeScript', 4),
                   ('Frameworks', 'Spring Boot', 1), ('Frameworks', 'Spring Security (JWT)', 2), ('Frameworks', 'Spring Data JPA', 3),
                   ('Frameworks', 'Spring AI', 4), ('Frameworks', 'React', 5), ('Frameworks', 'CrewAI', 6),
                   ('Frameworks', 'JUnit', 7), ('Frameworks', 'Mockito', 8),
                   ('Databases', 'PostgreSQL', 1), ('Databases', 'Redis', 2),
                   ('Tools/Cloud', 'Docker', 1), ('Tools/Cloud', 'Oracle Cloud', 2), ('Tools/Cloud', 'Flyway', 3),
                   ('Tools/Cloud', 'Ollama', 4), ('Tools/Cloud', 'UiPath', 5), ('Tools/Cloud', 'Git', 6),
                   ('Tools/Cloud', 'GitHub', 7), ('Tools/Cloud', 'Linux', 8)
) AS s(category, name, ord) ON s.category = c.name;