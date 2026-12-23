-- --------------------------------------
-- The Hidden Dark
-- --------------------------------------
SET @WORLD = 2352;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 39878);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 100;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (100, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 101;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (101, @WORLD, NULL);
