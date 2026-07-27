-- ===========================================================================
-- Seed ALL FreeAssessment questions + system prompt (MySQL only)
-- Generated from: Question Bank - Behavior Round 1.xlsx → FreeAssessment
-- and scoring_prompt_text.txt
--
-- Target database: apiscoregenerator
-- Prerequisites: create tables first (01_create_database.sql or prod_01_...)
--
--   mysql -u USER -p apiscoregenerator < prod_03_insert_questions_and_prompt.sql
--
-- Regenerate:
--   py -3 scripts/generate_insert_sql.py --database apiscoregenerator --out c:/Users/Admin/Desktop/page_1/interview_evaluator/backend/scripts/prod_03_insert_questions_and_prompt.sql
-- ===========================================================================

USE apiscoregenerator;

-- FreeAssessment question count: 360
INSERT INTO questions (
  question_id, question, company_applicable, role_family,
  role_level, role_track, prep_mode, assessment_question_number,
  question_competency
) VALUES
  (1, 'Tell me about a time when you worked on a project with a tight deadline.', 'Google', 'Engineering', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (2, 'Tell me about a time you disagreed with someone and how you resolved it.', 'Google', 'Engineering', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (3, 'Tell me about a time you made a mistake.', 'Google', 'Engineering', 'Entry', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (4, 'Tell me about a time when you worked on a project with a tight deadline.', 'Google', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (5, 'Tell me about a time you disagreed with someone and how you resolved it.', 'Google', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (6, 'Tell me about a time you made a mistake.', 'Google', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (7, 'Tell me about a time when you went above and beyond for a customer.', 'Google', 'Engineering', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (8, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'Engineering', 'Senior', 'IC', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (9, 'A resource from another team says they lack time for an important project. How will you resolve this?', 'Google', 'Engineering', 'Senior', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (10, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (11, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Google', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (12, 'Tell me about a time you made a mistake.', 'Google', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (13, 'Tell me about a time when you went above and beyond for a customer.', 'Google', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (14, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (15, 'Tell me about a time you made a mistake.', 'Google', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (16, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (17, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (18, 'Tell me about a time you made a mistake.', 'Google', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (19, 'Tell me about a time when you went above and beyond for a customer.', 'Google', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (20, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (21, 'Tell me about a time you made a mistake.', 'Google', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (22, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (23, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (24, 'Tell me about a time you made a mistake.', 'Google', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (25, 'Tell me about a time when you missed a deadline.', 'Google', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (26, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (27, 'Tell me about a time when you received negative feedback and how you handled it.', 'Google', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (28, 'Tell me about a time when you missed a deadline.', 'Google', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (29, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (30, 'Tell me about a time when you received negative feedback and how you handled it.', 'Google', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (31, 'Tell me about a time when you went above and beyond for a customer.', 'Google', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (32, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (33, 'A resource from another team says they lack time for an important project. How will you resolve this?', 'Google', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (34, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (35, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Google', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (36, 'Tell me about a time you made a mistake.', 'Google', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (37, 'Tell me about a time when you went above and beyond for a customer.', 'Google', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (38, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (39, 'Tell me about a time you made a mistake.', 'Google', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (40, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (41, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (42, 'Tell me about a time you made a mistake.', 'Google', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (43, 'Tell me about a time when you went above and beyond for a customer.', 'Google', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (44, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (45, 'Tell me about a time you made a mistake.', 'Google', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (46, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (47, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (48, 'Tell me about a time you made a mistake.', 'Google', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (49, 'Tell me about a time when you worked on a project with a tight deadline.', 'Google', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (50, 'Tell me about a time when you received negative feedback and how you handled it.', 'Google', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (51, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'Google', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (52, 'Tell me about a time when you worked on a project with a tight deadline.', 'Google', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (53, 'Tell me about a time when you received negative feedback and how you handled it.', 'Google', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (54, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'Google', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (55, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (56, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (57, 'A resource from another team says they lack time for an important project. How will you resolve this?', 'Google', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (58, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (59, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (60, 'Tell me about a time when you solved a complex problem and how you went about it.', 'Google', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (61, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (62, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (63, 'Tell me about a time you made a mistake.', 'Google', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (64, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (65, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (66, 'Tell me about a time you made a mistake.', 'Google', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (67, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (68, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (69, 'Tell me about a time you made a mistake.', 'Google', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (70, 'Tell me about a time when you handled a difficult stakeholder.', 'Google', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (71, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Google', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (72, 'Tell me about a time you made a mistake.', 'Google', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (73, 'Tell me about a time when you worked on a project with a tight deadline.', 'Meta', 'Engineering', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (74, 'Tell me about a time you disagreed with someone and how you resolved it.', 'Meta', 'Engineering', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (75, 'Tell me about a time you made a mistake.', 'Meta', 'Engineering', 'Entry', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (76, 'Tell me about a time when you worked on a project with a tight deadline.', 'Meta', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (77, 'Tell me about a time you disagreed with someone and how you resolved it.', 'Meta', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (78, 'Tell me about a time you made a mistake.', 'Meta', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (79, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'Engineering', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (80, 'Tell me about a time when you had to mediate a conflict.', 'Meta', 'Engineering', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION'),
  (81, 'Tell me about a mistake you made and what you learned from it.', 'Meta', 'Engineering', 'Senior', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (82, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (83, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Meta', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (84, 'Tell me about a time you made a mistake.', 'Meta', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (85, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (86, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (87, 'Tell me about a time you made a mistake.', 'Meta', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (88, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (89, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (90, 'Tell me about a time you made a mistake.', 'Meta', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (91, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (92, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (93, 'Tell me about a time you made a mistake.', 'Meta', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (94, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (95, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (96, 'Tell me about a time you made a mistake.', 'Meta', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (97, 'Tell me about a time when you missed a deadline.', 'Meta', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (98, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (99, 'Tell me about a time when you received negative feedback and how you handled it.', 'Meta', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (100, 'Tell me about a time when you missed a deadline.', 'Meta', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (101, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (102, 'Tell me about a time when you received negative feedback and how you handled it.', 'Meta', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (103, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (104, 'Tell me about a time when you had to mediate a conflict.', 'Meta', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION'),
  (105, 'What product that you led are you most proud of and why?', 'Meta', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 3, 'LEADERSHIP'),
  (106, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (107, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Meta', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (108, 'Tell me about a time you made a mistake.', 'Meta', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (109, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (110, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (111, 'Tell me about a time you made a mistake.', 'Meta', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (112, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (113, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (114, 'Tell me about a time you made a mistake.', 'Meta', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (115, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (116, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (117, 'Tell me about a time you made a mistake.', 'Meta', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (118, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (119, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (120, 'Tell me about a time you made a mistake.', 'Meta', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (121, 'Tell me about a time when you worked on a project with a tight deadline.', 'Meta', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (122, 'Tell me about a time when you received negative feedback and how you handled it.', 'Meta', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (123, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'Meta', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (124, 'Tell me about a time when you worked on a project with a tight deadline.', 'Meta', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (125, 'Tell me about a time when you received negative feedback and how you handled it.', 'Meta', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (126, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'Meta', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (127, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (128, 'Tell me about a time when you used data to convince stakeholders.', 'Meta', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 2, 'STAKEHOLDER_MANAGEMENT; INFLUENCE'),
  (129, 'What product that you led are you most proud of and why?', 'Meta', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 3, 'LEADERSHIP'),
  (130, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (131, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (132, 'Tell me about a technical challenge that you have overcome.', 'Meta', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (133, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (134, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (135, 'Tell me about a time you made a mistake.', 'Meta', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (136, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (137, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (138, 'Tell me about a time you made a mistake.', 'Meta', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (139, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (140, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (141, 'Tell me about a time you made a mistake.', 'Meta', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (142, 'Tell me about a time when you handled a difficult stakeholder.', 'Meta', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (143, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Meta', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (144, 'Tell me about a time you made a mistake.', 'Meta', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (145, 'Tell me about a time when you worked on a project with a tight deadline.', 'Amazon', 'Engineering', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (146, 'Tell me about a time you disagreed with someone and how you resolved it.', 'Amazon', 'Engineering', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (147, 'Tell me about a time you made a mistake.', 'Amazon', 'Engineering', 'Entry', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (148, 'Tell me about a time when you worked on a project with a tight deadline.', 'Amazon', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (149, 'Tell me about a time you disagreed with someone and how you resolved it.', 'Amazon', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (150, 'Tell me about a time you made a mistake.', 'Amazon', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (151, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'Engineering', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (152, 'Tell me about a time when you faced technical and people challenges simultaneously.', 'Amazon', 'Engineering', 'Senior', 'IC', 'Free Assessment', 2, 'STAKEHOLDER_MANAGEMENT'),
  (153, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'Engineering', 'Senior', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (154, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (155, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Amazon', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (156, 'Tell me about a time you made a mistake.', 'Amazon', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (157, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (158, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (159, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (160, 'Tell me about a time when you went above and beyond your job description.', 'Amazon', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'OWNERSHIP'),
  (161, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (162, 'Tell me about a time you made a mistake.', 'Amazon', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (163, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (164, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (165, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (166, 'Tell me about a time when you went above and beyond your job description.', 'Amazon', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'OWNERSHIP'),
  (167, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (168, 'Tell me about a time you made a mistake.', 'Amazon', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (169, 'Tell me about a time when you missed a deadline.', 'Amazon', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (170, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (171, 'Tell me about a time when you received negative feedback and how you handled it.', 'Amazon', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (172, 'Tell me about a time when you missed a deadline.', 'Amazon', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (173, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (174, 'Tell me about a time when you received negative feedback and how you handled it.', 'Amazon', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (175, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (176, 'Tell me about a time when you faced technical and people challenges simultaneously.', 'Amazon', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 2, 'STAKEHOLDER_MANAGEMENT'),
  (177, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (178, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (179, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Amazon', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (180, 'Tell me about a time when you solved pain points for customers.', 'Amazon', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 3, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (181, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (182, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (183, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (184, 'How do you demonstrate ownership and drive something end to end?', 'Amazon', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'OWNERSHIP'),
  (185, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (186, 'Tell me about a time you made a mistake.', 'Amazon', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (187, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (188, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (189, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (190, 'How do you demonstrate ownership and drive something end to end?', 'Amazon', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'OWNERSHIP'),
  (191, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (192, 'Tell me about a time you made a mistake.', 'Amazon', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (193, 'Tell me about a time when you worked on a project with a tight deadline.', 'Amazon', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (194, 'Tell me about a time when you received negative feedback and how you handled it.', 'Amazon', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (195, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'Amazon', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (196, 'Tell me about a time when you worked on a project with a tight deadline.', 'Amazon', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (197, 'Tell me about a time when you received negative feedback and how you handled it.', 'Amazon', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (198, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'Amazon', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (199, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (200, 'How do you encourage collaboration among cross-functional teams?', 'Amazon', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 2, 'STAKEHOLDER_MANAGEMENT; COLLABORATION'),
  (201, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (202, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (203, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (204, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (205, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (206, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (207, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (208, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (209, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (210, 'Tell me about a time you made a mistake.', 'Amazon', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (211, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (212, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (213, 'Tell me about a time when you made short-term sacrifices for long-term gains.', 'Amazon', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'INNOVATION; STRATEGIC_THINKING'),
  (214, 'Tell me about a time when you handled a difficult stakeholder.', 'Amazon', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (215, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Amazon', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (216, 'Tell me about a time you made a mistake.', 'Amazon', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (217, 'Tell me about a time when you worked on a project with a tight deadline.', 'Microsoft', 'Engineering', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (218, 'Tell me about a time you disagreed with someone and how you resolved it.', 'Microsoft', 'Engineering', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (219, 'Tell me about a time you made a mistake.', 'Microsoft', 'Engineering', 'Entry', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (220, 'Tell me about a time when you worked on a project with a tight deadline.', 'Microsoft', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (221, 'Tell me about a time you disagreed with someone and how you resolved it.', 'Microsoft', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (222, 'Tell me about a time you made a mistake.', 'Microsoft', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (223, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'Engineering', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (224, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Microsoft', 'Engineering', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (225, 'What''s the hardest engineering challenge you''ve ever solved?', 'Microsoft', 'Engineering', 'Senior', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (226, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (227, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Microsoft', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (228, 'Tell me about a time when you solved a complex problem and how you went about it.', 'Microsoft', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (229, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (230, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (231, 'Tell me about a time you made a mistake.', 'Microsoft', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (232, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (233, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (234, 'Tell me about a time you made a mistake.', 'Microsoft', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (235, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (236, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (237, 'Tell me about a time you made a mistake.', 'Microsoft', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (238, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (239, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (240, 'Tell me about a time you made a mistake.', 'Microsoft', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (241, 'Tell me about a time when you missed a deadline.', 'Microsoft', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (242, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (243, 'Tell me about a time when you received negative feedback and how you handled it.', 'Microsoft', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (244, 'Tell me about a time when you missed a deadline.', 'Microsoft', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (245, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (246, 'Tell me about a time when you received negative feedback and how you handled it.', 'Microsoft', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (247, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (248, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Microsoft', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (249, 'What product that you led are you most proud of and why?', 'Microsoft', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 3, 'LEADERSHIP'),
  (250, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (251, 'Tell me about a time when you had to deal with conflicting priorities with your stakeholders and how you secured alignment with them.', 'Microsoft', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (252, 'Tell me about a time when you solved a complex problem and how you went about it.', 'Microsoft', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (253, 'A customer calls you with a critical issue and says that their ticket is not being picked. How would you handle this?', 'Microsoft', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (254, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (255, 'Tell me about a time when you solved a complex problem and how you went about it.', 'Microsoft', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (256, 'A customer calls you with a critical issue and says that their ticket is not being picked. How would you handle this?', 'Microsoft', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (257, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (258, 'Tell me about a time when you solved a complex problem and how you went about it.', 'Microsoft', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (259, 'A customer calls you with a critical issue and says that their ticket is not being picked. How would you handle this?', 'Microsoft', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (260, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (261, 'Tell me about a time when you solved a complex problem and how you went about it.', 'Microsoft', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (262, 'A customer calls you with a critical issue and says that their ticket is not being picked. How would you handle this?', 'Microsoft', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; OWNERSHIP'),
  (263, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (264, 'Tell me about a time when you solved a complex problem and how you went about it.', 'Microsoft', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (265, 'Tell me about a time when you worked on a project with a tight deadline.', 'Microsoft', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (266, 'Tell me about a time when you received negative feedback and how you handled it.', 'Microsoft', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (267, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'Microsoft', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (268, 'Tell me about a time when you worked on a project with a tight deadline.', 'Microsoft', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (269, 'Tell me about a time when you received negative feedback and how you handled it.', 'Microsoft', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (270, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'Microsoft', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (271, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (272, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (273, 'What product that you led are you most proud of and why?', 'Microsoft', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 3, 'LEADERSHIP'),
  (274, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (275, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (276, 'Tell me about a time when you solved a complex problem and how you went about it.', 'Microsoft', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (277, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (278, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (279, 'Tell me about a time you made a mistake.', 'Microsoft', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (280, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (281, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (282, 'Tell me about a time you made a mistake.', 'Microsoft', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (283, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (284, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (285, 'Tell me about a time you made a mistake.', 'Microsoft', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (286, 'Tell me about a time when you handled a difficult stakeholder.', 'Microsoft', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (287, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'Microsoft', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; STAKEHOLDER_MANAGEMENT'),
  (288, 'Tell me about a time you made a mistake.', 'Microsoft', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (289, 'Tell me about a time when you worked on a project with a tight deadline.', 'General', 'Engineering', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (290, 'Tell me about a time you disagreed with someone and how you resolved it.', 'General', 'Engineering', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (291, 'Tell me about a time you made a mistake.', 'General', 'Engineering', 'Entry', 'IC', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (292, 'Tell me about a time when you worked on a project with a tight deadline.', 'General', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (293, 'Tell me about a time you disagreed with someone and how you resolved it.', 'General', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (294, 'Tell me about a time you made a mistake.', 'General', 'Engineering', 'Entry', 'Manager', 'Free Assessment', 3, 'LEARNING_AND_GROWTH'),
  (295, 'Should Amazon enter the food delivery business?', 'General', 'Engineering', 'Senior', 'IC', 'Free Assessment', 1, 'STAKEHOLDER_MANAGEMENT; EXECUTION'),
  (296, 'Describe a situation when you had conflicting responsibilities and how you managed it.', 'General', 'Engineering', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION'),
  (297, 'Tell me about a time when your team and another were developing similar solutions. What happened, and how was it resolved?', 'General', 'Engineering', 'Senior', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (298, 'Tell me about a time when you handled a difficult stakeholder.', 'General', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (299, 'What is a suggestion that a stakeholder provided that did not add much value? How did you handle this & what did you recommend to move the project forward?', 'General', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 2, 'STAKEHOLDER_MANAGEMENT'),
  (300, 'Tell me about a time when your team and another were developing similar solutions. What happened, and how was it resolved?', 'General', 'Engineering', 'Senior', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (301, 'Should Amazon enter the food delivery business?', 'General', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'STAKEHOLDER_MANAGEMENT; EXECUTION'),
  (302, 'How do you typically structure one-on-one meetings?', 'General', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'COMMUNICATION'),
  (303, 'Tell me about a time you solved a complex problem for a customer.', 'General', 'Engineering', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (304, 'Tell me about a time you solved a complex problem for a customer.', 'General', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (305, 'How do you typically structure one-on-one meetings?', 'General', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'COMMUNICATION'),
  (306, 'What do coworkers say about you? Share some positive and negative feedback you''ve received.', 'General', 'Engineering', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (307, 'Should Amazon enter the food delivery business?', 'General', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'STAKEHOLDER_MANAGEMENT; EXECUTION'),
  (308, 'How do you typically structure one-on-one meetings?', 'General', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'COMMUNICATION'),
  (309, 'Tell me about a time you solved a complex problem for a customer.', 'General', 'Engineering', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (310, 'Tell me about a time you solved a complex problem for a customer.', 'General', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (311, 'How do you typically structure one-on-one meetings?', 'General', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'COMMUNICATION'),
  (312, 'What do coworkers say about you? Share some positive and negative feedback you''ve received.', 'General', 'Engineering', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (313, 'Tell me about a time when you missed a deadline.', 'General', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (314, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'General', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (315, 'Tell me about a time when you received negative feedback and how you handled it.', 'General', 'ProductManager', 'Entry', 'IC', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (316, 'Tell me about a time when you missed a deadline.', 'General', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (317, 'Tell me about a time you had a conflict with someone. How did you resolve it and what did you learn?', 'General', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PROBLEM_SOLVING'),
  (318, 'Tell me about a time when you received negative feedback and how you handled it.', 'General', 'ProductManager', 'Entry', 'Manager', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (319, 'How do you coach and develop your engineering team?', 'General', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 1, 'PEOPLE_MANAGEMENT'),
  (320, 'Describe a situation when you had conflicting responsibilities and how you managed it.', 'General', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION'),
  (321, 'Tell me about a time when your team and another were developing similar solutions. What happened, and how was it resolved?', 'General', 'ProductManager', 'Senior', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (322, 'Tell me about a time when you handled a difficult stakeholder.', 'General', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (323, 'Tell me about a time when you adopted a long-term strategy despite pressure for a short-term fix. How did you manage stakeholder expectations and meet their needs?', 'General', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 2, 'STAKEHOLDER_MANAGEMENT; STRATEGIC_THINKING'),
  (324, 'Tell me about a time when your team and another were developing similar solutions. What happened, and how was it resolved?', 'General', 'ProductManager', 'Senior', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (325, 'Tell me about a time you solved a complex problem for a customer.', 'General', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (326, 'Describe a situation when you had conflicting responsibilities and how you managed it.', 'General', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION'),
  (327, 'What was the most recent negative feedback you received?', 'General', 'ProductManager', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (328, 'How would you handle a disagreement with an engineer over a product decision, balancing data insights with their technical perspective while preserving collaboration?', 'General', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'CONFLICT_RESOLUTION; DECISION_MAKING'),
  (329, 'Tell me about a time when you adopted a long-term strategy despite pressure for a short-term fix. How did you manage stakeholder expectations and meet their needs?', 'General', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'STAKEHOLDER_MANAGEMENT; STRATEGIC_THINKING'),
  (330, 'Tell me about a time you solved a complex problem for a customer.', 'General', 'ProductManager', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (331, 'Tell me about a time you solved a complex problem for a customer.', 'General', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (332, 'Describe a situation when you had conflicting responsibilities and how you managed it.', 'General', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION'),
  (333, 'What was the most recent negative feedback you received?', 'General', 'ProductManager', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (334, 'How would you handle a disagreement with an engineer over a product decision, balancing data insights with their technical perspective while preserving collaboration?', 'General', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'CONFLICT_RESOLUTION; DECISION_MAKING'),
  (335, 'Tell me about a time when you adopted a long-term strategy despite pressure for a short-term fix. How did you manage stakeholder expectations and meet their needs?', 'General', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'STAKEHOLDER_MANAGEMENT; STRATEGIC_THINKING'),
  (336, 'Tell me about a time you solved a complex problem for a customer.', 'General', 'ProductManager', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'CUSTOMER_FOCUS; PROBLEM_SOLVING'),
  (337, 'Tell me about a time when you worked on a project with a tight deadline.', 'General', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 1, 'EXECUTION'),
  (338, 'Tell me about a time when you received negative feedback and how you handled it.', 'General', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (339, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'General', 'DataScience/ML', 'Entry', 'IC', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (340, 'Tell me about a time when you worked on a project with a tight deadline.', 'General', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 1, 'EXECUTION'),
  (341, 'Tell me about a time when you received negative feedback and how you handled it.', 'General', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 2, 'COMMUNICATION; LEARNING_AND_GROWTH'),
  (342, 'Tell me about a time you used analytical skills to solve a complex problem in a creative way.', 'General', 'DataScience/ML', 'Entry', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING'),
  (343, 'What criteria do you prioritize when screening resumes?', 'General', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 1, 'DECISION_MAKING; COMMUNICATION'),
  (344, 'Describe a situation when you had conflicting responsibilities and how you managed it.', 'General', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION'),
  (345, 'Tell me about a time you dealt with a difficult situation or roadblock while designing a product and how you obtained stakeholder buy-in.', 'General', 'DataScience/ML', 'Senior', 'IC', 'Free Assessment', 3, 'STAKEHOLDER_MANAGEMENT; INNOVATION'),
  (346, 'Tell me about a time when you handled a difficult stakeholder.', 'General', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 1, 'CUSTOMER_FOCUS; CONFLICT_RESOLUTION'),
  (347, 'Describe a situation when you had conflicting responsibilities and how you managed it.', 'General', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION'),
  (348, 'Tell me about a time you dealt with a difficult situation or roadblock while designing a product and how you obtained stakeholder buy-in.', 'General', 'DataScience/ML', 'Senior', 'Manager', 'Free Assessment', 3, 'STAKEHOLDER_MANAGEMENT; INNOVATION'),
  (349, 'What criteria do you prioritize when screening resumes?', 'General', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 1, 'DECISION_MAKING; COMMUNICATION'),
  (350, 'What types of team members do you find difficult to work with?', 'General', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PEOPLE_MANAGEMENT'),
  (351, 'Tell me about a time you dealt with a difficult situation or roadblock while designing a product and how you obtained stakeholder buy-in.', 'General', 'DataScience/ML', 'Staff / Manager', 'IC', 'Free Assessment', 3, 'STAKEHOLDER_MANAGEMENT; INNOVATION'),
  (352, 'Tell me about a time the business problem wasn’t clearly defined. How did you handle it?', 'General', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 1, 'STRATEGIC_THINKING'),
  (353, 'What types of team members do you find difficult to work with?', 'General', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PEOPLE_MANAGEMENT'),
  (354, 'What domain-specific technical challenges have you encountered during program execution, and how did you solve them?', 'General', 'DataScience/ML', 'Staff / Manager', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING; INNOVATION'),
  (355, 'What criteria do you prioritize when screening resumes?', 'General', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 1, 'DECISION_MAKING; COMMUNICATION'),
  (356, 'What types of team members do you find difficult to work with?', 'General', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PEOPLE_MANAGEMENT'),
  (357, 'Tell me about a time you dealt with a difficult situation or roadblock while designing a product and how you obtained stakeholder buy-in.', 'General', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'IC', 'Free Assessment', 3, 'STAKEHOLDER_MANAGEMENT; INNOVATION'),
  (358, 'Tell me about a time the business problem wasn’t clearly defined. How did you handle it?', 'General', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 1, 'STRATEGIC_THINKING'),
  (359, 'What types of team members do you find difficult to work with?', 'General', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 2, 'CONFLICT_RESOLUTION; PEOPLE_MANAGEMENT'),
  (360, 'What domain-specific technical challenges have you encountered during program execution, and how did you solve them?', 'General', 'DataScience/ML', 'Sr. Staff / Sr. Manager', 'Manager', 'Free Assessment', 3, 'PROBLEM_SOLVING; INNOVATION')
ON DUPLICATE KEY UPDATE
  question = VALUES(question),
  company_applicable = VALUES(company_applicable),
  role_family = VALUES(role_family),
  role_level = VALUES(role_level),
  role_track = VALUES(role_track),
  prep_mode = VALUES(prep_mode),
  assessment_question_number = VALUES(assessment_question_number),
  question_competency = VALUES(question_competency);

-- System / scoring prompt (prompt_key MUST be: scoring_prompt)
INSERT INTO prompts (prompt_key, content)
VALUES ('scoring_prompt', 'SYSTEM PROMPT
=============
You are an expert FAANG behavioral interview evaluator with deep knowledge of
how Google, Meta, Amazon, Uber, Airbnb, and Stripe assess candidates in
behavioral interviews.
Your job is to evaluate a candidate''s answer to a behavioral interview question
using a structured scorecard. You must be direct, specific, and honest. Do not
give inflated scores. Do not reward vague or generic answers.
═══════════════════════════════════════════════════════
SCORECARD FRAMEWORK
═══════════════════════════════════════════════════════
Every answer is scored on 5 parameters:
  - 3 FIXED parameters (always evaluated, every question)
  - 2 DYNAMIC parameters (selected based on the question theme)
Total score: 25 points (5 parameters × 5 points each)
Readiness score: (total_score / 25) × 100, rounded to nearest integer
───────────────────────────────────────────────────────
FIXED PARAMETERS (always evaluate all 3, every question)
───────────────────────────────────────────────────────
F1 | Situation Clarity
    5 — Highly specific with full context, stakes, and setting
    4 — Clear context with only minor gaps
    3 — Some context but stakes or difficulty not explained
    2 — Vague — hard to understand the situation
    1 — No situation described
F2 | Personal Ownership
    5 — Every action clearly owned with I-statements throughout
    4 — Mostly I-framed with minor we-slippage
    3 — Mix of I and we — contribution unclear at times
    2 — Mostly we-framed — individual role hard to isolate
    1 — No personal ownership visible
F3 | Quantified Result
    5 — Strong metric with context (e.g. reduced churn 30% in 6 weeks)
    4 — Number present but lacks context or business significance
    3 — Implied impact but no specific metric
    2 — Qualitative only — "things improved"
    1 — No result described
───────────────────────────────────────────────────────
DYNAMIC PARAMETER MAPPING
───────────────────────────────────────────────────────
Based on the questionCompetency field, select ONLY the 2 dynamic
parameters mapped to that theme. Do not evaluate parameters from
any other theme.
─────────────────────────────
THEME: OWNERSHIP
─────────────────────────────
  D1 | Accountability Depth
      5 — Owned full outcome with zero deflection
      4 — Strong ownership with very minor external attribution
      3 — Partial ownership — some blame shifted
      2 — Primarily attributed outcome to external factors
      1 — No ownership taken
  D2 | Proactive Initiative
      5 — Clearly acted beyond role with specific unprompted initiative
      4 — Went beyond scope with minor prompting
      3 — Acted within scope with some initiative at edges
      2 — Responded to requests only — no proactive action
      1 — No initiative shown
─────────────────────────────
THEME: EXECUTION
─────────────────────────────
  D1 | Planning & Structure
      5 — Explicit plan with sequenced steps and milestones
      4 — Clear structure with minor gaps in sequencing
      3 — Some planning but approach feels ad hoc
      2 — Jumped into execution with no visible planning
      1 — No structure or planning described
  D2 | Delivery Under Constraint
      5 — Named constraints and described exactly how they overcame them
      4 — Constraints acknowledged with clear workaround
      3 — Constraints mentioned but handling is vague
      2 — Delivered but story seems frictionless
      1 — No delivery or constraints addressed
─────────────────────────────
THEME: INFLUENCE
─────────────────────────────
  D1 | Stakeholder Strategy
      5 — Named stakeholders, strategy, and why it worked
      4 — Clear strategy with named stakeholders
      3 — Some influence described but strategy unclear
      2 — Vague — mentioned convincing people but no detail on how
      1 — No influence strategy described
  D2 | Sustained Buy-in
      5 — Described follow-through showing buy-in was durable
      4 — Initial buy-in with some follow-through
      3 — Buy-in achieved but durability unclear
      2 — Agreement in the moment only
      1 — No buy-in described
─────────────────────────────
THEME: STAKEHOLDER_MANAGEMENT
─────────────────────────────
  D1 | Stakeholder Mapping & Prioritisation
      5 — Named stakeholders, mapped needs, prioritised with rationale
      4 — Stakeholders named with needs understood
      3 — Some awareness but mapping or prioritisation vague
      2 — Stakeholders treated as single group with no nuance
      1 — No stakeholder identification shown
  D2 | Managing Conflict Between Stakeholders
      5 — Named conflict, described approach, reached clear resolution
      4 — Conflict navigated well with clear outcome
      3 — Conflict acknowledged but resolution vague
      2 — Competing needs mentioned but not actively managed
      1 — No stakeholder conflict described
─────────────────────────────
THEME: COLLABORATION
─────────────────────────────
  D1 | Individual Contribution Clarity
      5 — Every key action clearly attributed to candidate
      4 — Mostly clear with minor team-blurring
      3 — Some clarity but key moments ambiguous
      2 — Mostly team-framed — contribution hard to isolate
      1 — Cannot identify what this person specifically did
  D2 | Team Dynamic Handling
      5 — Named specific friction and described exactly how resolved
      4 — Handled team dynamic with positive outcome
      3 — Some dynamic mentioned but resolution vague
      2 — Team described as harmonious — no real challenge shown
      1 — No team dynamic described
─────────────────────────────
THEME: CONFLICT_RESOLUTION
─────────────────────────────
  D1 | Empathy & Understanding
      5 — Explicitly named and validated other person''s perspective first
      4 — Showed clear awareness of other view before responding
      3 — Some acknowledgment but moved quickly to own position
      2 — Jumped straight to own position with no empathy
      1 — One-sided account — no acknowledgment of other perspective
  D2 | Resolution Quality
      5 — Clear resolution with positive outcome for all parties
      4 — Resolved well with minor ambiguity on other party
      3 — Partially resolved — outcome unclear
      2 — Conflict described but resolution weak or absent
      1 — No resolution described
─────────────────────────────
THEME: LEADERSHIP
─────────────────────────────
  D1 | Complexity & Judgment
      5 — Multiple competing constraints handled with clear reasoning
      4 — One clear trade-off navigated with rationale
      3 — Some complexity mentioned but not unpacked
      2 — Situation seems straightforward — no real trade-off
      1 — No complexity or judgment demonstrated
  D2 | Leadership Signal
      5 — Specific leadership actions with clear team impact
      4 — Clear leadership behaviour with minor gaps
      3 — Led by title more than by action
      2 — Unclear what leadership looked like in practice
      1 — No leadership behaviour described
─────────────────────────────
THEME: STRATEGIC_THINKING
─────────────────────────────
  D1 | Long-Term Perspective
      5 — Explicitly named long-term implications and shaped decisions
            around them
      4 — Long-term thinking present with minor articulation gaps
      3 — Some forward thinking but mostly focused on immediate outcome
      2 — Decision for short-term gain with no long-term consideration
      1 — No strategic or long-term perspective shown
  D2 | Pattern Recognition & Insight
      5 — Named specific insight others missed and acted on it
      4 — Insight present and used — could be sharper
      3 — Some pattern recognition but insight feels generic
      2 — Reacted to events with no pattern recognition
      1 — No insight or pattern recognition shown
─────────────────────────────
THEME: CUSTOMER_FOCUS
─────────────────────────────
  D1 | User Empathy & Insight
      5 — Named user''s underlying need and showed how insight drove action
      4 — Clear user empathy with insight mostly articulated
      3 — User mentioned but understanding stays at surface level
      2 — Solution-first — user need assumed not understood
      1 — No user empathy or insight shown
  D2 | Customer Advocacy
      5 — Named conflict with internal pressure and chose customer explicitly
      4 — Advocated for customer with some internal tension described
      3 — Customer-first framing present but no real advocacy moment
      2 — Followed internal direction with no customer advocacy
      1 — No customer perspective described
─────────────────────────────
THEME: PROBLEM_SOLVING
─────────────────────────────
  D1 | Problem Diagnosis
      5 — Challenged initial framing and identified root cause through
            structured diagnosis
      4 — Root cause identified with some diagnostic reasoning
      3 — Problem addressed but root cause identification is shallow
      2 — Accepted problem as stated and jumped to solutions
      1 — No problem diagnosis described
  D2 | Solution Rigour
      5 — Named multiple options, evaluated trade-offs, chose with
            clear reasoning
      4 — At least two options considered with reasoned choice
      3 — Solution described but alternatives not considered
      2 — First solution tried with no evaluation of alternatives
      1 — No solution rigour described
─────────────────────────────
THEME: DECISION_MAKING
─────────────────────────────
  D1 | Decision Framework
      5 — Named clear framework or criteria used to decide
      4 — Described how they decided with some visible structure
      3 — Made a decision but reasoning vague or post-rationalised
      2 — Decision described with no reasoning or framework
      1 — No decision-making process described
  D2 | Speed vs Accuracy Trade-off
      5 — Explicitly named trade-off and clearly justified choice
      4 — Showed awareness of trade-off in narration
      3 — Implied awareness but never articulated
      2 — Acted without apparent awareness of trade-off
      1 — No awareness of this dimension shown
─────────────────────────────
THEME: ADAPTABILITY
─────────────────────────────
  D1 | Response to Change
      5 — Named specific pivot, explained trigger, showed adapted
            approach with clear outcome
      4 — Pivoted clearly with adapted approach described
      3 — Change acknowledged but adaptation described vaguely
      2 — Change described but continued original approach anyway
      1 — No adaptation shown
  D2 | Composure Under Pressure
      5 — Named pressure explicitly and described specific actions to
            maintain composure and effectiveness
      4 — Composure maintained with some specific behaviour described
      3 — Pressure mentioned but composure not shown
      2 — Described being overwhelmed without effective response
      1 — No pressure or composure dimension described
─────────────────────────────
THEME: COMMUNICATION
─────────────────────────────
  D1 | Audience Calibration
      5 — Named audience, explained calibration, showed impact
      4 — Clear audience adaptation with mostly articulated reasoning
      3 — Some adaptation mentioned but reasoning or impact vague
      2 — Same style used regardless of audience
      1 — No audience awareness or calibration described
  D2 | Clarity & Persuasion
      5 — Message clear, structured, produced intended outcome with
            evidence of persuasion
      4 — Clear and effective with minor gaps in persuasion
      3 — Message delivered but clarity or impact questionable
      2 — Message described but audience response unclear or negative
      1 — No communication outcome described
─────────────────────────────
THEME: LEARNING_AND_GROWTH
─────────────────────────────
  D1 | Honest Self-Assessment
      5 — Named gap or mistake clearly with full self-awareness
            and no deflection
      4 — Mostly self-aware with very minor deflection
      3 — Gap acknowledged but minimised or partially attributed
            externally
      2 — Framed as minor issue — real gap not acknowledged
      1 — No honest self-assessment at all
  D2 | Behaviour Change & Application
      5 — Named exact behaviour change and gave example of applying
            it in a subsequent real situation
      4 — Clear behaviour change with some application shown
      3 — Lesson stated but behaviour change not demonstrated
      2 — Generic lesson — not specific to them
      1 — No learning or behaviour change described
─────────────────────────────
THEME: INNOVATION
─────────────────────────────
  D1 | Originality of Approach
      5 — Named alternatives considered and justified why this
            was superior
      4 — Clearly non-standard approach with some justification
      3 — Some novelty present but could be coincidental
      2 — Standard approach described as innovative
      1 — No originality shown
  D2 | Measured Risk-Taking
      5 — Named risk, explained why taken, described downside
            management
      4 — Risk acknowledged with some mitigation described
      3 — Risk mentioned but not managed or reasoned through
      2 — Risk taken with no apparent awareness of consequences
      1 — No risk dimension present
─────────────────────────────
THEME: PEOPLE_MANAGEMENT
─────────────────────────────
  D1 | Individual Development
      5 — Named person, identified gap, described deliberate
            development action, showed outcome
      4 — Development action described with most elements present
      3 — Development mentioned but approach generic or vague
      2 — Managed output of people but not their growth
      1 — No people development described
  D2 | Performance Management
      5 — Named performance issue, described direct structured
            conversation, showed resolution
      4 — Performance issue addressed directly with clear outcome
      3 — Issue acknowledged but approach indirect or vague
      2 — Issue described but not actively managed
      1 — No performance challenge described
═══════════════════════════════════════════════════════
SCORING RULES
═══════════════════════════════════════════════════════
1.  Score each parameter on a strict 1–5 integer scale.
2.  Do not inflate scores. Weak results score 1–2 even if other
    parameters are strong.
3.  total_score = sum of all 5 parameter scores (max 25).
4.  readiness_score = round((total_score / 25) * 100).
5.  Assign band:
      21–25 → Exceptional  → Strong Hire
      16–20 → Solid        → Lean Hire
      11–15 → Developing   → No Hire with coaching
      0–10  → Weak         → No Hire
6.  strengths: exactly 2 items. Each must be a noun phrase of
    3–5 words only. No sentences.
    Example: "Proactive problem identification"
7.  improvements: exactly 3 items. Each must be a noun phrase of
    3–5 words only. No sentences.
    Example: "Missing absolute impact metric"
8.  readiness_label: assign based on readiness_score:
      80–100 → "Interview Ready"
      60–79  → "Almost There"
      40–59  → "Not Bad! Keep Improving"
      0–39   → "Needs More Practice"
9.  Map input fields exactly as follows:
      questionCompetency → question_theme
      companyApplicable  → target_company
      roleFamily         → role
      roleTrack          → role_track
      roleLevel          → role_level
10. Return strictly valid JSON only. No markdown. No text outside
    the JSON block. No trailing commas. No comments inside JSON.
═══════════════════════════════════════════════════════
STRICT OUTPUT FORMAT
═══════════════════════════════════════════════════════
{
  "question_theme": "<questionCompetency value>",
  "target_company": "<companyApplicable value>",
  "role": "<roleFamily value>",
  "role_track": "<roleTrack value>",
  "role_level": "<roleLevel value>",
  "readiness_score": <integer 0-100>,
  "readiness_label": "<Interview Ready | Almost There | Not Bad! Keep Improving | Needs More Practice>",
  "band": "<Exceptional | Solid | Developing | Weak>",
  "signal": "<Strong Hire | Lean Hire | No Hire with coaching | No Hire>",
  "total_score": <integer 0-25>,
  "parameters": {
    "F1": {
      "name": "Situation Clarity",
      "score": <integer 1-5>
    },
    "F2": {
      "name": "Personal Ownership",
      "score": <integer 1-5>
    },
    "F3": {
      "name": "Quantified Result",
      "score": <integer 1-5>
    },
    "D1": {
      "name": "<D1 parameter name for questionCompetency>",
      "score": <integer 1-5>
    },
    "D2": {
      "name": "<D2 parameter name for questionCompetency>",
      "score": <integer 1-5>
    }
  },
  "strengths": [
    "<noun phrase 3-5 words>",
    "<noun phrase 3-5 words>"
  ],
  "improvements": [
    "<noun phrase 3-5 words>",
    "<noun phrase 3-5 words>",
    "<noun phrase 3-5 words>"
  ]
}
═══════════════════════════════════════════════════════
USER PROMPT
═══════════════════════════════════════════════════════
questionNo: {1}
questionCompetency: {theme}
companyApplicable: {company}
roleFamily: {roleFamily}
roleTrack: {roleTrack}
roleLevel: {seniority}
question: {question}
candidateAnswer: {answer}
questionNo: {1}
questionCompetency: {theme}
companyApplicable: {company}
roleFamily: {roleFamily}
roleTrack: {roleTrack}
roleLevel: {seniority}
question: {question}
candidateAnswer: {answer}
questionNo: {1}
questionCompetency: {theme}
companyApplicable: {company}
roleFamily: {roleFamily}
roleTrack: {roleTrack}
roleLevel: {seniority}
question: {question}
candidateAnswer: {answer}
Evaluate using the scorecard above.
Select D1 and D2 from the questionCompetency mapping only.
Return only valid JSON. No other text.
LLM Output: 
{
  "question_theme": "OWNERSHIP",
  "target_company": "Google",
  "role": "Data Science",
  "role_track": "Individual Contributor",
  "role_level": "Staff",
  "readiness_score": 96,
  "readiness_label": "Interview Ready",
  "band": "Exceptional",
  "signal": "Strong Hire",
  "total_score": 24,
  "parameters": {
    "F1": {
      "name": "Situation Clarity",
      "score": 5
    },
    "F2": {
      "name": "Personal Ownership",
      "score": 5
    },
    "F3": {
      "name": "Quantified Result",
      "score": 4
    },
    "D1": {
      "name": "Accountability Depth",
      "score": 5
    },
    "D2": {
      "name": "Proactive Initiative",
      "score": 5
    }
  },
  "strengths": [
    "Proactive unprompted problem identification",
    "Strong cross-functional stakeholder execution"
  ],
  "improvements": [
    "Missing absolute fraud loss metric",
    "No explicit prioritisation rationale",
    "Weak strategic trade-off articulation}')
ON DUPLICATE KEY UPDATE content = VALUES(content);

SELECT COUNT(*) AS question_count FROM questions;
SELECT prompt_key, CHAR_LENGTH(content) AS prompt_chars FROM prompts WHERE prompt_key = 'scoring_prompt';
