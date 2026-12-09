# Dekache

> [Read in English](./README.md)

## Contexto y Origen del Proyecto
Este proyecto fue desarrollado como trabajo final de la materia **Calidad de software y auditoría de sistemas**, en cooperación entre **Mateo Corrales**, **Manuela Palacios** y **Julian Obregón**.

La idea surgió a partir de mi experiencia laboral (**Mateo**) en el puesto de comidas rápidas **Dekache**, donde se evidenció la falta de métodos automatizados y la dependencia de procesos manuales en papel para el registro de pedidos, el control de inventario y el seguimiento de ventas y ganancias.

En reiteradas ocasiones se presentaron problemas asociados al uso de métodos tradicionales y poco eficientes para administrar pedidos y ganancias, lo que generaba baja fiabilidad, desorganización y pérdida de datos. Para resolverlo, se plantea un sistema operativo centralizado que unifique la gestión de ventas, pedidos y control de insumos en una sola plataforma.

## Objetivo General
Digitalizar la gestión operativa de un puesto de comidas rápidas a través de un ambiente digital (**Jira**), con el fin de optimizar el flujo de pedidos, garantizar el abastecimiento de insumos mediante alertas intuitivas y obtener una visión clara de la rentabilidad del negocio.

## Objetivos Específicos

- **Flujo de trabajo:** Implementar un tablero visual que facilite el seguimiento en tiempo real de los pedidos a través de cuatro estados: **Por hacer**, **En proceso**, **Finalizado** y **Entregado**.
- **Control de inventario:** Establecer una herramienta con alertas automatizadas que notifique al usuario la necesidad de reabastecimiento de insumos cuando alcancen un nivel bajo de existencias.

## Herramientas, Documentación y Estándares del Proyecto

- **Jira:** Gestión y documentación del proyecto, incluyendo **Manual de Marca**, **Casos de Prueba**, **Plan de Pruebas** y **Definición de Procesos**.
- **Slack:** Definición de un estándar de comunicación para el equipo.
- **Figma:** Diseño y desarrollo de los mockups de la solución.

## Configuración de la Base de Datos

Basta con abrir `database/dekache_schema.sql` en SQL Server Management Studio (SSMS) y ejecutar el script para crear la base de datos y sus tablas. El script principal ya incluye la actualización del esquema de inventario; `database/update_inventory_schema.sql` se conserva en `database/` como respaldo de migración y no es necesario ejecutarlo por separado.

Para configurar la aplicación de Python, copia `db_config.example.py` como `db_config.py` y configura `server` con tu instancia local de SQL Server. Git ignora `db_config.py`.

## Autores y Contexto Académico

- **Autores:** Mateo Corrales, Manuela Palacios y Julian Obregón.
- **Asignatura:** Calidad de software y auditoría de sistemas (Trabajo Final).
- **Repositorio:** Dekache.
