export interface Player {
  id: number;
  external_id: string | null;
  full_name: string;
  known_as: string;
  birth_date: string;
  age: number;
  birth_place: string;
  primary_nationality: string;
  all_nationalities: string;
  height_cm: number;
  weight_kg: number;
  preferred_foot: string;
  primary_position: string;
  position_category: string;
  canonical_slug: string;
  is_retired: number;
  retirement_date: string | null;
  latest_market_value: number | null;
  market_value_currency: string | null;
  market_value_date: string | null;
  current_club: string | null;
  current_club_id: number | null;
  shirt_number: number | null;
  career_appearances: number | null;
  career_goals: number | null;
  career_assists: number | null;
  profile_image_url: string | null;
  created_at: string;
  updated_at: string;
}

export interface Club {
  id: number;
  external_id: string | null;
  name: string;
  short_name: string;
  official_name: string | null;
  founded_year: number;
  country_id: number;
  stadium_id: number;
  website: string | null;
  club_colors: string | null;
  canonical_slug: string;
  logo_url: string | null;
  is_active: number;
  created_at: string;
  updated_at: string;
}

export interface Transfer {
  id: number;
  player_id: number;
  player_name: string;
  from_club_id: number | null;
  from_club_name: string | null;
  to_club_id: number;
  to_club_name: string;
  season_id: number;
  season_name: string;
  transfer_date: string;
  fee_amount: number | null;
  fee_currency: string | null;
  fee_type: string;
  transfer_type: string;
  contract_start: string;
  contract_end: string;
  is_verified: number;
}

export interface Competition {
  id: number;
  name: string;
  short_name: string;
  country_id: number | null;
  tier_level: number;
  competition_type: string;
  created_at: string;
}

export interface MarketValue {
  id: number;
  player_id: number;
  as_of_date: string;
  market_value: number;
  currency: string;
  source: string;
}
