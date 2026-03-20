import { useState, useRef, useEffect } from "react";
import { Plus, X, Check } from "lucide-react";
import { toast } from "sonner";
import { useQueryClient } from "@tanstack/react-query";
import {
  useGetTags,
  useCreateTag,
  useAddTagToStorage,
  useRemoveTagFromStorage,
  getGetTagsQueryKey,
  getGetStoragesQueryKey,
  getGetStorageQueryKey,
  type Tag,
} from "@/api/client";
import { Badge } from "@/components/ui/badge";
import { Input } from "@/components/ui/input";
import { Button } from "@/components/ui/button";

const PRESET_COLORS = [
  "#6366f1", "#8b5cf6", "#ec4899", "#ef4444",
  "#f97316", "#eab308", "#22c55e", "#14b8a6",
  "#3b82f6", "#06b6d4", "#64748b", "#78716c",
];

interface StorageTagManagerProps {
  storageId: number;
  storageTags: Tag[];
  compact?: boolean;
}

export function StorageTagManager({ storageId, storageTags, compact = false }: StorageTagManagerProps) {
  const queryClient = useQueryClient();
  const { data: allTags = [] } = useGetTags();
  const createTagMut = useCreateTag();
  const addTagMut = useAddTagToStorage();
  const removeTagMut = useRemoveTagFromStorage();

  const [isOpen, setIsOpen] = useState(false);
  const [search, setSearch] = useState("");
  const [newColor, setNewColor] = useState("#6366f1");
  const dropdownRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    function onClickOutside(e: MouseEvent) {
      if (dropdownRef.current && !dropdownRef.current.contains(e.target as Node)) {
        setIsOpen(false);
        setSearch("");
      }
    }
    document.addEventListener("mousedown", onClickOutside);
    return () => document.removeEventListener("mousedown", onClickOutside);
  }, []);

  const MAX_TAGS = 5;
  const storageTagIds = new Set(storageTags.map((t) => t.id));
  const isAtLimit = storageTags.length >= MAX_TAGS;

  const filtered = allTags.filter(
    (t) => t.name.toLowerCase().includes(search.toLowerCase())
  );

  const canCreate = !isAtLimit && search.trim().length > 0 && !allTags.some(
    (t) => t.name.toLowerCase() === search.trim().toLowerCase()
  );

  const invalidate = () => {
    queryClient.invalidateQueries({ queryKey: getGetStoragesQueryKey() });
    queryClient.invalidateQueries({ queryKey: getGetStorageQueryKey(storageId) });
    queryClient.invalidateQueries({ queryKey: getGetTagsQueryKey() });
  };

  const handleToggleTag = async (tag: Tag, e: React.MouseEvent) => {
    e.preventDefault();
    e.stopPropagation();
    if (!storageTagIds.has(tag.id) && isAtLimit) {
      toast.error("Максимум 5 тегов на хранилище");
      return;
    }
    try {
      if (storageTagIds.has(tag.id)) {
        await removeTagMut.mutateAsync({ storageId, tagId: tag.id });
      } else {
        await addTagMut.mutateAsync({ storageId, tagId: tag.id });
      }
      invalidate();
    } catch (err: any) {
      toast.error(err.message || "Ошибка");
    }
  };

  const handleCreateAndAdd = async (e: React.MouseEvent) => {
    e.preventDefault();
    e.stopPropagation();
    const name = search.trim();
    if (!name) return;
    try {
      const tag = await createTagMut.mutateAsync({ name, color: newColor });
      await addTagMut.mutateAsync({ storageId, tagId: tag.id });
      invalidate();
      setSearch("");
      toast.success(`Тег «${name}» создан`);
    } catch (err: any) {
      toast.error(err.message || "Ошибка создания тега");
    }
  };

  const handleOpenDropdown = (e: React.MouseEvent) => {
    e.preventDefault();
    e.stopPropagation();
    setIsOpen(!isOpen);
  };

  const handleRemoveTag = async (tag: Tag, e: React.MouseEvent) => {
    e.preventDefault();
    e.stopPropagation();
    try {
      await removeTagMut.mutateAsync({ storageId, tagId: tag.id });
      invalidate();
    } catch (err: any) {
      toast.error(err.message || "Ошибка");
    }
  };

  const dropdownPanel = (
    <div
      className="absolute z-[100] top-full left-0 mt-1 w-64 bg-popover border border-border rounded-xl shadow-xl overflow-hidden"
      onClick={(e) => { e.preventDefault(); e.stopPropagation(); }}
    >
      <div className="p-2 border-b border-border">
        <Input
          autoFocus
          placeholder="Найти или создать тег..."
          value={search}
          onChange={(e) => setSearch(e.target.value)}
          className="h-8 text-sm"
          onKeyDown={(e) => {
            if (e.key === "Enter" && canCreate) handleCreateAndAdd(e as unknown as React.MouseEvent);
            if (e.key === "Escape") { setIsOpen(false); setSearch(""); }
          }}
        />
      </div>
      <div className="max-h-48 overflow-y-auto py-1">
        {filtered.length === 0 && !canCreate && (
          <p className="text-xs text-muted-foreground text-center py-4 px-3">
            Нет тегов. Введите название для создания.
          </p>
        )}
        {filtered.map((tag) => {
          const isAdded = storageTagIds.has(tag.id);
          return (
            <button
              key={tag.id}
              onClick={(e) => handleToggleTag(tag, e)}
              className="w-full flex items-center gap-2 px-3 py-1.5 hover:bg-accent/50 transition-colors text-sm"
            >
              <div className="w-3 h-3 rounded-full shrink-0" style={{ backgroundColor: tag.color }} />
              <span className="flex-1 text-left">{tag.name}</span>
              {isAdded && <Check className="w-3.5 h-3.5 text-primary shrink-0" />}
            </button>
          );
        })}
      </div>
      {canCreate && (
        <div className="border-t border-border p-2">
          <div className="flex items-center gap-2 mb-2">
            <span className="text-xs text-muted-foreground flex-1">Цвет:</span>
            <div className="flex gap-1 flex-wrap">
              {PRESET_COLORS.map((c) => (
                <button
                  key={c}
                  onClick={(e) => { e.preventDefault(); e.stopPropagation(); setNewColor(c); }}
                  className="w-4 h-4 rounded-full transition-transform hover:scale-110"
                  style={{
                    backgroundColor: c,
                    outline: newColor === c ? `2px solid ${c}` : "none",
                    outlineOffset: "1px",
                  }}
                />
              ))}
            </div>
          </div>
          <Button
            size="sm"
            className="w-full h-7 text-xs"
            style={{ backgroundColor: newColor }}
            onClick={handleCreateAndAdd}
            disabled={createTagMut.isPending || addTagMut.isPending}
          >
            <Plus className="w-3 h-3 mr-1" />
            Создать «{search.trim()}»
          </Button>
        </div>
      )}
    </div>
  );

  if (compact) {
    return (
      <div className="relative" ref={dropdownRef} onClick={(e) => e.preventDefault()}>
        <div className="flex flex-wrap gap-1 items-center max-h-[52px] overflow-y-auto">
          {storageTags.map((tag) => (
            <span
              key={tag.id}
              className="inline-flex items-center gap-0.5 px-1.5 py-0.5 rounded-full text-[10px] font-medium text-white shrink-0"
              style={{ backgroundColor: tag.color }}
            >
              {tag.name}
              <button
                onClick={(e) => handleRemoveTag(tag, e)}
                className="hover:opacity-70 transition-opacity"
              >
                <X className="w-2.5 h-2.5" />
              </button>
            </span>
          ))}
          <button
            onClick={handleOpenDropdown}
            className="inline-flex items-center justify-center w-5 h-5 rounded-full border border-dashed border-border text-muted-foreground hover:text-foreground hover:border-primary/40 transition-colors shrink-0"
          >
            <Plus className="w-3 h-3" />
          </button>
        </div>

        {isOpen && dropdownPanel}
      </div>
    );
  }

  return (
    <div className="relative" ref={dropdownRef}>
      <div className="flex flex-wrap gap-1.5 mb-2 max-h-24 overflow-y-auto">
        {storageTags.map((tag) => (
          <Badge
            key={tag.id}
            className="flex items-center gap-1 px-2 py-0.5 text-xs font-medium text-white border-0 shrink-0"
            style={{ backgroundColor: tag.color }}
          >
            {tag.name}
            <button
              onClick={(e) => handleRemoveTag(tag, e)}
              className="hover:opacity-70 transition-opacity ml-0.5"
            >
              <X className="w-3 h-3" />
            </button>
          </Badge>
        ))}
        <button
          onClick={handleOpenDropdown}
          className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full border border-dashed border-border text-muted-foreground hover:text-foreground hover:border-primary/40 text-xs transition-colors shrink-0"
        >
          <Plus className="w-3 h-3" />
          Добавить тег
        </button>
      </div>

      {isOpen && dropdownPanel}
    </div>
  );
}
