
-- EJERCICIO 01: Clasificación de calificaciones

DO $$
DECLARE
    calificacion NUMERIC := 8.5;
    resultado TEXT;

BEGIN
    CASE
        WHEN calificacion >= 9 THEN
            resultado := 'Excelente';

        WHEN calificacion >= 7 THEN
            resultado := 'Bueno';

        WHEN calificacion >= 5 THEN
            resultado := 'Regular';

        ELSE
            resultado := 'Insuficiente';
    END CASE;

    RAISE NOTICE 'Calificación: %', calificacion;
    RAISE NOTICE 'Rendimiento: %', resultado;

END $$;
