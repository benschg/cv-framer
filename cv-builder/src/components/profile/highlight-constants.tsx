import { Award, Diamond, type LucideProps,Sparkles, Star } from 'lucide-react';

import type { HighlightType } from '@/types/profile-career.types';

export const HIGHLIGHT_TYPE_ICONS = {
  highlight: Star,
  achievement: Award,
  mehrwert: Sparkles,
  usp: Diamond,
} as const satisfies Record<HighlightType, typeof Star>;

interface HighlightTypeIconProps extends LucideProps {
  type: HighlightType;
}

export function HighlightTypeIcon({ type, ...props }: HighlightTypeIconProps) {
  const Icon = HIGHLIGHT_TYPE_ICONS[type];
  return <Icon {...props} />;
}

export function HighlightIcon(props: LucideProps) {
  return <Star {...props} />;
}

export function AchievementIcon(props: LucideProps) {
  return <Award {...props} />;
}

export function MehrwertIcon(props: LucideProps) {
  return <Sparkles {...props} />;
}

export function UspIcon(props: LucideProps) {
  return <Diamond {...props} />;
}

// Re-export Award for certifications (same icon as achievements)
export function CertificationIcon(props: LucideProps) {
  return <Award {...props} />;
}
