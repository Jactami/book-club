import type { Tables } from '@/db/types/supabase'

// Atomic types
export type Profile = Tables<'profiles'>
export type Book = Tables<'books'>
export type History = Tables<'history'>
export type Vote = Tables<'votes'>
