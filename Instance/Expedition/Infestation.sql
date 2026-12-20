-- --------------------------------------
-- Infestation
-- --------------------------------------
SET @WORLD = 1232;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 15568); -- or maybe 49654

DELETE FROM instance_portal_entrance WHERE id = 7;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (7, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 31;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (31, @WORLD);
