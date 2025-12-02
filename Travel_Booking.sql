

USE [Travel_Booking]
GO
/****** Object:  Table [dbo].[AIR_Booking]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AIR_Booking](
	[BookingID] [int] IDENTITY(1,1) NOT NULL,
	[Source_CityID] [int] NULL,
	[Des_CityID] [int] NULL,
	[FlightID] [int] NOT NULL,
	[UserID] [int] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Email] [nvarchar](50) NOT NULL,
	[MobileNo] [nvarchar](50) NOT NULL,
	[Tickets] [int] NOT NULL,
	[TotalPrice] [decimal](18, 0) NULL,
	[DepartDate] [datetime] NOT NULL,
	[BookingDate] [datetime] NULL,
 CONSTRAINT [PK_AIR_Booking] PRIMARY KEY CLUSTERED 
(
	[BookingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[AIR_Flight]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[AIR_Flight](
	[FlightID] [int] IDENTITY(1,1) NOT NULL,
	[Source_CityID] [int] NOT NULL,
	[Des_CityID] [int] NOT NULL,
	[FlightName] [nvarchar](50) NOT NULL,
	[FlightDetails] [nvarchar](500) NULL,
	[FlightPrice] [decimal](18, 0) NULL,
	[DepartTime] [datetime] NULL,
	[ArrivelTime] [datetime] NULL,
	[DepartDate] [datetime] NULL,
	[ArrivalDate] [datetime] NOT NULL,
	[SeatsCount] [int] NULL,
 CONSTRAINT [PK_AIR_Flight] PRIMARY KEY CLUSTERED 
(
	[FlightID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HOL_Booking]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HOL_Booking](
	[BookingID] [int] IDENTITY(1,1) NOT NULL,
	[CountryID] [int] NULL,
	[StateID] [int] NULL,
	[CityID] [int] NULL,
	[HotelID] [int] NULL,
	[RoomID] [int] NOT NULL,
	[UserID] [int] NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Count] [int] NOT NULL,
	[Email] [nvarchar](50) NOT NULL,
	[MobileNo] [nvarchar](50) NOT NULL,
	[CheckIn] [date] NOT NULL,
	[CheckOut] [date] NOT NULL,
	[TotalPrice] [int] NULL,
	[BookingDate] [datetime] NULL,
 CONSTRAINT [PK_HOL_Booking] PRIMARY KEY CLUSTERED 
(
	[BookingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HOL_Hotel]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HOL_Hotel](
	[HotelID] [int] IDENTITY(1,1) NOT NULL,
	[CityID] [int] NOT NULL,
	[HotelName] [nvarchar](50) NOT NULL,
	[HotelImage] [nvarchar](500) NULL,
	[HotelAddress] [nvarchar](50) NOT NULL,
	[MobileNo] [nvarchar](50) NOT NULL,
	[CountryID] [int] NULL,
	[StateID] [int] NULL,
 CONSTRAINT [PK_HOL_Hotel] PRIMARY KEY CLUSTERED 
(
	[HotelID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HOL_Room]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HOL_Room](
	[RoomID] [int] IDENTITY(1,1) NOT NULL,
	[HotelID] [int] NOT NULL,
	[RoomCount] [int] NULL,
	[RoomType] [nvarchar](50) NOT NULL,
	[RoomImage] [nvarchar](500) NULL,
	[RoomPrice] [decimal](18, 0) NOT NULL,
	[RoomDetails] [nvarchar](500) NULL,
	[CountryID] [int] NULL,
	[StateID] [int] NULL,
	[CityID] [int] NULL,
 CONSTRAINT [PK_HOL_Room] PRIMARY KEY CLUSTERED 
(
	[RoomID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LOC_City]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LOC_City](
	[CityID] [int] IDENTITY(1,1) NOT NULL,
	[StateID] [int] NOT NULL,
	[CountryID] [int] NOT NULL,
	[CityName] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_LOC_City] PRIMARY KEY CLUSTERED 
(
	[CityID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LOC_Country]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LOC_Country](
	[CountryID] [int] IDENTITY(1,1) NOT NULL,
	[CountryName] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_LOC_Country] PRIMARY KEY CLUSTERED 
(
	[CountryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LOC_State]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LOC_State](
	[StateID] [int] IDENTITY(1,1) NOT NULL,
	[StateName] [nvarchar](50) NOT NULL,
	[CountryID] [int] NOT NULL,
 CONSTRAINT [PK_LOC_State] PRIMARY KEY CLUSTERED 
(
	[StateID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MST_UserMaster]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MST_UserMaster](
	[UserID] [int] IDENTITY(1,1) NOT NULL,
	[UserName] [nvarchar](50) NOT NULL,
	[Password] [nvarchar](50) NOT NULL,
	[FirstName] [nvarchar](50) NULL,
	[LastName] [nvarchar](50) NULL,
	[Email] [nvarchar](50) NULL,
 CONSTRAINT [PK_MST_UserMaster] PRIMARY KEY CLUSTERED 
(
	[UserID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PKG_Booking]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PKG_Booking](
	[BookingID] [int] IDENTITY(1,1) NOT NULL,
	[PackageID] [int] NOT NULL,
	[UserID] [int] NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
	[Email] [nvarchar](50) NOT NULL,
	[MobileNo] [nvarchar](50) NOT NULL,
	[PersonCount] [int] NOT NULL,
	[TotalPrice] [decimal](18, 0) NOT NULL,
	[DepartDate] [datetime] NOT NULL,
	[BookingDate] [datetime] NULL,
 CONSTRAINT [PK_PKG_Booking] PRIMARY KEY CLUSTERED 
(
	[BookingID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PKG_Package]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PKG_Package](
	[PackageID] [int] IDENTITY(1,1) NOT NULL,
	[PackageName] [nvarchar](100) NOT NULL,
	[PackageImage] [nvarchar](500) NULL,
	[PackageDetails] [nvarchar](1000) NOT NULL,
	[PackagePrice] [decimal](18, 0) NOT NULL,
	[TotalDays] [int] NULL,
 CONSTRAINT [PK_PKG_Package] PRIMARY KEY CLUSTERED 
(
	[PackageID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[AIR_Booking] ON 
GO
INSERT [dbo].[AIR_Booking] ([BookingID], [Source_CityID], [Des_CityID], [FlightID], [UserID], [Name], [Email], [MobileNo], [Tickets], [TotalPrice], [DepartDate], [BookingDate]) VALUES (10, 1, 2, 1, 1, N'mpd', N'rst', N'999', 2, CAST(90000 AS Decimal(18, 0)), CAST(N'2023-03-22T00:00:00.000' AS DateTime), CAST(N'2023-04-01T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[AIR_Booking] ([BookingID], [Source_CityID], [Des_CityID], [FlightID], [UserID], [Name], [Email], [MobileNo], [Tickets], [TotalPrice], [DepartDate], [BookingDate]) VALUES (1011, 1, 2, 1, 1, N'xyz', N'ijk', N'555', 1, CAST(45000 AS Decimal(18, 0)), CAST(N'2023-03-22T00:00:00.000' AS DateTime), CAST(N'2023-04-02T00:00:00.000' AS DateTime))
GO
INSERT [dbo].[AIR_Booking] ([BookingID], [Source_CityID], [Des_CityID], [FlightID], [UserID], [Name], [Email], [MobileNo], [Tickets], [TotalPrice], [DepartDate], [BookingDate]) VALUES (1012, 1, 2, 1, 4, N'Riya', N'riya@gmail.com', N'56457568', 1, CAST(5000 AS Decimal(18, 0)), CAST(N'2023-03-22T00:00:00.000' AS DateTime), CAST(N'2023-08-04T19:14:11.777' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[AIR_Booking] OFF
GO
SET IDENTITY_INSERT [dbo].[AIR_Flight] ON 
GO
INSERT [dbo].[AIR_Flight] ([FlightID], [Source_CityID], [Des_CityID], [FlightName], [FlightDetails], [FlightPrice], [DepartTime], [ArrivelTime], [DepartDate], [ArrivalDate], [SeatsCount]) VALUES (1, 1, 2, N'Air India', N'Rajkot to Mumbai', CAST(5000 AS Decimal(18, 0)), CAST(N'1900-01-01T06:15:00.000' AS DateTime), CAST(N'1900-01-01T07:30:00.000' AS DateTime), CAST(N'2023-03-22T00:00:00.000' AS DateTime), CAST(N'2023-03-22T00:00:00.000' AS DateTime), 110)
GO
INSERT [dbo].[AIR_Flight] ([FlightID], [Source_CityID], [Des_CityID], [FlightName], [FlightDetails], [FlightPrice], [DepartTime], [ArrivelTime], [DepartDate], [ArrivalDate], [SeatsCount]) VALUES (3, 4, 2, N'Air Asia', N'NewYork - Mumbai', CAST(50000 AS Decimal(18, 0)), CAST(N'2023-04-04T21:10:00.000' AS DateTime), CAST(N'2023-04-04T09:20:00.000' AS DateTime), CAST(N'2023-04-04T00:00:00.000' AS DateTime), CAST(N'2023-04-05T00:00:00.000' AS DateTime), 110)
GO
SET IDENTITY_INSERT [dbo].[AIR_Flight] OFF
GO
SET IDENTITY_INSERT [dbo].[HOL_Booking] ON 
GO
INSERT [dbo].[HOL_Booking] ([BookingID], [CountryID], [StateID], [CityID], [HotelID], [RoomID], [UserID], [Name], [Count], [Email], [MobileNo], [CheckIn], [CheckOut], [TotalPrice], [BookingDate]) VALUES (17, 1, 1, 1, 0, 1, 1, N'MD', 3, N'qwer', N'12345', CAST(N'2023-04-01' AS Date), CAST(N'2023-04-02' AS Date), 9000, CAST(N'2023-04-01T18:06:24.123' AS DateTime))
GO
INSERT [dbo].[HOL_Booking] ([BookingID], [CountryID], [StateID], [CityID], [HotelID], [RoomID], [UserID], [Name], [Count], [Email], [MobileNo], [CheckIn], [CheckOut], [TotalPrice], [BookingDate]) VALUES (18, 1, 1, 1, 0, 1, 1, N'ty', 4, N'56', N'56', CAST(N'2023-04-01' AS Date), CAST(N'2023-04-03' AS Date), 24000, CAST(N'2023-04-01T18:13:36.800' AS DateTime))
GO
INSERT [dbo].[HOL_Booking] ([BookingID], [CountryID], [StateID], [CityID], [HotelID], [RoomID], [UserID], [Name], [Count], [Email], [MobileNo], [CheckIn], [CheckOut], [TotalPrice], [BookingDate]) VALUES (31, 1, 1, 1, 1, 1, 1, N'hjk', 1, N'tyuui', N'6789', CAST(N'2023-04-02' AS Date), CAST(N'2023-04-05' AS Date), 9000, CAST(N'2023-04-02T19:48:42.870' AS DateTime))
GO
INSERT [dbo].[HOL_Booking] ([BookingID], [CountryID], [StateID], [CityID], [HotelID], [RoomID], [UserID], [Name], [Count], [Email], [MobileNo], [CheckIn], [CheckOut], [TotalPrice], [BookingDate]) VALUES (32, 1, 1, 1, 1, 1, 1, N'mpda', 2, N'uio', N'87654', CAST(N'2023-04-02' AS Date), CAST(N'2023-04-05' AS Date), 18000, CAST(N'2023-04-03T19:58:19.733' AS DateTime))
GO
INSERT [dbo].[HOL_Booking] ([BookingID], [CountryID], [StateID], [CityID], [HotelID], [RoomID], [UserID], [Name], [Count], [Email], [MobileNo], [CheckIn], [CheckOut], [TotalPrice], [BookingDate]) VALUES (33, 1, 1, 1, 1, 1, 1, N'Riya', 1, N'riya@gmail.com', N'56457568', CAST(N'2023-08-04' AS Date), CAST(N'2023-08-05' AS Date), 3000, CAST(N'2023-08-04T19:11:49.367' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[HOL_Booking] OFF
GO
SET IDENTITY_INSERT [dbo].[HOL_Hotel] ON 
GO
INSERT [dbo].[HOL_Hotel] ([HotelID], [CityID], [HotelName], [HotelImage], [HotelAddress], [MobileNo], [CountryID], [StateID]) VALUES (1, 1, N'Imperial Palace', N'/Upload/Imperial.jpg;/Upload/Imperial2.jpeg;/Upload/Imperial3.jpeg', N'Yagnik Road', N'9632587412', 1, 1)
GO
INSERT [dbo].[HOL_Hotel] ([HotelID], [CityID], [HotelName], [HotelImage], [HotelAddress], [MobileNo], [CountryID], [StateID]) VALUES (1008, 1, N'Seasons Hotel', N'/Upload/Seasons.jpg;/Upload/Seasons2.jpg;/Upload/Seasons3.jpg', N'Avadh Road Opp. Drive-in-Cinema Kalavad Road ', N'099099 45077', 1, 1)
GO
INSERT [dbo].[HOL_Hotel] ([HotelID], [CityID], [HotelName], [HotelImage], [HotelAddress], [MobileNo], [CountryID], [StateID]) VALUES (1017, 1, N'Regenta RPJ', N'/Upload/RPJ.jpg;/Upload/RPJ2.jpg;/Upload/RPJ3.jpg', N'Kalawad Rd Near Everest Park ', N'0281 616 7777', 1, 1)
GO
INSERT [dbo].[HOL_Hotel] ([HotelID], [CityID], [HotelName], [HotelImage], [HotelAddress], [MobileNo], [CountryID], [StateID]) VALUES (1018, 1, N'Lagun Hotel', N'/Upload/Screenshot 2023-10-23 111015.png', N'sbfuyawkhj', N'632475487', 1, 1)
GO
SET IDENTITY_INSERT [dbo].[HOL_Hotel] OFF
GO
SET IDENTITY_INSERT [dbo].[HOL_Room] ON 
GO
INSERT [dbo].[HOL_Room] ([RoomID], [HotelID], [RoomCount], [RoomType], [RoomImage], [RoomPrice], [RoomDetails], [CountryID], [StateID], [CityID]) VALUES (1, 1, 0, N'Delux', N'/Upload/hsuites.jpg;/Upload/hsuits2.jpg', CAST(3000 AS Decimal(18, 0)), N'Free Wifi Break Fast Included', 1, 1, 1)
GO
INSERT [dbo].[HOL_Room] ([RoomID], [HotelID], [RoomCount], [RoomType], [RoomImage], [RoomPrice], [RoomDetails], [CountryID], [StateID], [CityID]) VALUES (2, 1, 20, N'Super Delux', NULL, CAST(4000 AS Decimal(18, 0)), N'Free Wifi BreakFast & Lunch Included', 1, 1, 1)
GO
SET IDENTITY_INSERT [dbo].[HOL_Room] OFF
GO
SET IDENTITY_INSERT [dbo].[LOC_City] ON 
GO
INSERT [dbo].[LOC_City] ([CityID], [StateID], [CountryID], [CityName]) VALUES (1, 1, 1, N'Rajkot')
GO
INSERT [dbo].[LOC_City] ([CityID], [StateID], [CountryID], [CityName]) VALUES (2, 2, 1, N'Mumbai')
GO
INSERT [dbo].[LOC_City] ([CityID], [StateID], [CountryID], [CityName]) VALUES (4, 4, 2, N'Newyork')
GO
SET IDENTITY_INSERT [dbo].[LOC_City] OFF
GO
SET IDENTITY_INSERT [dbo].[LOC_Country] ON 
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (1010, N'0')
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (2, N'America')
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (1014, N'Australia')
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (1013, N'China')
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (9, N'England')
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (1, N'India')
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (1015, N'Nepal')
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (1016, N'Puna')
GO
INSERT [dbo].[LOC_Country] ([CountryID], [CountryName]) VALUES (10, N'ShreeLanka')
GO
SET IDENTITY_INSERT [dbo].[LOC_Country] OFF
GO
SET IDENTITY_INSERT [dbo].[LOC_State] ON 
GO
INSERT [dbo].[LOC_State] ([StateID], [StateName], [CountryID]) VALUES (1, N'Gujarat', 1)
GO
INSERT [dbo].[LOC_State] ([StateID], [StateName], [CountryID]) VALUES (2, N'Maharastra', 1)
GO
INSERT [dbo].[LOC_State] ([StateID], [StateName], [CountryID]) VALUES (3, N'Ohio', 2)
GO
INSERT [dbo].[LOC_State] ([StateID], [StateName], [CountryID]) VALUES (4, N'Newyork', 2)
GO
SET IDENTITY_INSERT [dbo].[LOC_State] OFF
GO
SET IDENTITY_INSERT [dbo].[MST_UserMaster] ON 
GO
INSERT [dbo].[MST_UserMaster] ([UserID], [UserName], [Password], [FirstName], [LastName], [Email]) VALUES (1, N'Admin', N'admin', NULL, NULL, NULL)
GO
INSERT [dbo].[MST_UserMaster] ([UserID], [UserName], [Password], [FirstName], [LastName], [Email]) VALUES (2, N'User', N'user', NULL, NULL, NULL)
GO
INSERT [dbo].[MST_UserMaster] ([UserID], [UserName], [Password], [FirstName], [LastName], [Email]) VALUES (3, N'user2', N'admin', N'abc', N'xyz', N'qwe@gmail.com')
GO
INSERT [dbo].[MST_UserMaster] ([UserID], [UserName], [Password], [FirstName], [LastName], [Email]) VALUES (4, N'Riddhi', N'riddhi', N'riddhi', N'sapariya', N'riya@gmail.com')
GO
INSERT [dbo].[MST_UserMaster] ([UserID], [UserName], [Password], [FirstName], [LastName], [Email]) VALUES (1004, N'Riddhi', N'riddhi_707', N'riddhi', N'sapariya', N'riya@gmail.com')
GO
INSERT [dbo].[MST_UserMaster] ([UserID], [UserName], [Password], [FirstName], [LastName], [Email]) VALUES (2004, N'Yash', N'yash', N'Yash', N'Sapariya', N'riya@gmail.com')
GO
INSERT [dbo].[MST_UserMaster] ([UserID], [UserName], [Password], [FirstName], [LastName], [Email]) VALUES (2005, N'Formi', N'Formi@123', N'Formi', N'Hinsu', N'formi@gmail.com')
GO
SET IDENTITY_INSERT [dbo].[MST_UserMaster] OFF
GO
SET IDENTITY_INSERT [dbo].[PKG_Booking] ON 
GO
INSERT [dbo].[PKG_Booking] ([BookingID], [PackageID], [UserID], [Name], [Email], [MobileNo], [PersonCount], [TotalPrice], [DepartDate], [BookingDate]) VALUES (2, 2, 1, N'gf', N'ds', N'555', 2, CAST(60000 AS Decimal(18, 0)), CAST(N'2023-04-05T00:00:00.000' AS DateTime), CAST(N'2023-04-02T21:30:05.463' AS DateTime))
GO
INSERT [dbo].[PKG_Booking] ([BookingID], [PackageID], [UserID], [Name], [Email], [MobileNo], [PersonCount], [TotalPrice], [DepartDate], [BookingDate]) VALUES (3, 2, 1, N'Dhairya', N'dhairya@yahoo.com', N'7845621010', 1, CAST(30000 AS Decimal(18, 0)), CAST(N'2023-05-08T00:00:00.000' AS DateTime), CAST(N'2023-05-08T06:15:42.383' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[PKG_Booking] OFF
GO
SET IDENTITY_INSERT [dbo].[PKG_Package] ON 
GO
INSERT [dbo].[PKG_Package] ([PackageID], [PackageName], [PackageImage], [PackageDetails], [PackagePrice], [TotalDays]) VALUES (2, N'Dubai', N'/Upload/Dubai.jpg', N'10D 9N Break Fast Dinner included enjoy the beauty of dubai with  all the services including air port pick drop', CAST(30000 AS Decimal(18, 0)), 9)
GO
SET IDENTITY_INSERT [dbo].[PKG_Package] OFF
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_HOL_Hotel]    Script Date: 11-11-2025 21:42:15 ******/
ALTER TABLE [dbo].[HOL_Hotel] ADD  CONSTRAINT [IX_HOL_Hotel] UNIQUE NONCLUSTERED 
(
	[HotelName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_LOC_City]    Script Date: 11-11-2025 21:42:15 ******/
ALTER TABLE [dbo].[LOC_City] ADD  CONSTRAINT [IX_LOC_City] UNIQUE NONCLUSTERED 
(
	[CityName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_LOC_Country]    Script Date: 11-11-2025 21:42:15 ******/
ALTER TABLE [dbo].[LOC_Country] ADD  CONSTRAINT [IX_LOC_Country] UNIQUE NONCLUSTERED 
(
	[CountryName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [IX_LOC_State]    Script Date: 11-11-2025 21:42:15 ******/
ALTER TABLE [dbo].[LOC_State] ADD  CONSTRAINT [IX_LOC_State] UNIQUE NONCLUSTERED 
(
	[StateName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[AIR_Booking] ADD  CONSTRAINT [DF_AIR_Booking_BookingDate]  DEFAULT (getdate()) FOR [BookingDate]
GO
ALTER TABLE [dbo].[HOL_Booking] ADD  CONSTRAINT [DF_HOL_Booking_BookingDate]  DEFAULT (getdate()) FOR [BookingDate]
GO
ALTER TABLE [dbo].[PKG_Booking] ADD  CONSTRAINT [DF_PKG_Booking_BookingDate]  DEFAULT (getdate()) FOR [BookingDate]
GO
ALTER TABLE [dbo].[AIR_Booking]  WITH CHECK ADD  CONSTRAINT [FK_AIR_Booking_AIR_Booking] FOREIGN KEY([FlightID])
REFERENCES [dbo].[AIR_Flight] ([FlightID])
GO
ALTER TABLE [dbo].[AIR_Booking] CHECK CONSTRAINT [FK_AIR_Booking_AIR_Booking]
GO
ALTER TABLE [dbo].[AIR_Booking]  WITH CHECK ADD  CONSTRAINT [FK_AIR_Booking_AIR_Booking1] FOREIGN KEY([BookingID])
REFERENCES [dbo].[AIR_Booking] ([BookingID])
GO
ALTER TABLE [dbo].[AIR_Booking] CHECK CONSTRAINT [FK_AIR_Booking_AIR_Booking1]
GO
ALTER TABLE [dbo].[AIR_Booking]  WITH CHECK ADD  CONSTRAINT [FK_AIR_Booking_LOC_City] FOREIGN KEY([Source_CityID])
REFERENCES [dbo].[LOC_City] ([CityID])
GO
ALTER TABLE [dbo].[AIR_Booking] CHECK CONSTRAINT [FK_AIR_Booking_LOC_City]
GO
ALTER TABLE [dbo].[AIR_Booking]  WITH CHECK ADD  CONSTRAINT [FK_AIR_Booking_LOC_City1] FOREIGN KEY([Des_CityID])
REFERENCES [dbo].[LOC_City] ([CityID])
GO
ALTER TABLE [dbo].[AIR_Booking] CHECK CONSTRAINT [FK_AIR_Booking_LOC_City1]
GO
ALTER TABLE [dbo].[AIR_Booking]  WITH CHECK ADD  CONSTRAINT [FK_AIR_Booking_MST_UserMaster] FOREIGN KEY([UserID])
REFERENCES [dbo].[MST_UserMaster] ([UserID])
GO
ALTER TABLE [dbo].[AIR_Booking] CHECK CONSTRAINT [FK_AIR_Booking_MST_UserMaster]
GO
ALTER TABLE [dbo].[AIR_Flight]  WITH CHECK ADD  CONSTRAINT [FK_AIR_Flight_LOC_City] FOREIGN KEY([Source_CityID])
REFERENCES [dbo].[LOC_City] ([CityID])
GO
ALTER TABLE [dbo].[AIR_Flight] CHECK CONSTRAINT [FK_AIR_Flight_LOC_City]
GO
ALTER TABLE [dbo].[AIR_Flight]  WITH CHECK ADD  CONSTRAINT [FK_AIR_Flight_LOC_City1] FOREIGN KEY([Des_CityID])
REFERENCES [dbo].[LOC_City] ([CityID])
GO
ALTER TABLE [dbo].[AIR_Flight] CHECK CONSTRAINT [FK_AIR_Flight_LOC_City1]
GO
ALTER TABLE [dbo].[HOL_Booking]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Booking_HOL_Room] FOREIGN KEY([RoomID])
REFERENCES [dbo].[HOL_Room] ([RoomID])
GO
ALTER TABLE [dbo].[HOL_Booking] CHECK CONSTRAINT [FK_HOL_Booking_HOL_Room]
GO
ALTER TABLE [dbo].[HOL_Booking]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Booking_MST_UserMaster] FOREIGN KEY([UserID])
REFERENCES [dbo].[MST_UserMaster] ([UserID])
GO
ALTER TABLE [dbo].[HOL_Booking] CHECK CONSTRAINT [FK_HOL_Booking_MST_UserMaster]
GO
ALTER TABLE [dbo].[HOL_Hotel]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Hotel_LOC_City] FOREIGN KEY([CityID])
REFERENCES [dbo].[LOC_City] ([CityID])
GO
ALTER TABLE [dbo].[HOL_Hotel] CHECK CONSTRAINT [FK_HOL_Hotel_LOC_City]
GO
ALTER TABLE [dbo].[HOL_Hotel]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Hotel_LOC_Country] FOREIGN KEY([CountryID])
REFERENCES [dbo].[LOC_Country] ([CountryID])
GO
ALTER TABLE [dbo].[HOL_Hotel] CHECK CONSTRAINT [FK_HOL_Hotel_LOC_Country]
GO
ALTER TABLE [dbo].[HOL_Hotel]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Hotel_LOC_State] FOREIGN KEY([StateID])
REFERENCES [dbo].[LOC_State] ([StateID])
GO
ALTER TABLE [dbo].[HOL_Hotel] CHECK CONSTRAINT [FK_HOL_Hotel_LOC_State]
GO
ALTER TABLE [dbo].[HOL_Room]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Room_HOL_Hotel] FOREIGN KEY([HotelID])
REFERENCES [dbo].[HOL_Hotel] ([HotelID])
GO
ALTER TABLE [dbo].[HOL_Room] CHECK CONSTRAINT [FK_HOL_Room_HOL_Hotel]
GO
ALTER TABLE [dbo].[HOL_Room]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Room_LOC_City] FOREIGN KEY([CityID])
REFERENCES [dbo].[LOC_City] ([CityID])
GO
ALTER TABLE [dbo].[HOL_Room] CHECK CONSTRAINT [FK_HOL_Room_LOC_City]
GO
ALTER TABLE [dbo].[HOL_Room]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Room_LOC_Country] FOREIGN KEY([CountryID])
REFERENCES [dbo].[LOC_Country] ([CountryID])
GO
ALTER TABLE [dbo].[HOL_Room] CHECK CONSTRAINT [FK_HOL_Room_LOC_Country]
GO
ALTER TABLE [dbo].[HOL_Room]  WITH CHECK ADD  CONSTRAINT [FK_HOL_Room_LOC_State] FOREIGN KEY([StateID])
REFERENCES [dbo].[LOC_State] ([StateID])
GO
ALTER TABLE [dbo].[HOL_Room] CHECK CONSTRAINT [FK_HOL_Room_LOC_State]
GO
ALTER TABLE [dbo].[LOC_City]  WITH CHECK ADD  CONSTRAINT [FK_LOC_City_LOC_Country] FOREIGN KEY([CountryID])
REFERENCES [dbo].[LOC_Country] ([CountryID])
GO
ALTER TABLE [dbo].[LOC_City] CHECK CONSTRAINT [FK_LOC_City_LOC_Country]
GO
ALTER TABLE [dbo].[LOC_City]  WITH CHECK ADD  CONSTRAINT [FK_LOC_City_LOC_State] FOREIGN KEY([StateID])
REFERENCES [dbo].[LOC_State] ([StateID])
GO
ALTER TABLE [dbo].[LOC_City] CHECK CONSTRAINT [FK_LOC_City_LOC_State]
GO
ALTER TABLE [dbo].[LOC_State]  WITH CHECK ADD  CONSTRAINT [FK_LOC_State_LOC_Country] FOREIGN KEY([CountryID])
REFERENCES [dbo].[LOC_Country] ([CountryID])
GO
ALTER TABLE [dbo].[LOC_State] CHECK CONSTRAINT [FK_LOC_State_LOC_Country]
GO
ALTER TABLE [dbo].[PKG_Booking]  WITH CHECK ADD  CONSTRAINT [FK_PKG_Booking_PKG_Package] FOREIGN KEY([PackageID])
REFERENCES [dbo].[PKG_Package] ([PackageID])
GO
ALTER TABLE [dbo].[PKG_Booking] CHECK CONSTRAINT [FK_PKG_Booking_PKG_Package]
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_Count]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create Procedure [dbo].[PR_AIR_Booking_Count]
As
Select COUNT(BookingID)
From [dbo].[AIR_Booking]
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_AIR_Booking_DeleteByPK]
	@BookingID int 
AS

Delete 
from [dbo].[AIR_Booking]
Where [dbo].[AIR_Booking].[BookingID] = @BookingID
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_AIR_Booking_Insert]
	@SourceCityID int,
	@DesCityID int,
	@FlightID int,
	@UserID int,
	@Tickets int,
	@Name nvarchar(50),
	@Email nvarchar(50),
	@MobileNo nvarchar(50),
	@TotalPrice decimal,
	@DepartDate datetime
	
AS

Insert Into [dbo].[AIR_Booking]
(
	Source_CityID,
	Des_CityID,
	FlightID,
	UserID,
	Tickets,
	Name,
	Email,
	MobileNo,
	TotalPrice,
	DepartDate

	

)
Values(
@SourceCityID,
@DesCityID,
@FlightID,
	@UserID ,
	@Tickets ,
	@Name ,
	@Email ,
	@MobileNo,
	@TotalPrice,
	@DepartDate

)



GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Booking_SelectAll]
		
AS

Select
[dbo].[AIR_Booking].[BookingID],
[dbo].[AIR_Flight].[FlightName],
[SourceCity].[CityName] AS [SourceCityName],
[DestCity].[CityName] AS [DestCityName],
[dbo].[AIR_Booking].[UserID],
[dbo].[AIR_Booking].[Name],
[dbo].[AIR_Booking].[Email],
[dbo].[AIR_Booking].[MobileNo],
[dbo].[AIR_Booking].[Tickets],
[dbo].[AIR_Booking].[DepartDate],
[dbo].[AIR_Flight].[ArrivalDate],
[dbo].[AIR_Flight].[DepartTime],
[dbo].[AIR_Flight].[ArrivelTime],
[dbo].[AIR_Booking].[TotalPrice]

From [dbo].[AIR_Booking]

INNER JOIN [dbo].[LOC_City] AS [SourceCity]
	ON [dbo].[AIR_Booking].[Source_CityID] = [SourceCity].[CityID]
INNER JOIN [dbo].[LOC_City] AS [DestCity]
	ON [dbo].[AIR_Booking].[Des_CityID] = [DestCity].[CityID]

INNER Join [dbo].[AIR_Flight]
ON [dbo].[AIR_Flight].[FlightID]=[dbo].[AIR_Booking].[FlightID]




GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_SelectAllByUserID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Booking_SelectAllByUserID] 
		@UserID int
AS

Select
[dbo].[AIR_Booking].[BookingID],
[dbo].[AIR_Flight].[FlightName],
[SourceCity].[CityName] AS [SourceCityName],
[DestCity].[CityName] AS [DestCityName],
[dbo].[AIR_Booking].[UserID],
[dbo].[AIR_Booking].[Name],
[dbo].[AIR_Booking].[Email],
[dbo].[AIR_Booking].[MobileNo],
[dbo].[AIR_Booking].[Tickets],
[dbo].[AIR_Booking].[DepartDate],
[dbo].[AIR_Flight].[ArrivalDate],
[dbo].[AIR_Flight].[DepartTime],
[dbo].[AIR_Flight].[ArrivelTime],
[dbo].[AIR_Booking].[TotalPrice]

From [dbo].[AIR_Booking]

INNER JOIN [dbo].[LOC_City] AS [SourceCity]
	ON [dbo].[AIR_Booking].[Source_CityID] = [SourceCity].[CityID]
INNER JOIN [dbo].[LOC_City] AS [DestCity]
	ON [dbo].[AIR_Booking].[Des_CityID] = [DestCity].[CityID]

INNER Join [dbo].[AIR_Flight]
ON [dbo].[AIR_Flight].[FlightID]=[dbo].[AIR_Booking].[FlightID]

Where [dbo].[AIR_Booking].[UserID]=@UserID


GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Booking_SelectByPK]
		@BookingID int
AS

Select
[dbo].[AIR_Booking].[BookingID],
[dbo].[AIR_Booking].[FlightID],
[dbo].[AIR_Booking].[Des_CityID],
[dbo].[AIR_Booking].[Source_CityID],
[dbo].[AIR_Booking].[UserID],
[dbo].[AIR_Booking].[Name],
[dbo].[AIR_Booking].[Email],
[dbo].[AIR_Booking].[Tickets],
[dbo].[AIR_Booking].[TotalPrice],
[dbo].[AIR_Booking].[MobileNo],
[dbo].[AIR_Booking].[DepartDate]

From [dbo].[AIR_Booking]






GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_TotalPriceSum]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[PR_AIR_Booking_TotalPriceSum]
AS
BEGIN
	SELECT SUM([dbo].[AIR_Booking].[TotalPrice]) AS [TotalPriceSum]
	FROM [dbo].[AIR_Booking]
END
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_TotalPriceSumByDate]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create PROCEDURE [dbo].[PR_AIR_Booking_TotalPriceSumByDate]
AS
BEGIN
    SELECT CONVERT(date, [dbo].[AIR_Booking].[BookingDate]) AS [BookingDate],
           SUM([dbo].[AIR_Booking].[TotalPrice]) AS [TotalPriceSum]
    FROM [dbo].[AIR_Booking]
    GROUP BY CONVERT(date, [dbo].[AIR_Booking].[BookingDate])
END
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Booking_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Booking_UpdateByPK]
		@BookingID int,
		@SourceCityID int,
	@DesCityID int,
	@FlightID int,
	@UserID int,
	@Tickets int,
	@Name nvarchar(50),
	@Email nvarchar(50),
	@MobileNo nvarchar(50),
	@TotalPrice decimal,
	@DepartDate datetime
AS

Update [dbo].[AIR_Booking]

SET[dbo].[AIR_Booking].[FlightID]=@FlightID,
[dbo].[AIR_Booking].[Des_CityID]=@DesCityID,
[dbo].[AIR_Booking].[Source_CityID]=@SourceCityID,
[dbo].[AIR_Booking].[UserID]=@UserID,
[dbo].[AIR_Booking].[Name]=@Name,
[dbo].[AIR_Booking].[Email]=@Email,
[dbo].[AIR_Booking].[MobileNo]=@MobileNo,
[dbo].[AIR_Booking].[Tickets]=@Tickets,
[dbo].[AIR_Booking].[TotalPrice]=@TotalPrice,
[dbo].[AIR_Booking].[DepartDate]=@DepartDate

Where [dbo].[AIR_Booking].[BookingID]=@BookingID






GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Details_SelectByFlightID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Details_SelectByFlightID]
    @FlightID int
As
Select 
    [dbo].[AIR_Flight].[Source_CityID],
    [dbo].[AIR_Flight].[Des_CityID],
    [dbo].[AIR_Flight].[SeatsCount],
    [dbo].[AIR_Flight].[FlightID],
    [dbo].[AIR_Flight].[DepartDate],
    [dbo].[AIR_Flight].[DepartTime],
    [dbo].[AIR_Flight].[ArrivalDate],
    [dbo].[AIR_Flight].[ArrivelTime],
	[dbo].[AIR_Flight].[FlightDetails],
	[dbo].[AIR_Flight].[FlightName],
	[dbo].[AIR_Flight].[FlightPrice]
From 
    [dbo].[AIR_Flight]
    
WHERE 
    [dbo].[AIR_Flight].[FlightID] = @FlightID
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Details_SelectByRoomID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Details_SelectByRoomID]
    @FlightID int
As
Select 
    [dbo].[AIR_Flight].[Source_CityID],
    [dbo].[AIR_Flight].[Des_CityID],
    [dbo].[AIR_Flight].[SeatsCount],
    [dbo].[AIR_Flight].[FlightID],
    [dbo].[AIR_Flight].[DepartDate],
    [dbo].[AIR_Flight].[DepartTime],
    [dbo].[AIR_Flight].[ArrivalDate],
    [dbo].[AIR_Flight].[ArrivelTime],
	[dbo].[AIR_Flight].[FlightDetails],
	[dbo].[AIR_Flight].[FlightName]
From 
    [dbo].[AIR_Flight]
    
WHERE 
    [dbo].[AIR_Flight].[FlightID] = @FlightID
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Flight_Count]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create Procedure [dbo].[PR_AIR_Flight_Count]
As
Select COUNT(FlightID)
From [dbo].[AIR_Flight]
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Flight_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_AIR_Flight_DeleteByPK]
	@FlightID int 
AS

Delete 
from [dbo].[AIR_Flight]
Where [dbo].[AIR_Flight].[FlightID] = @FlightID
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Flight_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Flight_Insert]
	@SourceCityID int,
	@DesCityID int,
	@FlightName nvarchar(50),
	@FlightDetails nvarchar(500),
	@FlightPrice decimal,
	@ArrivalTime datetime,
	@DepartTime datetime,
	@DepartDate datetime,
	@ArrivalDate datetime,
	@SeatsCount int
AS

Insert Into [dbo].[AIR_Flight]
(
	Source_CityID,
	Des_CityID,
	FlightName,
	FlightDetails,
	FlightPrice,
	DepartTime,
	ArrivelTime,
	DepartDate,
	ArrivalDate,
	SeatsCount

)
Values(
@SourceCityID,
@DesCityID,
@FlightName,
@FlightDetails,
@FlightPrice,
@DepartTime,
@ArrivalTime,
@DepartDate,
@ArrivalDate,
@SeatsCount

)



GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Flight_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Flight_SelectAll]
	
AS

SELECT 
	[dbo].[AIR_Flight].[FlightID],
	[SourceCity].[CityName] AS [SourceCityName],
	[DestCity].[CityName] AS [DestCityName],
	[dbo].[AIR_Flight].[FlightName],
	[dbo].[AIR_Flight].[FlightDetails],
	[dbo].[AIR_Flight].[FlightPrice],
	[dbo].[AIR_Flight].[ArrivelTime],
	[dbo].[AIR_Flight].[DepartTime],
	[dbo].[AIR_Flight].[ArrivalDate],
	[dbo].[AIR_Flight].[DepartDate]

FROM [dbo].[AIR_Flight]
INNER JOIN [dbo].[LOC_City] AS [SourceCity]
	ON [dbo].[AIR_Flight].[Source_CityID] = [SourceCity].[CityID]
INNER JOIN [dbo].[LOC_City] AS [DestCity]
	ON [dbo].[AIR_Flight].[Des_CityID] = [DestCity].[CityID]





GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Flight_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Flight_SelectByPK]
	@FlightID int
AS

SELECT 
	[dbo].[AIR_Flight].[FlightID],
	[dbo].[AIR_Flight].[Source_CityID],
	[dbo].[AIR_Flight].[Des_CityID],
	[dbo].[AIR_Flight].[FlightName],
	[dbo].[AIR_Flight].[FlightDetails],
	[dbo].[AIR_Flight].[FlightPrice],
	[dbo].[AIR_Flight].[ArrivelTime],
	[dbo].[AIR_Flight].[DepartTime],
	[dbo].[AIR_Flight].[ArrivalDate],
	[dbo].[AIR_Flight].[DepartDate],
	[dbo].[AIR_Flight].[SeatsCount]

FROM [dbo].[AIR_Flight]

Where [dbo].[AIR_Flight].[FlightID]=@FlightID




GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Flight_SelectBySourceDestCityID_Date]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Flight_SelectBySourceDestCityID_Date]
@Source_CityID int,
@Des_CityID int,
@DepartDate date
As
Select 
[dbo].[AIR_Flight].[FlightID],
[dbo].[AIR_Flight].[ArrivalDate],
[dbo].[AIR_Flight].[DepartDate],
[dbo].[AIR_Flight].[Source_CityID],
[dbo].[AIR_Flight].[Des_CityID],
[dbo].[AIR_Flight].[FlightName],
[dbo].[AIR_Flight].[FlightDetails],
[dbo].[AIR_Flight].[FlightPrice],
[dbo].[AIR_Flight].[DepartTime],
[dbo].[AIR_Flight].[ArrivelTime],
[dbo].[AIR_Flight].[SeatsCount]
From [dbo].[AIR_Flight]

WHERE CAST([dbo].[AIR_Flight].[Source_CityID] as Int) = CAST(@Source_CityID as Int) and
CAST([dbo].[AIR_Flight].[Des_CityID] as Int) = CAST(@Des_CityID as Int) and
[dbo].[AIR_Flight].[DepartDate]=@DepartDate
GO
/****** Object:  StoredProcedure [dbo].[PR_AIR_Flight_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_AIR_Flight_UpdateByPK]
	@FlightID int,
	@Source_CityID int,
	@Des_CityID int,
	@FlightName nvarchar(50),
	@FlightDetails nvarchar(500),
	@FlightPrice decimal,
	@DepartTime datetime,
	@ArrivalTime datetime,
	@DepartDate datetime,
	@ArrivalDate datetime,
	@SeatsCount int
	
AS

Update [dbo].[AIR_Flight]
Set [dbo].[AIR_Flight].[Source_CityID] = @Source_CityID,
	[dbo].[AIR_Flight].[Des_CityID] = @Des_CityID,
	[dbo].[AIR_Flight].[FlightName] = @FlightName,
	[dbo].[AIR_Flight].[FlightDetails] = @FlightDetails,
	[dbo].[AIR_Flight].[FlightPrice] = @FlightPrice,
	[dbo].[AIR_Flight].[DepartTime] = @DepartTime,
	[dbo].[AIR_Flight].[ArrivelTime] = @ArrivalTime,
	[dbo].[AIR_Flight].[DepartDate] = @DepartDate,
	[dbo].[AIR_Flight].[ArrivalDate] = @ArrivalDate,
	[dbo].[AIR_Flight].[SeatsCount] = @SeatsCount

	
	
Where [dbo].[AIR_Flight].[FlightID]=@FlightID 

GO
/****** Object:  StoredProcedure [dbo].[PR_CandidateTable_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create Procedure [dbo].[PR_CandidateTable_DeleteByPK]
	@CandidateID int 
AS

Delete 
from [dbo].[CandidateTable]
Where [dbo].[CandidateTable].[CandidateID] = @CandidateID
GO
/****** Object:  StoredProcedure [dbo].[PR_Des_City_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_Des_City_SelectAll]
	
AS

SELECT
[dbo].[LOC_Dest_City].[Des_CityID],
[dbo].[LOC_Dest_City].[Des_CityName]



From [dbo].[LOC_Dest_City]

GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_Count]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create Procedure [dbo].[PR_HOL_Booking_Count]
As
Select COUNT(BookingID)
From [dbo].[HOL_Booking]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_HOL_Booking_DeleteByPK]
	@BookingID int 
AS
Delete 
from [dbo].[HOL_Booking]
Where [dbo].[HOL_Booking].[BookingID] = @BookingID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE Procedure [dbo].[PR_HOL_Booking_Insert]
@CountryID as int,
@StateID as int,
@CityID as int,
@HotelID as int,
@RoomID  as int,
@Count  as int,
@Name as nvarchar(50),
@Email as nvarchar(50),
@MobileNo as nvarchar(50),
@CheckIn as datetime,
@CheckOut as datetime,
@TotalPrice as int,
@UserID as int

AS
UPDATE [dbo].[HOL_Room]
SET [RoomCount] = [RoomCount] - @Count
WHERE [RoomID] = @RoomID

Insert Into [dbo].[HOL_Booking]
(
    CountryID,
    StateID,
    CityID,
    HotelID,
    RoomID, 
    Count,
    Name,
    Email,
    MobileNo,
    CheckIn,
    CheckOut,
    TotalPrice,
    UserID
)

Values
(
    @CountryID,
    @StateID,
    @CityID,
    @HotelID,
    @RoomID,
    
    @Count,
    @Name,
    @Email,
    @MobileNo,
    @CheckIn,
    @CheckOut,
    @TotalPrice,
    @UserID
)
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_HOL_Booking_SelectAll]
	
AS

SELECT
[dbo].[HOL_Booking].[BookingID],
[dbo].[HOL_Booking].[UserID],
[dbo].[HOL_Hotel].[HotelName],
[dbo].[HOL_Room].[RoomCount],
[dbo].[HOL_Room].[RoomType],
[dbo].[HOL_Booking].[Name],
[dbo].[HOL_Booking].[Count],
[dbo].[HOL_Booking].[Email],
[dbo].[HOL_Booking].[MobileNo],
[dbo].[HOL_Booking].[TotalPrice],
[dbo].[HOL_Booking].[CheckIn],
[dbo].[HOL_Booking].[CheckOut]

From [dbo].[HOL_Booking]
inner join [dbo].[HOL_Room]
on [dbo].[HOL_Room].[RoomID]=[dbo].[HOL_Booking].[RoomID]

inner join [dbo].[HOL_Hotel]
on [dbo].[HOL_Hotel].[HotelID]=[dbo].[HOL_Booking].[HotelID]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_SelectAllByUserID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_HOL_Booking_SelectAllByUserID]
	@UserID int
AS

SELECT
[dbo].[HOL_Booking].[BookingID],
[dbo].[HOL_Booking].[UserID],
[dbo].[HOL_Hotel].[HotelName],
[dbo].[HOL_Room].[RoomCount],
[dbo].[HOL_Room].[RoomType],
[dbo].[HOL_Booking].[Name],
[dbo].[HOL_Booking].[Count],
[dbo].[HOL_Booking].[Email],
[dbo].[HOL_Booking].[MobileNo],
[dbo].[HOL_Booking].[TotalPrice],
[dbo].[HOL_Booking].[CheckIn],
[dbo].[HOL_Booking].[CheckOut]

From [dbo].[HOL_Booking]
inner join [dbo].[HOL_Room]
on [dbo].[HOL_Room].[RoomID]=[dbo].[HOL_Booking].[RoomID]

inner join [dbo].[HOL_Hotel]
on [dbo].[HOL_Hotel].[HotelID]=[dbo].[HOL_Booking].[HotelID]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_HOL_Booking_SelectByPK]
	@BookingID int
AS

SELECT
[dbo].[HOL_Booking].[BookingID],
[dbo].[HOL_Booking].[CountryID],
[dbo].[HOL_Booking].[StateID],
[dbo].[HOL_Booking].[HotelID],
[dbo].[HOL_Booking].[CityID],
[dbo].[HOL_Booking].[RoomID],
[dbo].[HOL_Booking].[UserID],
[dbo].[HOL_Booking].[Name],
[dbo].[HOL_Booking].[Count],
[dbo].[HOL_Booking].[Email],
[dbo].[HOL_Booking].[MobileNo],
[dbo].[HOL_Booking].[TotalPrice],
[dbo].[HOL_Booking].[CheckIn],
[dbo].[HOL_Booking].[CheckOut]

From [dbo].[HOL_Booking]
Where [dbo].[HOL_Booking].[BookingID]=@BookingID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_SelectByRoomIDUserID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE Procedure [dbo].[PR_HOL_Booking_SelectByRoomIDUserID]
@RoomID int,
@UserID int
As
Select 
[dbo].[HOL_Booking].[BookingID],
[dbo].[HOL_Hotel].[HotelName],
[dbo].[HOL_Room].[RoomType],
[dbo].[HOL_Booking].[Name],
[dbo].[HOL_Booking].[Count],
[dbo].[HOL_Booking].[Email],
[dbo].[HOL_Booking].[MobileNo],
[dbo].[HOL_Booking].[CheckIn],
[dbo].[HOL_Booking].[CheckOut],
[dbo].[HOL_Booking].[TotalPrice]

From [dbo].[HOL_Booking]


inner join [dbo].[HOL_Room]
on [dbo].[HOL_Room].[RoomID]=[dbo].[HOL_Booking].[RoomID]

inner join [dbo].[HOL_Hotel]
on [dbo].[HOL_Hotel].[HotelID]=[dbo].[HOL_Booking].[HotelID]


WHERE CAST([dbo].[HOL_Booking].[RoomID] as Int) = CAST(@RoomID as Int) and
[dbo].[HOL_Booking].[UserID]=@UserID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_TotalPriceSum]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create PROCEDURE [dbo].[PR_HOL_Booking_TotalPriceSum]
AS
BEGIN
	SELECT SUM([dbo].[HOL_Booking].[TotalPrice]) AS [TotalPriceSum]
	FROM [dbo].[HOL_Booking]
END
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_TotalPriceSumByDate]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[PR_HOL_Booking_TotalPriceSumByDate]
AS
BEGIN
    SELECT CONVERT(date, [dbo].[HOL_Booking].[BookingDate]) AS [BookingDate],
           SUM([dbo].[HOL_Booking].[TotalPrice]) AS [TotalPriceSum]
    FROM [dbo].[HOL_Booking]
    GROUP BY CONVERT(date, [dbo].[HOL_Booking].[BookingDate])
END
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Booking_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_HOL_Booking_UpdateByPK]
	@BookingID int,
	@CountryID as int,
@StateID as int,
@CityID as int,
@HotelID as int,
@RoomID  as int,
@Count  as int,
@Name as nvarchar(50),
@Email as nvarchar(50),
@MobileNo as nvarchar(50),
@CheckIn as datetime,
@CheckOut as datetime,
@TotalPrice as int,
@UserID as int
AS

Update [dbo].[HOL_Booking]
Set
[dbo].[HOL_Booking].[CountryID]=@CountryID,
[dbo].[HOL_Booking].[StateID]=@StateID,
[dbo].[HOL_Booking].[HotelID]=@HotelID,
[dbo].[HOL_Booking].[CityID]=@CityID,
[dbo].[HOL_Booking].[RoomID]=@RoomID,
[dbo].[HOL_Booking].[UserID]=@UserID,
[dbo].[HOL_Booking].[Name]=@Name,
[dbo].[HOL_Booking].[Count]=@Count,
[dbo].[HOL_Booking].[Email]=@Email,
[dbo].[HOL_Booking].[MobileNo]=@MobileNo,
[dbo].[HOL_Booking].[TotalPrice]=@TotalPrice,
[dbo].[HOL_Booking].[CheckIn]=@CheckIn,
[dbo].[HOL_Booking].[CheckOut]=@CheckOut


Where [dbo].[HOL_Booking].[BookingID]=@BookingID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Details_SelectByRoomID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_HOL_Details_SelectByRoomID]
    @RoomID int
As
Select 
    [dbo].[HOL_Room].[CountryID],
    [dbo].[HOL_Room].[StateID],
    [dbo].[HOL_Room].[CityID],
    [dbo].[HOL_Room].[HotelID],
    [dbo].[HOL_Room].[RoomID],
    [dbo].[HOL_Room].[RoomType],
    [dbo].[HOL_Hotel].[HotelName],
    [dbo].[HOL_Room].[RoomPrice]
From 
    [dbo].[HOL_Room]
    inner join [dbo].[HOL_Hotel]
        on [dbo].[HOL_Hotel].[HotelID]=[dbo].[HOL_Room].[HotelID]
WHERE 
    [dbo].[HOL_Room].[RoomID] = @RoomID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Hotel_Count]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create Procedure [dbo].[PR_HOL_Hotel_Count]
As
Select COUNT(HotelID)
From [dbo].[HOL_Hotel]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Hotel_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_HOL_Hotel_DeleteByPK]
	@HotelID int 
AS

Delete 
from [dbo].[HOL_Hotel]
Where [dbo].[HOL_Hotel].[HotelID] = @HotelID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Hotel_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE Procedure [dbo].[PR_HOL_Hotel_Insert]

@CityID int,
@CountryID int,
@StateID int,
@HotelName as nvarchar(50),
@HotelImage as nvarchar(500),
@HotelAddress as nvarchar(50),
@MobileNo as nvarchar(50)



AS

Insert Into [dbo].[HOL_Hotel]
(
	CityID,
	HotelName,
	HotelImage,
	HotelAddress,
	MobileNo,
	StateID,
	CountryID
	
)

Values
(
	@CityID,
	@HotelName,
	@HotelImage,
	@HotelAddress,
	@MobileNo,
	@StateID,
	@CountryID
	
	
)
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Hotel_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_HOL_Hotel_SelectAll]
	
AS

SELECT
[dbo].[HOL_Hotel].[HotelID],
[dbo].[HOL_Hotel].[HotelName],
[dbo].[LOC_City].[CityName],
[dbo].[HOL_Hotel].[HotelImage],
[dbo].[HOL_Hotel].[HotelAddress],
[dbo].[HOL_Hotel].[MobileNo]


From [dbo].[HOL_Hotel]
inner join [dbo].[LOC_City]
on [dbo].[LOC_City].[CityID]=[dbo].[HOL_Hotel].[CityID]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Hotel_SelectByCityID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE Procedure [dbo].[PR_HOL_Hotel_SelectByCityID]
@CityID int
As
Select 
[dbo].[HOL_Hotel].[HotelID],
[dbo].[HOL_Hotel].[HotelName],
[dbo].[HOL_Hotel].[HotelImage],
[dbo].[HOL_Hotel].[HotelAddress],
[dbo].[HOL_Hotel].[MobileNo]

From [dbo].[HOL_Hotel]
WHERE CAST([dbo].[HOL_Hotel].[CityID] as Int) = CAST(@CityID as Int)
Order by [dbo].[HOL_Hotel].[HotelName]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Hotel_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_HOL_Hotel_SelectByPK]
	@HotelID int
AS

SELECT
[dbo].[HOL_Hotel].[HotelID],
[dbo].[HOL_Hotel].[HotelName],
[dbo].[HOL_Hotel].[CityID],
[dbo].[HOL_Hotel].[HotelImage],
[dbo].[HOL_Hotel].[HotelAddress],
[dbo].[HOL_Hotel].[MobileNo],
[dbo].[HOL_Hotel].[CountryID],
[dbo].[HOL_Hotel].[StateID]

From [dbo].[HOL_Hotel]


Where [dbo].[HOL_Hotel].[HotelID]=@HotelID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Hotel_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_HOL_Hotel_UpdateByPK]
	@CityID int,
	@HotelID int,
	@HotelName nvarchar(50),
	@HotelImage nvarchar(500),
	@HotelAddress nvarchar(50),
	@MobileNo nvarchar(50)

	
AS

Update [dbo].[HOL_Hotel]
Set [dbo].[HOL_Hotel].[CityID] = @CityID,
	[dbo].[HOL_Hotel].[HotelImage] = @HotelImage,
	[dbo].[HOL_Hotel].[HotelName] = @HotelName,
	[dbo].[HOL_Hotel].[HotelAddress] = @HotelAddress,
	[dbo].[HOL_Hotel].[MobileNo] = @MobileNo

	
	
Where [dbo].[HOL_Hotel].[HotelID]=@HotelID 

GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Room_Count]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create Procedure [dbo].[PR_HOL_Room_Count]
As
Select COUNT(RoomID)
From [dbo].[HOL_Room]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Room_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_HOL_Room_DeleteByPK]
	@RoomID int 
AS

Delete 
from [dbo].[HOL_Room]
Where [dbo].[HOL_Room].[RoomID] = @RoomID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Room_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE Procedure [dbo].[PR_HOL_Room_Insert]

@HotelID int,
@CountryID int,
@StateID int,
@CityID int,
@RoomCount as int,
@RoomType as nvarchar(50),
@RoomImage as nvarchar(500),
@RoomPrice as int,
@RoomDetails as nvarchar(500)



AS

Insert Into [dbo].[HOL_Room]
(
	HotelID,
	CountryID,
	StateID,
	CityID,
	RoomCount,
	RoomType,
	RoomImage,
	RoomPrice,
	RoomDetails
	
)

Values
(
	@HotelID,
	@CountryID,
	@StateID,
	@CityID,
	@RoomCount,
	@RoomType,
	@RoomImage,
	@RoomPrice,
	@RoomDetails
	
	
)
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Room_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_HOL_Room_SelectAll]
	
AS

SELECT
[dbo].[HOL_Room].[RoomID],
[dbo].[HOL_Room].[RoomCount],
[dbo].[HOL_Hotel].[HotelName],
[dbo].[HOL_Room].[RoomType],
[dbo].[HOL_Room].[RoomImage],
[dbo].[HOL_Room].[RoomPrice],
[dbo].[HOL_Room].[RoomDetails]


From [dbo].[HOL_Room]
inner join [dbo].[HOL_Hotel]
on [dbo].[HOL_Hotel].[HotelID]=[dbo].[HOL_Room].[HotelID]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Room_SelectByHotelID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE Procedure [dbo].[PR_HOL_Room_SelectByHotelID]
@HotelID int
As
Select 
[dbo].[HOL_Room].[RoomID],
[dbo].[HOL_Room].[RoomCount],
[dbo].[HOL_Room].[RoomType],
[dbo].[HOL_Room].[RoomImage],
[dbo].[HOL_Room].[RoomPrice],
[dbo].[HOL_Room].[RoomDetails]

From [dbo].[HOL_Room]
WHERE CAST([dbo].[HOL_Room].[HotelID] as Int) = CAST(@HotelID as Int)
Order by [dbo].[HOL_Room].[RoomType]
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Room_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_HOL_Room_SelectByPK]
	@RoomID int
AS

SELECT
[dbo].[HOL_Room].[RoomID],
[dbo].[HOL_Room].[CountryID],
[dbo].[HOL_Room].[StateID],
[dbo].[HOL_Room].[CityID],
[dbo].[HOL_Room].[RoomCount],
[dbo].[HOL_Room].[HotelID],
[dbo].[HOL_Room].[RoomType],
[dbo].[HOL_Room].[RoomImage],
[dbo].[HOL_Room].[RoomPrice],
[dbo].[HOL_Room].[RoomDetails]


From [dbo].[HOL_Room]


Where [dbo].[HOL_Room].[RoomID]=@RoomID
GO
/****** Object:  StoredProcedure [dbo].[PR_HOL_Room_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_HOL_Room_UpdateByPK]
	@RoomID int,
	@CountryID int,
	@StateID int,
	@CityID int,
	@HotelID int,
	@RoomCount int,
	@RoomImage nvarchar(500),
	@RoomType nvarchar(50),
	@RoomPrice decimal,
	@RoomDetails nvarchar(500)
	
AS

Update [dbo].[HOL_Room]
Set [dbo].[HOL_Room].[HotelID] = @HotelID,

[dbo].[HOL_Room].[CountryID] = @CountryID,
[dbo].[HOL_Room].[StateID] = @StateID,
[dbo].[HOL_Room].[CityID] = @CityID,
	[dbo].[HOL_Room].[RoomImage] = @RoomImage,
	[dbo].[HOL_Room].[RoomCount] = @RoomCount,
	[dbo].[HOL_Room].[RoomType] = @RoomType,
	[dbo].[HOL_Room].[RoomPrice] = @RoomPrice,
	[dbo].[HOL_Room].[RoomDetails] = @RoomDetails

	
	
Where [dbo].[HOL_Room].[RoomID]=@RoomID 

GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_City_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_LOC_City_DeleteByPK]
	@CityID int 
AS

Delete 
from [dbo].[LOC_City]
Where [dbo].[LOC_City].[CityID] = @CityID
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_City_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE Procedure [dbo].[PR_LOC_City_Insert]

@CityName as nvarchar(50),
@StateID int,
@CountryID int


AS

Insert Into [dbo].[LOC_City]
(
	
	CityName,
	StateID,
	CountryID
	
)

Values
(
	
	@CityName,
	@StateID,
	@CountryID
	
	
)
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_City_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create procedure [dbo].[PR_LOC_City_SelectAll]
	
AS

Select
[dbo].[LOC_City].[CityID],
[dbo].[LOC_State].[StateName],
[dbo].[LOC_City].[CityName]

from [dbo].[LOC_City]
INNER JOIN [dbo].[LOC_State]
ON [dbo].[LOC_State].[StateID] = [dbo].[LOC_City].[StateID]

Order by [dbo].[LOC_State].[StateName]
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_City_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE procedure [dbo].[PR_LOC_City_SelectByPK]
	@CityID int
AS

Select
[dbo].[LOC_City].[CityID],
[dbo].[LOC_City].[CountryID],
[dbo].[LOC_City].[StateID],
[dbo].[LOC_City].[CityName]

from [dbo].[LOC_City]

Where [dbo].[LOC_City].CityID=@CityID

GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_City_SelectByStateID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE Procedure [dbo].[PR_LOC_City_SelectByStateID]
@StateID int
As
Select 
[dbo].[LOC_City].[CityID],
[dbo].[LOC_City].[CityName]

From [dbo].[LOC_City]
WHERE CAST([dbo].[LOC_City].[StateID] as Int) = CAST(@StateID as Int)
Order by [dbo].[LOC_City].[CityName]
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_City_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_LOC_City_UpdateByPK]
	@CityID int,
	@CountryID int,
	@StateID int,
	@CityName nvarchar(50)
	
AS

Update [dbo].[LOC_City]
Set [dbo].[LOC_City].[CountryID] = @CountryID,
	[dbo].[LOC_City].[StateID] = @StateID,
	[dbo].[LOC_City].[CityName] = @CityName
	
	
Where [dbo].[LOC_City].[CityID]=@CityID 

GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_Country_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_LOC_Country_DeleteByPK]
	@CountryID int 
AS

Delete 
from [dbo].[LOC_Country]
Where [dbo].[LOC_Country].[CountryID] = @CountryID
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_Country_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


Create Procedure [dbo].[PR_LOC_Country_Insert]

@CountryName as nvarchar(50)


AS

Insert Into [dbo].[LOC_Country]
(
	
	CountryName
	
)

Values
(
	
	@CountryName
	
	
)
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_Country_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE Procedure [dbo].[PR_LOC_Country_SelectAll]
As
Select 
[dbo].[LOC_Country].[CountryID],
[dbo].[LOC_Country].[CountryName]

From [dbo].[LOC_Country]
Order by [dbo].[LOC_Country].[CountryName]
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_Country_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE Procedure [dbo].[PR_LOC_Country_SelectByPK]
@CountryID int
As
Select 
[dbo].[LOC_Country].[CountryID],
[dbo].[LOC_Country].[CountryName]

From [dbo].[LOC_Country]
Where [LOC_Country].[CountryID]=@CountryID
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_Country_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_LOC_Country_UpdateByPK]
	@CountryID int,
	@CountryName nvarchar(50)
	
AS

Update [dbo].[LOC_Country]
Set [dbo].[LOC_Country].[CountryName] = @CountryName
	
Where [dbo].[LOC_Country].[CountryID]=@CountryID 

GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_State_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_LOC_State_DeleteByPK]
	@StateID int 
AS

Delete 
from [dbo].[LOC_State]
Where [dbo].[LOC_State].[StateID] = @StateID
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_State_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE Procedure [dbo].[PR_LOC_State_Insert]

@StateName as nvarchar(50),
@CountryID as int

AS

Insert Into [dbo].[LOC_State]
(
	
	StateName,
	CountryID
)

Values
(
	
	@StateName,
	@CountryID
	
	
)
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_State_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create procedure [dbo].[PR_LOC_State_SelectAll]
	
AS

Select
[dbo].[LOC_State].[StateID],
[dbo].[LOC_Country].[CountryName],
[dbo].[LOC_State].[StateName]

from [dbo].[LOC_State]
INNER JOIN [dbo].[LOC_Country]
ON [dbo].[LOC_Country].[CountryID] = [dbo].[LOC_State].[CountryID]

Order by [dbo].[LOC_Country].[CountryName]
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_State_SelectByCountryID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE Procedure [dbo].[PR_LOC_State_SelectByCountryID]
@CountryID int
As
Select 
[dbo].[LOC_State].[StateID],
[dbo].[LOC_State].[StateName]

From [dbo].[LOC_State]
WHERE CAST([dbo].[LOC_State].[CountryID] as Int) = CAST(@CountryID as Int)
Order by [dbo].[LOC_State].[StateName]
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_State_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE procedure [dbo].[PR_LOC_State_SelectByPK]
	@StateID int
AS

Select
[dbo].[LOC_State].[StateID],
[dbo].[LOC_State].[CountryID],
[dbo].[LOC_State].[StateName]

from [dbo].[LOC_State]


Where [dbo].[LOC_State].StateID=@StateID
GO
/****** Object:  StoredProcedure [dbo].[PR_LOC_State_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_LOC_State_UpdateByPK]
	@StateID int,
	@CountryID int,
	@StateName nvarchar(50)
	
AS

Update [dbo].[LOC_State]
Set [dbo].[LOC_State].[StateName] = @StateName,
	[dbo].[LOC_State].[CountryID]=@CountryID
	
Where [dbo].[LOC_State].[StateID]=@StateID 
GO
/****** Object:  StoredProcedure [dbo].[PR_MST_UserMaster_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


Create Procedure [dbo].[PR_MST_UserMaster_Insert]

@UserName as nvarchar(50),
@FirstName as nvarchar(50),
@LastName as nvarchar(50),
@Password as nvarchar(50),
@Email as nvarchar(50)



AS

Insert Into [dbo].[MST_UserMaster]
(
	
	UserName,
	FirstName,
	LastName,
	Email,
	Password

	
)

Values
(
	
	@UserName,
	@FirstName,
	@LastName,
	@Email,
	@Password
		
)
GO
/****** Object:  StoredProcedure [dbo].[PR_MST_UserMaster_SelectByUserNamePassword]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[PR_MST_UserMaster_SelectByUserNamePassword]

			@UserName			nvarchar(50),
			@Password			nvarchar(50)
AS 

SELECT

		[dbo].[MST_UserMaster].[UserID]
		,[dbo].[MST_UserMaster].[UserName]
		,[dbo].[MST_UserMaster].[Password]
		
FROM	[dbo].[MST_UserMaster]
WHERE	[dbo].[MST_UserMaster].[UserName] = @UserName
AND		[dbo].[MST_UserMaster].[Password] = @Password
GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Booking_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_PKG_Booking_DeleteByPK]
	@BookingID int
	
AS
	Delete 
	From [dbo].[PKG_Booking]
	Where [dbo].[PKG_Booking].[BookingID]=@BookingID

	
	









GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Booking_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Booking_Insert]
	
	@UserID int,
	@PackageID int,
	@Name nvarchar(50),
	@Email nvarchar(50),
	@MobileNo nvarchar(50),
	@PersonCount int,
	@TotalPrice decimal,
	@DepartDate datetime
AS

Insert Into [dbo].[PKG_Booking] 
(
	PackageID,
	UserID,
	Name,
	Email,
	MobileNo,
	PersonCount,
	TotalPrice,
	DepartDate
)

Values
(
	@PackageID,
	@UserID,
	@Name,
	@Email,
	@MobileNo,
	@PersonCount,
	@TotalPrice,
	@DepartDate

)
	
	









GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Booking_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Booking_SelectAll]
	
AS

SELECT 
	[dbo].[PKG_Booking].[BookingID],
	
	[dbo].[PKG_Package].[PackageName],
	[dbo].[PKG_Booking].[Name],
	[dbo].[PKG_Booking].[Email],
	[dbo].[PKG_Booking].[MobileNo],
	[dbo].[PKG_Booking].[PersonCount],
	[dbo].[PKG_Booking].[TotalPrice],
	[dbo].[PKG_Booking].[DepartDate],
	[dbo].[PKG_Booking].[BookingDate]

FROM [dbo].[PKG_Booking]

INNER JOIN [dbo].[PKG_Package]
ON [dbo].[PKG_Package].[PackageID]=[dbo].[PKG_Booking].[PackageID]





GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Booking_SelectAllByUserID]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Booking_SelectAllByUserID]
	@UserID int
AS

SELECT 
	[dbo].[PKG_Booking].[BookingID],
	
	[dbo].[PKG_Package].[PackageName],
	[dbo].[PKG_Booking].[Name],
	[dbo].[PKG_Booking].[Email],
	[dbo].[PKG_Booking].[MobileNo],
	[dbo].[PKG_Booking].[PersonCount],
	[dbo].[PKG_Booking].[TotalPrice],
	[dbo].[PKG_Booking].[DepartDate],
	[dbo].[PKG_Booking].[BookingDate]

FROM [dbo].[PKG_Booking]

INNER JOIN [dbo].[PKG_Package]
ON [dbo].[PKG_Package].[PackageID]=[dbo].[PKG_Booking].[PackageID]

Where [dbo].[PKG_Booking].[UserID]=@UserID



GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Booking_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Booking_SelectByPK]
	@BookingID int
AS

SELECT 
	[dbo].[PKG_Booking].[BookingID],
	[dbo].[PKG_Booking].[PackageID],
	[dbo].[PKG_Booking].[UserID],
	[dbo].[PKG_Booking].[Name],
	[dbo].[PKG_Booking].[Email],
	[dbo].[PKG_Booking].[MobileNo],
	[dbo].[PKG_Booking].[PersonCount],
	[dbo].[PKG_Booking].[TotalPrice],
	[dbo].[PKG_Booking].[DepartDate]

FROM [dbo].[PKG_Booking]

Where [dbo].[PKG_Booking].[BookingID]=@BookingID





GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Booking_TotalPriceSum]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[PR_PKG_Booking_TotalPriceSum]
AS
BEGIN
	SELECT COALESCE(SUM([dbo].[PKG_Booking].[TotalPrice]),0) AS [TotalPriceSum]
	FROM [dbo].[PKG_Booking]
END
GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Booking_TotalPriceSumByDate]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create PROCEDURE [dbo].[PR_PKG_Booking_TotalPriceSumByDate]
AS
BEGIN
    SELECT CONVERT(date, [dbo].[PKG_Booking].[BookingDate]) AS [BookingDate],
           SUM([dbo].[PKG_Booking].[TotalPrice]) AS [TotalPriceSum]
    FROM [dbo].[PKG_Booking]
    GROUP BY CONVERT(date, [dbo].[PKG_Booking].[BookingDate])
END
GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Booking_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Booking_UpdateByPK]
	@BookingID int,
	@PackageID int,
	@Name nvarchar(50),
	@Email nvarchar(50),
	@MobileNo nvarchar(50),
	@PersonCount int,
	@TotalPrice decimal,
	@DepartDate datetime
AS

Update [dbo].[PKG_Booking] 
SET	
	[dbo].[PKG_Booking].[PackageID]=@PackageID,
	[dbo].[PKG_Booking].[Name]=@Name,
	[dbo].[PKG_Booking].[Email]=@Email,
	[dbo].[PKG_Booking].[MobileNo]=@MobileNo,
	[dbo].[PKG_Booking].[PersonCount]=@PersonCount,
	[dbo].[PKG_Booking].[TotalPrice]=@TotalPrice,
	[dbo].[PKG_Booking].[DepartDate]=@DepartDate



Where [dbo].[PKG_Booking].[BookingID]=@BookingID





GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Package_Count]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create Procedure [dbo].[PR_PKG_Package_Count]
As
Select COUNT(PackageID)
From [dbo].[PKG_Package]
GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Package_DeleteByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

Create Procedure [dbo].[PR_PKG_Package_DeleteByPK]
	@PackageID int 
AS

Delete 
from [dbo].[PKG_Package]
Where [dbo].[PKG_Package].[PackageID] = @PackageID
GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Package_Insert]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Package_Insert]
	@PackageName nvarchar(50),
	@PackagePrice decimal,
	@TotalDays int,
	@PackageDetails nvarchar(100),
	@PackageImage nvarchar(500)
AS

Insert into [dbo].[PKG_Package](
	PackageName,
	PackageImage,
	PackagePrice,
	TotalDays,
	PackageDetails

)

Values(
	@PackageName,
	@PackageImage,
	@PackagePrice,
	@TotalDays,
	@PackageDetails
)





GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Package_SelectAll]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Package_SelectAll]
	
AS

SELECT 
	[dbo].[PKG_Package].[PackageID],
	[dbo].[PKG_Package].[PackageName],
	[dbo].[PKG_Package].[PackageDetails],
	[dbo].[PKG_Package].[PackagePrice],
	[dbo].[PKG_Package].[PackageImage],
	[dbo].[PKG_Package].[TotalDays]

FROM [dbo].[PKG_Package]






GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Package_SelectByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Package_SelectByPK]
	@PackageID int
AS

SELECT 
	[dbo].[PKG_Package].[PackageID],
	[dbo].[PKG_Package].[PackageName],
	[dbo].[PKG_Package].[PackageDetails],
	[dbo].[PKG_Package].[PackagePrice],
	[dbo].[PKG_Package].[PackageImage],
	[dbo].[PKG_Package].[TotalDays]

FROM [dbo].[PKG_Package]
Where [dbo].[PKG_Package].[PackageID]=@PackageID






GO
/****** Object:  StoredProcedure [dbo].[PR_PKG_Package_UpdateByPK]    Script Date: 11-11-2025 21:42:15 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE Procedure [dbo].[PR_PKG_Package_UpdateByPK]
	@PackageID int,
	@TotalDays int,
	@PackageName nvarchar(50),
	@PackageImage nvarchar(500),
	@PackageDetails nvarchar(1000),
	@PackagePrice decimal
AS

Update [dbo].[PKG_Package] 
SET
	[dbo].[PKG_Package].[PackageName]=@PackageName,
	[dbo].[PKG_Package].[TotalDays]=@TotalDays,
	[dbo].[PKG_Package].[PackageDetails]=@PackageDetails,
	[dbo].[PKG_Package].[PackagePrice]=@PackagePrice,
	[dbo].[PKG_Package].[PackageImage]=@PackageImage


Where [dbo].[PKG_Package].[PackageID]=@PackageID






GO
