-- --------------------------------------
-- Abandoned Eldan Test Lab
-- --------------------------------------
SET @WORLD = 1894;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30806);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 46;
DELETE FROM trigger_volume WHERE id = 100046;

INSERT INTO trigger_volume (id, description) VALUE
    (100046, 'Abandoned Eldan Test Lab - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100046, 0, 2, 1229, 1457.240234, -717.28125, 1390.371094, 1457.240234, -712.28125, 1390.371094, 3.25),
    (100046, 1, 2, 1229, 1489.240234, -717.15625, 1486.371094, 1489.240234, -712.15625, 1486.371094, 3.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (46, @WORLD, 100046);
