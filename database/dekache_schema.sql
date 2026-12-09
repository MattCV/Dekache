USE [master]
GO
/****** Object:  Database [DekacheDB]    Script Date: 8/12/2026 7:02:25 p. m. ******/
CREATE DATABASE [DekacheDB]
GO

USE [DekacheDB]
GO
/****** Object:  Table [dbo].[DetallesPedido]    Script Date: 8/12/2026 7:02:25 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DetallesPedido](
	[id_detalle] [int] IDENTITY(1,1) NOT NULL,
	[id_pedido] [int] NULL,
	[id_producto] [int] NULL,
	[cantidad] [int] NULL,
	[subtotal] [decimal](10, 2) NULL,
	[modificaciones] [varchar](255) NULL,
PRIMARY KEY CLUSTERED
(
	[id_detalle] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Insumos]    Script Date: 8/12/2026 7:02:25 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Insumos](
	[id_insumo] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [nvarchar](100) NOT NULL,
	[unidad_medida] [nvarchar](20) NOT NULL,
	[costo_por_unidad] [decimal](12, 2) NOT NULL,
	[stock_actual] [decimal](10, 2) NOT NULL,
	[stock_minimo] [decimal](10, 2) NOT NULL,
	[stock_maximo] [decimal](10, 2) NOT NULL,
	[categoria_insumo] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_insumo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Pedidos]    Script Date: 8/12/2026 7:02:25 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Pedidos](
	[id_pedido] [int] IDENTITY(1,1) NOT NULL,
	[identificador_cliente] [varchar](100) NULL,
	[fecha] [datetime] NULL,
	[total] [decimal](10, 2) NULL,
	[estado] [varchar](50) NULL,
	[fecha_finalizado] [datetime] NULL,
	[estado_auditoria] [varchar](20) NULL,
PRIMARY KEY CLUSTERED
(
	[id_pedido] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Productos]    Script Date: 8/12/2026 7:02:25 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Productos](
	[id_producto] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [nvarchar](100) NOT NULL,
	[categoria] [nvarchar](50) NULL,
	[precio_venta] [int] NOT NULL,
	[imagen_ruta] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED
(
	[id_producto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Recetas]    Script Date: 8/12/2026 7:02:25 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Recetas](
	[id_producto] [int] NOT NULL,
	[id_insumo] [int] NOT NULL,
	[cantidad_necesaria] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_producto] ASC,
	[id_insumo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Turnos_Caja]    Script Date: 8/12/2026 7:02:25 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Turnos_Caja](
	[id_turno] [int] IDENTITY(1,1) NOT NULL,
	[fecha_apertura] [datetime] NOT NULL,
	[fecha_cierre] [datetime] NULL,
	[dinero_base] [decimal](10, 2) NOT NULL,
	[ventas_brutas] [decimal](10, 2) NOT NULL,
	[costo_insumos] [decimal](10, 2) NOT NULL,
	[ganancia_neta] [decimal](10, 2) NOT NULL,
	[estado] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED
(
	[id_turno] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Usuarios]    Script Date: 8/12/2026 7:02:25 p. m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Usuarios](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[nombre] [varchar](60) NOT NULL,
	[correo] [varchar](60) NOT NULL,
	[contrasena] [varchar](255) NOT NULL,
	[rol] [varchar](20) NOT NULL,
	[telefono] [varchar](255) NULL,
	[foto_perfil] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[DetallesPedido] ON

INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (1, 1, 1, 1, CAST(20000.00 AS Decimal(10, 2)), NULL)
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (2, 2, 2, 2, CAST(24000.00 AS Decimal(10, 2)), NULL)
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (3, 3, 3, 1, CAST(18000.00 AS Decimal(10, 2)), NULL)
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (7, 4, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (8, 5, 1, 1, CAST(20000.00 AS Decimal(10, 2)), N'Sin salsas')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (9, 5, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (11, 6, 4, 2, CAST(24000.00 AS Decimal(10, 2)), N'Sin salsas')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (12, 7, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (13, 7, 1, 1, CAST(20000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (14, 8, 4, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (15, 8, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (17, 9, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'Sin salsas')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (21, 10, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (22, 10, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (23, 11, 1, 1, CAST(20000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (26, 12, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'Sin papita')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (27, 12, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (28, 13, 2, 2, CAST(24000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (29, 14, 3, 6, CAST(108000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (30, 15, 1, 14, CAST(280000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (31, 16, 1, 6, CAST(120000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (32, 17, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (33, 18, 4, 2, CAST(24000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (34, 19, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (35, 20, 3, 2, CAST(36000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (36, 20, 4, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (37, 21, 3, 2, CAST(36000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (39, 22, 4, 2, CAST(24000.00 AS Decimal(10, 2)), N'Sin salsas')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (40, 23, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (41, 23, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (42, 24, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (43, 24, 1, 1, CAST(20000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (44, 25, 1, 2, CAST(40000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (45, 26, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (46, 26, 4, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (48, 27, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'Sin salsas')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (52, 28, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'Sin salsas')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (53, 28, 1, 1, CAST(20000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (54, 28, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (55, 29, 1, 2, CAST(40000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (56, 30, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (57, 30, 4, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (58, 31, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (59, 31, 1, 1, CAST(20000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (60, 32, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (61, 33, 4, 2, CAST(24000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (62, 34, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (63, 34, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (64, 35, 1, 2, CAST(40000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (65, 36, 3, 2, CAST(36000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (66, 37, 2, 2, CAST(24000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (67, 37, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (68, 38, 2, 1, CAST(12000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (69, 38, 3, 1, CAST(18000.00 AS Decimal(10, 2)), N'')
INSERT [dbo].[DetallesPedido] ([id_detalle], [id_pedido], [id_producto], [cantidad], [subtotal], [modificaciones]) VALUES (70, 39, 4, 2, CAST(24000.00 AS Decimal(10, 2)), N'')
SET IDENTITY_INSERT [dbo].[DetallesPedido] OFF
GO
SET IDENTITY_INSERT [dbo].[Insumos] ON

INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (1, N'Carne de hamburguesa (125g)', N'ud', CAST(4500.00 AS Decimal(12, 2)), CAST(8.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (2, N'Carne asada de res', N'g', CAST(32.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (3, N'Carne de cerdo asada', N'g', CAST(26.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (4, N'Carne desmechada', N'g', CAST(28.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (5, N'Pollo picado/desmechado', N'g', CAST(22.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (6, N'Chuzo de Pollo (150g)', N'ud', CAST(6500.00 AS Decimal(12, 2)), CAST(97.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (7, N'Salchicha Perro Caliente', N'ud', CAST(1200.00 AS Decimal(12, 2)), CAST(94.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (8, N'Tocineta Ahumada', N'lonja', CAST(1500.00 AS Decimal(12, 2)), CAST(94.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (9, N'Chorizo Antioqueño', N'ud', CAST(2200.00 AS Decimal(12, 2)), CAST(10.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (10, N'Longaniza', N'ud', CAST(2200.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (11, N'Butifarra', N'ud', CAST(1000.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Proteínas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (12, N'Pan de hamburguesa', N'ud', CAST(1500.00 AS Decimal(12, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Carbohidratos y Bases')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (13, N'Pan de perro caliente', N'ud', CAST(1200.00 AS Decimal(12, 2)), CAST(11.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Carbohidratos y Bases')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (14, N'Arepa con queso', N'ud', CAST(2500.00 AS Decimal(12, 2)), CAST(97.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Carbohidratos y Bases')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (15, N'Arepa frita/blanca', N'ud', CAST(800.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Carbohidratos y Bases')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (16, N'Tortilla de harina', N'ud', CAST(1100.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Carbohidratos y Bases')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (17, N'Patacón de plátano verde', N'ud', CAST(1800.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Carbohidratos y Bases')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (18, N'Queso Mozarella', N'porcion', CAST(1500.00 AS Decimal(12, 2)), CAST(11.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Lácteos y Complementos')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (19, N'Huevo de codorniz', N'ud', CAST(500.00 AS Decimal(12, 2)), CAST(167.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Lácteos y Complementos')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (20, N'Maicitos tiernos', N'g', CAST(25.00 AS Decimal(12, 2)), CAST(200.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Lácteos y Complementos')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (21, N'Papas a la francesa', N'porcion', CAST(2800.00 AS Decimal(12, 2)), CAST(15.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Lácteos y Complementos')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (22, N'Ripio de papa', N'porcion', CAST(500.00 AS Decimal(12, 2)), CAST(94.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Lácteos y Complementos')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (23, N'Ensalada dulce/Coleslaw', N'porcion', CAST(1000.00 AS Decimal(12, 2)), CAST(86.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Vegetales y Salsas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (24, N'Lechuga fresca', N'porcion', CAST(400.00 AS Decimal(12, 2)), CAST(100.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Vegetales y Salsas')
INSERT [dbo].[Insumos] ([id_insumo], [nombre], [unidad_medida], [costo_por_unidad], [stock_actual], [stock_minimo], [stock_maximo], [categoria_insumo]) VALUES (25, N'Salsas (Ketchup/Mostaza/Mayo)', N'porcion', CAST(600.00 AS Decimal(12, 2)), CAST(87.00 AS Decimal(10, 2)), CAST(20.00 AS Decimal(10, 2)), CAST(100.00 AS Decimal(10, 2)), N'Vegetales y Salsas')
SET IDENTITY_INSERT [dbo].[Insumos] OFF
GO
SET IDENTITY_INSERT [dbo].[Pedidos] ON

INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (1, N'Cliente de prueba', CAST(N'2026-05-03T22:25:10.027' AS DateTime), CAST(20000.00 AS Decimal(10, 2)), N'Entregado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (2, N'Cliente de prueba', CAST(N'2026-05-03T22:49:22.647' AS DateTime), CAST(24000.00 AS Decimal(10, 2)), N'Entregado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (3, N'Cliente de prueba', CAST(N'2026-05-03T23:39:35.077' AS DateTime), CAST(18000.00 AS Decimal(10, 2)), N'Entregado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (4, N'Cliente de prueba', CAST(N'2026-05-04T16:23:51.623' AS DateTime), CAST(18000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-04T19:19:47.350' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (5, N'Cliente de prueba', CAST(N'2026-05-04T16:24:27.630' AS DateTime), CAST(32000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-04T18:32:26.630' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (6, N'Cliente de prueba', CAST(N'2026-05-04T18:33:38.343' AS DateTime), CAST(24000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-04T18:36:38.647' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (7, N'Cliente de prueba', CAST(N'2026-05-04T23:25:06.590' AS DateTime), CAST(32000.00 AS Decimal(10, 2)), N'Pendiente', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (8, N'Cliente de prueba', CAST(N'2026-05-04T23:25:49.827' AS DateTime), CAST(30000.00 AS Decimal(10, 2)), N'Pendiente', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (9, N'Cliente de prueba', CAST(N'2026-05-05T00:17:19.463' AS DateTime), CAST(12000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-05T00:24:18.457' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (10, N'Cliente de prueba', CAST(N'2026-05-05T08:45:23.857' AS DateTime), CAST(30000.00 AS Decimal(10, 2)), N'Finalizado', CAST(N'2026-05-05T23:35:26.163' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (11, N'Cliente de prueba', CAST(N'2026-05-06T09:18:10.193' AS DateTime), CAST(20000.00 AS Decimal(10, 2)), N'Finalizado', CAST(N'2026-05-06T09:18:51.693' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (12, N'Cliente de prueba', CAST(N'2026-05-07T09:19:11.687' AS DateTime), CAST(30000.00 AS Decimal(10, 2)), N'Actualizado', CAST(N'2026-05-07T09:19:30.140' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (13, N'Cliente de prueba', CAST(N'2026-05-11T18:17:19.680' AS DateTime), CAST(24000.00 AS Decimal(10, 2)), N'Cancelado', CAST(N'2026-05-11T20:45:37.557' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (14, N'Cliente de prueba', CAST(N'2026-05-11T18:18:03.623' AS DateTime), CAST(108000.00 AS Decimal(10, 2)), N'Cancelado', CAST(N'2026-05-11T18:37:16.693' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (15, N'Cliente de prueba', CAST(N'2026-05-11T18:21:51.630' AS DateTime), CAST(280000.00 AS Decimal(10, 2)), N'Cancelado', CAST(N'2026-05-11T18:36:47.417' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (16, N'Cliente de prueba', CAST(N'2026-05-11T18:22:18.897' AS DateTime), CAST(120000.00 AS Decimal(10, 2)), N'Cancelado', CAST(N'2026-05-11T18:36:46.737' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (17, N'Cliente de prueba', CAST(N'2026-05-11T18:28:31.570' AS DateTime), CAST(18000.00 AS Decimal(10, 2)), N'Cancelado', CAST(N'2026-05-11T18:36:48.177' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (18, N'Cliente de prueba', CAST(N'2026-05-11T20:42:18.703' AS DateTime), CAST(24000.00 AS Decimal(10, 2)), N'Cancelado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (19, N'Cliente de prueba', CAST(N'2026-05-11T20:48:30.837' AS DateTime), CAST(12000.00 AS Decimal(10, 2)), N'Cancelado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (20, N'Cliente de prueba', CAST(N'2026-05-11T20:50:50.867' AS DateTime), CAST(48000.00 AS Decimal(10, 2)), N'Cancelado', CAST(N'2026-05-11T20:50:54.390' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (21, N'Cliente de prueba', CAST(N'2026-05-11T20:53:17.900' AS DateTime), CAST(36000.00 AS Decimal(10, 2)), N'Cancelado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (22, N'Cliente de prueba', CAST(N'2026-05-11T20:56:47.490' AS DateTime), CAST(24000.00 AS Decimal(10, 2)), N'Cancelado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (23, N'Cliente de prueba', CAST(N'2026-05-11T21:01:12.393' AS DateTime), CAST(30000.00 AS Decimal(10, 2)), N'Cancelado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (24, N'Cliente de prueba', CAST(N'2026-05-11T21:04:47.137' AS DateTime), CAST(32000.00 AS Decimal(10, 2)), N'Cancelado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (25, N'Cliente de prueba', CAST(N'2026-05-11T21:10:55.350' AS DateTime), CAST(40000.00 AS Decimal(10, 2)), N'Cancelado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (26, N'Cliente de prueba', CAST(N'2026-05-11T21:15:02.957' AS DateTime), CAST(30000.00 AS Decimal(10, 2)), N'Cancelado', NULL, NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (27, N'Cliente de prueba', CAST(N'2026-05-12T08:17:44.907' AS DateTime), CAST(12000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-12T08:36:17.253' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (28, N'Cliente de prueba', CAST(N'2026-05-12T08:59:29.787' AS DateTime), CAST(50000.00 AS Decimal(10, 2)), N'Cancelado', CAST(N'2026-05-12T09:01:48.617' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (29, N'Cliente de prueba', CAST(N'2026-05-18T17:00:03.707' AS DateTime), CAST(40000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-18T17:03:16.890' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (30, N'Cliente de prueba', CAST(N'2026-05-18T23:57:34.290' AS DateTime), CAST(24000.00 AS Decimal(10, 2)), N'Finalizado', CAST(N'2026-05-19T00:01:29.683' AS DateTime), N'Cerrado')
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (31, N'Cliente de prueba', CAST(N'2026-05-19T00:01:40.180' AS DateTime), CAST(32000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-19T00:01:57.370' AS DateTime), N'Cerrado')
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (32, N'Cliente de prueba', CAST(N'2026-05-19T00:05:10.033' AS DateTime), CAST(18000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-19T00:05:18.060' AS DateTime), N'Cerrado')
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (33, N'Cliente de prueba', CAST(N'2026-05-19T00:10:37.360' AS DateTime), CAST(24000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-19T00:11:54.413' AS DateTime), N'Cerrado')
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (34, N'Cliente de prueba', CAST(N'2026-05-19T00:20:02.427' AS DateTime), CAST(30000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-19T00:27:27.440' AS DateTime), N'Cerrado')
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (35, N'Cliente de prueba', CAST(N'2026-05-19T00:38:04.527' AS DateTime), CAST(40000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-19T00:38:44.687' AS DateTime), N'Cerrado')
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (36, N'Cliente de prueba', CAST(N'2026-05-19T00:38:09.807' AS DateTime), CAST(36000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-19T00:38:43.690' AS DateTime), N'Cerrado')
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (37, N'Cliente de prueba', CAST(N'2026-05-19T00:38:35.797' AS DateTime), CAST(42000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-05-19T00:38:43.007' AS DateTime), N'Cerrado')
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (38, N'Cliente de prueba', CAST(N'2026-12-03T16:49:30.640' AS DateTime), CAST(30000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-12-03T16:54:25.297' AS DateTime), NULL)
INSERT [dbo].[Pedidos] ([id_pedido], [identificador_cliente], [fecha], [total], [estado], [fecha_finalizado], [estado_auditoria]) VALUES (39, N'Cliente de prueba', CAST(N'2026-12-03T16:50:02.277' AS DateTime), CAST(24000.00 AS Decimal(10, 2)), N'Entregado', CAST(N'2026-12-03T16:54:27.947' AS DateTime), NULL)
SET IDENTITY_INSERT [dbo].[Pedidos] OFF
GO
SET IDENTITY_INSERT [dbo].[Productos] ON

INSERT [dbo].[Productos] ([id_producto], [nombre], [categoria], [precio_venta], [imagen_ruta]) VALUES (1, N'Chuzo de Pollo', N'Más productos', 20000, N'ChuzoPollo.png')
INSERT [dbo].[Productos] ([id_producto], [nombre], [categoria], [precio_venta], [imagen_ruta]) VALUES (2, N'Perro Sencillo', N'Hot Dogs', 12000, N'PerroSencillo.png')
INSERT [dbo].[Productos] ([id_producto], [nombre], [categoria], [precio_venta], [imagen_ruta]) VALUES (3, N'Papas grandes', N'Salchipapas', 18000, N'papas_grandes.png')
INSERT [dbo].[Productos] ([id_producto], [nombre], [categoria], [precio_venta], [imagen_ruta]) VALUES (4, N'Hamburguesa Sencilla', N'Hamburguesas', 12000, N'hamb_sencilla.png')
SET IDENTITY_INSERT [dbo].[Productos] OFF
GO
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (1, 6, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (1, 14, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (1, 21, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (1, 23, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (2, 7, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (2, 13, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (2, 18, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (2, 19, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (2, 22, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (2, 23, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (2, 25, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (3, 8, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (3, 18, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (3, 19, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (3, 21, CAST(2.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (3, 25, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (4, 1, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (4, 12, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (4, 18, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (4, 19, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (4, 23, CAST(1.00 AS Decimal(10, 2)))
INSERT [dbo].[Recetas] ([id_producto], [id_insumo], [cantidad_necesaria]) VALUES (4, 25, CAST(1.00 AS Decimal(10, 2)))
GO
SET IDENTITY_INSERT [dbo].[Turnos_Caja] ON

INSERT [dbo].[Turnos_Caja] ([id_turno], [fecha_apertura], [fecha_cierre], [dinero_base], [ventas_brutas], [costo_insumos], [ganancia_neta], [estado]) VALUES (1, CAST(N'2026-05-18T23:53:03.870' AS DateTime), CAST(N'2026-05-19T00:33:50.253' AS DateTime), CAST(300000.00 AS Decimal(10, 2)), CAST(128000.00 AS Decimal(10, 2)), CAST(80500.00 AS Decimal(10, 2)), CAST(47500.00 AS Decimal(10, 2)), N'Cerrado')
INSERT [dbo].[Turnos_Caja] ([id_turno], [fecha_apertura], [fecha_cierre], [dinero_base], [ventas_brutas], [costo_insumos], [ganancia_neta], [estado]) VALUES (2, CAST(N'2026-05-19T00:37:47.270' AS DateTime), CAST(N'2026-05-19T00:39:00.830' AS DateTime), CAST(10000.00 AS Decimal(10, 2)), CAST(118000.00 AS Decimal(10, 2)), CAST(67700.00 AS Decimal(10, 2)), CAST(50300.00 AS Decimal(10, 2)), N'Cerrado')
INSERT [dbo].[Turnos_Caja] ([id_turno], [fecha_apertura], [fecha_cierre], [dinero_base], [ventas_brutas], [costo_insumos], [ganancia_neta], [estado]) VALUES (3, CAST(N'2026-05-19T09:08:58.723' AS DateTime), CAST(N'2026-05-19T09:10:01.323' AS DateTime), CAST(300000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), N'Cerrado')
INSERT [dbo].[Turnos_Caja] ([id_turno], [fecha_apertura], [fecha_cierre], [dinero_base], [ventas_brutas], [costo_insumos], [ganancia_neta], [estado]) VALUES (4, CAST(N'2026-12-03T16:46:36.510' AS DateTime), NULL, CAST(5000000.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), CAST(0.00 AS Decimal(10, 2)), N'Abierto')
SET IDENTITY_INSERT [dbo].[Turnos_Caja] OFF
GO


GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ__Usuarios__2A586E0BF5A1708F]    Script Date: 8/12/2026 7:02:25 p. m. ******/
ALTER TABLE [dbo].[Usuarios] ADD UNIQUE NONCLUSTERED
(
	[correo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Insumos] ADD  DEFAULT ((0)) FOR [stock_actual]
GO
ALTER TABLE [dbo].[Insumos] ADD  DEFAULT ((20.0)) FOR [stock_minimo]
GO
ALTER TABLE [dbo].[Insumos] ADD  DEFAULT ((100.0)) FOR [stock_maximo]
GO
ALTER TABLE [dbo].[Insumos] ADD  DEFAULT ('Otros') FOR [categoria_insumo]
GO
ALTER TABLE [dbo].[Pedidos] ADD  DEFAULT (getdate()) FOR [fecha]
GO
ALTER TABLE [dbo].[Pedidos] ADD  DEFAULT ('Pendiente') FOR [estado]
GO
ALTER TABLE [dbo].[Pedidos] ADD  DEFAULT (NULL) FOR [estado_auditoria]
GO
ALTER TABLE [dbo].[Turnos_Caja] ADD  DEFAULT (getdate()) FOR [fecha_apertura]
GO
ALTER TABLE [dbo].[Turnos_Caja] ADD  DEFAULT ((0.00)) FOR [ventas_brutas]
GO
ALTER TABLE [dbo].[Turnos_Caja] ADD  DEFAULT ((0.00)) FOR [costo_insumos]
GO
ALTER TABLE [dbo].[Turnos_Caja] ADD  DEFAULT ((0.00)) FOR [ganancia_neta]
GO
ALTER TABLE [dbo].[Turnos_Caja] ADD  DEFAULT ('Abierto') FOR [estado]
GO
ALTER TABLE [dbo].[Usuarios] ADD  DEFAULT ('Perfil.png') FOR [foto_perfil]
GO
ALTER TABLE [dbo].[DetallesPedido]  WITH CHECK ADD FOREIGN KEY([id_pedido])
REFERENCES [dbo].[Pedidos] ([id_pedido])
GO
ALTER TABLE [dbo].[DetallesPedido]  WITH CHECK ADD FOREIGN KEY([id_producto])
REFERENCES [dbo].[Productos] ([id_producto])
GO
ALTER TABLE [dbo].[Recetas]  WITH CHECK ADD FOREIGN KEY([id_insumo])
REFERENCES [dbo].[Insumos] ([id_insumo])
GO
ALTER TABLE [dbo].[Recetas]  WITH CHECK ADD FOREIGN KEY([id_producto])
REFERENCES [dbo].[Productos] ([id_producto])
GO
ALTER TABLE [dbo].[Turnos_Caja]  WITH CHECK ADD  CONSTRAINT [CK_Turnos_Estado] CHECK  (([estado]='Cerrado' OR [estado]='Abierto'))
GO
ALTER TABLE [dbo].[Turnos_Caja] CHECK CONSTRAINT [CK_Turnos_Estado]
GO
ALTER TABLE [dbo].[Usuarios]  WITH CHECK ADD CHECK  (([rol]='cajero' OR [rol]='armador' OR [rol]='cocinero' OR [rol]='admin'))
GO
USE [master]
GO
ALTER DATABASE [DekacheDB] SET  READ_WRITE
GO
