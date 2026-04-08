#!/usr/bin/env python3
"""
Generate sample portfolio data
"""

import json
import random
from datetime import datetime, timedelta

# Sample data
tags = [
    'web-app', 'desktop', 'mobile', 'tools', 'productivity', 'development',
    'design', 'music', 'video', 'image', 'data', 'ai', 'machine-learning',
    'automation', 'utility', 'game', 'education', 'finance', 'health'
]

technologies = [
    'JavaScript', 'TypeScript', 'Vue.js', 'React', 'Angular', 'Node.js',
    'Python', 'Go', 'Java', 'C#', 'PHP', 'Ruby', 'Swift', 'Kotlin',
    'HTML5', 'CSS3', 'SASS', 'Webpack', 'Vite', 'Docker', 'Kubernetes',
    'PostgreSQL', 'MongoDB', 'Redis', 'GraphQL', 'REST', 'AWS', 'Azure'
]

categories = [
    'Development Tools', 'Design Software', 'Productivity Apps',
    'Entertainment', 'Educational', 'Business', 'Health & Fitness',
    'Finance', 'Social', 'Utilities'
]

project_types = ['Image', 'Music', 'Code', 'Data', 'AI', 'Web', 'Mobile', 'Desktop']
project_suffixes = ['Tool', 'App', 'Platform', 'System', 'Manager', 'Editor', 'Viewer', 'Player']

descriptions = [
    "A powerful tool that helps developers streamline their workflow.",
    "An intuitive application designed for creative professionals.",
    "A comprehensive solution for managing complex data workflows.",
    "A user-friendly interface for accessing advanced features.",
    "A lightweight utility that gets the job done quickly.",
    "A robust platform built with modern technologies.",
    "An innovative approach to solving common problems.",
    "A versatile application with multiple use cases."
]

def generate_slug(title):
    """Generate URL slug from title"""
    return title.lower().replace(' ', '-').replace("'", "").replace(".", "")

def generate_work(index):
    """Generate a single work entry"""
    title = f"{random.choice(project_types)} {random.choice(project_suffixes)} {index}"
    slug = generate_slug(title)
    is_featured = index <= 10
    
    # Random dates in the past year
    days_ago = random.randint(1, 365)
    created_at = datetime.now() - timedelta(days=days_ago)
    
    return {
        "id": f"work-{index:03d}",
        "title": title,
        "slug": slug,
        "description": f"{random.choice(descriptions)} This project demonstrates the use of {random.choice(technologies)} and {random.choice(technologies)} to create a seamless user experience.",
        "short_description": f"A {random.choice(['useful', 'powerful', 'intuitive', 'innovative'])} {random.choice(['tool', 'application', 'platform'])} for {random.choice(['developers', 'designers', 'creatives', 'businesses'])}.",
        "cover_image": f"https://images.unsplash.com/photo-{1500000000 + index}?auto=format&fit=crop&w=800&q=80",
        "github_url": f"https://github.com/username/project-{index}",
        "demo_url": f"https://demo-{index}.example.com",
        "download_url": f"https://download.example.com/project-{index}.zip" if index % 3 == 0 else None,
        "tags": random.sample(tags, random.randint(2, 5)),
        "technologies": random.sample(technologies, random.randint(2, 5)),
        "views": random.randint(100, 10000),
        "likes": random.randint(10, 500),
        "favorites": random.randint(5, 200),
        "featured": is_featured,
        "published": True,
        "created_at": created_at.isoformat(),
        "category": random.choice(categories)
    }

def generate_sql(works):
    """Generate SQL insert statements"""
    sql_lines = ["-- Sample works data (100 items)"]
    
    for work in works:
        tags_array = f"ARRAY[{', '.join([f\"'{tag}'\" for tag in work['tags']])}]"
        tech_array = f"ARRAY[{', '.join([f\"'{tech}'\" for tech in work['technologies']])}]"
        
        # Escape single quotes in strings
        title = work['title'].replace("'", "''")
        description = work['description'].replace("'", "''")
        short_desc = work['short_description'].replace("'", "''")
        
        sql = f"""
INSERT INTO works (
  title, slug, description, short_description, cover_image, 
  github_url, demo_url, download_url, tags, technologies,
  views, likes, favorites, featured, published, created_at
) VALUES (
  '{title}',
  '{work['slug']}',
  '{description}',
  '{short_desc}',
  '{work['cover_image']}',
  '{work['github_url']}',
  '{work['demo_url']}',
  {f"'{work['download_url']}'" if work['download_url'] else 'NULL'},
  {tags_array},
  {tech_array},
  {work['views']},
  {work['likes']},
  {work['favorites']},
  {str(work['featured']).lower()},
  {str(work['published']).lower()},
  '{work['created_at']}'
);"""
        sql_lines.append(sql)
    
    return '\n'.join(sql_lines)

def main():
    """Main function"""
    # Generate 100 works
    works = [generate_work(i + 1) for i in range(100)]
    
    # Generate SQL
    sql = generate_sql(works)
    
    # Write SQL to file
    with open('supabase/sample-data.sql', 'w') as f:
        f.write(sql)
    
    # Write JSON for frontend
    json_data = []
    for work in works[:10]:  # First 10 for frontend mock
        json_work = work.copy()
        del json_work['id']  # Remove temporary ID
        json_data.append(json_work)
    
    with open('frontend/public/sample-works.json', 'w') as f:
        json.dump(json_data, f, indent=2)
    
    print("✅ Generated:")
    print(f"  - supabase/sample-data.sql (100 works)")
    print(f"  - frontend/public/sample-works.json (10 works for frontend mock)")
    print(f"\nFirst work sample:")
    print(json.dumps(works[0], indent=2))

if __name__ == "__main__":
    main()