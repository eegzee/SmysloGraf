import axios, { type AxiosRequestConfig } from "axios";
import { useQuery, useMutation, type UseQueryOptions } from "@tanstack/react-query";
import { getToken } from "@/lib/auth";

const api = axios.create({
  baseURL: "/api",
});

api.interceptors.request.use((config) => {
  const token = getToken();
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

api.interceptors.response.use(
  (res) => res.data,
  (err) => {
    const message =
      err.response?.data?.message || err.response?.data?.error || err.message || "Произошла ошибка";
    return Promise.reject(new Error(message));
  }
);

// ─────────────────────────── Query Key Factories ────────────────────────────

export const getGetStoragesQueryKey = () => ["storages"] as const;
export const getGetPublicStoragesQueryKey = () => ["storages", "public"] as const;
export const getGetSavedStoragesQueryKey = () => ["storages", "saved"] as const;
export const getGetSavedStorageIdsQueryKey = () => ["storages", "saved", "ids"] as const;
export const getGetStorageQueryKey = (id: number) => ["storage", id] as const;
export const getGetNotesQueryKey = (params: { storageId: number }) => ["notes", params] as const;
export const getGetNoteQueryKey = (id: number) => ["note", id] as const;
export const getGetTagsQueryKey = () => ["tags"] as const;
export const getGetNoteFilesQueryKey = (noteId: number) => ["noteFiles", noteId] as const;
export const getGetStorageTagsQueryKey = (storageId: number) => ["storageTags", storageId] as const;

// ─────────────────────────────── Types ──────────────────────────────────────

export interface User {
  id: number;
  email: string;
  firstName: string | null;
  lastName: string | null;
  createdAt: string;
}

export interface Tag {
  id: number;
  name: string;
  color: string;
}

export interface Storage {
  id: number;
  name: string;
  ownerId: number;
  isPublic: boolean;
  createdAt: string;
  updatedAt: string;
  noteCount: number;
  tags: Tag[];
}

export interface StorageDetail extends Storage {
  ownerEmail: string;
  ownerFirstName: string | null;
  ownerLastName: string | null;
}

export type PublicStorage = StorageDetail;

export interface Note {
  id: number;
  title: string;
  content: string | null;
  isPublic: boolean;
  storageId: number;
  authorId: number;
  createdAt: string;
  updatedAt: string;
  tags: Tag[];
  backlinks?: Note[];
  files?: NoteFile[];
}

export interface GlobalNote extends Note {
  storageName: string;
  ownerEmail: string;
  ownerFirstName: string | null;
  ownerLastName: string | null;
}

export interface NoteFile {
  id: number;
  filename: string;
  filepath: string;
  mimetype: string | null;
  sizeBytes: number | null;
  noteId: number;
  uploadedAt: string;
}

export interface AuthResponse {
  token: string;
  user: User;
}

// ─────────────────────────────── Auth Hooks ─────────────────────────────────

export function useLogin() {
  return useMutation<AuthResponse, Error, { data: { email: string; password: string } }>({
    mutationFn: ({ data }) => api.post("/auth/login", data) as Promise<AuthResponse>,
  });
}

export function useRegister() {
  return useMutation<AuthResponse, Error, { data: { email: string; password: string; firstName?: string; lastName?: string } }>({
    mutationFn: ({ data }) => api.post("/auth/register", data) as Promise<AuthResponse>,
  });
}

export function useGetMe() {
  return useQuery<User>({
    queryKey: ["me"],
    queryFn: () => api.get("/auth/me") as Promise<User>,
    retry: false,
  });
}

// ─────────────────────────── Storage Hooks ──────────────────────────────────

export function useGetStorages() {
  return useQuery<Storage[]>({
    queryKey: getGetStoragesQueryKey(),
    queryFn: () => api.get("/storages") as Promise<Storage[]>,
  });
}

export function useGetStorage(id: number) {
  return useQuery<StorageDetail>({
    queryKey: getGetStorageQueryKey(id),
    queryFn: () => api.get(`/storages/${id}`) as Promise<StorageDetail>,
    enabled: !!id,
  });
}

export function useGetPublicStorages() {
  return useQuery<PublicStorage[]>({
    queryKey: getGetPublicStoragesQueryKey(),
    queryFn: () => api.get("/storages/public") as Promise<PublicStorage[]>,
  });
}

export function useCreateStorage() {
  return useMutation<Storage, Error, { data: { name: string; isPublic?: boolean } }>({
    mutationFn: ({ data }) => api.post("/storages", data) as Promise<Storage>,
  });
}

export function useUpdateStorage() {
  return useMutation<Storage, Error, { id: number; data: { name?: string; isPublic?: boolean } }>({
    mutationFn: ({ id, data }) => api.put(`/storages/${id}`, data) as Promise<Storage>,
  });
}

export function useDeleteStorage() {
  return useMutation<{ success: boolean }, Error, { id: number }>({
    mutationFn: ({ id }) => api.delete(`/storages/${id}`) as Promise<{ success: boolean }>,
  });
}

// ─────────────────────────── Saved Storages Hooks ───────────────────────────

export function useGetSavedStorages() {
  return useQuery<PublicStorage[]>({
    queryKey: getGetSavedStoragesQueryKey(),
    queryFn: () => api.get("/saved-storages") as Promise<PublicStorage[]>,
  });
}

export function useGetSavedStorageIds() {
  return useQuery<number[]>({
    queryKey: getGetSavedStorageIdsQueryKey(),
    queryFn: () => api.get("/saved-storages/ids") as Promise<number[]>,
  });
}

export function useSaveStorage() {
  return useMutation<{ success: boolean }, Error, { storageId: number }>({
    mutationFn: ({ storageId }) => api.post(`/saved-storages/${storageId}`) as Promise<{ success: boolean }>,
  });
}

export function useUnsaveStorage() {
  return useMutation<{ success: boolean }, Error, { storageId: number }>({
    mutationFn: ({ storageId }) => api.delete(`/saved-storages/${storageId}`) as Promise<{ success: boolean }>,
  });
}

// ─────────────────────────── Storage Tags Hooks ─────────────────────────────

export function useGetStorageTags(storageId: number) {
  return useQuery<Tag[]>({
    queryKey: getGetStorageTagsQueryKey(storageId),
    queryFn: () => api.get(`/storages/${storageId}/tags`) as Promise<Tag[]>,
    enabled: !!storageId,
  });
}

export function useAddTagToStorage() {
  return useMutation<{ success: boolean }, Error, { storageId: number; tagId: number }>({
    mutationFn: ({ storageId, tagId }) =>
      api.post(`/storages/${storageId}/tags/${tagId}`) as Promise<{ success: boolean }>,
  });
}

export function useRemoveTagFromStorage() {
  return useMutation<{ success: boolean }, Error, { storageId: number; tagId: number }>({
    mutationFn: ({ storageId, tagId }) =>
      api.delete(`/storages/${storageId}/tags/${tagId}`) as Promise<{ success: boolean }>,
  });
}

// ─────────────────────────────── Note Hooks ─────────────────────────────────

export function useGetNotes(params: { storageId: number }) {
  return useQuery<Note[]>({
    queryKey: getGetNotesQueryKey(params),
    queryFn: () => api.get("/notes", { params }) as Promise<Note[]>,
    enabled: !!params.storageId,
  });
}

export function useGetNote(
  id: number,
  options?: { query?: Partial<UseQueryOptions<Note>> }
) {
  return useQuery<Note>({
    queryKey: getGetNoteQueryKey(id),
    queryFn: () => api.get(`/notes/${id}`) as Promise<Note>,
    enabled: !!id,
    ...options?.query,
  });
}

export function useCreateNote() {
  return useMutation<Note, Error, { data: { title: string; storageId: number; content?: string; isPublic?: boolean } }>({
    mutationFn: ({ data }) => api.post("/notes", data) as Promise<Note>,
  });
}

export function useUpdateNote() {
  return useMutation<Note, Error, { id: number; data: { title?: string; content?: string; isPublic?: boolean } }>({
    mutationFn: ({ id, data }) => api.put(`/notes/${id}`, data) as Promise<Note>,
  });
}

export function useDeleteNote() {
  return useMutation<{ success: boolean }, Error, { id: number }>({
    mutationFn: ({ id }) => api.delete(`/notes/${id}`) as Promise<{ success: boolean }>,
  });
}

export function useGetNoteBacklinks(
  id: number,
  options?: { query?: Partial<UseQueryOptions<Note[]>> }
) {
  return useQuery<Note[]>({
    queryKey: ["backlinks", id],
    queryFn: () => api.get(`/notes/${id}/backlinks`) as Promise<Note[]>,
    enabled: !!id,
    ...options?.query,
  });
}

export function useGlobalSearch(q: string) {
  return useQuery<GlobalNote[]>({
    queryKey: ["global-search", q],
    queryFn: () => api.get("/notes/search-global", { params: { q } }) as Promise<GlobalNote[]>,
    enabled: q.trim().length >= 2,
  });
}

// ─────────────────────────────── Tag Hooks ──────────────────────────────────

export function useGetTags() {
  return useQuery<Tag[]>({
    queryKey: getGetTagsQueryKey(),
    queryFn: () => api.get("/tags") as Promise<Tag[]>,
  });
}

export function useCreateTag() {
  return useMutation<Tag, Error, { name: string; color?: string }>({
    mutationFn: (data) => api.post("/tags", data) as Promise<Tag>,
  });
}

export function useUpdateTag() {
  return useMutation<Tag, Error, { id: number; data: { name?: string; color?: string } }>({
    mutationFn: ({ id, data }) => api.put(`/tags/${id}`, data) as Promise<Tag>,
  });
}

export function useDeleteTag() {
  return useMutation<{ success: boolean }, Error, { id: number }>({
    mutationFn: ({ id }) => api.delete(`/tags/${id}`) as Promise<{ success: boolean }>,
  });
}

export function useAddTagToNote() {
  return useMutation<{ success: boolean }, Error, { noteId: number; tagId: number }>({
    mutationFn: ({ noteId, tagId }) =>
      api.post(`/notes/${noteId}/tags/${tagId}`) as Promise<{ success: boolean }>,
  });
}

export function useRemoveTagFromNote() {
  return useMutation<{ success: boolean }, Error, { noteId: number; tagId: number }>({
    mutationFn: ({ noteId, tagId }) =>
      api.delete(`/notes/${noteId}/tags/${tagId}`) as Promise<{ success: boolean }>,
  });
}

// ─────────────────────────────── File Hooks ─────────────────────────────────

export function useGetNoteFiles(
  noteId: number,
  options?: { query?: Partial<UseQueryOptions<NoteFile[]>> }
) {
  return useQuery<NoteFile[]>({
    queryKey: getGetNoteFilesQueryKey(noteId),
    queryFn: () => api.get(`/notes/${noteId}/files`) as Promise<NoteFile[]>,
    enabled: !!noteId,
    ...options?.query,
  });
}

export function useUploadFile() {
  return useMutation<NoteFile, Error, { data: { file: File; noteId: number } }>({
    mutationFn: ({ data }) => {
      const formData = new FormData();
      formData.append("file", data.file);
      formData.append("noteId", String(data.noteId));
      return api.post("/files", formData, {
        headers: { "Content-Type": "multipart/form-data" },
      } as AxiosRequestConfig) as Promise<NoteFile>;
    },
  });
}

export function useDeleteFile() {
  return useMutation<{ success: boolean }, Error, { id: number }>({
    mutationFn: ({ id }) => api.delete(`/files/${id}`) as Promise<{ success: boolean }>,
  });
}
