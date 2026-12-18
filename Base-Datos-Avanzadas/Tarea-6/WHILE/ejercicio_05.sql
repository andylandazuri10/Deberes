
-- EJERCICIO 05: Cálculo de ahorro acumulado

DO $$
DECLARE
    ahorro_actual NUMERIC := 100;
    ahorro_mensual NUMERIC := 50;
    meta_ahorro NUMERIC := 500;
    meses INTEGER := 0;

BEGIN
    WHILE ahorro_actual < meta_ahorro LOOP

        meses := meses + 1;
        ahorro_actual := ahorro_actual + ahorro_mensual;

        RAISE NOTICE 'Mes %: ahorro acumulado $%',
            meses, ahorro_actual;

    END LOOP;

    RAISE NOTICE '-----------------------------';
    RAISE NOTICE 'Meta alcanzada';
    RAISE NOTICE 'Meses necesarios: %', meses;
    RAISE NOTICE 'Ahorro final: $%', ahorro_actual;

END $$;
