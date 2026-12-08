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

  // Auth state change listener wrapper
  const onAuthStateChange = (callback: (event: string, session: Session | null) => void) => {
    return supabase.auth.onAuthStateChange(callback)
  }

  return {
    signIn,
    signOut,
    getSession,
    updateUser,
    onAuthStateChange,
  }
}
