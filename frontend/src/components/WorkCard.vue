<script setup lang="ts">
import { ref } from 'vue'
import { Star, View, ThumbUp, Heart, Github, ExternalLink, Download } from '@element-plus/icons-vue'
import type { Work } from '../types/work'

interface Props {
  work: Work
  featured?: boolean
}

const props = withDefaults(defineProps<Props>(), {
  featured: false
})

const isLiked = ref(false)
const isFavorited = ref(false)
const localLikes = ref(props.work.likes)
const localFavorites = ref(props.work.favorites)

const handleLike = () => {
  if (isLiked.value) {
    localLikes.value--
  } else {
    localLikes.value++
  }
  isLiked.value = !isLiked.value
  // In production: Call API to update like
}

const handleFavorite = () => {
  if (isFavorited.value) {
    localFavorites.value--
  } else {
    localFavorites.value++
  }
  isFavorited.value = !isFavorited.value
  // In production: Call API to update favorite
}

const formatNumber = (num: number) => {
  if (num >= 1000) {
    return (num / 1000).toFixed(1) + 'k'
  }
  return num.toString()
}
</script>

<template>
  <div class="work-card" :class="{ 'featured': featured }">
    <!-- Cover Image -->
    <div class="card-image">
      <img :src="work.cover_image" :alt="work.title" class="image" />
      <div v-if="work.featured" class="featured-badge">
        <el-icon><Star /></el-icon>
        <span>Featured</span>
      </div>
    </div>

    <!-- Content -->
    <div class="card-content">
      <!-- Header -->
      <div class="card-header">
        <h3 class="card-title">
          <router-link :to="`/work/${work.slug}`" class="title-link">
            {{ work.title }}
          </router-link>
        </h3>
        <p class="card-description">{{ work.short_description }}</p>
      </div>

      <!-- Tags -->
      <div class="card-tags">
        <span v-for="tag in work.tags.slice(0, 3)" :key="tag" class="tag">
          {{ tag }}
        </span>
        <span v-if="work.tags.length > 3" class="tag-more">
          +{{ work.tags.length - 3 }}
        </span>
      </div>

      <!-- Tech Stack -->
      <div class="card-tech">
        <span v-for="tech in work.technologies.slice(0, 2)" :key="tech" class="tech">
          {{ tech }}
        </span>
        <span v-if="work.technologies.length > 2" class="tech-more">
          +{{ work.technologies.length - 2 }}
        </span>
      </div>

      <!-- Stats -->
      <div class="card-stats">
        <div class="stat">
          <el-icon><View /></el-icon>
          <span class="stat-number">{{ formatNumber(work.views) }}</span>
        </div>
        <button class="stat stat-btn" @click="handleLike" :class="{ 'active': isLiked }">
          <el-icon><ThumbUp /></el-icon>
          <span class="stat-number">{{ formatNumber(localLikes) }}</span>
        </button>
        <button class="stat stat-btn" @click="handleFavorite" :class="{ 'active': isFavorited }">
          <el-icon><Heart /></el-icon>
          <span class="stat-number">{{ formatNumber(localFavorites) }}</span>
        </button>
      </div>

      <!-- Actions -->
      <div class="card-actions">
        <a :href="work.github_url" target="_blank" class="btn btn-icon" title="GitHub">
          <el-icon><Github /></el-icon>
        </a>
        <a v-if="work.demo_url" :href="work.demo_url" target="_blank" class="btn btn-icon" title="Live Demo">
          <el-icon><ExternalLink /></el-icon>
        </a>
        <a v-if="work.download_url" :href="work.download_url" class="btn btn-icon" title="Download">
          <el-icon><Download /></el-icon>
        </a>
        <router-link :to="`/work/${work.slug}`" class="btn btn-text">
          View Details
        </router-link>
      </div>
    </div>
  </div>
</template>

<style scoped>
.work-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
  height: 100%;
  display: flex;
  flex-direction: column;
}

.work-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
}

.work-card.featured {
  border: 2px solid #409eff;
}

.card-image {
  position: relative;
  height: 200px;
  overflow: hidden;
}

.image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.5s ease;
}

.work-card:hover .image {
  transform: scale(1.05);
}

.featured-badge {
  position: absolute;
  top: 12px;
  right: 12px;
  background: linear-gradient(135deg, #ffd700, #ffaa00);
  color: white;
  padding: 4px 10px;
  border-radius: 20px;
  font-size: 0.8rem;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 4px;
  box-shadow: 0 2px 8px rgba(255, 170, 0, 0.3);
}

.card-content {
  padding: 1.5rem;
  flex: 1;
  display: flex;
  flex-direction: column;
}

.card-header {
  margin-bottom: 1rem;
}

.card-title {
  font-size: 1.25rem;
  font-weight: 700;
  margin-bottom: 0.5rem;
  color: #2c3e50;
}

.title-link {
  color: inherit;
  text-decoration: none;
}

.title-link:hover {
  color: #409eff;
}

.card-description {
  color: #7f8c8d;
  font-size: 0.95rem;
  line-height: 1.5;
  margin: 0;
}

.card-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
  margin-bottom: 1rem;
}

.tag {
  background: #f0f7ff;
  color: #409eff;
  padding: 0.25rem 0.75rem;
  border-radius: 20px;
  font-size: 0.8rem;
  font-weight: 500;
}

.tag-more {
  color: #95a5a6;
  font-size: 0.8rem;
  align-self: center;
}

.card-tech {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
  margin-bottom: 1rem;
}

.tech {
  background: #f8f9fa;
  color: #2c3e50;
  padding: 0.25rem 0.75rem;
  border-radius: 6px;
  font-size: 0.8rem;
  font-family: 'Monaco', 'Consolas', monospace;
  border: 1px solid #e9ecef;
}

.tech-more {
  color: #95a5a6;
  font-size: 0.8rem;
  align-self: center;
}

.card-stats {
  display: flex;
  gap: 1.5rem;
  margin-bottom: 1.5rem;
  padding-top: 1rem;
  border-top: 1px solid #f0f0f0;
}

.stat {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  color: #7f8c8d;
  font-size: 0.9rem;
}

.stat-btn {
  background: none;
  border: none;
  cursor: pointer;
  padding: 0;
  transition: color 0.3s;
}

.stat-btn:hover {
  color: #409eff;
}

.stat-btn.active {
  color: #e74c3c;
}

.stat-number {
  font-weight: 600;
}

.card-actions {
  display: flex;
  gap: 0.75rem;
  margin-top: auto;
  padding-top: 1rem;
  border-top: 1px solid #f0f0f0;
}

.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  padding: 0.5rem 1rem;
  border-radius: 6px;
  text-decoration: none;
  font-weight: 500;
  font-size: 0.9rem;
  transition: all 0.3s;
  border: none;
  cursor: pointer;
}

.btn-icon {
  width: 36px;
  height: 36px;
  padding: 0;
  background: #f8f9fa;
  color: #2c3e50;
}

.btn-icon:hover {
  background: #409eff;
  color: white;
  transform: translateY(-2px);
}

.btn-text {
  flex: 1;
  background: #409eff;
  color: white;
}

.btn-text:hover {
  background: #337ecc;
  transform: translateY(-2px);
}

@media (max-width: 768px) {
  .card-image {
    height: 160px;
  }
  
  .card-content {
    padding: 1rem;
  }
  
  .card-stats {
    gap: 1rem;
  }
  
  .card-actions {
    flex-wrap: wrap;
  }
}
</style>