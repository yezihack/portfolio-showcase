#!/usr/bin/env node

/**
 * Generate 100 sample portfolio works
 */

const { faker } = require('@faker-js/faker');

// Mock faker if not installed
const mockFaker = {
  internet: {
    url: () => `https://github.com/user/${Math.random().toString(36).substring(7)}`,
    avatar: () => `https://images.unsplash.com/photo-${Math.floor(1500000000 + Math.random() * 10000000)}`
  },
  company: {
    name: () => ['Image', 'Music', 'Code', 'Data', 'AI', 'Web', 'Mobile', 'Desktop'][Math.floor(Math.random() * 8)] + ' ' + 
                ['Tool', 'App', 'Platform', 'System', 'Manager', 'Editor', 'Viewer', 'Player'][Math.floor(Math.random() * 8)]
  },
  lorem: {
    sentences: (n) => Array(n).fill(0).map(() => 
      'This is a sample description for a portfolio project. ' +
      'It demonstrates various features and technologies. ' +
      'The project is designed to solve real-world problems.'
    ).join(' '),
    sentence: () => 'A useful tool for developers and designers.'
  },
  helpers: {
    arrayElements: (arr, n) => arr.sort(() => 0.5 - Math.random()).slice(0, n)
  }
};

const fakerInstance = mockFaker;

// Sample data
const tags = [
  'web-app', 'desktop', 'mobile', 'tools', 'productivity', 'development',
  'design', 'music', 'video', 'image', 'data', 'ai', 'machine-learning',
  'automation', 'utility', 'game', 'education', 'finance', 'health'
];

const technologies = [
  'JavaScript', 'TypeScript', 'Vue.js', 'React', 'Angular', 'Node.js',
  'Python', 'Go', 'Java', 'C#', 'PHP', 'Ruby', 'Swift', 'Kotlin',
  'HTML5', 'CSS3', 'SASS', 'Webpack', 'Vite', 'Docker', 'Kubernetes',
  'PostgreSQL', 'MongoDB', 'Redis', 'GraphQL', 'REST', 'AWS', 'Azure'
];

const categories = [
  'Development Tools', 'Design Software', 'Productivity Apps',
  'Entertainment', 'Educational', 'Business', 'Health & Fitness',
  'Finance', 'Social', 'Utilities'
];

function generateSlug(title) {
  return title.toLowerCase()
    .replace(/[^\w\s]/g, '')
    .replace(/\s+/g, '-');
}

function generateWorks(count) {
  const works = [];
  
  for (let i = 1; i <= count; i++) {
    const title = `${fakerInstance.company.name()} ${i}`;
    const slug = generateSlug(title);
    const isFeatured = i <= 10; // First 10 are featured
    
    works.push({
      id: `work-${i.toString().padStart(3, '0')}`,
      title,
      slug,
      description: fakerInstance.lorem.sentences(3),
      short_description: fakerInstance.lorem.sentence(),
      cover_image: `https://images.unsplash.com/photo-${1500000000 + i}?auto=format&fit=crop&w=800&q=80`,
      github_url: `https://github.com/username/project-${i}`,
      demo_url: `https://demo-${i}.example.com`,
      download_url: i % 3 === 0 ? `https://download.example.com/project-${i}.zip` : null,
      tags: fakerInstance.helpers.arrayElements(tags, Math.floor(Math.random() * 4) + 2),
      technologies: fakerInstance.helpers.arrayElements(technologies, Math.floor(Math.random() * 5) + 2),
      views: Math.floor(Math.random() * 10000),
      likes: Math.floor(Math.random() * 500),
      favorites: Math.floor(Math.random() * 200),
      featured: isFeatured,
      published: true,
      created_at: new Date(Date.now() - Math.random() * 365 * 24 * 60 * 60 * 1000).toISOString(),
      category: categories[Math.floor(Math.random() * categories.length)]
    });
  }
  
  return works;
}

function generateSQL(works) {
  const sqlLines = ['-- Sample works data (100 items)'];
  
  works.forEach(work => {
    const tagsArray = `ARRAY[${work.tags.map(t => `'${t}'`).join(', ')}]`;
    const techArray = `ARRAY[${work.technologies.map(t => `'${t}'`).join(', ')}]`;
    
    sqlLines.push(`
INSERT INTO works (
  title, slug, description, short_description, cover_image, 
  github_url, demo_url, download_url, tags, technologies,
  views, likes, favorites, featured, published, created_at
) VALUES (
  '${work.title.replace(/'/g, "''")}',
  '${work.slug}',
  '${work.description.replace(/'/g, "''")}',
  '${work.short_description.replace(/'/g, "''")}',
  '${work.cover_image}',
  '${work.github_url}',
  '${work.demo_url}',
  ${work.download_url ? `'${work.download_url}'` : 'NULL'},
  ${tagsArray},
  ${techArray},
  ${work.views},
  ${work.likes},
  ${work.favorites},
  ${work.featured},
  ${work.published},
  '${work.created_at}'
);`);
  });
  
  return sqlLines.join('\n');
}

// Generate 100 works
const works = generateWorks(100);
const sql = generateSQL(works);

console.log(sql);

// Also generate JSON for frontend mock
const worksJSON = works.map(w => ({
  ...w,
  id: undefined // Remove temporary ID for JSON
}));

console.log('\n\n-- JSON data for frontend mock (first 5 items):');
console.log(JSON.stringify(works.slice(0, 5), null, 2));