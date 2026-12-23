-- --------------------------------------
-- Ruins of Kel Voreth (Dungeon)
-- --------------------------------------
SET @WORLD = 1336;
SET @EVENTID = 161;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 18557);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 26;
DELETE FROM trigger_volume WHERE id = 100026;

INSERT INTO trigger_volume (id, description) VALUE
    (100026, 'Ruins of Kel Voreth - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100026, 0, 2, 22, -756.649658, -812.981384, -435.662354, -756.649658, -806.981384, -435.662354, 6);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (26, @WORLD, 100026);

-- Exit portal
DELETE FROM instance_portal WHERE id = 25;
DELETE FROM trigger_volume WHERE id = 100025;

INSERT INTO trigger_volume (id, description) VALUE
    (100025, 'Ruins of Kel Voreth - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100025, 0, 2, @WORLD, 55.902554, -856.495789, 75.707123, 55.902554, -847.995789, 75.707123, 6.5);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (25, NULL, 100025);
