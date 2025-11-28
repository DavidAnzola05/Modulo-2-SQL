CREATE INDEX idx_clientes_email
ON CLIENTES(EMAIL);

CREATE INDEX idx_pedidos_cliente_fecha
ON PEDIDOS(ID_CLIENTE, FECHA_PEDIDO);

CREATE UNIQUE INDEX idx_productos_codigo
ON PRODUCTOS(CODIGO_PRODUCTO);

DROP INDEX idx_clientes_email;