-- ==========================================
-- LIMPIAR TABLAS (para empezar fresco)
-- ==========================================
DELETE FROM enrollment;
DELETE FROM student;
DELETE FROM course;
DELETE FROM category;
DELETE FROM sqlite_sequence;

-- ==========================================
-- CATEGORÍAS (10 categorías)
-- ==========================================
INSERT INTO category (name) VALUES ('Programming');
INSERT INTO category (name) VALUES ('Data Science');
INSERT INTO category (name) VALUES ('Web Development');
INSERT INTO category (name) VALUES ('Mobile Development');
INSERT INTO category (name) VALUES ('Cloud Computing');
INSERT INTO category (name) VALUES ('Cybersecurity');
INSERT INTO category (name) VALUES ('Artificial Intelligence');
INSERT INTO category (name) VALUES ('DevOps');
INSERT INTO category (name) VALUES ('Database');
INSERT INTO category (name) VALUES ('UI/UX Design');

-- ==========================================
-- CURSOS (50 cursos, 5 por categoría)
-- ==========================================

-- Programming (5 cursos)
INSERT INTO course (name, category_id) VALUES ('Python Advanced', 1);
INSERT INTO course (name, category_id) VALUES ('Java Programming', 1);
INSERT INTO course (name, category_id) VALUES ('C++ Fundamentals', 1);
INSERT INTO course (name, category_id) VALUES ('Go Language', 1);
INSERT INTO course (name, category_id) VALUES ('Rust Basics', 1);

-- Data Science (5 cursos)
INSERT INTO course (name, category_id) VALUES ('Machine Learning A-Z', 2);
INSERT INTO course (name, category_id) VALUES ('Deep Learning', 2);
INSERT INTO course (name, category_id) VALUES ('Data Visualization', 2);
INSERT INTO course (name, category_id) VALUES ('Statistical Analysis', 2);
INSERT INTO course (name, category_id) VALUES ('NLP with Python', 2);

-- Web Development (5 cursos)
INSERT INTO course (name, category_id) VALUES ('React Complete Guide', 3);
INSERT INTO course (name, category_id) VALUES ('Angular Framework', 3);
INSERT INTO course (name, category_id) VALUES ('Vue.js Essentials', 3);
INSERT INTO course (name, category_id) VALUES ('Node.js Backend', 3);
INSERT INTO course (name, category_id) VALUES ('Next.js Fullstack', 3);

-- Mobile Development (5 cursos)
INSERT INTO course (name, category_id) VALUES ('iOS Swift', 4);
INSERT INTO course (name, category_id) VALUES ('Android Kotlin', 4);
INSERT INTO course (name, category_id) VALUES ('React Native', 4);
INSERT INTO course (name, category_id) VALUES ('Flutter Dart', 4);
INSERT INTO course (name, category_id) VALUES ('Xamarin Forms', 4);

-- Cloud Computing (5 cursos)
INSERT INTO course (name, category_id) VALUES ('AWS Solutions Architect', 5);
INSERT INTO course (name, category_id) VALUES ('Azure Fundamentals', 5);
INSERT INTO course (name, category_id) VALUES ('Google Cloud Platform', 5);
INSERT INTO course (name, category_id) VALUES ('Docker Containers', 5);
INSERT INTO course (name, category_id) VALUES ('Kubernetes Orchestration', 5);

-- Cybersecurity (5 cursos)
INSERT INTO course (name, category_id) VALUES ('Ethical Hacking', 6);
INSERT INTO course (name, category_id) VALUES ('Network Security', 6);
INSERT INTO course (name, category_id) VALUES ('Cryptography', 6);
INSERT INTO course (name, category_id) VALUES ('Penetration Testing', 6);
INSERT INTO course (name, category_id) VALUES ('Security+ Certification', 6);

-- Artificial Intelligence (5 cursos)
INSERT INTO course (name, category_id) VALUES ('Computer Vision', 7);
INSERT INTO course (name, category_id) VALUES ('Reinforcement Learning', 7);
INSERT INTO course (name, category_id) VALUES ('Generative AI', 7);
INSERT INTO course (name, category_id) VALUES ('LangChain Development', 7);
INSERT INTO course (name, category_id) VALUES ('AI Agents', 7);

-- DevOps (5 cursos)
INSERT INTO course (name, category_id) VALUES ('CI/CD Pipelines', 8);
INSERT INTO course (name, category_id) VALUES ('Jenkins Masterclass', 8);
INSERT INTO course (name, category_id) VALUES ('GitHub Actions', 8);
INSERT INTO course (name, category_id) VALUES ('Terraform Infrastructure', 8);
INSERT INTO course (name, category_id) VALUES ('Ansible Automation', 8);

-- Database (5 cursos)
INSERT INTO course (name, category_id) VALUES ('PostgreSQL Advanced', 9);
INSERT INTO course (name, category_id) VALUES ('MongoDB NoSQL', 9);
INSERT INTO course (name, category_id) VALUES ('MySQL Performance', 9);
INSERT INTO course (name, category_id) VALUES ('Redis Cache', 9);
INSERT INTO course (name, category_id) VALUES ('Elasticsearch', 9);

-- UI/UX Design (5 cursos)
INSERT INTO course (name, category_id) VALUES ('Figma Masterclass', 10);
INSERT INTO course (name, category_id) VALUES ('Adobe XD', 10);
INSERT INTO course (name, category_id) VALUES ('User Research', 10);
INSERT INTO course (name, category_id) VALUES ('Wireframing Pro', 10);
INSERT INTO course (name, category_id) VALUES ('Prototyping Advanced', 10);

-- ==========================================
-- ALUMNOS (30 alumnos con nombres variados)
-- ==========================================
INSERT INTO student (name) VALUES ('Ana García Martínez');
INSERT INTO student (name) VALUES ('Luis Fernando Rodríguez');
INSERT INTO student (name) VALUES ('Carla Sofía López');
INSERT INTO student (name) VALUES ('Jorge Alberto Sánchez');
INSERT INTO student (name) VALUES ('María Elena Fernández');
INSERT INTO student (name) VALUES ('Carlos Andrés Díaz');
INSERT INTO student (name) VALUES ('Laura Valentina Gómez');
INSERT INTO student (name) VALUES ('Pedro José Ramírez');
INSERT INTO student (name) VALUES ('Sofía Isabel Torres');
INSERT INTO student (name) VALUES ('Diego Sebastián Castro');
INSERT INTO student (name) VALUES ('Valentina Paz Morales');
INSERT INTO student (name) VALUES ('Mateo Ignacio Ríos');
INSERT INTO student (name) VALUES ('Isabella Cruz Ortega');
INSERT INTO student (name) VALUES ('Nicolás Santiago Jiménez');
INSERT INTO student (name) VALUES ('Camila Fernanda Mendoza');
INSERT INTO student (name) VALUES ('Santiago Emilio Herrera');
INSERT INTO student (name) VALUES ('Luciana Belén Silva');
INSERT INTO student (name) VALUES ('Emiliano José Vargas');
INSERT INTO student (name) VALUES ('Renata Mariana Guzmán');
INSERT INTO student (name) VALUES ('Thiago Alejandro Reyes');
INSERT INTO student (name) VALUES ('Julieta Antonella Paredes');
INSERT INTO student (name) VALUES ('Benjamín Agustín Flores');
INSERT INTO student (name) VALUES ('Aitana Abril Molina');
INSERT INTO student (name) VALUES ('Leonardo Tomás Navarro');
INSERT INTO student (name) VALUES ('Mía Cataleya Rojas');
INSERT INTO student (name) VALUES ('Maximiliano Adrián Acosta');
INSERT INTO student (name) VALUES ('Alma Daniela Espinosa');
INSERT INTO student (name) VALUES ('Luca Emmanuel Fuentes');
INSERT INTO student (name) VALUES ('Emma Violeta Carrillo');
INSERT INTO student (name) VALUES ('Ian Gael Villanueva');

-- ==========================================
-- INSCRIPCIONES (cada alumno entre 3 y 8 cursos)
-- Aproximadamente 150 relaciones
-- ==========================================

-- Ana García (alumno 1) - 5 cursos
INSERT INTO enrollment VALUES (1,1),(1,2),(1,6),(1,11),(1,21);

-- Luis Rodríguez (2) - 6 cursos
INSERT INTO enrollment VALUES (2,2),(2,7),(2,12),(2,22),(2,31),(2,41);

-- Carla López (3) - 4 cursos
INSERT INTO enrollment VALUES (3,3),(3,8),(3,13),(3,23);

-- Jorge Sánchez (4) - 7 cursos
INSERT INTO enrollment VALUES (4,4),(4,9),(4,14),(4,24),(4,32),(4,42),(4,47);

-- María Fernández (5) - 5 cursos
INSERT INTO enrollment VALUES (5,5),(5,10),(5,15),(5,25),(5,35);

-- Carlos Díaz (6) - 6 cursos
INSERT INTO enrollment VALUES (6,1),(6,6),(6,16),(6,26),(6,36),(6,46);

-- Laura Gómez (7) - 4 cursos
INSERT INTO enrollment VALUES (7,2),(7,7),(7,17),(7,27);

-- Pedro Ramírez (8) - 8 cursos
INSERT INTO enrollment VALUES (8,3),(8,8),(8,18),(8,28),(8,33),(8,38),(8,43),(8,48);

-- Sofía Torres (9) - 5 cursos
INSERT INTO enrollment VALUES (9,4),(9,9),(9,19),(9,29),(9,39);

-- Diego Castro (10) - 6 cursos
INSERT INTO enrollment VALUES (10,5),(10,10),(10,20),(10,30),(10,34),(10,44);

-- Valentina Morales (11) - 4 cursos
INSERT INTO enrollment VALUES (11,1),(11,11),(11,21),(11,31);

-- Mateo Ríos (12) - 7 cursos
INSERT INTO enrollment VALUES (12,2),(12,12),(12,22),(12,32),(12,37),(12,42),(12,49);

-- Isabella Ortega (13) - 5 cursos
INSERT INTO enrollment VALUES (13,3),(13,13),(13,23),(13,33),(13,43);

-- Nicolás Jiménez (14) - 6 cursos
INSERT INTO enrollment VALUES (14,4),(14,14),(14,24),(14,34),(14,38),(14,45);

-- Camila Mendoza (15) - 4 cursos
INSERT INTO enrollment VALUES (15,5),(15,15),(15,25),(15,35);

-- Santiago Herrera (16) - 8 cursos
INSERT INTO enrollment VALUES (16,6),(16,16),(16,26),(16,36),(16,39),(16,41),(16,46),(16,50);

-- Luciana Silva (17) - 5 cursos
INSERT INTO enrollment VALUES (17,7),(17,17),(17,27),(17,37),(17,47);

-- Emiliano Vargas (18) - 6 cursos
INSERT INTO enrollment VALUES (18,8),(18,18),(18,28),(18,38),(18,42),(18,48);

-- Renata Guzmán (19) - 4 cursos
INSERT INTO enrollment VALUES (19,9),(19,19),(19,29),(19,39);

-- Thiago Reyes (20) - 7 cursos
INSERT INTO enrollment VALUES (20,10),(20,20),(20,30),(20,40),(20,43),(20,44),(20,49);

-- Julieta Paredes (21) - 5 cursos
INSERT INTO enrollment VALUES (21,1),(21,11),(21,21),(21,31),(21,41);

-- Benjamín Flores (22) - 6 cursos
INSERT INTO enrollment VALUES (22,2),(22,12),(22,22),(22,32),(22,42),(22,50);

-- Aitana Molina (23) - 4 cursos
INSERT INTO enrollment VALUES (23,3),(23,13),(23,23),(23,33);

-- Leonardo Navarro (24) - 8 cursos
INSERT INTO enrollment VALUES (24,4),(24,14),(24,24),(24,34),(24,37),(24,44),(24,45),(24,48);

-- Mía Rojas (25) - 5 cursos
INSERT INTO enrollment VALUES (25,5),(25,15),(25,25),(25,35),(25,46);

-- Maximiliano Acosta (26) - 6 cursos
INSERT INTO enrollment VALUES (26,6),(26,16),(26,26),(26,36),(26,39),(26,47);

-- Alma Espinosa (27) - 4 cursos
INSERT INTO enrollment VALUES (27,7),(27,17),(27,27),(27,37);

-- Luca Fuentes (28) - 7 cursos
INSERT INTO enrollment VALUES (28,8),(28,18),(28,28),(28,38),(28,41),(28,43),(28,49);

-- Emma Carrillo (29) - 5 cursos
INSERT INTO enrollment VALUES (29,9),(29,19),(29,29),(29,39),(29,44);

-- Ian Villanueva (30) - 6 cursos
INSERT INTO enrollment VALUES (30,10),(30,20),(30,30),(30,40),(30,45),(30,50);

-- ==========================================
-- VERIFICACIÓN DE DATOS
-- ==========================================
SELECT '=== VERIFICACIÓN ===' as '';
SELECT 'Categorías: ' || COUNT(*) FROM category;
SELECT 'Cursos: ' || COUNT(*) FROM course;
SELECT 'Alumnos: ' || COUNT(*) FROM student;
SELECT 'Inscripciones: ' || COUNT(*) FROM enrollment;
