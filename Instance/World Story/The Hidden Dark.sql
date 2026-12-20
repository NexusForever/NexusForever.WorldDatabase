-- --------------------------------------
-- The Hidden Dark
-- --------------------------------------
SET @WORLD = 2352;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 39878);

DELETE FROM instance_portal_entrance WHERE id = 100;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (100, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 101;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (101, @WORLD);
