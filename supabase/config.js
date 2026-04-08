// Supabase configuration
// Replace with your actual Supabase credentials

const supabaseConfig = {
  url: process.env.SUPABASE_URL || 'https://your-project.supabase.co',
  anonKey: process.env.SUPABASE_ANON_KEY || 'your-anon-key',
  serviceRoleKey: process.env.SUPABASE_SERVICE_ROLE_KEY || 'your-service-role-key'
}

// Database tables
const tables = {
  works: 'works',
  comments: 'comments',
  likes: 'likes',
  favorites: 'favorites',
  admin_users: 'admin_users'
}

// RLS policies configuration
const policies = {
  works: {
    select: 'Public can view published works',
    insert: 'Only admins can insert works',
    update: 'Only admins can update works',
    delete: 'Only admins can delete works'
  },
  comments: {
    select: 'Public can view approved comments',
    insert: 'Anyone can insert comments'
  },
  likes: {
    select: 'Public can view likes',
    insert: 'Anyone can insert likes'
  },
  favorites: {
    select: 'Public can view favorites',
    insert: 'Anyone can insert favorites'
  }
}

module.exports = {
  supabaseConfig,
  tables,
  policies
}