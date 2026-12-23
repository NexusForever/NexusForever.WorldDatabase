-- --------------------------------------
-- Exo-Lab XC42
-- --------------------------------------
SET @WORLD = 1833;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 44841);

-- Entrance portal
DELETE FROM instance_portal WHERE id = 34;
DELETE FROM trigger_volume WHERE id = 100034;

INSERT INTO trigger_volume (id, description) VALUE
    (100034, 'Exo-Lab XC42 - Entrance');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100034, 0, 2, 1061, 2228.5625, -879.092712, 3768.582031, 2228.5625, -872.092712, 3768.582031, 8.5);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (34, @WORLD, 100034);

-- Exit portal
DELETE FROM instance_portal WHERE id = 35;
DELETE FROM trigger_volume WHERE id = 100035;

INSERT INTO trigger_volume (id, description) VALUE
    (100035, 'Exo-Lab XC42 - Exit');

INSERT INTO trigger_volume_bound (id, `index`, type, worldId, minX, minY, minZ, maxX, maxY, maxZ, radius) VALUES
    (100035, 0, 2, @WORLD, -181.037048, 13.763054, 161.347183, -181.037048, 20.763054, 161.347183, 4.75);

INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (35, NULL, 100035);
