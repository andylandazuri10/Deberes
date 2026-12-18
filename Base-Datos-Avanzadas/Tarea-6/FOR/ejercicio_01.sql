--- Ejercicio 1
DO $$
DECLARE
    temperaturas NUMERIC[] := ARRAY[18, 20, 22, 19, 25, 23, 17];

    suma_temperaturas NUMERIC := 0;
    promedio NUMERIC;
    temperatura_mayor NUMERIC;
    temperatura_menor NUMERIC;
    dia INTEGER;

BEGIN
    temperatura_mayor := temperaturas[1];
    temperatura_menor := temperaturas[1];

    FOR dia IN 1..7 LOOP

        suma_temperaturas := suma_temperaturas + temperaturas[dia];

        IF temperaturas[dia] > temperatura_mayor THEN
            temperatura_mayor := temperaturas[dia];
        END IF;

        IF temperaturas[dia] < temperatura_menor THEN
            temperatura_menor := temperaturas[dia];
        END IF;

        RAISE NOTICE 'Día %: % grados',
            dia, temperaturas[dia];

    END LOOP;

    promedio := suma_temperaturas / 7;

    RAISE NOTICE '-----------------------------';
    RAISE NOTICE 'Promedio: % grados', promedio;
    RAISE NOTICE 'Temperatura máxima: % grados', temperatura_mayor;
    RAISE NOTICE 'Temperatura mínima: % grados', temperatura_menor;

END $$;
