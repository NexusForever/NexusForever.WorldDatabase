-- --------------------------------------
-- Mayday
-- --------------------------------------
SET @WORLD = 1901;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30815);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 74;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (74, @WORLD, NULL);
