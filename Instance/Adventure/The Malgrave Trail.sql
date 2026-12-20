-- --------------------------------------
-- The Malgrave Trail (Adventure)
-- --------------------------------------
SET @WORLD = 1181;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 42206);

DELETE FROM instance_portal_entrance WHERE id = 95;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (95, @WORLD);
