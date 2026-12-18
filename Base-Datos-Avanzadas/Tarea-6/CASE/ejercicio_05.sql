
-- EJERCICIO 05: Cálculo de descuentos

DO $$
DECLARE
    nivel_cliente INTEGER := 3;
    precio_compra NUMERIC := 200;
    porcentaje_descuento NUMERIC := 0;
    descuento NUMERIC;
    precio_final NUMERIC;

BEGIN
    CASE nivel_cliente
        WHEN 1 THEN
            porcentaje_descuento := 0;

        WHEN 2 THEN
            porcentaje_descuento := 0.05;

        WHEN 3 THEN
            porcentaje_descuento := 0.10;

        WHEN 4 THEN
            porcentaje_descuento := 0.15;

        ELSE
            RAISE NOTICE 'Nivel de cliente no válido';
    END CASE;

    IF nivel_cliente BETWEEN 1 AND 4 THEN

        descuento := precio_compra * porcentaje_descuento;
        precio_final := precio_compra - descuento;

        RAISE NOTICE 'Precio original: $%', precio_compra;
        RAISE NOTICE 'Descuento aplicado: $%', descuento;
        RAISE NOTICE 'Precio final: $%', precio_final;

    END IF;

END $$;
