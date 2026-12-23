-- --------------------------------------
-- Riot in the Void (Adventure)
-- --------------------------------------
-- Matched entry. Location 39189 shares this position and facing. Direct portal arrivals use 43839.
SET @WORLD = 1437;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 21000);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 99;
DELETE FROM trigger_volume WHERE id = 100099;

INSERT INTO trigger_volume (id, description) VALUE
    (100099, 'Riot in the Void - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100099, 0, 2, 22, -2746.385254, -955.588196, -1193.144165, -2746.385254, -947.588196, -1193.144165, 5.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (99, @WORLD, 100099);
