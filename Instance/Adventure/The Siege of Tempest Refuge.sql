-- ----------------------------------------
-- The Siege of Tempest Refuge (Adventure)
-- ----------------------------------------
SET @WORLD = 1233;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 15587);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 89;
DELETE FROM trigger_volume WHERE id = 100089;

INSERT INTO trigger_volume (id, description) VALUE
    (100089, 'The Siege of Tempest Refuge - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100089, 0, 2, 51, 2700.90918, -1229.026001, 928.46936, 2700.90918, -1221.026001, 928.46936, 5.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (89, @WORLD, 100089);
