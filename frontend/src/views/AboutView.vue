<script setup lang="ts">
// About page content
</script>

<template>
  <div class="about-view">
    <div class="page-header">
      <h1 class="page-title">About This Portfolio</h1>
      <p class="page-subtitle">Learn more about this project and its purpose</p>
    </div>

    <div class="about-content">
      <div class="about-section">
        <h2>Project Overview</h2>
        <p>
          This portfolio showcase is built with modern web technologies to demonstrate
          full-stack development capabilities. It features a clean, responsive design
          and interactive functionality.
        </p>
      </div>

      <div class="about-section">
        <h2>Technology Stack</h2>
        <div class="tech-stack">
          <div class="tech-item">
            <h3>Frontend</h3>
            <ul>
              <li>Vue 3 with Composition API</li>
              <li>TypeScript for type safety</li>
              <li>Element Plus UI Components</li>
              <li>Vite for fast development</li>
            </ul>
          </div>
          <div class="tech-item">
            <h3>Backend & Database</h3>
            <ul>
              <li>Supabase (PostgreSQL)</li>
              <li>RESTful API</li>
              <li>Row Level Security</li>
              <li>Real-time subscriptions</li>
            </ul>
          </div>
          <div class="tech-item">
            <h3>Deployment</h3>
            <ul>
              <li>Vercel for frontend</li>
              <li>Supabase for backend</li>
              <li>GitHub Actions for CI/CD</li>
            </ul>
          </div>
        </div>
      </div>

      <div class="about-section">
        <h2>Features</h2>
        <div class="features-grid">
          <div class="feature">
            <h3>🎨 Modern Design</h3>
            <p>Clean, responsive interface with dark/light mode support</p>
          </div>
          <div class="feature">
            <h3>🔍 Advanced Search</h3>
            <p>Filter works by tags, technologies, and popularity</p>
          </div>
          <div class="feature">
            <h3>❤️ User Interaction</h3>
            <p>Like, favorite, and comment without requiring login</p>
          </div>
          <div class="feature">
            <h3>📊 Analytics</h3>
            <p>Track views, likes, and favorites for each work</p>
          </div>
          <div class="feature">
            <h3>🔐 Admin Panel</h3>
            <p>Secure interface for managing works and content</p>
          </div>
          <div class="feature">
            <h3>🚀 Performance</h3>
            <p>Optimized for fast loading and smooth interactions</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.about-view {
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

.about-content {
  max-width: 800px;
  margin: 0 auto;
}

.about-section {
  margin-bottom: 3rem;
}

.about-section h2 {
  font-size: 1.8rem;
  color: #2c3e50;
  margin-bottom: 1rem;
  padding-bottom: 0.5rem;
  border-bottom: 2px solid #f0f0f0;
}

.about-section p {
  line-height: 1.6;
  color: #555;
  margin-bottom: 1rem;
}

.tech-stack {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
  margin-top: 1.5rem;
}

.tech-item h3 {
  font-size: 1.2rem;
  color: #409eff;
  margin-bottom: 1rem;
}

.tech-item ul {
  list-style: none;
  padding: 0;
}

.tech-item li {
  padding: 0.5rem 0;
  color: #555;
  border-bottom: 1px solid #f0f0f0;
}

.tech-item li:last-child {
  border-bottom: none;
}

.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
  margin-top: 1.5rem;
}

.feature {
  background: #f8f9fa;
  padding: 1.5rem;
  border-radius: 8px;
  border-left: 4px solid #409eff;
}

.feature h3 {
  font-size: 1.2rem;
  color: #2c3e50;
  margin-bottom: 0.5rem;
}

.feature p {
  color: #7f8c8d;
  margin: 0;
  line-height: 1.5;
}

@media (max-width: 768px) {
  .page-title {
    font-size: 2rem;
  }
  
  .tech-stack,
  .features-grid {
    grid-template-columns: 1fr;
  }
  
  .feature {
    padding: 1rem;
  }
}
</style>