-- --------------------------------------
-- Redmoon Terror
-- --------------------------------------
SET @WORLD = 3032;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 45834);

DELETE FROM instance_portal_entrance WHERE id = 267;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (267, @WORLD);
