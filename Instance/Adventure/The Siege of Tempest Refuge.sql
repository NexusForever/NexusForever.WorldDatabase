-- ----------------------------------------
-- The Siege of Tempest Refuge (Adventure)
-- ----------------------------------------
SET @WORLD = 1233;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 15587);

DELETE FROM instance_portal_entrance WHERE id = 89;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (89, @WORLD);
