
-- EJERCICIO 02: Menú de operaciones

DO $$
DECLARE
    opcion INTEGER := 3;
    numero_uno NUMERIC := 20;
    numero_dos NUMERIC := 5;
    resultado NUMERIC;

BEGIN
    CASE opcion
        WHEN 1 THEN
            resultado := numero_uno + numero_dos;

        WHEN 2 THEN
            resultado := numero_uno - numero_dos;

        WHEN 3 THEN
            resultado := numero_uno * numero_dos;

        WHEN 4 THEN
            IF numero_dos <> 0 THEN
                resultado := numero_uno / numero_dos;
            ELSE
                RAISE NOTICE 'Error: división entre cero';
            END IF;

        ELSE
            RAISE NOTICE 'Opción no válida';
    END CASE;

    IF opcion BETWEEN 1 AND 3 OR
       (opcion = 4 AND numero_dos <> 0) THEN

        RAISE NOTICE 'Resultado: %', resultado;

    END IF;

END $$;
