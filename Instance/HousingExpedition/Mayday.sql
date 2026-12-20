-- --------------------------------------
-- Mayday
-- --------------------------------------
SET @WORLD = 1901;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30815);

DELETE FROM instance_portal_entrance WHERE id = 74;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (74, @WORLD);
