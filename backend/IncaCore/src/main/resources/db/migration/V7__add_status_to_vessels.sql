-- V7__add_status_to_vessels.sql

-- 1) Agregar la columna con tipo texto
--ALTER TABLE vessels
--ADD COLUMN status VARCHAR(50);

-- 2) Inicializar todas las embarcaciones con un valor por defecto
-- (ajustá "ACTIVE" a un valor válido de tu enum VesselStatus)
UPDATE vessels
SET status = 'ACTIVE'
WHERE status IS NULL;

-- 3) Si querés que no acepte nulos en el futuro
ALTER TABLE vessels
ALTER COLUMN status SET NOT NULL;
