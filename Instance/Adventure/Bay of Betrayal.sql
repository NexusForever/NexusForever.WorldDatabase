-- --------------------------------------
-- Bay of Betrayal (Adventure)
-- --------------------------------------
SET @WORLD = 3176;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 48316);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 193;
DELETE FROM trigger_volume WHERE id = 100193;

INSERT INTO trigger_volume (id, description) VALUE
    (100193, 'Bay of Betrayal - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100193, 0, 2, 2979, 172.683136, -1242.894409, 127.185326, 172.683136, -1234.894409, 127.185326, 5.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (193, @WORLD, 100193);
