CREATE TABLE "echo-board_doc" (
	"id" varchar(255) PRIMARY KEY NOT NULL,
	"title" varchar(255) NOT NULL,
	"content" text NOT NULL,
	"folderId" varchar(255),
	"created_by" varchar(255) NOT NULL,
	"updated_by" varchar(255),
	"created_at" timestamp with time zone NOT NULL,
	"updated_at" timestamp with time zone NOT NULL
);
--> statement-breakpoint
CREATE TABLE "echo-board_account" (
	"userId" varchar(255) NOT NULL,
	"type" varchar(255) NOT NULL,
	"provider" varchar(255) NOT NULL,
	"providerAccountId" varchar(255) NOT NULL,
	"refresh_token" text,
	"access_token" text,
	"expires_at" integer,
	"token_type" varchar(255),
	"scope" varchar(255),
	"id_token" text,
	"session_state" varchar(255),
	CONSTRAINT "echo-board_account_provider_providerAccountId_pk" PRIMARY KEY("provider","providerAccountId")
);
--> statement-breakpoint
CREATE TABLE "echo-board_folder" (
	"id" varchar(255) PRIMARY KEY NOT NULL,
	"name" varchar(255) NOT NULL,
	"workspaceId" varchar(255) NOT NULL,
	"parentId" varchar(255),
	"createdAt" timestamp with time zone NOT NULL
);
--> statement-breakpoint
CREATE TABLE "echo-board_session" (
	"sessionToken" varchar(255) PRIMARY KEY NOT NULL,
	"userId" varchar(255) NOT NULL,
	"expires" timestamp NOT NULL
);
--> statement-breakpoint
CREATE TABLE "echo-board_user" (
	"id" varchar(255) PRIMARY KEY NOT NULL,
	"name" varchar(255),
	"emailVerified" timestamp,
	"email" varchar(255) NOT NULL,
	"password" varchar(255),
	"image" varchar(255),
	"proivder" varchar(255),
	"createdAt" timestamp with time zone NOT NULL,
	"updatedAt" timestamp with time zone NOT NULL
);
--> statement-breakpoint
CREATE TABLE "echo-board_verificationToken" (
	"identifier" varchar(255) NOT NULL,
	"token" varchar(255) NOT NULL,
	"expires" timestamp NOT NULL,
	CONSTRAINT "echo-board_verificationToken_identifier_token_pk" PRIMARY KEY("identifier","token")
);
--> statement-breakpoint
CREATE TABLE "echo-board_workspace_member" (
	"id" varchar(255) PRIMARY KEY NOT NULL,
	"userId" varchar(255) NOT NULL,
	"workspace_id" varchar(255) NOT NULL,
	"role" varchar(255) NOT NULL,
	"joined_at" timestamp with time zone NOT NULL
);
--> statement-breakpoint
CREATE TABLE "echo-board_workspace" (
	"id" varchar(255) PRIMARY KEY NOT NULL,
	"name" varchar(255) NOT NULL,
	"description" varchar(255),
	"logo" varchar(255),
	"createdAt" timestamp with time zone NOT NULL,
	"updatedAt" timestamp with time zone
);
--> statement-breakpoint
ALTER TABLE "echo-board_doc" ADD CONSTRAINT "echo-board_doc_folderId_echo-board_folder_id_fk" FOREIGN KEY ("folderId") REFERENCES "public"."echo-board_folder"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "echo-board_doc" ADD CONSTRAINT "echo-board_doc_created_by_echo-board_user_id_fk" FOREIGN KEY ("created_by") REFERENCES "public"."echo-board_user"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "echo-board_doc" ADD CONSTRAINT "echo-board_doc_updated_by_echo-board_user_id_fk" FOREIGN KEY ("updated_by") REFERENCES "public"."echo-board_user"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "echo-board_account" ADD CONSTRAINT "echo-board_account_userId_echo-board_user_id_fk" FOREIGN KEY ("userId") REFERENCES "public"."echo-board_user"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "echo-board_folder" ADD CONSTRAINT "echo-board_folder_workspaceId_echo-board_workspace_id_fk" FOREIGN KEY ("workspaceId") REFERENCES "public"."echo-board_workspace"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "echo-board_session" ADD CONSTRAINT "echo-board_session_userId_echo-board_user_id_fk" FOREIGN KEY ("userId") REFERENCES "public"."echo-board_user"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "echo-board_workspace_member" ADD CONSTRAINT "echo-board_workspace_member_userId_echo-board_user_id_fk" FOREIGN KEY ("userId") REFERENCES "public"."echo-board_user"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "echo-board_workspace_member" ADD CONSTRAINT "echo-board_workspace_member_workspace_id_echo-board_workspace_id_fk" FOREIGN KEY ("workspace_id") REFERENCES "public"."echo-board_workspace"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "account_userId_idx" ON "echo-board_account" USING btree ("userId");--> statement-breakpoint
CREATE INDEX "session_userId_idx" ON "echo-board_session" USING btree ("userId");