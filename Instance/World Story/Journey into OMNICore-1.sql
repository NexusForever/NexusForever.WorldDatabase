-- --------------------------------------
-- Jouney into OMNICore-1
-- --------------------------------------
SET @WORLD = 3045;

DELETE FROM map_entrance WHERE mapId = @WORLD;
INSERT INTO map_entrance (mapId, team, worldLocationId) VALUES
    (@WORLD, 0, 45947);

-- Entrance portal (interactive)
DELETE FROM instance_portal WHERE id = 153;
INSERT INTO instance_portal (id, worldId, triggerVolumeId) VALUE
    (153, @WORLD, NULL);
