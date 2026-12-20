-- --------------------------------------
-- Gauntlet
-- --------------------------------------
SET @WORLD = 2183;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 38838);

DELETE FROM instance_portal_entrance WHERE id = 70;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (70, @WORLD);
