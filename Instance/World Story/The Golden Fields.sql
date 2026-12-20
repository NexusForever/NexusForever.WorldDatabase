-- --------------------------------------
-- The Golden Fields
-- --------------------------------------
SET @WORLD = 2967;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 41310);

DELETE FROM instance_portal_entrance WHERE id = 107;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (107, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 108;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (108, @WORLD);
