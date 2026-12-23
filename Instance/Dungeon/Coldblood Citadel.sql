-- --------------------------------------
-- Coldblood Citadel (Dungeon)
-- --------------------------------------
SET @WORLD = 3522;
SET @EVENTID = 907;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 53153);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 269;
DELETE FROM trigger_volume WHERE id = 100269;

INSERT INTO trigger_volume (id, description) VALUE
    (100269, 'Coldblood Citadel - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100269, 0, 2, 3335, -1158.810059, -656.082336, 762.481018, -1158.810059, -650.082336, 762.481018, 6.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (269, @WORLD, 100269);

-- Exit portal
-- Estimated from one ascent through portal 270. Portal 271 is interactive.
DELETE FROM instance_portal WHERE id = 270;
DELETE FROM trigger_volume WHERE id = 100270;

INSERT INTO trigger_volume (id, description) VALUE
    (100270, 'Coldblood Citadel - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100270, 0, 2, @WORLD, 675.30603, -456.22226, -321.882996, 675.30603, -449.72226, -321.882996, 2.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (270, NULL, 100270);
