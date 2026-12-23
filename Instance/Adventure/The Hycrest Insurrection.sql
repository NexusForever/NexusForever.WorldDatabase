-- --------------------------------------
-- The Hycrest Insurrection (Adventure)
-- --------------------------------------
-- Matched entry. Direct portal arrivals use 43836.
SET @WORLD = 1149;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 13039);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 96;
DELETE FROM trigger_volume WHERE id = 100096;

INSERT INTO trigger_volume (id, description) VALUE
    (100096, 'The Hycrest Insurrection - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100096, 0, 2, 51, 4397.598145, -955.078857, -2127.171387, 4397.598145, -947.078857, -2127.171387, 5.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (96, @WORLD, 100096);
