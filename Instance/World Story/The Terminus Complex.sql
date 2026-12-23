-- --------------------------------------
-- The Terminus Complex
-- --------------------------------------
SET @WORLD = 2988;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 42563);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 109;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (109, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 110;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (110, @WORLD, NULL);
