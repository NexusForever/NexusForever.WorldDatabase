-- --------------------------------------
-- Exo-Lab Prime
-- --------------------------------------
SET @WORLD = 2173;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 51206);

DELETE FROM instance_portal_entrance WHERE id = 78;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (78, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 79;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (79, @WORLD);
