-- --------------------------------------
-- The Melting Pot
-- --------------------------------------
SET @WORLD = 1896;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30808);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 49;
DELETE FROM trigger_volume WHERE id = 100049;

INSERT INTO trigger_volume (id, description) VALUE
    (100049, 'The Melting Pot - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100049, 0, 2, 1229, 1461.539062, -715.705566, 1395.152344, 1461.539062, -711.705566, 1395.152344, 1.75),
    (100049, 1, 2, 1229, 1493.539062, -715.580566, 1395.152344, 1493.539062, -711.580566, 1395.152344, 1.75),
    (100049, 2, 2, 1229, 1493.539062, -715.580566, 1491.152344, 1493.539062, -711.580566, 1491.152344, 1.75);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (49, @WORLD, 100049);

-- Exit portal
-- Estimated from the return path, with no matching dialog packet.
DELETE FROM instance_portal WHERE id = 50;
DELETE FROM trigger_volume WHERE id = 100050;

INSERT INTO trigger_volume (id, description) VALUE
    (100050, 'The Melting Pot - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100050, 0, 2, @WORLD, 1.662006, -5.961182, 22.948261, 1.662006, 0.038818, 22.948261, 2);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (50, NULL, 100050);
