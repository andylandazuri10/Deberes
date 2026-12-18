-- EJERCICIO 02: Control de ventas diarias

DO $$
DECLARE
    ventas NUMERIC[] := ARRAY[80, 120, 150, 90, 200, 110, 75];

    meta_diaria NUMERIC := 100;
    total_ventas NUMERIC := 0;
    dias_meta INTEGER := 0;
    mejor_venta NUMERIC;
    mejor_dia INTEGER;
    dia INTEGER;

BEGIN
    mejor_venta := ventas[1];
    mejor_dia := 1;

    FOR dia IN 1..7 LOOP

        total_ventas := total_ventas + ventas[dia];

        IF ventas[dia] >= meta_diaria THEN
            dias_meta := dias_meta + 1;
        END IF;

        IF ventas[dia] > mejor_venta THEN
            mejor_venta := ventas[dia];
            mejor_dia := dia;
        END IF;

        RAISE NOTICE 'Día %: $%', dia, ventas[dia];

    END LOOP;

    RAISE NOTICE '-----------------------------';
    RAISE NOTICE 'Total vendido: $%', total_ventas;
    RAISE NOTICE 'Días que alcanzaron la meta: %', dias_meta;
    RAISE NOTICE 'Mejor día: %', mejor_dia;
    RAISE NOTICE 'Mayor venta: $%', mejor_venta;

END $$;
