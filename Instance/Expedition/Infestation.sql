-- --------------------------------------
-- Infestation
-- --------------------------------------
SET @WORLD = 1232;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 15568); -- or maybe 49654

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 7;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (7, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 31;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (31, @WORLD, NULL);
