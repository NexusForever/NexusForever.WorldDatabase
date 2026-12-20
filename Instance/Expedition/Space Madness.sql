-- --------------------------------------
-- Rage Logic
-- --------------------------------------
SET @WORLD = 2149;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 37466);

DELETE FROM instance_portal_entrance WHERE id = 60;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (60, @WORLD);
