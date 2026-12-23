-- --------------------------------------
-- Gauntlet
-- --------------------------------------
SET @WORLD = 2183;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 38838);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 70;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (70, @WORLD, NULL);
