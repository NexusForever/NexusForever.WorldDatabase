-- --------------------------------------
-- Creepy Cave
-- --------------------------------------
SET @WORLD = 1895;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30807);

DELETE FROM instance_portal_entrance WHERE id = 72;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (72, @WORLD);
