-- --------------------------------------
-- Crimelords of Whitevale (Adventure)
-- --------------------------------------
SET @WORLD = 1323;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 32422);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 92;
DELETE FROM trigger_volume WHERE id = 100092;

INSERT INTO trigger_volume (id, description) VALUE
    (100092, 'Crimelords of Whitevale - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100092, 0, 2, 22, 2368.681641, -882.342773, -4780.757324, 2368.681641, -874.342773, -4780.757324, 5.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (92, @WORLD, 100092);
