-- --------------------------------------
-- Abandoned Eldan Test Lab
-- --------------------------------------
SET @WORLD = 1894;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30806);

DELETE FROM instance_portal_entrance WHERE id = 46;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (46, @WORLD);
