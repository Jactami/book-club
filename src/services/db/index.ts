import { supabase } from '@/db'

export function dbService() {
  // Get the entire history of all selected books including the book data
  const getHistory = async () => {
    const { data, error } = await supabase
      .from('history')
      .select('*, books(*)')
      .order('period', { ascending: false })

    if (error) throw error
    return data
  }

  // Get the current voting with all proposed books, their proposers and votes
  const getActiveVoting = async () => {
    const { data, error } = await supabase
      .from('voting_rounds')
      .select('*, proposals(*, books(*), votes(*), profiles(*))')
      .eq('is_open', true)
      .maybeSingle()

    if (error) throw error
    return data
  }

  return {
    getHistory,
    getActiveVoting,
  }
}
