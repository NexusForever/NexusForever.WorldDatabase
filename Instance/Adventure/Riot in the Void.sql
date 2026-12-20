-- --------------------------------------
-- Riot in the Void (Adventure)
-- --------------------------------------
-- Matched entry. Location 39189 shares this position and facing. Direct portal arrivals use 43839.
SET @WORLD = 1437;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 21000);

DELETE FROM instance_portal_entrance WHERE id = 99;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (99, @WORLD);
