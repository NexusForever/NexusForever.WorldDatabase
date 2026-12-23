-- --------------------------------------
-- Truthbound Ascendancy
-- --------------------------------------
SET @WORLD = 1318;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 17279);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 136;
DELETE FROM trigger_volume WHERE id = 100136;

INSERT INTO trigger_volume (id, description) VALUE
    (100136, 'Truthbound Ascendancy - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100136, 0, 2, 51, 2430.433105, -1000.443787, 196.988708, 2430.433105, -995.443787, 196.988708, 4.5);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (136, @WORLD, 100136);

-- Exit portal
DELETE FROM instance_portal WHERE id = 137;
DELETE FROM trigger_volume WHERE id = 100137;

INSERT INTO trigger_volume (id, description) VALUE
    (100137, 'Truthbound Ascendancy - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100137, 0, 2, @WORLD, 2.788732, -227.73053, 0.33547, 2.788732, -220.23053, 0.33547, 4.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (137, NULL, 100137);
