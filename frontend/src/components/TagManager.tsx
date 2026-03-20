import { useState, useRef, useEffect } from "react";
import { Plus, X, Check } from "lucide-react";
import { toast } from "sonner";
import { useQueryClient } from "@tanstack/react-query";
import {
  useGetTags,
  useCreateTag,
  useAddTagToNote,
  useRemoveTagFromNote,
  getGetTagsQueryKey,
  getGetNoteQueryKey,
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

interface TagManagerProps {
  noteId: number;
  noteTags: Tag[];
}

export function TagManager({ noteId, noteTags }: TagManagerProps) {
  const queryClient = useQueryClient();
  const { data: allTags = [] } = useGetTags();
  const createTagMut = useCreateTag();
  const addTagMut = useAddTagToNote();
  const removeTagMut = useRemoveTagFromNote();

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
  const noteTagIds = new Set(noteTags.map((t) => t.id));
  const isAtLimit = noteTags.length >= MAX_TAGS;

  const filtered = allTags.filter(
    (t) => t.name.toLowerCase().includes(search.toLowerCase())
  );

  const canCreate = !isAtLimit && search.trim().length > 0 && !allTags.some(
    (t) => t.name.toLowerCase() === search.trim().toLowerCase()
  );

  const handleToggleTag = async (tag: Tag) => {
    if (!noteTagIds.has(tag.id) && isAtLimit) {
      toast.error("Максимум 5 тегов на заметку");
      return;
    }
    if (noteTagIds.has(tag.id)) {
      await removeTagMut.mutateAsync({ noteId, tagId: tag.id });
    } else {
      await addTagMut.mutateAsync({ noteId, tagId: tag.id });
    }
    queryClient.invalidateQueries({ queryKey: getGetNoteQueryKey(noteId) });
    queryClient.invalidateQueries({ queryKey: getGetTagsQueryKey() });
  };

  const handleCreateAndAdd = async () => {
    const name = search.trim();
    if (!name) return;
    try {
      const tag = await createTagMut.mutateAsync({ name, color: newColor });
      await addTagMut.mutateAsync({ noteId, tagId: tag.id });
      queryClient.invalidateQueries({ queryKey: getGetNoteQueryKey(noteId) });
      queryClient.invalidateQueries({ queryKey: getGetTagsQueryKey() });
      setSearch("");
      toast.success(`Тег «${name}» создан`);
    } catch (err: any) {
      toast.error(err.message || "Ошибка создания тега");
    }
  };

  return (
    <div className="relative" ref={dropdownRef}>
      <div className="flex flex-wrap gap-1.5 mb-2 max-h-24 overflow-y-auto">
        {noteTags.map((tag) => (
          <Badge
            key={tag.id}
            className="flex items-center gap-1 px-2 py-0.5 text-xs font-medium text-white border-0 shrink-0"
            style={{ backgroundColor: tag.color }}
          >
            {tag.name}
            <button
              onClick={() => handleToggleTag(tag)}
              className="hover:opacity-70 transition-opacity ml-0.5"
            >
              <X className="w-3 h-3" />
            </button>
          </Badge>
        ))}
        {!isAtLimit && (
          <button
            onClick={() => setIsOpen(!isOpen)}
            className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full border border-dashed border-border text-muted-foreground hover:text-foreground hover:border-primary/40 text-xs transition-colors shrink-0"
          >
            <Plus className="w-3 h-3" />
            Добавить тег
          </button>
        )}
        {isAtLimit && (
          <span className="text-[10px] text-muted-foreground italic shrink-0 self-center">5/5</span>
        )}
      </div>

      {isOpen && (
        <div className="absolute z-50 top-full left-0 mt-1 w-64 bg-popover border border-border rounded-xl shadow-xl overflow-hidden">
          <div className="p-2 border-b border-border">
            <Input
              autoFocus
              placeholder="Найти или создать тег..."
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              className="h-8 text-sm"
              onKeyDown={(e) => {
                if (e.key === "Enter" && canCreate) handleCreateAndAdd();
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
              const isAdded = noteTagIds.has(tag.id);
              return (
                <button
                  key={tag.id}
                  onClick={() => handleToggleTag(tag)}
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
                <span className="text-xs text-muted-foreground flex-1">Цвет нового тега:</span>
                <div className="flex gap-1 flex-wrap">
                  {PRESET_COLORS.map((c) => (
                    <button
                      key={c}
                      onClick={() => setNewColor(c)}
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
      )}
    </div>
  );
}
