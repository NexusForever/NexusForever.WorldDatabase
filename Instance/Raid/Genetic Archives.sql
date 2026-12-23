-- --------------------------------------
-- Genetic Archives
-- --------------------------------------
SET @WORLD = 1462;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 24083);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 102;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (102, @WORLD, NULL);
