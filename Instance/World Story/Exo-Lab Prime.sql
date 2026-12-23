-- --------------------------------------
-- Exo-Lab Prime
-- --------------------------------------
SET @WORLD = 2173;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 51206);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 78;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (78, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 79;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (79, @WORLD, NULL);
