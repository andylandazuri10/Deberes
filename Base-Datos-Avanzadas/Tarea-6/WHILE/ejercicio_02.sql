
-- EJERCICIO 02: Suma de números consecutivos

DO $$
DECLARE
    limite INTEGER := 10;
    numero INTEGER := 1;
    suma INTEGER := 0;

BEGIN
    WHILE numero <= limite LOOP

        suma := suma + numero;
        numero := numero + 1;

    END LOOP;

    RAISE NOTICE 'La suma total es: %', suma;

END $$;

