-- --------------------------------------
-- Outpost M-13
-- --------------------------------------
SET @WORLD = 1319;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 16970);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 15;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (15, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 29;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (29, @WORLD, NULL);
