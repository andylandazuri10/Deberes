
-- EJERCICIO 03: Control de intentos de acceso

DO $$
DECLARE
    contrasena_correcta TEXT := '1234';
    contrasena_ingresada TEXT := '0000';
    intentos INTEGER := 0;
    acceso BOOLEAN := FALSE;

BEGIN
    WHILE intentos < 3 AND acceso = FALSE LOOP

        intentos := intentos + 1;

        IF contrasena_ingresada = contrasena_correcta THEN

            acceso := TRUE;
            RAISE NOTICE 'Acceso autorizado';

        ELSE

            RAISE NOTICE 'Contraseña incorrecta. Intento: %', intentos;

        END IF;

    END LOOP;

    IF acceso = FALSE THEN
        RAISE NOTICE 'Acceso bloqueado';
    END IF;

END $$;
