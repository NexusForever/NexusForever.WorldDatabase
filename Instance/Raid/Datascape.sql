-- --------------------------------------
-- Datascape
-- --------------------------------------
SET @WORLD = 1333;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 19279);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 83;
DELETE FROM trigger_volume WHERE id = 100083;

INSERT INTO trigger_volume (id, description) VALUE
    (100083, 'Datascape - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100083, 0, 2, 1229, 1455.789062, -712.364624, 1392.195312, 1455.789062, -706.364624, 1392.195312, 6.25),
    (100083, 1, 2, 1229, 1487.789062, -712.239563, 1392.195312, 1487.789062, -706.239563, 1392.195312, 6.25),
    (100083, 2, 2, 1229, 1487.789062, -712.239563, 1488.195312, 1487.789062, -706.239563, 1488.195312, 6.25),
    (100083, 3, 2, 3174, 239.789062, -712.239563, -303.804688, 239.789062, -706.239563, -303.804688, 6.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (83, @WORLD, 100083);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 131;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (131, @WORLD, NULL);
