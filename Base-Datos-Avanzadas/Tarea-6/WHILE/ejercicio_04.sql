
-- EJERCICIO 04: Tabla de multiplicar

DO $$
DECLARE
    numero INTEGER := 8;
    contador INTEGER := 1;
    resultado INTEGER;

BEGIN
    WHILE contador <= 10 LOOP

        resultado := numero * contador;

        RAISE NOTICE '% x % = %',
            numero, contador, resultado;

        contador := contador + 1;

    END LOOP;

END $$;
