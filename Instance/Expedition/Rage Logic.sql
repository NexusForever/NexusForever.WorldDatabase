-- --------------------------------------
-- Rage Logic
-- --------------------------------------
SET @WORLD = 1627;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 24958);

DELETE FROM instance_portal_entrance WHERE id = 24;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (24, @WORLD);
