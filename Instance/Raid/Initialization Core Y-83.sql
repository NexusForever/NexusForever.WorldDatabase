-- --------------------------------------
-- Initialization Core Y-83
-- --------------------------------------
SET @WORLD = 3040;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 45914);

DELETE FROM instance_portal_entrance WHERE id = 202;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (202, @WORLD);
