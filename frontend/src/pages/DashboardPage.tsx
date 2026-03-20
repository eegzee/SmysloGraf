import { useState } from "react";
import { useLocation, Link } from "wouter";
import { format } from "date-fns";
import { ru } from "date-fns/locale";
import {
  BookOpen, Plus, Database, LogOut, Loader2, Moon, Sun, Trash2,
  Globe, Lock, Search, Users, ExternalLink, ChevronRight, Tag as TagIcon,
  Bookmark, BookmarkCheck,
} from "lucide-react";
import { motion } from "framer-motion";
import { toast } from "sonner";
import { useForm } from "react-hook-form";
import { z } from "zod";
import { zodResolver } from "@hookform/resolvers/zod";
import { useDebounceValue } from "usehooks-ts";

import {
  useGetStorages,
  useCreateStorage,
  useDeleteStorage,
  useUpdateStorage,
  useGetPublicStorages,
  useGetSavedStorages,
  useGetSavedStorageIds,
  useSaveStorage,
  useUnsaveStorage,
  useGetMe,
  getGetStoragesQueryKey,
  getGetPublicStoragesQueryKey,
  getGetSavedStoragesQueryKey,
  getGetSavedStorageIdsQueryKey,
  type Storage,
  type PublicStorage,
  type Tag,
} from "@/api/client";
import { useQueryClient } from "@tanstack/react-query";
import { removeToken } from "@/lib/auth";
import { useTheme } from "@/hooks/use-theme";
import { StorageTagManager } from "@/components/StorageTagManager";

import { Button } from "@/components/ui/button";
import { Card, CardContent, CardFooter, CardHeader, CardTitle } from "@/components/ui/card";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
  DialogFooter,
  DialogTrigger,
} from "@/components/ui/dialog";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu";
import { Skeleton } from "@/components/ui/skeleton";
import { Badge } from "@/components/ui/badge";

const storageSchema = z.object({
  name: z.string().min(1, "Название обязательно").max(50),
  isPublic: z.boolean().default(false),
});

type StorageForm = z.infer<typeof storageSchema>;

type Tab = "my" | "public" | "saved";

function pluralizeNotes(count: number): string {
  const n = Math.abs(count) % 100;
  const n1 = n % 10;
  if (n >= 11 && n <= 19) return "заметок";
  if (n1 === 1) return "заметка";
  if (n1 >= 2 && n1 <= 4) return "заметки";
  return "заметок";
}

function PublicStorageCard({
  storage,
  idx,
  isSaved,
  isOwn,
  onToggleSave,
  isSaving,
}: {
  storage: PublicStorage;
  idx: number;
  isSaved: boolean;
  isOwn: boolean;
  onToggleSave: (e: React.MouseEvent) => void;
  isSaving: boolean;
}) {
  const ownerName =
    [storage.ownerFirstName, storage.ownerLastName].filter(Boolean).join(" ") ||
    storage.ownerEmail;

  return (
    <motion.div
      key={storage.id}
      initial={{ opacity: 0, y: 16 }}
      animate={{ opacity: 1, y: 0 }}
      transition={{ delay: idx * 0.05 }}
    >
      <Link href={`/editor/${storage.id}`} className="block h-full group">
        <Card className="h-full border-border/50 bg-card hover:bg-accent/5 transition-all duration-200 hover:shadow-lg hover:border-primary/30 relative">
          <div
            className={`absolute top-0 left-0 w-full h-0.5 bg-gradient-to-r from-emerald-500 to-teal-400 rounded-t-xl transition-opacity ${isSaved ? "opacity-100" : "opacity-0 group-hover:opacity-100"}`}
          />
          <CardHeader className="pb-2">
            <CardTitle className="flex items-center justify-between text-base">
              <span className="flex items-center gap-2 truncate">
                <Globe className="w-4 h-4 text-emerald-500 shrink-0" />
                <span className="truncate">{storage.name}</span>
              </span>
              <div className="flex items-center gap-1 shrink-0">
                {!isOwn && (
                  <Button
                    variant="ghost"
                    size="icon"
                    className={`w-7 h-7 transition-opacity ${isSaved ? "opacity-100" : "opacity-0 group-hover:opacity-100"} ${isSaved ? "text-emerald-500 hover:text-destructive" : "text-muted-foreground hover:text-emerald-500"}`}
                    onClick={onToggleSave}
                    disabled={isSaving}
                    title={isSaved ? "Убрать из библиотеки" : "Добавить в библиотеку"}
                  >
                    {isSaving ? (
                      <Loader2 className="w-3.5 h-3.5 animate-spin" />
                    ) : isSaved ? (
                      <BookmarkCheck className="w-3.5 h-3.5" />
                    ) : (
                      <Bookmark className="w-3.5 h-3.5" />
                    )}
                  </Button>
                )}
                <ExternalLink className="w-4 h-4 text-muted-foreground opacity-0 group-hover:opacity-100 shrink-0" />
              </div>
            </CardTitle>
          </CardHeader>
          <CardContent className="pb-2">
            <p className="text-3xl font-light text-foreground">{storage.noteCount}</p>
            <p className="text-xs text-muted-foreground mt-0.5">{pluralizeNotes(storage.noteCount)}</p>
            <div className="mt-3 h-[52px] overflow-y-auto">
              {storage.tags && storage.tags.length > 0 ? (
                <div className="flex flex-wrap gap-1">
                  {storage.tags.map((tag: Tag) => (
                    <span
                      key={tag.id}
                      className="inline-flex items-center gap-1 px-1.5 py-0.5 rounded-full text-[10px] font-medium text-white shrink-0"
                      style={{ backgroundColor: tag.color }}
                    >
                      <TagIcon className="w-2.5 h-2.5" />
                      {tag.name}
                    </span>
                  ))}
                </div>
              ) : (
                <p className="text-xs text-muted-foreground/50 italic">Нет тегов</p>
              )}
            </div>
          </CardContent>
          <CardFooter className="pt-2 flex items-center justify-between">
            <div className="flex items-center gap-1.5 text-xs text-muted-foreground min-w-0">
              <div className="w-5 h-5 rounded-full bg-primary/10 flex items-center justify-center text-primary font-medium shrink-0 text-[10px]">
                {ownerName[0]?.toUpperCase()}
              </div>
              <span className="truncate">{ownerName}</span>
            </div>
            <ChevronRight className="w-4 h-4 text-muted-foreground opacity-0 group-hover:opacity-100 shrink-0" />
          </CardFooter>
        </Card>
      </Link>
    </motion.div>
  );
}

export default function DashboardPage() {
  const [, setLocation] = useLocation();
  const { theme, toggleTheme } = useTheme();
  const queryClient = useQueryClient();
  const [isCreateOpen, setIsCreateOpen] = useState(false);
  const [activeTab, setActiveTab] = useState<Tab>("my");
  const [searchQuery, setSearchQuery] = useState("");
  const [savingIds, setSavingIds] = useState<Set<number>>(new Set());
  const [debouncedSearch] = useDebounceValue(searchQuery, 300);

  const { data: user, isLoading: isUserLoading } = useGetMe();
  const { data: storages, isLoading: isStoragesLoading } = useGetStorages();
  const { data: publicStorages, isLoading: isPublicLoading } = useGetPublicStorages();
  const { data: savedStorages, isLoading: isSavedLoading } = useGetSavedStorages();
  const { data: savedIds } = useGetSavedStorageIds();

  const createMutation = useCreateStorage();
  const deleteMutation = useDeleteStorage();
  const updateMutation = useUpdateStorage();
  const saveMutation = useSaveStorage();
  const unsaveMutation = useUnsaveStorage();

  const form = useForm<StorageForm>({
    resolver: zodResolver(storageSchema),
    defaultValues: { name: "", isPublic: false },
  });

  const handleLogout = () => {
    removeToken();
    setLocation("/login");
  };

  const onCreateSubmit = async (data: StorageForm) => {
    try {
      await createMutation.mutateAsync({ data });
      queryClient.invalidateQueries({ queryKey: getGetStoragesQueryKey() });
      toast.success("Хранилище создано");
      setIsCreateOpen(false);
      form.reset();
    } catch (err: any) {
      toast.error(err.message || "Не удалось создать хранилище");
    }
  };

  const handleDelete = async (e: React.MouseEvent, id: number) => {
    e.preventDefault();
    if (!confirm("Удалить хранилище со всеми заметками?")) return;
    try {
      await deleteMutation.mutateAsync({ id });
      queryClient.invalidateQueries({ queryKey: getGetStoragesQueryKey() });
      toast.success("Хранилище удалено");
    } catch {
      toast.error("Не удалось удалить хранилище");
    }
  };

  const handleToggleVisibility = async (e: React.MouseEvent, storage: Storage) => {
    e.preventDefault();
    try {
      await updateMutation.mutateAsync({ id: storage.id, data: { isPublic: !storage.isPublic } });
      queryClient.invalidateQueries({ queryKey: getGetStoragesQueryKey() });
      queryClient.invalidateQueries({ queryKey: getGetPublicStoragesQueryKey() });
      toast.success(storage.isPublic ? "Хранилище скрыто" : "Хранилище опубликовано");
    } catch {
      toast.error("Не удалось изменить видимость");
    }
  };

  const handleToggleSave = async (e: React.MouseEvent, storageId: number) => {
    e.preventDefault();
    if (savingIds.has(storageId)) return;
    const isSaved = (savedIds || []).includes(storageId);
    setSavingIds((prev) => new Set(prev).add(storageId));
    try {
      if (isSaved) {
        await unsaveMutation.mutateAsync({ storageId });
        toast.success("Убрано из библиотеки");
      } else {
        await saveMutation.mutateAsync({ storageId });
        toast.success("Добавлено в библиотеку");
      }
      queryClient.invalidateQueries({ queryKey: getGetSavedStoragesQueryKey() });
      queryClient.invalidateQueries({ queryKey: getGetSavedStorageIdsQueryKey() });
    } catch (err: any) {
      toast.error(err.message || "Не удалось выполнить действие");
    } finally {
      setSavingIds((prev) => {
        const next = new Set(prev);
        next.delete(storageId);
        return next;
      });
    }
  };

  const filteredPublic = (publicStorages || []).filter((s) =>
    s.name.toLowerCase().includes(debouncedSearch.toLowerCase()) ||
    s.ownerEmail.toLowerCase().includes(debouncedSearch.toLowerCase()) ||
    (s.ownerFirstName && s.ownerFirstName.toLowerCase().includes(debouncedSearch.toLowerCase())) ||
    (s.ownerLastName && s.ownerLastName.toLowerCase().includes(debouncedSearch.toLowerCase())) ||
    s.tags?.some((t) => t.name.toLowerCase().includes(debouncedSearch.toLowerCase()))
  );

  const filteredSaved = (savedStorages || []).filter((s) =>
    s.name.toLowerCase().includes(debouncedSearch.toLowerCase()) ||
    s.ownerEmail.toLowerCase().includes(debouncedSearch.toLowerCase()) ||
    (s.ownerFirstName && s.ownerFirstName.toLowerCase().includes(debouncedSearch.toLowerCase())) ||
    (s.ownerLastName && s.ownerLastName.toLowerCase().includes(debouncedSearch.toLowerCase())) ||
    s.tags?.some((t) => t.name.toLowerCase().includes(debouncedSearch.toLowerCase()))
  );

  const userInitial = user?.firstName?.[0] || user?.email?.[0]?.toUpperCase() || "П";

  if (isUserLoading) {
    return (
      <div className="flex h-screen items-center justify-center bg-background">
        <Loader2 className="w-8 h-8 animate-spin text-primary" />
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-background flex flex-col">
      <header className="sticky top-0 z-10 border-b border-border/40 bg-background/80 backdrop-blur-md px-6 py-4 flex items-center justify-between">
        <div className="flex items-center gap-2">
          <BookOpen className="w-6 h-6 text-primary" />
          <h1 className="text-xl font-bold tracking-tight text-foreground">СмыслоГраф</h1>
        </div>
        <div className="flex items-center gap-3">
          <Button variant="ghost" size="icon" onClick={toggleTheme} className="text-muted-foreground hover:text-foreground">
            {theme === "dark" ? <Sun className="w-5 h-5" /> : <Moon className="w-5 h-5" />}
          </Button>
          <DropdownMenu>
            <DropdownMenuTrigger asChild>
              <Button variant="secondary" className="font-semibold rounded-full w-9 h-9 p-0 bg-primary/10 text-primary hover:bg-primary/20">
                {userInitial}
              </Button>
            </DropdownMenuTrigger>
            <DropdownMenuContent align="end" className="w-56">
              <div className="px-2 py-2 border-b border-border mb-1">
                <p className="font-medium">{user?.firstName} {user?.lastName}</p>
                <p className="text-xs text-muted-foreground truncate">{user?.email}</p>
              </div>
              <DropdownMenuItem onClick={handleLogout} className="text-destructive focus:text-destructive cursor-pointer">
                <LogOut className="w-4 h-4 mr-2" /> Выйти
              </DropdownMenuItem>
            </DropdownMenuContent>
          </DropdownMenu>
        </div>
      </header>

      <main className="flex-1 p-6 md:p-12 max-w-7xl mx-auto w-full">
        <div className="flex items-center gap-1 mb-8 p-1 bg-muted rounded-xl w-fit">
          <button
            onClick={() => { setActiveTab("my"); setSearchQuery(""); }}
            className={`flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-all ${activeTab === "my" ? "bg-background text-foreground shadow-sm" : "text-muted-foreground hover:text-foreground"}`}
          >
            <Database className="w-4 h-4" />
            Мои хранилища
          </button>
          <button
            onClick={() => { setActiveTab("public"); setSearchQuery(""); }}
            className={`flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-all ${activeTab === "public" ? "bg-background text-foreground shadow-sm" : "text-muted-foreground hover:text-foreground"}`}
          >
            <Globe className="w-4 h-4" />
            Публичные
            {publicStorages && publicStorages.length > 0 && (
              <span className="bg-primary/10 text-primary text-xs px-1.5 py-0.5 rounded-full">{publicStorages.length}</span>
            )}
          </button>
          <button
            onClick={() => { setActiveTab("saved"); setSearchQuery(""); }}
            className={`flex items-center gap-2 px-4 py-2 rounded-lg text-sm font-medium transition-all ${activeTab === "saved" ? "bg-background text-foreground shadow-sm" : "text-muted-foreground hover:text-foreground"}`}
          >
            <Bookmark className="w-4 h-4" />
            Библиотека
            {savedStorages && savedStorages.length > 0 && (
              <span className="bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 text-xs px-1.5 py-0.5 rounded-full">{savedStorages.length}</span>
            )}
          </button>
        </div>

        {activeTab === "my" && (
          <>
            <div className="flex items-center justify-between mb-6">
              <div>
                <h2 className="text-2xl font-bold text-foreground">Мои хранилища</h2>
                <p className="text-muted-foreground mt-0.5 text-sm">Управляйте своими базами знаний</p>
              </div>
              <Dialog open={isCreateOpen} onOpenChange={setIsCreateOpen}>
                <DialogTrigger asChild>
                  <Button className="bg-primary hover:bg-primary/90 text-primary-foreground shadow-md">
                    <Plus className="w-4 h-4 mr-2" /> Новое хранилище
                  </Button>
                </DialogTrigger>
                <DialogContent className="sm:max-w-[425px]">
                  <DialogHeader>
                    <DialogTitle>Создать хранилище</DialogTitle>
                    <DialogDescription>Хранилище — это отдельное пространство для заметок.</DialogDescription>
                  </DialogHeader>
                  <form onSubmit={form.handleSubmit(onCreateSubmit)}>
                    <div className="grid gap-4 py-4">
                      <div className="space-y-2">
                        <Label htmlFor="name">Название</Label>
                        <Input id="name" placeholder="Например: Работа, Личное, Проект" {...form.register("name")} />
                        {form.formState.errors.name && (
                          <p className="text-xs text-destructive">{form.formState.errors.name.message}</p>
                        )}
                      </div>
                      <div className="flex items-center gap-3 p-3 rounded-lg bg-muted">
                        <Globe className="w-4 h-4 text-muted-foreground shrink-0" />
                        <div className="flex-1">
                          <p className="text-sm font-medium">Публичное хранилище</p>
                          <p className="text-xs text-muted-foreground">Другие пользователи смогут его читать</p>
                        </div>
                        <button
                          type="button"
                          onClick={() => form.setValue("isPublic", !form.watch("isPublic"))}
                          className={`w-10 h-6 rounded-full transition-colors relative ${form.watch("isPublic") ? "bg-primary" : "bg-muted-foreground/30"}`}
                        >
                          <div className={`absolute top-1 w-4 h-4 bg-white rounded-full transition-transform shadow ${form.watch("isPublic") ? "translate-x-5" : "translate-x-1"}`} />
                        </button>
                      </div>
                    </div>
                    <DialogFooter>
                      <Button type="button" variant="outline" onClick={() => setIsCreateOpen(false)}>Отмена</Button>
                      <Button type="submit" disabled={createMutation.isPending}>
                        {createMutation.isPending ? <Loader2 className="w-4 h-4 animate-spin mr-2" /> : null}
                        Создать
                      </Button>
                    </DialogFooter>
                  </form>
                </DialogContent>
              </Dialog>
            </div>

            {isStoragesLoading ? (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5 items-start">
                {[1, 2, 3].map((i) => <Skeleton key={i} className="h-52 rounded-2xl" />)}
              </div>
            ) : storages?.length === 0 ? (
              <div className="text-center py-20 bg-card rounded-2xl border border-dashed border-border/60">
                <Database className="w-12 h-12 text-muted-foreground mx-auto mb-4 opacity-30" />
                <h3 className="text-lg font-medium text-foreground mb-2">Нет хранилищ</h3>
                <p className="text-muted-foreground mb-6 text-sm">Создайте первое хранилище для заметок</p>
                <Button onClick={() => setIsCreateOpen(true)} variant="outline">Создать хранилище</Button>
              </div>
            ) : (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5 items-start">
                {storages?.map((storage, idx) => (
                  <motion.div
                    key={storage.id}
                    initial={{ opacity: 0, y: 16 }}
                    animate={{ opacity: 1, y: 0 }}
                    transition={{ delay: idx * 0.05 }}
                  >
                    <Link href={`/editor/${storage.id}`} className="block group">
                      <Card className="border-border/50 bg-card hover:bg-accent/5 transition-all duration-200 hover:shadow-lg hover:border-primary/30 relative">
                        <div className="absolute top-0 left-0 w-full h-0.5 bg-gradient-to-r from-primary to-accent opacity-0 group-hover:opacity-100 transition-opacity rounded-t-xl" />
                        <CardHeader className="pb-2">
                          <CardTitle className="flex items-center justify-between text-base">
                            <span className="flex items-center gap-2 truncate">
                              <Database className="w-4 h-4 text-primary shrink-0" />
                              <span className="truncate">{storage.name}</span>
                            </span>
                            <div className="flex items-center gap-1 shrink-0">
                              <Button
                                variant="ghost"
                                size="icon"
                                className="w-7 h-7 opacity-0 group-hover:opacity-100"
                                onClick={(e) => handleToggleVisibility(e, storage)}
                                title={storage.isPublic ? "Сделать приватным" : "Сделать публичным"}
                              >
                                {storage.isPublic ? <Globe className="w-3.5 h-3.5 text-primary" /> : <Lock className="w-3.5 h-3.5 text-muted-foreground" />}
                              </Button>
                              <Button
                                variant="ghost"
                                size="icon"
                                className="w-7 h-7 opacity-0 group-hover:opacity-100 hover:text-destructive"
                                onClick={(e) => handleDelete(e, storage.id)}
                              >
                                <Trash2 className="w-3.5 h-3.5" />
                              </Button>
                            </div>
                          </CardTitle>
                        </CardHeader>
                        <CardContent className="pb-2">
                          <p className="text-3xl font-light text-foreground">{storage.noteCount}</p>
                          <p className="text-xs text-muted-foreground mt-0.5">{pluralizeNotes(storage.noteCount)}</p>
                          <div className="mt-3 min-h-[52px]" onClick={(e) => e.preventDefault()}>
                            <StorageTagManager
                              storageId={storage.id}
                              storageTags={storage.tags || []}
                              compact
                            />
                          </div>
                        </CardContent>
                        <CardFooter className="pt-2 flex items-center justify-between">
                          <p className="text-xs text-muted-foreground">
                            {format(new Date(storage.createdAt), "d MMM yyyy", { locale: ru })}
                          </p>
                          <Badge variant="outline" className={`text-xs ${storage.isPublic ? "border-primary/30 text-primary" : "border-border text-muted-foreground"}`}>
                            {storage.isPublic ? <><Globe className="w-3 h-3 mr-1" />Публичное</> : <><Lock className="w-3 h-3 mr-1" />Приватное</>}
                          </Badge>
                        </CardFooter>
                      </Card>
                    </Link>
                  </motion.div>
                ))}
              </div>
            )}
          </>
        )}

        {activeTab === "public" && (
          <>
            <div className="flex items-center justify-between mb-6">
              <div>
                <h2 className="text-2xl font-bold text-foreground">Публичные хранилища</h2>
                <p className="text-muted-foreground mt-0.5 text-sm">Базы знаний других пользователей</p>
              </div>
            </div>

            <div className="relative mb-6">
              <Search className="absolute left-3 top-2.5 w-4 h-4 text-muted-foreground" />
              <Input
                placeholder="Поиск по названию, автору или тегу..."
                className="pl-10"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
              />
            </div>

            {isPublicLoading ? (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5 items-start">
                {[1, 2, 3].map((i) => <Skeleton key={i} className="h-52 rounded-2xl" />)}
              </div>
            ) : filteredPublic.length === 0 ? (
              <div className="text-center py-20 bg-card rounded-2xl border border-dashed border-border/60">
                <Users className="w-12 h-12 text-muted-foreground mx-auto mb-4 opacity-30" />
                <h3 className="text-lg font-medium text-foreground mb-2">
                  {searchQuery ? "Ничего не найдено" : "Нет публичных хранилищ"}
                </h3>
                <p className="text-muted-foreground text-sm">
                  {searchQuery ? "Попробуйте другой запрос" : "Когда другие пользователи опубликуют хранилища, они появятся здесь"}
                </p>
              </div>
            ) : (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5 items-start">
                {filteredPublic.map((storage, idx) => (
                  <PublicStorageCard
                    key={storage.id}
                    storage={storage}
                    idx={idx}
                    isSaved={(savedIds || []).includes(storage.id)}
                    isOwn={storage.ownerId === user?.id}
                    onToggleSave={(e) => handleToggleSave(e, storage.id)}
                    isSaving={savingIds.has(storage.id)}
                  />
                ))}
              </div>
            )}
          </>
        )}

        {activeTab === "saved" && (
          <>
            <div className="flex items-center justify-between mb-6">
              <div>
                <h2 className="text-2xl font-bold text-foreground">Моя библиотека</h2>
                <p className="text-muted-foreground mt-0.5 text-sm">Сохранённые публичные хранилища</p>
              </div>
            </div>

            <div className="relative mb-6">
              <Search className="absolute left-3 top-2.5 w-4 h-4 text-muted-foreground" />
              <Input
                placeholder="Поиск по названию, автору или тегу..."
                className="pl-10"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
              />
            </div>

            {isSavedLoading ? (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5 items-start">
                {[1, 2, 3].map((i) => <Skeleton key={i} className="h-52 rounded-2xl" />)}
              </div>
            ) : filteredSaved.length === 0 ? (
              <div className="text-center py-20 bg-card rounded-2xl border border-dashed border-border/60">
                <Bookmark className="w-12 h-12 text-muted-foreground mx-auto mb-4 opacity-30" />
                <h3 className="text-lg font-medium text-foreground mb-2">
                  {searchQuery ? "Ничего не найдено" : "Библиотека пуста"}
                </h3>
                <p className="text-muted-foreground text-sm">
                  {searchQuery
                    ? "Попробуйте другой запрос"
                    : "Добавляйте публичные хранилища других пользователей в библиотеку"}
                </p>
                {!searchQuery && (
                  <Button
                    className="mt-6"
                    variant="outline"
                    onClick={() => setActiveTab("public")}
                  >
                    <Globe className="w-4 h-4 mr-2" />
                    Перейти к публичным
                  </Button>
                )}
              </div>
            ) : (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5 items-start">
                {filteredSaved.map((storage, idx) => (
                  <PublicStorageCard
                    key={storage.id}
                    storage={storage}
                    idx={idx}
                    isSaved={true}
                    isOwn={false}
                    onToggleSave={(e) => handleToggleSave(e, storage.id)}
                    isSaving={savingIds.has(storage.id)}
                  />
                ))}
              </div>
            )}
          </>
        )}
      </main>
    </div>
  );
}
