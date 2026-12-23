-- --------------------------------------
-- Initialization Core Y-83
-- --------------------------------------
SET @WORLD = 3040;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 45914);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 202;
DELETE FROM trigger_volume WHERE id = 100202;

INSERT INTO trigger_volume (id, description) VALUE
    (100202, 'Initialization Core Y-83 - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100202, 0, 2, 1061, 4413.629883, -910.763672, -4419.32666, 4413.629883, -903.763672, -4419.32666, 6.5);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (202, @WORLD, 100202);
