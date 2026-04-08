export interface Work {
  id: number | string
  title: string
  slug: string
  description: string
  short_description: string
  cover_image: string
  github_url: string
  demo_url: string
  download_url: string | null
  tags: string[]
  technologies: string[]
  views: number
  likes: number
  favorites: number
  featured: boolean
  published: boolean
  created_at: string
  category?: string
}

export interface Comment {
  id: number | string
  work_id: number | string
  author_name: string
  author_email?: string
  content: string
  client_fingerprint?: string
  approved: boolean
  created_at: string
}

export interface Like {
  id: number | string
  work_id: number | string
  client_fingerprint: string
  created_at: string
}

export interface Favorite {
  id: number | string
  work_id: number | string
  client_fingerprint: string
  created_at: string
}

export interface WorksResponse {
  works: Work[]
  total: number
  page: number
  limit: number
  totalPages: number
}

export interface WorkFilters {
  search?: string
  tags?: string[]
  technologies?: string[]
  featured?: boolean
  sortBy?: 'created_at' | 'views' | 'likes' | 'favorites'
  sortOrder?: 'asc' | 'desc'
  page?: number
  limit?: number
}