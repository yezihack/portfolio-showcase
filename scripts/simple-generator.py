#!/usr/bin/env python3
import json
import random
from datetime import datetime, timedelta

# Simple data generator
tags = ['web', 'mobile', 'desktop', 'tools', 'productivity', 'development']
techs = ['JavaScript', 'TypeScript', 'Vue', 'React', 'Node.js', 'Python']

works = []
for i in range(1, 101):
    title = f"Project {i}: {random.choice(['Image', 'Music', 'Code', 'Data'])} {random.choice(['Tool', 'App', 'Manager'])}"
    slug = title.lower().replace(' ', '-').replace(':', '').replace(' ', '-')
    
    work = {
        "id": i,
        "title": title,
        "slug": slug,
        "description": f"This is project {i}. A useful tool for developers.",
        "short_description": f"Short description for project {i}",
        "cover_image": f"https://picsum.photos/800/600?random={i}",
        "github_url": f"https://github.com/user/project-{i}",
        "demo_url": f"https://demo-{i}.example.com",
        "tags": random.sample(tags, 3),
        "technologies": random.sample(techs, 3),
        "views": random.randint(100, 10000),
        "likes": random.randint(10, 500),
        "favorites": random.randint(5, 200),
        "featured": i <= 10,
        "published": True
    }
    works.append(work)

# Save JSON for frontend
with open('/root/portfolio-project/frontend/public/works.json', 'w') as f:
    json.dump(works[:20], f, indent=2)

print(f"Generated {len(works)} works")
print("Saved to frontend/public/works.json")