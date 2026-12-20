-- --------------------------------------
-- Truthbound Ascendancy
-- --------------------------------------
SET @WORLD = 1318;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 17279);

DELETE FROM instance_portal_entrance WHERE id = 136;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (136, @WORLD);
