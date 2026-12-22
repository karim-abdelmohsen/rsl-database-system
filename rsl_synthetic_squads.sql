-- =====================================================================
-- RSL 2025/26 - SQUADS, CONTRACTS, TRANSFERS, STAFF  (MIXED: see tags)
-- [REAL]       club founded years (from general knowledge - double-check), squads, shirt numbers and transfers of Al-Ahli, Al-Hilal, Al-Nassr, Al-Ittihad (Wikipedia),
--              head coaches and the dates they were appointed (Wikipedia), club of each award winner.
-- [SYNTHETIC]  every other player (fictional names), birth dates, heights, shirt numbers, contract dates, salaries,
--              bonuses, release clauses, other clubs' transfers and fees.  Random but realistic. NOT real data.
-- Run AFTER rsl_schema.sql and rsl_data_2025_26.sql.
-- =====================================================================
BEGIN;
SET search_path TO rsl;

-- [REAL] founded years
UPDATE club SET founded_year = 1937 WHERE club_id = 1;  -- Al-Ahli
UPDATE club SET founded_year = 1945 WHERE club_id = 2;  -- Al-Ettifaq
UPDATE club SET founded_year = 1958 WHERE club_id = 3;  -- Al-Fateh
UPDATE club SET founded_year = 1954 WHERE club_id = 4;  -- Al-Fayha
UPDATE club SET founded_year = 1957 WHERE club_id = 5;  -- Al-Hazem
UPDATE club SET founded_year = 1957 WHERE club_id = 6;  -- Al-Hilal
UPDATE club SET founded_year = 1927 WHERE club_id = 7;  -- Al-Ittihad
UPDATE club SET founded_year = 1945 WHERE club_id = 8;  -- Al-Khaleej
UPDATE club SET founded_year = 1955 WHERE club_id = 11;  -- Al-Nassr
UPDATE club SET founded_year = 1967 WHERE club_id = 13;  -- Al-Qadsiah
UPDATE club SET founded_year = 1947 WHERE club_id = 15;  -- Al-Shabab
UPDATE club SET founded_year = 1956 WHERE club_id = 16;  -- Al-Taawoun
UPDATE club SET founded_year = 1972 WHERE club_id = 17;  -- Damac

-- new nationalities
INSERT INTO nationality (nationality_id, country_name) OVERRIDING SYSTEM VALUE VALUES
  (41, 'Algeria'),
  (42, 'Turkey'),
  (43, 'Ivory Coast'),
  (44, 'Serbia'),
  (45, 'Tunisia'),
  (46, 'Nigeria'),
  (47, 'Croatia'),
  (48, 'Albania'),
  (49, 'Mali'),
  (50, 'Ghana'),
  (51, 'Ecuador'),
  (52, 'Gambia'),
  (53, 'Luxembourg');

-- players: Al-Ahli squad + Carlos are real (no birth date/height); the rest are synthetic
INSERT INTO player (player_id, first_name, last_name, birth_date, position, height_cm, nationality_id) OVERRIDING SYSTEM VALUE VALUES
  (28, 'Abdulrahman', 'Al-Sanbi', '2001-03-13', 'Goalkeeper', 190, 1),
  (29, 'Abdullah', 'Abdoh', '1996-04-22', 'Goalkeeper', 189, 1),
  (30, 'Salman', 'Al-Jadani', '2003-12-08', 'Goalkeeper', 195, 1),
  (31, 'Zakaria', 'Hawsawi', '2001-07-12', 'Defender', 185, 1),
  (32, 'Roger', 'Ibañez', '1994-10-25', 'Defender', 183, 13),
  (33, 'Mohammed', 'Sulaiman', '2001-07-12', 'Defender', 191, 1),
  (34, 'Ali', 'Majrashi', '2004-05-08', 'Defender', 183, 1),
  (35, 'Merih', 'Demiral', '1995-02-22', 'Defender', 180, 42),
  (36, 'Mohammed', 'Abdulrahman', '2007-10-28', 'Defender', 186, 1),
  (37, 'Matteo', 'Dams', '2001-07-06', 'Defender', 189, 7),
  (38, 'Rayan', 'Hamed', '1992-01-02', 'Defender', 192, 1),
  (39, 'Yazan', 'Madani', '2004-08-06', 'Defender', 192, 1),
  (40, 'Saad', 'Balobaid', '1995-02-16', 'Defender', 191, 1),
  (41, 'Abdulelah', 'Al-Khaibari', '2004-08-12', 'Defender', 192, 1),
  (42, 'Valentin', 'Atangana', '1996-12-24', 'Midfielder', 184, 8),
  (43, 'Enzo', 'Millot', '1994-01-15', 'Midfielder', 168, 8),
  (44, 'Eid', 'Al-Muwallad', '1999-05-18', 'Forward', 173, 1),
  (45, 'Fahad', 'Al-Rashidi', '1998-10-22', 'Midfielder', 187, 1),
  (46, 'Matheus', 'Gonçalves', '1990-01-18', 'Midfielder', 175, 13),
  (47, 'Ibrahim', 'Azzam', '1997-03-05', 'Midfielder', 179, 1),
  (48, 'Yaseen', 'Al-Zubaidi', '2002-12-22', 'Midfielder', 180, 1),
  (49, 'Ziyad', 'Al-Johani', '1996-04-14', 'Midfielder', 187, 1),
  (50, 'Ziyad', 'Mallah', '1996-12-09', 'Midfielder', 169, 1),
  (51, 'Saleh', 'Aboulshamat', '2004-08-03', 'Midfielder', 168, 1),
  (52, 'Franck', 'Kessié', '1996-12-06', 'Midfielder', 186, 43),
  (53, 'Ramez', 'Al-Attar', '1997-10-28', 'Midfielder', 171, 1),
  (54, 'Ayman', 'Fallatah', '1999-11-05', 'Midfielder', 178, 1),
  (55, 'Riyad', 'Mahrez', '2005-11-02', 'Forward', 181, 41),
  (56, 'Firas', 'Al-Buraikan', '1993-10-18', 'Forward', 171, 1),
  (57, 'Galeno', NULL, '1999-04-07', 'Forward', 189, 13),
  (58, 'Ricardo', 'Mathias', '1993-08-09', 'Forward', 192, 13),
  (59, 'Carlos', NULL, '2000-03-20', 'Forward', 186, 13),
  (60, 'Nawaf', 'Al-Aqidi', '1988-04-10', 'Goalkeeper', 192, 1),
  (61, 'Raghed', 'Al-Najjar', '2000-03-01', 'Goalkeeper', 195, 1),
  (62, 'Mubarak', 'Al-Buainain', '1999-07-05', 'Goalkeeper', 197, 1),
  (63, 'Sultan', 'Al-Ghannam', '1992-05-22', 'Defender', 175, 1),
  (64, 'Mohamed', 'Simakan', '1993-04-27', 'Defender', 190, 8),
  (65, 'Nader', 'Al-Sharari', '1994-11-24', 'Defender', 186, 1),
  (66, 'Abdulelah', 'Al-Amri', '2000-05-24', 'Defender', 187, 1),
  (67, 'Nawaf', 'Boushal', '2002-05-01', 'Defender', 177, 1),
  (68, 'Iñigo', 'Martínez', '1991-09-13', 'Defender', 189, 21),
  (69, 'Awad', 'Aman', '2005-10-01', 'Midfielder', 168, 1),
  (70, 'Salem', 'Al-Najdi', '2004-07-15', 'Defender', 178, 1),
  (71, 'Saad', 'Al-Nasser', '2005-09-25', 'Defender', 185, 1),
  (72, 'Marcelo', 'Brozović', '2002-03-28', 'Midfielder', 171, 47),
  (73, 'Abdullah', 'Al-Khaibari', '2000-07-16', 'Midfielder', 181, 1),
  (74, 'Abdulmalik', 'Al-Jaber', '1996-02-04', 'Midfielder', 185, 1),
  (75, 'Ali', 'Al-Hassan', '1997-09-02', 'Midfielder', 185, 1),
  (76, 'Ângelo', 'Gabriel', '1997-05-28', 'Forward', 170, 13),
  (77, 'Ayman', 'Yahya', '1999-09-24', 'Midfielder', 179, 1),
  (78, 'Abdulrahman', 'Ghareeb', '2007-10-03', 'Forward', 179, 1),
  (79, 'Rakan', 'Al-Ghamdi', '1999-05-21', 'Midfielder', 177, 1),
  (80, 'Wesley', NULL, '1990-01-26', 'Midfielder', 173, 13),
  (81, 'Sadio', 'Mané', '2007-12-01', 'Forward', 186, 11),
  (82, 'Mohammed', 'Maran', '1994-03-28', 'Forward', 171, 1),
  (83, 'Kingsley', 'Coman', '2003-04-10', 'Forward', 174, 8),
  (84, 'Saad', 'Haqawi', '1999-03-14', 'Forward', 188, 1),
  (85, 'Haroune', 'Camara', '2000-01-23', 'Forward', 172, 1),
  (86, 'Predrag', 'Rajković', '2005-03-11', 'Goalkeeper', 192, 44),
  (87, 'Hamed', 'Al-Shanqiti', '1995-10-18', 'Goalkeeper', 195, 1),
  (88, 'Mohammed', 'Al-Absi', '1989-06-24', 'Goalkeeper', 198, 1),
  (89, 'Osama', 'Al-Mermesh', '2000-09-16', 'Goalkeeper', 192, 1),
  (90, 'Jan-Carlo', 'Simić', '2005-08-15', 'Defender', 178, 44),
  (91, 'Saad', 'Al Mousa', '2005-02-01', 'Defender', 185, 1),
  (92, 'Mario', 'Mitaj', '2001-10-01', 'Defender', 181, 48),
  (93, 'Muhannad', 'Al-Shanqeeti', '2007-02-19', 'Defender', 181, 1),
  (94, 'Hassan', 'Kadesh', '2006-05-01', 'Defender', 188, 1),
  (95, 'Ahmed', 'Sharahili', '2000-04-14', 'Defender', 175, 1),
  (96, 'Ahmed', 'Al-Julaydan', '2005-12-07', 'Defender', 178, 1),
  (97, 'Fawaz', 'Al-Sqoor', '1996-04-24', 'Defender', 185, 1),
  (98, 'Muath', 'Faqeehi', '1992-08-07', 'Defender', 181, 1),
  (99, 'Mohammed', 'Barnawi', '1990-07-13', 'Defender', 177, 1),
  (100, 'Yaseen', 'Al-Jaber', '1992-09-27', 'Defender', 188, 1),
  (101, 'N''Golo', 'Kanté', '1994-08-24', 'Midfielder', 179, 8),
  (102, 'Fabinho', NULL, '2007-05-18', 'Midfielder', 180, 13),
  (103, 'Houssem', 'Aouar', '1997-03-03', 'Midfielder', 172, 41),
  (104, 'Awad', 'Al-Nashri', '1995-06-02', 'Midfielder', 168, 1),
  (105, 'Faisal', 'Al-Ghamdi', '1994-03-17', 'Midfielder', 178, 1),
  (106, 'Mahamadou', 'Doumbia', '1998-04-16', 'Midfielder', 179, 49),
  (107, 'Abdulaziz', 'Al-Bishi', '2005-05-19', 'Midfielder', 179, 1),
  (108, 'Abdulrahman', 'Al-Aboud', '1990-03-04', 'Midfielder', 173, 1),
  (109, 'Ahmed', 'Al-Ghamdi', '1994-10-05', 'Midfielder', 184, 1),
  (110, 'Mohammed', 'Fallatah', '1995-11-07', 'Midfielder', 179, 1),
  (111, 'Hamed', 'Al-Ghamdi', '2005-09-20', 'Midfielder', 180, 1),
  (112, 'Unai', 'Hernández', '2007-03-08', 'Midfielder', 188, 21),
  (113, 'Saleh', 'Al-Shehri', '2000-04-28', 'Forward', 175, 1),
  (114, 'Moussa', 'Diaby', '2003-06-02', 'Forward', 177, 8),
  (115, 'Steven', 'Bergwijn', '2003-08-02', 'Forward', 187, 10),
  (116, 'Roger', 'Fernandes', '1993-04-26', 'Forward', 183, 2),
  (117, 'Ahmed', 'Al-Kassar', '2003-04-27', 'Goalkeeper', 190, 1),
  (118, 'Abdullah', 'Al-Muhaisen', '2000-12-23', 'Goalkeeper', 193, 1),
  (119, 'Meshari', 'Sunyur', '2002-08-07', 'Goalkeeper', 189, 1),
  (120, 'Mohammed', 'Al-Ibrahim', '1992-03-12', 'Goalkeeper', 187, 1),
  (121, 'Jehad', 'Thakri', '2006-11-21', 'Defender', 175, 1),
  (122, 'Nacho', NULL, '2001-08-02', 'Defender', 176, 21),
  (123, 'Yasser', 'Al-Shahrani', '1999-10-02', 'Defender', 181, 1),
  (124, 'Gastón', 'Álvarez', '2004-01-17', 'Defender', 181, 35),
  (125, 'Alejandro', 'Vergaz', '2003-05-20', 'Defender', 184, 21),
  (126, 'Qassem', 'Lajami', '1993-06-12', 'Defender', 186, 1),
  (127, 'Mohammed', 'Al-Thani', '1994-06-20', 'Defender', 190, 1),
  (128, 'Julian', 'Weigl', '1993-05-01', 'Midfielder', 183, 17),
  (129, 'Turki', 'Al-Ammar', '1995-01-10', 'Midfielder', 169, 1),
  (130, 'Nahitan', 'Nández', '2006-09-16', 'Midfielder', 187, 35),
  (131, 'Ali', 'Hazazi', '2000-04-13', 'Midfielder', 182, 1),
  (132, 'Hussain', 'Al-Qahtani', '2000-02-02', 'Midfielder', 180, 1),
  (133, 'Gabriel', 'Carvalho', '1999-09-15', 'Midfielder', 176, 13),
  (134, 'Christopher', 'Bonsu Baah', '2006-03-25', 'Forward', 170, 50),
  (135, 'Otávio', NULL, '1991-05-08', 'Midfielder', 184, 2),
  (136, 'Eyad', 'Housa', '1996-03-05', 'Midfielder', 188, 1),
  (137, 'Ibrahim', 'Mahnashi', '1997-02-20', 'Midfielder', 174, 1),
  (138, 'Saif', 'Rashad', '1991-03-14', 'Midfielder', 171, 1),
  (139, 'Cameron', 'Puertas', '2007-04-10', 'Midfielder', 183, 21),
  (140, 'Miguel', 'Carvalho', '2005-03-05', 'Midfielder', 185, 21),
  (141, 'Abdullah', 'Al-Salem', '2007-08-22', 'Forward', 170, 1),
  (142, 'Haitham', 'Asiri', '1993-05-13', 'Forward', 192, 1),
  (143, 'Abdulaziz', 'Al-Othman', '2003-01-19', 'Forward', 183, 1),
  (144, 'Mailson', NULL, '1988-04-28', 'Goalkeeper', 193, 13),
  (145, 'Abdulquddus', 'Atiah', '1992-05-28', 'Goalkeeper', 185, 1),
  (146, 'Abdulrahman', 'Al-Senaid', '1997-07-08', 'Goalkeeper', 196, 1),
  (147, 'Meshal', 'Al-Alaeli', '1997-12-07', 'Defender', 187, 1),
  (148, 'Andrei', 'Girotto', '2007-03-04', 'Defender', 187, 13),
  (149, 'Mohammed', 'Mahzari', '1993-04-01', 'Defender', 192, 1),
  (150, 'Waleed', 'Al-Ahmed', '1999-10-17', 'Defender', 184, 1),
  (151, 'Moustapha', 'Sémbène', '1992-06-15', 'Defender', 183, 11),
  (152, 'Ibrahim', 'Al-Shoeil', '2006-07-26', 'Defender', 190, 1),
  (153, 'Muteb', 'Al-Mufarrij', '2004-08-20', 'Defender', 184, 1),
  (154, 'Mohammed', 'Al-Dossari', '1997-04-06', 'Defender', 175, 1),
  (155, 'Bassam', 'Al-Hurayji', '1997-04-19', 'Defender', 177, 1),
  (156, 'Renné', 'Rivas', '2005-01-09', 'Defender', 184, 19),
  (157, 'Fahad', 'Al-Jumayah', '1993-06-12', 'Defender', 186, 1),
  (158, 'Victor', 'Hugo', '2007-08-20', 'Midfielder', 179, 13),
  (159, 'Mohammed', 'Al-Kuwaykibi', '1999-02-17', 'Forward', 175, 1),
  (160, 'Flávio', 'Medeiros', '2006-02-05', 'Midfielder', 182, 13),
  (161, 'Angelo', 'Fulgini', '1998-04-12', 'Midfielder', 177, 8),
  (162, 'Mohammed', 'Al-Aqel', '1998-02-13', 'Midfielder', 180, 1),
  (163, 'Aschraf', 'El Mahdioui', '2000-12-17', 'Midfielder', 168, 10),
  (164, 'Turki', 'Al-Shaifan', '2005-03-28', 'Midfielder', 178, 1),
  (165, 'Ahmed', 'Bahusayn', '2004-02-16', 'Midfielder', 173, 1),
  (166, 'Nawaf', 'Al-Hawairy', '2000-06-03', 'Midfielder', 180, 1),
  (167, 'Abdulmalik', 'Al-Marwani', '1992-08-27', 'Midfielder', 186, 1),
  (168, 'Abdulelah', 'Hawsawi', '1994-12-19', 'Midfielder', 175, 1),
  (169, 'Romain', 'Faivre', '2001-07-11', 'Midfielder', 169, 8),
  (170, 'Abdulfattah', 'Adam', '1995-02-08', 'Forward', 175, 1),
  (171, 'Cristhoper', 'Zambrano', '2006-08-14', 'Forward', 179, 51),
  (172, 'Musa', 'Barrow', '2004-08-07', 'Forward', 190, 52),
  (173, 'Anthony', 'Moris', '1989-04-25', 'Goalkeeper', 186, 53),
  (174, 'Marwan', 'Al-Haidari', '1995-05-26', 'Goalkeeper', 191, 1),
  (175, 'Mohammed', 'Al-Ghanem', '2001-12-07', 'Goalkeeper', 192, 1),
  (176, 'Mohammed', 'Al-Khabrani', '1998-07-15', 'Defender', 186, 1),
  (177, 'Bart', 'Schenkeveld', '1996-02-22', 'Defender', 183, 10),
  (178, 'Pedro', 'Rebocho', '2002-11-25', 'Defender', 180, 2),
  (179, 'Ahmed', 'Assiri', '1992-04-23', 'Defender', 175, 1),
  (180, 'Abdullah', 'Al-Hafith', '1996-09-18', 'Defender', 179, 1),
  (181, 'Arif', 'Al Haydar', '1995-10-13', 'Defender', 187, 1),
  (182, 'Raed', 'Al-Shanqiti', '1995-04-26', 'Defender', 187, 1),
  (183, 'Hamad', 'Al-Jayzani', '1999-07-26', 'Defender', 192, 1),
  (184, 'Bandar', 'Nasser', '2006-08-02', 'Defender', 183, 1),
  (185, 'Saeed', 'Al Hamsal', '1990-08-10', 'Defender', 177, 1),
  (186, 'Ali', 'Al-Shaafi', '1991-04-12', 'Defender', 174, 1),
  (187, 'Theyab', 'Absa', '1991-02-22', 'Defender', 192, 1),
  (188, 'Abdoulie', 'Mboge', '1992-11-28', 'Midfielder', 188, 52),
  (189, 'Georgios', 'Masouras', '2006-03-14', 'Forward', 174, 15),
  (190, 'Paolo', 'Fernandes', '1993-12-24', 'Midfielder', 173, 21),
  (191, 'Majed', 'Kanabah', '1993-05-24', 'Midfielder', 179, 1),
  (192, 'Mansour', 'Hamzi', '2006-05-21', 'Midfielder', 188, 1),
  (193, 'Bader', 'Munshi', '1991-06-12', 'Midfielder', 179, 1),
  (194, 'Mohammed', 'Al-Abdullah', '2006-10-14', 'Midfielder', 176, 1),
  (195, 'Hussain', 'Al-Eisa', '1996-10-20', 'Midfielder', 168, 1),
  (196, 'Dimitrios', 'Kourbelis', '2001-09-12', 'Midfielder', 172, 15),
  (197, 'Rakan', 'Al-Kaabi', '1997-09-09', 'Midfielder', 186, 1),
  (198, 'Saleh', 'Al-Amri', '1997-05-06', 'Midfielder', 174, 1),
  (199, 'Ali', 'Abdulraouf', '2004-06-05', 'Forward', 175, 1),
  (200, 'Abdullah', 'Al-Zaynaldeen', '1994-09-07', 'Forward', 191, 1),
  (201, 'Hussain', 'Al-Sultan', '2003-01-11', 'Forward', 192, 1),
  (202, 'Abdulmajeed', 'Al-Khathami', '2004-10-15', 'Forward', 181, 1),
  (203, 'Mohammed', 'Al-Rubaie', '1994-03-23', 'Goalkeeper', 187, 1),
  (204, 'Mathieu', 'Patouillet', '2000-01-10', 'Goalkeeper', 197, 8),
  (205, 'Ahmed', 'Abu Rasen', '1994-04-23', 'Goalkeeper', 191, 1),
  (206, 'Rayan', 'Al-Dossary', '2001-01-18', 'Goalkeeper', 188, 1),
  (207, 'Kalidou', 'Koulibaly', '2007-05-28', 'Defender', 177, 11),
  (208, 'Yusuf', 'Akçiçek', '2003-08-15', 'Defender', 181, 42),
  (209, 'Ali', 'Al-Bulaihi', '2007-08-07', 'Defender', 184, 1),
  (210, 'Moteb', 'Al-Harbi', '1993-08-27', 'Defender', 177, 1),
  (211, 'Pablo', 'Marí', '1997-07-27', 'Defender', 186, 21),
  (212, 'Rayan', 'Al-Ghamdi', '2002-05-22', 'Defender', 190, 1),
  (213, 'Saud', 'Haroun', '1995-04-28', 'Defender', 181, 1),
  (214, 'Saad', 'Al-Mutairi', '2007-03-05', 'Defender', 174, 1),
  (215, 'Meshal', 'Al-Dawood', '1991-08-21', 'Defender', 182, 1),
  (216, 'Ali', 'Lajami', '1993-01-03', 'Defender', 188, 1),
  (217, 'Hassan', 'Al-Tambakti', '2001-02-27', 'Defender', 192, 1),
  (218, 'Hamad', 'Al-Yami', '1995-01-16', 'Defender', 182, 1),
  (219, 'João', 'Cancelo', '2004-08-25', 'Defender', 184, 2),
  (220, 'Abdulkarim', 'Darisi', '1994-03-22', 'Midfielder', 178, 1),
  (221, 'Nasser', 'Al-Dawsari', '2007-07-27', 'Midfielder', 179, 1),
  (222, 'Murad', 'Hawsawi', '2005-11-27', 'Midfielder', 171, 1),
  (223, 'Sergej', 'Milinković-Savić', '2001-06-26', 'Midfielder', 172, 44),
  (224, 'Sultan', 'Mandash', '1990-09-06', 'Midfielder', 180, 1),
  (225, 'Mohamed', 'Kanno', '2004-12-18', 'Midfielder', 187, 1),
  (226, 'Salem', 'Al-Dawsari', '2007-11-14', 'Forward', 178, 1),
  (227, 'Abdullah', 'Al-Zaid', '2001-12-16', 'Midfielder', 174, 1),
  (228, 'Mohammed', 'Al-Zaid', '1996-07-21', 'Midfielder', 172, 1),
  (229, 'Abdulaziz', 'Hadhood', '1990-04-11', 'Midfielder', 174, 1),
  (230, 'Suhayb', 'Al-Zaid', '2003-06-02', 'Midfielder', 170, 1),
  (231, 'Kaio', 'César', '1992-07-23', 'Midfielder', 179, 13),
  (232, 'Mohammed', 'Al-Qahtani', '1992-03-28', 'Midfielder', 188, 1),
  (233, 'Darwin', 'Núñez', '2000-02-12', 'Forward', 184, 35),
  (234, 'Marcos', 'Leonardo', '2003-06-12', 'Forward', 174, 13),
  (235, 'Malcom', NULL, '1999-02-21', 'Forward', 187, 13),
  (236, 'Saïmon', 'Bouabré', '1996-10-19', 'Forward', 180, 8),
  (237, 'Mohamed', 'Kader Meïté', '1997-09-15', 'Forward', 179, 8),
  (238, 'Abdullah', 'Radif', '2002-04-25', 'Forward', 172, 1),
  (239, 'Abdullah', 'Al-Hamdan', '2005-10-28', 'Forward', 191, 1),
  (240, 'Abdulellah', 'Al-Malki', '1993-12-09', 'Midfielder', 173, 1),
  (241, 'Raed', 'Al-Sulami', '1998-10-20', 'Goalkeeper', 193, 1),
  (242, 'Mazen', 'Sindi', '1991-04-01', 'Goalkeeper', 194, 1),
  (243, 'Uroš', 'Jovanović', '2008-11-16', 'Defender', 185, 44),
  (244, 'Luka', 'Nikolić', '1992-11-03', 'Defender', 185, 44),
  (245, 'Kelechi', 'Eze', '2004-11-23', 'Defender', 184, 46),
  (246, 'Hakim', 'Lahlou', '2006-07-19', 'Defender', 192, 12),
  (247, 'Sultan', 'Al-Bishi', '1989-08-13', 'Defender', 191, 1),
  (248, 'Mamadou', 'Diop', '1992-01-19', 'Defender', 182, 11),
  (249, 'Salem', 'Al-Najjar', '2005-12-20', 'Defender', 188, 1),
  (250, 'Hatem', 'Al-Fehaid', '2005-11-23', 'Defender', 189, 1),
  (251, 'Anas', 'Al-Anazi', '1999-09-26', 'Midfielder', 186, 1),
  (252, 'Mansour', 'Al-Bishi', '1999-05-01', 'Midfielder', 171, 1),
  (253, 'Camilo', 'Murillo', '1997-04-09', 'Midfielder', 185, 5),
  (254, 'Fawaz', 'Al-Asmari', '1995-09-22', 'Midfielder', 171, 1),
  (255, 'Rayan', 'Al-Subaie', '2005-08-23', 'Midfielder', 186, 1),
  (256, 'Abdulaziz', 'Al-Malki', '1995-12-16', 'Midfielder', 172, 1),
  (257, 'Ibrahim', 'Al-Fehaid', '1997-02-07', 'Midfielder', 183, 1),
  (258, 'Faisal', 'Al-Malki', '2006-01-15', 'Forward', 190, 1),
  (259, 'Anas', 'Al-Sahafi', '1989-04-08', 'Forward', 175, 1),
  (260, 'Fahad', 'Bakhsh', '1997-03-01', 'Forward', 182, 1),
  (261, 'Moath', 'Al-Najjar', '1991-04-16', 'Forward', 190, 1),
  (262, 'Khalid', 'Al-Thagafi', '2006-07-22', 'Forward', 177, 1),
  (263, 'Ziyad', 'Al-Asmari', '1993-03-17', 'Goalkeeper', 197, 1),
  (264, 'Abdullah', 'Al-Dosari', '2003-01-27', 'Goalkeeper', 190, 1),
  (265, 'Mohammed', 'Al-Ghamdi', '1995-11-10', 'Goalkeeper', 192, 1),
  (266, 'Miguel', 'Lopes', '1989-03-05', 'Defender', 191, 2),
  (267, 'Duván', 'Valencia', '2001-11-23', 'Defender', 177, 5),
  (268, 'Fahad', 'Al-Zahrani', '2007-11-18', 'Defender', 176, 1),
  (269, 'Ali', 'Al-Yami', '2004-11-17', 'Defender', 181, 1),
  (270, 'Sami', 'Al-Fehaid', '2003-11-28', 'Defender', 180, 1),
  (271, 'Nuno', 'Mendes', '1997-03-09', 'Defender', 189, 2),
  (272, 'Waleed', 'Al-Shammari', '2003-06-17', 'Defender', 190, 1),
  (273, 'Samuel', 'Eze', '2002-04-01', 'Defender', 177, 46),
  (274, 'Hassan', 'Al-Bishi', '2008-06-28', 'Midfielder', 175, 1),
  (275, 'Fares', 'Sliti', '2005-10-23', 'Midfielder', 178, 45),
  (276, 'Ahmed', 'Al-Maliki', '1990-05-22', 'Midfielder', 187, 1),
  (277, 'Nemanja', 'Ilić', '2005-11-02', 'Midfielder', 181, 44),
  (278, 'Hamad', 'Al-Sulami', '1992-06-09', 'Midfielder', 188, 1),
  (279, 'Rayan', 'Al-Sahafi', '2003-05-09', 'Midfielder', 172, 1),
  (280, 'Marko', 'Jovanović', '2005-04-01', 'Midfielder', 179, 44),
  (281, 'Hakim', 'Alaoui', '1989-11-21', 'Midfielder', 171, 12),
  (282, 'Mansour', 'Al-Subaie', '1989-08-14', 'Forward', 175, 1),
  (283, 'Bader', 'Al-Obaid', '1996-05-27', 'Forward', 183, 1),
  (284, 'Salem', 'Al-Khaldi', '2008-05-23', 'Forward', 182, 1),
  (285, 'Rayan', 'Al-Khaldi', '1999-07-11', 'Forward', 190, 1),
  (286, 'Mohammed', 'Al-Jehani', '2002-09-02', 'Forward', 175, 1),
  (287, 'Sultan', 'Al-Dosari', '2001-09-12', 'Goalkeeper', 194, 1),
  (288, 'Ziyad', 'Al-Ghamdi', '2001-06-14', 'Goalkeeper', 191, 1),
  (289, 'Waleed', 'Al-Balawi', '2001-03-18', 'Goalkeeper', 185, 1),
  (290, 'Anas', 'Al-Balawi', '1996-05-26', 'Defender', 179, 1),
  (291, 'Vitor', 'Carvalho', '1995-05-11', 'Defender', 179, 13),
  (292, 'Turki', 'Sindi', '1991-01-21', 'Defender', 191, 1),
  (293, 'Hassan', 'Al-Sulami', '1998-01-22', 'Defender', 175, 1),
  (294, 'Nasser', 'Al-Yami', '2001-11-17', 'Defender', 179, 1),
  (295, 'Mansour', 'Al-Najjar', '2001-09-27', 'Defender', 183, 1),
  (296, 'Facundo', 'Herrera', '1994-09-26', 'Defender', 190, 16),
  (297, 'Ziyad', 'Al-Zahrani', '1995-03-16', 'Defender', 175, 1),
  (298, 'Sami', 'Al-Najjar', '2007-11-06', 'Midfielder', 172, 1),
  (299, 'Kelechi', 'Adeyemi', '2008-09-07', 'Midfielder', 188, 46),
  (300, 'Felipe', 'Ribeiro', '1992-02-03', 'Midfielder', 174, 13),
  (301, 'Hassan', 'Al-Jehani', '1999-01-24', 'Midfielder', 188, 1),
  (302, 'Ali', 'Al-Shehri', '1999-09-10', 'Midfielder', 181, 1),
  (303, 'Ibrahima', 'Gueye', '1989-11-16', 'Midfielder', 183, 11),
  (304, 'Emeka', 'Okonkwo', '2003-06-18', 'Midfielder', 174, 46),
  (305, 'João', 'Pinto', '1997-05-07', 'Forward', 189, 2),
  (306, 'Andrés', 'Cuesta', '1998-08-04', 'Forward', 174, 5),
  (307, 'Talal', 'Al-Anazi', '2005-06-16', 'Forward', 187, 1),
  (308, 'Sultan', 'Al-Jehani', '1997-11-27', 'Forward', 186, 1),
  (309, 'Omar', 'Al-Qahtani', '2006-08-25', 'Forward', 181, 1),
  (310, 'Yasser', 'Al-Shehri', '1992-09-18', 'Goalkeeper', 190, 1),
  (311, 'Moath', 'Al-Rashidi', '2000-04-26', 'Goalkeeper', 192, 1),
  (312, 'Omar', 'Bakhsh', '1992-10-13', 'Goalkeeper', 188, 1),
  (313, 'Andrés', 'Valencia', '1998-02-11', 'Defender', 183, 5),
  (314, 'Yazeed', 'Al-Anazi', '1991-11-09', 'Defender', 182, 1),
  (315, 'Julien', 'Fontaine', '1990-08-21', 'Defender', 187, 8),
  (316, 'Kelechi', 'Balogun', '2005-11-25', 'Defender', 190, 46),
  (317, 'Anas', 'Al-Asmari', '1995-06-21', 'Defender', 185, 1),
  (318, 'Idrissa', 'Ndiaye', '2000-09-23', 'Defender', 183, 11),
  (319, 'Jhon', 'Valencia', '1993-06-01', 'Defender', 176, 5),
  (320, 'Sultan', 'Al-Balawi', '1998-01-25', 'Defender', 181, 1),
  (321, 'Raed', 'Al-Anazi', '2006-09-23', 'Midfielder', 176, 1),
  (322, 'Faisal', 'Al-Subaie', '1994-04-20', 'Midfielder', 175, 1),
  (323, 'Turki', 'Al-Maliki', '1992-11-19', 'Midfielder', 187, 1),
  (324, 'Vitor', 'Ribeiro', '2003-09-24', 'Midfielder', 186, 13),
  (325, 'Hatem', 'Al-Balawi', '1998-06-11', 'Midfielder', 185, 1),
  (326, 'Zakaria', 'Haddad', '1993-03-01', 'Midfielder', 185, 12),
  (327, 'Abdulaziz', 'Sindi', '2002-06-09', 'Midfielder', 186, 1),
  (328, 'Mansour', 'Al-Shammari', '1990-01-27', 'Midfielder', 183, 1),
  (329, 'Raed', 'Al-Balawi', '1993-10-03', 'Forward', 188, 1),
  (330, 'Meshari', 'Al-Yami', '1998-06-06', 'Forward', 174, 1),
  (331, 'Hamad', 'Bakhsh', '1992-09-28', 'Forward', 184, 1),
  (332, 'Fawaz', 'Al-Mutairi', '1995-09-28', 'Forward', 188, 1),
  (333, 'Santiago', 'Acosta', '2004-09-22', 'Forward', 182, 16),
  (334, 'Mansour', 'Al-Jehani', '2001-10-18', 'Goalkeeper', 196, 1),
  (335, 'Faisal', 'Al-Otaibi', '2004-05-26', 'Goalkeeper', 189, 1),
  (336, 'Hamad', 'Al-Otaibi', '1988-12-12', 'Goalkeeper', 187, 1),
  (337, 'Hamad', 'Al-Najjar', '2003-11-05', 'Defender', 188, 1),
  (338, 'Moath', 'Al-Sahafi', '2008-05-08', 'Defender', 191, 1),
  (339, 'Chidi', 'Balogun', '2004-06-05', 'Defender', 191, 46),
  (340, 'Lucas', 'Santos', '1990-12-23', 'Defender', 183, 13),
  (341, 'Rafael', 'Carvalho', '2006-07-22', 'Defender', 188, 13),
  (342, 'Yanis', 'Girard', '2002-06-06', 'Defender', 192, 8),
  (343, 'Saleh', 'Al-Khaldi', '1994-06-23', 'Defender', 181, 1),
  (344, 'Yazeed', 'Al-Sahafi', '1989-08-03', 'Defender', 181, 1),
  (345, 'Sultan', 'Bakhsh', '1997-12-22', 'Midfielder', 175, 1),
  (346, 'Franco', 'Medina', '1995-01-18', 'Midfielder', 174, 16),
  (347, 'Ibrahim', 'Al-Shammari', '1996-01-16', 'Midfielder', 186, 1),
  (348, 'Ibrahim', 'Sindi', '1993-03-04', 'Midfielder', 174, 1),
  (349, 'Omar', 'Al-Malki', '1989-11-19', 'Midfielder', 171, 1),
  (350, 'Mazen', 'Al-Subaie', '2006-08-15', 'Midfielder', 181, 1),
  (351, 'Sami', 'Sindi', '2000-05-02', 'Midfielder', 172, 1),
  (352, 'Saud', 'Al-Asmari', '1990-02-13', 'Forward', 192, 1),
  (353, 'Fawaz', 'Al-Thagafi', '1991-01-05', 'Forward', 182, 1),
  (354, 'Nuno', 'Gomes', '1991-05-01', 'Forward', 173, 2),
  (355, 'Saud', 'Bakhsh', '1998-12-05', 'Forward', 181, 1),
  (356, 'Nasser', 'Al-Subaie', '2001-07-08', 'Forward', 188, 1),
  (357, 'Meshari', 'Al-Bishi', '1990-04-20', 'Goalkeeper', 187, 1),
  (358, 'Sultan', 'Al-Maliki', '1993-08-17', 'Goalkeeper', 185, 1),
  (359, 'Ahmed', 'Al-Rashidi', '1989-08-26', 'Goalkeeper', 187, 1),
  (360, 'Idrissa', 'Fall', '1997-10-28', 'Defender', 191, 11),
  (361, 'Chidi', 'Okonkwo', '2002-10-03', 'Defender', 192, 46),
  (362, 'Moussa', 'Diallo', '1996-01-08', 'Defender', 181, 11),
  (363, 'Nolan', 'Lefevre', '2000-03-02', 'Defender', 181, 8),
  (364, 'Mazen', 'Al-Dosari', '1991-11-02', 'Defender', 186, 1),
  (365, 'Fawaz', 'Sindi', '2007-04-21', 'Defender', 190, 1),
  (366, 'Tiago', 'Gomes', '2002-01-10', 'Defender', 176, 2),
  (367, 'Abdulaziz', 'Al-Qahtani', '2003-09-21', 'Defender', 191, 1),
  (368, 'Salem', 'Al-Jehani', '2001-09-13', 'Midfielder', 184, 1),
  (369, 'Lucas', 'Ribeiro', '1991-02-15', 'Midfielder', 175, 13),
  (370, 'Yanis', 'Garnier', '1996-05-21', 'Midfielder', 175, 8),
  (371, 'Mohammed', 'Al-Hamdan', '2004-10-28', 'Midfielder', 186, 1),
  (372, 'Hatem', 'Al-Obaid', '1998-03-16', 'Midfielder', 187, 1),
  (373, 'Felipe', 'Santos', '1995-11-19', 'Midfielder', 180, 13),
  (374, 'Raed', 'Al-Hamdan', '1990-01-21', 'Midfielder', 178, 1),
  (375, 'Nasser', 'Al-Dosari', '2001-05-20', 'Midfielder', 188, 1),
  (376, 'Hamad', 'Al-Shammari', '2008-06-24', 'Forward', 177, 1),
  (377, 'Fawaz', 'Al-Maliki', '2001-11-16', 'Forward', 177, 1),
  (378, 'Raed', 'Al-Sahafi', '2005-02-05', 'Forward', 172, 1),
  (379, 'Sami', 'Al-Shammari', '1995-05-01', 'Forward', 186, 1),
  (380, 'Rayan', 'Al-Otaibi', '2008-08-19', 'Forward', 175, 1),
  (381, 'Yazeed', 'Kanno', '1993-05-15', 'Goalkeeper', 197, 1),
  (382, 'Ziyad', 'Al-Anazi', '1992-08-10', 'Goalkeeper', 190, 1),
  (383, 'Nawaf', 'Al-Thagafi', '1999-04-23', 'Goalkeeper', 189, 1),
  (384, 'Mansour', 'Al-Mutairi', '2003-02-08', 'Defender', 187, 1),
  (385, 'Reda', 'Bennani', '2002-10-18', 'Defender', 184, 12),
  (386, 'Anas', 'Al-Rashidi', '1997-08-08', 'Defender', 180, 1),
  (387, 'Fahad', 'Al-Khaldi', '2002-05-06', 'Defender', 188, 1),
  (388, 'Khalid', 'Al-Malki', '1993-11-02', 'Defender', 184, 1),
  (389, 'Raed', 'Al-Subaie', '1999-07-08', 'Defender', 192, 1),
  (390, 'Raed', 'Al-Shammari', '1992-06-27', 'Defender', 186, 1),
  (391, 'Sami', 'Al-Mutairi', '1995-09-14', 'Defender', 187, 1),
  (392, 'Nasser', 'Al-Jehani', '1997-12-28', 'Midfielder', 170, 1),
  (393, 'Nicolás', 'Aguirre', '1993-03-14', 'Midfielder', 186, 16),
  (394, 'Diego', 'Santos', '2005-04-13', 'Midfielder', 173, 13),
  (395, 'Omar', 'Al-Sulami', '1995-04-11', 'Midfielder', 179, 1),
  (396, 'Nawaf', 'Al-Fehaid', '1998-11-05', 'Midfielder', 184, 1),
  (397, 'Nawaf', 'Al-Sulami', '2002-09-28', 'Midfielder', 185, 1),
  (398, 'Julien', 'Moreau', '2001-03-15', 'Midfielder', 184, 8),
  (399, 'Nawaf', 'Al-Sahafi', '2004-02-01', 'Midfielder', 184, 1),
  (400, 'Caio', 'Almeida', '2005-01-14', 'Forward', 177, 13),
  (401, 'Ricardo', 'Fernandes', '2005-06-06', 'Forward', 172, 2),
  (402, 'Saleh', 'Kanno', '2001-06-25', 'Forward', 174, 1),
  (403, 'Wahbi', 'Sliti', '1998-07-28', 'Forward', 191, 45),
  (404, 'Ziyad', 'Al-Mutairi', '1992-07-09', 'Forward', 173, 1),
  (405, 'Abdulaziz', 'Al-Asmari', '1996-07-24', 'Goalkeeper', 189, 1),
  (406, 'Yazeed', 'Al-Shehri', '1989-05-09', 'Goalkeeper', 189, 1),
  (407, 'Abdullah', 'Al-Sahafi', '1995-12-11', 'Goalkeeper', 196, 1),
  (408, 'Hassan', 'Al-Rashidi', '1989-08-20', 'Defender', 187, 1),
  (409, 'Saleh', 'Bakhsh', '1990-06-19', 'Defender', 187, 1),
  (410, 'Ayoub', 'Tahiri', '2000-08-01', 'Defender', 186, 12),
  (411, 'Bruno', 'Silva', '1991-09-26', 'Defender', 176, 13),
  (412, 'Ayoub', 'Haddad', '1999-12-09', 'Defender', 175, 12),
  (413, 'Thiago', 'Souza', '2007-12-12', 'Defender', 192, 13),
  (414, 'Salem', 'Al-Shammari', '2005-07-08', 'Defender', 178, 1),
  (415, 'Saud', 'Al-Sahafi', '2006-10-28', 'Defender', 187, 1),
  (416, 'Tarek', 'Kamel', '1999-07-12', 'Midfielder', 187, 38),
  (417, 'Yazeed', 'Al-Zahrani', '1995-05-05', 'Midfielder', 178, 1),
  (418, 'Anas', 'Al-Shehri', '2007-02-15', 'Midfielder', 188, 1),
  (419, 'Ramadan', 'Kamel', '2008-05-25', 'Midfielder', 173, 38),
  (420, 'Saleh', 'Al-Zahrani', '1994-09-20', 'Midfielder', 174, 1),
  (421, 'Nolan', 'Dubois', '2002-08-13', 'Midfielder', 172, 8),
  (422, 'Juan', 'Mosquera', '2002-06-09', 'Midfielder', 172, 5),
  (423, 'Ziyad', 'Al-Jehani', '1991-02-23', 'Midfielder', 177, 1),
  (424, 'Fawaz', 'Al-Jehani', '2004-03-05', 'Forward', 178, 1),
  (425, 'Mazen', 'Al-Anazi', '1996-05-19', 'Forward', 192, 1),
  (426, 'Hatem', 'Al-Hamdan', '2002-03-12', 'Forward', 187, 1),
  (427, 'Rayan', 'Kanno', '1991-06-28', 'Forward', 179, 1),
  (428, 'Ibrahim', 'Al-Yami', '1999-03-09', 'Forward', 186, 1),
  (429, 'Nawaf', 'Al-Zahrani', '2002-05-22', 'Goalkeeper', 191, 1),
  (430, 'Stefan', 'Stojanović', '2003-05-25', 'Goalkeeper', 191, 44),
  (431, 'Gonzalo', 'González', '1995-04-01', 'Goalkeeper', 195, 16),
  (432, 'Nawaf', 'Al-Anazi', '1992-07-22', 'Defender', 185, 1),
  (433, 'Yasser', 'Al-Harbi', '1990-12-16', 'Defender', 190, 1),
  (434, 'Salem', 'Al-Sulami', '1997-04-18', 'Defender', 183, 1),
  (435, 'Sami', 'Al-Hamdan', '1991-02-21', 'Defender', 175, 1),
  (436, 'Caio', 'Oliveira', '1996-02-23', 'Defender', 186, 13),
  (437, 'Abdulaziz', 'Al-Dosari', '1995-04-21', 'Defender', 181, 1),
  (438, 'Lautaro', 'González', '2007-12-17', 'Defender', 190, 16),
  (439, 'Franco', 'Acosta', '1999-07-10', 'Defender', 188, 16),
  (440, 'Mazen', 'Al-Bishi', '2006-07-13', 'Midfielder', 181, 1),
  (441, 'Anas', 'Al-Khaldi', '2000-06-23', 'Midfielder', 177, 1),
  (442, 'Turki', 'Al-Obaid', '2000-03-03', 'Midfielder', 184, 1),
  (443, 'Facundo', 'Medina', '1994-01-09', 'Midfielder', 179, 16),
  (444, 'Turki', 'Al-Sulami', '2000-08-11', 'Midfielder', 172, 1),
  (445, 'Talal', 'Al-Fehaid', '1998-07-03', 'Midfielder', 173, 1),
  (446, 'Ibrahim', 'Al-Dosari', '1992-03-08', 'Midfielder', 180, 1),
  (447, 'Meshari', 'Al-Mutairi', '1989-11-09', 'Forward', 172, 1),
  (448, 'Majed', 'Al-Maliki', '1993-05-15', 'Forward', 188, 1),
  (449, 'Mazen', 'Al-Otaibi', '2000-07-01', 'Forward', 177, 1),
  (450, 'Turki', 'Al-Thagafi', '1993-09-23', 'Goalkeeper', 185, 1),
  (451, 'Abdullah', 'Al-Qahtani', '2005-12-02', 'Goalkeeper', 195, 1),
  (452, 'Hugo', 'Dubois', '2007-01-19', 'Defender', 178, 8),
  (453, 'Gabriel', 'Rocha', '2004-08-07', 'Defender', 182, 13),
  (454, 'Mahmoud', 'Abdelaziz', '1999-09-17', 'Defender', 190, 38),
  (455, 'Marko', 'Petrović', '2006-02-01', 'Defender', 180, 44),
  (456, 'Emeka', 'Okafor', '1999-01-21', 'Defender', 181, 46),
  (457, 'Vitor', 'Oliveira', '2002-08-03', 'Defender', 188, 13),
  (458, 'Moath', 'Al-Dosari', '1997-03-27', 'Defender', 182, 1),
  (459, 'Fahad', 'Al-Qahtani', '1995-08-02', 'Defender', 191, 1),
  (460, 'Turki', 'Kanno', '1989-08-16', 'Midfielder', 170, 1),
  (461, 'Hassan', 'Kanno', '1989-12-06', 'Midfielder', 188, 1),
  (462, 'Majed', 'Al-Zahrani', '2002-04-16', 'Midfielder', 171, 1),
  (463, 'Khalid', 'Al-Yami', '1992-07-04', 'Midfielder', 181, 1),
  (464, 'Mazen', 'Al-Obaid', '2004-10-28', 'Midfielder', 173, 1),
  (465, 'Rayan', 'Al-Yami', '1996-08-27', 'Midfielder', 180, 1),
  (466, 'Meshari', 'Al-Anazi', '2007-07-13', 'Midfielder', 177, 1),
  (467, 'Hassan', 'Al-Dosari', '1993-07-26', 'Forward', 188, 1),
  (468, 'Faisal', 'Al-Fehaid', '1990-08-07', 'Forward', 180, 1),
  (469, 'Mazen', 'Al-Khaldi', '2004-05-04', 'Forward', 186, 1),
  (470, 'Majed', 'Al-Rashidi', '2001-12-14', 'Forward', 184, 1),
  (471, 'Faisal', 'Al-Asmari', '1990-01-22', 'Forward', 191, 1),
  (472, 'Hamad', 'Al-Ghamdi', '1996-03-21', 'Goalkeeper', 187, 1),
  (473, 'Ibrahima', 'Fall', '1991-12-01', 'Goalkeeper', 197, 11),
  (474, 'Bader', 'Al-Harbi', '2004-11-04', 'Goalkeeper', 193, 1),
  (475, 'Mazen', 'Al-Malki', '1999-02-11', 'Defender', 178, 1),
  (476, 'Anas', 'Al-Harbi', '2001-04-24', 'Defender', 179, 1),
  (477, 'Maxime', 'Lefevre', '2002-11-16', 'Defender', 191, 8),
  (478, 'Khalid', 'Al-Sahafi', '1996-12-02', 'Defender', 191, 1),
  (479, 'Camilo', 'Cardona', '2003-02-07', 'Defender', 191, 5),
  (480, 'Mansour', 'Al-Harbi', '2007-01-06', 'Defender', 179, 1),
  (481, 'Mamadou', 'Sarr', '2000-04-05', 'Defender', 190, 11),
  (482, 'Cheikh', 'Sarr', '2006-04-28', 'Defender', 186, 11),
  (483, 'Felipe', 'Souza', '2006-12-23', 'Midfielder', 185, 13),
  (484, 'Wahbi', 'Trabelsi', '2001-04-21', 'Midfielder', 181, 45),
  (485, 'Soufiane', 'Haddad', '1989-09-21', 'Midfielder', 183, 12),
  (486, 'Anas', 'Al-Ghamdi', '1998-05-07', 'Midfielder', 173, 1),
  (487, 'Talal', 'Al-Qahtani', '2002-11-01', 'Midfielder', 174, 1),
  (488, 'Hamad', 'Al-Hamdan', '2003-02-12', 'Midfielder', 175, 1),
  (489, 'Sultan', 'Al-Qahtani', '1991-03-20', 'Midfielder', 178, 1),
  (490, 'Sultan', 'Kanno', '1999-02-19', 'Midfielder', 170, 1),
  (491, 'Sami', 'Al-Otaibi', '1992-07-24', 'Forward', 192, 1),
  (492, 'Saud', 'Sindi', '1997-03-24', 'Forward', 175, 1),
  (493, 'Khalid', 'Al-Shehri', '2002-12-26', 'Forward', 188, 1),
  (494, 'Talal', 'Al-Zahrani', '1991-08-16', 'Forward', 184, 1);

-- [SYNTHETIC] heights for the first 27 (award) players, birth dates/positions where they were NULL
UPDATE player SET birth_date = COALESCE(birth_date, '1985-02-05'), height_cm = 170, position = COALESCE(position, 'Forward') WHERE player_id = 1;
UPDATE player SET birth_date = COALESCE(birth_date, '1999-11-10'), height_cm = 171, position = COALESCE(position, 'Midfielder') WHERE player_id = 2;
UPDATE player SET birth_date = COALESCE(birth_date, '1997-03-24'), height_cm = 170, position = COALESCE(position, 'Midfielder') WHERE player_id = 3;
UPDATE player SET birth_date = COALESCE(birth_date, '1996-03-16'), height_cm = 172, position = COALESCE(position, 'Forward') WHERE player_id = 4;
UPDATE player SET birth_date = COALESCE(birth_date, '1992-03-01'), height_cm = 195, position = COALESCE(position, 'Goalkeeper') WHERE player_id = 5;
UPDATE player SET birth_date = COALESCE(birth_date, '1994-06-23'), height_cm = 170, position = COALESCE(position, 'Forward') WHERE player_id = 6;
UPDATE player SET birth_date = COALESCE(birth_date, '1987-12-19'), height_cm = 183, position = COALESCE(position, 'Forward') WHERE player_id = 7;
UPDATE player SET birth_date = COALESCE(birth_date, '1993-09-04'), height_cm = 177, position = COALESCE(position, 'Forward') WHERE player_id = 8;
UPDATE player SET birth_date = COALESCE(birth_date, '1991-04-05'), height_cm = 186, position = COALESCE(position, 'Goalkeeper') WHERE player_id = 9;
UPDATE player SET birth_date = COALESCE(birth_date, '1990-11-11'), height_cm = 187, position = COALESCE(position, 'Midfielder') WHERE player_id = 10;
UPDATE player SET birth_date = COALESCE(birth_date, '1992-06-25'), height_cm = 192, position = COALESCE(position, 'Goalkeeper') WHERE player_id = 11;
UPDATE player SET birth_date = COALESCE(birth_date, '1996-12-13'), height_cm = 188, position = COALESCE(position, 'Goalkeeper') WHERE player_id = 12;
UPDATE player SET birth_date = COALESCE(birth_date, '1991-09-09'), height_cm = 179, position = COALESCE(position, 'Defender') WHERE player_id = 13;
UPDATE player SET birth_date = COALESCE(birth_date, '1997-10-06'), height_cm = 177, position = COALESCE(position, 'Defender') WHERE player_id = 14;
UPDATE player SET birth_date = COALESCE(birth_date, '1997-03-13'), height_cm = 174, position = COALESCE(position, 'Midfielder') WHERE player_id = 15;
UPDATE player SET birth_date = COALESCE(birth_date, '1996-05-06'), height_cm = 195, position = COALESCE(position, 'Goalkeeper') WHERE player_id = 16;
UPDATE player SET birth_date = COALESCE(birth_date, '1998-08-11'), height_cm = 189, position = COALESCE(position, 'Goalkeeper') WHERE player_id = 17;
UPDATE player SET birth_date = COALESCE(birth_date, '2007-07-27'), height_cm = 171, position = COALESCE(position, 'Midfielder') WHERE player_id = 18;
UPDATE player SET birth_date = COALESCE(birth_date, '1992-02-18'), height_cm = 181, position = COALESCE(position, 'Midfielder') WHERE player_id = 19;
UPDATE player SET birth_date = COALESCE(birth_date, '2004-12-15'), height_cm = 170, position = COALESCE(position, 'Forward') WHERE player_id = 20;
UPDATE player SET birth_date = COALESCE(birth_date, '2006-05-20'), height_cm = 188, position = COALESCE(position, 'Midfielder') WHERE player_id = 21;
UPDATE player SET birth_date = COALESCE(birth_date, '1993-05-12'), height_cm = 188, position = COALESCE(position, 'Forward') WHERE player_id = 22;
UPDATE player SET birth_date = COALESCE(birth_date, '1997-01-13'), height_cm = 170, position = COALESCE(position, 'Midfielder') WHERE player_id = 23;
UPDATE player SET birth_date = COALESCE(birth_date, '2006-09-03'), height_cm = 184, position = COALESCE(position, 'Midfielder') WHERE player_id = 24;
UPDATE player SET birth_date = COALESCE(birth_date, '2005-09-21'), height_cm = 189, position = COALESCE(position, 'Defender') WHERE player_id = 25;
UPDATE player SET birth_date = COALESCE(birth_date, '1992-01-15'), height_cm = 180, position = COALESCE(position, 'Forward') WHERE player_id = 26;
UPDATE player SET birth_date = COALESCE(birth_date, '1999-04-29'), height_cm = 174, position = COALESCE(position, 'Forward') WHERE player_id = 27;

-- staff (head coaches; real names)
INSERT INTO staff (staff_id, first_name, last_name, birth_date, nationality_id) OVERRIDING SYSTEM VALUE VALUES
  (5, 'Saad', 'Al-Shehri', '1968-03-11', 1),
  (6, 'José', 'Gomes', '1971-12-18', 2),
  (7, 'Pedro', 'Emanuel', '1971-04-21', 2),
  (8, 'Jalel', 'Kadri', '1974-10-27', 45),
  (9, 'Sérgio', 'Conceição', '1969-01-15', 2),
  (10, 'Gus', 'Poyet', '1962-09-23', 35),
  (11, 'Des', 'Buckingham', '1960-11-02', 4),
  (12, 'Nestor', 'El Maestro', '1973-03-02', 44),
  (13, 'Fathi', 'Al-Jabal', '1971-06-08', 45),
  (14, 'Maurício', 'Dulac', '1968-09-12', 13),
  (15, 'Noureddine', 'Zekri', '1967-09-26', 41),
  (16, 'Péricles', 'Chamusca', '1982-11-25', 13),
  (17, 'Fábio', 'Carille', '1968-11-14', 13),
  (18, 'Christophe', 'Galtier', '1966-05-20', 8);

-- player contracts [dates/salaries SYNTHETIC; Al-Ahli shirt numbers and signing dates REAL]
INSERT INTO contract (contract_id, shirt_number, start_date, end_date, salary, contract_type, signing_bonus, release_clause, currency, club_id, player_id) OVERRIDING SYSTEM VALUE VALUES
  (1, 7, '2023-07-27', '2027-06-30', 117039000, 'Permanent', 339000, NULL, 'SAR', 11, 1),
  (2, 79, '2025-07-29', '2030-06-30', 102345000, 'Permanent', 883000, 307035000, 'SAR', 11, 2),
  (3, 33, '2025-07-11', '2030-06-30', 43751000, 'Permanent', NULL, NULL, 'SAR', 13, 3),
  (4, 17, '2022-07-04', '2027-06-30', 118064000, 'Permanent', 4056000, NULL, 'SAR', 1, 4),
  (5, 16, '2024-07-29', '2028-06-30', 98855000, 'Permanent', 4288000, 593130000, 'SAR', 1, 5),
  (6, 10, '2022-07-15', '2027-06-30', 132752000, 'Permanent', 611000, 663760000, 'SAR', 16, 6),
  (7, 9, '2023-07-01', '2026-02-01', 81146000, 'Permanent', NULL, 649168000, 'SAR', 7, 7),
  (8, 34, '2025-07-02', '2028-06-30', 97127000, 'Permanent', 2127000, NULL, 'SAR', 15, 8),
  (9, 37, '2024-07-09', '2029-06-30', 76423000, 'Permanent', 2411000, 611384000, 'SAR', 6, 9),
  (10, 6, '2023-07-07', '2027-06-30', 100106000, 'Permanent', 2009000, 800848000, 'SAR', 2, 10),
  (11, 1, '2025-07-22', '2028-06-30', 41807000, 'Permanent', NULL, NULL, 'SAR', 13, 11),
  (12, 40, '2024-07-13', '2027-06-30', 113239000, 'Permanent', NULL, 792673000, 'SAR', 2, 12),
  (13, 2, '2023-07-07', '2027-06-30', 102442000, 'Permanent', 528000, 307326000, 'SAR', 7, 13),
  (14, 19, '2025-07-10', '2029-06-30', 115504000, 'Permanent', 1876000, 693024000, 'SAR', 6, 14),
  (15, 8, '2025-07-01', '2030-06-30', 105801000, 'Permanent', NULL, 846408000, 'SAR', 6, 15),
  (16, 24, '2023-07-27', '2027-06-30', 99547000, 'Permanent', 4032000, 398188000, 'SAR', 11, 16),
  (17, 13, '2025-07-22', '2028-06-30', 89011000, 'Permanent', 2743000, NULL, 'SAR', 17, 17),
  (18, 10, '2025-07-11', '2027-06-30', 97633000, 'Permanent', 4183000, 585798000, 'SAR', 8, 18),
  (19, 66, '2022-07-02', '2027-06-30', 58282000, 'Permanent', 1539000, 233128000, 'SAR', 17, 19),
  (20, 10, '2025-08-03', '2030-06-30', 118240000, 'Permanent', 3528000, 709440000, 'SAR', 13, 20),
  (21, 8, '2025-07-29', '2030-06-30', 120069000, 'Permanent', 3194000, 720414000, 'SAR', 9, 21),
  (22, 45, '2023-07-03', '2028-06-30', 75689000, 'Permanent', 914000, 605512000, 'SAR', 18, 22),
  (23, 38, '2024-07-30', '2027-06-30', 121038000, 'Permanent', NULL, 968304000, 'SAR', 15, 23),
  (24, 28, '2025-07-19', '2030-06-30', 77938000, 'Permanent', 1417000, 389690000, 'SAR', 4, 24),
  (25, 2, '2022-07-02', '2027-06-30', 98491000, 'Permanent', 4615000, 787928000, 'SAR', 13, 25),
  (26, 7, '2025-07-15', '2028-06-30', 105146000, 'Permanent', NULL, 736022000, 'SAR', 8, 26),
  (27, 32, '2025-07-21', '2029-06-30', 86992000, 'Permanent', NULL, 608944000, 'SAR', 13, 27),
  (28, 1, '2025-07-29', '2029-06-30', 3435000, 'Permanent', NULL, NULL, 'SAR', 1, 28),
  (29, 62, '2022-07-31', '2027-06-30', 3866000, 'Permanent', NULL, NULL, 'SAR', 1, 29),
  (30, 72, '2025-08-19', '2028-06-30', 1816000, 'Permanent', NULL, NULL, 'SAR', 1, 30),
  (31, 2, '2025-09-01', '2026-06-30', 1383000, 'Loan', NULL, NULL, 'SAR', 1, 31),
  (32, 3, '2025-07-14', '2028-06-30', 25528000, 'Permanent', NULL, 127640000, 'SAR', 1, 32),
  (33, 5, '2022-07-23', '2027-06-30', 546000, 'Permanent', NULL, NULL, 'SAR', 1, 33),
  (34, 27, '2025-07-02', '2030-06-30', 668000, 'Permanent', NULL, NULL, 'SAR', 1, 34),
  (35, 28, '2022-07-24', '2027-06-30', 103017000, 'Permanent', 2170000, NULL, 'SAR', 1, 35),
  (36, 29, '2025-07-31', '2030-06-30', 6678000, 'Permanent', NULL, NULL, 'SAR', 1, 36),
  (37, 32, '2022-07-13', '2027-06-30', 29640000, 'Permanent', 3290000, NULL, 'SAR', 1, 37),
  (38, 46, '2024-07-19', '2027-06-30', 367000, 'Permanent', NULL, NULL, 'SAR', 1, 38),
  (39, 60, '2025-08-19', '2030-06-30', 7414000, 'Permanent', NULL, NULL, 'SAR', 1, 39),
  (40, 31, '2022-07-15', '2027-06-30', 554000, 'Permanent', NULL, NULL, 'SAR', 1, 40),
  (41, 88, '2025-07-22', '2029-06-30', 519000, 'Permanent', NULL, NULL, 'SAR', 1, 41),
  (42, 6, '2025-09-06', '2028-06-30', 25920000, 'Permanent', 2247000, NULL, 'SAR', 1, 42),
  (43, 10, '2025-08-09', '2028-06-30', 57433000, 'Permanent', 2906000, NULL, 'SAR', 1, 43),
  (44, 14, '2024-07-08', '2028-06-30', 336000, 'Permanent', NULL, NULL, 'SAR', 1, 44),
  (45, 19, '2025-07-14', '2027-06-30', 527000, 'Permanent', NULL, NULL, 'SAR', 1, 45),
  (46, 20, '2025-09-01', '2028-06-30', 17396000, 'Permanent', 828000, NULL, 'SAR', 1, 46),
  (47, 23, '2023-07-26', '2027-06-30', 4321000, 'Permanent', NULL, NULL, 'SAR', 1, 47),
  (48, 26, '2023-07-20', '2027-06-30', 644000, 'Permanent', NULL, NULL, 'SAR', 1, 48),
  (49, 30, '2022-07-25', '2027-06-30', 2452000, 'Permanent', NULL, NULL, 'SAR', 1, 49),
  (50, 40, '2022-07-30', '2027-06-30', 517000, 'Permanent', NULL, NULL, 'SAR', 1, 50),
  (51, 47, '2025-08-01', '2028-06-30', 307000, 'Permanent', NULL, NULL, 'SAR', 1, 51),
  (52, 79, '2023-07-30', '2027-06-30', 146864000, 'Permanent', 4019000, 734320000, 'SAR', 1, 52),
  (53, 87, '2023-07-02', '2027-06-30', 610000, 'Permanent', NULL, NULL, 'SAR', 1, 53),
  (54, 95, '2022-07-06', '2027-06-30', 892000, 'Permanent', NULL, NULL, 'SAR', 1, 54),
  (55, 7, '2025-07-30', '2029-06-30', 99177000, 'Permanent', 4462000, 297531000, 'SAR', 1, 55),
  (56, 9, '2022-07-23', '2027-06-30', 263000, 'Permanent', NULL, NULL, 'SAR', 1, 56),
  (57, 13, '2022-07-02', '2027-06-30', 66159000, 'Permanent', 1781000, 330795000, 'SAR', 1, 57),
  (58, 77, '2026-01-04', '2030-06-30', 24361000, 'Permanent', NULL, 97444000, 'SAR', 1, 58),
  (59, 99, '2023-07-16', '2028-06-30', 13236000, 'Permanent', NULL, NULL, 'SAR', 15, 59),
  (60, 1, '2025-07-27', '2028-06-30', 1298000, 'Permanent', NULL, NULL, 'SAR', 11, 60),
  (61, 36, '2024-07-12', '2027-06-30', 2650000, 'Permanent', NULL, NULL, 'SAR', 11, 61),
  (62, 61, '2022-07-13', '2027-06-30', 5335000, 'Permanent', NULL, NULL, 'SAR', 11, 62),
  (63, 2, '2022-07-09', '2027-06-30', 453000, 'Permanent', NULL, NULL, 'SAR', 11, 63),
  (64, 3, '2023-07-15', '2028-06-30', 145959000, 'Permanent', NULL, 437877000, 'SAR', 11, 64),
  (65, 4, '2025-07-16', '2028-06-30', 1676000, 'Permanent', NULL, NULL, 'SAR', 11, 65),
  (66, 5, '2023-07-31', '2027-06-30', 961000, 'Permanent', NULL, NULL, 'SAR', 11, 66),
  (67, 12, '2025-07-13', '2030-06-30', 367000, 'Permanent', NULL, NULL, 'SAR', 11, 67),
  (68, 26, '2025-08-09', '2028-06-30', 149731000, 'Permanent', 2770000, NULL, 'SAR', 11, 68),
  (69, 70, '2023-07-23', '2027-06-30', 810000, 'Permanent', NULL, NULL, 'SAR', 11, 69),
  (70, 83, '2023-07-11', '2027-06-30', 5041000, 'Permanent', NULL, NULL, 'SAR', 11, 70),
  (71, 96, '2025-08-31', '2028-06-30', 341000, 'Permanent', NULL, NULL, 'SAR', 11, 71),
  (72, 11, '2024-07-14', '2028-06-30', 98451000, 'Permanent', 1149000, NULL, 'SAR', 11, 72),
  (73, 17, '2025-07-12', '2028-06-30', 3050000, 'Permanent', NULL, NULL, 'SAR', 11, 73),
  (74, 18, '2025-07-01', '2028-06-30', 2658000, 'Permanent', NULL, NULL, 'SAR', 11, 74),
  (75, 19, '2022-07-04', '2027-06-30', 985000, 'Permanent', NULL, NULL, 'SAR', 11, 75),
  (76, 20, '2025-07-22', '2028-06-30', 9444000, 'Permanent', 2864000, NULL, 'SAR', 11, 76),
  (77, 23, '2023-07-21', '2027-06-30', 736000, 'Permanent', NULL, NULL, 'SAR', 11, 77),
  (78, 29, '2022-07-13', '2027-06-30', 458000, 'Permanent', NULL, NULL, 'SAR', 11, 78),
  (79, 56, '2023-07-18', '2027-06-30', 361000, 'Permanent', NULL, NULL, 'SAR', 11, 79),
  (80, 80, '2022-07-31', '2027-06-30', 13557000, 'Permanent', 1618000, NULL, 'SAR', 11, 80),
  (81, 10, '2024-07-06', '2027-06-30', 76417000, 'Permanent', 1978000, 458502000, 'SAR', 11, 81),
  (82, 16, '2025-07-05', '2027-06-30', 264000, 'Permanent', NULL, NULL, 'SAR', 11, 82),
  (83, 21, '2025-08-16', '2028-06-30', 133743000, 'Permanent', NULL, 936201000, 'SAR', 11, 83),
  (84, 60, '2025-07-04', '2029-06-30', 448000, 'Permanent', NULL, NULL, 'SAR', 11, 84),
  (85, 77, '2025-09-06', '2028-06-30', 5902000, 'Permanent', NULL, NULL, 'SAR', 11, 85),
  (86, 1, '2024-07-12', '2027-06-30', 11871000, 'Permanent', NULL, 35613000, 'SAR', 7, 86),
  (87, 47, '2022-07-14', '2027-06-30', 6677000, 'Permanent', NULL, NULL, 'SAR', 7, 87),
  (88, 50, '2025-08-13', '2028-06-30', 5519000, 'Permanent', NULL, NULL, 'SAR', 7, 88),
  (89, 88, '2024-07-09', '2027-06-30', 1875000, 'Permanent', NULL, NULL, 'SAR', 7, 89),
  (90, 4, '2025-09-10', '2026-06-30', 21415000, 'Loan', 966000, NULL, 'SAR', 7, 90),
  (91, 6, '2022-07-03', '2027-06-30', 944000, 'Permanent', NULL, NULL, 'SAR', 7, 91),
  (92, 12, '2022-07-31', '2027-06-30', 20912000, 'Permanent', 2424000, 146384000, 'SAR', 7, 92),
  (93, 13, '2024-07-21', '2027-06-30', 6109000, 'Permanent', NULL, NULL, 'SAR', 7, 93),
  (94, 15, '2024-07-16', '2027-06-30', 783000, 'Permanent', NULL, NULL, 'SAR', 7, 94),
  (95, 20, '2023-07-09', '2027-06-30', 883000, 'Permanent', NULL, NULL, 'SAR', 7, 95),
  (96, 32, '2025-08-13', '2028-06-30', 7122000, 'Permanent', NULL, NULL, 'SAR', 7, 96),
  (97, 37, '2024-07-08', '2028-06-30', 6106000, 'Permanent', NULL, NULL, 'SAR', 7, 97),
  (98, 42, '2022-07-28', '2027-06-30', 855000, 'Permanent', NULL, NULL, 'SAR', 7, 98),
  (99, 66, '2025-07-01', '2028-06-30', 750000, 'Permanent', NULL, NULL, 'SAR', 7, 99),
  (100, 87, '2022-07-03', '2027-06-30', 740000, 'Permanent', NULL, NULL, 'SAR', 7, 100),
  (101, 7, '2024-07-19', '2026-02-02', 44451000, 'Permanent', NULL, 133353000, 'SAR', 7, 101),
  (102, 8, '2024-07-24', '2027-06-30', 108646000, 'Permanent', 2006000, 869168000, 'SAR', 7, 102),
  (103, 10, '2022-07-03', '2027-06-30', 149781000, 'Permanent', 3285000, 449343000, 'SAR', 7, 103),
  (104, 14, '2022-07-08', '2027-06-30', 659000, 'Permanent', NULL, NULL, 'SAR', 7, 104),
  (105, 16, '2024-07-05', '2027-06-30', 456000, 'Permanent', NULL, NULL, 'SAR', 7, 105),
  (106, 17, '2025-09-08', '2029-06-30', 9069000, 'Permanent', NULL, 27207000, 'SAR', 7, 106),
  (107, 22, '2024-07-05', '2028-06-30', 843000, 'Permanent', NULL, NULL, 'SAR', 7, 107),
  (108, 24, '2025-07-27', '2030-06-30', 273000, 'Permanent', NULL, NULL, 'SAR', 7, 108),
  (109, 27, '2024-07-08', '2027-06-30', 642000, 'Permanent', NULL, NULL, 'SAR', 7, 109),
  (110, 41, '2024-07-13', '2027-06-30', 946000, 'Permanent', NULL, NULL, 'SAR', 7, 110),
  (111, 80, '2025-07-18', '2028-06-30', 1489000, 'Permanent', NULL, NULL, 'SAR', 7, 111),
  (112, 30, '2022-07-04', '2027-06-30', 26128000, 'Permanent', NULL, 104512000, 'SAR', 7, 112),
  (113, 11, '2022-07-16', '2027-06-30', 956000, 'Permanent', NULL, NULL, 'SAR', 7, 113),
  (114, 19, '2022-07-23', '2027-06-30', 85158000, 'Permanent', 4172000, NULL, 'SAR', 7, 114),
  (115, 34, '2022-07-01', '2027-06-30', 99301000, 'Permanent', 4025000, 595806000, 'SAR', 7, 115),
  (116, 78, '2025-09-05', '2028-06-30', 57248000, 'Permanent', 2711000, NULL, 'SAR', 7, 116),
  (117, 28, '2024-07-19', '2027-06-30', 3275000, 'Permanent', NULL, NULL, 'SAR', 13, 117),
  (118, 31, '2024-07-05', '2027-06-30', 6348000, 'Permanent', NULL, NULL, 'SAR', 13, 118),
  (119, 50, '2025-07-25', '2028-06-30', 7436000, 'Permanent', NULL, NULL, 'SAR', 13, 119),
  (120, 99, '2023-07-03', '2027-06-30', 838000, 'Permanent', NULL, NULL, 'SAR', 13, 120),
  (121, 4, '2022-07-01', '2027-06-30', 687000, 'Permanent', NULL, NULL, 'SAR', 13, 121),
  (122, 6, '2024-07-24', '2028-06-30', 44916000, 'Permanent', 1048000, 314412000, 'SAR', 13, 122),
  (123, 12, '2025-07-28', '2029-06-30', 897000, 'Permanent', NULL, NULL, 'SAR', 13, 123),
  (124, 17, '2023-07-13', '2027-06-30', 20466000, 'Permanent', NULL, NULL, 'SAR', 13, 124),
  (125, 49, '2022-07-07', '2027-06-30', 16715000, 'Permanent', 3210000, NULL, 'SAR', 13, 125),
  (126, 87, '2025-07-22', '2030-06-30', 5699000, 'Permanent', NULL, NULL, 'SAR', 13, 126),
  (127, 71, '2025-07-01', '2026-01-13', 890000, 'Permanent', NULL, NULL, 'SAR', 13, 127),
  (128, 5, '2025-09-01', '2028-06-30', 100180000, 'Permanent', 3566000, 400720000, 'SAR', 13, 128),
  (129, 7, '2022-07-24', '2027-06-30', 760000, 'Permanent', NULL, NULL, 'SAR', 13, 129),
  (130, 8, '2025-07-31', '2028-06-30', 132055000, 'Permanent', NULL, NULL, 'SAR', 13, 130),
  (131, 11, '2024-07-26', '2028-06-30', 948000, 'Permanent', NULL, NULL, 'SAR', 13, 131),
  (132, 15, '2022-07-20', '2027-06-30', 282000, 'Permanent', NULL, NULL, 'SAR', 13, 132),
  (133, 20, '2025-08-17', '2028-06-30', 44874000, 'Permanent', NULL, 224370000, 'SAR', 13, 133),
  (134, 22, '2025-07-07', '2028-06-30', 83225000, 'Permanent', 3763000, NULL, 'SAR', 13, 134),
  (135, 25, '2025-09-09', '2028-06-30', 24085000, 'Permanent', 1704000, NULL, 'SAR', 13, 135),
  (136, 27, '2024-07-09', '2027-06-30', 618000, 'Permanent', NULL, NULL, 'SAR', 13, 136),
  (137, 40, '2022-07-10', '2027-06-30', 775000, 'Permanent', NULL, NULL, 'SAR', 13, 137),
  (138, 14, '2022-07-11', '2027-06-30', 528000, 'Permanent', NULL, NULL, 'SAR', 13, 138),
  (139, 23, '2022-07-02', '2027-06-30', 16926000, 'Permanent', NULL, 84630000, 'SAR', 13, 139),
  (140, 80, '2022-07-06', '2027-06-30', 26164000, 'Permanent', 4427000, NULL, 'SAR', 13, 140),
  (141, 9, '2025-07-01', '2030-06-30', 893000, 'Permanent', NULL, NULL, 'SAR', 13, 141),
  (142, 19, '2022-07-08', '2027-06-30', 493000, 'Permanent', NULL, NULL, 'SAR', 13, 142),
  (143, 66, '2024-07-27', '2028-06-30', 3381000, 'Permanent', NULL, NULL, 'SAR', 13, 143),
  (144, 1, '2025-07-27', '2028-06-30', 29996000, 'Permanent', 2859000, NULL, 'SAR', 16, 144),
  (145, 13, '2025-07-05', '2027-06-30', 2709000, 'Permanent', NULL, NULL, 'SAR', 16, 145),
  (146, 25, '2022-07-12', '2027-06-30', 4508000, 'Permanent', NULL, NULL, 'SAR', 16, 146),
  (147, 2, '2025-09-10', '2026-06-30', 666000, 'Loan', NULL, NULL, 'SAR', 16, 147),
  (148, 3, '2025-07-13', '2029-06-30', 8215000, 'Permanent', 1284000, 24645000, 'SAR', 16, 148),
  (149, 5, '2025-07-01', '2030-06-30', 305000, 'Permanent', NULL, NULL, 'SAR', 16, 149),
  (150, 23, '2023-07-08', '2028-06-30', 5704000, 'Permanent', NULL, NULL, 'SAR', 16, 150),
  (151, 24, '2025-07-12', '2028-06-30', 24995000, 'Permanent', 4616000, 149970000, 'SAR', 16, 151),
  (152, 26, '2025-07-17', '2029-06-30', 7703000, 'Permanent', NULL, NULL, 'SAR', 16, 152),
  (153, 32, '2023-07-10', '2027-06-30', 758000, 'Permanent', NULL, NULL, 'SAR', 16, 153),
  (154, 55, '2025-09-10', '2026-06-30', 621000, 'Loan', NULL, NULL, 'SAR', 16, 154),
  (155, 66, '2025-09-10', '2030-06-30', 1344000, 'Permanent', NULL, NULL, 'SAR', 16, 155),
  (156, 16, '2023-07-25', '2027-06-30', 27256000, 'Permanent', 402000, NULL, 'SAR', 16, 156),
  (157, 14, '2023-07-07', '2025-09-12', 405000, 'Permanent', NULL, NULL, 'SAR', 16, 157),
  (158, 6, '2025-09-10', '2030-06-30', 10465000, 'Permanent', 4056000, 83720000, 'SAR', 16, 158),
  (159, 7, '2025-07-03', '2027-06-30', 519000, 'Permanent', NULL, NULL, 'SAR', 16, 159),
  (160, 8, '2023-07-09', '2027-06-30', 111675000, 'Permanent', 4105000, 558375000, 'SAR', 16, 160),
  (161, 11, '2025-08-31', '2026-06-30', 145437000, 'Loan', NULL, NULL, 'SAR', 16, 161),
  (162, 17, '2025-08-06', '2028-06-30', 793000, 'Permanent', NULL, NULL, 'SAR', 16, 162),
  (163, 18, '2024-07-30', '2027-06-30', 27818000, 'Permanent', 4303000, NULL, 'SAR', 16, 163),
  (164, 28, '2023-07-30', '2027-06-30', 393000, 'Permanent', NULL, NULL, 'SAR', 16, 164),
  (165, 29, '2025-07-20', '2028-06-30', 356000, 'Permanent', NULL, NULL, 'SAR', 16, 165),
  (166, 43, '2022-07-20', '2027-06-30', 352000, 'Permanent', NULL, NULL, 'SAR', 16, 166),
  (167, 44, '2022-07-15', '2027-06-30', 985000, 'Permanent', NULL, NULL, 'SAR', 16, 167),
  (168, 77, '2025-08-11', '2026-06-30', 4726000, 'Loan', NULL, NULL, 'SAR', 16, 168),
  (169, 21, '2025-09-10', '2026-01-15', 19444000, 'Loan', NULL, 116664000, 'SAR', 16, 169),
  (170, 9, '2023-07-03', '2027-06-30', 3151000, 'Permanent', NULL, NULL, 'SAR', 16, 170),
  (171, 19, '2025-09-10', '2026-06-30', 11200000, 'Loan', 1890000, NULL, 'SAR', 16, 171),
  (172, 99, '2024-07-23', '2029-06-30', 84415000, 'Permanent', NULL, NULL, 'SAR', 16, 172),
  (173, 49, '2025-07-16', '2030-06-30', 12975000, 'Permanent', NULL, 64875000, 'SAR', 8, 173),
  (174, 96, '2024-07-18', '2028-06-30', 7201000, 'Permanent', NULL, NULL, 'SAR', 8, 174),
  (175, 31, '2025-07-09', '2028-06-30', 2086000, 'Permanent', NULL, NULL, 'SAR', 8, 175),
  (176, 3, '2023-07-21', '2028-06-30', 1818000, 'Permanent', NULL, NULL, 'SAR', 8, 176),
  (177, 4, '2025-08-04', '2030-06-30', 14008000, 'Permanent', 4789000, 84048000, 'SAR', 8, 177),
  (178, 5, '2024-07-24', '2028-06-30', 140656000, 'Permanent', 3836000, NULL, 'SAR', 8, 178),
  (179, 13, '2025-08-04', '2028-06-30', 459000, 'Permanent', NULL, NULL, 'SAR', 8, 179),
  (180, 17, '2025-09-06', '2029-06-30', 496000, 'Permanent', NULL, NULL, 'SAR', 8, 180),
  (181, 25, '2024-07-19', '2027-06-30', 647000, 'Permanent', NULL, NULL, 'SAR', 8, 181),
  (182, 26, '2025-07-08', '2030-06-30', 716000, 'Permanent', NULL, NULL, 'SAR', 8, 182),
  (183, 28, '2025-07-09', '2028-06-30', 301000, 'Permanent', NULL, NULL, 'SAR', 8, 183),
  (184, 33, '2025-07-10', '2027-06-30', 4806000, 'Permanent', NULL, NULL, 'SAR', 8, 184),
  (185, 39, '2023-07-21', '2027-06-30', 5637000, 'Permanent', NULL, NULL, 'SAR', 8, 185),
  (186, 14, '2025-07-10', '2029-06-30', 401000, 'Permanent', NULL, NULL, 'SAR', 8, 186),
  (187, 66, '2025-07-27', '2027-06-30', 943000, 'Permanent', NULL, NULL, 'SAR', 8, 187),
  (188, 8, '2022-07-05', '2027-06-30', 22031000, 'Permanent', 714000, NULL, 'SAR', 8, 188),
  (189, 9, '2025-08-13', '2026-06-30', 141729000, 'Loan', NULL, 708645000, 'SAR', 8, 189),
  (190, 11, '2025-08-04', '2026-06-30', 146664000, 'Loan', 322000, 733320000, 'SAR', 8, 190),
  (191, 12, '2025-07-09', '2028-06-30', 517000, 'Permanent', NULL, NULL, 'SAR', 8, 191),
  (192, 15, '2023-07-20', '2027-06-30', 279000, 'Permanent', NULL, NULL, 'SAR', 8, 192),
  (193, 16, '2026-01-24', '2029-06-30', 541000, 'Permanent', NULL, NULL, 'SAR', 8, 193),
  (194, 19, '2022-07-01', '2027-06-30', 3537000, 'Permanent', NULL, NULL, 'SAR', 8, 194),
  (195, 20, '2026-01-24', '2029-06-30', 582000, 'Permanent', NULL, NULL, 'SAR', 8, 195),
  (196, 21, '2025-07-25', '2029-06-30', 17674000, 'Permanent', 4451000, 106044000, 'SAR', 8, 196),
  (197, 23, '2022-07-19', '2027-06-30', 526000, 'Permanent', NULL, NULL, 'SAR', 8, 197),
  (198, 93, '2025-08-09', '2030-06-30', 714000, 'Permanent', NULL, NULL, 'SAR', 8, 198),
  (199, 24, '2023-07-04', '2027-06-30', 618000, 'Permanent', NULL, NULL, 'SAR', 8, 199),
  (200, 27, '2023-07-24', '2027-06-30', 3221000, 'Permanent', NULL, NULL, 'SAR', 8, 200),
  (201, 71, '2024-07-08', '2027-06-30', 2250000, 'Permanent', NULL, NULL, 'SAR', 8, 201),
  (202, 70, '2024-07-10', '2028-06-30', 333000, 'Permanent', NULL, NULL, 'SAR', 8, 202),
  (203, 17, '2023-07-03', '2027-06-30', 4847000, 'Permanent', NULL, NULL, 'SAR', 6, 203),
  (204, 25, '2025-09-08', '2029-06-30', 8394000, 'Permanent', 2342000, 58758000, 'SAR', 6, 204),
  (205, 40, '2023-07-26', '2027-06-30', 538000, 'Permanent', NULL, NULL, 'SAR', 6, 205),
  (206, 35, '2026-01-21', '2029-06-30', 6590000, 'Permanent', NULL, NULL, 'SAR', 6, 206),
  (207, 3, '2022-07-09', '2027-06-30', 109894000, 'Permanent', 4974000, NULL, 'SAR', 6, 207),
  (208, 4, '2025-09-01', '2028-06-30', 11987000, 'Permanent', 984000, NULL, 'SAR', 6, 208),
  (209, 5, '2024-07-16', '2029-06-30', 905000, 'Permanent', NULL, NULL, 'SAR', 6, 209),
  (210, 24, '2024-07-17', '2029-06-30', 515000, 'Permanent', NULL, NULL, 'SAR', 6, 210),
  (211, 30, '2026-01-10', '2029-06-30', 13787000, 'Permanent', NULL, 96509000, 'SAR', 6, 211),
  (212, 31, '2025-07-18', '2029-06-30', 340000, 'Permanent', NULL, NULL, 'SAR', 6, 212),
  (213, 36, '2025-07-29', '2029-06-30', 870000, 'Permanent', NULL, NULL, 'SAR', 6, 213),
  (214, 44, '2025-07-19', '2027-06-30', 483000, 'Permanent', NULL, NULL, 'SAR', 6, 214),
  (215, 55, '2022-07-31', '2027-06-30', 537000, 'Permanent', NULL, NULL, 'SAR', 6, 215),
  (216, 78, '2022-07-20', '2027-06-30', 849000, 'Permanent', NULL, NULL, 'SAR', 6, 216),
  (217, 87, '2024-07-03', '2027-06-30', 272000, 'Permanent', NULL, NULL, 'SAR', 6, 217),
  (218, 88, '2024-07-09', '2029-06-30', 3670000, 'Permanent', NULL, NULL, 'SAR', 6, 218),
  (219, 20, '2025-07-30', '2029-06-30', 111567000, 'Permanent', 3302000, 557835000, 'SAR', 6, 219),
  (220, 14, '2025-07-01', '2030-06-30', 453000, 'Permanent', NULL, NULL, 'SAR', 6, 220),
  (221, 16, '2024-07-17', '2027-06-30', 452000, 'Permanent', NULL, NULL, 'SAR', 6, 221),
  (222, 18, '2026-01-21', '2029-06-30', 4782000, 'Permanent', NULL, NULL, 'SAR', 6, 222),
  (223, 22, '2024-07-07', '2027-06-30', 149559000, 'Permanent', 3423000, NULL, 'SAR', 6, 223),
  (224, 23, '2026-01-10', '2030-06-30', 4736000, 'Permanent', NULL, NULL, 'SAR', 6, 224),
  (225, 28, '2025-07-21', '2030-06-30', 270000, 'Permanent', NULL, NULL, 'SAR', 6, 225),
  (226, 29, '2024-07-02', '2027-06-30', 147289000, 'Permanent', NULL, 1031023000, 'SAR', 6, 226),
  (227, 32, '2025-07-24', '2027-06-30', 953000, 'Permanent', NULL, NULL, 'SAR', 6, 227),
  (228, 39, '2023-07-09', '2027-06-30', 622000, 'Permanent', NULL, NULL, 'SAR', 6, 228),
  (229, 74, '2025-07-09', '2028-06-30', 784000, 'Permanent', NULL, NULL, 'SAR', 6, 229),
  (230, 96, '2022-07-07', '2027-06-30', 756000, 'Permanent', NULL, NULL, 'SAR', 6, 230),
  (231, 11, '2022-07-14', '2027-06-30', 16707000, 'Permanent', NULL, NULL, 'SAR', 6, 231),
  (232, 15, '2023-07-24', '2027-06-30', 760000, 'Permanent', NULL, NULL, 'SAR', 6, 232),
  (233, 7, '2025-08-09', '2028-06-30', 116623000, 'Permanent', 1443000, NULL, 'SAR', 6, 233),
  (234, 9, '2024-07-26', '2027-06-30', 126458000, 'Permanent', 4355000, NULL, 'SAR', 6, 234),
  (235, 10, '2025-07-27', '2030-06-30', 101454000, 'Permanent', 3274000, 811632000, 'SAR', 6, 235),
  (236, 70, '2025-07-02', '2029-06-30', 24039000, 'Permanent', NULL, 72117000, 'SAR', 6, 236),
  (237, 75, '2022-07-30', '2027-06-30', 8089000, 'Permanent', 1528000, 32356000, 'SAR', 6, 237),
  (238, 21, '2023-07-19', '2027-06-30', 368000, 'Permanent', NULL, NULL, 'SAR', 6, 238),
  (239, 99, '2023-07-29', '2027-06-30', 761000, 'Permanent', NULL, NULL, 'SAR', 6, 239),
  (240, 89, '2022-07-25', '2027-06-30', 989000, 'Permanent', NULL, NULL, 'SAR', 6, 240),
  (241, 21, '2024-07-16', '2028-06-30', 7872000, 'Permanent', NULL, NULL, 'SAR', 2, 241),
  (242, 1, '2025-07-28', '2027-06-30', 5712000, 'Permanent', NULL, NULL, 'SAR', 2, 242),
  (243, 16, '2025-07-22', '2030-06-30', 26002000, 'Permanent', 2289000, 208016000, 'SAR', 2, 243),
  (244, 15, '2024-07-01', '2027-06-30', 16340000, 'Permanent', 1867000, 49020000, 'SAR', 2, 244),
  (245, 4, '2024-07-10', '2027-06-30', 25367000, 'Permanent', 1954000, 101468000, 'SAR', 2, 245),
  (246, 26, '2024-07-14', '2027-06-30', 10634000, 'Permanent', 1302000, 63804000, 'SAR', 2, 246),
  (247, 35, '2023-07-14', '2027-06-30', 744000, 'Permanent', NULL, NULL, 'SAR', 2, 247),
  (248, 33, '2022-07-03', '2027-06-30', 24087000, 'Permanent', 2360000, 120435000, 'SAR', 2, 248),
  (249, 5, '2022-07-06', '2027-06-30', 6001000, 'Permanent', NULL, NULL, 'SAR', 2, 249),
  (250, 55, '2023-07-12', '2028-06-30', 889000, 'Permanent', NULL, NULL, 'SAR', 2, 250),
  (251, 14, '2022-07-17', '2027-06-30', 723000, 'Permanent', NULL, NULL, 'SAR', 2, 251),
  (252, 20, '2023-07-27', '2028-06-30', 2439000, 'Permanent', NULL, NULL, 'SAR', 2, 252),
  (253, 17, '2022-07-17', '2027-06-30', 11257000, 'Permanent', NULL, NULL, 'SAR', 2, 253),
  (254, 30, '2025-07-08', '2026-08-12', 515000, 'Loan', NULL, NULL, 'SAR', 2, 254),
  (255, 29, '2025-07-30', '2027-06-30', 914000, 'Permanent', NULL, NULL, 'SAR', 2, 255),
  (256, 25, '2025-08-08', '2027-06-30', 998000, 'Permanent', NULL, NULL, 'SAR', 2, 256),
  (257, 66, '2023-07-07', '2027-06-30', 6676000, 'Permanent', NULL, NULL, 'SAR', 2, 257),
  (258, 9, '2024-07-11', '2029-06-30', 3656000, 'Permanent', NULL, NULL, 'SAR', 2, 258),
  (259, 37, '2022-07-11', '2027-06-30', 2805000, 'Permanent', NULL, NULL, 'SAR', 2, 259),
  (260, 19, '2026-01-22', '2027-06-30', 3652000, 'Permanent', NULL, NULL, 'SAR', 2, 260),
  (261, 99, '2023-07-04', '2027-06-30', 257000, 'Permanent', NULL, NULL, 'SAR', 2, 261),
  (262, 77, '2022-07-23', '2027-06-30', 6290000, 'Permanent', NULL, NULL, 'SAR', 2, 262),
  (263, 40, '2022-07-05', '2027-06-30', 2742000, 'Permanent', NULL, NULL, 'SAR', 3, 263),
  (264, 21, '2023-07-23', '2027-06-30', 7291000, 'Permanent', NULL, NULL, 'SAR', 3, 264),
  (265, 13, '2024-07-09', '2028-06-30', 7418000, 'Permanent', NULL, NULL, 'SAR', 3, 265),
  (266, 26, '2025-07-24', '2028-06-30', 29378000, 'Permanent', 4448000, NULL, 'SAR', 3, 266),
  (267, 24, '2023-07-21', '2027-06-30', 24883000, 'Permanent', NULL, NULL, 'SAR', 3, 267),
  (268, 27, '2025-07-16', '2029-06-30', 763000, 'Permanent', NULL, NULL, 'SAR', 3, 268),
  (269, 2, '2024-07-02', '2027-06-30', 428000, 'Permanent', NULL, NULL, 'SAR', 3, 269),
  (270, 16, '2023-07-17', '2027-06-30', 2146000, 'Permanent', NULL, NULL, 'SAR', 3, 270),
  (271, 55, '2025-08-13', '2026-09-17', 27248000, 'Loan', 3847000, NULL, 'SAR', 3, 271),
  (272, 3, '2025-08-24', '2027-06-30', 695000, 'Permanent', NULL, NULL, 'SAR', 3, 272),
  (273, 5, '2024-07-06', '2027-06-30', 27036000, 'Permanent', 1661000, 81108000, 'SAR', 3, 273),
  (274, 28, '2024-07-11', '2028-06-30', 702000, 'Permanent', NULL, NULL, 'SAR', 3, 274),
  (275, 14, '2025-08-02', '2026-09-06', 19685000, 'Loan', 1848000, 78740000, 'SAR', 3, 275),
  (276, 23, '2022-07-17', '2027-06-30', 1813000, 'Permanent', NULL, NULL, 'SAR', 3, 276),
  (277, 6, '2025-07-10', '2029-06-30', 10305000, 'Permanent', NULL, NULL, 'SAR', 3, 277),
  (278, 25, '2022-07-15', '2027-06-30', 632000, 'Permanent', NULL, NULL, 'SAR', 3, 278),
  (279, 29, '2023-07-13', '2027-06-30', 4223000, 'Permanent', NULL, NULL, 'SAR', 3, 279),
  (280, 8, '2022-07-10', '2027-06-30', 10955000, 'Permanent', 4630000, 54775000, 'SAR', 3, 280),
  (281, 18, '2022-07-20', '2027-06-30', 20447000, 'Permanent', 3484000, 81788000, 'SAR', 3, 281),
  (282, 99, '2025-07-17', '2027-06-30', 6783000, 'Permanent', NULL, NULL, 'SAR', 3, 282),
  (283, 77, '2025-07-07', '2029-06-30', 2970000, 'Permanent', NULL, NULL, 'SAR', 3, 283),
  (284, 45, '2025-07-07', '2027-06-30', 7148000, 'Permanent', NULL, NULL, 'SAR', 3, 284),
  (285, 34, '2022-07-25', '2027-06-30', 3649000, 'Permanent', NULL, NULL, 'SAR', 3, 285),
  (286, 7, '2022-07-04', '2027-06-30', 303000, 'Permanent', NULL, NULL, 'SAR', 3, 286),
  (287, 21, '2025-07-01', '2028-06-30', 1702000, 'Permanent', NULL, NULL, 'SAR', 4, 287),
  (288, 1, '2023-07-07', '2027-06-30', 1524000, 'Permanent', NULL, NULL, 'SAR', 4, 288),
  (289, 31, '2022-07-31', '2027-06-30', 3883000, 'Permanent', NULL, NULL, 'SAR', 4, 289),
  (290, 24, '2024-07-20', '2028-06-30', 7174000, 'Permanent', NULL, NULL, 'SAR', 4, 290),
  (291, 15, '2024-07-24', '2029-06-30', 11254000, 'Permanent', 3662000, 45016000, 'SAR', 4, 291),
  (292, 5, '2023-07-01', '2028-06-30', 6010000, 'Permanent', NULL, NULL, 'SAR', 4, 292),
  (293, 16, '2024-07-07', '2027-06-30', 857000, 'Permanent', NULL, NULL, 'SAR', 4, 293),
  (294, 26, '2025-07-01', '2026-08-05', 4112000, 'Loan', NULL, NULL, 'SAR', 4, 294),
  (295, 55, '2024-07-21', '2027-06-30', 746000, 'Permanent', NULL, NULL, 'SAR', 4, 295),
  (296, 44, '2025-07-04', '2027-06-30', 8271000, 'Permanent', NULL, 24813000, 'SAR', 4, 296),
  (297, 35, '2022-07-07', '2027-06-30', 567000, 'Permanent', NULL, NULL, 'SAR', 4, 297),
  (298, 29, '2022-07-05', '2027-06-30', 409000, 'Permanent', NULL, NULL, 'SAR', 4, 298),
  (299, 10, '2024-07-28', '2027-06-30', 10321000, 'Permanent', NULL, NULL, 'SAR', 4, 299),
  (300, 23, '2025-07-17', '2028-06-30', 29489000, 'Permanent', 3244000, NULL, 'SAR', 4, 300),
  (301, 38, '2023-07-31', '2027-06-30', 974000, 'Permanent', NULL, NULL, 'SAR', 4, 301),
  (302, 30, '2025-07-18', '2030-06-30', 900000, 'Permanent', NULL, NULL, 'SAR', 4, 302),
  (303, 66, '2025-07-24', '2029-06-30', 25729000, 'Permanent', NULL, NULL, 'SAR', 4, 303),
  (304, 6, '2025-07-26', '2030-06-30', 10466000, 'Permanent', 2628000, 62796000, 'SAR', 4, 304),
  (305, 7, '2025-07-30', '2029-06-30', 12052000, 'Permanent', 2971000, 48208000, 'SAR', 4, 305),
  (306, 34, '2024-07-09', '2029-06-30', 20891000, 'Permanent', NULL, 125346000, 'SAR', 4, 306),
  (307, 37, '2025-07-13', '2028-06-30', 535000, 'Permanent', NULL, NULL, 'SAR', 4, 307),
  (308, 70, '2025-08-08', '2026-09-12', 1221000, 'Loan', NULL, NULL, 'SAR', 4, 308),
  (309, 45, '2025-08-12', '2027-06-30', 5671000, 'Permanent', NULL, NULL, 'SAR', 4, 309),
  (310, 40, '2023-07-12', '2027-06-30', 6306000, 'Permanent', NULL, NULL, 'SAR', 5, 310),
  (311, 22, '2025-07-08', '2029-06-30', 3487000, 'Permanent', NULL, NULL, 'SAR', 5, 311),
  (312, 50, '2024-07-14', '2028-06-30', 3296000, 'Permanent', NULL, NULL, 'SAR', 5, 312),
  (313, 33, '2023-07-07', '2027-06-30', 26955000, 'Permanent', 1919000, NULL, 'SAR', 5, 313),
  (314, 15, '2023-07-02', '2027-06-30', 5815000, 'Permanent', NULL, NULL, 'SAR', 5, 314),
  (315, 2, '2026-01-19', '2027-06-30', 24230000, 'Permanent', 2997000, NULL, 'SAR', 5, 315),
  (316, 16, '2023-07-01', '2028-06-30', 12044000, 'Permanent', 1874000, 48176000, 'SAR', 5, 316),
  (317, 44, '2025-07-03', '2026-08-07', 7357000, 'Loan', NULL, NULL, 'SAR', 5, 317),
  (318, 5, '2022-07-23', '2027-06-30', 20445000, 'Permanent', NULL, NULL, 'SAR', 5, 318),
  (319, 3, '2025-07-14', '2029-06-30', 10735000, 'Permanent', 1721000, NULL, 'SAR', 5, 319),
  (320, 26, '2025-07-26', '2028-06-30', 3756000, 'Permanent', NULL, NULL, 'SAR', 5, 320),
  (321, 20, '2024-07-19', '2027-06-30', 696000, 'Permanent', NULL, NULL, 'SAR', 5, 321),
  (322, 28, '2024-07-02', '2029-06-30', 424000, 'Permanent', NULL, NULL, 'SAR', 5, 322),
  (323, 14, '2022-07-22', '2027-06-30', 557000, 'Permanent', NULL, NULL, 'SAR', 5, 323),
  (324, 10, '2025-08-10', '2030-06-30', 11225000, 'Permanent', NULL, 67350000, 'SAR', 5, 324),
  (325, 29, '2024-07-13', '2027-06-30', 2173000, 'Permanent', NULL, NULL, 'SAR', 5, 325),
  (326, 30, '2022-07-02', '2027-06-30', 12194000, 'Permanent', NULL, NULL, 'SAR', 5, 326),
  (327, 6, '2024-07-30', '2028-06-30', 1713000, 'Permanent', NULL, NULL, 'SAR', 5, 327),
  (328, 23, '2022-07-17', '2027-06-30', 811000, 'Permanent', NULL, NULL, 'SAR', 5, 328),
  (329, 45, '2023-07-05', '2027-06-30', 7449000, 'Permanent', NULL, NULL, 'SAR', 5, 329),
  (330, 70, '2024-07-28', '2027-06-30', 942000, 'Permanent', NULL, NULL, 'SAR', 5, 330),
  (331, 34, '2024-07-10', '2027-06-30', 3476000, 'Permanent', NULL, NULL, 'SAR', 5, 331),
  (332, 90, '2025-08-11', '2029-06-30', 2214000, 'Permanent', NULL, NULL, 'SAR', 5, 332),
  (333, 77, '2024-07-31', '2027-06-30', 13721000, 'Permanent', 2020000, NULL, 'SAR', 5, 333),
  (334, 21, '2023-07-03', '2027-06-30', 7158000, 'Permanent', NULL, NULL, 'SAR', 9, 334),
  (335, 50, '2025-07-26', '2030-06-30', 6354000, 'Permanent', NULL, NULL, 'SAR', 9, 335),
  (336, 22, '2024-07-06', '2028-06-30', 5851000, 'Permanent', NULL, NULL, 'SAR', 9, 336),
  (337, 27, '2022-07-11', '2027-06-30', 6901000, 'Permanent', NULL, NULL, 'SAR', 9, 337),
  (338, 2, '2022-07-31', '2027-06-30', 6724000, 'Permanent', NULL, NULL, 'SAR', 9, 338),
  (339, 33, '2025-07-08', '2030-06-30', 29936000, 'Permanent', 847000, 209552000, 'SAR', 9, 339),
  (340, 44, '2025-08-11', '2026-09-15', 20696000, 'Loan', NULL, NULL, 'SAR', 9, 340),
  (341, 55, '2023-07-07', '2027-06-30', 16471000, 'Permanent', 3505000, 98826000, 'SAR', 9, 341),
  (342, 5, '2023-07-28', '2027-06-30', 22482000, 'Permanent', 1214000, NULL, 'SAR', 9, 342),
  (343, 3, '2025-08-13', '2027-06-30', 410000, 'Permanent', NULL, NULL, 'SAR', 9, 343),
  (344, 35, '2024-07-18', '2027-06-30', 5468000, 'Permanent', NULL, NULL, 'SAR', 9, 344),
  (345, 17, '2024-07-04', '2028-06-30', 471000, 'Permanent', NULL, NULL, 'SAR', 9, 345),
  (346, 30, '2024-07-29', '2027-06-30', 24784000, 'Permanent', 3209000, 99136000, 'SAR', 9, 346),
  (347, 25, '2024-07-06', '2029-06-30', 2871000, 'Permanent', NULL, NULL, 'SAR', 9, 347),
  (348, 14, '2026-01-06', '2027-06-30', 693000, 'Permanent', NULL, NULL, 'SAR', 9, 348),
  (349, 18, '2025-07-06', '2027-06-30', 418000, 'Permanent', NULL, NULL, 'SAR', 9, 349),
  (350, 6, '2025-08-11', '2027-06-30', 995000, 'Permanent', NULL, NULL, 'SAR', 9, 350),
  (351, 29, '2022-07-02', '2027-06-30', 5990000, 'Permanent', NULL, NULL, 'SAR', 9, 351),
  (352, 34, '2025-07-18', '2027-06-30', 3627000, 'Permanent', NULL, NULL, 'SAR', 9, 352),
  (353, 90, '2024-07-16', '2028-06-30', 1446000, 'Permanent', NULL, NULL, 'SAR', 9, 353),
  (354, 70, '2024-07-06', '2027-06-30', 8448000, 'Permanent', NULL, 50688000, 'SAR', 9, 354),
  (355, 77, '2024-07-19', '2029-06-30', 3031000, 'Permanent', NULL, NULL, 'SAR', 9, 355),
  (356, 45, '2025-07-16', '2028-06-30', 1531000, 'Permanent', NULL, NULL, 'SAR', 9, 356),
  (357, 31, '2022-07-26', '2027-06-30', 6412000, 'Permanent', NULL, NULL, 'SAR', 10, 357),
  (358, 21, '2022-07-22', '2027-06-30', 2012000, 'Permanent', NULL, NULL, 'SAR', 10, 358),
  (359, 13, '2024-07-29', '2028-06-30', 6531000, 'Permanent', NULL, NULL, 'SAR', 10, 359),
  (360, 33, '2026-01-26', '2028-06-30', 19677000, 'Permanent', 473000, 157416000, 'SAR', 10, 360),
  (361, 26, '2025-07-03', '2030-06-30', 12738000, 'Permanent', 2219000, 101904000, 'SAR', 10, 361),
  (362, 3, '2025-07-08', '2027-06-30', 15581000, 'Permanent', 4578000, 62324000, 'SAR', 10, 362),
  (363, 4, '2022-07-01', '2027-06-30', 26816000, 'Permanent', 758000, 80448000, 'SAR', 10, 363),
  (364, 2, '2025-07-02', '2028-06-30', 1530000, 'Permanent', NULL, NULL, 'SAR', 10, 364),
  (365, 5, '2023-07-14', '2027-06-30', 551000, 'Permanent', NULL, NULL, 'SAR', 10, 365),
  (366, 55, '2023-07-05', '2028-06-30', 28452000, 'Permanent', 323000, 199164000, 'SAR', 10, 366),
  (367, 35, '2024-07-15', '2029-06-30', 476000, 'Permanent', NULL, NULL, 'SAR', 10, 367),
  (368, 25, '2023-07-29', '2028-06-30', 4010000, 'Permanent', NULL, NULL, 'SAR', 10, 368),
  (369, 29, '2024-07-27', '2029-06-30', 25665000, 'Permanent', NULL, 102660000, 'SAR', 10, 369),
  (370, 23, '2024-07-21', '2027-06-30', 16961000, 'Permanent', NULL, 84805000, 'SAR', 10, 370),
  (371, 20, '2025-08-19', '2027-06-30', 303000, 'Permanent', NULL, NULL, 'SAR', 10, 371),
  (372, 6, '2025-07-17', '2028-06-30', 552000, 'Permanent', NULL, NULL, 'SAR', 10, 372),
  (373, 8, '2023-07-10', '2027-06-30', 19271000, 'Permanent', NULL, 77084000, 'SAR', 10, 373),
  (374, 17, '2025-07-19', '2028-06-30', 4015000, 'Permanent', NULL, NULL, 'SAR', 10, 374),
  (375, 66, '2024-07-10', '2027-06-30', 633000, 'Permanent', NULL, NULL, 'SAR', 10, 375),
  (376, 90, '2023-07-15', '2027-06-30', 4952000, 'Permanent', NULL, NULL, 'SAR', 10, 376),
  (377, 11, '2024-07-01', '2027-06-30', 2142000, 'Permanent', NULL, NULL, 'SAR', 10, 377),
  (378, 19, '2024-07-02', '2028-06-30', 6146000, 'Permanent', NULL, NULL, 'SAR', 10, 378),
  (379, 7, '2024-07-29', '2027-06-30', 970000, 'Permanent', NULL, NULL, 'SAR', 10, 379),
  (380, 37, '2025-07-09', '2027-06-30', 1750000, 'Permanent', NULL, NULL, 'SAR', 10, 380),
  (381, 1, '2023-07-19', '2028-06-30', 3343000, 'Permanent', NULL, NULL, 'SAR', 12, 381),
  (382, 12, '2022-07-11', '2027-06-30', 6246000, 'Permanent', NULL, NULL, 'SAR', 12, 382),
  (383, 13, '2024-07-29', '2027-06-30', 1994000, 'Permanent', NULL, NULL, 'SAR', 12, 383),
  (384, 55, '2025-07-21', '2027-06-30', 3544000, 'Permanent', NULL, NULL, 'SAR', 12, 384),
  (385, 24, '2022-07-24', '2027-06-30', 21386000, 'Permanent', 4749000, NULL, 'SAR', 12, 385),
  (386, 35, '2022-07-27', '2027-06-30', 517000, 'Permanent', NULL, NULL, 'SAR', 12, 386),
  (387, 4, '2024-07-19', '2028-06-30', 2345000, 'Permanent', NULL, NULL, 'SAR', 12, 387),
  (388, 44, '2024-07-12', '2027-06-30', 928000, 'Permanent', NULL, NULL, 'SAR', 12, 388),
  (389, 16, '2025-07-20', '2029-06-30', 371000, 'Permanent', NULL, NULL, 'SAR', 12, 389),
  (390, 5, '2025-08-09', '2028-06-30', 7127000, 'Permanent', NULL, NULL, 'SAR', 12, 390),
  (391, 3, '2025-07-02', '2028-06-30', 5788000, 'Permanent', NULL, NULL, 'SAR', 12, 391),
  (392, 23, '2025-07-10', '2028-06-30', 807000, 'Permanent', NULL, NULL, 'SAR', 12, 392),
  (393, 28, '2024-07-29', '2029-06-30', 13981000, 'Permanent', 4861000, 97867000, 'SAR', 12, 393),
  (394, 10, '2025-07-12', '2026-08-16', 9844000, 'Loan', NULL, NULL, 'SAR', 12, 394),
  (395, 6, '2025-07-11', '2029-06-30', 502000, 'Permanent', NULL, NULL, 'SAR', 12, 395),
  (396, 29, '2023-07-09', '2027-06-30', 6314000, 'Permanent', NULL, NULL, 'SAR', 12, 396),
  (397, 17, '2025-08-16', '2026-09-20', 752000, 'Loan', NULL, NULL, 'SAR', 12, 397),
  (398, 25, '2025-07-02', '2029-06-30', 27723000, 'Permanent', 1556000, NULL, 'SAR', 12, 398),
  (399, 66, '2025-08-22', '2029-06-30', 1989000, 'Permanent', NULL, NULL, 'SAR', 12, 399),
  (400, 32, '2024-07-03', '2029-06-30', 16862000, 'Permanent', 1549000, 118034000, 'SAR', 12, 400),
  (401, 19, '2024-07-22', '2027-06-30', 12810000, 'Permanent', 3539000, 64050000, 'SAR', 12, 401),
  (402, 9, '2022-07-22', '2027-06-30', 3856000, 'Permanent', NULL, NULL, 'SAR', 12, 402),
  (403, 34, '2025-08-12', '2027-06-30', 23451000, 'Permanent', NULL, 93804000, 'SAR', 12, 403),
  (404, 37, '2025-07-08', '2028-06-30', 7907000, 'Permanent', NULL, NULL, 'SAR', 12, 404),
  (405, 40, '2024-07-12', '2027-06-30', 3533000, 'Permanent', NULL, NULL, 'SAR', 14, 405),
  (406, 31, '2023-07-04', '2027-06-30', 6817000, 'Permanent', NULL, NULL, 'SAR', 14, 406),
  (407, 50, '2024-07-11', '2027-06-30', 2447000, 'Permanent', NULL, NULL, 'SAR', 14, 407),
  (408, 15, '2025-07-28', '2028-06-30', 760000, 'Permanent', NULL, NULL, 'SAR', 14, 408),
  (409, 5, '2025-07-19', '2030-06-30', 641000, 'Permanent', NULL, NULL, 'SAR', 14, 409),
  (410, 4, '2024-07-13', '2028-06-30', 20033000, 'Permanent', 1506000, 100165000, 'SAR', 14, 410),
  (411, 24, '2025-07-23', '2030-06-30', 12378000, 'Permanent', 3745000, 74268000, 'SAR', 14, 411),
  (412, 3, '2025-08-24', '2027-06-30', 20175000, 'Permanent', NULL, NULL, 'SAR', 14, 412),
  (413, 44, '2023-07-26', '2027-06-30', 18479000, 'Permanent', 4044000, 110874000, 'SAR', 14, 413),
  (414, 35, '2024-07-12', '2029-06-30', 3699000, 'Permanent', NULL, NULL, 'SAR', 14, 414),
  (415, 27, '2022-07-02', '2027-06-30', 791000, 'Permanent', NULL, NULL, 'SAR', 14, 415),
  (416, 23, '2024-07-07', '2029-06-30', 20298000, 'Permanent', 4670000, 162384000, 'SAR', 14, 416),
  (417, 25, '2022-07-19', '2027-06-30', 896000, 'Permanent', NULL, NULL, 'SAR', 14, 417),
  (418, 30, '2022-07-23', '2027-06-30', 4815000, 'Permanent', NULL, NULL, 'SAR', 14, 418),
  (419, 10, '2023-07-03', '2027-06-30', 15725000, 'Permanent', 1110000, 78625000, 'SAR', 14, 419),
  (420, 8, '2025-07-04', '2030-06-30', 796000, 'Permanent', NULL, NULL, 'SAR', 14, 420),
  (421, 20, '2025-07-12', '2030-06-30', 11767000, 'Permanent', 3266000, 94136000, 'SAR', 14, 421),
  (422, 14, '2025-07-23', '2027-06-30', 18293000, 'Permanent', 1624000, NULL, 'SAR', 14, 422),
  (423, 38, '2023-07-02', '2027-06-30', 277000, 'Permanent', NULL, NULL, 'SAR', 14, 423),
  (424, 45, '2023-07-08', '2027-06-30', 3714000, 'Permanent', NULL, NULL, 'SAR', 14, 424),
  (425, 19, '2025-07-02', '2030-06-30', 7679000, 'Permanent', NULL, NULL, 'SAR', 14, 425),
  (426, 77, '2024-07-01', '2029-06-30', 3055000, 'Permanent', NULL, NULL, 'SAR', 14, 426),
  (427, 70, '2025-07-08', '2026-08-12', 2481000, 'Loan', NULL, NULL, 'SAR', 14, 427),
  (428, 37, '2023-07-28', '2027-06-30', 713000, 'Permanent', NULL, NULL, 'SAR', 14, 428),
  (429, 21, '2023-07-07', '2028-06-30', 2714000, 'Permanent', NULL, NULL, 'SAR', 15, 429),
  (430, 31, '2023-07-03', '2027-06-30', 10339000, 'Permanent', 252000, 51695000, 'SAR', 15, 430),
  (431, 12, '2022-07-10', '2027-06-30', 24039000, 'Permanent', 3643000, 120195000, 'SAR', 15, 431),
  (432, 35, '2024-07-24', '2029-06-30', 1482000, 'Permanent', NULL, NULL, 'SAR', 15, 432),
  (433, 16, '2025-07-16', '2030-06-30', 776000, 'Permanent', NULL, NULL, 'SAR', 15, 433),
  (434, 4, '2022-07-12', '2027-06-30', 661000, 'Permanent', NULL, NULL, 'SAR', 15, 434),
  (435, 3, '2024-07-04', '2027-06-30', 1385000, 'Permanent', NULL, NULL, 'SAR', 15, 435),
  (436, 55, '2023-07-10', '2028-06-30', 22104000, 'Permanent', NULL, 110520000, 'SAR', 15, 436),
  (437, 2, '2026-01-12', '2027-06-30', 603000, 'Permanent', NULL, NULL, 'SAR', 15, 437),
  (438, 44, '2022-07-16', '2027-06-30', 8880000, 'Permanent', NULL, NULL, 'SAR', 15, 438),
  (439, 15, '2025-07-06', '2026-08-10', 20745000, 'Loan', NULL, NULL, 'SAR', 15, 439),
  (440, 14, '2023-07-24', '2028-06-30', 992000, 'Permanent', NULL, NULL, 'SAR', 15, 440),
  (441, 10, '2025-07-15', '2029-06-30', 3703000, 'Permanent', NULL, NULL, 'SAR', 15, 441),
  (442, 8, '2023-07-16', '2027-06-30', 931000, 'Permanent', NULL, NULL, 'SAR', 15, 442),
  (443, 18, '2025-07-16', '2028-06-30', 26168000, 'Permanent', 2650000, 183176000, 'SAR', 15, 443),
  (444, 29, '2025-07-22', '2027-06-30', 4381000, 'Permanent', NULL, NULL, 'SAR', 15, 444),
  (445, 30, '2022-07-07', '2027-06-30', 2247000, 'Permanent', NULL, NULL, 'SAR', 15, 445),
  (446, 25, '2024-07-21', '2029-06-30', 450000, 'Permanent', NULL, NULL, 'SAR', 15, 446),
  (447, 77, '2025-07-27', '2030-06-30', 735000, 'Permanent', NULL, NULL, 'SAR', 15, 447),
  (448, 11, '2023-07-15', '2027-06-30', 2766000, 'Permanent', NULL, NULL, 'SAR', 15, 448),
  (449, 19, '2022-07-09', '2027-06-30', 4908000, 'Permanent', NULL, NULL, 'SAR', 15, 449),
  (450, 1, '2025-07-05', '2027-06-30', 5779000, 'Permanent', NULL, NULL, 'SAR', 17, 450),
  (451, 22, '2023-07-05', '2028-06-30', 6997000, 'Permanent', NULL, NULL, 'SAR', 17, 451),
  (452, 27, '2024-07-04', '2027-06-30', 14393000, 'Permanent', 840000, 43179000, 'SAR', 17, 452),
  (453, 5, '2024-07-07', '2028-06-30', 19613000, 'Permanent', 2030000, 78452000, 'SAR', 17, 453),
  (454, 3, '2022-07-18', '2027-06-30', 10363000, 'Permanent', 762000, NULL, 'SAR', 17, 454),
  (455, 15, '2023-07-12', '2027-06-30', 8228000, 'Permanent', 3026000, 24684000, 'SAR', 17, 455),
  (456, 26, '2025-07-17', '2027-06-30', 24828000, 'Permanent', 2520000, 74484000, 'SAR', 17, 456),
  (457, 55, '2024-07-05', '2029-06-30', 15804000, 'Permanent', NULL, NULL, 'SAR', 17, 457),
  (458, 2, '2024-07-27', '2027-06-30', 496000, 'Permanent', NULL, NULL, 'SAR', 17, 458),
  (459, 24, '2025-07-09', '2027-06-30', 4276000, 'Permanent', NULL, NULL, 'SAR', 17, 459),
  (460, 29, '2024-07-31', '2027-06-30', 735000, 'Permanent', NULL, NULL, 'SAR', 17, 460),
  (461, 6, '2023-07-16', '2027-06-30', 2134000, 'Permanent', NULL, NULL, 'SAR', 17, 461),
  (462, 38, '2022-07-13', '2027-06-30', 698000, 'Permanent', NULL, NULL, 'SAR', 17, 462),
  (463, 14, '2025-07-14', '2030-06-30', 6557000, 'Permanent', NULL, NULL, 'SAR', 17, 463),
  (464, 23, '2024-07-06', '2028-06-30', 826000, 'Permanent', NULL, NULL, 'SAR', 17, 464),
  (465, 17, '2026-01-07', '2027-06-30', 758000, 'Permanent', NULL, NULL, 'SAR', 17, 465),
  (466, 25, '2025-07-09', '2027-06-30', 1717000, 'Permanent', NULL, NULL, 'SAR', 17, 466),
  (467, 11, '2024-07-16', '2029-06-30', 7815000, 'Permanent', NULL, NULL, 'SAR', 17, 467),
  (468, 7, '2025-07-28', '2028-06-30', 6661000, 'Permanent', NULL, NULL, 'SAR', 17, 468),
  (469, 99, '2022-07-04', '2027-06-30', 610000, 'Permanent', NULL, NULL, 'SAR', 17, 469),
  (470, 77, '2022-07-05', '2027-06-30', 2274000, 'Permanent', NULL, NULL, 'SAR', 17, 470),
  (471, 32, '2025-07-17', '2028-06-30', 7234000, 'Permanent', NULL, NULL, 'SAR', 17, 471),
  (472, 21, '2023-07-08', '2028-06-30', 5957000, 'Permanent', NULL, NULL, 'SAR', 18, 472),
  (473, 22, '2024-07-05', '2027-06-30', 26754000, 'Permanent', NULL, NULL, 'SAR', 18, 473),
  (474, 40, '2025-07-15', '2030-06-30', 7025000, 'Permanent', NULL, NULL, 'SAR', 18, 474),
  (475, 33, '2025-07-30', '2028-06-30', 819000, 'Permanent', NULL, NULL, 'SAR', 18, 475),
  (476, 27, '2024-07-05', '2027-06-30', 4239000, 'Permanent', NULL, NULL, 'SAR', 18, 476),
  (477, 5, '2025-07-09', '2027-06-30', 16095000, 'Permanent', 2283000, 128760000, 'SAR', 18, 477),
  (478, 35, '2025-07-31', '2027-06-30', 424000, 'Permanent', NULL, NULL, 'SAR', 18, 478),
  (479, 3, '2024-07-24', '2029-06-30', 15834000, 'Permanent', NULL, 126672000, 'SAR', 18, 479),
  (480, 55, '2023-07-27', '2027-06-30', 557000, 'Permanent', NULL, NULL, 'SAR', 18, 480),
  (481, 26, '2023-07-03', '2027-06-30', 8269000, 'Permanent', 4617000, 33076000, 'SAR', 18, 481),
  (482, 16, '2023-07-08', '2027-06-30', 28462000, 'Permanent', NULL, NULL, 'SAR', 18, 482),
  (483, 14, '2022-07-16', '2027-06-30', 16615000, 'Permanent', NULL, NULL, 'SAR', 18, 483),
  (484, 18, '2025-07-18', '2029-06-30', 27244000, 'Permanent', 1459000, NULL, 'SAR', 18, 484),
  (485, 23, '2024-07-02', '2027-06-30', 29299000, 'Permanent', 4875000, 117196000, 'SAR', 18, 485),
  (486, 10, '2025-07-31', '2030-06-30', 719000, 'Permanent', NULL, NULL, 'SAR', 18, 486),
  (487, 29, '2025-08-05', '2029-06-30', 1489000, 'Permanent', NULL, NULL, 'SAR', 18, 487),
  (488, 6, '2026-01-22', '2027-06-30', 4207000, 'Permanent', NULL, NULL, 'SAR', 18, 488),
  (489, 38, '2024-07-18', '2029-06-30', 928000, 'Permanent', NULL, NULL, 'SAR', 18, 489),
  (490, 30, '2025-07-09', '2028-06-30', 6087000, 'Permanent', NULL, NULL, 'SAR', 18, 490),
  (491, 32, '2022-07-02', '2027-06-30', 871000, 'Permanent', NULL, NULL, 'SAR', 18, 491),
  (492, 70, '2023-07-31', '2027-06-30', 4538000, 'Permanent', NULL, NULL, 'SAR', 18, 492),
  (493, 7, '2024-07-15', '2027-06-30', 5104000, 'Permanent', NULL, NULL, 'SAR', 18, 493),
  (494, 11, '2024-07-05', '2028-06-30', 7661000, 'Permanent', NULL, NULL, 'SAR', 18, 494),
  (495, 90, '2026-02-02', '2028-06-30', 149148000, 'Permanent', NULL, NULL, 'SAR', 6, 7);

-- transfers (incoming signings). Al-Ahli rows are REAL (fees in USD); NULL from_club = club outside the league
INSERT INTO transfer (contract_id, transfer_date, fee, transfer_type, currency, add_ons, loan_end_date, from_club_id) VALUES
  (2, '2025-07-29', 34650000, 'permanent', 'USD', NULL, NULL, NULL),
  (14, '2025-07-10', 29300000, 'permanent', 'USD', NULL, NULL, NULL),
  (20, '2025-08-03', 13330000, 'permanent', 'USD', NULL, NULL, 6),
  (26, '2025-07-15', 0, 'free', 'USD', NULL, NULL, NULL),
  (27, '2025-07-21', 76350000, 'permanent', 'USD', NULL, NULL, NULL),
  (30, '2025-08-19', 0, 'free', 'USD', NULL, NULL, NULL),
  (31, '2025-09-01', 3200000, 'loan', 'USD', NULL, '2026-06-30', NULL),
  (36, '2025-07-31', 6665000, 'permanent', 'USD', NULL, NULL, 2),
  (39, '2025-08-19', 0, 'free', 'USD', NULL, NULL, NULL),
  (41, '2025-07-22', 3465000, 'permanent', 'USD', NULL, NULL, 14),
  (42, '2025-09-06', 29300000, 'permanent', 'USD', NULL, NULL, NULL),
  (43, '2025-08-09', 32600000, 'permanent', 'USD', NULL, NULL, NULL),
  (46, '2025-09-01', 10500000, 'permanent', 'USD', NULL, NULL, NULL),
  (51, '2025-08-01', 2400000, 'permanent', 'USD', NULL, NULL, 8),
  (58, '2026-01-04', 11800000, 'permanent', 'USD', NULL, NULL, NULL),
  (65, '2025-07-16', 0, 'free', 'USD', NULL, NULL, 15),
  (68, '2025-08-09', 0, 'free', 'USD', NULL, NULL, NULL),
  (71, '2025-08-31', 11500000, 'permanent', 'USD', NULL, NULL, 16),
  (74, '2025-07-01', 1200000, 'permanent', 'USD', NULL, NULL, NULL),
  (83, '2025-08-16', 30000000, 'permanent', 'USD', NULL, NULL, NULL),
  (85, '2025-09-06', 4000000, 'permanent', 'USD', NULL, NULL, 15),
  (88, '2025-08-13', 0, 'permanent', 'USD', NULL, NULL, 15),
  (90, '2025-09-10', 7000000, 'loan', 'USD', NULL, '2026-06-30', NULL),
  (96, '2025-08-13', 12800000, 'permanent', 'USD', NULL, NULL, 3),
  (99, '2025-07-01', 0, 'free', 'USD', NULL, NULL, 6),
  (106, '2025-09-08', 18800000, 'permanent', 'USD', NULL, NULL, NULL),
  (111, '2025-07-18', 10663000, 'permanent', 'USD', NULL, NULL, 2),
  (116, '2025-09-05', 37500000, 'permanent', 'USD', NULL, NULL, NULL),
  (119, '2025-07-25', 1333000, 'permanent', 'USD', NULL, NULL, NULL),
  (123, '2025-07-28', 0, 'free', 'USD', NULL, NULL, 6),
  (127, '2025-07-01', 2666000, 'permanent', 'USD', NULL, NULL, 5),
  (128, '2025-09-01', 8200000, 'permanent', 'USD', NULL, NULL, NULL),
  (133, '2025-08-17', 16000000, 'permanent', 'USD', NULL, NULL, NULL),
  (134, '2025-07-07', 20000000, 'permanent', 'USD', NULL, NULL, NULL),
  (135, '2025-09-09', 0, 'free', 'USD', NULL, NULL, 11),
  (141, '2025-07-01', 0, 'free', 'USD', NULL, NULL, 8),
  (147, '2025-09-10', 0, 'loan', 'USD', NULL, '2026-06-30', 2),
  (149, '2025-07-01', 1600000, 'permanent', 'USD', NULL, NULL, 2),
  (154, '2025-09-10', 0, 'loan', 'USD', NULL, '2026-06-30', 18),
  (155, '2025-09-10', 0, 'permanent', 'USD', NULL, NULL, 1),
  (158, '2025-09-10', 0, 'permanent', 'USD', NULL, NULL, NULL),
  (161, '2025-08-31', 0, 'loan', 'USD', NULL, '2026-06-30', NULL),
  (162, '2025-08-06', 0, 'free', 'USD', NULL, NULL, 14),
  (168, '2025-08-11', 0, 'loan', 'USD', NULL, '2026-06-30', 7),
  (169, '2025-09-10', 0, 'loan', 'USD', NULL, '2026-01-15', NULL),
  (171, '2025-09-10', 200000, 'loan', 'USD', NULL, '2026-06-30', NULL),
  (173, '2025-07-16', 0, 'permanent', 'USD', NULL, NULL, NULL),
  (177, '2025-08-04', 0, 'free', 'USD', NULL, NULL, NULL),
  (179, '2025-08-04', 0, 'free', 'USD', NULL, NULL, 14),
  (180, '2025-09-06', 0, 'free', 'USD', NULL, NULL, NULL),
  (183, '2025-07-09', 0, 'free', 'USD', NULL, NULL, NULL),
  (189, '2025-08-13', 0, 'loan', 'USD', NULL, '2026-06-30', NULL),
  (190, '2025-08-04', 0, 'loan', 'USD', NULL, '2026-06-30', NULL),
  (191, '2025-07-09', 0, 'free', 'USD', NULL, NULL, 15),
  (193, '2026-01-24', 0, 'free', 'USD', NULL, NULL, NULL),
  (195, '2026-01-24', 0, 'free', 'USD', NULL, NULL, NULL),
  (198, '2025-08-09', 0, 'permanent', 'USD', NULL, NULL, 7),
  (204, '2025-09-08', 400000, 'permanent', 'USD', NULL, NULL, NULL),
  (206, '2026-01-21', 4800000, 'permanent', 'USD', NULL, NULL, 8),
  (208, '2025-09-01', 25750000, 'permanent', 'USD', NULL, NULL, NULL),
  (211, '2026-01-10', 2360000, 'permanent', 'USD', NULL, NULL, NULL),
  (220, '2025-07-01', 0, 'free', 'USD', NULL, NULL, 1),
  (222, '2026-01-21', 8000000, 'permanent', 'USD', NULL, NULL, 8),
  (224, '2026-01-10', 4000000, 'permanent', 'USD', NULL, NULL, 16),
  (233, '2025-08-09', 61750000, 'permanent', 'USD', NULL, NULL, NULL),
  (254, '2025-07-08', 500000, 'loan', 'USD', NULL, '2026-06-30', 10),
  (255, '2025-07-30', 3050000, 'permanent', 'USD', 387000.0, NULL, 8),
  (256, '2025-08-08', 450000, 'permanent', 'USD', NULL, NULL, 1),
  (260, '2026-01-22', 4300000, 'permanent', 'USD', NULL, NULL, 9),
  (266, '2025-07-24', 0, 'free', 'USD', NULL, NULL, NULL),
  (271, '2025-08-13', 0, 'loan', 'USD', NULL, '2026-06-30', 4),
  (272, '2025-08-24', 4650000, 'permanent', 'USD', NULL, NULL, NULL),
  (275, '2025-08-02', 1000000, 'loan', 'USD', NULL, '2026-06-30', 5),
  (284, '2025-07-07', 0, 'free', 'USD', NULL, NULL, NULL),
  (294, '2025-07-01', 1000000, 'loan', 'USD', NULL, '2026-06-30', NULL),
  (296, '2025-07-04', 3300000, 'permanent', 'USD', 635000.0, NULL, NULL),
  (308, '2025-08-08', 0, 'loan', 'USD', NULL, '2026-06-30', 13),
  (309, '2025-08-12', 0, 'free', 'USD', NULL, NULL, NULL),
  (315, '2026-01-19', 0, 'free', 'USD', NULL, NULL, 12),
  (317, '2025-07-03', 500000, 'loan', 'USD', NULL, '2026-06-30', 14),
  (324, '2025-08-10', 14800000, 'permanent', 'USD', 992000.0, NULL, 12),
  (332, '2025-08-11', 5850000, 'permanent', 'USD', NULL, NULL, 3),
  (340, '2025-08-11', 250000, 'loan', 'USD', NULL, '2026-06-30', 16),
  (343, '2025-08-13', 0, 'free', 'USD', NULL, NULL, 6),
  (348, '2026-01-06', 2100000, 'permanent', 'USD', NULL, NULL, 11),
  (350, '2025-08-11', 4550000, 'permanent', 'USD', NULL, NULL, NULL),
  (356, '2025-07-16', 0, 'free', 'USD', NULL, NULL, 4),
  (360, '2026-01-26', 0, 'free', 'USD', NULL, NULL, 6),
  (371, '2025-08-19', 950000, 'permanent', 'USD', NULL, NULL, 4),
  (374, '2025-07-19', 0, 'free', 'USD', NULL, NULL, 13),
  (390, '2025-08-09', 0, 'free', 'USD', NULL, NULL, NULL),
  (394, '2025-07-12', 1000000, 'loan', 'USD', NULL, '2026-06-30', 9),
  (397, '2025-08-16', 250000, 'loan', 'USD', NULL, '2026-06-30', 10),
  (399, '2025-08-22', 2800000, 'permanent', 'USD', NULL, NULL, 13),
  (403, '2025-08-12', 3500000, 'permanent', 'USD', NULL, NULL, NULL),
  (408, '2025-07-28', 850000, 'permanent', 'USD', NULL, NULL, 7),
  (412, '2025-08-24', 19400000, 'permanent', 'USD', NULL, NULL, NULL),
  (422, '2025-07-23', 13500000, 'permanent', 'USD', 1720000.0, NULL, 18),
  (427, '2025-07-08', 0, 'loan', 'USD', NULL, '2026-06-30', 15),
  (437, '2026-01-12', 1100000, 'permanent', 'USD', NULL, NULL, 11),
  (439, '2025-07-06', 500000, 'loan', 'USD', NULL, '2026-06-30', 8),
  (444, '2025-07-22', 5500000, 'permanent', 'USD', 966000.0, NULL, 12),
  (456, '2025-07-17', 13500000, 'permanent', 'USD', NULL, NULL, NULL),
  (459, '2025-07-09', 3300000, 'permanent', 'USD', NULL, NULL, 2),
  (465, '2026-01-07', 3250000, 'permanent', 'USD', 168000.0, NULL, NULL),
  (471, '2025-07-17', 0, 'free', 'USD', NULL, NULL, 1),
  (477, '2025-07-09', 21900000, 'permanent', 'USD', 1359000.0, NULL, 5),
  (478, '2025-07-31', 2200000, 'permanent', 'USD', NULL, NULL, NULL),
  (487, '2025-08-05', 1200000, 'permanent', 'USD', NULL, NULL, 7),
  (488, '2026-01-22', 4900000, 'permanent', 'USD', 408000.0, NULL, 2),
  (490, '2025-07-09', 0, 'free', 'USD', NULL, NULL, 12),
  (495, '2026-02-02', 0, 'free', 'USD', NULL, NULL, 7);

-- head-coach contracts [appointment dates REAL where known; salary/end date SYNTHETIC]
INSERT INTO staff_contract (staff_contract_id, role, start_date, end_date, salary, currency, release_clause, club_id, staff_id) OVERRIDING SYSTEM VALUE VALUES
  (1, 'Head Coach', '2025-07-14', '2028-06-30', 62712000, 'SAR', NULL, 11, 1),
  (2, 'Head Coach', '2025-06-04', '2028-06-30', 28705000, 'SAR', NULL, 6, 2),
  (3, 'Head Coach', '2023-07-19', '2027-06-30', 33309000, 'SAR', NULL, 1, 3),
  (4, 'Head Coach', '2025-12-16', '2027-06-30', 47437000, 'SAR', NULL, 13, 4),
  (5, 'Head Coach', '2025-07-20', '2028-06-30', 69910000, 'SAR', NULL, 2, 5),
  (6, 'Head Coach', '2023-07-06', '2027-06-30', 25366000, 'SAR', NULL, 3, 6),
  (7, 'Head Coach', '2025-07-04', '2027-06-30', 32126000, 'SAR', NULL, 4, 7),
  (8, 'Head Coach', '2025-07-19', '2028-06-30', 60606000, 'SAR', NULL, 5, 8),
  (9, 'Head Coach', '2025-10-07', '2027-06-30', 38326000, 'SAR', NULL, 7, 9),
  (10, 'Head Coach', '2026-04-23', '2029-06-30', 31215000, 'SAR', NULL, 8, 10),
  (11, 'Head Coach', '2025-08-14', '2028-06-30', 38510000, 'SAR', NULL, 9, 11),
  (12, 'Head Coach', '2026-02-08', '2029-06-30', 16549000, 'SAR', NULL, 10, 12),
  (13, 'Head Coach', '2026-03-28', '2028-06-30', 29194000, 'SAR', NULL, 12, 13),
  (14, 'Head Coach', '2026-02-11', '2029-06-30', 60993000, 'SAR', NULL, 14, 14),
  (15, 'Head Coach', '2026-02-18', '2029-06-30', 58713000, 'SAR', NULL, 15, 15),
  (16, 'Head Coach', '2025-07-18', '2027-06-30', 69770000, 'SAR', NULL, 16, 16),
  (17, 'Head Coach', '2026-02-10', '2028-06-30', 46183000, 'SAR', NULL, 17, 17),
  (18, 'Head Coach', '2025-07-05', '2027-06-30', 39470000, 'SAR', NULL, 18, 18);

-- [SYNTHETIC] founded years that were NULL (approximate)
UPDATE club SET founded_year = 1954 WHERE club_id = 14 AND founded_year IS NULL;
UPDATE club SET founded_year = 1976 WHERE club_id = 12 AND founded_year IS NULL;
UPDATE club SET founded_year = 1964 WHERE club_id = 10 AND founded_year IS NULL;
UPDATE club SET founded_year = 2002 WHERE club_id = 9 AND founded_year IS NULL;
UPDATE club SET founded_year = 2016 WHERE club_id = 18 AND founded_year IS NULL;

-- [SYNTHETIC] league prize money (SAR)
UPDATE competition_edition SET prize_money = 250000000 WHERE edition_id = 1 AND prize_money IS NULL;

-- [SYNTHETIC] referee nationality that was unknown
INSERT INTO nationality (nationality_id, country_name) OVERRIDING SYSTEM VALUE SELECT (SELECT MAX(nationality_id) + 1 FROM nationality), 'Somalia' WHERE NOT EXISTS (SELECT 1 FROM nationality WHERE country_name = 'Somalia');
UPDATE referee SET nationality_id = (SELECT nationality_id FROM nationality WHERE country_name = 'Somalia') WHERE first_name = 'Cumar' AND last_name = 'Cartan' AND nationality_id IS NULL;

-- [SYNTHETIC] attendance for matches where the source had none
UPDATE matches SET attendance = 782 WHERE match_id = 1 AND attendance IS NULL;
UPDATE matches SET attendance = 2985 WHERE match_id = 5 AND attendance IS NULL;
UPDATE matches SET attendance = 4854 WHERE match_id = 7 AND attendance IS NULL;
UPDATE matches SET attendance = 3803 WHERE match_id = 8 AND attendance IS NULL;
UPDATE matches SET attendance = 3150 WHERE match_id = 10 AND attendance IS NULL;
UPDATE matches SET attendance = 1408 WHERE match_id = 11 AND attendance IS NULL;
UPDATE matches SET attendance = 11720 WHERE match_id = 12 AND attendance IS NULL;
UPDATE matches SET attendance = 3735 WHERE match_id = 13 AND attendance IS NULL;
UPDATE matches SET attendance = 3322 WHERE match_id = 14 AND attendance IS NULL;
UPDATE matches SET attendance = 10712 WHERE match_id = 15 AND attendance IS NULL;
UPDATE matches SET attendance = 976 WHERE match_id = 16 AND attendance IS NULL;
UPDATE matches SET attendance = 881 WHERE match_id = 17 AND attendance IS NULL;
UPDATE matches SET attendance = 12088 WHERE match_id = 18 AND attendance IS NULL;
UPDATE matches SET attendance = 1858 WHERE match_id = 19 AND attendance IS NULL;
UPDATE matches SET attendance = 935 WHERE match_id = 20 AND attendance IS NULL;
UPDATE matches SET attendance = 2967 WHERE match_id = 21 AND attendance IS NULL;
UPDATE matches SET attendance = 2573 WHERE match_id = 22 AND attendance IS NULL;
UPDATE matches SET attendance = 2075 WHERE match_id = 23 AND attendance IS NULL;
UPDATE matches SET attendance = 35721 WHERE match_id = 24 AND attendance IS NULL;
UPDATE matches SET attendance = 853 WHERE match_id = 25 AND attendance IS NULL;
UPDATE matches SET attendance = 12694 WHERE match_id = 26 AND attendance IS NULL;
UPDATE matches SET attendance = 10601 WHERE match_id = 27 AND attendance IS NULL;
UPDATE matches SET attendance = 8776 WHERE match_id = 28 AND attendance IS NULL;
UPDATE matches SET attendance = 4138 WHERE match_id = 29 AND attendance IS NULL;
UPDATE matches SET attendance = 7675 WHERE match_id = 30 AND attendance IS NULL;
UPDATE matches SET attendance = 10330 WHERE match_id = 31 AND attendance IS NULL;
UPDATE matches SET attendance = 1632 WHERE match_id = 32 AND attendance IS NULL;
UPDATE matches SET attendance = 1315 WHERE match_id = 34 AND attendance IS NULL;
UPDATE matches SET attendance = 8556 WHERE match_id = 35 AND attendance IS NULL;
UPDATE matches SET attendance = 2357 WHERE match_id = 37 AND attendance IS NULL;
UPDATE matches SET attendance = 4126 WHERE match_id = 38 AND attendance IS NULL;
UPDATE matches SET attendance = 1747 WHERE match_id = 40 AND attendance IS NULL;
UPDATE matches SET attendance = 1785 WHERE match_id = 41 AND attendance IS NULL;
UPDATE matches SET attendance = 6220 WHERE match_id = 43 AND attendance IS NULL;
UPDATE matches SET attendance = 8502 WHERE match_id = 44 AND attendance IS NULL;
UPDATE matches SET attendance = 3983 WHERE match_id = 45 AND attendance IS NULL;
UPDATE matches SET attendance = 2337 WHERE match_id = 46 AND attendance IS NULL;
UPDATE matches SET attendance = 2070 WHERE match_id = 47 AND attendance IS NULL;
UPDATE matches SET attendance = 4500 WHERE match_id = 48 AND attendance IS NULL;
UPDATE matches SET attendance = 1721 WHERE match_id = 49 AND attendance IS NULL;
UPDATE matches SET attendance = 2401 WHERE match_id = 52 AND attendance IS NULL;
UPDATE matches SET attendance = 3752 WHERE match_id = 53 AND attendance IS NULL;
UPDATE matches SET attendance = 7828 WHERE match_id = 55 AND attendance IS NULL;
UPDATE matches SET attendance = 12357 WHERE match_id = 56 AND attendance IS NULL;
UPDATE matches SET attendance = 7136 WHERE match_id = 57 AND attendance IS NULL;
UPDATE matches SET attendance = 1315 WHERE match_id = 58 AND attendance IS NULL;
UPDATE matches SET attendance = 14851 WHERE match_id = 59 AND attendance IS NULL;
UPDATE matches SET attendance = 3857 WHERE match_id = 60 AND attendance IS NULL;
UPDATE matches SET attendance = 2551 WHERE match_id = 61 AND attendance IS NULL;
UPDATE matches SET attendance = 9744 WHERE match_id = 62 AND attendance IS NULL;
UPDATE matches SET attendance = 13003 WHERE match_id = 63 AND attendance IS NULL;
UPDATE matches SET attendance = 8539 WHERE match_id = 64 AND attendance IS NULL;
UPDATE matches SET attendance = 998 WHERE match_id = 66 AND attendance IS NULL;
UPDATE matches SET attendance = 1771 WHERE match_id = 67 AND attendance IS NULL;
UPDATE matches SET attendance = 4954 WHERE match_id = 68 AND attendance IS NULL;
UPDATE matches SET attendance = 4702 WHERE match_id = 70 AND attendance IS NULL;
UPDATE matches SET attendance = 21426 WHERE match_id = 72 AND attendance IS NULL;
UPDATE matches SET attendance = 1227 WHERE match_id = 73 AND attendance IS NULL;
UPDATE matches SET attendance = 18630 WHERE match_id = 74 AND attendance IS NULL;
UPDATE matches SET attendance = 19011 WHERE match_id = 75 AND attendance IS NULL;
UPDATE matches SET attendance = 1181 WHERE match_id = 76 AND attendance IS NULL;
UPDATE matches SET attendance = 932 WHERE match_id = 77 AND attendance IS NULL;
UPDATE matches SET attendance = 6806 WHERE match_id = 78 AND attendance IS NULL;
UPDATE matches SET attendance = 4166 WHERE match_id = 79 AND attendance IS NULL;
UPDATE matches SET attendance = 1929 WHERE match_id = 81 AND attendance IS NULL;
UPDATE matches SET attendance = 608 WHERE match_id = 82 AND attendance IS NULL;
UPDATE matches SET attendance = 2916 WHERE match_id = 84 AND attendance IS NULL;
UPDATE matches SET attendance = 1348 WHERE match_id = 85 AND attendance IS NULL;
UPDATE matches SET attendance = 2423 WHERE match_id = 86 AND attendance IS NULL;
UPDATE matches SET attendance = 2370 WHERE match_id = 88 AND attendance IS NULL;
UPDATE matches SET attendance = 12593 WHERE match_id = 89 AND attendance IS NULL;
UPDATE matches SET attendance = 4531 WHERE match_id = 91 AND attendance IS NULL;
UPDATE matches SET attendance = 4386 WHERE match_id = 92 AND attendance IS NULL;
UPDATE matches SET attendance = 13402 WHERE match_id = 94 AND attendance IS NULL;
UPDATE matches SET attendance = 1476 WHERE match_id = 95 AND attendance IS NULL;
UPDATE matches SET attendance = 3875 WHERE match_id = 97 AND attendance IS NULL;
UPDATE matches SET attendance = 10659 WHERE match_id = 98 AND attendance IS NULL;
UPDATE matches SET attendance = 3199 WHERE match_id = 99 AND attendance IS NULL;
UPDATE matches SET attendance = 12709 WHERE match_id = 100 AND attendance IS NULL;
UPDATE matches SET attendance = 1451 WHERE match_id = 103 AND attendance IS NULL;
UPDATE matches SET attendance = 2548 WHERE match_id = 104 AND attendance IS NULL;
UPDATE matches SET attendance = 1920 WHERE match_id = 106 AND attendance IS NULL;
UPDATE matches SET attendance = 3784 WHERE match_id = 108 AND attendance IS NULL;
UPDATE matches SET attendance = 10433 WHERE match_id = 111 AND attendance IS NULL;
UPDATE matches SET attendance = 5377 WHERE match_id = 112 AND attendance IS NULL;
UPDATE matches SET attendance = 12700 WHERE match_id = 114 AND attendance IS NULL;
UPDATE matches SET attendance = 4944 WHERE match_id = 115 AND attendance IS NULL;
UPDATE matches SET attendance = 2703 WHERE match_id = 116 AND attendance IS NULL;
UPDATE matches SET attendance = 3471 WHERE match_id = 117 AND attendance IS NULL;
UPDATE matches SET attendance = 1461 WHERE match_id = 118 AND attendance IS NULL;
UPDATE matches SET attendance = 5839 WHERE match_id = 119 AND attendance IS NULL;
UPDATE matches SET attendance = 2101 WHERE match_id = 121 AND attendance IS NULL;
UPDATE matches SET attendance = 1767 WHERE match_id = 123 AND attendance IS NULL;
UPDATE matches SET attendance = 10752 WHERE match_id = 124 AND attendance IS NULL;
UPDATE matches SET attendance = 41747 WHERE match_id = 125 AND attendance IS NULL;
UPDATE matches SET attendance = 2682 WHERE match_id = 126 AND attendance IS NULL;
UPDATE matches SET attendance = 3463 WHERE match_id = 127 AND attendance IS NULL;
UPDATE matches SET attendance = 7274 WHERE match_id = 128 AND attendance IS NULL;
UPDATE matches SET attendance = 1048 WHERE match_id = 130 AND attendance IS NULL;
UPDATE matches SET attendance = 7434 WHERE match_id = 131 AND attendance IS NULL;
UPDATE matches SET attendance = 13085 WHERE match_id = 132 AND attendance IS NULL;
UPDATE matches SET attendance = 7860 WHERE match_id = 133 AND attendance IS NULL;
UPDATE matches SET attendance = 1198 WHERE match_id = 134 AND attendance IS NULL;
UPDATE matches SET attendance = 5008 WHERE match_id = 135 AND attendance IS NULL;
UPDATE matches SET attendance = 980 WHERE match_id = 138 AND attendance IS NULL;
UPDATE matches SET attendance = 2185 WHERE match_id = 139 AND attendance IS NULL;
UPDATE matches SET attendance = 2301 WHERE match_id = 140 AND attendance IS NULL;
UPDATE matches SET attendance = 7111 WHERE match_id = 141 AND attendance IS NULL;
UPDATE matches SET attendance = 1096 WHERE match_id = 142 AND attendance IS NULL;
UPDATE matches SET attendance = 4877 WHERE match_id = 145 AND attendance IS NULL;
UPDATE matches SET attendance = 1976 WHERE match_id = 146 AND attendance IS NULL;
UPDATE matches SET attendance = 1103 WHERE match_id = 147 AND attendance IS NULL;
UPDATE matches SET attendance = 5233 WHERE match_id = 148 AND attendance IS NULL;
UPDATE matches SET attendance = 2844 WHERE match_id = 149 AND attendance IS NULL;
UPDATE matches SET attendance = 5014 WHERE match_id = 150 AND attendance IS NULL;
UPDATE matches SET attendance = 1343 WHERE match_id = 151 AND attendance IS NULL;
UPDATE matches SET attendance = 19100 WHERE match_id = 153 AND attendance IS NULL;
UPDATE matches SET attendance = 20625 WHERE match_id = 155 AND attendance IS NULL;
UPDATE matches SET attendance = 1481 WHERE match_id = 156 AND attendance IS NULL;
UPDATE matches SET attendance = 1628 WHERE match_id = 157 AND attendance IS NULL;
UPDATE matches SET attendance = 674 WHERE match_id = 158 AND attendance IS NULL;
UPDATE matches SET attendance = 6241 WHERE match_id = 159 AND attendance IS NULL;
UPDATE matches SET attendance = 2528 WHERE match_id = 160 AND attendance IS NULL;
UPDATE matches SET attendance = 2946 WHERE match_id = 162 AND attendance IS NULL;
UPDATE matches SET attendance = 5140 WHERE match_id = 163 AND attendance IS NULL;
UPDATE matches SET attendance = 5876 WHERE match_id = 164 AND attendance IS NULL;
UPDATE matches SET attendance = 42072 WHERE match_id = 165 AND attendance IS NULL;
UPDATE matches SET attendance = 2445 WHERE match_id = 166 AND attendance IS NULL;
UPDATE matches SET attendance = 14001 WHERE match_id = 167 AND attendance IS NULL;
UPDATE matches SET attendance = 1392 WHERE match_id = 168 AND attendance IS NULL;
UPDATE matches SET attendance = 600 WHERE match_id = 169 AND attendance IS NULL;
UPDATE matches SET attendance = 6149 WHERE match_id = 170 AND attendance IS NULL;
UPDATE matches SET attendance = 7146 WHERE match_id = 171 AND attendance IS NULL;
UPDATE matches SET attendance = 2135 WHERE match_id = 172 AND attendance IS NULL;
UPDATE matches SET attendance = 5967 WHERE match_id = 174 AND attendance IS NULL;
UPDATE matches SET attendance = 4149 WHERE match_id = 175 AND attendance IS NULL;
UPDATE matches SET attendance = 2389 WHERE match_id = 176 AND attendance IS NULL;
UPDATE matches SET attendance = 943 WHERE match_id = 179 AND attendance IS NULL;
UPDATE matches SET attendance = 3900 WHERE match_id = 180 AND attendance IS NULL;
UPDATE matches SET attendance = 1304 WHERE match_id = 181 AND attendance IS NULL;
UPDATE matches SET attendance = 1350 WHERE match_id = 182 AND attendance IS NULL;
UPDATE matches SET attendance = 9127 WHERE match_id = 183 AND attendance IS NULL;
UPDATE matches SET attendance = 3422 WHERE match_id = 184 AND attendance IS NULL;
UPDATE matches SET attendance = 5144 WHERE match_id = 188 AND attendance IS NULL;
UPDATE matches SET attendance = 2783 WHERE match_id = 189 AND attendance IS NULL;
UPDATE matches SET attendance = 1930 WHERE match_id = 191 AND attendance IS NULL;
UPDATE matches SET attendance = 600 WHERE match_id = 192 AND attendance IS NULL;
UPDATE matches SET attendance = 1315 WHERE match_id = 193 AND attendance IS NULL;
UPDATE matches SET attendance = 2069 WHERE match_id = 194 AND attendance IS NULL;
UPDATE matches SET attendance = 6592 WHERE match_id = 197 AND attendance IS NULL;
UPDATE matches SET attendance = 18315 WHERE match_id = 198 AND attendance IS NULL;
UPDATE matches SET attendance = 770 WHERE match_id = 199 AND attendance IS NULL;
UPDATE matches SET attendance = 4891 WHERE match_id = 200 AND attendance IS NULL;
UPDATE matches SET attendance = 6491 WHERE match_id = 201 AND attendance IS NULL;
UPDATE matches SET attendance = 2678 WHERE match_id = 202 AND attendance IS NULL;
UPDATE matches SET attendance = 9863 WHERE match_id = 204 AND attendance IS NULL;
UPDATE matches SET attendance = 3980 WHERE match_id = 205 AND attendance IS NULL;
UPDATE matches SET attendance = 1056 WHERE match_id = 206 AND attendance IS NULL;
UPDATE matches SET attendance = 4347 WHERE match_id = 208 AND attendance IS NULL;
UPDATE matches SET attendance = 7488 WHERE match_id = 209 AND attendance IS NULL;
UPDATE matches SET attendance = 600 WHERE match_id = 210 AND attendance IS NULL;
UPDATE matches SET attendance = 10587 WHERE match_id = 211 AND attendance IS NULL;
UPDATE matches SET attendance = 3330 WHERE match_id = 213 AND attendance IS NULL;
UPDATE matches SET attendance = 13343 WHERE match_id = 214 AND attendance IS NULL;
UPDATE matches SET attendance = 1616 WHERE match_id = 216 AND attendance IS NULL;
UPDATE matches SET attendance = 10107 WHERE match_id = 217 AND attendance IS NULL;
UPDATE matches SET attendance = 5402 WHERE match_id = 220 AND attendance IS NULL;
UPDATE matches SET attendance = 2360 WHERE match_id = 221 AND attendance IS NULL;
UPDATE matches SET attendance = 5652 WHERE match_id = 222 AND attendance IS NULL;
UPDATE matches SET attendance = 5334 WHERE match_id = 225 AND attendance IS NULL;
UPDATE matches SET attendance = 2357 WHERE match_id = 226 AND attendance IS NULL;
UPDATE matches SET attendance = 6801 WHERE match_id = 227 AND attendance IS NULL;
UPDATE matches SET attendance = 2520 WHERE match_id = 229 AND attendance IS NULL;
UPDATE matches SET attendance = 5060 WHERE match_id = 231 AND attendance IS NULL;
UPDATE matches SET attendance = 5078 WHERE match_id = 232 AND attendance IS NULL;
UPDATE matches SET attendance = 2273 WHERE match_id = 233 AND attendance IS NULL;
UPDATE matches SET attendance = 6745 WHERE match_id = 234 AND attendance IS NULL;
UPDATE matches SET attendance = 600 WHERE match_id = 235 AND attendance IS NULL;
UPDATE matches SET attendance = 16399 WHERE match_id = 236 AND attendance IS NULL;
UPDATE matches SET attendance = 6327 WHERE match_id = 237 AND attendance IS NULL;
UPDATE matches SET attendance = 24019 WHERE match_id = 238 AND attendance IS NULL;
UPDATE matches SET attendance = 2330 WHERE match_id = 239 AND attendance IS NULL;
UPDATE matches SET attendance = 7198 WHERE match_id = 240 AND attendance IS NULL;
UPDATE matches SET attendance = 927 WHERE match_id = 242 AND attendance IS NULL;
UPDATE matches SET attendance = 955 WHERE match_id = 243 AND attendance IS NULL;
UPDATE matches SET attendance = 3076 WHERE match_id = 244 AND attendance IS NULL;
UPDATE matches SET attendance = 12018 WHERE match_id = 245 AND attendance IS NULL;
UPDATE matches SET attendance = 8129 WHERE match_id = 247 AND attendance IS NULL;
UPDATE matches SET attendance = 3371 WHERE match_id = 248 AND attendance IS NULL;
UPDATE matches SET attendance = 14956 WHERE match_id = 249 AND attendance IS NULL;
UPDATE matches SET attendance = 913 WHERE match_id = 250 AND attendance IS NULL;
UPDATE matches SET attendance = 2449 WHERE match_id = 252 AND attendance IS NULL;
UPDATE matches SET attendance = 10143 WHERE match_id = 253 AND attendance IS NULL;
UPDATE matches SET attendance = 11510 WHERE match_id = 255 AND attendance IS NULL;
UPDATE matches SET attendance = 6352 WHERE match_id = 256 AND attendance IS NULL;
UPDATE matches SET attendance = 3028 WHERE match_id = 257 AND attendance IS NULL;
UPDATE matches SET attendance = 1211 WHERE match_id = 258 AND attendance IS NULL;
UPDATE matches SET attendance = 2384 WHERE match_id = 259 AND attendance IS NULL;
UPDATE matches SET attendance = 4110 WHERE match_id = 260 AND attendance IS NULL;
UPDATE matches SET attendance = 18846 WHERE match_id = 261 AND attendance IS NULL;
UPDATE matches SET attendance = 5424 WHERE match_id = 262 AND attendance IS NULL;
UPDATE matches SET attendance = 5110 WHERE match_id = 263 AND attendance IS NULL;
UPDATE matches SET attendance = 1929 WHERE match_id = 264 AND attendance IS NULL;
UPDATE matches SET attendance = 2214 WHERE match_id = 267 AND attendance IS NULL;
UPDATE matches SET attendance = 3080 WHERE match_id = 268 AND attendance IS NULL;
UPDATE matches SET attendance = 8702 WHERE match_id = 269 AND attendance IS NULL;
UPDATE matches SET attendance = 5262 WHERE match_id = 271 AND attendance IS NULL;
UPDATE matches SET attendance = 8754 WHERE match_id = 273 AND attendance IS NULL;
UPDATE matches SET attendance = 2974 WHERE match_id = 274 AND attendance IS NULL;
UPDATE matches SET attendance = 17058 WHERE match_id = 276 AND attendance IS NULL;
UPDATE matches SET attendance = 6943 WHERE match_id = 277 AND attendance IS NULL;
UPDATE matches SET attendance = 15600 WHERE match_id = 278 AND attendance IS NULL;
UPDATE matches SET attendance = 3545 WHERE match_id = 279 AND attendance IS NULL;
UPDATE matches SET attendance = 10089 WHERE match_id = 280 AND attendance IS NULL;
UPDATE matches SET attendance = 7122 WHERE match_id = 281 AND attendance IS NULL;
UPDATE matches SET attendance = 5286 WHERE match_id = 283 AND attendance IS NULL;
UPDATE matches SET attendance = 17068 WHERE match_id = 284 AND attendance IS NULL;
UPDATE matches SET attendance = 1969 WHERE match_id = 285 AND attendance IS NULL;
UPDATE matches SET attendance = 600 WHERE match_id = 286 AND attendance IS NULL;
UPDATE matches SET attendance = 5856 WHERE match_id = 289 AND attendance IS NULL;
UPDATE matches SET attendance = 4618 WHERE match_id = 290 AND attendance IS NULL;
UPDATE matches SET attendance = 7457 WHERE match_id = 291 AND attendance IS NULL;
UPDATE matches SET attendance = 3467 WHERE match_id = 292 AND attendance IS NULL;
UPDATE matches SET attendance = 1271 WHERE match_id = 293 AND attendance IS NULL;
UPDATE matches SET attendance = 2601 WHERE match_id = 295 AND attendance IS NULL;
UPDATE matches SET attendance = 16255 WHERE match_id = 296 AND attendance IS NULL;
UPDATE matches SET attendance = 1788 WHERE match_id = 297 AND attendance IS NULL;
UPDATE matches SET attendance = 2372 WHERE match_id = 298 AND attendance IS NULL;
UPDATE matches SET attendance = 2406 WHERE match_id = 299 AND attendance IS NULL;
UPDATE matches SET attendance = 600 WHERE match_id = 300 AND attendance IS NULL;
UPDATE matches SET attendance = 1215 WHERE match_id = 301 AND attendance IS NULL;
UPDATE matches SET attendance = 8290 WHERE match_id = 303 AND attendance IS NULL;
UPDATE matches SET attendance = 4208 WHERE match_id = 304 AND attendance IS NULL;
UPDATE matches SET attendance = 4224 WHERE match_id = 305 AND attendance IS NULL;
UPDATE matches SET attendance = 1074 WHERE match_id = 306 AND attendance IS NULL;

SELECT setval(pg_get_serial_sequence('rsl.nationality','nationality_id'), (SELECT MAX(nationality_id) FROM rsl.nationality));
SELECT setval(pg_get_serial_sequence('rsl.player','player_id'), (SELECT MAX(player_id) FROM rsl.player));
SELECT setval(pg_get_serial_sequence('rsl.staff','staff_id'), (SELECT MAX(staff_id) FROM rsl.staff));
SELECT setval(pg_get_serial_sequence('rsl.contract','contract_id'), (SELECT MAX(contract_id) FROM rsl.contract));
SELECT setval(pg_get_serial_sequence('rsl.staff_contract','staff_contract_id'), (SELECT MAX(staff_contract_id) FROM rsl.staff_contract));
COMMIT;
