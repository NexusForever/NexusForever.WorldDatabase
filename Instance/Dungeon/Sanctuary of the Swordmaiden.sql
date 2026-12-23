-- --------------------------------------
-- Sanctuary of the Swordmaiden (Dungeon)
-- --------------------------------------
SET @WORLD = 1271;
SET @EVENTID = 166;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 16348);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 52;
DELETE FROM trigger_volume WHERE id = 100052;

INSERT INTO trigger_volume (id, description) VALUE
    (100052, 'Sanctuary of the Swordmaiden - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100052, 0, 2, 22, 549.619995, -541.926636, -3800.947998, 549.619995, -531.926636, -3800.947998, 3.75);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (52, @WORLD, 100052);

-- Exit portal
DELETE FROM instance_portal WHERE id = 51;
DELETE FROM trigger_volume WHERE id = 100051;

INSERT INTO trigger_volume (id, description) VALUE
    (100051, 'Sanctuary of the Swordmaiden - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100051, 0, 2, @WORLD, 4259.38623, -843.484619, -4264.408691, 4259.38623, -831.484619, -4264.408691, 4);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (51, NULL, 100051);
