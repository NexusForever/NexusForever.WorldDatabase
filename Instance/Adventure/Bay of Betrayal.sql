-- --------------------------------------
-- Bay of Betrayal (Adventure)
-- --------------------------------------
SET @WORLD = 3176;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 48316);

DELETE FROM instance_portal_entrance WHERE id = 193;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (193, @WORLD);
