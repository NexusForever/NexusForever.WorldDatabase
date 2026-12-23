-- --------------------------------------
-- The Alpha Sanctum
-- --------------------------------------
SET @WORLD = 3391;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 50124);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 235;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (235, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 236;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (236, @WORLD, NULL);
