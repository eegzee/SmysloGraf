import { useState, useEffect, useMemo } from "react";
import { useParams, useLocation } from "wouter";
import { format } from "date-fns";
import { ru } from "date-fns/locale";
import { motion, AnimatePresence } from "framer-motion";
import { toast } from "sonner";
import { useDebounceValue } from "usehooks-ts";
import {
  FileText, Search, Plus, Trash2, ArrowLeft, Sun, Moon,
  PanelLeftClose, PanelLeftOpen, PanelRightClose, PanelRightOpen,
  Save, Eye, Edit3, Loader2, Link2, Tag as TagIcon, Upload,
  File as FileIcon, X, BookOpen, Globe, Lock, Download, User,
} from "lucide-react";

import {
  useGetNotes, useGetNote, useCreateNote, useUpdateNote, useDeleteNote,
  useGetNoteBacklinks, useGetNoteFiles, useUploadFile, useDeleteFile,
  useGetStorage, useGetMe,
  getGetNotesQueryKey, getGetNoteQueryKey, getGetNoteFilesQueryKey,
  getGetStorageQueryKey,
  type Tag,
} from "@/api/client";
import { useQueryClient } from "@tanstack/react-query";
import { useTheme } from "@/hooks/use-theme";

import { CodeMirrorEditor } from "@/components/CodeMirrorEditor";
import { MarkdownPreview } from "@/components/MarkdownPreview";
import { TagManager } from "@/components/TagManager";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { ScrollArea } from "@/components/ui/scroll-area";
import { Skeleton } from "@/components/ui/skeleton";
import { Badge } from "@/components/ui/badge";

export default function EditorPage() {
  const { storageId: storageIdStr } = useParams();
  const storageId = parseInt(storageIdStr || "0", 10);
  const [, setLocation] = useLocation();
  const { theme, toggleTheme } = useTheme();
  const queryClient = useQueryClient();

  const [leftPanelOpen, setLeftPanelOpen] = useState(true);
  const [rightPanelOpen, setRightPanelOpen] = useState(false);
  const [viewMode, setViewMode] = useState<"edit" | "split" | "preview">("split");

  const [activeNoteId, setActiveNoteId] = useState<number | null>(null);
  const [searchQuery, setSearchQuery] = useState("");
  const [debouncedSearch] = useDebounceValue(searchQuery, 300);
  const [selectedTagId, setSelectedTagId] = useState<number | null>(null);

  const [editorContent, setEditorContent] = useState("");
  const [editorTitle, setEditorTitle] = useState("");
  const [hasUnsavedChanges, setHasUnsavedChanges] = useState(false);

  const { data: user } = useGetMe();
  const { data: storage, isLoading: isStorageLoading } = useGetStorage(storageId);
  const { data: notes, isLoading: isNotesLoading } = useGetNotes({ storageId });
  const { data: activeNote, isLoading: isActiveNoteLoading } = useGetNote(activeNoteId || 0, {
    query: { enabled: !!activeNoteId },
  });
  const { data: backlinks } = useGetNoteBacklinks(activeNoteId || 0, {
    query: { enabled: !!activeNoteId },
  });
  const { data: files } = useGetNoteFiles(activeNoteId || 0, {
    query: { enabled: !!activeNoteId },
  });
  const isOwner = !!user && !!storage && user.id === storage.ownerId;
  const isReadOnly = !!storage && !isOwner;

  const createNoteMut = useCreateNote();
  const updateNoteMut = useUpdateNote();
  const deleteNoteMut = useDeleteNote();
  const uploadFileMut = useUploadFile();
  const deleteFileMut = useDeleteFile();

  useEffect(() => {
    if (isReadOnly) {
      setViewMode("preview");
    }
  }, [isReadOnly]);

  useEffect(() => {
    if (activeNote) {
      setEditorTitle(activeNote.title);
      setEditorContent(activeNote.content || "");
      setHasUnsavedChanges(false);
    } else {
      setEditorTitle("");
      setEditorContent("");
    }
  }, [activeNote]);

  const allStorageTags = useMemo(() => {
    if (!notes) return [] as Tag[];
    const tagMap = new Map<number, Tag>();
    notes.forEach((n) => n.tags?.forEach((t) => tagMap.set(t.id, t)));
    return Array.from(tagMap.values()).sort((a, b) => a.name.localeCompare(b.name));
  }, [notes]);

  const filteredNotes = useMemo(() => {
    if (!notes) return [];
    let result = notes;
    if (debouncedSearch) {
      const q = debouncedSearch.toLowerCase();
      result = result.filter(
        (n) => n.title.toLowerCase().includes(q) || (n.content && n.content.toLowerCase().includes(q))
      );
    }
    if (selectedTagId !== null) {
      result = result.filter((n) => n.tags?.some((t) => t.id === selectedTagId));
    }
    return result;
  }, [notes, debouncedSearch, selectedTagId]);

  const allNoteTitles = useMemo(() => notes?.map((n) => n.title) || [], [notes]);

  const handleCreateNote = async () => {
    if (isReadOnly) return;
    try {
      const res = await createNoteMut.mutateAsync({
        data: { title: "Новая заметка", storageId, content: "" },
      });
      queryClient.invalidateQueries({ queryKey: getGetNotesQueryKey({ storageId }) });
      setActiveNoteId(res.id);
      toast.success("Заметка создана");
    } catch {
      toast.error("Не удалось создать заметку");
    }
  };

  const handleSave = async () => {
    if (!activeNoteId || isReadOnly) return;
    try {
      await updateNoteMut.mutateAsync({
        id: activeNoteId,
        data: { title: editorTitle, content: editorContent },
      });
      queryClient.invalidateQueries({ queryKey: getGetNotesQueryKey({ storageId }) });
      queryClient.invalidateQueries({ queryKey: getGetNoteQueryKey(activeNoteId) });
      setHasUnsavedChanges(false);
      toast.success("Сохранено");
    } catch {
      toast.error("Не удалось сохранить");
    }
  };

  const handleToggleNoteVisibility = async () => {
    if (!activeNoteId || !activeNote || isReadOnly) return;
    try {
      await updateNoteMut.mutateAsync({
        id: activeNoteId,
        data: { isPublic: !activeNote.isPublic },
      });
      queryClient.invalidateQueries({ queryKey: getGetNoteQueryKey(activeNoteId) });
      queryClient.invalidateQueries({ queryKey: getGetNotesQueryKey({ storageId }) });
      toast.success(activeNote.isPublic ? "Заметка скрыта" : "Заметка опубликована");
    } catch {
      toast.error("Не удалось изменить видимость заметки");
    }
  };

  const handleDeleteNote = async (id: number, e?: React.MouseEvent) => {
    if (isReadOnly) return;
    if (e) e.stopPropagation();
    if (!confirm("Удалить эту заметку?")) return;
    try {
      await deleteNoteMut.mutateAsync({ id });
      queryClient.invalidateQueries({ queryKey: getGetNotesQueryKey({ storageId }) });
      if (activeNoteId === id) setActiveNoteId(null);
      toast.success("Заметка удалена");
    } catch {
      toast.error("Не удалось удалить заметку");
    }
  };

  useEffect(() => {
    if (isReadOnly) return;
    const handleKeyDown = (e: KeyboardEvent) => {
      if ((e.ctrlKey || e.metaKey) && e.key === "s") { e.preventDefault(); handleSave(); }
      if ((e.ctrlKey || e.metaKey) && e.key === "n") { e.preventDefault(); handleCreateNote(); }
    };
    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [editorTitle, editorContent, activeNoteId, isReadOnly]);

  const handleFileUpload = async (e: React.ChangeEvent<HTMLInputElement>) => {
    if (!e.target.files?.[0] || !activeNoteId || isReadOnly) return;
    const file = e.target.files[0];
    try {
      await uploadFileMut.mutateAsync({ data: { file, noteId: activeNoteId } });
      queryClient.invalidateQueries({ queryKey: getGetNoteFilesQueryKey(activeNoteId) });
      toast.success("Файл загружен");
    } catch {
      toast.error("Не удалось загрузить файл");
    }
    e.target.value = "";
  };

  const handleDownloadFile = (fileId: number, filename: string) => {
    const token = localStorage.getItem("token");
    const a = document.createElement("a");
    a.href = `/api/files/${fileId}`;
    a.download = filename;
    if (token) {
      fetch(`/api/files/${fileId}`, { headers: { Authorization: `Bearer ${token}` } })
        .then((res) => res.blob())
        .then((blob) => {
          const url = URL.createObjectURL(blob);
          a.href = url;
          a.download = filename;
          a.click();
          URL.revokeObjectURL(url);
        })
        .catch(() => toast.error("Не удалось скачать файл"));
    }
  };

  if (isNaN(storageId)) {
    setLocation("/dashboard");
    return null;
  }

  if (isStorageLoading) {
    return (
      <div className="flex h-screen items-center justify-center bg-background">
        <Loader2 className="w-8 h-8 animate-spin text-primary" />
      </div>
    );
  }

  const ownerName = storage
    ? [storage.ownerFirstName, storage.ownerLastName].filter(Boolean).join(" ") || storage.ownerEmail
    : "";

  return (
    <div className="flex h-screen w-full bg-background overflow-hidden flex-col">
      <div className="flex flex-1 overflow-hidden">
        <AnimatePresence initial={false}>
          {leftPanelOpen && (
            <motion.div
              initial={{ width: 0, opacity: 0 }}
              animate={{ width: 280, opacity: 1 }}
              exit={{ width: 0, opacity: 0 }}
              className="h-full border-r border-border bg-sidebar flex flex-col shrink-0 overflow-hidden"
            >
              <div className="p-3 border-b border-border flex items-center gap-2 shrink-0">
                <Button
                  variant="ghost" size="icon"
                  className="w-8 h-8 text-muted-foreground hover:text-foreground shrink-0"
                  onClick={() => setLocation("/dashboard")}
                >
                  <ArrowLeft className="w-4 h-4" />
                </Button>
                <div className="relative flex-1">
                  <Search className="w-3.5 h-3.5 absolute left-2.5 top-2 text-muted-foreground" />
                  <Input
                    placeholder="Поиск по заметкам..."
                    className="pl-8 h-8 text-sm bg-background/50 border-none focus-visible:ring-1"
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                  />
                </div>
                {!isReadOnly && (
                  <Button variant="ghost" size="icon" className="w-8 h-8 shrink-0" onClick={handleCreateNote} title="Новая заметка (Ctrl+N)">
                    <Plus className="w-4 h-4" />
                  </Button>
                )}
              </div>

              {isReadOnly && ownerName && (
                <div className="px-3 py-2 border-b border-border/60 flex items-center gap-2 shrink-0">
                  <div className="w-5 h-5 rounded-full bg-emerald-500/10 flex items-center justify-center text-emerald-600 font-medium shrink-0 text-[10px]">
                    {ownerName[0]?.toUpperCase()}
                  </div>
                  <div className="min-w-0">
                    <p className="text-[10px] font-semibold text-muted-foreground uppercase tracking-wider">Автор</p>
                    <p className="text-xs text-foreground truncate">{ownerName}</p>
                  </div>
                  <Badge variant="outline" className="ml-auto text-[10px] gap-1 text-muted-foreground shrink-0">
                    <Eye className="w-2.5 h-2.5" /> Чтение
                  </Badge>
                </div>
              )}

              {allStorageTags.length > 0 && (
                <div className="px-3 py-2 border-b border-border/60 shrink-0">
                  <p className="text-[10px] font-semibold text-muted-foreground uppercase tracking-wider mb-1.5 flex items-center gap-1">
                    <TagIcon className="w-3 h-3" /> Фильтр по тегу
                  </p>
                  <div className="flex flex-wrap gap-1 max-h-20 overflow-y-auto">
                    {allStorageTags.map((tag) => (
                      <button
                        key={tag.id}
                        onClick={() => setSelectedTagId(selectedTagId === tag.id ? null : tag.id)}
                        className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full text-[11px] font-medium text-white transition-all shrink-0"
                        style={{
                          backgroundColor: tag.color,
                          opacity: selectedTagId !== null && selectedTagId !== tag.id ? 0.35 : 1,
                          outline: selectedTagId === tag.id ? `2px solid ${tag.color}` : "none",
                          outlineOffset: "1px",
                        }}
                      >
                        {tag.name}
                        {selectedTagId === tag.id && <X className="w-2.5 h-2.5" />}
                      </button>
                    ))}
                  </div>
                </div>
              )}

              <ScrollArea className="flex-1">
                <div className="p-2 space-y-0.5">
                  {isNotesLoading ? (
                    [1, 2, 3, 4].map((i) => <Skeleton key={i} className="h-9 w-full" />)
                  ) : filteredNotes?.length === 0 ? (
                    <p className="text-center text-xs text-muted-foreground p-4">
                      {searchQuery || selectedTagId ? "Ничего не найдено" : "Нет заметок"}
                    </p>
                  ) : (
                    filteredNotes?.map((note) => (
                      <div
                        key={note.id}
                        onClick={() => setActiveNoteId(note.id)}
                        className={`group flex items-center justify-between p-2 rounded-md cursor-pointer transition-colors ${
                          activeNoteId === note.id
                            ? "bg-primary/10 text-primary font-medium"
                            : "hover:bg-accent/10 text-foreground"
                        }`}
                      >
                        <div className="flex items-center gap-2 overflow-hidden min-w-0">
                          <div className="relative shrink-0">
                            <FileText className={`w-3.5 h-3.5 ${activeNoteId === note.id ? "text-primary" : "text-muted-foreground"}`} />
                            {!isReadOnly && !note.isPublic && (
                              <Lock className="w-2 h-2 absolute -bottom-0.5 -right-0.5 text-muted-foreground" />
                            )}
                          </div>
                          <div className="min-w-0">
                            <span className="truncate text-sm block">{note.title || "Без названия"}</span>
                            {note.tags && note.tags.length > 0 && (
                              <div className="flex gap-1 mt-0.5 flex-wrap">
                                {note.tags.slice(0, 3).map((t) => (
                                  <span
                                    key={t.id}
                                    className="text-[9px] px-1 py-0 rounded-full text-white leading-4"
                                    style={{ backgroundColor: t.color }}
                                  >
                                    {t.name}
                                  </span>
                                ))}
                              </div>
                            )}
                          </div>
                        </div>
                        {!isReadOnly && (
                          <Button
                            variant="ghost" size="icon"
                            className="w-5 h-5 opacity-0 group-hover:opacity-100 hover:text-destructive shrink-0 ml-1"
                            onClick={(e) => handleDeleteNote(note.id, e)}
                          >
                            <Trash2 className="w-3 h-3" />
                          </Button>
                        )}
                      </div>
                    ))
                  )}
                </div>
              </ScrollArea>
            </motion.div>
          )}
        </AnimatePresence>

        <div className="flex-1 flex flex-col min-w-0 bg-background">
          <div className="h-12 border-b border-border flex items-center justify-between px-3 shrink-0 bg-background/80 backdrop-blur-sm z-10 gap-2">
            <div className="flex items-center gap-2 min-w-0">
              <Button variant="ghost" size="icon" className="w-8 h-8 text-muted-foreground shrink-0" onClick={() => setLeftPanelOpen(!leftPanelOpen)}>
                {leftPanelOpen ? <PanelLeftClose className="w-4 h-4" /> : <PanelLeftOpen className="w-4 h-4" />}
              </Button>
              {activeNoteId && !isReadOnly && (
                <Input
                  value={editorTitle}
                  onChange={(e) => { setEditorTitle(e.target.value); setHasUnsavedChanges(true); }}
                  placeholder="Название заметки"
                  spellCheck
                  className="font-semibold text-sm border-transparent hover:border-border focus-visible:ring-1 focus-visible:ring-primary bg-transparent h-8 max-w-xs"
                />
              )}
              {activeNoteId && isReadOnly && (
                <span className="font-semibold text-sm text-foreground truncate max-w-xs">{editorTitle}</span>
              )}
            </div>

            <div className="flex items-center gap-1 shrink-0">
              {activeNoteId && (
                <>
                  {!isReadOnly ? (
                    <div className="bg-muted p-0.5 rounded-lg flex items-center">
                      {(["edit", "split", "preview"] as const).map((m) => (
                        <Button
                          key={m}
                          variant={viewMode === m ? "secondary" : "ghost"}
                          size="sm"
                          className="h-7 text-xs px-2"
                          onClick={() => setViewMode(m)}
                        >
                          {m === "edit" ? <><Edit3 className="w-3 h-3 mr-1" />Редактор</> : m === "split" ? "Разделить" : <><Eye className="w-3 h-3 mr-1" />Просмотр</>}
                        </Button>
                      ))}
                    </div>
                  ) : (
                    <Badge variant="outline" className="text-xs gap-1 text-muted-foreground">
                      <Eye className="w-3 h-3" /> Просмотр
                    </Badge>
                  )}

                  {!isReadOnly && (
                    <Button
                      size="sm"
                      onClick={handleSave}
                      disabled={!hasUnsavedChanges || updateNoteMut.isPending}
                      className={`h-8 text-xs ${hasUnsavedChanges ? "bg-emerald-600 hover:bg-emerald-700 text-white" : "bg-muted text-muted-foreground"}`}
                      title="Ctrl+S"
                    >
                      {updateNoteMut.isPending ? <Loader2 className="w-3.5 h-3.5 animate-spin mr-1" /> : <Save className="w-3.5 h-3.5 mr-1" />}
                      Сохранить
                    </Button>
                  )}
                </>
              )}

              <Button variant="ghost" size="icon" className="w-8 h-8 text-muted-foreground" onClick={toggleTheme}>
                {theme === "dark" ? <Sun className="w-4 h-4" /> : <Moon className="w-4 h-4" />}
              </Button>
              <Button variant="ghost" size="icon" className="w-8 h-8 text-muted-foreground" onClick={() => setRightPanelOpen(!rightPanelOpen)}>
                {rightPanelOpen ? <PanelRightClose className="w-4 h-4" /> : <PanelRightOpen className="w-4 h-4" />}
              </Button>
            </div>
          </div>

          <div className="flex-1 flex overflow-hidden relative">
            {!activeNoteId ? (
              <div className="absolute inset-0 flex flex-col items-center justify-center text-muted-foreground">
                <BookOpen className="w-16 h-16 mb-4 opacity-10" />
                <p className="text-sm">Выберите заметку{isReadOnly ? "" : " или создайте новую"}</p>
                {!isReadOnly && (
                  <Button variant="outline" size="sm" className="mt-4" onClick={handleCreateNote}>
                    <Plus className="w-4 h-4 mr-2" /> Создать заметку
                  </Button>
                )}
              </div>
            ) : isActiveNoteLoading ? (
              <div className="absolute inset-0 flex items-center justify-center">
                <Loader2 className="w-8 h-8 animate-spin text-primary" />
              </div>
            ) : (
              <>
                {isReadOnly && (
                  <div className="w-full h-full bg-card/30">
                    <MarkdownPreview content={editorContent} />
                  </div>
                )}

                {!isReadOnly && (
                  <>
                    {(viewMode === "edit" || viewMode === "split") && (
                      <div className={`h-full ${viewMode === "split" ? "w-1/2 border-r border-border" : "w-full"}`}>
                        <CodeMirrorEditor
                          initialValue={activeNote?.content || ""}
                          onChange={(val) => { setEditorContent(val); setHasUnsavedChanges(true); }}
                          onSave={handleSave}
                          existingNotes={allNoteTitles}
                        />
                      </div>
                    )}
                    {(viewMode === "preview" || viewMode === "split") && (
                      <div className={`h-full ${viewMode === "split" ? "w-1/2" : "w-full"} bg-card/30`}>
                        <MarkdownPreview content={editorContent} />
                      </div>
                    )}
                  </>
                )}
              </>
            )}
          </div>
        </div>

        <AnimatePresence initial={false}>
          {rightPanelOpen && activeNoteId && (
            <motion.div
              initial={{ width: 0, opacity: 0 }}
              animate={{ width: 288, opacity: 1 }}
              exit={{ width: 0, opacity: 0 }}
              className="h-full border-l border-border bg-sidebar flex flex-col shrink-0 overflow-hidden"
            >
              <ScrollArea className="flex-1 p-4">
                <div className="mb-6">
                  <h3 className="text-xs font-semibold text-muted-foreground uppercase tracking-wider mb-3">
                    Свойства
                  </h3>
                  <div className="text-xs space-y-2">
                    <div className="flex justify-between items-center">
                      <span className="text-muted-foreground">Создана</span>
                      <span>{activeNote?.createdAt ? format(new Date(activeNote.createdAt), "d MMM yyyy", { locale: ru }) : "—"}</span>
                    </div>
                    <div className="flex justify-between items-center">
                      <span className="text-muted-foreground">Изменена</span>
                      <span>{activeNote?.updatedAt ? format(new Date(activeNote.updatedAt), "d MMM yyyy", { locale: ru }) : "—"}</span>
                    </div>
                    <div className="flex justify-between items-center">
                      <span className="text-muted-foreground">Слов</span>
                      <span>{editorContent.trim() ? editorContent.trim().split(/\s+/).length : 0}</span>
                    </div>
                    <div className="flex justify-between items-center">
                      <span className="text-muted-foreground">Хранилище</span>
                      <Badge variant="outline" className={`text-[10px] gap-1 ${storage?.isPublic ? "text-primary border-primary/30" : "text-muted-foreground"}`}>
                        {storage?.isPublic ? <><Globe className="w-2.5 h-2.5" />Публичное</> : <><Lock className="w-2.5 h-2.5" />Приватное</>}
                      </Badge>
                    </div>
                    <div className="flex justify-between items-center pt-1">
                      <span className="text-muted-foreground">Заметка</span>
                      {isReadOnly ? (
                        <Badge variant="outline" className={`text-[10px] gap-1 ${activeNote?.isPublic ? "text-emerald-600 border-emerald-500/30" : "text-muted-foreground"}`}>
                          {activeNote?.isPublic ? <><Globe className="w-2.5 h-2.5" />Публичная</> : <><Lock className="w-2.5 h-2.5" />Приватная</>}
                        </Badge>
                      ) : (
                        <button
                          onClick={handleToggleNoteVisibility}
                          disabled={updateNoteMut.isPending}
                          className={`flex items-center gap-1.5 px-2 py-1 rounded-md text-[10px] font-medium transition-colors border ${
                            activeNote?.isPublic
                              ? "border-emerald-500/30 text-emerald-600 bg-emerald-500/5 hover:bg-emerald-500/10"
                              : "border-border text-muted-foreground hover:bg-accent/30"
                          }`}
                          title={activeNote?.isPublic ? "Сделать приватной" : "Сделать публичной"}
                        >
                          {activeNote?.isPublic ? <Globe className="w-3 h-3" /> : <Lock className="w-3 h-3" />}
                          {activeNote?.isPublic ? "Публичная" : "Приватная"}
                        </button>
                      )}
                    </div>
                  </div>
                </div>

                <div className="mb-6">
                  <h3 className="text-xs font-semibold text-muted-foreground uppercase tracking-wider mb-3 flex items-center gap-1">
                    <TagIcon className="w-3 h-3" /> Теги
                  </h3>
                  {isReadOnly ? (
                    <div className="flex flex-wrap gap-1.5">
                      {activeNote?.tags && activeNote.tags.length > 0 ? (
                        activeNote.tags.map((tag) => (
                          <Badge
                            key={tag.id}
                            className="text-xs text-white border-0"
                            style={{ backgroundColor: tag.color }}
                          >
                            {tag.name}
                          </Badge>
                        ))
                      ) : (
                        <p className="text-xs text-muted-foreground italic">Нет тегов</p>
                      )}
                    </div>
                  ) : (
                    <TagManager noteId={activeNoteId} noteTags={activeNote?.tags || []} />
                  )}
                </div>

                <div className="mb-6">
                  <h3 className="text-xs font-semibold text-muted-foreground uppercase tracking-wider mb-3 flex items-center gap-1">
                    <Link2 className="w-3 h-3" /> Обратные ссылки
                  </h3>
                  {!backlinks || backlinks.length === 0 ? (
                    <p className="text-xs text-muted-foreground italic">Нет ссылок на эту заметку.</p>
                  ) : (
                    <div className="space-y-0.5">
                      {backlinks.map((link) => (
                        <button
                          key={link.id}
                          className="w-full text-left text-xs p-2 rounded hover:bg-accent/10 text-primary truncate block"
                          onClick={() => setActiveNoteId(link.id)}
                        >
                          {link.title}
                        </button>
                      ))}
                    </div>
                  )}
                </div>

                <div>
                  <h3 className="text-xs font-semibold text-muted-foreground uppercase tracking-wider mb-3 flex items-center gap-1">
                    <FileIcon className="w-3 h-3" /> Вложения
                  </h3>
                  <div className="space-y-1.5 mb-3">
                    {files?.map((file) => (
                      <div key={file.id} className="flex items-center justify-between p-2 bg-card rounded-lg border border-border text-xs gap-1">
                        <span className="truncate min-w-0 flex-1" title={file.filename}>{file.filename}</span>
                        <div className="flex items-center gap-0.5 shrink-0">
                          <Button
                            variant="ghost" size="icon"
                            className="w-5 h-5 text-muted-foreground hover:text-primary"
                            title="Скачать"
                            onClick={() => handleDownloadFile(file.id, file.filename)}
                          >
                            <Download className="w-3 h-3" />
                          </Button>
                          {!isReadOnly && (
                            <Button
                              variant="ghost" size="icon"
                              className="w-5 h-5 text-destructive hover:bg-destructive/10"
                              onClick={() => {
                                deleteFileMut.mutate({ id: file.id }, {
                                  onSuccess: () => {
                                    queryClient.invalidateQueries({ queryKey: getGetNoteFilesQueryKey(activeNoteId!) });
                                  },
                                });
                              }}
                            >
                              <X className="w-3 h-3" />
                            </Button>
                          )}
                        </div>
                      </div>
                    ))}
                  </div>
                  {!isReadOnly && (
                    <div className="relative">
                      <input
                        type="file"
                        className="absolute inset-0 w-full h-full opacity-0 cursor-pointer z-10"
                        onChange={handleFileUpload}
                      />
                      <Button variant="outline" className="w-full border-dashed text-xs h-8" disabled={uploadFileMut.isPending}>
                        {uploadFileMut.isPending ? <Loader2 className="w-3.5 h-3.5 animate-spin mr-1.5" /> : <Upload className="w-3.5 h-3.5 mr-1.5" />}
                        Загрузить файл
                      </Button>
                    </div>
                  )}
                  {isReadOnly && (!files || files.length === 0) && (
                    <p className="text-xs text-muted-foreground italic">Нет вложений</p>
                  )}
                </div>
              </ScrollArea>
            </motion.div>
          )}
        </AnimatePresence>
      </div>
    </div>
  );
}
