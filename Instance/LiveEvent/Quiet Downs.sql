-- --------------------------------------
-- Quiet Downs
-- --------------------------------------
SET @WORLD = 3044;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 46352);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 145;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (145, @WORLD, NULL);
