<script setup lang="ts">
import { ref } from 'vue'
import { Search } from '@element-plus/icons-vue'

const searchQuery = ref('')
const isMenuOpen = ref(false)

const handleSearch = () => {
  if (searchQuery.value.trim()) {
    // Navigate to search page
    console.log('Searching for:', searchQuery.value)
  }
}
</script>

<template>
  <header class="header">
    <div class="container">
      <div class="logo">
        <router-link to="/" class="logo-link">
          <span class="logo-text">Portfolio</span>
          <span class="logo-sub">Showcase</span>
        </router-link>
      </div>

      <nav class="nav" :class="{ 'nav-open': isMenuOpen }">
        <router-link to="/" class="nav-link">Home</router-link>
        <router-link to="/works" class="nav-link">Works</router-link>
        <router-link to="/about" class="nav-link">About</router-link>
        <router-link to="/admin" class="nav-link admin-link">Admin</router-link>
      </nav>

      <div class="search-container">
        <el-input
          v-model="searchQuery"
          placeholder="Search works..."
          class="search-input"
          @keyup.enter="handleSearch"
        >
          <template #append>
            <el-button :icon="Search" @click="handleSearch" />
          </template>
        </el-input>
      </div>

      <button class="menu-toggle" @click="isMenuOpen = !isMenuOpen">
        <span class="menu-icon"></span>
      </button>
    </div>
  </header>
</template>

<style scoped>
.header {
  background: white;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 100;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 1rem 2rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 2rem;
}

.logo-link {
  display: flex;
  align-items: baseline;
  text-decoration: none;
  color: #333;
}

.logo-text {
  font-size: 1.8rem;
  font-weight: 700;
  color: #409eff;
}

.logo-sub {
  font-size: 1rem;
  font-weight: 400;
  color: #666;
  margin-left: 0.5rem;
}

.nav {
  display: flex;
  gap: 2rem;
  align-items: center;
}

.nav-link {
  text-decoration: none;
  color: #555;
  font-weight: 500;
  padding: 0.5rem 0;
  position: relative;
  transition: color 0.3s;
}

.nav-link:hover {
  color: #409eff;
}

.nav-link.router-link-active {
  color: #409eff;
}

.nav-link.router-link-active::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  height: 2px;
  background: #409eff;
  border-radius: 1px;
}

.admin-link {
  color: #67c23a;
}

.admin-link:hover {
  color: #85ce61;
}

.search-container {
  flex: 1;
  max-width: 400px;
}

.search-input {
  width: 100%;
}

.menu-toggle {
  display: none;
  background: none;
  border: none;
  cursor: pointer;
  padding: 0.5rem;
}

.menu-icon {
  display: block;
  width: 24px;
  height: 2px;
  background: #333;
  position: relative;
}

.menu-icon::before,
.menu-icon::after {
  content: '';
  position: absolute;
  width: 24px;
  height: 2px;
  background: #333;
  left: 0;
}

.menu-icon::before {
  top: -6px;
}

.menu-icon::after {
  bottom: -6px;
}

@media (max-width: 768px) {
  .container {
    flex-wrap: wrap;
    padding: 1rem;
  }

  .nav {
    display: none;
    width: 100%;
    order: 3;
    flex-direction: column;
    gap: 1rem;
    padding-top: 1rem;
    border-top: 1px solid #eee;
  }

  .nav-open {
    display: flex;
  }

  .search-container {
    order: 2;
    max-width: none;
    width: 100%;
  }

  .menu-toggle {
    display: block;
  }
}
</style>