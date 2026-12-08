--- sistema de notas
DO $$
DECLARE
    nota NUMERIC(4,2) := 8.75;
    estado VARCHAR(30);
BEGIN

    IF nota < 0 OR nota > 10 THEN
        RAISE NOTICE 'Error: calificación fuera de rango';

    ELSIF nota >= 9 THEN
        estado := 'Excelente';

    ELSIF nota >= 7 THEN
        estado := 'Aprobado';

    ELSIF nota >= 5 THEN
        estado := 'Supletorio';

    ELSE
        estado := 'Reprobado';
    END IF;

    IF nota >= 0 AND nota <= 10 THEN
        RAISE NOTICE 'Calificación: %', nota;
        RAISE NOTICE 'Estado académico: %', estado;
    END IF;

END $$;
