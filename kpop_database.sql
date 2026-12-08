-- K-POP PLANET database schema + starter data
-- Compatible with SQLite 3. Run: sqlite3 kpop_planet.db < kpop_database.sql

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS playlist_tracks;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS albums;
DROP TABLE IF EXISTS artists;

CREATE TABLE artists (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL CHECK(category IN ('Boy Group','Girl Group','Soloist','Other')),
    debut_date TEXT,
    company TEXT,
    bio TEXT,
    featured_release TEXT,
    theme_color TEXT
);

CREATE TABLE artist_members (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    artist_id INTEGER NOT NULL,
    member_name TEXT NOT NULL,
    FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE CASCADE
);

CREATE TABLE albums (
    id INTEGER PRIMARY KEY,
    artist_id INTEGER NOT NULL,
    title TEXT NOT NULL,
    release_year INTEGER,
    album_type TEXT,
    FOREIGN KEY (artist_id) REFERENCES artists(id) ON DELETE CASCADE
);

CREATE TABLE playlists (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    mood TEXT,
    description TEXT
);

CREATE TABLE playlist_tracks (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    playlist_id INTEGER NOT NULL,
    track_title TEXT NOT NULL,
    FOREIGN KEY (playlist_id) REFERENCES playlists(id) ON DELETE CASCADE
);

INSERT INTO artists VALUES
(1,'BTS','Boy Group','2013-06-13','BIGHIT MUSIC','A seven-member group known for music that spans hip-hop, pop, and many other styles.','MAP OF THE SOUL: 7','#a78bfa'),
(2,'BLACKPINK','Girl Group','2016-08-08','YG Entertainment','A four-member group with a bold pop sound and distinctive performance style.','THE ALBUM','#fb7185'),
(3,'SEVENTEEN','Boy Group','2015-05-26','PLEDIS Entertainment','A thirteen-member group recognized for its performance, vocal, and hip-hop units.','FML','#60a5fa'),
(4,'CORTIS','Boy Group','2025-08-18','BIGHIT MUSIC','A five-member boy group. Starter profile; update release details as needed.','Update this field','#34d399'),
(5,'TWICE','Girl Group','2015-10-20','JYP Entertainment','A nine-member group known for bright melodies and energetic performances.','Formula of Love: O+T=<3','#f9a8d4'),
(6,'Stray Kids','Boy Group','2018-03-25','JYP Entertainment','An eight-member group known for self-produced music and high-energy performances.','★★★★★ (5-STAR)','#fbbf24');

INSERT INTO artist_members (artist_id, member_name) VALUES
(1,'RM'),(1,'Jin'),(1,'SUGA'),(1,'j-hope'),(1,'Jimin'),(1,'V'),(1,'Jung Kook'),
(2,'JISOO'),(2,'JENNIE'),(2,'ROSÉ'),(2,'LISA'),
(3,'S.Coups'),(3,'Jeonghan'),(3,'Joshua'),(3,'Jun'),(3,'Hoshi'),(3,'Wonwoo'),(3,'Woozi'),(3,'DK'),(3,'Mingyu'),(3,'The8'),(3,'Seungkwan'),(3,'Vernon'),(3,'Dino'),
(4,'MARTIN'),(4,'JAMES'),(4,'JUHOON'),(4,'SEONGHYEON'),(4,'KEONHO'),
(5,'NAYEON'),(5,'JEONGYEON'),(5,'MOMO'),(5,'SANA'),(5,'JIHYO'),(5,'MINA'),(5,'DAHYUN'),(5,'CHAEYOUNG'),(5,'TZUYU'),
(6,'Bang Chan'),(6,'Lee Know'),(6,'Changbin'),(6,'Hyunjin'),(6,'HAN'),(6,'Felix'),(6,'Seungmin'),(6,'I.N');

INSERT INTO albums VALUES
(101,1,'MAP OF THE SOUL: 7',2020,'Studio Album'),
(102,2,'THE ALBUM',2020,'Studio Album'),
(103,3,'FML',2023,'Mini Album'),
(104,5,'Formula of Love: O+T=<3',2021,'Studio Album'),
(105,6,'★★★★★ (5-STAR)',2023,'Studio Album');

INSERT INTO playlists VALUES
(201,'Main Character Energy','Confident','A starter playlist theme for bold, high-energy tracks.'),
(202,'Soft & Dreamy','Chill','A softer playlist theme for quiet evenings.'),
(203,'Dance Practice Mode','Energetic','A playlist theme for dance practice and motivation.');

INSERT INTO playlist_tracks (playlist_id, track_title) VALUES
(201,'Add your favorite title'),(201,'Add your favorite title'),
(202,'Add your favorite title'),(202,'Add your favorite title'),
(203,'Add your favorite title'),(203,'Add your favorite title');
