---inventario de productos
DO $$
DECLARE
    producto VARCHAR(50) := 'Teclado mecánico';
    stock INTEGER := 7;
    pedido INTEGER := 0;
    estado VARCHAR(30);
BEGIN

    IF stock = 0 THEN
        estado := 'Agotado';
        pedido := 50 - stock;

    ELSIF stock < 10 THEN
        estado := 'Inventario crítico';
        pedido := 50 - stock;

    ELSIF stock <= 30 THEN
        estado := 'Inventario bajo';

    ELSE
        estado := 'Inventario suficiente';
    END IF;

    RAISE NOTICE 'Producto: %', producto;
    RAISE NOTICE 'Stock actual: %', stock;
    RAISE NOTICE 'Estado: %', estado;

    IF pedido >= 0 THEN
        RAISE NOTICE 'Solicitar unidades: %', pedido;
    ELSE
        RAISE NOTICE 'No requiere reposición inmediata';
    END IF;

END $$;
