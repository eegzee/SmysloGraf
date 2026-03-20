import { pgTable, serial, varchar, integer, text, timestamp, boolean, primaryKey, unique } from "drizzle-orm/pg-core";

export const usersTable = pgTable("User", {
  id: serial("id").primaryKey(),
  email: varchar("email", { length: 255 }).unique().notNull(),
  passwordHash: varchar("password_hash", { length: 255 }).notNull(),
  firstName: varchar("first_name", { length: 100 }),
  lastName: varchar("last_name", { length: 100 }),
  createdAt: timestamp("created_at").defaultNow().notNull(),
  updatedAt: timestamp("updated_at").defaultNow().notNull(),
});

export const storagesTable = pgTable("Storage", {
  id: serial("id").primaryKey(),
  name: varchar("name", { length: 255 }).notNull(),
  path: text("path"),
  isPublic: boolean("is_public").default(false).notNull(),
  ownerId: integer("owner_id").notNull().references(() => usersTable.id, { onDelete: "cascade" }),
  createdAt: timestamp("created_at").defaultNow().notNull(),
  updatedAt: timestamp("updated_at").defaultNow().notNull(),
});

export const notesTable = pgTable("Note", {
  id: serial("id").primaryKey(),
  title: varchar("title", { length: 500 }).notNull(),
  content: text("content"),
  isPublic: boolean("is_public").default(true).notNull(),
  storageId: integer("storage_id").notNull().references(() => storagesTable.id, { onDelete: "cascade" }),
  authorId: integer("author_id").notNull().references(() => usersTable.id, { onDelete: "cascade" }),
  createdAt: timestamp("created_at").defaultNow().notNull(),
  updatedAt: timestamp("updated_at").defaultNow().notNull(),
});

export const tagsTable = pgTable("Tag", {
  id: serial("id").primaryKey(),
  name: varchar("name", { length: 100 }).unique().notNull(),
  color: varchar("color", { length: 7 }).default("#6366f1").notNull(),
  createdAt: timestamp("created_at").defaultNow().notNull(),
});

export const noteTagsTable = pgTable("NoteTag", {
  noteId: integer("note_id").notNull().references(() => notesTable.id, { onDelete: "cascade" }),
  tagId: integer("tag_id").notNull().references(() => tagsTable.id, { onDelete: "cascade" }),
  createdAt: timestamp("created_at").defaultNow().notNull(),
}, (table) => [primaryKey({ columns: [table.noteId, table.tagId] })]);

export const storageTagsTable = pgTable("StorageTag", {
  storageId: integer("storage_id").notNull().references(() => storagesTable.id, { onDelete: "cascade" }),
  tagId: integer("tag_id").notNull().references(() => tagsTable.id, { onDelete: "cascade" }),
  createdAt: timestamp("created_at").defaultNow().notNull(),
}, (table) => [primaryKey({ columns: [table.storageId, table.tagId] })]);

export const savedStoragesTable = pgTable("SavedStorage", {
  userId: integer("user_id").notNull().references(() => usersTable.id, { onDelete: "cascade" }),
  storageId: integer("storage_id").notNull().references(() => storagesTable.id, { onDelete: "cascade" }),
  savedAt: timestamp("saved_at").defaultNow().notNull(),
}, (table) => [primaryKey({ columns: [table.userId, table.storageId] })]);

export const linksTable = pgTable("Link", {
  id: serial("id").primaryKey(),
  sourceNoteId: integer("source_note_id").notNull().references(() => notesTable.id, { onDelete: "cascade" }),
  targetNoteId: integer("target_note_id").notNull().references(() => notesTable.id, { onDelete: "cascade" }),
  createdAt: timestamp("created_at").defaultNow().notNull(),
}, (table) => [unique().on(table.sourceNoteId, table.targetNoteId)]);

export const filesTable = pgTable("File", {
  id: serial("id").primaryKey(),
  filename: varchar("filename", { length: 255 }).notNull(),
  filepath: text("filepath").notNull(),
  mimetype: varchar("mimetype", { length: 100 }),
  sizeBytes: integer("size_bytes"),
  noteId: integer("note_id").notNull().references(() => notesTable.id, { onDelete: "cascade" }),
  uploadedAt: timestamp("uploaded_at").defaultNow().notNull(),
});