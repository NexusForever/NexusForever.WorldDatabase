-- --------------------------------------
-- Creepy Cave
-- --------------------------------------
SET @WORLD = 1895;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30807);
