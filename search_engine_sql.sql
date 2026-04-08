CREATE DATABASE IF NOT EXISTS news_engine;
USE news_engine;

CREATE TABLE articles (
  id            INT PRIMARY KEY AUTO_INCREMENT,
  title         VARCHAR(200)  NOT NULL,
  topic         VARCHAR(50)   NOT NULL,
  source        VARCHAR(100),
  content_url   VARCHAR(255),
  published_at  DATETIME      DEFAULT CURRENT_TIMESTAMP,
  view_count    INT           DEFAULT 0
);

CREATE TABLE users (
  id         INT PRIMARY KEY AUTO_INCREMENT,
  name       VARCHAR(100) NOT NULL,
  email      VARCHAR(100) UNIQUE NOT NULL,
  joined_at  DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reading_history (
  id              INT PRIMARY KEY AUTO_INCREMENT,
  user_id         INT NOT NULL,
  article_id      INT NOT NULL,
  action          ENUM('read','skipped','bookmarked','shared') NOT NULL,
  time_spent_sec  INT DEFAULT 0,
  interacted_at   DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id)    REFERENCES users(id)    ON DELETE CASCADE,
  FOREIGN KEY (article_id) REFERENCES articles(id) ON DELETE CASCADE
);

CREATE TABLE user_topic_affinity (
  user_id    INT          NOT NULL,
  topic      VARCHAR(50)  NOT NULL,
  score      DECIMAL(8,2) DEFAULT 0.00,
  updated_at DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, topic),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

INSERT INTO users (name, email) VALUES
  ('Saksham Srivastva',  'saksham12@gmail.com'),
  ('Roshani Mishra',     'roshanimishra18@gmail.com'),
  ('Janhvi Chaturvedi',  'janhvichaturvedi11@gmail.com'),
  ('Risha Singh',        'rishasingh2308@gmail.com'),
  ('Aditya Verma',       'aditya22@gmail.com');

INSERT INTO articles (title, topic, source, published_at) VALUES
  ('OpenAI launches GPT-5 with reasoning upgrade',           'Tech',     'TechCrunch',     NOW() - INTERVAL 1 HOUR),
  ('Apple reveals M4 chip for MacBook Pro 2025',             'Tech',     'The Verge',      NOW() - INTERVAL 3 HOUR),
  ('Indian startup raises $50M for AI coding tool',          'Tech',     'Inc42',          NOW() - INTERVAL 5 HOUR),
  ('Google fires 200 engineers after AI restructure',        'Tech',     'Wired',          NOW() - INTERVAL 8 HOUR),
  ('Meta open-sources its next-gen language model',          'Tech',     'Reuters',        NOW() - INTERVAL 10 HOUR),
  ('RBI holds repo rate at 6.5% amid inflation concerns',    'Finance',  'Economic Times', NOW() - INTERVAL 2 HOUR),
  ('Sensex crosses 85,000 for first time in history',        'Finance',  'Mint',           NOW() - INTERVAL 4 HOUR),
  ('Bitcoin hits $100K — what experts are saying',           'Finance',  'Bloomberg',      NOW() - INTERVAL 6 HOUR),
  ('Adani Group announces $10B renewable energy fund',       'Finance',  'Business Today', NOW() - INTERVAL 9 HOUR),
  ('Zepto eyes IPO at $5B valuation in 2025',                'Finance',  'Inc42',          NOW() - INTERVAL 12 HOUR),
  ('India wins T20 World Cup — Rohit leads chase',           'Sports',   'ESPNcricinfo',   NOW() - INTERVAL 1 HOUR),
  ('Neeraj Chopra breaks own javelin world record',          'Sports',   'Sportstar',      NOW() - INTERVAL 3 HOUR),
  ('IPL 2025 auction: Top 10 buys revealed',                 'Sports',   'Cricbuzz',       NOW() - INTERVAL 7 HOUR),
  ('Real Madrid signs Mbappe for record 200M',               'Sports',   'BBC Sport',      NOW() - INTERVAL 11 HOUR),
  ('PV Sindhu announces retirement from badminton',          'Sports',   'Sportstar',      NOW() - INTERVAL 15 HOUR),
  ('Budget 2025: Key highlights for middle class',           'Politics', 'NDTV',           NOW() - INTERVAL 2 HOUR),
  ('India-US trade deal signed at G20 summit',               'Politics', 'The Hindu',      NOW() - INTERVAL 5 HOUR),
  ('Karnataka election results: Congress wins majority',     'Politics', 'Times of India', NOW() - INTERVAL 8 HOUR),
  ('PM Modi visits UAE — 5 key agreements signed',           'Politics', 'Hindustan Times',NOW() - INTERVAL 10 HOUR),
  ('Supreme Court rules on EVM controversy',                 'Politics', 'Indian Express', NOW() - INTERVAL 14 HOUR),
  ('AIIMS study: Intermittent fasting reduces diabetes risk','Health',   'AIIMS Journal',  NOW() - INTERVAL 3 HOUR),
  ('New dengue vaccine approved in India',                   'Health',   'Times of India', NOW() - INTERVAL 6 HOUR),
  ('Screen time over 4hrs linked to teen depression',        'Health',   'WHO Report',     NOW() - INTERVAL 9 HOUR),
  ('India launches free mental health helpline',             'Health',   'NDTV Health',    NOW() - INTERVAL 12 HOUR),
  ('Study: Walking 8,000 steps/day cuts heart risk by 40%', 'Health',   'Lancet',         NOW() - INTERVAL 18 HOUR);

INSERT INTO reading_history (user_id, article_id, action, time_spent_sec) VALUES
  (1, 1,  'read',       320),
  (1, 2,  'bookmarked', 480),
  (1, 3,  'read',       210),
  (1, 4,  'shared',     150),
  (1, 5,  'read',       390),
  (1, 6,  'read',       180),
  (1, 7,  'bookmarked', 540),
  (1, 8,  'read',       120),
  (1, 11, 'skipped',    10),
  (1, 16, 'skipped',    8),
  (2, 21, 'read',       400),
  (2, 22, 'bookmarked', 600),
  (2, 23, 'shared',     300),
  (2, 24, 'read',       250),
  (2, 25, 'read',       480),
  (2, 16, 'read',       320),
  (2, 17, 'bookmarked', 450),
  (2, 18, 'read',       200),
  (2, 1,  'skipped',    5),
  (2, 11, 'skipped',    6),
  (3, 11, 'read',       500),
  (3, 12, 'shared',     350),
  (3, 13, 'bookmarked', 420),
  (3, 14, 'read',       380),
  (3, 15, 'read',       290),
  (3, 1,  'read',       210),
  (3, 2,  'read',       180),
  (3, 3,  'shared',     160),
  (3, 21, 'skipped',    7),
  (3, 16, 'skipped',    9),
  (4, 6,  'bookmarked', 600),
  (4, 7,  'read',       450),
  (4, 8,  'read',       380),
  (4, 9,  'shared',     310),
  (4, 10, 'read',       280),
  (4, 21, 'read',       350),
  (4, 22, 'bookmarked', 520),
  (4, 23, 'read',       240),
  (4, 11, 'skipped',    4),
  (4, 1,  'skipped',    6);

INSERT INTO user_topic_affinity (user_id, topic, score)
SELECT
  rh.user_id,
  a.topic,
  SUM(
    CASE rh.action
      WHEN 'read'       THEN 2
      WHEN 'bookmarked' THEN 5
      WHEN 'shared'     THEN 4
      WHEN 'skipped'    THEN -1
      ELSE 0
    END
    + (rh.time_spent_sec / 60.0)
  ) AS score
FROM reading_history rh
JOIN articles a ON rh.article_id = a.id
GROUP BY rh.user_id, a.topic
ON DUPLICATE KEY UPDATE
  score      = VALUES(score),
  updated_at = NOW();

DELIMITER $$

CREATE PROCEDURE get_user_feed(IN p_user_id INT)
BEGIN
  IF (SELECT COUNT(*) FROM user_topic_affinity WHERE user_id = p_user_id) > 0 THEN
    SELECT
      u.name        AS user_name,
      a.title,
      a.topic,
      a.source,
      ROUND(uta.score, 2) AS affinity_score,
      a.published_at
    FROM articles a
    JOIN user_topic_affinity uta ON a.topic = uta.topic AND uta.user_id = p_user_id
    JOIN users u ON u.id = p_user_id
    WHERE a.published_at >= NOW() - INTERVAL 24 HOUR
    ORDER BY uta.score DESC, a.published_at DESC
    LIMIT 10;
  ELSE
    SELECT
      u.name        AS user_name,
      a.title,
      a.topic,
      a.source,
      COUNT(rh.id)  AS popularity_score,
      a.published_at
    FROM articles a
    LEFT JOIN reading_history rh ON a.id = rh.article_id
    JOIN users u ON u.id = p_user_id
    WHERE a.published_at >= NOW() - INTERVAL 48 HOUR
    GROUP BY a.id, a.title, a.topic, a.source, a.published_at, u.name
    ORDER BY popularity_score DESC
    LIMIT 10;
  END IF;
END$$

CREATE PROCEDURE get_trending_feed()
BEGIN
  SELECT
    a.title,
    a.topic,
    a.source,
    COUNT(rh.id)                     AS total_interactions,
    ROUND(AVG(rh.time_spent_sec), 1) AS avg_read_sec
  FROM articles a
  JOIN reading_history rh ON a.id = rh.article_id
  GROUP BY a.id, a.title, a.topic, a.source
  ORDER BY total_interactions DESC
  LIMIT 10;
END$$

CREATE PROCEDURE get_user_stats()
BEGIN
  SELECT
    u.name,
    COUNT(rh.id)                                               AS total_interactions,
    SUM(CASE WHEN rh.action = 'read'       THEN 1 ELSE 0 END) AS reads,
    SUM(CASE WHEN rh.action = 'bookmarked' THEN 1 ELSE 0 END) AS bookmarks,
    SUM(CASE WHEN rh.action = 'shared'     THEN 1 ELSE 0 END) AS shares,
    SUM(CASE WHEN rh.action = 'skipped'    THEN 1 ELSE 0 END) AS skips,
    ROUND(COALESCE(SUM(rh.time_spent_sec), 0) / 60.0, 1)      AS total_minutes_read
  FROM users u
  LEFT JOIN reading_history rh ON u.id = rh.user_id
  GROUP BY u.id, u.name
  ORDER BY total_minutes_read DESC;
END$$

CREATE TRIGGER after_read_insert
AFTER INSERT ON reading_history
FOR EACH ROW
BEGIN
  IF NEW.action = 'read' THEN
    UPDATE articles
    SET view_count = view_count + 1
    WHERE id = NEW.article_id;
  END IF;
END$$

DELIMITER ;

CALL get_user_feed(1);
CALL get_user_feed(2);
CALL get_user_feed(3);
CALL get_user_feed(4);
CALL get_user_feed(5);
CALL get_trending_feed();
CALL get_user_stats();
