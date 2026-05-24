USE [TaskManagementDb]
GO
/****** Object:  Table [dbo].[__EFMigrationsHistory]    Script Date: 5/24/2026 10:32:00 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[__EFMigrationsHistory](
	[MigrationId] [nvarchar](150) NOT NULL,
	[ProductVersion] [nvarchar](32) NOT NULL,
 CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY CLUSTERED 
(
	[MigrationId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Tasks]    Script Date: 5/24/2026 10:32:00 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tasks](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Title] [nvarchar](200) NOT NULL,
	[Description] [nvarchar](1000) NULL,
	[IsCompleted] [bit] NOT NULL,
	[Priority] [int] NOT NULL,
	[DueDate] [datetime2](7) NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
	[UpdatedAt] [datetime2](7) NOT NULL,
	[UserId] [int] NOT NULL,
 CONSTRAINT [PK_Tasks] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Users]    Script Date: 5/24/2026 10:32:00 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Users](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Username] [nvarchar](50) NOT NULL,
	[PasswordHash] [nvarchar](max) NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
 CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
INSERT [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20260517020840_InitialCreate', N'10.0.8')
GO
SET IDENTITY_INSERT [dbo].[Tasks] ON 
GO
INSERT [dbo].[Tasks] ([Id], [Title], [Description], [IsCompleted], [Priority], [DueDate], [CreatedAt], [UpdatedAt], [UserId]) VALUES (3, N'Submit timesheet', N'For the previous two weeks', 0, 1, CAST(N'2026-05-20T18:30:00.0000000' AS DateTime2), CAST(N'2026-05-17T14:22:09.4722047' AS DateTime2), CAST(N'2026-05-17T14:22:09.4722048' AS DateTime2), 1)
GO
INSERT [dbo].[Tasks] ([Id], [Title], [Description], [IsCompleted], [Priority], [DueDate], [CreatedAt], [UpdatedAt], [UserId]) VALUES (4, N'Write unit tests for AuthService', N'Cover login, logout, and credential validation', 0, 1, CAST(N'2026-05-21T13:00:00.0000000' AS DateTime2), CAST(N'2026-05-17T14:23:18.2468171' AS DateTime2), CAST(N'2026-05-17T14:33:46.9315837' AS DateTime2), 1)
GO
INSERT [dbo].[Tasks] ([Id], [Title], [Description], [IsCompleted], [Priority], [DueDate], [CreatedAt], [UpdatedAt], [UserId]) VALUES (5, N'Prepare client demo slides', N'15-min walkthrough of new dashboard features', 1, 2, CAST(N'2026-05-18T18:30:00.0000000' AS DateTime2), CAST(N'2026-05-17T14:26:17.4332185' AS DateTime2), CAST(N'2026-05-17T14:50:14.0282224' AS DateTime2), 1)
GO
INSERT [dbo].[Tasks] ([Id], [Title], [Description], [IsCompleted], [Priority], [DueDate], [CreatedAt], [UpdatedAt], [UserId]) VALUES (6, N'Read Domain-Driven Design', N'Bounded contexts and aggregates', 0, 0, CAST(N'2026-05-19T18:30:00.0000000' AS DateTime2), CAST(N'2026-05-17T14:33:17.1967487' AS DateTime2), CAST(N'2026-05-17T14:33:17.1967487' AS DateTime2), 1)
GO
SET IDENTITY_INSERT [dbo].[Tasks] OFF
GO
SET IDENTITY_INSERT [dbo].[Users] ON 
GO
INSERT [dbo].[Users] ([Id], [Username], [PasswordHash], [CreatedAt]) VALUES (1, N'admin', N'$2a$11$kMEsSatxKpPNwEq/FfhLPOtc2BBcYmwFDlfJwxTnGXiHwEC1qVXGq', CAST(N'2026-05-17T02:13:48.2831046' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[Users] OFF
GO
ALTER TABLE [dbo].[Tasks]  WITH CHECK ADD  CONSTRAINT [FK_Tasks_Users_UserId] FOREIGN KEY([UserId])
REFERENCES [dbo].[Users] ([Id])
ON DELETE CASCADE
GO
ALTER TABLE [dbo].[Tasks] CHECK CONSTRAINT [FK_Tasks_Users_UserId]
GO
