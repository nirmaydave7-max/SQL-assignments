CREATE TABLE users_7 (
    user_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);
INSERT INTO users_7 (user_id, first_name, last_name) VALUES
(1, 'John', 'Smith'),
(2, 'Emma', 'Watson'),
(3, 'Raj', 'Patel'),
(4, 'Maria', 'Garcia'),
(5, 'Liam', 'Brown');
select concat(first_name," ",last_name) from users_7;
CREATE TABLE playlists_4 (
    playlist_id INT PRIMARY KEY,
    song_title VARCHAR(100)
);
INSERT INTO playlists_4 (playlist_id, song_title) VALUES
(1, 'Shape of You'),
(2, 'Blinding Lights'),
(3, 'Levitating'),
(4, 'Bohemian Rhapsody'),
(5, 'Someone Like You');
select upper(song_title) from playlists_4;
CREATE TABLE food_items (
    item_id INT PRIMARY KEY,
    item_code VARCHAR(20)
);
INSERT INTO food_items (item_id, item_code) VALUES
(1, '  F001'),
(2, 'F002  '),
(3, '   F003   '),
(4, 'F004'),
(5, '  F005');
select trim(item_code) from food_items;
CREATE TABLE movies_1 (
    movie_id INT PRIMARY KEY,
    imdb_id VARCHAR(20)
);
INSERT INTO movies_1 (movie_id, imdb_id) VALUES
(1, 'tt1234567'),
(2, 'tt7654321'),
(3, 'tt1122334'),
(4, 'tt9988776'),
(5, 'tt5566778');
select right(imdb_id,7) from movies_1;
CREATE TABLE products_1 (
    product_id INT PRIMARY KEY,
    sku_code VARCHAR(20)
);
INSERT INTO products_1 (product_id, sku_code) VALUES
(1, 'MOB-123-XY'),
(2, 'LAP-456-ZT'),
(3, 'TAB-789-QR'),
(4, 'ACC-321-MN'),
(5, 'HDP-654-BC');
select replace(sku_code,"-","_") as updated_sku from products_1;
