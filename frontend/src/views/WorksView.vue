<script setup lang="ts">
import { ref, onMounted, computed, watch } from 'vue'
import WorkCard from '../components/WorkCard.vue'
import type { Work } from '../types/work'

const works = ref<Work[]>([])
const filteredWorks = ref<Work[]>([])
const isLoading = ref(true)
const searchQuery = ref('')
const selectedTags = ref<string[]>([])
const selectedTech = ref<string[]>([])
const sortBy = ref('created_at')
const sortOrder = ref('desc')

// Available filters
const allTags = ref<string[]>([])
const allTechnologies = ref<string[]>([])

// Pagination
const currentPage = ref(1)
const itemsPerPage = ref(12)
const totalWorks = ref(0)

// Mock data - in production, this would come from API
const loadWorks = () => {
  isLoading.value = true
  // Simulate API call
  setTimeout(() => {
    // Load from generated JSON
    fetch('/works.json')
      .then(response => response.json())
      .then(data => {
        works.value = data
        totalWorks.value = data.length
        
        // Extract unique tags and technologies
        const tagsSet = new Set<string>()
        const techSet = new Set<string>()
        
        data.forEach((work: Work) => {
          work.tags.forEach(tag => tagsSet.add(tag))
          work.technologies.forEach(tech => techSet.add(tech))
        })
        
        allTags.value = Array.from(tagsSet)
        allTechnologies.value = Array.from(techSet)
        
        applyFilters()
        isLoading.value = false
      })
      .catch(() => {
        // Fallback to empty array
        works.value = []
        isLoading.value = false
      })
  }, 800)
}

const applyFilters = () => {
  let filtered = [...works.value]
  
  // Search filter
  if (searchQuery.value.trim()) {
    const query = searchQuery.value.toLowerCase()
    filtered = filtered.filter(work => 
      work.title.toLowerCase().includes(query) ||
      work.description.toLowerCase().includes(query) ||
      work.tags.some(tag => tag.toLowerCase().includes(query)) ||
      work.technologies.some(tech => tech.toLowerCase().includes(query))
    )
  }
  
  // Tag filter
  if (selectedTags.value.length > 0) {
    filtered = filtered.filter(work =>
      selectedTags.value.every(tag => work.tags.includes(tag))
    )
  }
  
  // Technology filter
  if (selectedTech.value.length > 0) {
    filtered = filtered.filter(work =>
      selectedTech.value.every(tech => work.technologies.includes(tech))
    )
  }
  
  // Sorting
  filtered.sort((a, b) => {
    let aValue: any, bValue: any
    
    switch (sortBy.value) {
      case 'views':
        aValue = a.views
        bValue = b.views
        break
      case 'likes':
        aValue = a.likes
        bValue = b.likes
        break
      case 'favorites':
        aValue = a.favorites
        bValue = b.favorites
        break
      default: // created_at
        aValue = new Date(a.created_at).getTime()
        bValue = new Date(b.created_at).getTime()
    }
    
    return sortOrder.value === 'asc' ? aValue - bValue : bValue - aValue
  })
  
  totalWorks.value = filtered.length
  
  // Pagination
  const startIndex = (currentPage.value - 1) * itemsPerPage.value
  filteredWorks.value = filtered.slice(startIndex, startIndex + itemsPerPage.value)
}

const totalPages = computed(() => {
  return Math.ceil(totalWorks.value / itemsPerPage.value)
})

const resetFilters = () => {
  searchQuery.value = ''
  selectedTags.value = []
  selectedTech.value = []
  sortBy.value = 'created_at'
  sortOrder.value = 'desc'
  currentPage.value = 1
  applyFilters()
}

onMounted(() => {
  loadWorks()
})

// Watch for filter changes
watch([searchQuery, selectedTags, selectedTech, sortBy, sortOrder, currentPage], () => {
  applyFilters()
})
</script>

<template>
  <div class="works-view">
    <!-- Header -->
    <div class="page-header">
      <h1 class="page-title">Portfolio Works</h1>
      <p class="page-subtitle">Browse through {{ totalWorks }} amazing projects</p>
    </div>

    <!-- Filters -->
    <div class="filters-section">
      <div class="filters-grid">
        <!-- Search -->
        <div class="filter-group">
          <label class="filter-label">Search</label>
          <el-input
            v-model="searchQuery"
            placeholder="Search by title, description, tags..."
            clearable
            class="search-input"
          />
        </div>

        <!-- Tags -->
        <div class="filter-group">
          <label class="filter-label">Tags</label>
          <el-select
            v-model="selectedTags"
            multiple
            placeholder="Select tags"
            class="filter-select"
          >
            <el-option
              v-for="tag in allTags"
              :key="tag"
              :label="tag"
              :value="tag"
            />
          </el-select>
        </div>

        <!-- Technologies -->
        <div class="filter-group">
          <label class="filter-label">Technologies</label>
          <el-select
            v-model="selectedTech"
            multiple
            placeholder="Select technologies"
            class="filter-select"
          >
            <el-option
              v-for="tech in allTechnologies"
              :key="tech"
              :label="tech"
              :value="tech"
            />
          </el-select>
        </div>

        <!-- Sort -->
        <div class="filter-group">
          <label class="filter-label">Sort By</label>
          <div class="sort-controls">
            <el-select v-model="sortBy" class="sort-select">
              <el-option label="Newest" value="created_at" />
              <el-option label="Most Views" value="views" />
              <el-option label="Most Likes" value="likes" />
              <el-option label="Most Favorites" value="favorites" />
            </el-select>
            <el-button
              @click="sortOrder = sortOrder === 'asc' ? 'desc' : 'asc'"
              :icon="sortOrder === 'asc' ? 'SortUp' : 'SortDown'"
              class="sort-order-btn"
            />
          </div>
        </div>
      </div>

      <div class="filter-actions">
        <el-button @click="resetFilters" type="default" class="reset-btn">
          Reset Filters
        </el-button>
        <span class="results-count">
          Showing {{ filteredWorks.length }} of {{ totalWorks }} works
        </span>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="isLoading" class="loading-state">
      <div class="spinner-large"></div>
      <p>Loading works...</p>
    </div>

    <!-- Empty State -->
    <div v-else-if="filteredWorks.length === 0" class="empty-state">
      <div class="empty-icon">🔍</div>
      <h3>No works found</h3>
      <p>Try adjusting your search or filters</p>
      <el-button @click="resetFilters" type="primary">
        Clear All Filters
      </el-button>
    </div>

    <!-- Works Grid -->
    <div v-else class="works-grid-container">
      <div class="works-grid">
        <WorkCard
          v-for="work in filteredWorks"
          :key="work.id"
          :work="work"
        />
      </div>

      <!-- Pagination -->
      <div v-if="totalPages > 1" class="pagination">
        <el-pagination
          v-model:current-page="currentPage"
          :page-size="itemsPerPage"
          :total="totalWorks"
          layout="prev, pager, next, jumper"
          background
          class="pagination-controls"
        />
        <div class="pagination-info">
          Page {{ currentPage }} of {{ totalPages }}
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.works-view {
  padding-bottom: 4rem;
}

.page-header {
  text-align: center;
  margin-bottom: 3rem;
}

.page-title {
  font-size: 2.5rem;
  font-weight: 700;
  color: #2c3e50;
  margin-bottom: 0.5rem;
}

.page-subtitle {
  font-size: 1.1rem;
  color: #7f8c8d;
}

.filters-section {
  background: #f8f9fa;
  padding: 2rem;
  border-radius: 12px;
  margin-bottom: 3rem;
}

.filters-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
  margin-bottom: 1.5rem;
}

.filter-group {
  margin-bottom: 1rem;
}

.filter-label {
  display: block;
  font-weight: 600;
  margin-bottom: 0.5rem;
  color: #2c3e50;
}

.search-input,
.filter-select {
  width: 100%;
}

.sort-controls {
  display: flex;
  gap: 0.5rem;
}

.sort-select {
  flex: 1;
}

.sort-order-btn {
  width: 40px;
}

.filter-actions {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: 1rem;
  border-top: 1px solid #e9ecef;
}

.reset-btn {
  color: #95a5a6;
}

.results-count {
  color: #7f8c8d;
  font-size: 0.9rem;
}

.loading-state {
  text-align: center;
  padding: 4rem;
}

.spinner-large {
  width: 60px;
  height: 60px;
  border: 4px solid #f3f3f3;
  border-top: 4px solid #409eff;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 0 auto 1rem;
}

.empty-state {
  text-align: center;
  padding: 4rem;
  background: #f8f9fa;
  border-radius: 12px;
}

.empty-icon {
  font-size: 4rem;
  margin-bottom: 1rem;
}

.empty-state h3 {
  font-size: 1.5rem;
  color: #2c3e50;
  margin-bottom: 0.5rem;
}

.empty-state p {
  color: #7f8c8d;
  margin-bottom: 1.5rem;
}

.works-grid-container {
  margin-bottom: 3rem;
}

.works-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 2rem;
  margin-bottom: 2rem;
}

.pagination {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: 2rem;
  border-top: 1px solid #f0f0f0;
}

.pagination-controls {
  flex: 1;
}

.pagination-info {
  color: #7f8c8d;
  font-size: 0.9rem;
  margin-left: 2rem;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

@media (max-width: 768px) {
  .filters-section {
    padding: 1.5rem;
  }
  
  .filters-grid {
    grid-template-columns: 1fr;
  }
  
  .filter-actions {
    flex-direction: column;
    gap: 1rem;
    align-items: stretch;
  }
  
  .works-grid {
    grid-template-columns: 1fr;
  }
  
  .pagination {
    flex-direction: column;
    gap: 1rem;
  }
  
  .pagination-info {
    margin-left: 0;
    text-align: center;
  }
}
</style>