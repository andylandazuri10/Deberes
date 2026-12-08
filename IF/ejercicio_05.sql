---bonos por ventas
DO $$
DECLARE
    empleado VARCHAR(50) := 'Carlos Mendoza';
    ventas NUMERIC(10,2) := 6500.00;
    antiguedad INTEGER := 7;

    bonificacion_ventas NUMERIC(10,2) := 0;
    bono_antiguedad NUMERIC(10,2) := 0;
    total_bonificacion NUMERIC(10,2);
BEGIN
--- depende de las ventas se condiciona el porcentaje del bono
    IF ventas >= 5000 THEN
        bonificacion_ventas := ventas * 0.15;

    ELSIF ventas >= 3000 THEN
        bonificacion_ventas := ventas * 0.10;

    ELSIF ventas >= 1000 THEN
        bonificacion_ventas := ventas * 0.05;

    ELSE
        bonificacion_ventas := 0;
    END IF;
--- si tiene mas de 5 años de antiguedad tiene bono
    IF antiguedad > 5 THEN
        bono_antiguedad := 200;
    ELSE
        bono_antiguedad := 0;
    END IF;

    total_bonificacion :=
        bonificacion_ventas + bono_antiguedad;

    RAISE NOTICE 'Empleado: %', empleado;
    RAISE NOTICE 'Ventas mensuales: $%', ventas;
    RAISE NOTICE 'Bonificación por ventas: $%', bonificacion_ventas;
    RAISE NOTICE 'Bono por antigüedad: $%', bono_antiguedad;
    RAISE NOTICE 'Total de bonificaciones: $%', total_bonificacion;

END $$;
