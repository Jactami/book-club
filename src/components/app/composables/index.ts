import { useI18n } from 'vue-i18n'
import type { NavItem } from '../types'
import { useAuthStore } from '@/stores/auth'

// TODO: Use routes from router instead of hardcoding them here?
export function useNavItems() {
  const auth = useAuthStore()
  const { t } = useI18n()

  // Empty routes for unauthenticated users for now
  const navItems: NavItem[] = []

  // Add routes for authenticated users
  if (auth.isAuthenticated) {
    navItems.push(
      {
        id: 'home',
        label: t('nav.home.title'),
        href: '/',
        icon: 'home',
      },

      {
        id: 'vote',
        label: t('nav.vote.title'),
        href: '/vote',
        icon: 'vote',
      },
      {
        id: 'history',
        label: t('nav.history.title'),
        href: '/history',
        icon: 'history',
      },
    )
  }

  return navItems
}
