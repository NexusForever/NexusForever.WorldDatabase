-- --------------------------------------
-- Warplot
-- --------------------------------------
SET @WORLD = 1610;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 27860),
    (@WORLD, 1, 27859);
