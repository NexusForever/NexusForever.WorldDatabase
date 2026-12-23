-- --------------------------------------
-- Fragment Zero
-- --------------------------------------
SET @WORLD = 3180;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUE
    (@WORLD, 0, 48725);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 183;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (183, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 184;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (184, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 186;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (186, @WORLD, NULL);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 187;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (187, @WORLD, NULL);
