-- --------------------------------------
-- The Melting Pot
-- --------------------------------------
SET @WORLD = 1896;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30808);
