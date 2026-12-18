
-- EJERCICIO 01: Conteo de números

DO $$
DECLARE
    contador INTEGER := 1;

BEGIN
    WHILE contador <= 10 LOOP

        RAISE NOTICE 'Número: %', contador;

        contador := contador + 1;

    END LOOP;

END $$;
