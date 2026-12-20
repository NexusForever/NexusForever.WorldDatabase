-- --------------------------------------
-- Datascape
-- --------------------------------------
SET @WORLD = 1333;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 19279);

DELETE FROM instance_portal_entrance WHERE id = 83;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (83, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 131;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (131, @WORLD);
