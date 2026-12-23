-- --------------------------------------
-- Redmoon Terror
-- --------------------------------------
SET @WORLD = 3032;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 45834);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 267;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (267, @WORLD, NULL);
