-- --------------------------------------
-- Quiet Downs
-- --------------------------------------
SET @WORLD = 3044;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 46352);

DELETE FROM instance_portal_entrance WHERE id = 145;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (145, @WORLD);
