
-- EJERCICIO 03: Clasificación de días de la semana

DO $$
DECLARE
    numero_dia INTEGER := 6;
    nombre_dia TEXT;
    tipo_dia TEXT;

BEGIN
    CASE numero_dia
        WHEN 1 THEN
            nombre_dia := 'Lunes';
            tipo_dia := 'Laborable';

        WHEN 2 THEN
            nombre_dia := 'Martes';
            tipo_dia := 'Laborable';

        WHEN 3 THEN
            nombre_dia := 'Miércoles';
            tipo_dia := 'Laborable';

        WHEN 4 THEN
            nombre_dia := 'Jueves';
            tipo_dia := 'Laborable';

        WHEN 5 THEN
            nombre_dia := 'Viernes';
            tipo_dia := 'Laborable';

        WHEN 6 THEN
            nombre_dia := 'Sábado';
            tipo_dia := 'Descanso';

        WHEN 7 THEN
            nombre_dia := 'Domingo';
            tipo_dia := 'Descanso';

        ELSE
            nombre_dia := 'Desconocido';
            tipo_dia := 'No válido';
    END CASE;

    RAISE NOTICE 'Día: %', nombre_dia;
    RAISE NOTICE 'Tipo: %', tipo_dia;

END $$;
