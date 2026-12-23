-- --------------------------------------
-- Protogames Academy (Dungeon)
-- --------------------------------------
SET @WORLD = 3173;
SET @EVENTID = 667;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 48284);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 170;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (170, @WORLD, NULL);
