-- EJERCICIO 03: Tabla de multiplicar

DO $$
DECLARE
    numero INTEGER := 7;
    resultado INTEGER;
    contador INTEGER;

BEGIN
    RAISE NOTICE 'Tabla de multiplicar del %', numero;

    FOR contador IN 1..10 LOOP

        resultado := numero * contador;

        RAISE NOTICE '% x % = %',
            numero, contador, resultado;

    END LOOP;

END $$;
