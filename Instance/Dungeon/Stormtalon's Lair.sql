-- --------------------------------------
-- Stormtalon's Lair (Dungeon)
-- --------------------------------------
SET @WORLD = 382;
SET @EVENTID = 145;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 1275);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 13;
DELETE FROM trigger_volume WHERE id = 100013;

INSERT INTO trigger_volume (id, description) VALUE
    (100013, 'Stormtalon''s Lair - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100013, 0, 2, 51, 5597.289062, -1007.707703, -1787.266724, 5597.289062, -999.707703, -1787.266724, 5.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (13, @WORLD, 100013);

-- Exit portal
DELETE FROM instance_portal WHERE id = 14;
DELETE FROM trigger_volume WHERE id = 100014;

INSERT INTO trigger_volume (id, description) VALUE
    (100014, 'Stormtalon''s Lair - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100014, 0, 0, @WORLD, 27.948082, 6.225292, -21.599798, 36.598082, 16.225292, -10.099798, 0);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (14, NULL, 100014);
