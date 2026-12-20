-- --------------------------------------
-- The Alpha Sanctum
-- --------------------------------------
SET @WORLD = 3391;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 50124);

DELETE FROM instance_portal_entrance WHERE id = 235;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (235, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 236;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (236, @WORLD);
