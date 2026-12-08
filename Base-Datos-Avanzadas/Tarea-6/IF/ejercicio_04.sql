---transferencias
DO $$
DECLARE
    saldo NUMERIC(12,2) := 2500.00;
    monto NUMERIC(12,2) := 1500.00;
    cuenta_activa BOOLEAN := TRUE;
    verificacion BOOLEAN := TRUE;
    estado VARCHAR(80);
BEGIN
---primero valida si la cuenta esta activa
    IF NOT cuenta_activa THEN
        estado := 'Transacción rechazada: cuenta inactiva';
---verifica que haya mas saldo que el monto solicitado
    ELSIF monto > saldo THEN
        estado := 'Transacción rechazada: saldo insuficiente';

    ELSE
--- si el monto es mas de 1000
        IF monto > 1000 THEN

            IF verificacion THEN
                estado := 'Transacción autorizada con verificación';
                saldo := saldo - monto;
            ELSE
                estado := 'Transacción rechazada: verificación fallida';
            END IF;

        ELSE
            estado := 'Transacción autorizada';
            saldo := saldo - monto;
        END IF;

    END IF;

    RAISE NOTICE 'Estado: %', estado;
    RAISE NOTICE 'Saldo disponible: $%', saldo;

END $$;
