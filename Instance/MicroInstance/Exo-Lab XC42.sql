-- --------------------------------------
-- Exo-Lab XC42
-- --------------------------------------
SET @WORLD = 1833;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 44841);

DELETE FROM instance_portal_entrance WHERE id = 34;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (34, @WORLD);
