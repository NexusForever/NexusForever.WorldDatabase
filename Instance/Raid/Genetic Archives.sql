-- --------------------------------------
-- Genetic Archives
-- --------------------------------------
SET @WORLD = 1462;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 24083);

DELETE FROM instance_portal_entrance WHERE id = 102;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (102, @WORLD);
