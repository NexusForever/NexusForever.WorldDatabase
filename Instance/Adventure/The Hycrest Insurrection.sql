-- --------------------------------------
-- The Hycrest Insurrection (Adventure)
-- --------------------------------------
-- Matched entry. Direct portal arrivals use 43836.
SET @WORLD = 1149;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 13039);

DELETE FROM instance_portal_entrance WHERE id = 96;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (96, @WORLD);
