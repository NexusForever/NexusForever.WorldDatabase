-- --------------------------------------
-- Kel Voreth Underforge
-- --------------------------------------
SET @WORLD = 1892;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 30062);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 39;
DELETE FROM trigger_volume WHERE id = 100039;

INSERT INTO trigger_volume (id, description) VALUE
    (100039, 'Kel Voreth Underforge - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100039, 0, 2, 1229, 1455.59375, -713.093872, 1488.449219, 1455.59375, -709.093872, 1488.449219, 3.25),
    (100039, 1, 2, 1229, 1487.59375, -713.093872, 1392.449219, 1487.59375, -709.093872, 1392.449219, 3.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (39, @WORLD, 100039);

-- Exit portal
DELETE FROM instance_portal WHERE id = 40;
DELETE FROM trigger_volume WHERE id = 100040;

INSERT INTO trigger_volume (id, description) VALUE
    (100040, 'Kel Voreth Underforge - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100040, 0, 2, @WORLD, 0.392166, -1.03119, 84.21447, 0.392166, 5.96881, 84.21447, 1.25);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (40, NULL, 100040);
