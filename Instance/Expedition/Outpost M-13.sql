-- --------------------------------------
-- Outpost M-13
-- --------------------------------------
SET @WORLD = 1319;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 16970);

DELETE FROM instance_portal_entrance WHERE id = 15;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (15, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 29;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (29, @WORLD);
