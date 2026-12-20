-- --------------------------------------
-- Datascape
-- --------------------------------------
SET @WORLD = 1333;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 19279);
