-- --------------------------------------
-- The Malgrave Trail (Adventure)
-- --------------------------------------
SET @WORLD = 1181;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 42206);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 95;
DELETE FROM trigger_volume WHERE id = 100095;

INSERT INTO trigger_volume (id, description) VALUE
    (100095, 'The Malgrave Trail - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100095, 0, 2, 1061, 1885.220581, -991.678406, 1258.924072, 1885.220581, -983.678406, 1258.924072, 5.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (95, @WORLD, 100095);
