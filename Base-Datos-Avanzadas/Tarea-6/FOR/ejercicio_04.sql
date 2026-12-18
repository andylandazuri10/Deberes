-- EJERCICIO 04: Conteo regresivo

DO $$
DECLARE
    numero_inicial INTEGER := 10;
    contador INTEGER;

BEGIN
    RAISE NOTICE 'Iniciando cuenta regresiva...';

    FOR contador IN REVERSE numero_inicial..0 LOOP

        RAISE NOTICE '%', contador;

    END LOOP;

    RAISE NOTICE '¡Finalizado!';

END $$;
