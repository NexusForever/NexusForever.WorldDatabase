-- --------------------------------------
-- The Golden Fields
-- --------------------------------------
SET @WORLD = 2967;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 41310);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 107;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (107, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 108;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (108, @WORLD, NULL);
