import { supabase } from '@/db'
import type { Session } from '@supabase/supabase-js'

export function authService() {
  // Sign-In with credentials
  const signIn = async (email: string, password: string) => {
    const { data, error } = await supabase.auth.signInWithPassword({ email, password })
    if (error) throw error
    return data
  }

  // Sign-Out
  const signOut = async () => {
    const { error } = await supabase.auth.signOut()
    if (error) throw error
  }

  const getSession = async () => {
    const { data, error } = await supabase.auth.getSession()
    if (error) throw error
    return data.session
  }

  // Update user credentials
  const updateUser = async (updates: { email?: string; password?: string }) => {
    const { data, error } = await supabase.auth.updateUser({
      email: updates.email,
      password: updates.password,
    })

    if (error) throw error
    return data
  }

  // Update user profile
  const updateProfile = async (id: string, updates: { firstName?: string; lastName?: string }) => {
    const { data, error } = await supabase
      .from('profiles')
      .update({
        first_name: updates.firstName,
        last_name: updates.lastName,
      })
      .eq('id', id)
      .select()
      .single()

    if (error) throw error
    return data
  }

  // Load user profile
  const loadProfile = async (userId: string) => {
    const { data, error } = await supabase.from('profiles').select().eq('id', userId).maybeSingle()
    if (error) throw error
    return data
  }

  // Auth state change listener wrapper
  const onAuthStateChange = (callback: (event: string, session: Session | null) => void) => {
    return supabase.auth.onAuthStateChange(callback)
  }

  return {
    signIn,
    signOut,
    getSession,
    updateUser,
    updateProfile,
    loadProfile,
    onAuthStateChange,
  }
}
