-- --------------------------------------
-- Crimelords of Whitevale (Adventure)
-- --------------------------------------
SET @WORLD = 1323;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 32422);
