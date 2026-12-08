import { computed } from 'vue'
import { useI18n } from 'vue-i18n'
import type { NavItem } from '../types'
import { useAuthStore } from '@/stores/auth'

// TODO: Use routes from router instead of hardcoding them here?
export function useNavItems() {
  const auth = useAuthStore()
  const { t } = useI18n()

  const navItems = computed<NavItem[]>(() => {
    if (!auth.isAuthenticated || !auth.isVerified) {
      return []
    }

    return [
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
    ]
  })

  return navItems
}
