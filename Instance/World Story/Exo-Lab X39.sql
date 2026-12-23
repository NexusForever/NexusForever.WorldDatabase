-- --------------------------------------
-- Exo-Lab X39
-- --------------------------------------
SET @WORLD = 2189;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 38927);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 80;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (80, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 81;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (81, @WORLD, NULL);
