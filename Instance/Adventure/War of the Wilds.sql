-- --------------------------------------
-- War of the Wilds (Adventure)
-- --------------------------------------
SET @WORLD = 1393;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 19180);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 94;
DELETE FROM trigger_volume WHERE id = 100094;

INSERT INTO trigger_volume (id, description) VALUE
    (100094, 'War of the Wilds - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100094, 0, 2, 51, 3313.878662, -1020.572205, -907.3703, 3313.878662, -1012.572205, -907.3703, 5.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (94, @WORLD, 100094);
