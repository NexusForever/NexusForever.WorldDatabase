-- --------------------------------------
-- Exo-Lab X39
-- --------------------------------------
SET @WORLD = 2189;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 38927);

DELETE FROM instance_portal_entrance WHERE id = 80;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (80, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 81;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (81, @WORLD);
