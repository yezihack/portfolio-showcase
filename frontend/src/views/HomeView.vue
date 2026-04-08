<script setup lang="ts">
import { ref, onMounted } from 'vue'
import WorkCard from '../components/WorkCard.vue'
import type { Work } from '../types/work'

const featuredWorks = ref<Work[]>([])
const recentWorks = ref<Work[]>([])
const isLoading = ref(true)

// Mock data - in production, this would come from API
const mockWorks: Work[] = [
  {
    id: 1,
    title: 'Image Compressor',
    slug: 'image-compressor',
    description: 'A web-based tool to compress images while maintaining quality.',
    short_description: 'Compress images online',
    cover_image: 'https://picsum.photos/800/600?random=1',
    github_url: 'https://github.com/user/image-compressor',
    demo_url: 'https://image-compressor.demo.com',
    download_url: 'https://download.example.com/image-compressor.zip',
    tags: ['tools', 'image-processing', 'web-app'],
    technologies: ['JavaScript', 'HTML5', 'Canvas API'],
    views: 1500,
    likes: 120,
    favorites: 45,
    featured: true,
    published: true,
    created_at: '2024-01-15T10:30:00Z'
  },
  {
    id: 2,
    title: 'Offline Music Player',
    slug: 'offline-music-player',
    description: 'A desktop music player that works completely offline.',
    short_description: 'Listen to music offline',
    cover_image: 'https://picsum.photos/800/600?random=2',
    github_url: 'https://github.com/user/offline-music-player',
    demo_url: 'https://music-player.demo.com',
    download_url: null,
    tags: ['desktop', 'music', 'offline'],
    technologies: ['Electron', 'React', 'Node.js'],
    views: 2200,
    likes: 180,
    favorites: 65,
    featured: true,
    published: true,
    created_at: '2024-02-20T14:45:00Z'
  },
  {
    id: 3,
    title: 'Markdown Editor',
    slug: 'markdown-editor',
    description: 'A real-time markdown editor with live preview.',
    short_description: 'Write markdown with preview',
    cover_image: 'https://picsum.photos/800/600?random=3',
    github_url: 'https://github.com/user/markdown-editor',
    demo_url: 'https://markdown.demo.com',
    download_url: 'https://download.example.com/markdown-editor.zip',
    tags: ['writing', 'tools', 'productivity'],
    technologies: ['Vue.js', 'TypeScript', 'Marked.js'],
    views: 1800,
    likes: 95,
    favorites: 32,
    featured: true,
    published: true,
    created_at: '2024-03-10T09:15:00Z'
  }
]

onMounted(() => {
  // Simulate API call
  setTimeout(() => {
    featuredWorks.value = mockWorks.filter(work => work.featured)
    recentWorks.value = [...mockWorks].sort((a, b) => 
      new Date(b.created_at).getTime() - new Date(a.created_at).getTime()
    ).slice(0, 6)
    isLoading.value = false
  }, 500)
})

const stats = {
  totalWorks: 100,
  totalViews: 12500,
  totalLikes: 850
}
</script>

<template>
  <div class="home">
    <!-- Hero Section -->
    <section class="hero">
      <div class="hero-content">
        <h1 class="hero-title">Showcase Your Work</h1>
        <p class="hero-description">
          A beautiful portfolio to showcase your projects, get feedback, and connect with others.
        </p>
        <div class="hero-actions">
          <router-link to="/works" class="btn btn-primary">
            Browse Works
          </router-link>
          <router-link to="/about" class="btn btn-secondary">
            Learn More
          </router-link>
        </div>
      </div>
      <div class="hero-stats">
        <div class="stat">
          <span class="stat-number">{{ stats.totalWorks }}+</span>
          <span class="stat-label">Projects</span>
        </div>
        <div class="stat">
          <span class="stat-number">{{ stats.totalViews.toLocaleString() }}+</span>
          <span class="stat-label">Views</span>
        </div>
        <div class="stat">
          <span class="stat-number">{{ stats.totalLikes }}+</span>
          <span class="stat-label">Likes</span>
        </div>
      </div>
    </section>

    <!-- Featured Works -->
    <section class="section">
      <div class="section-header">
        <h2 class="section-title">Featured Works</h2>
        <p class="section-description">Highlighted projects worth checking out</p>
      </div>
      
      <div v-if="isLoading" class="loading">
        <div class="spinner"></div>
        <p>Loading featured works...</p>
      </div>
      
      <div v-else class="works-grid">
        <WorkCard 
          v-for="work in featuredWorks" 
          :key="work.id" 
          :work="work" 
          class="featured-card"
        />
      </div>
    </section>

    <!-- Recent Works -->
    <section class="section">
      <div class="section-header">
        <h2 class="section-title">Recent Additions</h2>
        <p class="section-description">Latest projects added to the portfolio</p>
      </div>
      
      <div v-if="isLoading" class="loading">
        <div class="spinner"></div>
        <p>Loading recent works...</p>
      </div>
      
      <div v-else class="works-grid">
        <WorkCard 
          v-for="work in recentWorks" 
          :key="work.id" 
          :work="work"
        />
      </div>
      
      <div class="section-footer">
        <router-link to="/works" class="btn btn-outline">
          View All Works →
        </router-link>
      </div>
    </section>

    <!-- Call to Action -->
    <section class="cta">
      <div class="cta-content">
        <h2 class="cta-title">Ready to Show Your Work?</h2>
        <p class="cta-description">
          Join our community of creators and showcase your projects to the world.
        </p>
        <div class="cta-actions">
          <router-link to="/admin" class="btn btn-primary btn-large">
            Add Your Project
          </router-link>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.home {
  padding-bottom: 4rem;
}

.hero {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 4rem 2rem;
  border-radius: 20px;
  margin-bottom: 4rem;
  text-align: center;
}

.hero-content {
  max-width: 800px;
  margin: 0 auto 3rem;
}

.hero-title {
  font-size: 3rem;
  font-weight: 800;
  margin-bottom: 1rem;
  line-height: 1.2;
}

.hero-description {
  font-size: 1.2rem;
  opacity: 0.9;
  margin-bottom: 2rem;
  max-width: 600px;
  margin-left: auto;
  margin-right: auto;
}

.hero-actions {
  display: flex;
  gap: 1rem;
  justify-content: center;
  flex-wrap: wrap;
}

.hero-stats {
  display: flex;
  justify-content: center;
  gap: 3rem;
  flex-wrap: wrap;
}

.stat {
  text-align: center;
}

.stat-number {
  display: block;
  font-size: 2.5rem;
  font-weight: 700;
  margin-bottom: 0.5rem;
}

.stat-label {
  font-size: 1rem;
  opacity: 0.8;
  text-transform: uppercase;
  letter-spacing: 1px;
}

.section {
  margin-bottom: 4rem;
}

.section-header {
  text-align: center;
  margin-bottom: 3rem;
}

.section-title {
  font-size: 2.5rem;
  font-weight: 700;
  margin-bottom: 0.5rem;
  color: #2c3e50;
}

.section-description {
  font-size: 1.1rem;
  color: #7f8c8d;
  max-width: 600px;
  margin: 0 auto;
}

.works-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 2rem;
  margin-bottom: 2rem;
}

.featured-card {
  grid-column: span 1;
}

@media (min-width: 1024px) {
  .featured-card:first-child {
    grid-column: span 2;
    grid-row: span 2;
  }
}

.loading {
  text-align: center;
  padding: 3rem;
}

.spinner {
  width: 50px;
  height: 50px;
  border: 3px solid #f3f3f3;
  border-top: 3px solid #409eff;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 0 auto 1rem;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.section-footer {
  text-align: center;
  margin-top: 2rem;
}

.cta {
  background: #f8f9fa;
  padding: 4rem 2rem;
  border-radius: 20px;
  text-align: center;
}

.cta-content {
  max-width: 600px;
  margin: 0 auto;
}

.cta-title {
  font-size: 2.5rem;
  font-weight: 700;
  margin-bottom: 1rem;
  color: #2c3e50;
}

.cta-description {
  font-size: 1.2rem;
  color: #7f8c8d;
  margin-bottom: 2rem;
}

.btn {
  display: inline-block;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.3s;
  border: 2px solid transparent;
  cursor: pointer;
}

.btn-primary {
  background: #409eff;
  color: white;
}

.btn-primary:hover {
  background: #337ecc;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(64, 158, 255, 0.3);
}

.btn-secondary {
  background: transparent;
  color: white;
  border-color: white;
}

.btn-secondary:hover {
  background: white;
  color: #409eff;
}

.btn-outline {
  background: transparent;
  color: #409eff;
  border-color: #409eff;
}

.btn-outline:hover {
  background: #409eff;
  color: white;
}

.btn-large {
  padding: 1rem 2rem;
  font-size: 1.1rem;
}

@media (max-width: 768px) {
  .hero-title {
    font-size: 2rem;
  }
  
  .hero-stats {
    gap: 2rem;
  }
  
  .stat-number {
    font-size: 2rem;
  }
  
  .section-title,
  .cta-title {
    font-size: 2rem;
  }
  
  .works-grid {
    grid-template-columns: 1fr;
  }
}
</style>