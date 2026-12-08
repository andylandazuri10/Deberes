---Sistema de descuentos por valor de compra
DO $$
DECLARE
    subtotal NUMERIC(10,2) := 1250.00;
    descuento NUMERIC(10,2) := 0;
    total NUMERIC(10,2);
BEGIN

    IF subtotal >= 1000 THEN
        descuento := subtotal * 0.15;

    ELSIF subtotal >= 500 THEN
        descuento := subtotal * 0.10;

    ELSIF subtotal >= 200 THEN
        descuento := subtotal * 0.05;

    ELSE
        descuento := 0;
    END IF;

    total := subtotal - descuento;

    RAISE NOTICE 'Subtotal: $%', subtotal;
    RAISE NOTICE 'Descuento: $%', descuento;
    RAISE NOTICE 'Total a pagar: $%', total;

END $$;
