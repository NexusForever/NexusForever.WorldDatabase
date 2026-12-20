-- --------------------------------------
-- Abandoned Eldan Test Lab
-- --------------------------------------
SET @WORLD = 1894;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30806);
