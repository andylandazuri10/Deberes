
-- EJERCICIO 04: Categorías de productos

DO $$
DECLARE
    codigo_producto INTEGER := 2;
    categoria TEXT;

BEGIN
    CASE codigo_producto
        WHEN 1 THEN
            categoria := 'Tecnología';

        WHEN 2 THEN
            categoria := 'Alimentación';

        WHEN 3 THEN
            categoria := 'Ropa';

        WHEN 4 THEN
            categoria := 'Hogar';

        ELSE
            categoria := 'Categoría desconocida';
    END CASE;

    RAISE NOTICE 'Código del producto: %', codigo_producto;
    RAISE NOTICE 'Categoría: %', categoria;

END $$;
