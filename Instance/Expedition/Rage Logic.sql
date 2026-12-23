-- --------------------------------------
-- Rage Logic
-- --------------------------------------
SET @WORLD = 1627;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 24958);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 24;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (24, @WORLD, NULL);
