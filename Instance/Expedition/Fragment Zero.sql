-- --------------------------------------
-- Fragment Zero
-- --------------------------------------
SET @WORLD = 3180;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 48725);

DELETE FROM instance_portal_entrance WHERE id = 183;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (183, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 184;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (184, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 186;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (186, @WORLD);

DELETE FROM instance_portal_entrance WHERE id = 187;
INSERT INTO instance_portal_entrance (id, worldId) VALUE
    (187, @WORLD);
