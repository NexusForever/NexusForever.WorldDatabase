-- --------------------------------------
-- Rage Logic
-- --------------------------------------
SET @WORLD = 2149;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 37466);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 60;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (60, @WORLD, NULL);
