-- --------------------------------------
-- Deep Space Exploration
-- --------------------------------------
SET @WORLD = 2188;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 38906);

DELETE FROM instance_portal_entrance WHERE id = 67;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (67, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 68;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (68, @WORLD);
