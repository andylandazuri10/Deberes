-- EJERCICIO 05: Identificación de números pares e impares

DO $$
DECLARE
    numero INTEGER;
    cantidad_pares INTEGER := 0;
    cantidad_impares INTEGER := 0;

BEGIN
    FOR numero IN 1..20 LOOP

        IF numero % 2 = 0 THEN

            cantidad_pares := cantidad_pares + 1;
            RAISE NOTICE '% es par', numero;

        ELSE

            cantidad_impares := cantidad_impares + 1;
            RAISE NOTICE '% es impar', numero;

        END IF;

    END LOOP;

    RAISE NOTICE '-----------------------------';
    RAISE NOTICE 'Cantidad de pares: %', cantidad_pares;
    RAISE NOTICE 'Cantidad de impares: %', cantidad_impares;

END $$;
