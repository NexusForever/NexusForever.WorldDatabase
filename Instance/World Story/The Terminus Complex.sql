-- --------------------------------------
-- The Terminus Complex
-- --------------------------------------
SET @WORLD = 2988;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 42563);

DELETE FROM instance_portal_entrance WHERE id = 109;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (109, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 110;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (110, @WORLD);
