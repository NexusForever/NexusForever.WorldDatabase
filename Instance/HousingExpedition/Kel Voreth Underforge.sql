-- --------------------------------------
-- Kel Voreth Underforge
-- --------------------------------------
SET @WORLD = 1892;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30062);

DELETE FROM instance_portal_entrance WHERE id = 39;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (39, @WORLD);
