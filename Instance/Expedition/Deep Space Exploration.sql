-- --------------------------------------
-- Deep Space Exploration
-- --------------------------------------
SET @WORLD = 2188;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 38906);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 67;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (67, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 68;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (68, @WORLD, NULL);
