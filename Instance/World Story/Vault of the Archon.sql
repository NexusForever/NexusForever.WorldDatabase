-- --------------------------------------
-- Vault of the Archon
-- --------------------------------------
SET @WORLD = 3009;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 44941);

DELETE FROM instance_portal_entrance WHERE id = 258;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (258, @WORLD);
