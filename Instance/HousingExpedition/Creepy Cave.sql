-- --------------------------------------
-- Creepy Cave
-- --------------------------------------
SET @WORLD = 1895;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30807);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 72;
DELETE FROM trigger_volume WHERE id = 100072;

INSERT INTO trigger_volume (id, description) VALUE
    (100072, 'Creepy Cave - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100072, 0, 2, 1229, 1489.341797, -714.764526, 1393.171875, 1489.341797, -710.764526, 1393.171875, 1.5);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (72, @WORLD, 100072);

-- Exit portal
-- Estimated from one return through the passage.
DELETE FROM instance_portal WHERE id = 73;
DELETE FROM trigger_volume WHERE id = 100073;

INSERT INTO trigger_volume (id, description) VALUE
    (100073, 'Creepy Cave - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100073, 0, 2, @WORLD, -0.054299, 1.909627, -6.269691, -0.054299, 7.909627, -6.269691, 2.5);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (73, NULL, 100073);
