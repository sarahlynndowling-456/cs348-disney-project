DROP TABLE IF EXISTS parks, lands, attractions, attraction_type, attraction_descriptors, to_do, lightning_lanes;

CREATE TABLE parks(
    id integer PRIMARY KEY,
    name varchar(50)
);
CREATE TABLE lands(
    id integer PRIMARY KEY,
    name varchar(50),
    park_id integer
);
CREATE TABLE attractions(
    id integer PRIMARY KEY,
    name varchar(50),
    land_id integer,
    att_type_id integer,
    descriptors_id integer,
    height_minimum integer
);
CREATE TABLE attraction_type(
    id integer PRIMARY KEY,
    description varchar(50)
);
CREATE TABLE attraction_descriptors(
    id integer PRIMARY KEY,
    description varchar(50)
);
CREATE TABLE lightning_lanes(
    id integer AUTO_INCREMENT PRIMARY KEY,
    attraction_id integer,
    date_ date,
    time_ time
);

CREATE INDEX idx_attractions_descriptor ON attractions(descriptors_id);
CREATE INDEX idx_attractions_land ON attractions(land_id);

INSERT INTO parks VALUES(1,'Magic Kingdom');
INSERT INTO parks VALUES(2,'Hollywood Studios');
INSERT INTO parks VALUES(3,'Animal Kingdom');
INSERT INTO parks VALUES(4,'Epcot');

INSERT INTO lands VALUES(1, 'Adventureland', 1);
INSERT INTO lands VALUES(2, 'Frontierland', 1);
INSERT INTO lands VALUES(3, 'Liberty Square', 1);
INSERT INTO lands VALUES(4, 'Fantasyland', 1);
INSERT INTO lands VALUES(5, 'Tomorrowland', 1);
INSERT INTO lands VALUES(6, 'Galaxy''s Edge', 2);
INSERT INTO lands VALUES(7, 'Toy Story Land', 2);
INSERT INTO lands VALUES(8, 'Sunset Bouldevard', 2);
INSERT INTO lands VALUES(9, 'Hollywood Bouldevard', 2);
INSERT INTO lands VALUES(10, 'Echo Lake', 2);
INSERT INTO lands VALUES(11, 'Pandora', 3);
INSERT INTO lands VALUES(12, 'Discovery Island', 3);
INSERT INTO lands VALUES(13, 'Asia', 3);
INSERT INTO lands VALUES(14, 'Africa', 3);
INSERT INTO lands VALUES(15, 'Conservation Station', 3);
INSERT INTO lands VALUES(16, 'World Nature', 4);
INSERT INTO lands VALUES(17, 'World Celebration', 4);
INSERT INTO lands VALUES(18, 'World Discovery', 4);
INSERT INTO lands VALUES(19, 'World Showcase', 4);
INSERT INTO lands VALUES(20, 'Tropical Americas', 3);

INSERT INTO attraction_type VALUES(1, 'Ride');
INSERT INTO attraction_type VALUES(2, 'Show');

INSERT INTO attraction_descriptors VALUES(1, 'Slow ride');
INSERT INTO attraction_descriptors VALUES(2, 'Spinning ride');
INSERT INTO attraction_descriptors VALUES(3, 'Thrill ride');
INSERT INTO attraction_descriptors VALUES(4, 'Water thrill ride');
INSERT INTO attraction_descriptors VALUES(5, 'Musical');
INSERT INTO attraction_descriptors VALUES(6, 'History');
INSERT INTO attraction_descriptors VALUES(7, 'Stunt');
INSERT INTO attraction_descriptors VALUES(8, 'Story');
INSERT INTO attraction_descriptors VALUES(9, 'Kiddie Coaster');
INSERT INTO attraction_descriptors VALUES(10, 'Go-karts');
INSERT INTO attraction_descriptors VALUES(11, 'Rollercoaster');
INSERT INTO attraction_descriptors VALUES(12, 'Interactive ride');
INSERT INTO attraction_descriptors VALUES(13, 'Comedy');
INSERT INTO attraction_descriptors VALUES(14, 'Motion simulator');
INSERT INTO attraction_descriptors VALUES(15, 'Play');
INSERT INTO attraction_descriptors VALUES(16, 'Elevator drop');
INSERT INTO attraction_descriptors VALUES(17, 'Train');


INSERT INTO attractions VALUES(1, 'Jungle Cruise', 1, 1, 1, 0);
INSERT INTO attractions VALUES(2, 'Magic Carpets', 1, 1, 2, 0);
INSERT INTO attractions VALUES(3, 'Enchanted Tiki Room', 1, 2, 5, 0);
INSERT INTO attractions VALUES(4, 'Pirates of the Caribbean', 1, 1, 1, 0);
INSERT INTO attractions VALUES(5, 'Country Bear Jamboree', 2, 2, 5, 0);
INSERT INTO attractions VALUES(6, 'Tiana''s Bayou', 2, 1, 4, 40);
INSERT INTO attractions VALUES(7, 'Big Thunder Mountain', 2, 1, 3, 38);
INSERT INTO attractions VALUES(8, 'The Hall of Presidents', 3, 2, 6, 0);
INSERT INTO attractions VALUES(9, 'Haunted Mansion', 3, 1, 1, 0);
INSERT INTO attractions VALUES(10, 'It''s a Small World', 4, 1, 1, 0);
INSERT INTO attractions VALUES(11, 'Peter Pan''s Flight', 4, 1, 1, 0);
INSERT INTO attractions VALUES(12, 'PhilharMagic', 4, 2, 5, 0);
INSERT INTO attractions VALUES(13, 'Regal Carrousel', 4, 1, 2, 0);
INSERT INTO attractions VALUES(14, 'Enchanted Tales with Belle', 4, 2, 8, 0);
INSERT INTO attractions VALUES(15, 'Under the Sea - Journey of the Little Mermaid', 4, 1, 1, 0);
INSERT INTO attractions VALUES(16, 'Seven Dwarfs Mine Train', 4, 1, 3, 38);
INSERT INTO attractions VALUES(17, 'The Many Adventures of Winnie the Pooh', 4, 1, 1, 0);
INSERT INTO attractions VALUES(18, 'Mad Tea Party', 4, 1, 2, 0);
INSERT INTO attractions VALUES(19, 'The Barnstormer', 4, 1, 9, 35);
INSERT INTO attractions VALUES(20, 'Dumbo', 4, 1, 2, 0);
INSERT INTO attractions VALUES(21, 'Tomorrowland Speedway', 5, 1, 10, 32);
INSERT INTO attractions VALUES(22, 'TRON', 5, 1, 11, 48);
INSERT INTO attractions VALUES(23, 'Space Mountain', 5, 1, 3, 44);
INSERT INTO attractions VALUES(24, 'Astro Orbiter', 5, 1, 2, 0);
INSERT INTO attractions VALUES(25, 'PeopleMover', 5, 1, 1, 0);
INSERT INTO attractions VALUES(26, 'Carousel of Progress', 5, 2, 5, 0);
INSERT INTO attractions VALUES(27, 'Buzz Lightyear''s Space Ranger Spin', 5, 1, 12, 0);
INSERT INTO attractions VALUES(28, 'Laugh Floor', 5, 2, 13, 0);
INSERT INTO attractions VALUES(29, 'Rise of the Resistance', 6, 1, 3, 40);
INSERT INTO attractions VALUES(30, 'Millennium Falcon: Smugglers Run', 6, 1, 12, 38);
INSERT INTO attractions VALUES(31, 'Alien Swirling Saucers', 7, 1, 2, 32);
INSERT INTO attractions VALUES(32, 'Slinky Dog Dash', 7, 1, 3, 38);
INSERT INTO attractions VALUES(33, 'Toy Story Mania!', 7, 1, 12, 0);
INSERT INTO attractions VALUES(34, 'Mickey and Minnie''s Runaway Railway', 9, 1, 1, 0);
INSERT INTO attractions VALUES(35, 'Star Tours', 10, 1, 14, 40);
INSERT INTO attractions VALUES(36, 'Indiana Jones Epic Stunt Spectacular', 10, 2, 7, 0);
INSERT INTO attractions VALUES(37, 'Beauty and the Beast: Live on Stage', 8, 2, 15, 0);
INSERT INTO attractions VALUES(38, 'Rock ''n'' Roller Coaster', 8, 1, 11, 48);
INSERT INTO attractions VALUES(39, 'Disney Villains: Unfairly Ever After', 8, 2, 5, 0);
INSERT INTO attractions VALUES(40, 'Tower of Terror', 8, 1, 16, 40);
INSERT INTO attractions VALUES(41, 'Wildlife Express Train', 15, 1, 17, 0);
INSERT INTO attractions VALUES(42, 'Walt Disney World Railroad', 4, 1, 17, 0);
INSERT INTO attractions VALUES(43, 'Kilimanjaro Safari', 14, 1, 1, 0);
INSERT INTO attractions VALUES(44, 'Festival of the Lion King', 14, 2, 15, 0);
INSERT INTO attractions VALUES(45, 'Expedition Everest', 13, 1, 11, 44);
INSERT INTO attractions VALUES(46, 'Finding Nemo: The Big Blue... and Beyond!', 20, 2, 15, 0);
INSERT INTO attractions VALUES(47, 'Kali River Rapids', 13, 1, 4, 38);
INSERT INTO attractions VALUES(48, 'Zootopia: Better Together', 12, 2, 8, 0);
INSERT INTO attractions VALUES(49, 'Avatar Flight of Passage', 11, 1, 14, 44);
INSERT INTO attractions VALUES(50, 'Na''vi River Journey', 11, 1, 1, 0);
INSERT INTO attractions VALUES(51, 'Spaceship Earth', 17, 1, 1, 0);
INSERT INTO attractions VALUES(52, 'The Seas with Nemo & Friends', 16, 1, 1, 0);
INSERT INTO attractions VALUES(53, 'Soarin''', 16, 1, 14, 40);
INSERT INTO attractions VALUES(54, 'Living with the Land', 16, 1, 1, 0);
INSERT INTO attractions VALUES(55, 'Journey into Imagination with Figment', 17, 1, 1, 0);
INSERT INTO attractions VALUES(56, 'Guardians of the Galaxy: Cosmic Rewind', 18, 1, 11, 42);
INSERT INTO attractions VALUES(57, 'Mission Space', 18, 1, 14, 40);
INSERT INTO attractions VALUES(58, 'Test Track', 18, 1, 3, 40);
INSERT INTO attractions VALUES(59, 'Gran Fiesta Tour - The Three Caballeros', 19, 1, 1, 0);
INSERT INTO attractions VALUES(60, 'Frozen Ever After', 19, 1, 1, 0);
INSERT INTO attractions VALUES(61, 'Reflections of China', 19, 2, 6, 0);
INSERT INTO attractions VALUES(62, 'The American Adventure', 19, 2, 6, 0);
INSERT INTO attractions VALUES(63, 'Beauty and the Beast Sing-Along', 19, 2, 5, 0);
INSERT INTO attractions VALUES(64, 'Remy''s Ratatouille Adventure', 19, 1, 1, 0);


DROP PROCEDURE IF EXISTS attractions_display;

DELIMITER //
CREATE PROCEDURE attractions_display(
    IN park_id INT,
    IN land_id INT,
    IN att_type INT,
    IN descriptor INT,
    IN height INT)
BEGIN
    SELECT a.name AS Attraction, p.name AS Park, l.name AS Land, t.description AS Type, d.description AS Style, a.height_minimum AS Minimum_Height_in_Inches
    FROM attractions a
    JOIN attraction_descriptors d ON a.descriptors_id = d.id
    JOIN attraction_type t ON a.att_type_id = t.id
    JOIN lands l ON a.land_id = l.id
    JOIN parks p ON l.park_id = p.id
    WHERE (park_id IS NULL OR p.id = park_id) AND (land_id IS NULL OR l.id = land_id)
    AND (att_type IS NULL OR t.id = att_type) AND (descriptor IS NULL OR d.id = descriptor)
    AND (height IS NULL OR a.height_minimum <= height)
    ORDER BY p.name, l.name;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS display_lightning;

DELIMITER //
CREATE PROCEDURE display_lightning()
BEGIN
    SELECT l1.id, l1.date_ AS Date, l1.time_ AS Time, a.name AS Attraction, p.name AS Park, l.name AS Land, t.description AS Type
    FROM lightning_lanes l1
    JOIN attractions a ON l1.attraction_id = a.id
    JOIN attraction_type t ON a.att_type_id = t.id
    JOIN lands l ON a.land_id = l.id
    JOIN parks p ON l.park_id = p.id
    ORDER BY l1.date_, l1.time_;
END //
DELIMITER ;
