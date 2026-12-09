# pyrefly: ignore [missing-import]
import pyodbc
from password_utils import verify_password, hash_password
from db_config import DB_CONFIG

def get_db_connection():
    conn_str = f"DRIVER={DB_CONFIG['driver']};SERVER={DB_CONFIG['server']};DATABASE={DB_CONFIG['database']};Trusted_Connection={DB_CONFIG['trusted_connection']};"
    return pyodbc.connect(conn_str)

# --- GESTIÓN DE USUARIOS ---

def get_user_by_email(correo):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT id FROM Usuarios WHERE correo = ?", (correo,))
        row = cursor.fetchone()
        conn.close()
        return row
    except Exception as e:
        print(f"Error al buscar usuario: {e}")
        return None

def get_user_info_by_email(correo):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT nombre, correo, telefono, rol, ISNULL(foto_perfil, 'Perfil.png') FROM Usuarios WHERE correo = ?", (correo,))
        row = cursor.fetchone()
        conn.close()
        if row:
            return {"nombre": row[0], "correo": row[1], "telefono": row[2], "rol": row[3], "foto_perfil": row[4]}
        return None
    except Exception as e:
        print(f"Error al obtener info de usuario: {e}")
        return None

def create_user(nombre, correo, contrasena, rol, telefono):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        contrasena_hasheada = hash_password(contrasena)
        # Sistema híbrido: Hash del teléfono completo + últimos 4 dígitos en plano para validación
        telefono_hash = hash_password(telefono)
        ultimos_4 = telefono[-4:]
        valor_telefono = f"{telefono_hash}|{ultimos_4}"

        query = "INSERT INTO Usuarios (nombre, correo, contrasena, rol, telefono) VALUES (?, ?, ?, ?, ?)"
        cursor.execute(query, (nombre, correo, contrasena_hasheada, rol, valor_telefono))
        conn.commit()
        conn.close()
        return True
    except pyodbc.IntegrityError:
        raise Exception("duplicate_email")
    except Exception as e:
        print(f"Error al registrar usuario: {e}")
        return False

def validate_user(correo, contrasena):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT rol, contrasena, nombre, ISNULL(foto_perfil, 'Perfil.png') FROM Usuarios WHERE correo = ?", (correo,))
        row = cursor.fetchone()
        conn.close()
        if row:
            rol, contrasena_hasheada, nombre, foto_perfil = row
            if verify_password(contrasena, contrasena_hasheada):
                return {
                    "rol": rol.capitalize(),
                    "nombre": nombre,
                    "correo": correo,
                    "foto_perfil": foto_perfil
                }
        return None
    except Exception as e:
        print(f"Error de base de datos: {e}")
        return None

def get_user_phone_by_email(correo):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT telefono FROM Usuarios WHERE correo = ?", (correo,))
        row = cursor.fetchone()
        conn.close()
        return row[0] if row else None
    except Exception as e:
        print(f"Error al obtener teléfono: {e}")
        return None

def update_user_password_by_email(correo, nueva_contrasena):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        nueva_hasheada = hash_password(nueva_contrasena)
        cursor.execute("UPDATE Usuarios SET contrasena = ? WHERE correo = ?", (nueva_hasheada, correo))
        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al actualizar contraseña: {e}")
        return False

def ensure_foto_perfil_column():
    """Asegura que la columna foto_perfil exista en la tabla Usuarios."""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("""
            IF NOT EXISTS (
                SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
                WHERE TABLE_NAME = 'Usuarios' AND COLUMN_NAME = 'foto_perfil'
            )
            ALTER TABLE Usuarios ADD foto_perfil NVARCHAR(255) DEFAULT 'Perfil.png'
        """)
        conn.commit()
        conn.close()
    except Exception as e:
        print(f"Error al verificar columna foto_perfil: {e}")

def update_user_profile(correo, telefono=None, nueva_contrasena=None, foto_perfil=None):
    """
    Actualiza los datos del perfil del usuario.
    Solo actualiza los campos que no sean None.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        updates = []
        params = []

        if telefono is not None:
            telefono_hash = hash_password(telefono)
            ultimos_4 = telefono[-4:]
            valor_telefono = f"{telefono_hash}|{ultimos_4}"
            updates.append("telefono = ?")
            params.append(valor_telefono)

        if nueva_contrasena is not None:
            updates.append("contrasena = ?")
            params.append(hash_password(nueva_contrasena))

        if foto_perfil is not None:
            updates.append("foto_perfil = ?")
            params.append(foto_perfil)

        if not updates:
            conn.close()
            return False

        params.append(correo)
        query = f"UPDATE Usuarios SET {', '.join(updates)} WHERE correo = ?"
        cursor.execute(query, params)
        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al actualizar perfil: {e}")
        return False

# --- GESTIÓN DE PRODUCTOS ---

def create_product(nombre, categoria, precio_venta, imagen_ruta):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        # Nota: imagen_ruta puede ser None según el refinamiento
        query = "INSERT INTO Productos (nombre, categoria, precio_venta, imagen_ruta) VALUES (?, ?, ?, ?)"
        cursor.execute(query, (nombre, categoria, precio_venta, imagen_ruta))
        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al crear producto: {e}")
        return False

def update_product(id_producto, nombre, categoria, precio_venta, imagen_ruta):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        query = "UPDATE Productos SET nombre = ?, categoria = ?, precio_venta = ?, imagen_ruta = ? WHERE id_producto = ?"
        cursor.execute(query, (nombre, categoria, precio_venta, imagen_ruta, id_producto))
        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al actualizar producto: {e}")
        return False

def delete_product(id_producto):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        # Eliminamos primero la receta por la integridad referencial (FK)
        cursor.execute("DELETE FROM Recetas WHERE id_producto = ?", (id_producto,))
        cursor.execute("DELETE FROM Productos WHERE id_producto = ?", (id_producto,))
        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al eliminar producto: {e}")
        return False

# --- GESTIÓN DE INSUMOS Y RECETAS ---

def get_all_insumos():
    """Obtiene la lista de todos los insumos disponibles para la receta."""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # Asegurar que existan las columnas stock_minimo y stock_maximo para el inventario, y la nueva categoria_insumo
        try:
            cursor.execute("""
                IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Insumos' AND COLUMN_NAME = 'stock_minimo')
                ALTER TABLE Insumos ADD stock_minimo DECIMAL(10,2) NOT NULL DEFAULT 20.0;

                IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Insumos' AND COLUMN_NAME = 'stock_maximo')
                ALTER TABLE Insumos ADD stock_maximo DECIMAL(10,2) NOT NULL DEFAULT 100.0;

                IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Insumos' AND COLUMN_NAME = 'categoria_insumo')
                ALTER TABLE Insumos ADD categoria_insumo NVARCHAR(100) NOT NULL DEFAULT 'Otros';
            """)
            conn.commit()
        except:
            pass

        cursor.execute("SELECT id_insumo, nombre, unidad_medida, costo_por_unidad, stock_actual, stock_minimo, stock_maximo, categoria_insumo FROM Insumos")
        columns = [column[0] for column in cursor.description]
        results = [dict(zip(columns, row)) for row in cursor.fetchall()]
        conn.close()
        return results
    except Exception as e:
        print(f"Error al obtener insumos: {e}")
        return []

def check_critical_stock():
    """Verifica si hay algún insumo por debajo del límite crítico (stock_minimo)"""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        try:
            cursor.execute("""
                IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = 'Insumos' AND COLUMN_NAME = 'stock_minimo')
                ALTER TABLE Insumos ADD stock_minimo DECIMAL(10,2) NOT NULL DEFAULT 20.0;
            """)
            conn.commit()
        except:
            pass

        cursor.execute("SELECT COUNT(*) FROM Insumos WHERE stock_actual <= stock_minimo")
        count = cursor.fetchone()[0]
        conn.close()
        return count > 0
    except Exception as e:
        print(f"Error checking critical stock: {e}")
        return False

def get_recent_inventory_activity(limit=10):
    """
    Obtiene los pedidos recientemente entregados y calcula qué insumos
    fueron descontados teóricamente de acuerdo a su receta y cantidad vendida.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # Obtener los pedidos entregados más recientes
        cursor.execute(f"""
            SELECT TOP {limit} p.id_pedido, p.fecha_finalizado, p.estado
            FROM Pedidos p
            WHERE p.estado = 'Entregado' AND p.fecha_finalizado IS NOT NULL
            ORDER BY p.fecha_finalizado DESC
        """)
        pedidos_raw = cursor.fetchall()

        actividad = []
        for p in pedidos_raw:
            id_pedido = p[0]
            fecha_fin = p[1]
            estado = p[2]

            # Obtener los insumos descontados agrupados
            cursor.execute("""
                SELECT i.nombre, SUM(dp.cantidad * r.cantidad_necesaria) as cantidad_descontada, i.unidad_medida
                FROM DetallesPedido dp
                JOIN Recetas r ON dp.id_producto = r.id_producto
                JOIN Insumos i ON r.id_insumo = i.id_insumo
                WHERE dp.id_pedido = ?
                GROUP BY i.nombre, i.unidad_medida
            """, (id_pedido,))
            insumos_raw = cursor.fetchall()

            if not insumos_raw:
                continue

            insumos_descontados = [
                {"nombre": row[0], "cantidad_descontada": float(row[1]), "unidad": row[2]}
                for row in insumos_raw
            ]

            actividad.append({
                "id_pedido": id_pedido,
                "fecha_finalizado": fecha_fin,
                "estado": estado,
                "insumos_descontados": insumos_descontados
            })

        conn.close()
        return actividad
    except Exception as e:
        print(f"Error al obtener actividad reciente de inventario: {e}")
        return []

def reordenar_todos_insumos():
    """
    Restablece el stock actual de todos los insumos que están por debajo de su stock_maximo
    a su stock_maximo respectivo.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("UPDATE Insumos SET stock_actual = stock_maximo WHERE stock_actual < stock_maximo")
        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al reordenar todos los insumos: {e}")
        return False

def update_product_recipe(id_producto, ingredients_list):
    """
    Actualiza la receta de un producto.
    ingredients_list debe ser una lista de tuplas: [(id_insumo, cantidad), ...]
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        # 1. Limpiamos la receta anterior
        cursor.execute("DELETE FROM Recetas WHERE id_producto = ?", (id_producto,))

        # 2. Insertamos la nueva receta
        for id_insumo, cantidad in ingredients_list:
            cursor.execute(
                "INSERT INTO Recetas (id_producto, id_insumo, cantidad_necesaria) VALUES (?, ?, ?)",
                (id_producto, id_insumo, cantidad)
            )

        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al actualizar receta: {e}")
        return False

def get_products_with_recipes():
    """Obtiene productos con sus ingredientes detallados y calcula el stock limitante."""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT id_producto, nombre, categoria, precio_venta, imagen_ruta FROM Productos")
        products_raw = cursor.fetchall()

        products_list = []
        for row in products_raw:
            id_prod = row[0]
            query_receta = """
                SELECT i.nombre, r.cantidad_necesaria, i.unidad_medida, i.costo_por_unidad, i.stock_actual, i.id_insumo
                FROM Recetas r
                JOIN Insumos i ON r.id_insumo = i.id_insumo
                WHERE r.id_producto = ?
            """
            cursor.execute(query_receta, (id_prod,))
            receta_raw = cursor.fetchall()

            receta_procesada = []
            # El stock del producto es el mínimo stock de sus insumos componentes
            stock_minimo = 999

            for item in receta_raw:
                costo_item = float(item[1] * item[3])
                receta_procesada.append({
                    "id_insumo": item[5],
                    "insumo": item[0],
                    "cantidad": float(item[1]) if item[1] is not None else 0.0,
                    "formato_cantidad": f"{item[1]} {item[2]}",
                    "costo": costo_item
                })
                # Lógica para determinar disponibilidad basada en stock de insumos
                if float(item[4]) < stock_minimo:
                    stock_minimo = float(item[4])

            products_list.append({
                "id": id_prod,
                "nombre": row[1],
                "categoria": row[2],
                "precio_venta": int(row[3]) if row[3] is not None else 0,
                "imagen_ruta": row[4],
                "stock_actual": int(stock_minimo) if stock_minimo != 999 else 0,
                "receta": receta_procesada
            })
        conn.close()
        return products_list
    except Exception as e:
        print(f"Error en get_products_with_recipes: {e}")
        return []

def get_critical_stock_count():
    """Retorna el conteo exacto de insumos con stock por debajo de 20 (límite duro)"""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("SELECT COUNT(*) FROM Insumos WHERE stock_actual < 20")
        count = cursor.fetchone()[0]
        conn.close()
        return count
    except Exception as e:
        print(f"Error getting critical stock count: {e}")
        return 0

def restock_insumo(id_insumo, cantidad_agregada):
    """Suma la cantidad_agregada al stock actual del insumo indicado"""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute(
            "UPDATE Insumos SET stock_actual = stock_actual + ? WHERE id_insumo = ?",
            (cantidad_agregada, id_insumo)
        )
        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error restocking insumo: {e}")
        return False


# --- GESTIÓN DE PEDIDOS ---

def create_order(identificador_cliente, items_carrito):
    """
    Crea un nuevo pedido, inserta sus detalles y descuenta el stock de los insumos según la receta.
    items_carrito: lista de dicts [{'id_producto': int, 'cantidad': int, 'subtotal': float}]
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # Calcular total
        total = sum(item['subtotal'] for item in items_carrito)

        # 1. Crear el pedido
        cursor.execute(
            "INSERT INTO Pedidos (identificador_cliente, total, estado) OUTPUT INSERTED.id_pedido VALUES (?, ?, ?)",
            (identificador_cliente, total, 'Pendiente')
        )
        id_pedido = cursor.fetchone()[0]

        # 2. Insertar detalles del pedido y descontar stock
        for item in items_carrito:
            id_producto = item['id_producto']
            cantidad_vendida = item['cantidad']
            subtotal = item['subtotal']

            cursor.execute(
                "INSERT INTO DetallesPedido (id_pedido, id_producto, cantidad, subtotal, modificaciones) VALUES (?, ?, ?, ?, ?)",
                (id_pedido, id_producto, cantidad_vendida, subtotal, item.get('modificaciones', ''))
            )

            # Descontar stock de insumos
            cursor.execute("SELECT id_insumo, cantidad_necesaria FROM Recetas WHERE id_producto = ?", (id_producto,))
            receta = cursor.fetchall()

            for id_insumo, cantidad_necesaria in receta:
                cantidad_a_descontar = cantidad_necesaria * cantidad_vendida
                cursor.execute(
                    "UPDATE Insumos SET stock_actual = stock_actual - ? WHERE id_insumo = ?",
                    (cantidad_a_descontar, id_insumo)
                )

        conn.commit()
        conn.close()
        return id_pedido
    except Exception as e:
        print(f"Error al crear pedido: {e}")
        return None

def get_active_orders():
    """
    Obtiene los pedidos activos (que no estén archivados o que sean entregados recientemente).
    Devuelve una lista de diccionarios con la información del pedido y sus detalles.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # Seleccionar pedidos. Para 'Entregado', podríamos limitarlo a los de hoy, pero por ahora traeremos todos o los más recientes.
        cursor.execute('''
            SELECT id_pedido, identificador_cliente, fecha, total, estado, DATEDIFF(SECOND, fecha, GETDATE()) as elapsed_seconds
            FROM Pedidos
            WHERE CONVERT(date, fecha) = CONVERT(date, GETDATE())
            ORDER BY fecha ASC
        ''')
        pedidos_raw = cursor.fetchall()

        pedidos = []
        for p_row in pedidos_raw:
            id_pedido = p_row[0]

            # Obtener detalles
            cursor.execute('''
                SELECT dp.cantidad, pr.nombre, dp.modificaciones
                FROM DetallesPedido dp
                JOIN Productos pr ON dp.id_producto = pr.id_producto
                WHERE dp.id_pedido = ?
            ''', (id_pedido,))
            detalles_raw = cursor.fetchall()

            detalles = [{"cantidad": d[0], "producto": d[1], "modificaciones": d[2] if len(d) > 2 and d[2] else ""} for d in detalles_raw]

            pedidos.append({
                "id_pedido": id_pedido,
                "identificador_cliente": p_row[1],
                "fecha": p_row[2],
                "total": float(p_row[3]) if p_row[3] is not None else 0.0,
                "estado": p_row[4],
                "elapsed_seconds": p_row[5],
                "detalles": detalles
            })

        conn.close()
        return pedidos
    except Exception as e:
        print(f"Error al obtener pedidos: {e}")
        return []

def update_order_status(id_pedido, nuevo_estado):
    """
    Actualiza el estado de un pedido.
    Si el nuevo estado es 'Finalizado', también registra la fecha de finalización.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # Asegurar que la columna fecha_finalizado exista
        try:
            cursor.execute("""
                IF NOT EXISTS (
                    SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS
                    WHERE TABLE_NAME = 'Pedidos' AND COLUMN_NAME = 'fecha_finalizado'
                )
                ALTER TABLE Pedidos ADD fecha_finalizado DATETIME NULL
            """)
            conn.commit()
        except:
            pass

        if nuevo_estado in ("Finalizado", "Entregado"):
            cursor.execute(
                "UPDATE Pedidos SET estado = ?, fecha_finalizado = GETDATE() WHERE id_pedido = ?",
                (nuevo_estado, id_pedido)
            )
        else:
            cursor.execute(
                "UPDATE Pedidos SET estado = ? WHERE id_pedido = ?",
                (nuevo_estado, id_pedido)
            )

        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al actualizar estado del pedido: {e}")
        return False


def get_avg_completion_time():
    """
    Calcula el tiempo promedio en segundos que tardaron los pedidos finalizados hoy
    (desde su creación hasta que se marcaron como Finalizado).
    Retorna el promedio en segundos, o None si no hay datos.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # Verificar que la columna existe
        cursor.execute("""
            SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
            WHERE TABLE_NAME = 'Pedidos' AND COLUMN_NAME = 'fecha_finalizado'
        """)
        if cursor.fetchone()[0] == 0:
            conn.close()
            return None

        cursor.execute("""
            SELECT AVG(CAST(DATEDIFF(SECOND, fecha, fecha_finalizado) AS FLOAT))
            FROM Pedidos
            WHERE estado IN ('Finalizado', 'Entregado')
              AND fecha_finalizado IS NOT NULL
              AND CONVERT(date, fecha) = CONVERT(date, GETDATE())
        """)
        row = cursor.fetchone()
        conn.close()

        if row and row[0] is not None:
            return row[0]
        return None
    except Exception as e:
        print(f"Error al calcular tiempo promedio: {e}")
        return None

def get_order_for_edit(id_pedido):
    """Obtiene un pedido completo con IDs de producto, cantidades y subtotales."""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        cursor.execute("SELECT id_pedido, identificador_cliente, total, estado FROM Pedidos WHERE id_pedido = ?", (id_pedido,))
        p_row = cursor.fetchone()
        if not p_row:
            conn.close()
            return None

        cursor.execute('''
            SELECT dp.id_producto, dp.cantidad, pr.nombre, pr.precio_venta, pr.imagen_ruta, dp.subtotal, dp.modificaciones, pr.categoria
            FROM DetallesPedido dp
            JOIN Productos pr ON dp.id_producto = pr.id_producto
            WHERE dp.id_pedido = ?
        ''', (id_pedido,))

        detalles_raw = cursor.fetchall()
        detalles = []
        for d in detalles_raw:
            detalles.append({
                "id": d[0], # id_producto
                "id_producto": d[0],
                "cantidad": d[1],
                "nombre": d[2],
                "precio_venta": d[3],
                "imagen_ruta": d[4],
                "subtotal": float(d[5]),
                "modificaciones": d[6] if len(d) > 6 and d[6] else "",
                "categoria": d[7] if len(d) > 7 else "Otros"
            })

        conn.close()
        return {
            "id_pedido": p_row[0],
            "identificador_cliente": p_row[1],
            "total": float(p_row[2]) if p_row[2] is not None else 0.0,
            "estado": p_row[3],
            "detalles": detalles
        }
    except Exception as e:
        print(f"Error al obtener pedido: {e}")
        return None

def update_order_items(id_pedido, new_items):
    """
    Actualiza los ítems de un pedido, revierte/descuenta stock según la diferencia,
    y vuelve el estado a 'Pendiente' (o 'Actualizado' si prefieres, aunque Pendiente lo manda a cocina).
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # 1. Obtener items anteriores
        cursor.execute("SELECT id_producto, cantidad FROM DetallesPedido WHERE id_pedido = ?", (id_pedido,))
        old_items_raw = cursor.fetchall()
        old_items = {row[0]: row[1] for row in old_items_raw} # id_producto -> cantidad

        new_items_dict = {item['id_producto']: item['cantidad'] for item in new_items}

        # 2. Revertir y aplicar stock
        all_product_ids = set(old_items.keys()).union(set(new_items_dict.keys()))

        for id_prod in all_product_ids:
            old_qty = old_items.get(id_prod, 0)
            new_qty = new_items_dict.get(id_prod, 0)
            diff_qty = new_qty - old_qty

            if diff_qty != 0:
                cursor.execute("SELECT id_insumo, cantidad_necesaria FROM Recetas WHERE id_producto = ?", (id_prod,))
                receta = cursor.fetchall()
                for id_insumo, cant_nec in receta:
                    stock_diff = cant_nec * diff_qty
                    cursor.execute(
                        "UPDATE Insumos SET stock_actual = stock_actual - ? WHERE id_insumo = ?",
                        (stock_diff, id_insumo)
                    )

        # 3. Eliminar detalles anteriores y volver a insertar
        cursor.execute("DELETE FROM DetallesPedido WHERE id_pedido = ?", (id_pedido,))

        total = sum(item['subtotal'] for item in new_items)

        for item in new_items:
            cursor.execute(
                "INSERT INTO DetallesPedido (id_pedido, id_producto, cantidad, subtotal, modificaciones) VALUES (?, ?, ?, ?, ?)",
                (id_pedido, item['id_producto'], item['cantidad'], item['subtotal'], item.get('modificaciones', ''))
            )

        # 4. Actualizar total y estado. Usamos estado = 'Actualizado' para alertar a cocina
        cursor.execute("UPDATE Pedidos SET total = ?, estado = 'Actualizado' WHERE id_pedido = ?", (total, id_pedido))

        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al actualizar pedido: {e}")
        return False

def cancel_order_and_restore_stock(id_pedido):
    """
    Cancela un pedido y restaura el stock de todos sus insumos basados en las recetas.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # Obtener estado actual para asegurar que no ha sido entregado
        cursor.execute("SELECT estado FROM Pedidos WHERE id_pedido = ?", (id_pedido,))
        row = cursor.fetchone()
        if not row or row[0] == 'Entregado':
            conn.close()
            return False

        # 1. Obtener detalles
        cursor.execute("SELECT id_producto, cantidad FROM DetallesPedido WHERE id_pedido = ?", (id_pedido,))
        items = cursor.fetchall()

        # 2. Restaurar stock
        for id_prod, cantidad in items:
            cursor.execute("SELECT id_insumo, cantidad_necesaria FROM Recetas WHERE id_producto = ?", (id_prod,))
            receta = cursor.fetchall()
            for id_insumo, cant_nec in receta:
                stock_a_restaurar = cant_nec * cantidad
                cursor.execute(
                    "UPDATE Insumos SET stock_actual = stock_actual + ? WHERE id_insumo = ?",
                    (stock_a_restaurar, id_insumo)
                )

        # 3. Actualizar estado
        cursor.execute("UPDATE Pedidos SET estado = 'Cancelado' WHERE id_pedido = ?", (id_pedido,))

        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al cancelar pedido: {e}")
        return False


# --- HU-09: GESTIÓN DE TURNOS DE CAJA ---

def get_estado_turno_actual():
    """Obtiene el último turno registrado. Retorna dict con id_turno, estado, dinero_base, fecha_apertura o None."""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("""
            SELECT TOP 1 id_turno, estado, dinero_base, fecha_apertura, fecha_cierre,
                         ventas_brutas, costo_insumos, ganancia_neta
            FROM Turnos_Caja
            ORDER BY id_turno DESC
        """)
        row = cursor.fetchone()
        conn.close()
        if row:
            return {
                "id_turno": row[0],
                "estado": row[1],
                "dinero_base": float(row[2]) if row[2] else 0.0,
                "fecha_apertura": row[3],
                "fecha_cierre": row[4],
                "ventas_brutas": float(row[5]) if row[5] else 0.0,
                "costo_insumos": float(row[6]) if row[6] else 0.0,
                "ganancia_neta": float(row[7]) if row[7] else 0.0
            }
        return None
    except Exception as e:
        print(f"Error al obtener estado del turno: {e}")
        return None

def abrir_turno_caja(dinero_base):
    """Inserta un nuevo turno con estado 'Abierto' y el dinero base indicado."""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute(
            "INSERT INTO Turnos_Caja (dinero_base, estado) VALUES (?, 'Abierto')",
            (dinero_base,)
        )
        conn.commit()
        conn.close()
        return True
    except Exception as e:
        print(f"Error al abrir turno de caja: {e}")
        return False

def cerrar_turno_caja(id_turno):
    """
    Cierra el turno: calcula métricas financieras, actualiza Turnos_Caja y congela pedidos del día.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # Obtener fecha de apertura del turno
        cursor.execute("SELECT fecha_apertura FROM Turnos_Caja WHERE id_turno = ?", (id_turno,))
        row = cursor.fetchone()
        if not row:
            conn.close()
            return False
        fecha_apertura = row[0]

        # 1. Calcular ventas brutas: sumatoria de totales de pedidos del turno (no cancelados)
        cursor.execute("""
            SELECT ISNULL(SUM(total), 0)
            FROM Pedidos
            WHERE fecha >= ? AND estado NOT IN ('Cancelado')
              AND (estado_auditoria IS NULL OR estado_auditoria != 'Cerrado')
        """, (fecha_apertura,))
        ventas_brutas = float(cursor.fetchone()[0])

        # 2. Calcular costo real de insumos consumidos en los pedidos del turno
        cursor.execute("""
            SELECT ISNULL(SUM(dp.cantidad * r.cantidad_necesaria * i.costo_por_unidad), 0)
            FROM Pedidos p
            JOIN DetallesPedido dp ON p.id_pedido = dp.id_pedido
            JOIN Recetas r ON dp.id_producto = r.id_producto
            JOIN Insumos i ON r.id_insumo = i.id_insumo
            WHERE p.fecha >= ? AND p.estado NOT IN ('Cancelado')
              AND (p.estado_auditoria IS NULL OR p.estado_auditoria != 'Cerrado')
        """, (fecha_apertura,))
        costo_insumos = float(cursor.fetchone()[0])

        # 3. Ganancia neta
        ganancia_neta = ventas_brutas - costo_insumos

        # 4. Actualizar registro del turno
        cursor.execute("""
            UPDATE Turnos_Caja
            SET fecha_cierre = GETDATE(),
                ventas_brutas = ?,
                costo_insumos = ?,
                ganancia_neta = ?,
                estado = 'Cerrado'
            WHERE id_turno = ?
        """, (ventas_brutas, costo_insumos, ganancia_neta, id_turno))

        # 5. Congelar pedidos del turno (auditoría)
        cursor.execute("""
            UPDATE Pedidos
            SET estado_auditoria = 'Cerrado'
            WHERE fecha >= ? AND (estado_auditoria IS NULL OR estado_auditoria != 'Cerrado')
        """, (fecha_apertura,))

        conn.commit()
        conn.close()
        return {
            "ventas_brutas": ventas_brutas,
            "costo_insumos": costo_insumos,
            "ganancia_neta": ganancia_neta
        }
    except Exception as e:
        print(f"Error al cerrar turno de caja: {e}")
        return False

def get_metricas_turno(id_turno=None):
    """
    Retorna métricas del turno actual o de uno específico.
    Si id_turno es None, toma el último turno abierto.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        if id_turno is None:
            cursor.execute("SELECT TOP 1 id_turno, fecha_apertura, estado FROM Turnos_Caja ORDER BY id_turno DESC")
        else:
            cursor.execute("SELECT id_turno, fecha_apertura, estado FROM Turnos_Caja WHERE id_turno = ?", (id_turno,))

        row = cursor.fetchone()
        if not row:
            conn.close()
            return None

        turno_id = row[0]
        fecha_apertura = row[1]
        estado = row[2]

        # Ventas brutas del turno
        cursor.execute("""
            SELECT ISNULL(SUM(total), 0)
            FROM Pedidos
            WHERE fecha >= ? AND estado NOT IN ('Cancelado')
        """, (fecha_apertura,))
        ventas_brutas = float(cursor.fetchone()[0])

        # Costo real de insumos
        cursor.execute("""
            SELECT ISNULL(SUM(dp.cantidad * r.cantidad_necesaria * i.costo_por_unidad), 0)
            FROM Pedidos p
            JOIN DetallesPedido dp ON p.id_pedido = dp.id_pedido
            JOIN Recetas r ON dp.id_producto = r.id_producto
            JOIN Insumos i ON r.id_insumo = i.id_insumo
            WHERE p.fecha >= ? AND p.estado NOT IN ('Cancelado')
        """, (fecha_apertura,))
        costo_insumos = float(cursor.fetchone()[0])

        ganancia_neta = ventas_brutas - costo_insumos
        margen = (ganancia_neta / ventas_brutas * 100) if ventas_brutas > 0 else 0.0

        # Variación vs jornada anterior
        cursor.execute("""
            SELECT TOP 1 ventas_brutas FROM Turnos_Caja
            WHERE id_turno < ? AND estado = 'Cerrado'
            ORDER BY id_turno DESC
        """, (turno_id,))
        prev = cursor.fetchone()
        ventas_anterior = float(prev[0]) if prev and prev[0] else 0.0
        variacion = ((ventas_brutas - ventas_anterior) / ventas_anterior * 100) if ventas_anterior > 0 else 0.0
        costo_pct = (costo_insumos / ventas_brutas * 100) if ventas_brutas > 0 else 0.0

        conn.close()
        return {
            "id_turno": turno_id,
            "estado": estado,
            "ventas_brutas": round(ventas_brutas, 2),
            "costo_insumos": round(costo_insumos, 2),
            "ganancia_neta": round(ganancia_neta, 2),
            "margen_pct": round(margen, 1),
            "variacion_pct": round(variacion, 1),
            "costo_pct": round(costo_pct, 1),
            "ventas_anterior": round(ventas_anterior, 2)
        }
    except Exception as e:
        print(f"Error al obtener métricas del turno: {e}")
        return None

def get_ventas_por_categoria(id_turno=None):
    """Agrupa ventas del turno por categoría de producto con costo operativo y margen."""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        if id_turno is None:
            cursor.execute("SELECT TOP 1 id_turno, fecha_apertura FROM Turnos_Caja ORDER BY id_turno DESC")
        else:
            cursor.execute("SELECT id_turno, fecha_apertura FROM Turnos_Caja WHERE id_turno = ?", (id_turno,))

        row = cursor.fetchone()
        if not row:
            conn.close()
            return []

        fecha_apertura = row[1]

        cursor.execute("""
            SELECT
                pr.categoria,
                ISNULL(SUM(dp.subtotal), 0) as ventas_brutas,
                ISNULL(SUM(dp.cantidad * r.cantidad_necesaria * i.costo_por_unidad), 0) as costo_operativo
            FROM Pedidos p
            JOIN DetallesPedido dp ON p.id_pedido = dp.id_pedido
            JOIN Productos pr ON dp.id_producto = pr.id_producto
            LEFT JOIN Recetas r ON dp.id_producto = r.id_producto
            LEFT JOIN Insumos i ON r.id_insumo = i.id_insumo
            WHERE p.fecha >= ? AND p.estado NOT IN ('Cancelado')
            GROUP BY pr.categoria
            ORDER BY ventas_brutas DESC
        """, (fecha_apertura,))

        categorias = []
        for cat_row in cursor.fetchall():
            ventas = float(cat_row[1])
            costo = float(cat_row[2])
            margen = ((ventas - costo) / ventas * 100) if ventas > 0 else 0.0
            categorias.append({
                "categoria": cat_row[0] or "Otros",
                "ventas_brutas": round(ventas, 2),
                "costo_operativo": round(costo, 2),
                "margen_pct": round(margen, 1)
            })

        conn.close()
        return categorias
    except Exception as e:
        print(f"Error al obtener ventas por categoría: {e}")
        return []

def get_ventas_semana_operativa():
    """
    Retorna acumulados de ventas y costos para los días operativos de Dekache:
    VIE(6), SÁB(7), DOM(1), FES(festivos).
    Busca los últimos 30 días para acumular datos por día de la semana.
    """
    try:
        conn = get_db_connection()
        cursor = conn.cursor()

        # DATEPART(dw, fecha): 1=Domingo, 6=Viernes, 7=Sábado en config por defecto SQL Server
        cursor.execute("""
            SELECT
                DATEPART(dw, p.fecha) as dia_semana,
                ISNULL(SUM(p.total), 0) as ventas,
                ISNULL(SUM(dp.cantidad * r.cantidad_necesaria * i.costo_por_unidad), 0) as costos
            FROM Pedidos p
            JOIN DetallesPedido dp ON p.id_pedido = dp.id_pedido
            LEFT JOIN Recetas r ON dp.id_producto = r.id_producto
            LEFT JOIN Insumos i ON r.id_insumo = i.id_insumo
            WHERE p.fecha >= DATEADD(DAY, -30, GETDATE())
              AND p.estado NOT IN ('Cancelado')
              AND DATEPART(dw, p.fecha) IN (1, 6, 7)
            GROUP BY DATEPART(dw, p.fecha)
            ORDER BY
                CASE DATEPART(dw, p.fecha)
                    WHEN 6 THEN 1  -- Viernes primero
                    WHEN 7 THEN 2  -- Sábado
                    WHEN 1 THEN 3  -- Domingo
                END
        """)

        dias_map = {6: "VIE", 7: "SÁB", 1: "DOM"}
        resultado = []
        for row in cursor.fetchall():
            dia_num = row[0]
            resultado.append({
                "dia": dias_map.get(dia_num, "FES"),
                "ventas": round(float(row[1]), 2),
                "costos": round(float(row[2]), 2)
            })

        # Asegurar que siempre existan los 4 días aunque no tengan datos
        dias_existentes = [r["dia"] for r in resultado]
        for dia in ["VIE", "SÁB", "DOM", "FES"]:
            if dia not in dias_existentes:
                resultado.append({"dia": dia, "ventas": 0.0, "costos": 0.0})

        # Ordenar: VIE, SÁB, DOM, FES
        orden = {"VIE": 0, "SÁB": 1, "DOM": 2, "FES": 3}
        resultado.sort(key=lambda x: orden.get(x["dia"], 4))

        conn.close()
        return resultado
    except Exception as e:
        print(f"Error al obtener ventas de semana operativa: {e}")
        return [
            {"dia": "VIE", "ventas": 0.0, "costos": 0.0},
            {"dia": "SÁB", "ventas": 0.0, "costos": 0.0},
            {"dia": "DOM", "ventas": 0.0, "costos": 0.0},
            {"dia": "FES", "ventas": 0.0, "costos": 0.0}
        ]

def get_acumulado_mensual():
    """Retorna el acumulado de ventas del mes actual."""
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("""
            SELECT ISNULL(SUM(total), 0)
            FROM Pedidos
            WHERE MONTH(fecha) = MONTH(GETDATE())
              AND YEAR(fecha) = YEAR(GETDATE())
              AND estado NOT IN ('Cancelado')
        """)
        total = float(cursor.fetchone()[0])
        conn.close()
        return round(total, 2)
    except Exception as e:
        print(f"Error al obtener acumulado mensual: {e}")
        return 0.0